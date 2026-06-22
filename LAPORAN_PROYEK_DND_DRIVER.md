# PERANCANGAN DAN IMPLEMENTASI APLIKASI DND DRIVE PARTNER BERBASIS FLUTTER MENGGUNAKAN SUPABASE DAN GOOGLE MAPS

MATA KULIAH TEKNOLOGI WEB SERVICE

Kelompok 2

15230243 - Haidar Aslam  
15230130 - Dimas Maulana Putra  
15230230 - Febrian Ahmad Fatoni  
15230253 - Hilda Aprilya Ningsih  
15230202 - Muhammad Rafly

Program Studi Informatika  
Fakultas Teknik dan Informatika  
Universitas Bina Sarana Informatika  
Depok  
2026

---

# KATA PENGANTAR

Puji syukur kami panjatkan ke hadirat Tuhan Yang Maha Esa karena atas rahmat dan karunia-Nya, laporan proyek yang berjudul **"Perancangan dan Implementasi Aplikasi DND Drive Partner Berbasis Flutter Menggunakan Supabase dan Google Maps"** ini dapat diselesaikan dengan baik.

Laporan ini disusun untuk memenuhi tugas Mata Kuliah Teknologi Web Service pada Program Studi Informatika, Fakultas Teknik dan Informatika, Universitas Bina Sarana Informatika. Proyek ini membahas perancangan dan implementasi aplikasi partner pengemudi yang dapat digunakan untuk registrasi akun, login, membuka sesi kerja, mengatur pesanan searah, mengelola profil, melihat saldo, mengajukan penarikan bank, mengirim feedback, dan mengakses notifikasi.

Perkembangan teknologi mobile dan web service mendorong kebutuhan aplikasi yang dapat terhubung dengan backend secara cepat dan fleksibel. Oleh karena itu, aplikasi ini dibangun menggunakan Flutter sebagai framework frontend dan Supabase sebagai backend database berbasis layanan web. Integrasi ini diharapkan dapat memberikan gambaran penerapan web service pada aplikasi mobile dan web.

Kami menyadari bahwa laporan ini masih memiliki kekurangan. Oleh sebab itu, kritik dan saran yang membangun sangat kami harapkan agar laporan dan aplikasi ini dapat dikembangkan menjadi lebih baik.

Akhir kata, semoga laporan ini dapat memberikan manfaat dan menjadi referensi dalam memahami penerapan Flutter, Supabase, dan layanan web service pada pengembangan aplikasi.

---

# DAFTAR ISI

KATA PENGANTAR  
DAFTAR ISI  
DAFTAR GAMBAR  
DAFTAR TABEL  

BAB I PROJECT CHARTER  
1.1 Latar Belakang  
1.2 Permasalahan  
1.3 Tujuan dan Manfaat  
1.4 Deskripsi Produk  
1.5 Keuntungan yang Diharapkan  
1.6 Perencanaan Aktivitas Secara Umum  

BAB II PROJECT REPORT  
2.1 Metode Pengembangan Perangkat Lunak  
2.2 Tahap Pengembangan Perangkat Lunak  
2.3 Teknologi yang Digunakan  
2.4 Struktur Aplikasi  

BAB III PEMBAHASAN  
3.1 Analisis Aplikasi  
3.2 Analisis Masalah  
3.3 Analisis Kebutuhan  
3.4 Rancangan Algoritma  
3.5 Desain Database  
3.6 Software Architecture  
3.7 Spesifikasi Hardware dan Software  
3.8 User Interface  
3.9 Testing  
3.10 Support  

BAB IV PENUTUP  
4.1 Kesimpulan  
4.2 Saran  

DAFTAR PUSTAKA

---

# DAFTAR GAMBAR

Gambar 1. Tampilan Halaman Login  
Gambar 2. Tampilan Halaman Registrasi Akun  
Gambar 3. Tampilan Dashboard Driver  
Gambar 4. Tampilan Halaman Profil Saya  
Gambar 5. Tampilan Halaman Saldo Saya  
Gambar 6. Tampilan Halaman Pesanan Searah  
Gambar 7. Tampilan Halaman Feedback  
Gambar 8. Tampilan Halaman Notifikasi

