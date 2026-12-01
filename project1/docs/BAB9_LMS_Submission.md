# Format Online Text LMS - BAB 9 (Security/Login Module v1.2)

Salin ke kolom Online text LMS. Bagian bertanda [ISI] harus diisi sendiri.

| Kolom | Isian |
|---|---|
| Nama Mahasiswa | Hotijatul Munauwaroh |
| NIM | 2410651041 |
| Nama Aplikasi | Expense Tracker |
| Versi Aplikasi | v1.2 |
| Nama Milestone | Security/Login Module v1.2 |
| Link Repository | [ISI] |
| Link Demo/Screenshot/Video | [ISI] |
| Tanggal Pengumpulan | [ISI] |
| Jenis Login | Simulasi login (AuthService tanpa backend) |
| Akun Dummy | user@example.com / password123 - hanya akun uji pembelajaran, bukan akun nyata |
| Status Penyelesaian | [ ] Selesai   [ ] Selesai sebagian   [ ] Belum selesai  (pilih setelah menguji di Chrome) |
| Fitur yang Sudah Berjalan | Login simulasi dengan pemeriksaan kredensial, validasi email/password, feedback berhasil/gagal/error, loading state, password obscure + toggle, Create Account simulasi, logout yang menghapus sesi, proteksi akses sederhana (LoginRedirect), catatan privasi (docs + menu Settings), security checklist |
| Kendala Utama | [ISI sesuai pengalaman nyata. Jika tidak ada, tulis "tidak ada kendala berarti".] |
| Solusi yang Dicoba | [ISI sesuai pengalaman] |
| Bantuan yang Digunakan | [Dokumentasi resmi / teman / app clinic / AI tools - pilih sesuai kenyataan] |
| Bagian yang Siap Dijelaskan | Validasi input, AuthService, alur login dan navigasi setelah login, perbedaan login simulasi vs produksi, risiko hardcoded credential, security checklist, catatan privasi |
| Penggunaan AI | Ya - L2 Scaffolder / L3 Reviewer (sesuaikan dengan kenyataan). Tanpa data sensitif. Lihat AI_USAGE.md. |
| Catatan Keamanan Data | Tidak ada password pribadi, API key, token, credential asli, endpoint privat, atau data pribadi di kode, dokumentasi, screenshot, maupun prompt AI. Hanya akun dummy untuk uji. Email/password tidak disimpan di sesi dan tidak dicetak ke console. .dart_tool/ dan build/ tidak di-commit. |
| Rencana Perbaikan | BAB 10: fitur pilihan (mis. penyimpanan lokal permanen atau ekspor data); pada aplikasi nyata gunakan backend/penyedia autentikasi, hash password, dan pembatasan percobaan login. |

## Perintah Git
```
flutter pub get
flutter test
flutter run -d chrome
git status
git add .
git commit -m "Add Security/Login Module v1.2"
git push
git tag v1.2
git push origin v1.2
```
