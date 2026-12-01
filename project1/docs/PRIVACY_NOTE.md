# Catatan Privasi Dasar - Expense Tracker v1.2

| Aspek | Isi |
|---|---|
| Data yang Digunakan | Email/username simulatif dan password dummy untuk latihan login. Data pengeluaran, kategori budget, dan pengingat adalah data contoh. |
| Tujuan Penggunaan | Melatih alur login, validasi input, dan navigasi setelah login pada aplikasi pembelajaran. |
| Data yang Tidak Dikumpulkan | Tidak ada data pribadi nyata, password asli, token, atau API key. Email dan password tidak disimpan di sesi (hanya nama tampilan dan status login) dan tidak dicetak ke console. |
| Penyimpanan | Semua data hanya di memori aplikasi dan hilang saat aplikasi dimuat ulang. Tidak ada penyimpanan permanen dan tidak ada pengiriman data pengguna ke server. (Fitur Pengingat Keuangan hanya mengambil data contoh publik dengan GET.) |
| Risiko | Jika credential asli ditulis di kode atau repository publik, data dapat disalahgunakan. Password yang tercetak di log atau dimasukkan ke AI tools dapat bocor. |
| Langkah Pencegahan | Memakai data dummy, password disembunyikan (obscureText), tidak mencetak password ke console, pesan gagal login tidak membocorkan informasi akun, tidak memasukkan data sensitif ke AI tools, dan tidak meng-commit .dart_tool/ atau build/. |
| Nilai yang Relevan | Amanah (menjaga data pengguna) dan tabayyun teknis (memeriksa ulang kode dan saran AI sebelum dipakai). |
