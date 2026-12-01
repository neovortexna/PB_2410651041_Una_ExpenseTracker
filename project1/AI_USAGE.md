## CATATAN PENGGUNAAN AI

Proyek: Expense Tracker (Flutter/Dart)
Milestone: Navigation v0.1 (BAB 5), Form & Validation v0.2 (BAB 6), dan Data Module v0.3 (BAB 7)


## TOOL AI YANG DIGUNAKAN
Claude (Anthropic) melalui claude.ai.

## PERAN AI

L1 Explainer: Menjelaskan modul BAB 5-7 dan konsep dasar Flutter (Form, GlobalKey, TextFormField, validator, TextEditingController, dispose, mounted, setState).
L2 Reviewer: Meninjau kesesuaian proyek dengan modul dan UI Blueprint.

## TUJUAN PENGGUNAAN

Menganalisis kekurangan proyek.
Menerjemahkan UI Blueprint menjadi kode Flutter.
Membuat scaffolding form tervalidasi dan navigasi screen.
Menyusun draf dokumentasi (README, CHANGELOG, AI_USAGE).


## CATATAN PENGGUNAAN AI - BAB 7 (Data Module v0.3)

Tool AI yang Digunakan: Claude (Anthropic) melalui claude.ai.
Peran AI: L2 Scaffolder dan L3 Reviewer.
Tujuan Penggunaan: Menyusun struktur awal model data, ExpenseStore (list + ChangeNotifier), CRUD pengeluaran dan kategori budget, empty state, dialog konfirmasi hapus, unit test CRUD, serta draf README dan CHANGELOG.
Bagian yang Dibantu: lib/models/, lib/data/expense_store.dart, expense_form_page.dart (mode tambah/ubah), expense_list_page.dart, budget_page.dart, home_page.dart, analytics_page.dart, widget EmptyState/confirmDelete, test/, README.md, CHANGELOG.md.
Saran AI yang Digunakan: Pemisahan model/data/screens/widgets; ExpenseStore berbasis ChangeNotifier + ListenableBuilder agar semua screen sinkron; kategori yang masih dipakai tidak boleh dihapus; rename kategori ikut memperbarui pengeluaran.
Verifikasi oleh AI: Logika ExpenseStore dan validator diuji dengan Dart SDK (25 unit test lulus pada sandbox dengan Flutter diganti shim sederhana). Tampilan UI belum dijalankan oleh AI di Flutter/Chrome, sehingga wajib diuji sendiri oleh mahasiswa.

Modifikasi atau Verifikasi Mahasiswa: [ISI SENDIRI - apa yang diubah, dijalankan, dan diuji di Chrome, misalnya skenario uji pada README]
Bagian yang Saya Pahami: [ISI SENDIRI - misalnya alur tambah/ubah/hapus data di ExpenseStore, fungsi notifyListeners dan ListenableBuilder, empty state, SnackBar]
Status Akhir: [selesai / belum selesai / perlu revisi]

Catatan keamanan: tidak ada data pribadi, API key, token, atau credential yang dimasukkan ke AI maupun repository. Seluruh data adalah mock data.


## CATATAN PENGGUNAAN AI - BAB 8 (API/Data Extension v1.1)

Tool AI yang Digunakan: Claude (Anthropic) melalui claude.ai.
Tanggal Penggunaan: 2026-11-26.
Peran AI: L2 Scaffolder dan L3 Reviewer.
Tujuan Penggunaan: Menyesuaikan project Expense Tracker dengan modul BAB 8: menentukan sumber data, menyusun struktur awal model ReminderItem, service REST API dan local JSON, screen dengan loading/error/empty state, unit test parsing dan service, serta draf README, CHANGELOG, dan isian online text.
Bagian yang Dibantu: lib/models/reminder_item.dart, lib/services/, lib/screens/reminder_page.dart, assets/data/reminders.json, penambahan akses di home_page.dart dan settings_page.dart, pubspec.yaml, izin INTERNET Android, test/reminder_*.dart, README.md, CHANGELOG.md, docs/BAB8_LMS_Submission.md.
Prompt atau Instruksi Utama: Menyesuaikan project Expense Tracker dengan modul BAB 8 dan instruksi pengerjaan, serta menjawab format online text.
Ringkasan Jawaban AI: Menambahkan fitur Pengingat Keuangan sebagai screen baru pada aplikasi yang sama (tanpa mengubah CRUD v0.3); sumber data REST API JSONPlaceholder /todos dengan cadangan local JSON; model dibuat fleksibel membaca field description dan completed; service memakai timeout 10 detik dan ApiException berpesan aman.
Verifikasi oleh AI: Kode ditinjau secara manual terhadap modul. AI TIDAK menjalankan Flutter/Chrome maupun flutter test, sehingga seluruh tampilan, request API, dan unit test wajib dijalankan sendiri oleh mahasiswa.

Modifikasi atau Verifikasi Mahasiswa: [ISI SENDIRI - apa yang diubah, dijalankan, dan diuji di Chrome, misalnya skenario 14-20 pada README]
Bagian yang Saya Pahami: [ISI SENDIRI - misalnya alur request-response, jsonDecode dan fromJson, FutureBuilder, penanganan error, perbedaan model ReminderItem dan ExpenseItem]
Bagian yang Masih Perlu Saya Pelajari: [ISI SENDIRI]
Status Akhir: [selesai / belum selesai / perlu revisi]

Catatan keamanan: tidak ada data pribadi, API key, token, credential, atau endpoint privat yang dimasukkan ke AI maupun repository. Endpoint adalah API publik tanpa autentikasi dan seluruh data adalah data contoh.


## CATATAN PENGGUNAAN AI - BAB 9 (Security/Login Module v1.2)

