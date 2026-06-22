# USE CASE DIAGRAM APLIKASI DND DRIVE PARTNER

## Aktor

1. Driver
2. Admin
3. Supabase

## Diagram Use Case Sederhana

```text
                         +--------------------------------------+
                         |        DND DRIVE PARTNER             |
                         +--------------------------------------+
                         |  1. Daftar Akun                     |
                         |  2. Login                            |
                         |  3. Kelola Profil                    |
                         |  4. Ubah Foto Profil                 |
                         |  5. Ubah Password                    |
                         |  6. Buka/Tutup Sesi Kerja            |
                         |  7. Atur Pesanan Searah              |
                         |  8. Lihat Riwayat Pesanan            |
                         |  9. Ajukan Penarikan Saldo           |
                         | 10. Lihat Riwayat Penarikan          |
                         | 11. Lihat Notifikasi                 |
                         | 12. Tandai Notifikasi Dibaca         |
                         | 13. Kirim Feedback                   |
                         | 14. Pilih Bahasa                     |
                         | 15. Atur Notifikasi                  |
                         | 16. Akses Bantuan                    |
                         | 17. Kelola Data Pengguna             |
                         | 18. Hapus Data Pengguna              |
                         | 19. Verifikasi Data di Supabase      |
                         +--------------------------------------+
                                   ^                  ^
                                   |                  |
              +--------------------+                  +--------------------+
              |                                                            |
        +-----------+                                                +-----------+
        |  DRIVER   |                                                |  ADMIN    |
        +-----------+                                                +-----------+
              |                                                            |
              | Menggunakan fitur akun, profil, kerja, saldo,              |
              | pesanan, notifikasi, feedback, dan bantuan.                |
              |                                                            |
              |                                                            |
              |                                      Mengelola dan mengecek |
              |                                      data pengguna.         |
              |                                                            |
              +----------------------------+-------------------------------+
                                           |
                                           v
                                  +----------------+
                                  |    SUPABASE    |
                                  +----------------+
                                  | Menyimpan data |
                                  | akun, saldo,   |
                                  | feedback,      |
                                  | notifikasi,    |
                                  | dan riwayat.   |
                                  +----------------+
```

## Hubungan Aktor dengan Use Case

| Aktor | Use Case |
|---|---|
| Driver | Daftar Akun |
| Driver | Login |
| Driver | Kelola Profil |
| Driver | Ubah Foto Profil |
| Driver | Ubah Password |
| Driver | Buka/Tutup Sesi Kerja |
| Driver | Atur Pesanan Searah |
| Driver | Lihat Riwayat Pesanan |
| Driver | Ajukan Penarikan Saldo |
| Driver | Lihat Riwayat Penarikan |
| Driver | Lihat Notifikasi |
| Driver | Tandai Notifikasi Dibaca |
| Driver | Kirim Feedback |
| Driver | Pilih Bahasa |
| Driver | Atur Notifikasi |
| Driver | Akses Bantuan |
| Admin | Kelola Data Pengguna |
| Admin | Hapus Data Pengguna |
| Admin | Verifikasi Data di Supabase |
| Supabase | Menyimpan dan menyediakan data aplikasi |

## Deskripsi Use Case

| No | Use Case | Aktor | Deskripsi |
|---|---|---|---|
| 1 | Daftar Akun | Driver | Driver membuat akun baru dengan mengisi data identitas dan dokumen pendukung. |
| 2 | Login | Driver | Driver masuk ke aplikasi menggunakan email atau nomor HP dan password. |
| 3 | Kelola Profil | Driver | Driver melihat dan memperbarui informasi profil. |
| 4 | Ubah Foto Profil | Driver | Driver memilih foto dari galeri dan menyimpannya sebagai foto profil. |
| 5 | Ubah Password | Driver | Driver mengganti password dengan memasukkan password lama, password baru, dan konfirmasi password. |
| 6 | Buka/Tutup Sesi Kerja | Driver | Driver mengaktifkan atau menonaktifkan status kerja. |
| 7 | Atur Pesanan Searah | Driver | Driver mengisi tujuan akhir, radius, dan preferensi pesanan searah. |
| 8 | Lihat Riwayat Pesanan | Driver | Driver melihat riwayat pesanan atau pengaturan pesanan yang tersimpan. |
| 9 | Ajukan Penarikan Saldo | Driver | Driver memilih bank, mengisi rekening, dan mengajukan nominal penarikan. |
| 10 | Lihat Riwayat Penarikan | Driver | Driver melihat daftar pengajuan penarikan saldo. |
| 11 | Lihat Notifikasi | Driver | Driver melihat pemberitahuan dari aplikasi. |
| 12 | Tandai Notifikasi Dibaca | Driver | Driver menandai notifikasi sebagai sudah dibaca. |
| 13 | Kirim Feedback | Driver | Driver mengirim kritik, saran, atau laporan kendala. |
| 14 | Pilih Bahasa | Driver | Driver memilih bahasa yang digunakan pada aplikasi. |
| 15 | Atur Notifikasi | Driver | Driver mengatur notifikasi pesanan, promo, dan sistem. |
| 16 | Akses Bantuan | Driver | Driver melihat informasi bantuan dan kontak operasional. |
| 17 | Kelola Data Pengguna | Admin | Admin melihat dan mengubah data pengguna. |
| 18 | Hapus Data Pengguna | Admin | Admin menghapus data pengguna yang tidak diperlukan. |
| 19 | Verifikasi Data di Supabase | Admin | Admin mengecek data dan struktur tabel melalui Supabase Dashboard. |

## Penjelasan Singkat

Pada use case diagram aplikasi DND Drive Partner, aktor utama adalah Driver. Driver dapat melakukan registrasi, login, mengelola profil, membuka sesi kerja, mengatur pesanan searah, mengajukan penarikan saldo, melihat notifikasi, dan mengirim feedback.

Admin berperan sebagai pengelola data pengguna. Admin dapat memeriksa, mengubah, atau menghapus data melalui aplikasi maupun melalui Supabase Dashboard.

Supabase berperan sebagai sistem backend yang menyimpan data akun, dokumen, foto profil, riwayat pesanan, feedback, notifikasi, dan pengajuan penarikan saldo.
