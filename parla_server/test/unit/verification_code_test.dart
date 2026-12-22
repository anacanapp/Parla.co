import 'package:parla_server/server.dart';
import 'package:test/test.dart';

void main() {
  test('emailed codes have 6 digits from 1 to 9', () {
    for (var i = 0; i < 200; i++) {
      expect(sixDigitCode(), matches(RegExp(r'^[1-9]{6}$')));
    }
  });
}
