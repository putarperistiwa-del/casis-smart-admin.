## Riwayat Percobaan Kuis — Daftar Kartu (Pilihan A)
- Tampilkan setiap percobaan kuis sebagai kartu tersendiri, diurutkan dari percobaan terbaru ke terlama.
- Informasi utama pada kartu: tanggal/waktu percobaan, nomor atau urutan percobaan jika tersedia, skor, serta jumlah jawaban benar dan salah. Jumlah kosong ditampilkan jika relevan dan tersedia.
- Semua nilai dan waktu harus berasal dari rekaman backend yang berhasil disimpan dan dinilai. Gunakan zona waktu yang konsisten; jangan membuat tanggal atau skor ketika data tidak tersedia.
- Sediakan tindakan **Lihat Hasil** untuk membuka hasil percobaan tersebut, termasuk pembahasan per soal jika masih tersedia dan diizinkan.
- Riwayat bersifat hanya-baca; membuka percobaan lama tidak boleh mengubah atau menimpa hasilnya.
- Bedakan keadaan belum ada percobaan, pemuatan, dan kegagalan mengambil data. Jangan menampilkan angka nol sebagai pengganti data yang gagal dimuat.
- Gunakan kartu yang mudah dipindai dan responsif untuk ponsel; hindari tabel lebar yang memerlukan gulir horizontal.
- Terapkan isolasi data di backend agar peserta hanya dapat membaca riwayat percobaannya sendiri.
- Keputusan ini menetapkan pedoman UI dan perilaku; implementasi backend, akses pembahasan historis, dan pengujian aktual belum terkonfirmasi.
