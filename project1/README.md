## Expense Tracker
Aplikasi prototype untuk membantu mahasiswa mencatat dan memantau pengeluaran harian, memantau batas anggaran per kategori, dan melihat analisis pengeluaran dalam bentuk grafik.

## Identitas
Nama: Hotijatul Munauwaroh
NIM: 2410651041
Target Pengguna: Mahasiswa, pekerja muda, dan masyarakat umum.

## Milestone Saat Ini
Feature Enhancement v1.3 (BAB 10)

## Versi
v1.3 - Feature Enhancement (lanjutan dari Security/Login Module v1.2; aplikasi yang sama, bukan project baru)

## Daftar Screen
- Welcome (Sign In): lib/screens/login_page.dart (login simulasi via AuthService, validasi, loading, feedback berhasil/gagal)
- Create Account: lib/screens/register_page.dart (registrasi simulasi via AuthService, validasi, loading)
- Home Dashboard: lib/screens/home_page.dart (Total Spent, grafik tren, Recent Expenses, empty state)
- Semua Pengeluaran (See All): lib/screens/expense_list_page.dart (READ, UPDATE, DELETE pengeluaran + tombol tambah; v1.3: cari, filter kategori, urutkan)
- Tambah / Ubah Pengeluaran: lib/screens/expense_form_page.dart (CREATE dan UPDATE lewat form tervalidasi)
- Create Budget: lib/screens/budget_page.dart (CRUD kategori budget + progres budget)
- Analytics: lib/screens/analytics_page.dart (Weekly Spending dan Expense Categories dari data)
- Settings: lib/screens/settings_page.dart (Linked Account, menu, Privasi & Keamanan, identitas, Logout yang menghapus sesi)
- Pengingat Keuangan (v1.1): lib/screens/reminder_page.dart (data dari REST API / Local JSON dengan loading, error, empty state)

## Model Data
ExpenseItem (lib/models/expense_item.dart):
- id (int) : penanda unik
- title (String) : nama pengeluaran
- amount (int) : nominal dalam Rupiah
- category (String) : nama kategori
- date (DateTime) : tanggal pencatatan

BudgetCategory (lib/models/budget_category.dart):
- id (int) : penanda unik
- name (String) : nama kategori
- limit (int) : batas anggaran dalam Rupiah

## Sumber Data
Data sementara di memori aplikasi menggunakan List (local/mock data) pada ExpenseStore (lib/data/expense_store.dart).
Data akan kembali ke mock data awal ketika aplikasi dimuat ulang (sesuai ketentuan BAB 7; penyimpanan permanen belum digunakan).
ExpenseStore memakai ChangeNotifier: setiap tambah/ubah/hapus memanggil notifyListeners(), lalu screen yang memakai ListenableBuilder tampil ulang otomatis (Home, Semua Pengeluaran, Budget, Analytics selalu sinkron).

## Operasi CRUD
| Operasi | Pengeluaran | Kategori Budget |
|---|---|---|
| Create | Tombol (+) di bottom nav / tombol (+) di Semua Pengeluaran -> form tervalidasi | + Add Category -> dialog tervalidasi |
| Read | Semua Pengeluaran (ListView.builder), Recent Expenses di Home | Kartu progres di Budget |
| Update | Ikon pensil -> form berisi data lama | Ikon pensil -> dialog berisi data lama |
| Delete | Ikon tempat sampah -> dialog konfirmasi | Ikon tempat sampah -> dialog konfirmasi |

Aturan tambahan:
- Mengubah nama kategori ikut memperbarui pengeluaran yang memakai kategori tersebut.
- Kategori yang masih dipakai pengeluaran tidak dapat dihapus (muncul SnackBar penjelasan).

## Empty State dan User Feedback
- Empty state: pesan "Belum ada data. Silakan tambahkan data baru." (Home, Semua Pengeluaran, Budget) dan pesan khusus pada Analytics.
- SnackBar: "Data berhasil ditambahkan", "Data berhasil diperbarui", "Data berhasil dihapus", serta "Input belum valid" pada form.

