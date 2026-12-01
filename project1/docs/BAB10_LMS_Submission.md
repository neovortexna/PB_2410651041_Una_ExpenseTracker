# Format Online Text LMS - BAB 10 (Feature Enhancement v1.3)

Salin ke kolom Online text LMS. Bagian bertanda [ISI] harus diisi sendiri.

| Kolom | Isian |
|---|---|
| Nama Mahasiswa | Hotijatul Munauwaroh |
| NIM | 2410651041 |
| Nama Aplikasi | Expense Tracker |
| Versi Aplikasi | v1.3 |
| Nama Milestone | Feature Enhancement v1.3 |
| Link Repository | [ISI] |
| Link Demo/Screenshot/Video | [ISI] |
| Tanggal Pengumpulan | [ISI] |
| Nama Fitur Pilihan | Cari, Filter Kategori, dan Urutkan pada daftar pengeluaran (screen Semua Pengeluaran) |
| Kategori Fitur | Ringan |
| Alasan Pemilihan Fitur | Pengeluaran yang dicatat terus bertambah sehingga pengguna sulit menemukan satu catatan atau melihat satu kategori tanpa menggulir seluruh daftar. Fitur ini langsung mendukung tema aplikasi (memantau pengeluaran), relevan, dan realistis dikerjakan tanpa merusak fitur lama. |
| Manfaat bagi Pengguna | Menemukan catatan lebih cepat, melihat pengeluaran per kategori, dan mengetahui pengeluaran terbesar lewat urutan nominal. Total pada header mengikuti hasil filter. |
| Status Penyelesaian | [ ] Selesai   [ ] Selesai sebagian   [ ] Belum selesai  (pilih setelah menguji di Chrome) |
| Fitur yang Sudah Berjalan | Pencarian (nama atau kategori), filter kategori (chip), urutan (terbaru, terlama, nominal terbesar, nominal terkecil), kombinasi ketiganya, reset filter, empty state "Data tidak ditemukan", total mengikuti hasil filter |
| Hasil Uji Sederhana | [ISI setelah menguji skenario 33-44 pada README. Ringkas: fitur tampil, cari (ada/tidak ada/kosong), filter, urutan, reset, CRUD pada hasil filter, fitur lama v1.2, flutter test.] |
| Device-Neutral | Fitur hanya memakai widget Flutter standar dan data di memori; tanpa kamera, lokasi, sensor, emulator, atau internet. Diuji di Flutter Web/Chrome. [konfirmasi setelah menguji] |
| Kendala Utama | [ISI sesuai pengalaman nyata. Jika tidak ada, tulis "tidak ada kendala berarti".] |
| Solusi yang Dicoba | [ISI sesuai pengalaman] |
| Bantuan yang Digunakan | [Dokumentasi resmi / teman / app clinic / AI tools - pilih sesuai kenyataan] |
| Bagian yang Siap Dijelaskan | Logika ExpenseFilter.apply (where, contains, sort), alur setState -> ListenableBuilder -> ListView, alasan logika dipisah dari widget, empty state pencarian, alasan memilih fitur ringan, hasil uji |
| Penggunaan AI | Ya - L2 Scaffolder / L3 Reviewer (sesuaikan dengan kenyataan). Tanpa data sensitif. Lihat AI_USAGE.md. |
| Catatan Keamanan Data | Fitur hanya mengolah data contoh di memori. Tidak ada password pribadi, data pengguna nyata, API key, token, credential, atau endpoint privat di kode, dokumentasi, screenshot, maupun prompt AI. Kata kunci pencarian tidak disimpan atau dicetak ke log. .dart_tool/ dan build/ tidak di-commit. |
| Rencana Perbaikan | BAB 11: menambah widget test untuk halaman Semua Pengeluaran, memperbaiki bug hasil pengujian, merapikan dokumentasi dan riwayat Git, meninjau performa dasar; opsi lanjutan: filter rentang tanggal, penyimpanan lokal permanen, atau dark mode. |

## Refleksi Singkat (draf kerangka - tulis dengan kata-katamu sendiri)
1. Fitur apa yang ditambahkan? [ISI]
2. Mengapa relevan dengan tema aplikasi? [ISI]
3. Apa manfaatnya bagi pengguna? [ISI]
4. Kategori ringan/sedang/lanjut dan alasannya? [ISI]
5. Bagaimana memenuhi prinsip device-neutral? [ISI]
6. Kendala teknis dan solusi? [ISI]
7. Bagaimana fitur diuji? [ISI]
8. Apakah fitur lama v1.2 tetap berjalan? [ISI]
9. Penggunaan AI: untuk bagian apa dan apa yang kamu ubah sendiri? [ISI]
10. Nilai amanah/tanggung jawab/tabayyun teknis yang relevan? [ISI]
11. Rencana perbaikan untuk BAB 11? [ISI]

## Perintah Git
```
flutter pub get
flutter test
flutter run -d chrome
git status
git add .
git commit -m "Add Feature Enhancement v1.3 (search, filter, sort)"
git push
git tag v1.3
git push origin v1.3
```