---

# DAFTAR TABEL

Tabel 1. Spesifikasi Tabel Users  
Tabel 2. Spesifikasi Tabel Banks  
Tabel 3. Spesifikasi Tabel Withdrawal Requests  
Tabel 4. Spesifikasi Tabel Feedback Messages  
Tabel 5. Spesifikasi Tabel Order History  
Tabel 6. Spesifikasi Tabel Notifications  
Tabel 7. Spesifikasi Tabel Referral Invites

---

# BAB I

# PROJECT CHARTER

## 1.1 Latar Belakang

Perkembangan teknologi mobile dan layanan berbasis online membuat kebutuhan terhadap aplikasi operasional driver semakin meningkat. Dalam layanan transportasi atau pengantaran, driver membutuhkan aplikasi yang dapat membantu mengelola akun, membuka sesi kerja, menerima informasi operasional, mengatur tujuan, serta melakukan pengelolaan saldo dan penarikan ke bank.

DND Drive Partner dirancang sebagai aplikasi partner pengemudi berbasis Flutter yang dapat berjalan pada platform Android dan Web. Flutter dipilih karena mampu membangun antarmuka lintas platform dengan tampilan yang konsisten dan performa yang baik. Aplikasi ini juga menggunakan Supabase sebagai backend untuk menyimpan data pengguna, riwayat pesanan, pengajuan penarikan saldo, feedback, notifikasi, dan data pendukung lainnya.

Integrasi Google Maps digunakan untuk mendukung fitur peta pada halaman Pesanan Searah. Dengan fitur tersebut, driver dapat mengatur tujuan akhir, radius rute, dan preferensi pesanan. Aplikasi ini juga menerapkan penyimpanan lokal menggunakan Shared Preferences sebagai cadangan ketika koneksi ke Supabase belum tersedia atau tabel database belum siap.

Melalui proyek ini, penerapan Teknologi Web Service dapat dipahami melalui proses komunikasi antara aplikasi Flutter sebagai client dan Supabase sebagai layanan backend berbasis API.

## 1.2 Permasalahan

Permasalahan yang dibahas dalam proyek ini adalah:

1. Bagaimana merancang aplikasi driver berbasis Flutter yang dapat digunakan pada Android dan Web?
2. Bagaimana menghubungkan aplikasi Flutter dengan Supabase sebagai backend web service?
3. Bagaimana menyimpan data pengguna, dokumen, foto profil, feedback, penarikan saldo, notifikasi, dan riwayat pesanan?
4. Bagaimana membuat fitur operasional driver seperti status kerja, pesanan searah, saldo, dan bantuan?
5. Bagaimana menjalankan aplikasi melalui laptop sebagai server lokal agar dapat diakses oleh perangkat lain dalam jaringan Wi-Fi yang sama?

## 1.3 Tujuan dan Manfaat

### 1.3.1 Tujuan

Tujuan dari proyek ini adalah:

1. Membuat aplikasi DND Drive Partner berbasis Flutter.
2. Mengimplementasikan fitur registrasi, login, dan pengelolaan akun driver.
3. Menghubungkan aplikasi dengan Supabase sebagai database online.
4. Menyediakan fitur dashboard, status kerja, pesanan searah, saldo, penarikan bank, feedback, notifikasi, dan profil driver.
5. Menjalankan aplikasi melalui Flutter Web sehingga dapat diakses oleh HP atau laptop lain dalam satu jaringan lokal.

### 1.3.2 Manfaat

Manfaat dari proyek ini adalah:

1. Mempermudah driver dalam mengelola akun dan profil.
2. Membantu driver membuka sesi kerja dan mengatur preferensi pesanan searah.
3. Mempermudah pengajuan penarikan saldo ke bank.
4. Memberikan sarana feedback dan bantuan bagi pengguna.
5. Memberikan contoh penerapan Flutter dengan Supabase sebagai web service.

## 1.4 Deskripsi Produk

