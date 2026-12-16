# Checklist Uji BINTARA SMART

Dokumen ini adalah panduan pemeriksaan akhir untuk build web responsif/PWA BINTARA SMART. Jalankan pengujian manual pada URL HTTPS menggunakan akun uji milik pemilik proyek. Jangan menggunakan akun peserta sebenarnya untuk uji destruktif.

## Status build terakhir

- Frontend telah dipublikasikan melalui GitHub Pages. Pemeriksaan GitHub Actions untuk sintaks JavaScript inline dan tautan lokal telah berhasil.
- Desain Beranda/dashboard dikunci. Perubahan teknis dan halaman Statistik tidak mengubah desain Beranda.
- Navigasi bawah menggunakan empat menu tetap: Beranda, Tryout, Statistik, Akun (Profil dan Pengaturan digabung dalam tab Akun).
- PWA menggunakan service worker cache v26; aplikasi dapat dipasang dari browser Android yang mendukung instalasi PWA. APK Android native belum dibuat.
- Supabase project aktif. Seluruh tabel yang diaudit memiliki RLS aktif.
- Bank soal BINTARA: 25 soal aktif; seluruhnya memiliki format opsi valid, kunci jawaban privat, kategori, dan pembahasan. Sebanyak 40 soal lama yang formatnya rusak dinonaktifkan, bukan dihapus.
- Komposisi soal aktif: 14 mudah, 9 sedang, 2 sulit. Filter kategori dan subkategori sudah diisi dengan kategori database yang sesuai.
- Lima simulasi CAT BINTARA diterbitkan. Simulasi baru **Tryout Dasar Bintara PTU/SPKT — 10 Soal** berisi 10 soal, durasi 15 menit, paket Gratis.
- Latihan Mandiri memakai RPC server untuk memeriksa jawaban dan kuota Gratis 30 jawaban per hari berdasarkan WIB.
- Halaman Statistik menampilkan ringkasan jumlah soal latihan dan akurasi dari maksimal 1.000 jawaban terakhir, selain progres materi, simulasi, dan catatan fisik.
- Permintaan lupa password hanya meminta email. Password baru dibuat setelah pengguna membuka tautan reset dari email.
- Database memiliki trigger perlindungan agar peserta tidak dapat mengubah role, status aktif, atau jenis langganan sendiri.

## Pengujian otomatis dan pengujian database yang sudah dilakukan

| Pemeriksaan | Hasil |
|---|---|
| Validasi sintaks JavaScript dan tautan lokal GitHub Actions | Lulus |
| Validasi 25 soal aktif, opsi, kunci, kategori, dan pembahasan | Lulus |
| Uji RPC jawaban latihan dengan akun peserta simulasi | Lulus; transaksi dibatalkan sehingga tidak meninggalkan data uji |
| Uji penilaian simulasi CAT 10 soal | Lulus; jawaban benar menghasilkan skor 100; transaksi dibatalkan |
| Uji pencegahan peserta mengubah role menjadi admin | Lulus; perubahan ditolak dan role tetap peserta |
| Uji browser langsung pada perangkat Android/desktop dengan login email nyata | Belum dilakukan |
| Uji email konfirmasi dan reset password yang benar-benar terkirim | Belum dilakukan |
| Uji login dan CRUD panel admin dari browser | Belum dilakukan |

Pemeriksaan SQL/RPC bukan pengganti uji browser dengan sesi pengguna sungguhan. Hasil uji transaksi di atas sengaja di-rollback sehingga tidak menambah riwayat peserta.

## Prasyarat sebelum uji manual

1. Pastikan URL GitHub Pages terbaru dapat dibuka melalui browser perangkat.
2. Pastikan Supabase Auth Site URL dan Redirect URLs mencakup URL GitHub Pages yang digunakan.
3. Siapkan satu akun peserta aktif dengan role `peserta`, jalur BINTARA, dan paket Gratis.
4. Pastikan tersedia satu akun admin aktif dengan role `super_admin` atau `admin_materi`.
5. Gunakan email uji yang dapat menerima email konfirmasi dan reset password.
6. Jangan mengirimkan password akun kepada pihak lain. Login dilakukan langsung oleh pemilik akun.

