import 'package:flutter_test/flutter_test.dart';
import 'package:passc_ui/passc_ui.dart';

void main() {
  test('toString no expone la contraseña', () {
    const c = LoginCredentials(email: 'ana@example.com', password: 'secreto123');
    expect(c.toString(), isNot(contains('secreto123')));
  });
}