## Aturan Validasi
- Nama pengeluaran: wajib diisi, minimal 3 karakter.
- Nominal / batas anggaran: wajib diisi, angka bulat, lebih dari 0.
- Kategori pengeluaran: wajib dipilih.
- Nama kategori budget: wajib diisi, minimal 3 karakter, tidak boleh sama dengan kategori lain.
- Email: wajib diisi dan berformat email dasar (ada "@" dan domain). Password: wajib diisi, minimal 6 karakter. Konfirmasi password harus sama. Username: wajib diisi, minimal 3 karakter.

## Struktur Folder
lib/main.dart
lib/theme/app_theme.dart
lib/models/ (expense_item.dart, budget_category.dart, reminder_item.dart)
lib/data/expense_store.dart
lib/services/ (api_exception.dart, reminder_api_service.dart, reminder_local_service.dart, auth_service.dart)
lib/utils/ (validators.dart, format.dart, session.dart, category_style.dart, expense_filter.dart)
lib/widgets/ (termasuk auth_guard.dart)
lib/screens/
test/ (validators_test.dart, expense_store_test.dart, reminder_item_test.dart, reminder_service_test.dart, auth_service_test.dart, expense_filter_test.dart)
assets/data/reminders.json
docs/ (SECURITY_CHECKLIST.md, PRIVACY_NOTE.md, BAB9_LMS_Submission.md, ...)

## Alur Navigasi
Welcome (Sign In) dan Create Account saling terhubung dengan push/pop.
Login atau Registrasi yang berhasil mengarah ke Home Dashboard (Login dipanggil lewat pushReplacement, Registrasi lewat pushAndRemoveUntil).
Home Dashboard terhubung ke See All (Semua Pengeluaran) dan Tambah Pengeluaran.
Semua Pengeluaran terhubung ke form Tambah/Ubah Pengeluaran.
Bottom Navigation Bar menyediakan akses ke Home, Analytics, Tambah Pengeluaran (+), Budget, dan Settings.
Settings > Categories membuka screen Budget. Logout menghapus sesi lalu mengembalikan pengguna ke halaman Sign In dan membersihkan seluruh stack navigasi (tombol back tidak dapat membuka halaman yang sudah login).

## Skenario Uji
| No | Skenario | Aksi | Hasil yang diharapkan |
|---|---|---|---|
| 1 | Read data awal | Buka Home lalu See All | 5 data mock tampil, Total Spent Rp 810.000 |
| 2 | Create | (+) -> isi form valid -> Simpan | Kembali ke screen sebelumnya, data baru muncul di atas, SnackBar "Data berhasil ditambahkan" |
| 3 | Create tidak valid | (+) -> form kosong / nominal "20.000" -> Simpan | Pesan error di bawah input, SnackBar "Input belum valid", data tidak bertambah |
| 4 | Update | See All -> ikon pensil -> ubah nominal -> Simpan Perubahan | Data berubah, total ikut berubah, SnackBar "Data berhasil diperbarui" |
| 5 | Delete | See All -> ikon tempat sampah -> Hapus | Data hilang, SnackBar "Data berhasil dihapus" |
| 6 | Batal hapus | Ikon tempat sampah -> Batal | Data tetap ada |
| 7 | Empty state | Hapus seluruh pengeluaran | Muncul pesan data kosong, Home menampilkan Rp 0 |
| 8 | CRUD kategori | Budget -> + Add Category -> isi -> Simpan; ubah; hapus | Kartu muncul / berubah / hilang disertai SnackBar |
| 9 | Nama kategori kembar | Tambah kategori "rent" | Pesan error "Nama kategori sudah ada" |
| 10 | Hapus kategori terpakai | Hapus "Rent" saat masih ada pengeluaran Rent | SnackBar penjelasan, kategori tidak terhapus |
| 11 | Analytics | Buka Analytics setelah tambah/hapus data | Grafik mingguan dan donat ikut berubah |
| 12 | Navigasi tetap berjalan | Pindah antar tab, buka See All lalu Kembali | Tidak ada error |
| 13 | Form BAB 6 tetap berjalan | Uji Sign In / Create Account dengan input kosong dan valid | Validasi dan feedback tetap berfungsi |