DND Drive Partner adalah aplikasi simulasi operasional driver yang memiliki beberapa fungsi utama, yaitu:

1. Manajemen Akun
   Pengguna dapat melakukan registrasi, login, mengubah password, mengelola profil, dan memilih foto profil.

2. Dashboard Driver
   Pengguna dapat melihat status kerja, membuka sesi kerja, dan mengakses menu fitur driver.

3. Pesanan Searah
   Driver dapat mengatur tujuan akhir, radius rute, preferensi jenis pesanan, dan menyimpan pengaturan tersebut ke riwayat.

4. Saldo dan Penarikan Bank
   Driver dapat memilih bank tujuan, mengisi nomor rekening, nama pemilik rekening, nominal penarikan, dan mengajukan penarikan.

5. Feedback dan Notifikasi
   Pengguna dapat mengirim feedback dan melihat notifikasi dari aplikasi.

6. Pengaturan
   Pengguna dapat mengakses profil, akun, bahasa, pengaturan notifikasi, pengaturan sistem, informasi, dan ketentuan layanan.

## 1.5 Keuntungan yang Diharapkan

Keuntungan yang diharapkan dari aplikasi ini adalah:

1. Efisiensi Operasional
   Driver dapat mengakses fitur utama dalam satu aplikasi sehingga kegiatan operasional menjadi lebih mudah.

2. Data Terpusat
   Data pengguna, feedback, riwayat pesanan, dan penarikan saldo dapat disimpan di Supabase.

3. Fleksibilitas Platform
   Aplikasi dapat dijalankan pada Android dan Web.

4. Kemudahan Akses Lokal
   Aplikasi dapat dijalankan melalui laptop sebagai server lokal sehingga perangkat lain dapat mengakses output aplikasi tanpa menerima kode program.

5. Cadangan Penyimpanan Lokal
   Beberapa data dapat tetap tersimpan secara lokal jika Supabase belum siap atau koneksi terganggu.

## 1.6 Perencanaan Aktivitas Secara Umum

Pengembangan aplikasi dilakukan secara bertahap sebagai berikut:

1. Minggu 1
   Analisis kebutuhan, penentuan fitur utama, dan pembuatan struktur awal aplikasi Flutter.

2. Minggu 2
   Pengembangan fitur login, registrasi akun, dashboard driver, dan koneksi Supabase.

3. Minggu 3
   Pengembangan fitur profil, foto profil, ubah password, pesanan searah, saldo, dan penarikan bank.

4. Minggu 4
   Pengembangan fitur feedback, notifikasi, pengaturan, bantuan, serta pengujian aplikasi.

5. Minggu 5
   Penyusunan laporan, perbaikan bug, dan finalisasi proyek.

---

# BAB II

# PROJECT REPORT

## 2.1 Metode Pengembangan Perangkat Lunak

Metode pengembangan yang digunakan adalah metode Agile. Metode Agile dipilih karena proses pengembangan aplikasi dilakukan secara bertahap dan fleksibel. Setiap fitur dikembangkan, diuji, kemudian diperbaiki sesuai kebutuhan.

Pendekatan Agile cocok digunakan pada proyek ini karena aplikasi DND Drive Partner memiliki banyak fitur yang saling berkembang, seperti login, profil, saldo, pesanan searah, dan notifikasi. Dengan Agile, setiap fitur dapat diselesaikan dalam iterasi kecil sehingga pengujian dapat dilakukan lebih cepat.

## 2.2 Tahap Pengembangan Perangkat Lunak

Tahapan pengembangan aplikasi adalah sebagai berikut:

1. Analisis Kebutuhan
   Mengidentifikasi fitur yang dibutuhkan oleh driver, seperti login, registrasi, dashboard, saldo, dan pesanan searah.

2. Perancangan Sistem
   Menentukan struktur halaman, alur navigasi, rancangan database, serta hubungan aplikasi dengan Supabase.

3. Pengembangan
   Membuat aplikasi menggunakan Flutter dan Dart, serta menghubungkan aplikasi dengan Supabase.

