# BINTARA SMART

Platform persiapan seleksi Bintara Polri PTU berkemampuan SPKT. Produk ini merupakan platform belajar independen, bukan aplikasi resmi Polri dan tidak menjamin kelulusan.

## Halaman aplikasi
- Landing page publik: `index.html`
- Dashboard peserta baru: `dashboard.html`
- Profil dan pengaturan akun: `settings.html`
- Statistik progres peserta: `statistik.html`
- Materi belajar interaktif: `belajar.html`
- Acuan ketentuan seleksi: `aturan-seleksi.html`
- Ruang peserta, autentikasi, profil, catatan fisik dan checklist: `peserta.html`
- Latihan mandiri peserta (jawaban/pembahasan langsung): `latihan.html`\n- Simulasi CAT peserta: `simulasi.html`
- Panel admin materi dan bank soal: `admin.html`
- Checklist uji fungsional: `UJI-COBA.md`
- Pengelola simulasi admin: `admin-simulasi.html`
- Panduan penggunaan admin: `panduan-admin.html`

## Desain aplikasi
- Dashboard mobile-first mengikuti referensi navy/biru tua dan emas: kartu profil, empat menu tes, target harian, dan navigasi bawah.
- Nama, avatar (jika tersedia), progres materi, jumlah soal, dan aktivitas harian diambil dari data akun Supabase; tidak menggunakan skor atau hitung mundur rekaan.

## Teknologi
- HTML, CSS, JavaScript
- Supabase Auth dan PostgreSQL
- Supabase Row Level Security (RLS)
- Supabase JavaScript SDK v2
- GitHub Actions dan GitHub Pages
- PWA manifest, ikon, dan service worker
- Validasi sintaks JavaScript inline di GitHub Actions

## Infrastruktur dan keamanan
- Supabase Project Ref: `vcbhaxpbzhrqznqzwnsi`
- Region: `ap-southeast-1`
- Frontend hanya menggunakan Supabase publishable key.
- Jangan pernah menaruh `service_role` atau secret key pada frontend, GitHub Pages, APK, atau repositori publik.
- RLS aktif untuk seluruh tabel publik yang diperiksa.
- Kunci jawaban berada di schema privat; peserta tidak memiliki akses langsung ke tabel kunci. Akses pengelolaan kunci dibatasi ke admin aktif.
- Satu peringatan Auth tersisa: leaked-password protection tidak aktif pada paket Free. Supabase menyebut fitur ini tersedia pada Pro dan lebih tinggi. Lihat Security Advisor dan pertimbangkan upgrade bila perlindungan ini diperlukan.

## Status konten database Bintara
- 10 kategori inti Bintara aktif.
- 11 modul pembelajaran Bintara dipublikasikan, mencakup administrasi, wawasan kebangsaan/pengetahuan umum, verbal-numerik-penalaran, Bahasa Inggris, pengenalan psikologi, kecermatan, kesamaptaan, komputer, mental ideologi, kesehatan, dan PMK. Modul psikologi dan kesamaptaan memuat catatan norma TA2026 yang secara eksplisit tercantum di pengumuman resmi.
- 55 soal Bintara aktif tersimpan dengan kunci privat dan pembahasan. Audit terakhir menemukan 15 soal memiliki struktur opsi dan kunci yang valid; 40 soal lainnya tidak digunakan sampai opsi diperbaiki Admin. Belum tersedia soal sulit. Soal yang tidak lolos validasi tidak dipakai untuk menghitung hasil.
- 4 simulasi diterbitkan setelah audit: tes awal 3 soal, akademik 6 soal, komputer 3 soal, dan mental ideologi 3 soal. Empat paket yang memuat soal dengan opsi rusak ditarik dari publikasi tanpa menghapus data.
- 17 checklist persiapan aktif.
- Panel admin dapat mengelola kategori, materi, bank soal, kunci jawaban, dan simulasi. Editor soal memakai input opsi A–E terstruktur serta filter audit berdasarkan teks, status, kategori, dan kesulitan.
- Konten soal diberi label latihan orisinal. Tidak ada klaim sebagai soal resmi atau bocoran. Soal psikologi kognitif dipisahkan dari asesmen kepribadian; aplikasi tidak memberi skor MS/TMS psikologi resmi.

## Dasar regulasi dan keterkinian
- Acuan resmi Bintara PTU/SPKT yang diverifikasi: Pengumuman Kapolri Peng/7/III/DIK.2.1./2026 tanggal 6 Maret 2026 dan perubahan Peng/13/III/DIK.2.1./2026 tanggal 12 Maret 2026.
- Pengumuman TA2026 memuat area akademik: Pengetahuan Umum termasuk UU Kepolisian, Wawasan Kebangsaan, Penalaran Numerik, Bahasa Inggris; ujian komputer Word, Excel, PowerPoint; tes Mental Ideologi; kesehatan, kesamaptaan A/B, renang, antropometri, wawancara psikologi tahap II, PMK, administrasi akhir, supervisi dan sidang akhir.
- Sampai pemeriksaan 12 Desember 2026, pengumuman umum Bintara TA2027 belum ditemukan pada portal resmi yang diperiksa. Jangan menganggap norma, jadwal, atau persyaratan TA2026 otomatis berlaku untuk TA2027. Perbarui halaman aturan dan metadata database setelah dokumen resmi TA2027 terbit.

## Publikasi web
Website: https://putarperistiwa-del.github.io/casis-smart-admin./

Deployment:
1. GitHub Actions menjalankan workflow `.github/workflows/pages.yml` pada setiap push ke `main`.
2. Workflow memvalidasi JavaScript inline.
3. GitHub Pages menerbitkan website setelah workflow sukses.

## Catatan sebelum penggunaan komersial / produksi
- Uji alur daftar, konfirmasi email, login, lupa password, pemulihan password dan logout pada perangkat nyata. Gunakan `UJI-COBA.md` sebagai daftar uji.
- Pastikan URL GitHub Pages diizinkan pada Supabase Auth URL Configuration (Site URL dan Redirect URLs).
- Pastikan admin aktif dapat masuk ke panel admin.
- RPC `public.submit_practice_answer` memeriksa sesi login, status akun, jalur Bintara, validitas opsi dan kunci privat, mencatat jawaban, serta menerapkan kuota Gratis 30 soal per hari (WIB).\n- Migrasi RPC tersedia di `database/20261213_practice_answer_rpc.sql` dan telah diterapkan pada proyek Supabase yang terhubung. Uji transaksi benar/salah dilakukan dalam transaksi yang di-rollback; belum ada uji end-to-end melalui browser dengan sesi pengguna nyata.\n- Audit RLS, penilaian simulasi, backup, dan log secara berkala.
- Tambahkan konten soal dengan penelaah substansi; 15 soal valid saat ini belum merupakan bank soal penuh. Distribusi kesulitan 30/50/20 belum dapat diterapkan karena belum ada soal sulit.
- Validasi norma penilaian dan persyaratan hanya setelah dokumen penerimaan resmi tahun berjalan diterbitkan.
- PWA dapat dipasang melalui browser Android. Paket Play Store / APK native belum dibuat dan memerlukan proses packaging serta pengujian tersendiri.