Uji otomatis (logika CRUD dan validator):
flutter test

## API/Data Extension v1.1 (BAB 8)

Fitur baru: **Pengingat Keuangan** - daftar pengingat keuangan (mis. bayar kos, beli kuota) yang diambil dari REST API atau local JSON. Dibuka dari kartu "Pengingat Keuangan" di Home atau menu "Pengingat Keuangan" di Settings. Data ini terpisah dari data pengeluaran (ExpenseStore) sehingga CRUD v0.3 tidak terganggu.

### Sumber Data v1.1
| Sumber | Lokasi | Keterangan |
|---|---|---|
| REST API publik (utama) | https://jsonplaceholder.typicode.com/todos | Method GET, tanpa API key/token/autentikasi. Dibatasi 10 data pertama. Isi data adalah teks contoh dari JSONPlaceholder. |
| Local JSON (cadangan) | assets/data/reminders.json | Dipakai jika internet terbatas atau API tidak dapat diakses. Data contoh buatan sendiri. |

Pengguna dapat berpindah sumber lewat tombol REST API / Local JSON di screen Pengingat Keuangan.

### Struktur JSON Singkat
REST API (list objek):
{ "userId": 1, "id": 1, "title": "delectus aut autem", "completed": false }

Local JSON (list objek):
{ "id": 1, "title": "Bayar kos bulanan", "description": "Jatuh tempo tanggal 5, siapkan Rp 700.000", "completed": false }

| Field JSON | Atribut ReminderItem |
|---|---|
| id | id (int) |
| title | title (String) |
| description (hanya local JSON) | description (String). Pada REST API dibuat dari completed: "Status: selesai" / "Status: belum selesai" |
| completed | completed (bool) |
| userId | tidak dipakai |

### Struktur Kode Tambahan
lib/models/reminder_item.dart (model hasil parsing JSON, semua field final / read-only)
lib/services/api_exception.dart (error dengan pesan aman)
lib/services/reminder_api_service.dart (http.get + timeout 10 detik + parsing)
lib/services/reminder_local_service.dart (rootBundle.loadString + parsing)
lib/screens/reminder_page.dart (FutureBuilder + 4 state)
assets/data/reminders.json
test/reminder_item_test.dart, test/reminder_service_test.dart

Alur request-response: ReminderPage memanggil ReminderApiService.fetchReminders() -> http.get ke endpoint -> server membalas status 200 + body JSON -> jsonDecode -> tiap objek diubah menjadi ReminderItem.fromJson -> FutureBuilder menampilkan hasilnya. Untuk Local JSON: rootBundle.loadString -> jsonDecode -> ReminderItem.fromJson.

### Loading, Error, dan Empty State
| State | Kondisi | Tampilan |
|---|---|---|
| Loading | ConnectionState.waiting | CircularProgressIndicator + teks "Memuat data..." |
| Error | snapshot.hasError (timeout, status bukan 200, tidak ada koneksi, JSON tidak valid) | Ikon + "Data gagal dimuat." + pesan penyebab + tombol Coba Lagi + tombol Pakai Data Lokal |
| Empty | Data berhasil dimuat tetapi list kosong | Ikon + "Belum ada data tersedia." + tombol Muat Ulang |
| Data | List berisi data | ListView kartu pengingat (+ pull-to-refresh dan tombol refresh) |

