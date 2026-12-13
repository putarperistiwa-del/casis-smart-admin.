# Checklist Uji BINTARA SMART

Dokumen ini untuk uji fungsional sebelum aplikasi dipakai oleh peserta umum. Jalankan pada URL HTTPS setelah branch `bintara-minimal-prototype` dipublikasikan ke lingkungan uji. Jangan memakai akun/data produksi sebagai data uji.

## Kondisi awal yang sudah diverifikasi

- Supabase project berstatus `ACTIVE_HEALTHY`.
- Jalur BINTARA memiliki 55 soal aktif. Audit opsi menemukan 15 soal valid dan 40 soal tidak valid; 15 soal valid memiliki kunci A–E yang cocok. Tidak ada soal valid tingkat sulit.
- Empat simulasi tetap diterbitkan: Tes Awal (3 soal), Akademik CAT (6 soal), Ujian Komputer (3 soal), dan Mental Ideologi (3 soal). Semua soal dan kunci dalam empat simulasi ini lolos pemeriksaan struktur.
- Empat simulasi yang memuat soal rusak telah dinonaktifkan dari publikasi, bukan dihapus.
- Latihan Mandiri memakai RPC server untuk memeriksa jawaban dan mencatat kuota Gratis 30 jawaban per hari (reset WIB).
- Pemeriksaan otomatis GitHub Actions meliputi sintaks JavaScript inline dan referensi file lokal.

## Prasyarat uji

1. URL web uji harus memakai HTTPS dan terdaftar pada Supabase Auth **Site URL** serta **Redirect URLs**.
2. Siapkan satu akun peserta aktif dengan role `peserta`, jalur BINTARA, dan paket Gratis.
3. Siapkan satu akun admin aktif dengan role `super_admin` atau `admin_materi`.
4. Pastikan email uji dapat menerima email konfirmasi dan reset password.
5. Gunakan data uji, bukan akun peserta sebenarnya.

## A. Landing page dan autentikasi

| ID | Langkah | Hasil yang diharapkan |
|---|---|---|
| A01 | Buka halaman utama di Android dan desktop | Halaman tampil, tautan peserta dapat dibuka, tidak ada error pemuatan utama |
| A02 | Daftar akun peserta baru | Form menolak email/password tidak valid; pendaftaran valid diproses |
| A03 | Konfirmasi email lalu login | Peserta masuk ke dashboard dengan nama akun |
| A04 | Logout lalu login kembali | Sesi berakhir dan login baru berhasil |
| A05 | Klik Lupa password | Form permintaan reset hanya meminta email |
| A06 | Kirim reset dan buka tautan email | Tautan kembali ke aplikasi; form berikutnya meminta password baru |
| A07 | Login dengan password baru | Login berhasil; password lama tidak lagi berlaku |

## B. Dashboard, materi, dan progres

| ID | Langkah | Hasil yang diharapkan |
|---|---|---|
| B01 | Buka dashboard peserta | Data profil dan navigasi tampil |
| B02 | Buka daftar materi | Hanya modul terbit yang tampil |
| B03 | Buka satu modul | Konten materi terbaca dan tidak merusak layout |
| B04 | Tandai materi selesai | Progres tersimpan dan tetap ada setelah halaman dimuat ulang |
| B05 | Simpan catatan kesamaptaan | Catatan tampil pada riwayat akun yang sama |
| B06 | Centang checklist | Status tersimpan setelah halaman dimuat ulang |

## C. Latihan Mandiri

| ID | Langkah | Hasil yang diharapkan |
|---|---|---|
| C01 | Buka Latihan Mandiri | Hanya soal dengan opsi valid yang dapat dipilih |
| C02 | Pilih 5 soal dan mulai | Lima soal diacak dan dapat dijawab |
| C03 | Pilih jawaban | Jawaban benar/salah dan pembahasan tampil setelah server mengonfirmasi |
| C04 | Periksa riwayat jawaban | Setiap jawaban tersimpan satu kali untuk klik yang berhasil |
| C05 | Ulangi hingga kuota habis dengan akun Gratis | RPC menolak jawaban berikutnya setelah 30 jawaban pada hari WIB yang sama |
| C06 | Coba filter tingkat sulit | Aplikasi memberi tahu bahwa stok soal sulit belum tersedia; jangan membuat nilai stok palsu |