4. Pengujian
   Menguji fitur registrasi, login, ubah password, foto profil, penarikan saldo, feedback, dan pesanan searah.

5. Dokumentasi
   Menyusun laporan proyek dan file SQL pendukung untuk kebutuhan database Supabase.

## 2.3 Teknologi yang Digunakan

Teknologi yang digunakan dalam proyek ini adalah:

1. Flutter
   Framework utama untuk membangun aplikasi.

2. Dart
   Bahasa pemrograman yang digunakan pada Flutter.

3. Supabase
   Backend database online yang digunakan untuk menyimpan data aplikasi.

4. Google Maps Flutter
   Library untuk menampilkan peta pada fitur Pesanan Searah.

5. Shared Preferences
   Digunakan untuk penyimpanan lokal, seperti preferensi bahasa, notifikasi, data bank, dan cadangan data.

6. Image Picker
   Digunakan untuk memilih gambar dokumen dan foto profil dari galeri.

## 2.4 Struktur Aplikasi

Struktur utama aplikasi berada pada folder `lib`. File `main.dart` berfungsi sebagai pusat inisialisasi aplikasi, koneksi Supabase, model data, repository, dan pemanggilan halaman.

Beberapa file halaman utama:

1. `halaman_login.dart`
2. `halaman_daftar.dart`
3. `halaman_login_akun.dart`
4. `halaman_dashboard_driver.dart`
5. `halaman_akun_saya.dart`
6. `halaman_profil_saya.dart`
7. `halaman_saldo_saya.dart`
8. `halaman_pesanan_searah.dart`
9. `halaman_feedback.dart`
10. `halaman_notifikasi.dart`

---

# BAB III

# PEMBAHASAN

## 3.1 Analisis Aplikasi

Aplikasi DND Drive Partner merupakan aplikasi simulasi partner pengemudi yang memiliki fungsi utama untuk membantu driver mengelola aktivitas operasional. Aplikasi ini memiliki halaman login, registrasi, dashboard, profil, pengaturan akun, saldo, penarikan bank, pesanan searah, notifikasi, feedback, bantuan, dan informasi layanan.

Aplikasi dibuat dengan Flutter sehingga dapat berjalan pada Android dan Web. Backend menggunakan Supabase agar data dapat tersimpan secara online dan dapat diakses kembali oleh aplikasi.

## 3.2 Analisis Masalah

Beberapa masalah yang ingin diselesaikan oleh aplikasi ini adalah:

1. Driver membutuhkan aplikasi untuk mengelola akun dan sesi kerja.
2. Data pengguna perlu disimpan secara online agar tidak hanya berada di perangkat.
3. Driver membutuhkan fitur penarikan saldo ke bank.
4. Driver membutuhkan pengaturan pesanan searah agar dapat menentukan tujuan kerja.
5. Pengguna membutuhkan fitur feedback dan bantuan.
6. Aplikasi perlu dapat diuji dari perangkat lain tanpa harus mengirimkan kode program.

## 3.3 Analisis Kebutuhan

### 3.3.1 Kebutuhan Fungsional

Kebutuhan fungsional aplikasi adalah:

1. Pengguna dapat melakukan registrasi akun.
2. Pengguna dapat login menggunakan email atau nomor HP dan password.
3. Pengguna dapat mengubah password dengan memasukkan password lama.
4. Pengguna dapat memilih dan menyimpan foto profil.
5. Pengguna dapat membuka atau menutup sesi kerja.
6. Pengguna dapat mengatur pesanan searah.
7. Pengguna dapat melihat dan mengajukan penarikan saldo ke bank.
8. Pengguna dapat mengirim feedback.
9. Pengguna dapat melihat notifikasi.
10. Pengguna dapat mengakses menu pengaturan dan bantuan.

### 3.3.2 Kebutuhan Non-Fungsional

Kebutuhan non-fungsional aplikasi adalah:

