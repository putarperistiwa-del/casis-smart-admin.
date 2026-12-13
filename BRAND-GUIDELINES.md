## Ringkasan Nilai Percobaan Kuis — Nilai Terbaik dan Terakhir (Pilihan B)
- Pada bagian ringkasan riwayat kuis, tampilkan dua metrik: **Nilai Terbaik** dan **Nilai Terakhir**.
- Nilai Terbaik adalah skor tertinggi dari seluruh percobaan kuis yang telah berhasil disimpan dan dinilai.
- Nilai Terakhir adalah skor dari percobaan terbaru yang telah berhasil disimpan dan dinilai.
- Tampilkan kedua nilai berdampingan jika ruang layar memungkinkan; pada layar sempit susun vertikal. Beri label yang jelas dan format skor yang konsisten.
- Jangan tampilkan grafik perkembangan nilai pada ringkasan ini.
- Jika belum ada percobaan yang dinilai, tampilkan status **Belum ada hasil kuis**; jangan tampilkan skor nol sebagai pengganti data kosong.
- Jika ada percobaan gagal, belum selesai, atau belum dinilai, jangan masukkan ke perhitungan nilai terbaik/terakhir. Urutan terbaru mengikuti waktu percobaan yang tersimpan secara andal.
- Nilai terbaik dan terakhir hanya merangkum kuis yang sama; jangan mencampur skor dari kuis, kategori, atau skala penilaian yang berbeda.
- Keputusan ini menetapkan pedoman UI dan definisi metrik; implementasi query, perhitungan, dan pengujian aktual belum terkonfirmasi.


## Pengelompokan Riwayat Kuis — Berdasarkan Kategori (Pilihan A)
- Kelompokkan riwayat percobaan kuis berdasarkan kategori: **Akademik, Psikologi, Jasmani, dan Kesehatan**.
- Setiap kelompok menampilkan kartu percobaan dari kuis dalam kategori tersebut; urutkan percobaan terbaru lebih dahulu di dalam kelompok.
- Kartu percobaan tetap memuat tanggal/waktu, urutan percobaan, skor, jumlah benar/salah, dan aksi **Lihat Hasil** jika hasil tersedia.
- Pertahankan ringkasan **Nilai Terbaik** dan **Nilai Terakhir** pada konteks kuis yang sama; jangan mencampur nilai antar-kuis atau antar-kategori.
- Kategori tanpa riwayat menampilkan keadaan kosong yang informatif, bukan daftar palsu atau skor nol.
- Pada layar ponsel, kelompok kategori harus mudah dipindai dan tidak memerlukan tabel horizontal.
- Data riwayat dan hasil hanya boleh berasal dari percobaan yang tersimpan; pisahkan keadaan kosong, gagal memuat, dan gagal menyimpan.
- Keputusan ini menetapkan pedoman UI dan perilaku yang diharapkan; implementasi backend, query, dan pengujian aktual belum terkonfirmasi.


## Filter Riwayat Kuis — Kategori Saja (Pilihan B)
- Sediakan filter kategori untuk menampilkan riwayat kuis Akademik, Psikologi, Jasmani, atau Kesehatan.
- Tidak perlu filter rentang tanggal pada tahap awal.
- Sediakan pilihan **Semua Kategori** sebagai tampilan awal agar seluruh riwayat tetap mudah diakses.
- Perubahan filter hanya memengaruhi tampilan daftar, tidak mengubah atau menghapus rekaman percobaan.
- Urutkan percobaan terbaru lebih dahulu; tampilkan kategori yang jelas pada setiap kartu bila daftar semua kategori digunakan.
- Bedakan kategori tanpa riwayat dari kegagalan memuat data.
- Keputusan ini menetapkan pedoman UI; implementasi dan pengujian aktual belum terkonfirmasi.


