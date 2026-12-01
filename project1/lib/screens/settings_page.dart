import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../utils/session.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/screen_header.dart';
import 'budget_page.dart';
import 'login_page.dart';
import 'reminder_page.dart';
import '../widgets/auth_guard.dart';

/// Screen 6: Settings & Akun - akun aktif, menu, identitas pengembang, logout.
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  static const List<String> _menus = [
    'Categories',
    'Pengingat Keuangan',
    'Privasi & Keamanan',
    'Export Data',
    'Notifications',
    'Help & Support',
  ];

  void _onMenuTap(BuildContext context, String menu) {
    if (menu == 'Categories') {
      // Kategori dikelola (CRUD) pada screen Budget.
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const BudgetPage()),
      );
      return;
    }
    if (menu == 'Pengingat Keuangan') {
      // v1.1: data dari REST API / local JSON.
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const ReminderPage()),
      );
      return;
    }
    if (menu == 'Privasi & Keamanan') {
      // v1.2: catatan privasi dasar (BAB 9).
      _showPrivacyNote(context);
      return;
    }
    _showComingSoon(context, menu);
  }

  void _showPrivacyNote(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Privasi & Keamanan'),
          content: const SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Data yang digunakan',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  'Email/username simulatif dan password dummy untuk '
                  'latihan login.',
                ),
                SizedBox(height: 8),
                Text(
                  'Data yang tidak dikumpulkan',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  'Data pribadi nyata, password asli, token, atau API key. '
                  'Email dan password tidak disimpan di sesi dan tidak '
                  'dicetak ke log.',
                ),
                SizedBox(height: 8),
                Text(
                  'Catatan',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  'Login ini simulasi untuk pembelajaran, bukan autentikasi '
                  'produksi. Jangan gunakan password pribadi.',
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Tutup'),
            ),
          ],
        );
      },
    );
  }

  void _showComingSoon(BuildContext context, String menu) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$menu belum tersedia pada versi ini')),
    );
  }

  void _logout(BuildContext context) {
    final messenger = ScaffoldMessenger.of(context);
    // Hapus sesi dulu, lalu bersihkan seluruh stack navigasi agar tombol back
    // tidak dapat membuka halaman yang sudah login.
    UserSession.signOut();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
      (route) => false,
    );
    messenger.showSnackBar(const SnackBar(content: Text('Anda telah logout')));
  }

  @override
  Widget build(BuildContext context) {
    if (!UserSession.isLoggedIn) return const LoginRedirect();
    return Scaffold(
      body: Column(
        children: [
          const ScreenHeader(title: 'Settings'),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const Text(
                  'Linked Account',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: 16,
                        backgroundColor: AppColors.teal,
                        child: Icon(
                          Icons.person,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: Text(UserSession.name)),
                      const Text(
                        'Active',
                        style: TextStyle(
                          color: AppColors.teal,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                for (final menu in _menus)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      child: ListTile(
                        title: Text(menu),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => _onMenuTap(context, menu),
                      ),
                    ),
                  ),
                const SizedBox(height: 6),
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Tentang Aplikasi',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 8),
                        Text('Expense Tracker v1.2 - Security/Login Module'),
                        Text('Nama: Hotijatul Munauwaroh'),
                        Text('NIM: 2410651041'),
                        Text('Target Pengguna: Mahasiswa'),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.error,
                    side: const BorderSide(color: AppColors.error, width: 1.5),
                  ),
                  onPressed: () => _logout(context),
                  child: const Text('Logout'),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: const AppBottomNav(
        currentIndex: AppBottomNav.settings,
      ),
    );
  }
}
