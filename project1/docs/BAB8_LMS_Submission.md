# Format Online Text LMS - BAB 8 (API/Data Extension v1.1)

Salin ke kolom Online text LMS. Bagian bertanda [ISI] harus diisi sendiri.

| Kolom | Isian |
|---|---|
| Nama | Hotijatul Munauwaroh |
| NIM | 2410651041 |
| Kelas | [ISI] |
| Nama Aplikasi | Expense Tracker |
| Milestone | API/Data Extension v1.1 |
| Link Repository | [ISI] |
| Link Commit/Tag v1.1 | [ISI] |
| Link Screenshot/Video | [ISI] |
| Sumber Data | REST API (utama) dan Local JSON (cadangan) |
| URL Endpoint / Lokasi File JSON | https://jsonplaceholder.typicode.com/todos (GET, tanpa API key) dan assets/data/reminders.json |
| Struktur JSON Singkat | Kedua sumber berupa list objek. REST API: userId, id, title, completed. Local JSON: id, title, description, completed. Model ReminderItem(id, title, description, completed): id, title, dan completed dibaca langsung; description dari field description (local JSON) atau dibuat dari completed menjadi "Status: selesai" / "Status: belum selesai" (REST API); userId tidak dipakai. |
| Loading/Error/Empty State | Ditangani dengan FutureBuilder pada ReminderPage. Loading: ConnectionState.waiting menampilkan CircularProgressIndicator dan teks "Memuat data...". Error: snapshot.hasError menampilkan "Data gagal dimuat." beserta penyebab (timeout 10 detik, status bukan 200, koneksi gagal, atau JSON tidak valid), tombol Coba Lagi, dan tombol Pakai Data Lokal. Empty: list kosong menampilkan "Belum ada data tersedia." dan tombol Muat Ulang. Data: ListView kartu pengingat dengan pull-to-refresh. |
| Ringkasan Fitur v1.1 | Menambahkan screen Pengingat Keuangan pada aplikasi yang sama (akses dari Home dan Settings). Fitur: pilihan sumber data REST API / Local JSON, model ReminderItem dengan fromJson, service ReminderApiService (http.get + timeout) dan ReminderLocalService (rootBundle), ApiException berpesan aman, empat state tampilan, izin INTERNET Android, serta unit test parsing dan service. Model ReminderItem dipisah dari ExpenseItem sehingga CRUD pengeluaran dan budget v0.3 tidak terganggu. |
| Kendala | [ISI sesuai pengalaman nyata, mis. internet tidak stabil / asset JSON tidak terbaca / error saat flutter pub get. Jika tidak ada, tulis "tidak ada kendala berarti".] |
| Solusi yang Dicoba | [ISI sesuai pengalaman. Contoh: timeout + tombol Coba Lagi + alternatif Local JSON; memeriksa indentasi assets di pubspec.yaml lalu flutter pub get; membaca dokumentasi Flutter dan modul BAB 8.] |
| Penggunaan AI | Ya |
| Peran AI | L2 Scaffolder / L3 Reviewer (sesuaikan dengan kenyataan) |
| Bagian yang Diuji/Diverifikasi Sendiri | [ISI setelah menguji di Chrome. Skenario 14-20 pada README: data REST API, data Local JSON, loading, error (internet dimatikan) beserta Coba Lagi dan Pakai Data Lokal, empty (reminders.json = []), fitur lama v0.3, dan flutter test.] |
| Catatan Keamanan Data | Tidak ada API key, token, password, credential, endpoint privat, atau data pribadi di kode, asset, dokumentasi, screenshot, maupun prompt AI. Endpoint adalah API publik latihan tanpa autentikasi dan data local JSON hanya data contoh. .dart_tool/ dan build/ tidak di-commit (.gitignore). Ke AI hanya dikirim kode dan data contoh. |
| Rencana Tindak Lanjut | BAB 9 (Security/Login v1.2): validasi login lebih ketat, tidak menyimpan password/credential di source code, menjaga privasi data dan log, serta membatasi akses fitur setelah login. Juga menambahkan test widget untuk state ReminderPage dan menggabungkan data pengingat dengan data pengeluaran bila diperlukan. |

## Perintah Git

```
flutter pub get
flutter test
flutter run -d chrome
git status
git add .
git commit -m "Add API/Data Extension v1.1"
git push
git tag v1.1
git push origin v1.1
```
