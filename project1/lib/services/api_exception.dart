/// Error dengan pesan yang aman dan mudah dipahami pengguna.
///
/// Pesan tidak memuat detail teknis internal, URL privat, atau data sensitif.
class ApiException implements Exception {
  const ApiException(this.message);

  final String message;

  @override
  String toString() => message;
}