## Halaman Utama Latihan Mandiri — Kelompok Kategori (Pilihan A)
- Kelompokkan latihan mandiri ke empat kategori utama: **Akademik, Psikologi, Jasmani, dan Kesehatan**.
- Di dalam setiap kategori, tampilkan kartu kuis yang tersedia dan telah diterbitkan.
- Setiap kartu kuis menampilkan judul, jumlah soal, durasi jika dikonfigurasi, dan tombol **Mulai Kuis**.
- Pertahankan konsistensi kategori dengan halaman riwayat kuis dan navigasi kategori utama.
- Kuis yang belum diterbitkan atau tidak tersedia tidak boleh ditampilkan sebagai kuis aktif.
- Kategori tanpa kuis menampilkan keadaan kosong yang informatif; kegagalan memuat data harus ditampilkan terpisah.
- Tampilan harus responsif dan mudah digunakan pada ponsel.
- Keputusan ini menetapkan pedoman UI; implementasi dan pengujian aktual belum terkonfirmasi.


## Penanda Tingkat Kesulitan Kuis — Tidak Ditampilkan (Pilihan B)
- Jangan tampilkan label tingkat kesulitan pada kartu kuis peserta.
- Informasi utama kartu tetap: judul kuis, jumlah soal, durasi jika dikonfigurasi, dan tombol **Mulai Kuis**.
- Hindari menampilkan label Mudah/Sedang/Sulit atau level angka 1–5 pada daftar kuis.
- Jika tingkat kesulitan tetap digunakan secara internal untuk pengelolaan bank soal atau analisis admin, jangan tampilkan otomatis kepada peserta.
- Keputusan ini menetapkan pedoman UI; implementasi dan pengujian aktual belum terkonfirmasi.


## Urutan Kartu Kuis — Terbaru Lebih Dahulu (Pilihan B)
- Dalam setiap kategori Latihan Mandiri, urutkan kuis yang tersedia berdasarkan waktu publikasi terbaru ke terlama.
- Gunakan timestamp publikasi yang tersimpan dan andal; jangan menebak urutan dari judul atau ID.
- Kuis terjadwal yang belum memasuki waktu publikasi dan kuis yang tidak lagi tersedia tidak ditampilkan sebagai kuis aktif.
- Jika timestamp publikasi sama atau tidak tersedia, gunakan urutan fallback yang deterministik dari data admin; jangan tampilkan tanggal rekaan.
- Keputusan ini menetapkan pedoman UI dan pengurutan; implementasi query serta pengujian aktual belum terkonfirmasi.


## Pencarian Kuis — Tidak Disediakan (Pilihan C)
- Tidak menyediakan kolom pencarian kuis pada halaman Latihan Mandiri pada tahap awal.
- Peserta menemukan kuis melalui empat kategori: Akademik, Psikologi, Jasmani, dan Kesehatan.
- Di dalam setiap kategori, kuis diurutkan berdasarkan publikasi terbaru ke terlama.
- Pertahankan kartu kuis yang ringkas: judul, jumlah soal, durasi jika dikonfigurasi, dan tombol **Mulai Kuis**.
- Jangan menambahkan kolom pencarian kosong atau kontrol pencarian yang tidak berfungsi.
- Keputusan ini menetapkan pedoman UI; implementasi dan pengujian aktual belum terkonfirmasi.


## Penanda Kuis yang Pernah Dikerjakan — Status Saja (Pilihan B)
- Pada kartu kuis yang sudah memiliki minimal satu percobaan selesai dan berhasil disimpan, tampilkan status **Sudah Dikerjakan**.
- Jangan tampilkan nilai terakhir pada kartu kuis; nilai dan pembahasan tersedia pada hasil percobaan/riwayat.
- Kuis yang belum pernah dikerjakan tidak perlu label status tambahan.
- Percobaan yang belum selesai, gagal disimpan, atau belum dinilai tidak boleh dianggap sebagai kuis yang sudah dikerjakan.
- Kuis tetap dapat diulang sesuai kebijakan percobaan tanpa batas; status **Sudah Dikerjakan** tidak menonaktifkan tombol **Mulai Kuis**.
- Keputusan ini menetapkan pedoman UI dan aturan status; implementasi dan pengujian aktual belum terkonfirmasi.


## Tombol Mulai Kuis — Lebar Penuh di Bawah Kartu (Pilihan A)
- Tempatkan tombol **Mulai Kuis** di bagian bawah setiap kartu kuis.
- Tombol menggunakan lebar penuh kartu agar mudah ditemukan dan disentuh pada layar ponsel.
- Pertahankan urutan konten kartu: judul, jumlah soal, durasi jika tersedia, status **Sudah Dikerjakan** jika berlaku, lalu tombol tindakan.
- Status **Sudah Dikerjakan** tidak menghilangkan atau menonaktifkan tombol; kuis tetap dapat diulang.
- Beri jarak dan area sentuh yang memadai; cegah kartu dan tombol memicu tindakan ganda.
- Keputusan ini menetapkan pedoman UI; implementasi dan pengujian aktual belum terkonfirmasi.


