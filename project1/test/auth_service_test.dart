import 'package:flutter_test/flutter_test.dart';
import 'package:project1/services/auth_service.dart';
import 'package:project1/utils/session.dart';

void main() {
  // delay nol agar test cepat.
  final auth = AuthService(delay: Duration.zero);

  setUp(() {
    AuthService.clearRegisteredAccounts();
    UserSession.signOut();
  });

  group('AuthService.login (simulasi)', () {
    test('akun uji dummy berhasil login', () async {
      final ok = await auth.login(
        email: AuthService.demoEmail,
        password: AuthService.demoPassword,
      );
      expect(ok, isTrue);
    });

    test('email tidak membedakan huruf besar/kecil dan spasi', () async {
      final ok = await auth.login(
        email: '  ${AuthService.demoEmail.toUpperCase()} ',
        password: AuthService.demoPassword,
      );
      expect(ok, isTrue);
    });

    test('password salah ditolak', () async {
      final ok = await auth.login(
        email: AuthService.demoEmail,
        password: 'salah-banget',
      );
      expect(ok, isFalse);
    });

    test('email tidak terdaftar ditolak', () async {
      final ok = await auth.login(
        email: 'orang.lain@example.com',
        password: AuthService.demoPassword,
      );
      expect(ok, isFalse);
    });

    test('password peka huruf besar/kecil', () async {
      final ok = await auth.login(
        email: AuthService.demoEmail,
        password: AuthService.demoPassword.toUpperCase(),
      );
      expect(ok, isFalse);
    });
  });

  group('AuthService.register (simulasi)', () {
    test('akun baru bisa dipakai login', () async {
      final created =
          await auth.register(email: 'baru@mail.com', password: 'rahasia1');
      expect(created, isTrue);
      expect(
        await auth.login(email: 'baru@mail.com', password: 'rahasia1'),
        isTrue,
      );
      expect(
        await auth.login(email: 'baru@mail.com', password: 'rahasia2'),
        isFalse,
      );
    });

    test('email yang sudah terdaftar ditolak', () async {
      await auth.register(email: 'baru@mail.com', password: 'rahasia1');
      final again =
          await auth.register(email: 'BARU@mail.com', password: 'lain1234');
      expect(again, isFalse);
    });

    test('email akun uji tidak boleh didaftarkan ulang', () async {
      final created = await auth.register(
        email: AuthService.demoEmail,
        password: 'apa-saja-123',
      );
      expect(created, isFalse);
    });
  });

  group('UserSession', () {
    test('signIn dan signOut mengubah status sesi', () {
      expect(UserSession.isLoggedIn, isFalse);
      UserSession.signIn(displayName: 'Una');
      expect(UserSession.isLoggedIn, isTrue);
      expect(UserSession.name, 'Una');
      UserSession.signOut();
      expect(UserSession.isLoggedIn, isFalse);
      expect(UserSession.name, 'User');
    });

    test('nameFromEmail', () {
      expect(UserSession.nameFromEmail('una@mail.com'), 'Una');
      expect(UserSession.nameFromEmail('@mail.com'), 'User');
    });
  });
}
