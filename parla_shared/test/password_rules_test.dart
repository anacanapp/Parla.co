import 'package:parla_shared/parla_shared.dart';
import 'package:test/test.dart';

void main() {
  test('passwords need 8 to 128 characters', () {
    expect(isAllowedPassword('1234567'), isFalse);
    expect(isAllowedPassword('12345678'), isTrue);
    expect(isAllowedPassword('x' * 128), isTrue);
    expect(isAllowedPassword('x' * 129), isFalse);
  });

  test('staff need longer passwords than app users', () {
    expect(staffMinPasswordLength, greaterThan(minPasswordLength));
  });
}