1. Aplikasi memiliki tampilan yang sederhana dan mudah digunakan.
2. Aplikasi dapat berjalan pada Android dan Web.
3. Aplikasi dapat terhubung dengan Supabase sebagai backend.
4. Aplikasi dapat menyimpan data lokal sebagai cadangan.
5. Aplikasi memiliki validasi input pada form penting seperti registrasi, login, password, dan penarikan saldo.

## 3.4 Rancangan Algoritma

### 3.4.1 Alur Registrasi Akun

1. Pengguna membuka halaman daftar.
2. Pengguna mengisi nama, email, password, konfirmasi password, nomor HP, alamat, dan dokumen.
3. Sistem memvalidasi input.
4. Jika valid, sistem menyimpan data ke tabel `users` Supabase.
5. Jika berhasil, pengguna diarahkan ke dashboard.

### 3.4.2 Alur Login

1. Pengguna memasukkan email atau nomor HP.
2. Sistem mencari akun pada tabel `users`.
3. Jika akun ditemukan, pengguna memasukkan password.
4. Sistem membandingkan password dengan data yang tersimpan.
5. Jika sesuai, pengguna diarahkan ke dashboard.

### 3.4.3 Alur Ubah Password

1. Pengguna membuka halaman Akun Saya.
2. Pengguna memilih menu Ubah Password.
3. Pengguna memasukkan password lama, password baru, dan konfirmasi password baru.
4. Sistem memvalidasi password lama.
5. Jika valid, password baru disimpan ke Supabase.

### 3.4.4 Alur Penarikan Saldo

1. Pengguna membuka halaman Saldo Saya.
2. Pengguna memilih bank tujuan.
3. Pengguna mengisi nomor rekening, nama pemilik rekening, dan nominal penarikan.
4. Sistem memvalidasi data.
5. Data penarikan disimpan ke tabel `withdrawal_requests`.
6. Jika Supabase belum siap, data disimpan ke penyimpanan lokal.

### 3.4.5 Alur Pesanan Searah

1. Pengguna membuka halaman Pesanan Searah.
2. Pengguna mengaktifkan mode pesanan searah.
3. Pengguna memasukkan tujuan akhir.
4. Pengguna mengatur radius dan jenis pesanan.
5. Sistem menyimpan data ke tabel `order_history` atau penyimpanan lokal.

## 3.5 Desain Database

Database menggunakan Supabase. Tabel utama yang digunakan adalah sebagai berikut:

### Tabel 1. Users

| Nama Atribut | Tipe Data | Keterangan |
|---|---|---|
| id | uuid/text | Primary Key |
| name | text | Nama pengguna |
| email | text | Email pengguna |
| password | text | Password pengguna |
| phone | text | Nomor HP |
| role | text | Role pengguna |
| address | text | Alamat pengguna |
| ktp_image_path | text | Data/path dokumen KTP |
| sim_image_path | text | Data/path dokumen SIM |
| stnk_image_path | text | Data/path dokumen STNK |
| npwp_number | text | Nomor NPWP |
| profile_image_data | text | Data foto profil |
| created_at | timestamptz | Waktu dibuat |

### Tabel 2. Banks

| Nama Atribut | Tipe Data | Keterangan |
|---|---|---|
| id | uuid | Primary Key |
| code | text | Kode bank |
| name | text | Nama bank |
| is_active | boolean | Status aktif bank |
| created_at | timestamptz | Waktu dibuat |

### Tabel 3. Withdrawal Requests

| Nama Atribut | Tipe Data | Keterangan |
|---|---|---|
| id | uuid | Primary Key |
| user_id | text | ID pengguna |
| bank_code | text | Kode bank tujuan |
| account_number | text | Nomor rekening |
| account_name | text | Nama pemilik rekening |
| amount | numeric | Nominal penarikan |
| status | text | Status penarikan |
| created_at | timestamptz | Waktu pengajuan |

### Tabel 4. Feedback Messages

| Nama Atribut | Tipe Data | Keterangan |
|---|---|---|
| id | uuid | Primary Key |
| user_id | text | ID pengguna |
| message | text | Isi feedback |
| status | text | Status feedback |
| created_at | timestamptz | Waktu dibuat |

### Tabel 5. Order History

