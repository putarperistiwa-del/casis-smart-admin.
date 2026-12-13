## Aksi Utama Halaman Hasil Kuis — Dua Tombol (Pilihan A)
- Sediakan dua tindakan utama pada bagian bawah halaman hasil kuis:
  1. **Ulangi Kuis** — memulai percobaan baru untuk kuis yang sama, jika kuis masih tersedia. Simpan hasil sebagai rekaman baru; jangan menimpa percobaan sebelumnya.
  2. **Kembali ke Modul** — kembali ke konteks modul tempat kuis dibuka.
- Kedua tombol harus memiliki label teks yang jelas, area sentuh memadai, dan hierarki visual konsisten dengan sistem navy–gold. Tombol Ulangi Kuis menjadi tindakan utama; Kembali ke Modul menjadi tindakan sekunder.
- Jangan menambahkan tombol Lihat Riwayat Percobaan di area aksi utama; riwayat dapat diakses melalui bagian statistik/riwayat yang relevan.
- Jika kuis sudah tidak tersedia atau tidak dapat diulang, nonaktifkan/sembunyikan tindakan ulangi dengan penjelasan yang akurat; jangan menjanjikan percobaan baru.
- Tampilkan tombol hanya setelah hasil berhasil disimpan dan dinilai backend. Cegah klik ganda yang membuat sesi duplikat.
- Keputusan ini menetapkan pedoman UI; implementasi dan pengujian aktual belum terkonfirmasi.
