/// Password lengths for email sign-in. The server stores only an Argon2
/// hash of the password (Serverpod's email provider).

/// The shortest password an app user may choose.
const minPasswordLength = 8;

/// The shortest password a staff member may sign in with (admin panel).
const staffMinPasswordLength = 12;

/// The longest password anyone may choose.
const maxPasswordLength = 128;

/// Whether [password] meets the general rule ([minPasswordLength] to
/// [maxPasswordLength] characters). Staff need [staffMinPasswordLength].
bool isAllowedPassword(String password) =>
    password.length >= minPasswordLength &&
    password.length <= maxPasswordLength;
