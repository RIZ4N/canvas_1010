import 'package:flutter_test/flutter_test.dart';

import 'package:canvas_1010/services/auth_service.dart';

void main() {
  // messageFromCode static, jadi tidak perlu instance AuthService (Firebase).
  test('kode invalid-credential', () {
    expect(
      AuthService.messageFromCode('invalid-credential'),
      'Email atau kata sandi salah.',
    );
  });

  test('kode email-already-in-use', () {
    expect(
      AuthService.messageFromCode('email-already-in-use'),
      'Email sudah terdaftar. Silakan masuk.',
    );
  });

  test('kode tak dikenal memakai pesan default', () {
    expect(
      AuthService.messageFromCode('kode-aneh'),
      'Terjadi kesalahan. Silakan coba lagi.',
    );
  });
}