## Pengantar Sebelum Memulai Kuis — Halaman Pengantar (Pilihan A)
- Setelah peserta menekan tombol **Mulai Kuis** pada kartu, tampilkan halaman pengantar sebelum soal pertama.
- Halaman pengantar menampilkan judul kuis, jumlah soal, durasi jika dikonfigurasi, aturan pengerjaan yang relevan, dan tombol konfirmasi **Mulai Kuis**.
- Timer kuis berbatas waktu baru dimulai setelah peserta menekan tombol konfirmasi pada halaman pengantar; membuka halaman pengantar tidak mengurangi waktu pengerjaan.
- Jika kuis tidak memiliki batas waktu, jangan tampilkan durasi atau timer rekaan.
- Tampilkan kebijakan umpan balik yang sesuai dengan jenis aktivitas: latihan mandiri menampilkan pembahasan setelah jawaban diterima; simulasi CAT menampilkan pembahasan setelah sesi selesai dan jawaban berhasil dikirim.
- Sediakan cara kembali ke daftar kuis tanpa memulai sesi.
- Pastikan pengaturan jumlah soal, durasi, dan aturan berasal dari konfigurasi kuis yang diterbitkan; jangan menebak nilai yang tidak tersedia.
- Keputusan ini menetapkan pedoman UI dan perilaku; implementasi timer, sesi, dan pengujian aktual belum terkonfirmasi.


## Timer Kuis — Digital di Bagian Atas (Pilihan A)
- Untuk kuis yang memiliki batas waktu, tampilkan timer digital pada bagian atas layar pengerjaan.
- Format waktu **MM:SS** ketika durasi di bawah satu jam; untuk durasi satu jam atau lebih gunakan format yang menampilkan jam secara jelas.
- Timer menampilkan sisa waktu aktual berdasarkan waktu mulai dan batas waktu sesi yang ditetapkan server, bukan sekadar penghitung lokal yang dapat di-reset dengan refresh.
- Timer mulai setelah peserta menekan konfirmasi **Mulai Kuis** pada halaman pengantar.
- Untuk kuis tanpa batas waktu, jangan tampilkan timer.
- Gunakan peringatan visual yang tidak mengganggu saat waktu mendekati batas; jangan mengandalkan warna saja.
- Saat waktu habis, proses pengakhiran dan penyimpanan jawaban mengikuti aturan sesi; jangan mengklaim jawaban tersimpan sebelum server mengonfirmasi.
- Keputusan ini menetapkan pedoman UI dan perilaku; sinkronisasi waktu server, auto-submit, dan pengujian aktual belum terkonfirmasi.


## Peringatan Waktu Kuis — 5 Menit, 1 Menit, dan 30 Detik (Pilihan A)
- Untuk kuis dengan batas waktu, tampilkan peringatan saat sisa waktu mencapai **5 menit**, **1 menit**, dan **30 detik**.
- Peringatan hanya muncul jika durasi kuis cukup panjang untuk mencapai ambang tersebut; jangan menampilkan peringatan yang terlewati saat durasi awal lebih singkat.
- Gunakan notifikasi ringkas dan tidak menghalangi soal atau kontrol navigasi.
- Sertakan teks waktu yang jelas; jangan mengandalkan perubahan warna atau suara saja.
- Hindari pengulangan peringatan pada setiap render atau refresh; setiap ambang hanya diberitahukan sekali per sesi.
- Untuk kuis tanpa batas waktu, tidak ada peringatan waktu.
- Keputusan ini menetapkan pedoman UI dan perilaku; mekanisme notifikasi dan pengujian aktual belum terkonfirmasi.


