# Checklist Uji BINTARA SMART

Dokumen ini menjadi acuan uji terbatas web responsif/PWA BINTARA SMART. Lakukan pengujian pada URL HTTPS menggunakan akun uji milik pemilik proyek. Jangan gunakan akun peserta sebenarnya untuk uji destruktif.

## Status teknis terakhir — 16 Desember 2026

- Frontend tersedia melalui GitHub Pages. Repository GitHub bersifat publik; aplikasi adalah platform persiapan independen, bukan aplikasi resmi Polri.
- Desain dashboard peserta tetap dikunci. Navigasi bawah menggunakan empat menu: Beranda, Tryout, Statistik, Akun.
- Supabase aktif dan terhubung menggunakan publishable key pada frontend. Tidak ditemukan penggunaan service-role key pada halaman peserta yang diperiksa.
- **21 modul belajar** diterbitkan untuk jalur BINTARA.
- **55 soal aktif** tersedia. Semua memiliki lima opsi, kunci jawaban privat, dan pembahasan. Distribusi kesulitan: 39 mudah, 14 sedang, 2 sulit.
- Semua 55 soal tryout terhubung ke satu paket **Tryout Komprehensif Bintara — 55 Soal Orisinal**, durasi 90 menit, paket Gratis.
- Terdapat enam simulasi BINTARA yang diterbitkan (termasuk paket komprehensif baru).
- Latihan Mandiri memeriksa jawaban melalui RPC server dan menerapkan kuota Gratis 30 jawaban per hari WIB. Kunci jawaban tidak diambil oleh halaman daftar soal.
- Tabel pada schema public yang diaudit memiliki RLS aktif. Tabel `private.question_answer_keys` juga memiliki RLS aktif dan tidak memberikan hak SELECT kepada role authenticated.
- Trigger `guard_user_privileged_fields` melindungi role, status aktif, dan tingkat langganan. Hak INSERT/UPDATE kolom tabel `users` juga diperketat: peserta hanya dapat membuat profil dengan id/nama dan memperbarui kolom profil yang diizinkan.
- Dua foreign key `practice_sessions` yang dilaporkan advisor telah diberi indeks.
- Service worker menggunakan cache shell v36. Seluruh 46 aset precache yang dirujuk (di luar root `./`) ditemukan di repository.
- GitHub Actions: validasi dan deployment terbaru yang sudah selesai berhasil pada commit `969622e`; setelah dokumentasi izin CAT ditambahkan, workflow commit berikutnya berjalan otomatis.
- Perbaikan 16 Desember: akses INSERT untuk `simulation_attempts` serta INSERT/UPDATE kolom jawaban untuk `simulation_answers` telah diberikan kepada `authenticated`, tetap dibatasi oleh RLS kepemilikan sesi. Sebelumnya halaman CAT gagal membuat percobaan dan menyimpan jawaban karena grant tabel tidak lengkap.
- Halaman simulasi kini juga menampilkan paket bertipe `FULL` pada filter kategori, sehingga Tryout Komprehensif tidak tersembunyi saat peserta masuk melalui kartu Tes Akademik/Psikologi/Jasmani/Kesehatan. Label norma kosong tidak lagi ditampilkan.
- Produk saat ini adalah web responsif/PWA, bukan APK Android native.

## Hasil pemeriksaan otomatis dan database

| Pemeriksaan | Hasil |
|---|---|
| GitHub Actions validasi frontend terakhir | Lulus |
| Aset lokal yang dirujuk service worker | 46 aset ditemukan |
| Modul belajar terbit | 21 |
| Soal aktif | 55 |
| Soal dengan lima opsi | 55/55 |
| Soal dengan kunci privat | 55/55 |
| Kunci cocok dengan salah satu opsi | 55/55 |
| Soal dengan pembahasan | 55/55 |
| Soal yang ditautkan ke tryout komprehensif | 55/55 |
| RLS pada tabel schema public yang diaudit | Aktif seluruhnya |
| SELECT peserta pada tabel kunci privat | Ditolak oleh privilege |
| Hak update peserta pada role/tier/status akun | Tidak diberikan |
| Izin INSERT percobaan CAT dan INSERT/UPDATE jawaban | Sudah diperbaiki dan privilege diverifikasi |
| Paket FULL muncul pada filter kategori | Sudah diperbaiki di frontend |
| Uji browser end-to-end dengan akun email nyata | Belum dilakukan |