## A. Landing page dan autentikasi

| ID | Langkah | Hasil yang diharapkan |
|---|---|---|
| A01 | Buka halaman utama di Android dan desktop | Halaman tampil tanpa error pemuatan utama |
| A02 | Daftar akun peserta uji | Nama, email, dan password valid diterima; password kurang dari 8 karakter ditolak oleh form |
| A03 | Konfirmasi email lalu login | Peserta masuk ke dashboard |
| A04 | Logout lalu login kembali | Sesi berakhir dan login baru berhasil |
| A05 | Klik Lupa password | Form permintaan reset hanya meminta email |
| A06 | Kirim reset dan buka tautan email | Aplikasi membuka tahap pembuatan password baru |
| A07 | Simpan password baru dan login | Login dengan password baru berhasil |

## B. Dashboard, navigasi, materi, dan progres

| ID | Langkah | Hasil yang diharapkan |
|---|---|---|
| B01 | Buka dashboard peserta | Profil, ringkasan, dan menu tampil |
| B02 | Pindah halaman melalui navigasi bawah | Empat menu tetap berada di bawah dan konsisten pada halaman utama peserta |
| B03 | Buka daftar materi | Hanya modul yang diterbitkan tampil |
| B04 | Buka satu modul | Konten materi terbaca |
| B05 | Tandai materi selesai | Progres tersimpan dan tetap ada setelah halaman dimuat ulang |
| B06 | Simpan catatan kesamaptaan | Catatan tampil pada riwayat akun yang sama |
| B07 | Centang checklist persiapan | Status tersimpan setelah halaman dimuat ulang |

## C. Latihan Mandiri

| ID | Langkah | Hasil yang diharapkan |
|---|---|---|
| C01 | Buka Latihan Mandiri | Bank soal menampilkan 25 soal valid dan jumlah per tingkat kesulitan |
| C02 | Pilih kategori dan subkategori | Jumlah soal menyesuaikan filter |
| C03 | Pilih 5 soal dan mulai | Soal serta urutan pilihan diacak |
| C04 | Pilih jawaban | Jawaban benar/salah dan pembahasan tampil setelah server mengonfirmasi |
| C05 | Selesaikan satu sesi | Nilai, jumlah benar, dan salah tampil |
| C06 | Buka Statistik | Jumlah soal latihan dan akurasi ikut diperbarui |
| C07 | Uji kuota akun Gratis | Jawaban berikutnya ditolak setelah 30 jawaban pada hari WIB yang sama |
| C08 | Pilih tingkat sulit | Tersedia 2 soal; belum cukup untuk memulai sesi 5 soal khusus tingkat sulit |

## D. Simulasi CAT

| ID | Langkah | Hasil yang diharapkan |
|---|---|---|
| D01 | Buka menu Tryout | Lima simulasi BINTARA yang diterbitkan tampil |
| D02 | Pilih Tryout Dasar Bintara PTU/SPKT — 10 Soal | Sepuluh soal tampil dan timer 15 menit berjalan |
| D03 | Jawab sebagian soal lalu kirim | Nilai dihitung server; soal kosong dihitung tidak dijawab |
| D04 | Biarkan waktu habis | Sistem mengirim jawaban otomatis saat timer mencapai nol |
| D05 | Buka riwayat Statistik | Percobaan dan skor yang sudah dinilai tampil |

Catatan: pembatasan satu simulasi Gratis per 24 jam belum diimplementasikan. Jangan menganggap fitur tersebut aktif.

## E. Panel Admin

