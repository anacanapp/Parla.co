import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';

import '../generated/protocol.dart';
import 'verification_code_sender.dart';

/// Emails a password reset code. The email provider calls this only for an
/// address that has an account, and answers every caller the same way, so
/// the reset form does not reveal who has an account. Active staff get the
/// admin panel template, everyone else the app sign-in code message.
Future<void> sendPasswordResetCode(
  Session session,
  VerificationCodeSender sender, {
  required String email,
  required String code,
  Transaction? transaction,
}) async {
  if (await isActiveStaffEmail(session, email, transaction: transaction)) {
    await sender.sendStaffPasswordReset(session, email: email, code: code);
  } else {
    await sender.send(session, email: email, code: code);
  }
}

/// Whether [email] belongs to the sign-in account of an active staff member.
Future<bool> isActiveStaffEmail(
  Session session,
  String email, {
  Transaction? transaction,
}) async {
  final clean = email.trim().toLowerCase();
  if (clean.isEmpty) return false;
  final account = await EmailAccount.db.findFirstRow(
    session,
    where: (t) => t.email.equals(clean),
    transaction: transaction,
  );
  if (account == null) return false;
  final staff = await StaffMember.db.findFirstRow(
    session,
    where: (t) => t.authUserId.equals(account.authUserId),
    transaction: transaction,
  );
  return staff != null && staff.active;
}