### Cara Menguji State (Chrome)
| No | Skenario | Aksi | Hasil yang diharapkan |
|---|---|---|---|
| 14 | Data REST API | Home -> Pengingat Keuangan -> REST API (internet aktif) | 10 data dari JSONPlaceholder tampil |
| 15 | Data Local JSON | Pilih Local JSON | 4 pengingat dari assets/data/reminders.json tampil |
| 16 | Loading | Ketuk ikon refresh | Indikator "Memuat data..." tampil sesaat |
| 17 | Error | Matikan internet (atau ubah URL sementara ke alamat yang tidak ada), pilih REST API | Pesan "Data gagal dimuat." + tombol Coba Lagi dan Pakai Data Lokal |
| 18 | Coba Lagi / data lokal | Ketuk Coba Lagi (internet kembali) atau Pakai Data Lokal | Data tampil |
| 19 | Empty | Ubah sementara isi reminders.json menjadi [], jalankan ulang, pilih Local JSON | "Belum ada data tersedia." + tombol Muat Ulang (kembalikan file setelah uji) |
| 20 | Fitur lama | Uji CRUD pengeluaran, budget, form Sign In | Tetap berjalan seperti v0.3 |

Uji otomatis (parsing dan service, tanpa internet):
flutter test

### Kendala dan Solusi
[ISI SENDIRI sesuai pengalaman nyata. Contoh bentuk pencatatan:]
| Kendala | Solusi |
|---|---|
| [mis. data API gagal dimuat saat internet tidak stabil] | Timeout 10 detik, error state dengan tombol Coba Lagi, dan alternatif Local JSON |
| [mis. asset JSON tidak terbaca] | Memeriksa indentasi flutter: / assets: di pubspec.yaml lalu flutter pub get |
| [mis. nama model bentrok dengan ExpenseItem] | Memakai nama ReminderItem untuk model hasil parsing JSON |

### Rencana Menuju BAB 9 (Security/Login Module v1.2)
Mengganti login simulasi dengan validasi login yang lebih ketat, tidak menyimpan password/credential di source code, menjaga privasi data pengguna pada log, dan membatasi akses fitur setelah login.

## Security/Login Module v1.2 (BAB 9)

Aplikasi yang sama dari v1.1 diperluas dengan login simulasi, validasi input, proteksi akses sederhana, catatan privasi, dan security checklist. CRUD, form, dan fitur Pengingat Keuangan tidak diubah.

### Jenis Login
**Simulasi login** (bukan autentikasi produksi). Pemeriksaan dilakukan oleh `AuthService` (lib/services/auth_service.dart) tanpa backend. Perbedaan dengan autentikasi produksi: pada produksi password di-hash dan diverifikasi di server, sesi/token dikelola dengan aman, dan percobaan login dibatasi. Pada simulasi ini semuanya hanya di memori aplikasi.

### Akun Uji (HANYA untuk pembelajaran)
| Email | Password |
|---|---|
| user@example.com | password123 |

Akun di atas adalah **akun dummy untuk uji pembelajaran, bukan akun nyata**. Jangan memakai password pribadi. Nilai dapat diganti tanpa mengubah kode:
flutter run -d chrome --dart-define=DEMO_EMAIL=email@contoh.com --dart-define=DEMO_PASSWORD=sandi-uji-lain
Selain akun uji, akun hasil Create Account dapat dipakai login selama aplikasi belum dimuat ulang (disimpan di memori saja).

### Alur Login
Sign In -> validasi form -> AuthService.login (jeda 1 detik, tombol menampilkan loading dan dinonaktifkan) -> berhasil: UserSession.signIn, SnackBar "Login berhasil", Home (pushReplacement) | gagal: SnackBar "Email atau password salah" dan pesan di layar | error tak terduga: "Login gagal. Silakan coba lagi."
Pesan gagal sengaja sama untuk email salah maupun password salah agar tidak membocorkan informasi akun.

