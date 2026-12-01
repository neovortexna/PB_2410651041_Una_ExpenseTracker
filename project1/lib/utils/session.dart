/// Status sesi pengguna sementara selama aplikasi berjalan (BAB 9).
///
/// Ini hanya simulasi sederhana: sesi tersimpan di memori dan hilang saat
/// aplikasi ditutup. Sengaja TIDAK menyimpan email atau password (prinsip
/// minimisasi data); hanya nama tampilan dan status login.
class UserSession {
  UserSession._();

  static String name = 'User';
  static bool isLoggedIn = false;

  /// Menandai pengguna sudah login dengan nama tampilan [displayName].
  static void signIn({required String displayName}) {
    name = displayName;
    isLoggedIn = true;
  }

  /// Menghapus sesi (logout).
  static void signOut() {
    name = 'User';
    isLoggedIn = false;
  }

  /// Mengambil nama dari bagian depan email, mis. "una@mail.com" -> "Una".
  static String nameFromEmail(String email) {
    final local = email.split('@').first.trim();
    if (local.isEmpty) return 'User';
    return local[0].toUpperCase() + local.substring(1);
  }
}
