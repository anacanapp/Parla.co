import 'dart:io';

import 'package:serverpod_auth_idp_server/core.dart';
import 'package:parla_shared/parla_shared.dart';
import 'package:serverpod_auth_idp_server/providers/apple.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';

import 'src/account/retention.dart';
import 'src/audit/append_only.dart';
import 'src/auth/social_sign_in.dart';
import 'src/auth/staff_password_reset.dart';
import 'src/auth/verification_code_sender.dart';
import 'src/content/content_images_task.dart';
import 'src/content/recipe_kcal.dart';
import 'src/content/content_translations.dart';
import 'src/content/wording_fixes.dart';
import 'src/content/content_import.dart';
import 'src/generated/serverpod.dart';
import 'src/health/health_kms.dart';
import 'src/media/media_store.dart';
import 'src/partners/partner_feed.dart';
import 'src/media/s3_media_store.dart';
import 'src/push/push.dart';
import 'src/push/push_sender.dart';
import 'src/web/web_routes.dart';

/// The starting point of the Parla server.
void run(List<String> args) async {
  final pod = Serverpod(args);

  // Staging/production send through SMTP and fail fast without settings.
  final codeSender = verificationCodeSenderFor(pod.runMode, pod.getPassword);

  // Google and Apple sign-in (owner 2026-12-22): on only when their
  // settings are stored (Secrets Manager parla-prod/sign-in).
  final social = SocialSignIn.fromPassword(
    pod.getPassword('socialSignIn'),
    log: stderr.writeln,
  );
  SocialSignIn.current = social;

  pod.initializeAuthServices(
    tokenManagerBuilders: [
      // Short-lived JWT access tokens with refresh tokens (checklist ACC-6).
      JwtConfigFromPasswords(),
    ],
    identityProviderBuilders: [
      // Email and password sign-in (decision of 2026-12-14). Registration
      // and password reset confirm the address with a code sent by email,
      // through our own SMTP sender, not a hosted email service. Staff may
      // also sign in to the panel with a one-time code (2026-11-22).
      EmailIdpConfigFromPasswords(
        // 8 to 128 characters; staff need 12 (EmailIdpEndpoint.login).
        passwordValidationFunction: isAllowedPassword,
        // Every emailed code has 6 digits (owner 2026-12-22; the package
        // default is 8 for registration and reset). Each code allows 3
        // attempts, so 6 digits are enough.
        registrationVerificationCodeGenerator: sixDigitCode,
        passwordResetVerificationCodeGenerator: sixDigitCode,
        otpLoginVerificationCodeGenerator: sixDigitCode,
        sendOtpLoginVerificationCode:
            (
              session, {
              required email,
              required otpLoginRequestId,
              required verificationCode,
              required transaction,
            }) => codeSender.send(
              session,
              email: email,
              code: verificationCode,
            ),
        // Only called for an existing account (see staff_password_reset).
        sendPasswordResetVerificationCode:
            (
              session, {
              required email,
              required passwordResetRequestId,
              required verificationCode,
              required transaction,
            }) => sendPasswordResetCode(
              session,
              codeSender,
              email: email,
              code: verificationCode,
              transaction: transaction,
            ),
        sendRegistrationVerificationCode:
            (
              session, {
              required email,
              required accountRequestId,
              required verificationCode,
              required transaction,
            }) => codeSender.send(
              session,
              email: email,
              code: verificationCode,
            ),
      ),
      ...social.builders,
    ],
  );
  // Apple tells the server when a user stops using Sign in with Apple.
  if (social.apple != null) {
    pod.configureAppleIdpRoutes(webAuthenticationCallbackRoutePath: null);
  }

  Media.instance = mediaFor(pod.runMode, Platform.environment);
  // Health data keys wrapped by AWS KMS when configured (ENC-3).
  final kmsKey = Platform.environment['PARLA_HEALTH_KMS_KEY_ID'];
  if (kmsKey != null && kmsKey.isNotEmpty) {
    HealthKms.wrapper = AwsKmsKeyWrapper(
      keyId: kmsKey,
      region:
          Platform.environment['PARLA_MEDIA_REGION'] ??
          Platform.environment['AWS_REGION'] ??
          'eu-central-1',
    );
  }
  // Push notifications only when the Firebase service account is set
  // (Terraform var.enable_push); otherwise nothing leaves the server.
  final fcm = pod.getPassword('fcmServiceAccount');
  if (fcm != null && fcm.isNotEmpty) Push.sender = FcmPushSender(fcm);

  // Admin panel and published images on the web server (production).
  addWebRoutes(pod);

  await pod.start();

  // Append-only consent and audit tables at the database level (AUD-2).
  final guardSession = await pod.createSession(enableLogging: false);
  try {
    await installAppendOnlyGuards(guardSession);
  } finally {
    await guardSession.close();
  }

  // A one-off maintenance task (an ECS task with PARLA_TASK set): it runs
  // and the process ends; it never serves traffic.
  final task = Platform.environment['PARLA_TASK'];
  if (task != null && task.isNotEmpty) {
    await _runTask(pod, task, Platform.environment['PARLA_TASK_ACTOR'] ?? '');
    return;
  }

  // Deletes data past its retention period once a day (RET-1, RET-2).
  if (pod.runMode != ServerpodRunMode.test) {
    scheduleDailyRetention(pod);
    PushJobs.schedule(pod);
    // Partner shop feeds (affiliate products for "Sənə özəl").
    schedulePartnerFeeds(pod);
  }
}