### Validasi Input dan Feedback
| Input | Aturan | Pesan |
|---|---|---|
| Email | Wajib diisi, ada "@" dan domain | "Email tidak boleh kosong" / "Format email belum sesuai" |
| Password | Wajib diisi, minimal 6 karakter | "Password tidak boleh kosong" / "Password minimal 6 karakter" |
| Konfirmasi password (Create Account) | Wajib dan sama dengan password | "Konfirmasi password tidak sama" |
| Email sudah dipakai (Create Account) | - | SnackBar "Email sudah terdaftar" |

Validasi email di sini masih dasar (untuk pembelajaran). Pada aplikasi nyata validasi harus lebih kuat dan diulang di sisi server.

### Password Field, Sesi, dan Logout
- Password memakai obscureText dengan tombol tampilkan/sembunyikan.
- UserSession hanya menyimpan nama tampilan dan status login. Email dan password tidak disimpan di sesi.
- Logout (Settings): UserSession.signOut() lalu pushAndRemoveUntil ke Login, sehingga tombol back tidak dapat kembali ke halaman yang sudah login.
- Proteksi akses simulatif: semua screen berisi data (Home, Semua Pengeluaran, Form, Budget, Analytics, Settings, Pengingat Keuangan/API) memeriksa UserSession.isLoggedIn dan mengalihkan ke Login bila belum login (LoginRedirect di lib/widgets/auth_guard.dart). Ini belum proteksi route produksi.

### Catatan Privasi Dasar
Ringkasan ada di menu Settings > Privasi & Keamanan dan versi lengkap di docs/PRIVACY_NOTE.md.
| Aspek | Isi |
|---|---|
| Data yang digunakan | Email/username simulatif dan password dummy untuk latihan login. Data pengeluaran adalah data contoh. |
| Tujuan penggunaan | Melatih alur login, validasi input, dan navigasi setelah login. |
| Data yang tidak dikumpulkan | Data pribadi nyata, password asli, token, atau API key. |
| Risiko | Credential asli di kode/repository publik dapat disalahgunakan; password tercetak di log dapat bocor. |
| Langkah pencegahan | Data dummy, obscureText, tidak mencetak password ke console, sesi tanpa email/password, tidak memasukkan data sensitif ke AI tools. |

### Security Checklist (ringkasan)
Lengkap beserta catatan di docs/SECURITY_CHECKLIST.md.
| No | Aspek | Status |
|---|---|---|
| 1 | Validasi input | Ya |
| 2 | Feedback pengguna | Ya |
| 3 | Password field | Ya |
| 4 | Credential di kode | Ya (hanya akun dummy yang diberi label jelas; dapat diganti lewat --dart-define) |
| 5 | Log/debug | Ya (tidak ada print/debugPrint) |
| 6 | Repository | Ya (periksa ulang sebelum push) |
| 7 | AI usage | Ya (tanpa data sensitif; verifikasi sendiri) |
| 8 | Privasi | Ya |

Risiko yang diketahui dan diterima karena konteks pembelajaran: akun uji dummy tertulis di kode dan README; password akun hasil Create Account disimpan apa adanya di memori (tidak di-hash, hilang saat dimuat ulang); belum ada pembatasan percobaan login; validasi email masih dasar.