Tool AI yang Digunakan: Claude (Anthropic) melalui claude.ai.
Tanggal Penggunaan: 2026-12-01.
Peran AI: L2 Scaffolder dan L3 Reviewer (review risiko keamanan dasar).
Tujuan Penggunaan: Memeriksa kesesuaian project v1.1 dengan modul BAB 9, lalu menyusun login simulasi (AuthService), loading dan feedback login, status sesi, proteksi akses sederhana, logout yang menghapus sesi, catatan privasi, security checklist, unit test, serta draf README, CHANGELOG, dan format LMS.
Bagian yang Dibantu: lib/services/auth_service.dart, lib/utils/session.dart, lib/widgets/auth_guard.dart, login_page.dart, register_page.dart, settings_page.dart, penambahan pemeriksaan sesi di screen berisi data, test/auth_service_test.dart, test/validators_test.dart, pubspec.yaml, README.md, CHANGELOG.md, docs/SECURITY_CHECKLIST.md, docs/PRIVACY_NOTE.md, docs/BAB9_LMS_Submission.md.
Prompt atau Instruksi Utama: Memeriksa apakah project sudah sesuai modul BAB 9; jika belum, menyesuaikan dan mengimplementasikannya pada project Expense Tracker.
Ringkasan Jawaban AI: Temuan awal: login lama menerima email/password apa pun yang formatnya benar (tidak ada pemeriksaan kredensial, tidak ada feedback login gagal, tidak ada loading), logout tidak menghapus sesi, pesan status menampilkan email di layar, serta belum ada catatan privasi, security checklist, dan dokumentasi v1.2. Perbaikan: AuthService simulasi, loading dan feedback, UserSession tanpa email/password, LoginRedirect, logout menghapus sesi, dan dokumentasi.
Verifikasi oleh AI: Logika AuthService, UserSession, dan Validators dijalankan dengan Dart SDK (22 pemeriksaan lulus) dan sintaks seluruh file Dart diperiksa. AI TIDAK menjalankan Flutter/Chrome maupun flutter test, sehingga tampilan UI, navigasi, dan flutter test wajib dijalankan sendiri oleh mahasiswa.

Modifikasi atau Verifikasi Mahasiswa: [ISI SENDIRI - apa yang diubah, dijalankan, dan diuji di Chrome, misalnya skenario 21-32 pada README]
Bagian yang Saya Pahami: [ISI SENDIRI - misalnya perbedaan login simulasi dan produksi, alur AuthService.login, validasi, mengapa pesan gagal tidak membedakan email/password, risiko hardcoded credential, fungsi mounted, pushReplacement vs pushAndRemoveUntil, catatan privasi]
Bagian yang Masih Perlu Saya Pelajari: [ISI SENDIRI]
Status Akhir: [selesai / belum selesai / perlu revisi]

Catatan keamanan: tidak ada password pribadi, data pengguna nyata, API key, token, credential, atau endpoint privat yang dimasukkan ke AI maupun repository. Akun uji user@example.com / password123 adalah data dummy untuk pembelajaran.


## CATATAN PENGGUNAAN AI - BAB 10 (Feature Enhancement v1.3)

Tool AI yang Digunakan: Claude (Anthropic) melalui claude.ai.
Tanggal Penggunaan: 2026-12-01.
Peran AI: L2 Scaffolder dan L3 Reviewer.
Tujuan Penggunaan: Memilih fitur pilihan yang relevan dengan tema aplikasi (menimbang matriks pemilihan fitur modul), menyusun logika cari/filter/urut, mengubah screen Semua Pengeluaran, membuat unit test, serta draf README, CHANGELOG, dan format LMS.
Bagian yang Dibantu: lib/utils/expense_filter.dart, lib/screens/expense_list_page.dart, test/expense_filter_test.dart, pubspec.yaml (versi), settings_page.dart (teks versi), README.md, CHANGELOG.md, docs/BAB10_LMS_Submission.md.
Prompt atau Instruksi Utama: Mengimplementasikan modul BAB 10 pada project Expense Tracker v1.2.
Ringkasan Jawaban AI: Memilih fitur ringan "cari + filter kategori + urutkan" pada daftar pengeluaran karena paling relevan dan device-neutral. Logika dipisah sebagai fungsi murni (ExpenseFilter) agar mudah diuji dan tidak mengubah ExpenseStore; screen dibuat StatefulWidget dengan state kata kunci, kategori, dan urutan.
Verifikasi oleh AI: Logika ExpenseFilter dan test lama (validator, AuthService, ExpenseStore) dijalankan dengan Dart SDK memakai shim sederhana pengganti flutter_test (56 test lulus) dan sintaks seluruh file Dart diperiksa. AI TIDAK menjalankan Flutter/Chrome maupun flutter test asli, sehingga tampilan UI (kolom cari, chip, menu urut, empty state) dan seluruh skenario 33-44 wajib diuji sendiri oleh mahasiswa.

Modifikasi atau Verifikasi Mahasiswa: [ISI SENDIRI - apa yang diubah, dijalankan, dan diuji di Chrome, misalnya skenario 33-44 pada README]
Bagian yang Saya Pahami: [ISI SENDIRI - misalnya alur setState -> ListenableBuilder -> ExpenseFilter.apply -> ListView, fungsi where/contains/sort, mengapa logika dipisah dari widget, empty state pencarian, alasan memilih fitur ringan]
Bagian yang Masih Perlu Saya Pelajari: [ISI SENDIRI]
Status Akhir: [selesai / belum selesai / perlu revisi]

Catatan keamanan: tidak ada password pribadi, data pengguna nyata, API key, token, credential, atau endpoint privat yang dimasukkan ke AI maupun repository. Seluruh data adalah data contoh.