## Catatan dan batasan yang harus diketahui

1. **Stok soal sulit hanya dua.** Filter tingkat sulit belum layak untuk latihan berulang atau sesi dengan jumlah besar. Tambahkan soal sulit dan lakukan review manusia sebelum memperluas uji konten.
2. Paket 55 soal adalah bank awal untuk menguji alur CAT, bukan bank produksi yang luas atau representasi resmi kisi-kisi seleksi.
3. Paket tryout komprehensif berdurasi 90 menit. Skor adalah skor latihan internal, bukan nilai resmi, prediksi, atau jaminan kelulusan seleksi Polri.
4. Pembatasan satu simulasi Gratis per 24 jam belum diterapkan. Kuota 30 jawaban/hari berlaku pada Latihan Mandiri, bukan tryout.
5. Advisor Supabase masih memberi peringatan **Leaked Password Protection Disabled**. Ini berarti Auth belum memeriksa password terhadap daftar password bocor; bukan bukti bahwa data proyek telah bocor. Aktifkan jika tersedia pada paket/konfigurasi proyek. Sementara itu, pertahankan minimum password yang kuat.
6. Beberapa indeks masih ditandai belum digunakan. Itu lazim pada tabel dengan trafik rendah dan bukan kegagalan fungsi.
7. Uji email konfirmasi, reset password, browser Android/desktop, dan CRUD panel admin dengan akun nyata belum dilakukan. Uji tersebut harus diselesaikan sebelum membuka akses ke peserta umum.

## Prasyarat uji terbatas

- Gunakan alamat GitHub Pages terbaru dan koneksi internet aktif.
- Pastikan Supabase Auth Site URL dan Redirect URLs mencakup domain GitHub Pages yang digunakan.
- Siapkan satu akun peserta aktif dengan role `peserta`, jalur BINTARA, dan paket Gratis.
- Siapkan akun admin aktif dengan role `super_admin` atau `admin_materi`.
- Gunakan email uji yang dapat menerima tautan konfirmasi dan reset password.
- Jangan membagikan password atau token sesi. Pemilik akun memasukkan kredensial langsung di perangkatnya.

## A. Landing page dan autentikasi

| ID | Langkah | Hasil yang diharapkan |
|---|---|---|
| A01 | Buka URL utama pada Android dan desktop | Beranda tampil tanpa error pemuatan |
| A02 | Buka menu Akun sebagai pengunjung | Login/daftar dapat diakses |
| A03 | Daftar dengan data valid | Profil peserta dibuat dengan role peserta dan paket Gratis |
| A04 | Coba password yang tidak memenuhi minimum | Form menolak sebelum pengiriman |
| A05 | Buka tautan konfirmasi email | Kembali ke aplikasi dan sesi berjalan sesuai alur |
| A06 | Login dan logout | Dashboard dapat dimasuki dan sesi dapat diakhiri |
| A07 | Klik Lupa Password | Form permintaan hanya meminta email |
| A08 | Buka tautan reset dan simpan password baru | Password baru dapat digunakan untuk login |
| A09 | Coba login dengan kredensial salah | Pesan error tampil di halaman, bukan halaman kosong |

## B. Dashboard, navigasi, materi, dan progres

| ID | Langkah | Hasil yang diharapkan |
|---|---|---|
| B01 | Login lalu buka Beranda | Profil, ringkasan, dan menu tampil |
| B02 | Berpindah halaman melalui navigasi bawah | Empat menu tetap konsisten dan berada di bawah |
| B03 | Buka Materi Belajar | Modul terbit tampil |
| B04 | Buka beberapa modul dari kategori berbeda | Judul, ringkasan, isi, dan referensi terbaca |
| B05 | Tandai satu modul selesai | Progres tersimpan setelah halaman dimuat ulang |
| B06 | Isi checklist administrasi | Status tersimpan pada akun yang sama |
| B07 | Simpan catatan kesamaptaan | Catatan tampil di riwayat akun |

## C. Latihan Mandiri