| ID | Langkah | Hasil yang diharapkan |
|---|---|---|
| E01 | Login dengan akun admin | Panel admin terbuka |
| E02 | Buka Bank Soal | Daftar soal BINTARA tampil |
| E03 | Cari dan filter soal | Hasil sesuai kata pencarian, status, kategori, dan kesulitan |
| E04 | Edit soal | Opsi A–E dan kunci jawaban dapat dikelola secara terstruktur |
| E05 | Simpan soal dengan opsi/kunci tidak valid | Penyimpanan ditolak dengan pesan validasi |
| E06 | Tambah satu soal uji | Soal dan kunci tersimpan; kunci tidak terlihat oleh peserta |
| E07 | Login sebagai peserta lalu buka halaman admin | Akses admin ditolak |

## F. Keamanan dan regresi

- Pastikan frontend hanya menggunakan Supabase publishable key; jangan menaruh secret/service_role key di HTML.
- Pastikan peserta tidak dapat membaca tabel privat `private.question_answer_keys`.
- Uji pemanggilan RPC tanpa sesi dan dengan akun nonaktif; keduanya harus ditolak.
- Pastikan peserta tidak dapat membaca atau mengubah data peserta lain.
- Uji layout pada lebar layar 360 px, 390 px, tablet, dan desktop.
- Periksa console browser dan Network untuk error 4xx/5xx yang tidak diharapkan.
- Pastikan cache PWA diperbarui ke v26 setelah versi baru terpasang.

## Peringatan dan batasan yang masih berlaku

1. Empat puluh soal lama yang formatnya rusak tetap nonaktif. Jangan mengaktifkannya kembali sebelum opsi, kunci, dan pembahasan diperiksa manusia.
2. Stok soal sulit baru 2; sesi latihan minimal 5 soal sehingga filter sulit saja belum dapat dimulai.
3. Supabase Free tidak menyediakan fitur Leaked Password Protection. Peringatan ini tidak berarti data proyek bocor; artinya Supabase belum menolak password yang diketahui pernah bocor. Fitur ini tersedia pada paket Pro ke atas. Tetapkan panjang password minimum dan persyaratan karakter yang kuat pada Auth jika pengaturan paket memungkinkan.
4. Fungsi `submit_practice_answer` memakai `SECURITY DEFINER` secara sengaja agar server dapat memeriksa kunci jawaban privat. Fungsi memvalidasi sesi, status akun, jalur, opsi, kunci, dan kuota; hak eksekusinya dibatasi ke role yang diperlukan. Peringatan linter tetap muncul karena fungsi tersebut dapat dipanggil oleh pengguna terautentikasi.
5. Uji end-to-end browser dengan akun peserta/admin dan pengiriman email nyata belum dilakukan. Pemilik proyek perlu menyelesaikan skenario A–F sebelum mengundang peserta umum.
6. Build saat ini adalah web responsif/PWA, bukan APK Android native.
7. Skor latihan adalah skor internal, bukan nilai resmi, prediksi, atau jaminan kelulusan seleksi Polri.

## Kriteria siap untuk uji terbatas

Aplikasi dapat masuk uji terbatas setelah URL/Auth dikonfigurasi, skenario A–F berhasil pada browser Android dan desktop, email konfirmasi/reset terbukti terkirim, serta akses admin dan pemisahan data peserta berhasil diuji. Jangan membuka pendaftaran publik sebelum seluruh uji tersebut selesai.


## Alur akses awal dan konfirmasi akun (pembaruan)
- Membuka URL utama mengarahkan pengguna ke dashboard/beranda.
- Halaman simulasi memeriksa sesi dan mengarahkan pengguna tanpa sesi ke peserta.html; login dan pendaftaran dikelola pada halaman peserta.
- Pendaftaran menampilkan pesan keberhasilan dan instruksi membuka email untuk konfirmasi; pesan tidak langsung ditutup oleh perpindahan form.
- Tautan konfirmasi diarahkan ke peserta.html?next=dashboard.html. Halaman peserta memastikan profil dibuat, lalu mengarahkan ke dashboard.
- Setelah login, halaman simulasi memuat daftar paket sesuai area yang dipilih.
- Service worker shell cache diperbarui ke v28 agar file baru tidak tertahan cache lama.


## UAT — Simulasi CAT (autosave dan pembahasan)