## Saat Waktu Kuis Habis — Akhiri dan Kirim Otomatis (Pilihan A)
- Ketika batas waktu sesi tercapai, sistem otomatis menghentikan pengerjaan dan memulai proses pengiriman jawaban yang sudah berhasil tersimpan.
- Setelah batas waktu tercapai, peserta tidak dapat mengubah atau menambahkan jawaban.
- Hanya jawaban yang telah berhasil disimpan/diterima server yang boleh dinilai; jawaban yang belum tersimpan tidak boleh dianggap terkirim.
- Tampilkan status proses pengiriman dan hasil hanya setelah server mengonfirmasi penerimaan serta penilaian.
- Jika pengiriman gagal karena koneksi atau server, pertahankan status sesi secara aman dan sediakan mekanisme pemulihan yang tidak membuka kembali waktu pengerjaan atau menerima jawaban setelah batas waktu.
- Jangan menyatakan kuis selesai atau hasil tersedia sebelum konfirmasi backend diterima.
- Keputusan ini menetapkan pedoman UI dan perilaku; implementasi auto-submit, persistensi jawaban, pemulihan kegagalan, dan pengujian aktual belum terkonfirmasi.


## Mengakhiri Kuis Lebih Awal — Tombol Selesai dengan Konfirmasi (Pilihan A)
- Sediakan tombol **Selesai** selama sesi kuis berlangsung.
- Saat ditekan, tampilkan dialog konfirmasi sebelum sesi dikunci dan jawaban akhir dikirim.
- Dialog menampilkan jumlah soal yang sudah dijawab dan belum dijawab berdasarkan data sesi yang tersimpan.
- Sediakan tindakan **Kembali Mengerjakan** dan **Akhiri Kuis** yang jelas.
- Soal yang belum dijawab tetap kosong; sistem tidak mengisi jawaban otomatis.
- Setelah peserta mengonfirmasi, kunci sesi dan kirim jawaban yang telah tersimpan; tampilkan hasil hanya setelah backend mengonfirmasi penerimaan dan penilaian.
- Jika penyimpanan/pengiriman gagal, jangan menyatakan sesi selesai; pertahankan status secara aman dan sediakan pemulihan tanpa duplikasi pengiriman.
- Keputusan ini menetapkan pedoman UI dan perilaku; implementasi dan pengujian aktual belum terkonfirmasi.


## Navigasi Kuis — Satu Soal per Layar dengan Panel Nomor (Pilihan A)
- Tampilkan satu soal pada satu layar agar fokus pengerjaan terjaga.
- Sediakan panel nomor soal yang dapat dibuka untuk berpindah langsung ke nomor yang dipilih.
- Panel menampilkan status setiap nomor: aktif, sudah dijawab, dan belum dijawab; gunakan ikon/label atau penanda selain warna.
- Jawaban harus tetap tersimpan ketika peserta berpindah soal dan kembali ke nomor sebelumnya.
- Sediakan tombol **Sebelumnya** dan **Berikutnya** sebagai navigasi tambahan; nonaktifkan pada batas pertama/terakhir sesuai konteks.
- Pada layar ponsel, panel nomor dapat ditampilkan sebagai drawer, bottom sheet, atau panel ringkas yang tidak menutupi soal secara permanen.
- Status panel harus berasal dari jawaban yang benar-benar tersimpan; kegagalan simpan harus ditampilkan dan tidak boleh mengubah status menjadi sudah dijawab.
- Aturan penguncian jawaban dan umpan balik tetap mengikuti mode aktivitas: latihan mandiri memberi umpan balik setelah jawaban diterima; simulasi CAT menunda umpan balik sampai sesi berakhir.
- Keputusan ini menetapkan pedoman UI dan perilaku; implementasi dan pengujian aktual belum terkonfirmasi.


## Posisi Panel Nomor Soal — Tombol Atas, Grid Expandable (Pilihan A)
- Tempatkan kontrol pembuka panel nomor soal di bagian atas area pengerjaan, dekat informasi timer tetapi tidak mengganggu keterbacaan timer.
- Panel grid nomor soal tersembunyi secara default dan dibuka ketika peserta menekan kontrol tersebut.
- Setelah peserta memilih nomor, tampilkan soal yang dipilih dan tutup panel agar ruang membaca kembali maksimal.
- Peserta dapat menutup panel tanpa berpindah soal.
- Panel menampilkan status aktif, sudah dijawab, dan belum dijawab dengan ikon/label atau penanda nonwarna.
- Pada layar ponsel, grid harus responsif, mudah disentuh, dan tidak menutupi kontrol penting.
- Keputusan ini menetapkan pedoman UI; implementasi dan pengujian aktual belum terkonfirmasi.