| Nama Atribut | Tipe Data | Keterangan |
|---|---|---|
| id | uuid | Primary Key |
| user_id | text | ID pengguna |
| merchant | text | Nama order atau merchant |
| route | text | Rute pesanan |
| destination | text | Tujuan akhir |
| radius_km | numeric | Radius kilometer |
| active_time | text | Waktu aktif |
| earning | numeric | Pendapatan |
| status | text | Status order |
| created_at | timestamptz | Waktu dibuat |

### Tabel 6. Notifications

| Nama Atribut | Tipe Data | Keterangan |
|---|---|---|
| id | uuid | Primary Key |
| user_id | text | ID pengguna |
| title | text | Judul notifikasi |
| message | text | Isi notifikasi |
| is_read | boolean | Status dibaca |
| created_at | timestamptz | Waktu dibuat |

### Tabel 7. Referral Invites

| Nama Atribut | Tipe Data | Keterangan |
|---|---|---|
| id | uuid | Primary Key |
| inviter_user_id | text | ID pengundang |
| referral_code | text | Kode referral |
| invited_contact | text | Kontak yang diundang |
| status | text | Status referral |
| created_at | timestamptz | Waktu dibuat |

## 3.6 Software Architecture

Aplikasi menggunakan arsitektur client-server sederhana. Flutter berperan sebagai client yang menampilkan antarmuka dan mengirim permintaan data. Supabase berperan sebagai server/backend yang menyimpan data dan menyediakan API.

Alur arsitektur:

1. Pengguna berinteraksi dengan aplikasi Flutter.
2. Flutter mengirim permintaan ke Supabase.
3. Supabase memproses data dan mengembalikan hasil.
4. Flutter menampilkan data kepada pengguna.
5. Jika Supabase gagal diakses, beberapa fitur menyimpan data ke Shared Preferences.

## 3.7 Spesifikasi Hardware dan Software

### 3.7.1 Spesifikasi Hardware

Spesifikasi minimum perangkat pengembangan:

1. Laptop atau PC
2. Prosesor Intel Core i3 atau setara
3. RAM minimal 4 GB
4. Penyimpanan minimal 128 GB
5. Koneksi internet

### 3.7.2 Spesifikasi Software

Software yang digunakan:

1. Windows
2. Visual Studio Code
3. Flutter SDK
4. Dart SDK
5. Browser Google Chrome atau Microsoft Edge
6. Supabase Dashboard
7. Android Studio atau emulator Android jika diperlukan

## 3.8 User Interface

Antarmuka aplikasi dibuat sederhana agar mudah digunakan oleh driver. Beberapa tampilan utama adalah:

1. Halaman Login
   Berisi tombol masuk dan daftar akun partner.

2. Halaman Registrasi
   Berisi form pendaftaran akun driver baru.

3. Dashboard Driver
   Menampilkan nama driver, status sesi kerja, rating, dan akses menu.

4. Halaman Profil Saya
   Menampilkan data profil dan foto profil driver.

5. Halaman Saldo Saya
   Menampilkan saldo, form bank, dan riwayat penarikan.

6. Halaman Pesanan Searah
   Menampilkan peta dan pengaturan tujuan akhir driver.

7. Halaman Feedback
   Berisi form untuk mengirim laporan atau masukan.

8. Halaman Notifikasi
   Menampilkan daftar notifikasi aplikasi.

## 3.9 Testing

Pengujian dilakukan pada fitur utama aplikasi:

1. Registrasi Akun
   Hasil: akun berhasil dibuat dan tersimpan ke Supabase.

2. Login Akun
   Hasil: pengguna dapat login menggunakan email atau nomor HP.

3. Validasi Password
   Hasil: password dan konfirmasi password harus sama.

4. Ubah Password
   Hasil: pengguna harus memasukkan password lama sebelum membuat password baru.

5. Foto Profil
   Hasil: pengguna dapat memilih foto dari galeri dan menampilkannya pada halaman profil.

6. Pesanan Searah
   Hasil: pengaturan tujuan, radius, dan preferensi pesanan dapat disimpan.