### Skenario Uji v1.2 (Chrome)
| No | Skenario | Aksi | Hasil yang diharapkan |
|---|---|---|---|
| 21 | Input kosong | Sign In tanpa isi apa pun | Pesan error di bawah kedua field, SnackBar "Input belum valid" |
| 22 | Email tidak valid | Isi "abc" atau "user@" | "Format email belum sesuai" |
| 23 | Password terlalu pendek | Isi "123" | "Password minimal 6 karakter" |
| 24 | Login gagal | user@example.com + password salah | Loading sesaat, SnackBar "Email atau password salah", tetap di halaman login |
| 25 | Login berhasil | user@example.com / password123 | Loading, SnackBar "Login berhasil", Home "Welcome, User" |
| 26 | Password disembunyikan | Ketik password lalu ketuk ikon mata | Teks tersembunyi / tampil bergantian |
| 27 | Create Account | Isi data valid dengan email baru | Masuk ke Home; setelah Logout, email baru dapat dipakai login |
| 28 | Email kembar | Create Account dengan user@example.com | SnackBar "Email sudah terdaftar" |
| 29 | Konfirmasi password beda | Isi konfirmasi berbeda | "Konfirmasi password tidak sama" |
| 30 | Logout | Settings -> Logout | Kembali ke Sign In; tombol back tidak membuka Home |
| 31 | Catatan privasi | Settings -> Privasi & Keamanan | Dialog catatan privasi tampil |
| 32 | Fitur lama | CRUD pengeluaran, Budget, Analytics, Pengingat Keuangan setelah login | Tetap berjalan seperti v1.1 |

Uji otomatis: flutter test (termasuk test/auth_service_test.dart).

### Kendala dan Solusi
[ISI SENDIRI sesuai pengalaman nyata. Contoh bentuk pencatatan:]
| Kendala | Solusi |
|---|---|
| [mis. SnackBar/navigasi error setelah await] | Memeriksa mounted sebelum memakai context |
| [mis. tombol back masih membuka halaman login] | Memakai pushReplacement / pushAndRemoveUntil |

### Bukti Running v1.2
[ISI link screenshot/video: halaman login, validasi, login gagal, login berhasil, password tersembunyi, logout, catatan privasi.]


## Feature Enhancement v1.3 (BAB 10)

### Fitur Pilihan yang Ditambahkan
**Cari, Filter Kategori, dan Urutkan** pada screen Semua Pengeluaran (See All).

| Aspek | Isi |
|---|---|
| Kategori fitur | **Ringan** (search, filter, sort; tanpa perangkat khusus dan tanpa layanan eksternal) |
| Alasan pemilihan | Aplikasi mencatat pengeluaran yang terus bertambah. Tanpa cari dan filter, pengguna harus menggulir seluruh daftar untuk menemukan satu catatan atau melihat satu kategori. Fitur ini langsung mendukung tema aplikasi (memantau pengeluaran). |
| Manfaat bagi pengguna | Menemukan catatan lebih cepat (mis. "makan"), melihat pengeluaran per kategori (mis. hanya Rent), dan mengurutkan berdasarkan nominal terbesar untuk mengetahui pengeluaran terboros. Total yang tampil ikut menyesuaikan hasil filter. |
| Device-neutral | Hanya memakai widget Flutter standar (TextField, ChoiceChip, PopupMenuButton). Tidak butuh kamera, lokasi, sensor, emulator, internet, atau layanan berbayar. Berjalan di Flutter Web/Chrome. |

### Matriks Pemilihan Fitur
| Pertanyaan | Ya | Tidak | Catatan |
|---|---|---|---|
| Mendukung tema aplikasi? | Ya | | Pelacak pengeluaran perlu cara menemukan catatan. |
| Membantu pengguna? | Ya | | Cari, filter, dan urutkan mempercepat membaca riwayat. |
| Dapat dibuat dalam waktu terbatas? | Ya | | Satu util logika + perubahan satu screen. |
| Bisa berjalan di Flutter Web/Chrome? | Ya | | Tanpa dependency baru. |
| Tidak merusak fitur lama? | Ya | | ExpenseStore tidak diubah; logika dipisah di util baru. |
| Dapat diuji dengan skenario sederhana? | Ya | | Logika berupa fungsi murni + skenario manual. |

### Cara Menggunakan
1. Login, lalu buka Home dan ketuk **See All**.
2. **Cari**: ketik kata kunci pada kolom "Cari pengeluaran atau kategori" (hasil langsung berubah). Ketuk ikon X untuk menghapus kata kunci.
3. **Filter kategori**: ketuk salah satu chip kategori (Semua, Food & Dining, Rent, dan seterusnya).
4. **Urutkan**: ketuk ikon urut di sebelah kolom cari, pilih Terbaru, Terlama, Nominal terbesar, atau Nominal terkecil.
5. **Reset**: ketuk "Reset filter" (muncul saat filter aktif) atau tombol "Reset Filter" pada pesan "Data tidak ditemukan".