1. Login sebagai peserta aktif dan buka menu Tryout.
2. Mulai paket CAT saat perangkat online; pastikan sistem menampilkan konfirmasi sebelum timer berjalan.
3. Jawab beberapa soal dan berpindah menggunakan tombol Sebelumnya, Selanjutnya, serta nomor soal.
4. Pastikan nomor soal yang dijawab berstatus hijau, soal aktif biru, dan soal kosong abu-abu.
5. Muat ulang halaman saat tes berjalan. Buka kembali Tryout dan pilih Lanjutkan Simulasi; jawaban yang sudah tersimpan harus pulih dan timer tetap mengacu pada waktu mulai awal.
6. Ubah jawaban, lalu pastikan status penyimpanan berubah dari Menyimpan menjadi Tersimpan.
7. Putuskan koneksi ketika tes berjalan. Pastikan status offline terlihat; pulihkan koneksi dan pastikan jawaban lokal tersinkron.
8. Selesaikan tes dengan beberapa soal kosong. Pastikan konfirmasi menampilkan jumlah terjawab dan belum dijawab.
9. Periksa hasil: nilai, benar, salah, kosong, dan pembahasan per soal. Soal kosong tidak boleh dihitung sebagai jawaban terisi.
10. Pastikan jawaban benar tidak dapat diakses sebelum percobaan dinilai dan peserta hanya dapat membuka pembahasan percobaannya sendiri.
11. Pastikan paket baru tidak dapat dimulai selama masih ada satu percobaan CAT yang belum selesai.
12. Pastikan timer mengirim tes otomatis ketika waktu habis dan koneksi tersedia.


## UAT — Latihan Mandiri, sesi, dan riwayat
1. Pilih kategori/subkategori dan jumlah 10, 20, atau 30 soal; jika stok lebih sedikit, pastikan semua soal yang tersedia digunakan.
2. Mulai latihan dan jawab beberapa soal. Pembahasan harus tampil langsung setelah setiap jawaban.
3. Gunakan nomor soal, Sebelumnya, dan Selanjutnya untuk berpindah; ubah jawaban sebelum menyelesaikan latihan.
4. Selesaikan dengan soal kosong; pastikan sistem menampilkan jumlah terjawab/kosong dan meminta konfirmasi.
5. Pastikan hasil dan pembahasan lengkap tersimpan pada Riwayat Latihan.
6. Tinggalkan beberapa sesi belum selesai; pastikan tampil dalam kelompok kategori, diurutkan berdasarkan aktivitas terakhir, dengan progres dan tombol Lanjutkan/Hapus.
7. Pastikan batas 10 sesi aktif berlaku dan sesi dapat dihapus dengan konfirmasi; riwayat selesai tidak memiliki tombol hapus.
8. Ulangi materi selesai; pastikan menjadi sesi baru dan hasil lama tetap tersimpan.
9. Gunakan Latihan Ulang Soal Salah; pastikan hanya soal salah/kosong dari sesi sumber terakhir yang masuk, dan hasil sesi sumber tidak berubah.
10. Ulangi latihan salah sampai semua benar; pastikan status “Semua Soal Berhasil Dikuasai” muncul.


## UAT — Statistik dan pencapaian
1. Akun baru tanpa aktivitas menampilkan area Statistik kosong.
2. Setelah latihan dimulai tetapi belum selesai, bagian statistik tampil dengan keterangan belum ada hasil; Pencapaian belum tampil.
3. Setelah latihan selesai, Statistik menampilkan ringkasan Latihan Mandiri dan Simulasi CAT secara terpisah.
4. Empat kategori selalu tampil: Akademik, Psikologi, Jasmani, dan Kesehatan; kategori tanpa data menampilkan “Belum ada aktivitas”.
5. Verifikasi periode 30 hari berdasarkan waktu penyelesaian terakhir, bukan waktu mulai.
6. Ulangi materi yang sama; total materi unik tidak bertambah dan rata-rata memakai nilai penyelesaian terakhir.
7. Pastikan tidak ada grafik atau daftar riwayat pada halaman Statistik.
8. Pastikan Pencapaian muncul setelah hasil pertama selesai, diurutkan dari syarat paling mudah ke paling sulit, dan dihitung sepanjang masa akun.