| ID | Langkah | Hasil yang diharapkan |
|---|---|---|
| C01 | Buka Latihan Mandiri | Bank soal aktif dapat dimuat |
| C02 | Pilih kategori dan subkategori | Jumlah soal menyesuaikan filter |
| C03 | Mulai sesi dengan 10 soal | Soal dan urutan opsi tampil |
| C04 | Jawab satu soal | Benar/salah dan pembahasan muncul setelah server mengonfirmasi |
| C05 | Pindah nomor, kembali, dan ubah jawaban | Jawaban terbaru tersimpan |
| C06 | Selesaikan sesi | Nilai, benar, salah, dan tidak dijawab tampil |
| C07 | Buka Statistik | Jumlah latihan dan akurasi diperbarui |
| C08 | Tutup halaman saat sesi berjalan lalu buka lagi | Sesi aktif dapat dipulihkan |
| C09 | Uji kuota Gratis | Jawaban baru ditolak setelah 30 jawaban pada hari WIB yang sama |
| C10 | Pilih tingkat sulit | Hanya dua soal tersedia; jangan menganggap stok ini cukup untuk latihan intensif |

## D. Simulasi CAT

| ID | Langkah | Hasil yang diharapkan |
|---|---|---|
| D01 | Buka menu Tryout | Paket simulasi terbit tampil |
| D02 | Pilih Tryout Komprehensif Bintara — 55 Soal Orisinal | 55 soal tampil dan timer 90 menit berjalan |
| D03 | Jawab sebagian soal lalu pindah nomor | Jawaban tersimpan otomatis |
| D04 | Keluar dari tampilan tes lalu pilih lanjutkan | Percobaan aktif dapat dipulihkan |
| D05 | Selesaikan tes dengan beberapa soal kosong | Nilai dihitung server; soal kosong dihitung tidak dijawab |
| D06 | Biarkan waktu habis | Sistem mencoba mengirim jawaban otomatis |
| D07 | Setelah penilaian, buka pembahasan | Jawaban peserta, kunci, dan pembahasan tampil |
| D08 | Buka Statistik | Percobaan dan nilai tampil di riwayat |

## E. Panel Admin

| ID | Langkah | Hasil yang diharapkan |
|---|---|---|
| E01 | Login dengan akun admin | Panel admin terbuka |
| E02 | Buka bank soal | Daftar soal BINTARA tampil |
| E03 | Cari/filter soal | Hasil sesuai pencarian dan filter |
| E04 | Edit soal dan kunci | Perubahan tersimpan dan kunci tetap privat dari peserta |
| E05 | Simpan soal dengan opsi/kunci tidak valid | Validasi menolak penyimpanan |
| E06 | Tambah satu soal uji | Soal dan kunci tersimpan terpisah |
| E07 | Login sebagai peserta lalu buka halaman admin | Akses admin ditolak |
| E08 | Coba mengubah role atau paket dari akun peserta | Database menolak perubahan |

## F. Keamanan dan regresi

- Pastikan frontend hanya menggunakan Supabase publishable key. Jangan pernah menaruh secret/service-role key di HTML.
- Pastikan peserta tidak dapat membaca tabel privat `private.question_answer_keys`.
- Pastikan peserta tidak dapat membaca atau mengubah progres, latihan, dan percobaan milik peserta lain.
- Uji RPC tanpa sesi dan dengan akun nonaktif; keduanya harus ditolak.
- Uji perubahan role, status aktif, dan tingkat langganan dari akun peserta; harus ditolak.
- Uji tampilan pada lebar 360 px, 390 px, tablet, dan desktop.
- Periksa console browser serta Network untuk error 4xx/5xx yang tidak diharapkan.
- Setelah perubahan frontend, pastikan service worker memperbarui cache shell dan halaman tidak memakai file lama.

## Kriteria selesai uji terbatas

Uji terbatas dinyatakan lulus setelah skenario A–F yang relevan berhasil pada browser Android dan desktop, terutama pendaftaran/konfirmasi email, login, latihan, penilaian tryout 55 soal, penyimpanan progres, pembahasan, serta pembatasan akses peserta/admin. Perbaikan izin CAT telah diterapkan, tetapi harus dikonfirmasi dengan menjalankan satu sesi CAT nyata pada akun peserta.

Sebelum seluruh skenario manual tersebut lulus, status proyek adalah **siap untuk uji terbatas**, bukan siap untuk peluncuran umum atau produksi.