7. Penarikan Saldo
   Hasil: pengguna dapat mengajukan penarikan bank dan melihat riwayat.

8. Feedback
   Hasil: pengguna dapat mengirim feedback.

9. Analisis Kode
   Hasil: perintah `dart analyze` menghasilkan `No issues found`.

## 3.10 Support

Untuk mendukung jalannya aplikasi, diperlukan:

1. Koneksi internet untuk mengakses Supabase.
2. Database Supabase yang sudah memiliki tabel dan kolom sesuai kebutuhan.
3. Browser atau perangkat Android untuk menjalankan aplikasi.
4. Laptop sebagai server lokal jika aplikasi dijalankan menggunakan Flutter Web.

Perintah menjalankan aplikasi:

```powershell
cd "C:\Users\LENOVO\OneDrive\Documents\SEMESTER 6\TEKNOLOGI WEB SERVICE\DND driver\dnd_driver"
C:\flutter\bin\flutter.bat run -d web-server --web-hostname 0.0.0.0 --web-port 8080
```

Jika port 8080 digunakan, gunakan port lain:

```powershell
C:\flutter\bin\flutter.bat run -d web-server --web-hostname 0.0.0.0 --web-port 8081
```

---

# BAB IV

# PENUTUP

## 4.1 Kesimpulan

Berdasarkan hasil perancangan dan implementasi, aplikasi DND Drive Partner berhasil dibuat menggunakan Flutter dengan Supabase sebagai backend. Aplikasi ini memiliki fitur utama seperti registrasi akun, login, dashboard driver, ubah password, foto profil, pesanan searah, saldo, penarikan bank, feedback, notifikasi, bantuan, dan pengaturan.

Penerapan Supabase menunjukkan penggunaan teknologi web service dalam aplikasi, karena data dari aplikasi dikirim dan diambil melalui layanan backend online. Aplikasi juga dapat dijalankan melalui Flutter Web sehingga dapat diakses oleh perangkat lain dalam jaringan lokal tanpa harus mengirimkan kode program.

Secara keseluruhan, aplikasi ini telah memenuhi kebutuhan dasar sistem partner driver dan dapat dijadikan dasar pengembangan aplikasi yang lebih lengkap di masa mendatang.

## 4.2 Saran

Saran untuk pengembangan aplikasi selanjutnya adalah:

1. Menggunakan Supabase Auth agar sistem login lebih aman.
2. Menyimpan foto profil dan dokumen ke Supabase Storage.
3. Menambahkan fitur order masuk secara real-time.
4. Menambahkan role admin untuk verifikasi akun driver.
5. Menambahkan status persetujuan penarikan saldo.
6. Mengaktifkan Row Level Security dengan kebijakan yang lebih aman.
7. Membuat build APK agar aplikasi dapat dipasang langsung pada HP Android.
8. Menambahkan push notification agar driver mendapatkan pemberitahuan secara langsung.

---

# DAFTAR PUSTAKA

Flutter. (2026). Flutter Documentation. https://docs.flutter.dev/

Supabase. (2026). Supabase Documentation. https://supabase.com/docs

Google Maps Platform. (2026). Google Maps Platform Documentation. https://developers.google.com/maps

Handayani, H., Faizah, K. U., Mutiara Ayulya, A., Rozan, M. F., & Wulan, D. (n.d.). Perancangan Sistem Informasi Inventory Barang Berbasis Web Menggunakan Metode Agile Software Development. Jurnal Testing dan Implementasi Sistem Informasi.

Lutfi Irawan, A., Triayudi, A., & Iskandar, A. (2023). Implementasi Sistem Point of Sales Menggunakan Metode Agile Development. KLIK: Kajian Ilmiah Informatika dan Komputer, 3(6), 1326-1333.

Susanto, A., Adilah, T., Hardi, N., & Fauziah, S. (2026). Pengembangan Warehouse Management System Berbasis Web untuk Pengelolaan Inventaris Menggunakan Metodologi Agile. IMTechno: Journal of Industrial Management and Technology, 7(1).
