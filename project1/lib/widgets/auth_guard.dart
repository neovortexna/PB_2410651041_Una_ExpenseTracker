import 'package:flutter/material.dart';

import '../screens/login_page.dart';
import '../utils/session.dart';

/// Proteksi akses sederhana (simulasi) untuk screen yang berisi data.
///
/// Jika pengguna belum login, screen tidak menampilkan data apa pun dan
/// pengguna dialihkan ke halaman Login. Ini bukan proteksi route produksi
/// (pada aplikasi nyata sesi harus diverifikasi server), tetapi cukup untuk
/// memahami konsep otorisasi dasar.
///
/// Pemakaian, pada awal fungsi build():
/// ```dart
/// if (!UserSession.isLoggedIn) return const LoginRedirect();
/// ```
class LoginRedirect extends StatefulWidget {
  const LoginRedirect({super.key});

  @override
  State<LoginRedirect> createState() => _LoginRedirectState();
}

class _LoginRedirectState extends State<LoginRedirect> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
        (route) => false,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