Aturan: pencarian tidak membedakan huruf besar/kecil, mengabaikan spasi di tepi kata kunci, dan mencocokkan nama pengeluaran atau nama kategori. Pencarian, filter, dan urutan dapat dipadukan. Tombol ubah dan hapus tetap berfungsi pada hasil yang sudah difilter.

### Struktur Kode
| File | Peran |
|---|---|
| lib/utils/expense_filter.dart | ExpenseSort (4 pilihan urutan) dan ExpenseFilter.apply(): fungsi murni cari + filter + urut. Tidak mengubah list asli. |
| lib/screens/expense_list_page.dart | Diubah menjadi StatefulWidget. State: kata kunci, kategori terpilih, urutan. Tetap memakai ListenableBuilder sehingga data otomatis ikut berubah setelah tambah/ubah/hapus. |
| test/expense_filter_test.dart | 18 unit test logika cari, filter, urut, dan keamanan data. |

Alur: ketikan/ketukan pengguna -> setState mengubah _query / _category / _sort -> ListenableBuilder membangun ulang -> ExpenseFilter.apply(store.expenses, ...) -> ListView menampilkan hasil. Jika hasil kosong tampil empty state "Data tidak ditemukan" dengan tombol Reset Filter. Jika kategori terpilih dihapus atau diganti nama, filter otomatis kembali ke "Semua".


### Fitur Lama v1.2
Fitur login, validasi, proteksi akses, CRUD pengeluaran/budget, Analytics, dan Pengingat Keuangan tidak diubah. Satu-satunya screen yang berubah adalah Semua Pengeluaran; ExpenseStore tidak diubah (test lamanya tetap lulus).

### Catatan Privasi dan Keamanan
Fitur ini hanya mengolah data contoh yang sudah ada di memori. Tidak ada data baru, data sensitif, atau permintaan jaringan tambahan. Kata kunci pencarian tidak disimpan dan tidak dicetak ke log.

### Kendala dan Solusi
| Kendala | Solusi |
|---|---|
| [ daftar tidak berubah saat mengetik] | Memanggil setState di onChanged |
| [ kategori terhapus saat masih dipilih di filter] | Filter dianggap "Semua" bila kategori sudah tidak ada |

## Fitur Utama
Navigasi antar screen menggunakan Navigator.push, Navigator.pop, MaterialPageRoute, dan Bottom Navigation Bar.
Validasi form menggunakan Form, GlobalKey<FormState>, TextFormField, dan fungsi validator khusus.
CRUD pengeluaran dan kategori budget dengan local/mock data (List) dan ChangeNotifier.
Visualisasi data pengeluaran dan anggaran dengan komponen UI kustom (grafik dihitung dari data).
Cari, filter kategori, dan urutkan daftar pengeluaran (v1.3).

## Cara Menjalankan
flutter pub get
flutter run -d chrome

## Catatan Penggunaan AI
Lihat AI_USAGE.md.

## Catatan Keamanan Data
Seluruh data dalam aplikasi adalah data simulasi (mock data) dan tidak memuat data pribadi nyata, password asli, token, API key, credential layanan asli, atau data sensitif lain. Login adalah simulasi dengan akun dummy yang diberi label jelas; email dan password tidak disimpan di sesi dan tidak dicetak ke console.
Pada v1.1, endpoint yang dipakai adalah API publik latihan tanpa autentikasi, dan data local JSON hanya data contoh. Folder .dart_tool/ dan build/ (berisi profil Chrome lokal) sudah diabaikan oleh .gitignore dan tidak boleh di-commit atau di-zip untuk dikumpulkan.

