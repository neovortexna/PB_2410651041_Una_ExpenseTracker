# Security Checklist - Expense Tracker v1.2 (BAB 9)

Nama: Hotijatul Munauwaroh | NIM: 2410651041 | Jenis login: simulasi login

Status di bawah berasal dari pemeriksaan kode. **Periksa kembali dan ubah sendiri** jika kondisi project/repository kamu berbeda (terutama no. 6 dan 7).

| No | Aspek | Pertanyaan Pemeriksaan | Status | Catatan |
|---|---|---|---|---|
| 1 | Validasi input | Apakah email/username dan password divalidasi? | Ya | Email: wajib + format (ada "@" dan domain). Password: wajib + minimal 6 karakter. Konfirmasi password harus sama. Validasi email masih dasar untuk pembelajaran. |
| 2 | Feedback pengguna | Apakah pesan error mudah dipahami? | Ya | Error di bawah field, SnackBar "Input belum valid", "Email atau password salah", "Login gagal. Silakan coba lagi.", "Email sudah terdaftar". |
| 3 | Password field | Apakah password tidak ditampilkan sebagai teks biasa? | Ya | obscureText + tombol tampilkan/sembunyikan di Login dan Create Account. |
| 4 | Credential | Apakah tidak ada password pribadi, API key, token, atau credential di kode? | Ya | Hanya akun dummy user@example.com / password123 di auth_service.dart (diberi komentar sebagai akun uji, dapat diganti lewat --dart-define). Tidak ada API key/token. |
| 5 | Log/debug | Apakah password, token, API key, atau credential tidak dicetak ke console? | Ya | Tidak ada print()/debugPrint() di lib/. Error login ditangkap tanpa mencetak isi input. |
| 6 | Repository | Apakah repository tidak memuat data pribadi, password pribadi, token, API key, endpoint privat, atau data sensitif? | Ya (periksa ulang) | .dart_tool/ dan build/ diabaikan .gitignore. Jangan commit/zip folder tersebut (berisi profil Chrome lokal). Cek git status sebelum push. |
| 7 | AI usage | Apakah prompt AI tidak memuat data pribadi, password, token, API key, credential, atau informasi sensitif? | Ya (verifikasi sendiri) | Hanya kode dan akun dummy yang dibagikan. Lihat AI_USAGE.md. |
| 8 | Privasi | Apakah mahasiswa menulis catatan privasi dasar aplikasi? | Ya | docs/PRIVACY_NOTE.md, bagian README, dan menu Settings > Privasi & Keamanan. |

## Risiko yang Diketahui dan Diterima (konteks pembelajaran)
| Risiko | Penjelasan | Langkah untuk aplikasi nyata |
|---|---|---|
| Hardcoded credential dummy | Akun uji tertulis di kode dan README. | Gunakan backend/penyedia autentikasi; jangan simpan credential di kode. |
| Password akun hasil Create Account disimpan apa adanya di memori | Hanya selama aplikasi berjalan, tidak ada penyimpanan permanen. | Hash password di server (mis. bcrypt/argon2); jangan simpan password di perangkat. |
| Tidak ada pembatasan percobaan login | Dapat dicoba berkali-kali. | Rate limiting / lockout di server. |
| Proteksi route hanya di sisi aplikasi | LoginRedirect memeriksa status sesi lokal. | Verifikasi sesi/token di server pada setiap permintaan data. |
| Validasi email dasar | Tidak menjamin email benar-benar ada. | Validasi lebih kuat dan ulangi di server; verifikasi email. |
