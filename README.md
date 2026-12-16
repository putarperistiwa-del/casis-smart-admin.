# BINTARA SMART

Platform belajar independen untuk persiapan seleksi Bintara Polri PTU dengan materi yang relevan untuk fungsi SPKT. Produk ini bukan aplikasi resmi Polri, bukan kanal penerimaan, dan tidak menjamin kelulusan.

## Halaman aplikasi

- Beranda/dashboard peserta: `index.html` (mengarahkan ke `dashboard.html`)
- Dashboard peserta: `dashboard.html`
- Akun (profil peserta): `profile.html`
- Pengaturan akun dan keamanan: `settings.html` (dibuka dari halaman Akun)
- Statistik progres: `statistik.html`
- Materi belajar: `belajar.html`
- Acuan ketentuan seleksi: `aturan-seleksi.html`
- Ruang peserta, login, catatan fisik, dan checklist: `peserta.html`
- Latihan mandiri: `latihan.html`
- Simulasi CAT: `simulasi.html`
- Panel admin: `admin.html`
- Pengelola simulasi admin: `admin-simulasi.html`
- Panduan admin: `panduan-admin.html`
- Checklist pengujian: `UJI-COBA.md`

## Desain dan teknologi

- Desain mobile-first navy/biru tua dan emas. Beranda telah dikunci sesuai keputusan produk.
- Navigasi bawah konsisten dengan empat menu: **Beranda, Tryout, Statistik, Akun**. Profil dan pengaturan akun digabung dalam tab Akun; halaman pengaturan tetap menjadi subhalaman.
- HTML, CSS, JavaScript, Supabase Auth, PostgreSQL, RLS, Supabase JS SDK v2.
- GitHub Actions dan GitHub Pages untuk build/publikasi web.
- PWA manifest dan service worker. Build saat ini adalah web responsif/PWA; APK Android native belum dibuat.

## Infrastruktur dan keamanan

- Supabase Project Ref: `vcbhaxpbzhrqznqzwnsi` (region `ap-southeast-1`).
- Frontend hanya boleh menggunakan Supabase publishable key. Jangan menaruh `service_role` atau secret key di frontend, repositori, atau APK.
- Audit terakhir: 15 tabel pada schema publik yang diperiksa memiliki RLS aktif; role anonim tidak memiliki hak SELECT langsung pada tabel-tabel tersebut.
- Kunci jawaban disimpan di schema privat. Peserta tidak diberi akses langsung ke tabel kunci.
- Trigger database mencegah peserta mengubah role, status aktif, dan tier langganan sendiri.
- RPC `public.submit_practice_answer` memakai `SECURITY DEFINER` secara sengaja untuk memeriksa kunci privat. Fungsi memvalidasi sesi, status akun, jalur, opsi jawaban, kunci, dan kuota; hak eksekusinya dibatasi untuk role yang diperlukan.
- Penyimpanan soal admin dan kunci jawaban menggunakan satu RPC transaksional agar keduanya tersimpan atau gagal bersama.
- Supabase Free belum menyediakan Leaked Password Protection. Ini adalah kontrol tambahan yang belum aktif, bukan bukti bahwa data telah bocor.

## Status konten database (audit terakhir)

- 10 kategori inti BINTARA aktif.
- 11 modul pembelajaran BINTARA dipublikasikan.
- 25 soal aktif dan lolos validasi struktur opsi A–E, kunci privat, kategori, dan pembahasan.
- Komposisi 25 soal: 14 mudah, 9 sedang, 2 sulit. Stok soal sulit masih terlalu sedikit untuk sesi khusus 5 soal.
- 40 soal lama dengan struktur opsi/kunci tidak valid telah dinonaktifkan, bukan dihapus.
- Lima simulasi BINTARA telah diterbitkan. Paket tambahan: **Tryout Dasar Bintara PTU/SPKT — 10 Soal**, durasi 15 menit, tier Gratis.
- Kuota latihan Gratis: 30 jawaban per hari berdasarkan WIB.
- Statistik merangkum aktivitas latihan, akurasi, progres materi, simulasi, dan catatan fisik sesuai data yang tersedia.
- Skor aplikasi adalah skor latihan internal, bukan nilai resmi atau prediksi kelulusan.

## Pengujian yang sudah dan belum dilakukan

Sudah dilakukan:
- Validasi otomatis sintaks JavaScript dan tautan lokal melalui GitHub Actions.
- Validasi 25 soal aktif beserta opsi, kunci, kategori, dan pembahasan.
- Uji RPC latihan dan penilaian simulasi dalam transaksi yang di-rollback.
- Uji trigger yang menolak peserta mengubah role menjadi admin.
- Audit RLS dan hak akses tabel yang disebutkan di atas.
- Validasi otomatis setelah perubahan penyimpanan soal admin atomik.

Belum dilakukan:
- Uji end-to-end browser dengan akun peserta dan admin nyata.
- Pembuktian email konfirmasi dan reset password benar-benar terkirim.
- Uji CRUD admin melalui browser.
- Uji instalasi dan perilaku PWA pada perangkat Android nyata.
- Uji penuh pada berbagai ukuran layar dan pemeriksaan console/network.

Lihat `UJI-COBA.md` untuk prosedur dan kriteria UAT. Pengujian SQL/RPC bukan pengganti pengujian browser menggunakan sesi pengguna sungguhan.

## Ketentuan dan keterkinian

Ketentuan seleksi dapat berubah setiap tahun. Materi dan aturan harus diperbarui setelah dokumen resmi penerimaan tahun berjalan diterbitkan. Jangan menganggap persyaratan atau norma tahun sebelumnya otomatis berlaku untuk tahun berikutnya. Verifikasi melalui kanal resmi Polri sebelum digunakan sebagai acuan.

## Publikasi

Website GitHub Pages: https://putarperistiwa-del.github.io/casis-smart-admin./

Workflow GitHub Actions menerbitkan halaman dari branch `main` setelah pemeriksaan build berhasil. Repositori saat ini berstatus publik; jangan menyimpan rahasia, kredensial, data pribadi peserta, atau secret Supabase di dalamnya.

## Sebelum uji terbatas atau penggunaan produksi

1. Selesaikan skenario A–F dalam `UJI-COBA.md` pada Android dan desktop.
2. Verifikasi Supabase Auth Site URL dan Redirect URLs.
3. Uji pemisahan data antar-peserta dan penolakan akses admin untuk role peserta.
4. Uji email konfirmasi, reset password, logout, dan pemulihan sesi.
5. Periksa backup, log, kuota, serta proses moderasi konten.
6. Tambahkan dan telaah soal oleh penelaah substansi; jangan mengaktifkan kembali 40 soal nonaktif sebelum diperbaiki dan divalidasi.
7. Jangan membuka pendaftaran umum sebelum seluruh uji kritis berhasil.


## Security note — legacy practice RPC
The legacy `public.submit_practice_answer` RPC is revoked for all client roles because it returned answer keys without a tracked session. Latihan Mandiri now uses the session-scoped RPCs in the practice workflow migration. Do not re-grant the legacy RPC to authenticated or anonymous clients.
