/// Service login SIMULATIF untuk pembelajaran (BAB 9).
///
/// BUKAN autentikasi produksi. Untuk aplikasi nyata, autentikasi harus lewat
/// backend atau penyedia autentikasi, dengan password yang di-hash di server,
/// sesi/token yang aman, dan pembatasan percobaan login.
///
/// Batasan simulasi ini:
/// - Akun uji bersifat dummy dan hanya untuk pembelajaran. Nilainya dapat
///   diganti saat menjalankan aplikasi tanpa mengubah kode:
///   `flutter run -d chrome --dart-define=DEMO_EMAIL=... --dart-define=DEMO_PASSWORD=...`
/// - Akun hasil Create Account hanya disimpan di memori selama aplikasi
///   berjalan (hilang saat dimuat ulang). Tidak ada penyimpanan permanen.
/// - Password tidak pernah dicetak ke console/log.
class AuthService {
  AuthService({this.delay = const Duration(seconds: 1)});

  /// Jeda simulasi proses jaringan (agar loading state terlihat).
  final Duration delay;

  // Akun uji pembelajaran. Bukan akun nyata.
  static const String demoEmail = String.fromEnvironment(
    'DEMO_EMAIL',
    defaultValue: 'user@example.com',
  );
  static const String demoPassword = String.fromEnvironment(
    'DEMO_PASSWORD',
    defaultValue: 'password123',
  );

  // email (huruf kecil) -> password. Hanya di memori, hanya untuk simulasi.
  static final Map<String, String> _registered = <String, String>{};

  static String _normalize(String email) => email.trim().toLowerCase();

  /// Mengembalikan true jika email dan password cocok.
  ///
  /// Sengaja hanya mengembalikan true/false (tanpa memberi tahu apakah
  /// email atau password yang salah) agar tidak membocorkan informasi akun.
  Future<bool> login({required String email, required String password}) async {
    await Future<void>.delayed(delay);
    final key = _normalize(email);

    if (key == _normalize(demoEmail) && password == demoPassword) {
      return true;
    }
    final saved = _registered[key];
    return saved != null && saved == password;
  }

  /// Mendaftarkan akun simulasi. Mengembalikan false jika email sudah dipakai.
  Future<bool> register({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(delay);
    final key = _normalize(email);

    if (key == _normalize(demoEmail) || _registered.containsKey(key)) {
      return false;
    }
    _registered[key] = password;
    return true;
  }

  /// Menghapus semua akun hasil registrasi (dipakai untuk pengujian).
  static void clearRegisteredAccounts() => _registered.clear();
}