Future<void> _runTask(Serverpod pod, String task, String actor) async {
  final session = await pod.createSession(enableLogging: true);
  var code = 0;
  try {
    switch (task) {
      case 'publish-imported':
        final restore = {
          for (final slug
              in (Platform.environment['PARLA_TASK_RESTORE'] ?? '').split(','))
            if (slug.trim().isNotEmpty) slug.trim(),
        };
        final result = await runPublishImportedTask(
          session,
          actor,
          restore: restore,
        );
        session.log('Task $task: $result', level: LogLevel.info);
        stdout.writeln('Task $task: $result');
      case 'attach-content-images':
        final result = await runAttachContentImagesTask(session, actor);
        session.log('Task $task: $result', level: LogLevel.info);
        stdout.writeln('Task $task: $result');
      case 'publish-exercise-drafts':
        final slugs = {
          for (final s
              in (Platform.environment['PARLA_TASK_SLUGS'] ?? '').split(','))
            if (s.trim().isNotEmpty) s.trim(),
        };
        final result = await runPublishExerciseDraftsTask(
          session,
          actor,
          slugs,
        );
        session.log('Task $task: $result', level: LogLevel.info);
        stdout.writeln('Task $task: $result');
      case 'set-recipe-kcal':
        final result = await runSetRecipeKcalTask(session, actor);
        session.log('Task $task: $result', level: LogLevel.info);
        stdout.writeln('Task $task: $result');
      case 'add-content-translations':
        final result = await runAddContentTranslationsTask(session, actor);
        session.log('Task $task: $result', level: LogLevel.info);
        stdout.writeln('Task $task: $result');
      case 'fix-content-wording':
        final result = await runFixContentWordingTask(session, actor);
        session.log('Task $task: $result', level: LogLevel.info);
        stdout.writeln('Task $task: $result');
      case 'seed-sample-experts':
        final result = await runSeedSampleExpertsTask(session, actor);
        session.log('Task $task: $result', level: LogLevel.info);
        stdout.writeln('Task $task: $result');
      default:
        throw StateError('Unknown task $task');
    }
  } on Object catch (error, stackTrace) {
    code = 1;
    session.log(
      'Task $task failed',
      level: LogLevel.error,
      exception: error,
      stackTrace: stackTrace,
    );
    stderr.writeln('Task $task failed: $error');
  } finally {
    await session.close();
  }
  await pod.shutdown(exitProcess: false);
  exit(code);
}

/// Images: an S3 bucket in staging and production (set by Terraform),
/// memory for local development and tests.
Media mediaFor(String runMode, Map<String, String> env) {
  final bucket = env['PARLA_MEDIA_BUCKET'];
  if (bucket != null && bucket.isNotEmpty) {
    final region =
        env['PARLA_MEDIA_REGION'] ?? env['AWS_REGION'] ?? 'eu-central-1';
    final url = env['PARLA_MEDIA_PUBLIC_URL'];
    return Media(
      S3MediaStore(bucket: bucket, region: region),
      publicBaseUrl: url == null || url.isEmpty ? null : url,
    );
  }
  if (runMode == ServerpodRunMode.development ||
      runMode == ServerpodRunMode.test) {
    return Media(MemoryMediaStore());
  }
  return Media(UnconfiguredMediaStore());
}

/// A 6-digit emailed code (digits 1-9, from a secure random source).
String sixDigitCode() => defaultVerificationCodeGenerator(length: 6);