## Bentuk Tombol Nomor Soal — Kotak Sudut Membulat (Pilihan A)
- Gunakan tombol nomor berbentuk kotak dengan sudut sedikit membulat pada grid navigasi soal.
- Ukuran tombol konsisten dan memiliki area sentuh memadai pada ponsel.
- Nomor ditampilkan jelas dan terpusat.
- Status aktif, sudah dijawab, dan belum dijawab harus dibedakan dengan kombinasi bentuk/ikon/label/warna; jangan mengandalkan warna saja.
- Status aktif tetap terlihat jelas ketika nomor juga sudah dijawab; prioritaskan indikator fokus/aktif yang tidak menghapus informasi status jawaban.
- Gunakan gaya visual konsisten dengan sistem desain navy–gold BINTARA SMART.
- Keputusan ini menetapkan pedoman UI; implementasi dan pengujian aktual belum terkonfirmasi.


## Penanda Soal — Fitur Tandai Ragu (Pilihan A)
- Sediakan kontrol **Tandai Ragu** pada setiap soal selama sesi pengerjaan.
- Peserta dapat mengaktifkan dan membatalkan penanda tanpa mengubah jawaban yang dipilih.
- Tampilkan indikator khusus pada nomor soal di panel navigasi agar soal yang ditandai mudah ditemukan.
- Status ragu merupakan metadata navigasi pribadi, bukan jawaban, bukan status benar/salah, dan tidak memengaruhi skor.
- Pertahankan penanda ketika peserta berpindah antarsoal; simpan statusnya pada sesi secara andal.
- Saat sesi berakhir, penanda dapat disimpan sebagai bagian dari rekam sesi untuk tinjauan, tetapi tidak boleh mengubah penilaian.
- Gunakan ikon/label selain warna agar penanda dapat dikenali secara aksesibel.
- Keputusan ini menetapkan pedoman UI dan perilaku; implementasi persistensi dan pengujian aktual belum terkonfirmasi.


## Posisi Tombol Tandai Ragu — Di Bawah Pertanyaan (Pilihan A)
- Tempatkan kontrol **Tandai Ragu** tepat di bawah teks pertanyaan dan sebelum daftar pilihan jawaban.
- Kontrol harus tetap mudah ditemukan pada soal dengan teks panjang, gambar, atau stimulus.
- Sediakan status aktif/nonaktif yang jelas dengan ikon dan label; jangan mengandalkan warna saja.
- Peserta dapat menandai atau membatalkan penanda kapan saja selama sesi, tanpa mengubah jawaban.
- Pastikan posisi kontrol tidak memecah hubungan visual antara pertanyaan dan pilihan jawaban serta tetap nyaman pada layar ponsel.
- Keputusan ini menetapkan pedoman UI; implementasi dan pengujian aktual belum terkonfirmasi.


## Navigasi Setelah Memilih Jawaban — Berikutnya Manual (Pilihan A)
- Setelah peserta memilih jawaban, jangan otomatis berpindah ke soal berikutnya.
- Peserta menekan tombol **Berikutnya** secara manual untuk melanjutkan.
- Pertahankan jawaban yang sudah dipilih dan berhasil disimpan ketika peserta belum menekan tombol berikutnya.
- Pada mode latihan mandiri, tampilkan umpan balik langsung setelah jawaban diterima dan disimpan; peserta kemudian menekan **Soal Berikutnya**.
- Pada mode simulasi CAT, jangan tampilkan kunci atau pembahasan sebelum sesi berakhir; peserta dapat meninjau atau mengubah jawaban sebelum pengiriman akhir sesuai kebijakan sesi.
- Jika penyimpanan jawaban gagal, jangan berpindah seolah-olah jawaban telah tersimpan; tampilkan status dan opsi mencoba lagi.
- Tombol navigasi harus jelas, mudah disentuh, dan mengikuti batas soal pertama/terakhir.
- Keputusan ini menetapkan pedoman UI dan perilaku; implementasi dan pengujian aktual belum terkonfirmasi.


