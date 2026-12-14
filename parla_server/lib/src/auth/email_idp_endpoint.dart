import 'package:parla_shared/parla_shared.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';

import 'staff_password_reset.dart';

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints are made available: email and password sign-in for the app and
/// the admin panel, registration and password reset with an emailed code,
/// and the one-time code sign-in that staff may still use for the panel.
class EmailIdpEndpoint extends EmailOtpIdpBaseEndpoint {
  /// App users need at least [minPasswordLength] characters, staff at
  /// least [staffMinPasswordLength]. The password rule of the email provider
  /// does not know the address, so a staff member whose password is shorter
  /// (set in the app, for example) cannot sign in with it anywhere until it
  /// is reset in the admin panel. The answer is the same as for a wrong
  /// password, so it does not reveal who is on the team.
  @override
  Future<AuthSuccess> login(
    Session session, {
    required String email,
    required String password,
  }) async {
    if (password.length < staffMinPasswordLength &&
        await isActiveStaffEmail(session, email)) {
      throw EmailAccountLoginException(
        reason: EmailAccountLoginExceptionReason.invalidCredentials,
      );
    }
    return super.login(session, email: email, password: password);
  }
}
