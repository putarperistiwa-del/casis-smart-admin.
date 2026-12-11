# BINTARA SMART

Platform persiapan seleksi Bintara Polri PTU berkemampuan SPKT.

## Halaman aplikasi
- Halaman depan: `index.html`
- Panel admin: `admin.html`
- Pengelola simulasi admin: `admin-simulasi.html`
- Ruang peserta: `peserta.html`
- Pengerjaan simulasi: `simulasi.html`

## Teknologi
- HTML, CSS, JavaScript
- Supabase Auth dan PostgreSQL
- Supabase Row Level Security (RLS)
- Supabase JavaScript SDK v2
- GitHub Actions dan GitHub Pages
- Pemeriksaan sintaks JavaScript otomatis sebelum deploy
- PWA manifest, ikon, dan service worker untuk pemasangan berbasis browser Android

## Konfigurasi
Frontend diarahkan ke proyek Supabase BINTARA SMART menggunakan Project URL dan **publishable key**. Publishable key memang digunakan di browser. Jangan pernah memasukkan `service_role` atau secret key ke file frontend.

## Publikasi web
Website aktif: https://putarperistiwa-del.github.io/casis-smart-admin./

1. Buka Settings → Pages pada repository GitHub.
2. Atur Build and deployment → Source menjadi **GitHub Actions**.
3. Buka tab Actions dan jalankan workflow **Deploy BINTARA SMART to GitHub Pages** jika belum berjalan otomatis.
4. Tunggu workflow berstatus sukses; gunakan URL Pages yang ditampilkan GitHub.

## Fitur MVP yang sudah dibuat
- Landing page dengan pemisahan akses peserta dan admin.
- Registrasi/login peserta dan login admin.
- Pengelolaan kategori, materi, dan bank soal.
- Pengelolaan simulasi dan tahap/daftar soal.
- Halaman pengerjaan simulasi dengan timer.
- Penilaian dasar di database dan penyimpanan hasil percobaan.
- Pelacakan progres baca materi.
- Kunci jawaban disimpan di schema privat; akses RPC dibatasi ke admin aktif dan akses tabel langsung dicabut dari peserta. Jawaban peserta tidak dapat mengirim kolom nilai benar/poin.

## Status dan batasan
MVP frontend dan struktur backend telah dibuat, dan skrip JavaScript telah lolos pemeriksaan sintaks. Namun, belum ada materi, kategori, soal, atau simulasi yang diisi. Uji login, CRUD melalui browser, uji peserta vs admin, dan deployment Pages masih perlu dilakukan. Pemeriksaan Supabase menemukan satu peringatan: leaked-password protection tidak aktif; fitur ini menurut dokumentasi Supabase hanya tersedia pada paket Pro ke atas. Penilaian simulasi saat ini menggunakan pencocokan jawaban JSON secara tepat (exact match), belum mendukung skema bobot parsial atau norma resmi. Aplikasi belum siap produksi sebelum pengujian tersebut selesai.