## Posisi Tombol Navigasi Soal — Sebelumnya Kiri, Berikutnya Kanan (Pilihan A)
- Tempatkan tombol **Sebelumnya** di sisi kiri dan **Berikutnya** di sisi kanan, sejajar pada bagian bawah area soal.
- Tombol **Berikutnya** menjadi tindakan utama secara visual; **Sebelumnya** menjadi tindakan sekunder.
- Pada soal pertama, tombol **Sebelumnya** dinonaktifkan atau tidak ditampilkan; pilih satu pola secara konsisten di seluruh sesi.
- Pada soal terakhir, tombol **Berikutnya** diganti atau disesuaikan dengan tindakan **Selesai** sesuai alur konfirmasi pengakhiran.
- Pada latihan mandiri, label tindakan setelah umpan balik adalah **Soal Berikutnya**.
- Pastikan kedua tombol memiliki area sentuh memadai dan tetap terlihat pada layar ponsel tanpa menutupi konten.
- Keputusan ini menetapkan pedoman UI; implementasi dan pengujian aktual belum terkonfirmasi.


## Informasi Posisi Soal — Di Atas Pertanyaan (Pilihan A)
- Tampilkan informasi **Soal X dari Y** tepat di atas teks pertanyaan.
- Gunakan nomor soal aktif dan jumlah total soal dari konfigurasi sesi yang benar-benar dimuat.
- Format harus ringkas, mudah dibaca, dan konsisten di seluruh sesi.
- Jangan menampilkan posisi soal sebagai pengganti timer; keduanya memiliki fungsi berbeda.
- Pastikan informasi tetap terlihat pada layar ponsel dan tidak mengurangi keterbacaan pertanyaan.
- Jika total soal belum berhasil dimuat, tampilkan status pemuatan/kesalahan yang sesuai, bukan angka perkiraan.
- Keputusan ini menetapkan pedoman UI; implementasi dan pengujian aktual belum terkonfirmasi.


## Tipografi Pertanyaan Kuis — Ukuran Sedang, Kata Kunci Tebal (Pilihan C)
- Gunakan ukuran teks pertanyaan sedang dengan bobot reguler sebagai gaya dasar.
- Cetak tebal hanya kata atau frasa kunci yang memang membantu peserta memahami fokus pertanyaan; jangan menebalkan seluruh kalimat secara otomatis.
- Penekanan harus mempertahankan makna asli soal dan tidak memberi petunjuk jawaban yang tidak disengaja.
- Pertahankan kontras teks yang memadai, spasi baris nyaman, dan keterbacaan pada layar ponsel.
- Untuk stimulus panjang, tabel, atau soal berbasis gambar, gunakan tata letak responsif tanpa mengecilkan teks hingga sulit dibaca.
- Hormati zoom sistem/peramban dan jangan mengunci pembesaran layar.
- Keputusan ini menetapkan pedoman UI; implementasi dan pengujian aktual belum terkonfirmasi.


## Tampilan Pilihan Jawaban — Kartu Terpisah dengan Lingkaran Huruf (Pilihan A)
- Tampilkan setiap opsi jawaban sebagai kartu terpisah dengan huruf pilihan di dalam lingkaran.
- Gunakan label A, B, C, D sesuai urutan opsi dari data soal; dukung jumlah opsi lain jika konfigurasi soal memang mengizinkannya.
- Seluruh area kartu menjadi target sentuh untuk memilih opsi, dengan ukuran sentuh memadai pada perangkat seluler.
- Bedakan keadaan normal, dipilih, dan terkunci setelah jawaban diterima melalui kombinasi border, ikon/label, dan warna; jangan mengandalkan warna saja.
- Tampilkan teks jawaban dengan ukuran yang nyaman dibaca dan tata letak responsif untuk jawaban panjang, tabel, atau gambar.
- Pada latihan mandiri, setelah jawaban berhasil diterima dan disimpan, tampilkan umpan balik serta kunci pilihan sesuai aturan latihan mandiri.
- Pada simulasi CAT, pilihan tetap dapat ditinjau/diubah sebelum sesi dikirim; jangan tampilkan kunci atau pembahasan selama sesi.
- Kegagalan simpan harus mempertahankan kesempatan memilih ulang/mencoba simpan; jangan tampilkan status terpilih sebagai jawaban tersimpan sebelum backend mengonfirmasi.
- Keputusan ini menetapkan pedoman UI dan perilaku; implementasi serta pengujian aktual belum terkonfirmasi.