## UAT — Akun, konfirmasi email, dan profil
1. Buka Akun saat belum login; pastikan langsung masuk ke formulir Login.
2. Coba login dengan password salah; email tetap terisi, password dikosongkan, dan pesan tampil inline.
3. Buka Daftar; pastikan ada empat field wajib: nama, email, password, konfirmasi password.
4. Daftarkan email baru; setelah berhasil, pastikan layar konfirmasi tetap terbuka dan menampilkan instruksi.
5. Gunakan email yang sudah terdaftar; pastikan pesan duplikasi dan tautan Masuk/Lupa Password tersedia.
6. Minta ulang email konfirmasi dari halaman yang sama; pastikan ada cooldown dan status pengiriman.
7. Uji tautan konfirmasi valid, kedaluwarsa, tidak valid, dan sudah digunakan. Tautan valid mengarahkan otomatis ke Beranda jika sesi tersedia.
8. Uji Lupa Password: permintaan hanya meminta email; halaman pemulihan meminta password baru dan konfirmasi; setelah sukses peserta harus login manual.
9. Login dari Tryout, Latihan, Statistik, dan Akun; pastikan setelah login kembali ke tujuan yang diminta.
10. Edit nama dan foto profil; uji JPG/PNG/WebP, file lebih dari 2 MB, foto hapus, dan tidak ada perubahan.
11. Pastikan email tampil read-only, foto hanya dapat diakses pemilik akun, dan foto tampil sebagai inisial jika belum ada.
12. Ubah password dengan password saat ini benar/salah dan konfirmasi cocok/tidak cocok.
13. Keluar dari Akun; uji Batal dan Ya, Keluar. Progres tersimpan tetap ada.
14. Buka Kebijakan Privasi dan Ketentuan Penggunaan dari halaman Akun.


## UAT — Mode offline Latihan Mandiri
1. Saat online, login dan buka Latihan Mandiri agar bank soal tanpa kunci jawaban tersimpan pada perangkat.
2. Mulai sesi online, jawab beberapa soal, lalu putuskan koneksi.
3. Jawab dan ubah beberapa soal saat offline; pastikan status menunjukkan jawaban menunggu koneksi dan pembahasan tidak membocorkan kunci.
4. Pindah soal, keluar dengan konfirmasi, muat ulang halaman dalam keadaan offline, lalu lanjutkan sesi dari draf lokal.
5. Mulai sesi baru ketika offline menggunakan bank soal yang sudah tersimpan.
6. Selesaikan sesi saat offline; pastikan hasil ditandai menunggu sinkronisasi dan tidak menampilkan nilai yang belum diverifikasi server.
7. Pulihkan koneksi; pastikan semua jawaban tersinkron, nilai dan pembahasan dihitung server, lalu riwayat diperbarui.
8. Uji sinkronisasi tertunda karena kuota Gratis atau batas 10 sesi; pastikan draf lokal tidak dihapus sebelum berhasil disinkronkan.
9. Pastikan Simulasi CAT tetap menolak mulai/berjalan tanpa koneksi internet.


## UAT — Tryout loading recovery
1. Login lalu buka Simulasi CAT dari menu Tryout.
2. Pastikan halaman berpindah dari “Memeriksa sesi peserta...” ke daftar simulasi setelah data berhasil dimuat.
3. Simulasikan koneksi lambat atau kegagalan query data; setelah 12 detik halaman harus menampilkan pesan dan tombol “Coba Muat Ulang”, bukan spinner tanpa akhir.
4. Tekan “Coba Muat Ulang” setelah koneksi pulih; pastikan daftar simulasi tampil.
5. Pastikan error pemeriksaan akun dibedakan dari akun peserta yang benar-benar tidak aktif.
