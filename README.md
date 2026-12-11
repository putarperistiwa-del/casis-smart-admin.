# CASIS SMART

Platform persiapan seleksi Polri untuk jalur AKPOL, BINTARA, TAMTAMA, dan SIPSS.

## Halaman aplikasi
- Halaman depan: `index.html`
- Panel admin: `admin.html`
- Ruang peserta: `peserta.html`
- Simulasi peserta: `simulasi.html`
- Pengelola simulasi admin: `admin-simulasi.html`

## Teknologi
- HTML, CSS, JavaScript
- Supabase Auth dan PostgreSQL
- Supabase Row Level Security (RLS)
- Supabase JavaScript SDK v2

## Konfigurasi
Aplikasi sudah diarahkan ke proyek Supabase CASIS SMART menggunakan Project URL dan **publishable key**. Publishable key memang digunakan di browser; jangan pernah memasukkan `service_role` atau secret key ke file frontend.

## Pengembangan
1. Tambahkan materi dan kategori melalui panel admin.
2. Tambahkan dan uji bank soal.
3. Bangun alur simulasi, penilaian sisi server, riwayat dan dashboard progres.
4. Uji autentikasi, hak akses peserta/admin, dan RLS dengan akun terpisah.
5. Publikasikan melalui GitHub Pages setelah deployment diaktifkan.

## Status
Tahap MVP: landing page, autentikasi peserta/admin, pengelolaan kategori/materi/bank soal, pengelola simulasi, halaman pengerjaan simulasi, dan penilaian dasar sisi database telah dibuat. Konten soal/materi belum diisi. Deployment GitHub Pages dan pengujian langsung di browser masih perlu diverifikasi sebelum siap produksi.