## D. Simulasi CAT

| ID | Langkah | Hasil yang diharapkan |
|---|---|---|
| D01 | Buka daftar simulasi | Hanya empat paket yang sudah diaudit tampil |
| D02 | Jalankan Tes Awal | Tiga soal tampil; timer lima menit berjalan |
| D03 | Jawab sebagian soal lalu kirim | Nilai dihitung server; soal kosong tercatat sebagai tidak dijawab |
| D04 | Biarkan waktu habis | Sistem mengirim jawaban otomatis saat timer mencapai nol |
| D05 | Ulangi pada empat paket terbit | Tidak ada paket yang gagal karena format opsi |

Catatan: pembatasan satu simulasi Gratis per 24 jam dan navigasi lompat nomor/penanda ragu-ragu belum dinyatakan lulus uji pada build ini.

## E. Panel Admin

| ID | Langkah | Hasil yang diharapkan |
|---|---|---|
| E01 | Login dengan akun admin aktif | Panel admin terbuka |
| E02 | Buka Bank Soal | Daftar soal BINTARA tampil |
| E03 | Cari kata pada pertanyaan | Hasil terfilter tanpa menghapus isi pencarian |
| E04 | Filter status, kategori, dan kesulitan | Hasil sesuai filter |
| E05 | Edit satu soal valid | Opsi A–E tampil sebagai input terstruktur; kunci dipilih dari dropdown |
| E06 | Kosongkan salah satu opsi lalu simpan | Penyimpanan ditolak dengan pesan validasi |
| E07 | Pilih kunci yang tidak tersedia atau kosongkan pembahasan | Penyimpanan ditolak |
| E08 | Simpan soal uji baru | Soal dan kunci tersimpan; kunci tetap tidak tampil di daftar peserta |
| E09 | Periksa akun peserta biasa membuka Admin | Akses ditolak |

## F. Keamanan dan regresi

- Pastikan frontend hanya menggunakan Supabase publishable key; jangan menaruh secret/service_role key di HTML.
- Pastikan peserta tidak dapat membaca tabel privat `private.question_answer_keys`.
- Uji pemanggilan RPC tanpa sesi dan dengan akun nonaktif; keduanya harus ditolak.
- Pastikan data peserta lain tidak dapat dibaca atau diubah.
- Uji layout pada lebar layar 360 px, 390 px, tablet, dan desktop.
- Periksa console browser dan Network untuk error 4xx/5xx yang tidak diharapkan.

## Batasan yang diketahui sebelum uji

1. 40 dari 55 soal aktif belum layak digunakan karena struktur opsi rusak. Jangan mengaktifkan kembali sebelum opsi, kunci, dan pembahasan diperiksa manusia.
2. Belum tersedia soal sulit; distribusi 30% mudah / 50% sedang / 20% sulit belum dapat diterapkan.
3. Leaked Password Protection Supabase masih nonaktif pada paket Free. Ini adalah peringatan keamanan yang harus dipahami sebelum penggunaan publik.
4. RPC `submit_practice_answer` memakai `SECURITY DEFINER` agar kunci privat dapat diperiksa di server. Ini disengaja, tetapi perlu audit hak akses sebelum produksi.
5. Uji end-to-end dengan akun email nyata belum dilakukan. Pemeriksaan sintaks dan tautan otomatis bukan pengganti uji browser.
6. Build saat ini adalah web responsif/PWA. APK Android native belum dibuat.
7. Pull Request masih pada branch uji. Situs utama belum diganti oleh branch ini.

## Kriteria siap dipakai untuk uji terbatas

Uji terbatas dapat dimulai setelah prasyarat URL/Auth disetel dan skenario A–E berhasil dengan akun peserta serta admin uji. Jangan membuka pendaftaran publik atau memasarkan sebagai produk siap produksi sebelum skenario keamanan, backup, dan uji perangkat nyata selesai.
