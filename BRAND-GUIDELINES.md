# BINTARA SMART — Brand Guidelines v1.0

## Keputusan identitas
- Konsep: A — Shield Modern.
- Palet: Navy–Gold.
- Nama produk: BINTARA SMART.
- Deskripsi: Bimbingan Belajar Seleksi Bintara Polri PTU/SPKT.
- Tagline resmi: **Belajar • Berlatih • Siap Seleksi**.

## Tagline resmi
**Belajar • Berlatih • Siap Seleksi**

Gunakan tagline dengan pemisah titik tengah (•), kapitalisasi seperti di atas, dan tanpa tanda baca penutup. Tagline digunakan pada splash screen, materi pengenalan, dan materi promosi. Jangan menambahkan klaim kelulusan atau afiliasi resmi.

## Prinsip penggunaan
Identitas ini adalah merek produk pendidikan independen. BINTARA SMART bukan aplikasi resmi Polri dan tidak boleh menggunakan atau meniru lambang, logo, atribut, atau identitas resmi Polri. Hindari klaim afiliasi, dukungan, atau jaminan kelulusan.

## Palet warna
| Token | HEX | Penggunaan |
|---|---|---|
| Navy utama | #0D2B52 | Header, latar utama, ikon aplikasi |
| Navy sekunder | #14406B | Kartu, panel, variasi latar |
| Emas utama | #D4AF37 | Aksen, tombol utama, garis pemisah |
| Emas muda | #F6D37A | Highlight dan teks aksen di latar gelap |
| Abu terang | #F3F6FA | Latar konten |
| Putih | #FFFFFF | Kartu dan teks kontras |

## Tipografi
- Utama: Poppins.
- Fallback teknis: system-ui, Arial, sans-serif; bukan keluarga font desain kedua.
- Heading: Poppins Bold / 700–800.
- Subheading: Poppins SemiBold / 600.
- Isi: Poppins Regular / 400.

## Ikon menu latihan
Empat ikon kategori memakai gaya **Flat Modern** pada latar navy (#0D2B52), dengan garis utama emas (#D4AF37) dan detail putih (#FFFFFF). Set ikon dibuat konsisten dalam kanvas 128×128 dengan sudut membulat dan emblem bintang kecil sebagai penanda kategori produk.
- `assets/icon-academic.svg` — buku terbuka: Tes Akademik.
- `assets/icon-psychology.svg` — otak/jaringan berpikir: Tes Psikologi.
- `assets/icon-physical.svg` — pelari: Tes Jasmani.
- `assets/icon-health.svg` — perisai dan tanda medis: Tes Kesehatan.

## Standar ilustrasi pembelajaran
Gunakan gaya **Flat Modern** dengan palet navy (#0D2B52), navy sekunder (#14406B), emas (#D4AF37), emas muda (#F6D37A), dan putih. Bentuk sederhana, bidang warna bersih, minim detail, tanpa foto realistis dan tanpa lambang resmi Polri. Ilustrasi kategori SVG 640×360:
- `assets/illustrations/academic.svg` — buku dan catatan belajar.
- `assets/illustrations/psychology.svg` — otak dan simbol berpikir.
- `assets/illustrations/physical.svg` — figur berlari dan stopwatch.
- `assets/illustrations/health.svg` — perisai medis dan daftar pemeriksaan.

## Standar avatar dan foto profil
- Avatar bawaan: ilustrasi vektor netral pada `assets/brand/avatar-default.svg`, gaya Flat Modern, palet navy–gold, tanpa atribut atau lambang resmi.
- Peserta dapat mengunggah foto profil sendiri dan menggantinya kapan saja.
- Jika belum ada foto, tampilkan avatar bawaan; jangan gunakan foto contoh seolah-olah merupakan identitas pengguna.
- Foto profil adalah data pribadi: simpan pada bucket Supabase **private**, bukan bucket publik. Gunakan kebijakan Storage yang membatasi baca/tulis ke pemilik berkas yang terautentikasi.
- Validasi MIME type gambar yang diizinkan (JPEG, PNG, WebP), batas ukuran unggahan yang ditetapkan aplikasi, nama objek acak, serta dimensi gambar. Jangan mempercayai ekstensi nama file saja.
- Tampilkan foto melalui signed URL berumur pendek atau mekanisme akses privat; jangan menyimpan URL publik.
- Sediakan tindakan ganti foto dan hapus foto. Saat mengganti/menghapus, bersihkan objek lama setelah perubahan profil berhasil.
- Jangan meminta atau mengunggah foto KTP, kartu keluarga, atau dokumen kesehatan sebagai foto profil.
- Kebijakan retensi, persetujuan, dan penghapusan data harus dijelaskan dalam kebijakan privasi aplikasi.

## Karakter pemandu
- Karakter utama: satu instruktur pria dewasa muda bergaya ilustrasi **Flat Modern**.
- Fungsi: pemandu navigasi belajar, petunjuk penggunaan, pengantar latihan, dan pendamping pesan informatif.
- Penampilan: polo navy (#0D2B52), aksen emas (#D4AF37), detail putih; ramah dan profesional, tidak menyerupai personel atau atribut resmi Polri.
- Master aset: `assets/brand/guide-mascot.svg`. Pertahankan wajah, pakaian, proporsi, dan palet pada semua variasi.
- Prioritaskan onboarding, tips, empty states, dan bantuan kontekstual; hindari penggunaan berlebihan.
- Karakter bukan instruktur resmi Polri, tidak menjamin kelulusan, dan tidak memberikan keputusan medis/psikologis.

## Sistem penghargaan belajar
- Model penghargaan: gabungan **XP, level, dan lencana**.
- XP diberikan hanya untuk aktivitas belajar yang tercatat dan tervalidasi, seperti menyelesaikan sesi latihan, menuntaskan materi, dan menjaga konsistensi belajar.
- Jawaban benar dapat memengaruhi skor latihan; XP tidak boleh menjadi pengganti nilai kemampuan atau prediksi kelulusan.
- Level ditentukan oleh total XP kumulatif. Ambang XP tiap level harus dapat dikonfigurasi dan diumumkan secara transparan.
- Lencana contoh: Pemula, Disiplin, Akademik, dan Konsisten. Setiap lencana harus memiliki syarat pencapaian yang jelas, dapat diperiksa, dan tidak mudah dieksploitasi.
- Hindari XP berulang dari membuka halaman, refresh, atau mengulang aktivitas yang sama tanpa batas. Terapkan idempotensi transaksi dan batas pemberian XP di sisi server.
- Master aset: `assets/rewards/badge-pemula.svg`, `badge-disiplin.svg`, `badge-akademik.svg`, `badge-konsisten.svg`, dan `xp-star.svg`.
- Tampilkan progres dan alasan penghargaan kepada peserta. Jangan menjanjikan kelulusan seleksi berdasarkan level atau lencana.

## Aset sumber
- `icon.svg`: simbol perisai B + buku terbuka; ikon situs dan aplikasi.
- `assets/brand/logo-mark.svg`: simbol tanpa wordmark.
- `assets/brand/logo-horizontal.svg`: logo horizontal untuk header dan dokumen.
- `assets/brand/splash-screen.svg`: rancangan splash screen.
- `assets/brand/favicon.svg`: favicon vektor.
- `assets/brand/app-icon-192.svg` dan `app-icon-512.svg`: sumber ikon PWA vektor.

## Ruang aman dan ukuran
- Ruang aman minimum di sekeliling simbol: setara 12% lebar simbol.
- Jangan meregangkan, memutar, mengubah proporsi, atau mengganti warna logo.
- Hindari menaruh logo emas di atas latar yang ramai atau kontras rendah.
- Versi PNG 192/512 px, ikon Android adaptive foreground/background, dan aset Play Store perlu diekspor dari sumber vektor saat tahap packaging Android.

## Catatan rilis
SVG adalah master artwork yang dapat diskalakan. Sebelum rilis Play Store, ekspor dan uji PNG launcher icon, adaptive icon, feature graphic, dan screenshot sesuai spesifikasi Play Console terkini.

## Standar antarmuka CAT (Computer Assisted Test)
- Gaya CAT: **Profesional**. Prioritaskan keterbacaan, fokus, konsistensi, dan minim distraksi; jangan memakai animasi atau elemen gamifikasi yang mengganggu pengerjaan.
- Area informasi ujian menampilkan nama simulasi, nomor soal aktif, jumlah soal, progres pengerjaan, dan sisa waktu secara jelas.
- Pilihan jawaban ditampilkan sebagai baris/kartu terpisah dengan area sentuh yang memadai. Status terpilih harus terlihat jelas dan dapat diakses.
- Sediakan tombol **Sebelumnya** dan **Berikutnya**, serta panel nomor soal untuk berpindah langsung. Nomor soal membedakan status belum dijawab, sudah dijawab, dan soal aktif.
- Perpindahan soal tidak boleh menghapus jawaban yang telah dipilih. Jawaban tersimpan secara andal selama sesi; tampilkan indikator penyimpanan bila penyimpanan tidak instan.
- Umpan balik hasil bersifat **dapat dikonfigurasi admin** per paket/simulasi: setelah ujian selesai (mode standar), setelah setiap jawaban, atau opsi lain yang secara eksplisit diaktifkan. Pengaturan harus dijelaskan sebelum peserta memulai ujian.
- Mode umpan balik langsung tidak boleh mengubah jawaban atau membocorkan kunci jawaban jika simulasi dimaksudkan mengukur performa ujian.
- Saat waktu habis, sistem menutup sesi dan mengirim jawaban yang sudah tersimpan untuk dinilai. Tampilkan konfirmasi sebelum peserta mengakhiri ujian lebih awal.
- Hasil minimal memuat skor, jumlah benar/salah/kosong, durasi, dan pembahasan sesuai izin konten. Pisahkan skor latihan dari XP/level/lencana.
- Aturan durasi, jumlah soal, metode skor, penalti jawaban salah, dan ambang kelulusan harus ditetapkan per paket berdasarkan sumber/keputusan kurikulum yang dapat ditelusuri. Jangan menganggap ada penalti atau ambang resmi tanpa dasar tertulis.
- CAT adalah fitur latihan independen, bukan sistem CAT resmi Polri. Jangan menggunakan logo/lambang resmi atau menyatakan hasil simulasi sebagai prediksi atau jaminan kelulusan.


## Standar desain beranda peserta
- Konsep beranda: **Sederhana**. Halaman setelah login harus langsung mengarahkan peserta ke empat kategori latihan utama: Akademik, Psikologi, Jasmani, dan Kesehatan.
- Urutan prioritas: identitas/profil peserta, empat kartu kategori latihan, lalu tautan sekunder seperti materi pembelajaran dan aturan seleksi.
- Hindari menjadikan statistik, target harian, misi, XP, atau riwayat sebagai elemen dominan di halaman utama. Informasi progres terperinci ditempatkan pada halaman Statistik.
- Kartu kategori harus konsisten, mudah dikenali, memiliki label dan deskripsi singkat, serta area sentuh yang memadai untuk perangkat seluler.
- Pertahankan navigasi bawah yang ringkas. Jangan menambahkan menu utama yang menduplikasi kategori latihan.
- Gunakan palet navy–gold, tipografi Poppins, dan ilustrasi kategori yang telah ditetapkan. Pastikan tata letak responsif dan tetap terbaca pada layar kecil.

## Standar susunan menu latihan beranda
- Susunan kategori utama: **grid 2 × 2** pada layar ponsel dan tetap dua kolom pada layar yang lebih lebar selama ruang mencukupi.
- Urutan tetap: Tes Akademik, Tes Psikologi, Tes Jasmani, Tes Kesehatan.
- Setiap kartu memuat ikon kategori, nama tes, deskripsi singkat, dan tautan/tindakan untuk membuka materi atau latihan terkait.
- Keempat kartu harus terlihat sebagai satu kelompok utama tanpa perlu digeser secara horizontal.
- Jaga tinggi kartu, jarak, ukuran ikon, dan area sentuh tetap konsisten. Pada layar sangat sempit, sesuaikan ukuran teks dan padding tanpa mengubah urutan kategori.

## Standar tampilan profil di bagian atas beranda
- Pilihan: **A — Profil ringkas**.
- Tampilkan avatar/foto profil, nama peserta, dan jalur persiapan (Bintara PTU/SPKT) dalam satu kartu profil yang kompak.
- Profil berfungsi sebagai identitas dan konteks akun, bukan sebagai area sambutan atau promosi yang mengambil ruang besar.
- Jangan menampilkan sapaan panjang, statistik progres, XP, atau target harian di dalam kartu profil beranda.
- Gunakan avatar bawaan bila peserta belum mengunggah foto. Nama dan jalur harus tetap terbaca pada layar ponsel kecil.
- Pertahankan konsistensi dengan palet navy–gold dan tipografi Poppins.

## Standar banner informasi beranda
- Pilihan: **C — Informasi dinamis yang dikelola admin**.
- Banner beranda digunakan untuk pengumuman penting, perubahan informasi persiapan, pemeliharaan layanan, atau pengingat yang relevan bagi peserta; bukan teks promosi permanen.
- Konten minimal: judul/pesan singkat, kategori informasi, periode tayang, dan tujuan tautan opsional.
- Admin harus dapat membuat, mengubah, menjadwalkan, mengaktifkan, dan menonaktifkan pengumuman.
- Hanya pengumuman aktif yang berada dalam periode tayang yang boleh ditampilkan. Jika tidak ada pengumuman aktif, banner disembunyikan agar beranda tetap ringkas.
- Batasi panjang pesan agar tidak mendesak kartu kategori ke bawah. Pesan harus responsif, terbaca, dan tidak menghalangi navigasi.
- Informasi terkait aturan seleksi harus mencantumkan sumber dan tanggal pembaruan; jangan menampilkan informasi yang belum diverifikasi sebagai ketentuan resmi.
- Hindari klaim afiliasi resmi Polri, jaminan kelulusan, atau urgensi palsu.

## Standar visual kartu kategori latihan
- Pilihan: **A — Kartu navy dengan ilustrasi kategori**.
- Pertahankan kartu berlatar navy dengan ilustrasi Flat Modern untuk empat kategori utama: Tes Akademik, Tes Psikologi, Tes Jasmani, dan Tes Kesehatan.
- Gunakan ilustrasi kategori yang sudah ditetapkan; jangan mengganti dengan emoji atau ikon dari gaya visual yang berbeda.
- Setiap kartu memuat nama kategori, deskripsi singkat, dan petunjuk tindakan yang jelas.
- Pertahankan grid 2 × 2, ukuran kartu dan area sentuh yang konsisten, serta kontras teks yang memenuhi keterbacaan.
- Aksen emas digunakan secukupnya untuk identitas dan penekanan, bukan sebagai latar dominan seluruh kartu.
- Pada layar kecil, prioritaskan keterbacaan label dan deskripsi; hindari teks terlalu kecil atau terpotong.

## Standar navigasi bawah peserta
- Pilihan: **A — Empat menu tetap**.
- Navigasi bawah peserta memuat empat item: **Beranda**, **Tryout**, **Statistik**, dan **Pengaturan**.
- Urutan, label, dan ikon harus konsisten di seluruh halaman peserta.
- Tampilkan status aktif dengan pembeda visual yang jelas; item lain tetap memiliki kontras memadai.
- Navigasi harus mudah dijangkau dengan ibu jari, memperhitungkan safe area perangkat, dan tidak menutupi konten halaman.
- Materi belajar dan empat kategori tes tetap dapat diakses dari beranda; jangan menambah item navigasi bawah hanya untuk menduplikasi tautan tersebut.
- Jangan memasukkan menu admin ke navigasi peserta. Akses admin harus mengikuti otorisasi peran di sisi server.

## Standar halaman Statistik peserta
- Pilihan: **A — Visual Dashboard**.
- Halaman Statistik memprioritaskan ringkasan performa yang mudah dipahami: skor terbaru/terbaik atau rata-rata yang definisinya jelas, perkembangan skor dari waktu ke waktu, dan perbandingan performa antar kategori tes.
- Gunakan grafik yang memiliki judul, label sumbu/periode, satuan skor, dan keterangan yang dapat dipahami; jangan menyajikan grafik dekoratif tanpa makna analitis.
- Perbandingan kategori harus menggunakan skala dan metode skor yang konsisten. Jika paket tes memiliki jumlah soal, bobot, atau skala berbeda, tampilkan konteks tersebut dan jangan membandingkan skor mentah secara langsung.
- Sertakan indikator kategori yang perlu ditingkatkan berdasarkan hasil latihan yang tersedia. Jelaskan dasar pengelompokan; jangan menyebutnya sebagai prediksi kelulusan.
- Riwayat tryout ditampilkan sebagai bagian pendukung di bawah ringkasan visual, dengan tanggal, nama simulasi, skor, dan akses ke rincian hasil bila tersedia.
- Tampilkan keadaan kosong yang informatif bila peserta belum memiliki hasil tryout; jangan membuat data contoh seolah-olah merupakan hasil peserta.
- Statistik harus responsif, dapat dibaca pada ponsel, dan menggunakan palet navy–gold serta tipografi Poppins secara konsisten.
- Bedakan data latihan, XP, level, dan lencana. XP bukan skor kemampuan dan bukan prediksi kelulusan.
- Statistik hanya boleh menampilkan data milik peserta yang sedang masuk; pembatasan akses wajib ditegakkan melalui autentikasi dan kebijakan RLS di backend.

## Standar halaman Hasil Tryout
- Pilihan: **B — Pembahasan soal sebagai fokus utama**.
- Setelah tryout selesai, halaman hasil memprioritaskan evaluasi per soal: nomor soal, jawaban peserta, kunci jawaban, status benar/salah/kosong, dan pembahasan yang relevan.
- Skor keseluruhan dan ringkasan jumlah benar/salah/kosong tetap ditampilkan pada bagian atas sebagai konteks, tetapi tidak mendominasi halaman.
- Pembahasan hanya ditampilkan sesuai konfigurasi paket dan izin konten. Jika kunci atau pembahasan belum tersedia/diizinkan, tampilkan status yang jelas dan jangan mengarang penjelasan.
- Sediakan navigasi antarsoal dan filter sederhana (misalnya semua, benar, salah, kosong) bila jumlah soal cukup banyak; pertahankan posisi dan keterbacaan pada perangkat seluler.
- Jawaban yang dipilih peserta harus dibedakan secara visual dari kunci jawaban. Jangan mengandalkan warna saja; sertakan label/status teks.
- Tampilkan alasan jawaban benar secara ringkas, berbasis materi yang dapat diverifikasi, dan hindari pembahasan yang mengklaim sebagai ketentuan resmi tanpa sumber.
- Berikan tindakan lanjutan yang jelas, seperti kembali ke daftar tryout atau mengulang latihan jika paket mengizinkan.
- Jangan menyamakan hasil tryout dengan nilai resmi seleksi atau menyajikannya sebagai prediksi/jaminan kelulusan.

## Standar halaman Daftar Tryout
- Pilihan: **B — Daftar tryout berdasarkan kategori**.
- Kelompok utama mengikuti empat kategori latihan BINTARA SMART: Tes Akademik, Tes Psikologi, Tes Jasmani, dan Tes Kesehatan.
- Setiap kategori menampilkan paket tryout yang tersedia dalam bentuk daftar/kartu ringkas; kartu memuat judul paket, jenis/kategori tes, jumlah soal, durasi, dan status/ketersediaan bila datanya tersedia.
- Tombol tindakan harus menyatakan langkah berikutnya dengan jelas, misalnya **Mulai Tryout** atau **Lanjutkan** untuk sesi yang memang dapat dilanjutkan.
- Jangan menampilkan paket yang tidak tersedia bagi jalur peserta atau yang belum dipublikasikan.
- Detail jumlah soal, durasi, aturan penilaian, dan mode umpan balik harus sesuai konfigurasi paket; jangan mengarang atau menganggapnya sebagai ketentuan resmi.
- Jika suatu kategori belum memiliki paket aktif, tampilkan keadaan kosong yang informatif tanpa membuat paket fiktif.
- Tata letak harus responsif dan mudah digunakan di ponsel, konsisten dengan navigasi bawah peserta dan identitas visual navy–gold.

## Standar halaman Materi Belajar
- Pilihan: **A — Materi berbentuk modul**.
- Susun materi secara hierarkis berdasarkan kategori tes, bab, dan subbab/modul. Struktur kategori mengikuti ruang lingkup BINTARA SMART: Tes Akademik, Tes Psikologi, Tes Jasmani, dan Tes Kesehatan.
- Setiap modul sekurang-kurangnya memiliki judul, ringkasan/tujuan pembelajaran, isi materi, dan status publikasi. Tambahkan estimasi durasi atau prasyarat hanya jika datanya ditetapkan.
- Materi disajikan berurutan agar peserta dapat belajar bertahap, tetapi navigasi antar-modul tetap jelas. Peserta dapat membuka kembali modul yang telah dipelajari.
- Catat progres penyelesaian per peserta dan per modul. Status progres harus berasal dari aktivitas yang benar-benar tercatat; jangan menandai modul selesai hanya karena halaman dibuka.
- Sediakan tindakan **Lanjutkan belajar** yang mengarahkan peserta ke modul terakhir yang relevan, jika riwayat belajar tersedia.
- Latihan atau tryout terkait dapat ditautkan dari modul, tetapi hasil latihan tetap dicatat terpisah dari status penyelesaian materi dan XP.
- Admin yang berwenang dapat membuat, mengubah, mengurutkan, menerbitkan, mengarsipkan, dan menonaktifkan modul. Perubahan konten harus memiliki validasi dan tidak boleh menghapus riwayat progres peserta secara tidak sengaja.
- Materi yang belum diterbitkan atau tidak tersedia untuk jalur peserta tidak boleh tampil sebagai materi aktif. Tampilkan keadaan kosong yang informatif bila suatu kategori belum memiliki modul.
- Konten harus memiliki sumber dan tanggal pembaruan bila memuat informasi faktual tentang tahapan atau aturan seleksi. Bedakan materi persiapan umum dari ketentuan resmi yang telah diverifikasi.
- Struktur modul dapat dikembangkan dengan ilustrasi, gambar, atau video sebagai media pendukung; media bukan syarat agar modul dapat diterbitkan.
- Halaman harus responsif, mudah dibaca di ponsel, konsisten dengan palet navy–gold dan tipografi Poppins, serta tidak menggunakan lambang atau identitas resmi Polri.
- BINTARA SMART adalah platform persiapan independen. Materi tidak boleh menjanjikan kelulusan atau menyatakan bahwa konten merupakan materi resmi Polri tanpa bukti dan izin yang sah.

## Standar tampilan Detail Modul
- Pilihan: **B — Materi dibagi per halaman**.
- Setiap modul dibagi menjadi halaman-halaman pendek yang tersusun berurutan; satu halaman membahas satu subtopik atau satu gagasan utama.
- Tampilkan judul modul, judul halaman/subtopik, dan indikator posisi/progres (misalnya halaman 2 dari 6) secara jelas.
- Sediakan navigasi **Sebelumnya** dan **Berikutnya** yang konsisten serta mudah dijangkau pada layar ponsel. Navigasi tidak boleh menghapus progres yang telah tercatat.
- Sediakan akses ke daftar isi/daftar halaman agar peserta dapat berpindah ke bagian yang sudah tersedia. Tandai halaman aktif dan status penyelesaian dengan label yang jelas.
- Simpan posisi belajar terakhir per peserta dan per modul agar peserta dapat melanjutkan dari halaman terakhir yang dibuka.
- Status halaman selesai harus mengikuti aturan penyelesaian yang ditetapkan aplikasi (misalnya tindakan tandai selesai atau penyelesaian aktivitas yang diwajibkan), bukan sekadar halaman pernah dimuat.
- Gunakan tipografi yang nyaman dibaca, paragraf ringkas, subjudul, daftar, dan ilustrasi seperlunya. Hindari memecah satu gagasan secara tidak wajar hanya untuk menambah jumlah halaman.
- Pada halaman terakhir modul, tampilkan rangkuman dan tautan latihan terkait bila tersedia. Jangan otomatis menyatakan peserta menguasai materi hanya karena seluruh halaman dibuka.
- Halaman harus responsif, dapat digunakan dengan keyboard/pembaca layar, dan konsisten dengan identitas navy–gold serta tipografi Poppins.

## Standar penyelesaian halaman materi
- Pilihan: **A — Tombol Tandai Selesai**.
- Peserta secara eksplisit menekan tombol **Tandai Selesai** setelah mempelajari halaman. Sistem mencatat status penyelesaian untuk peserta dan halaman terkait.
- Membuka halaman, menggulir sampai bawah, atau berpindah halaman tidak otomatis menandai materi selesai.
- Setelah berhasil dicatat, tampilkan status **Selesai** dan perubahan progres modul secara jelas. Cegah pencatatan ganda yang menambah progres lebih dari satu kali.
- Sediakan cara yang jelas untuk membuka kembali halaman yang telah selesai tanpa menghapus riwayat penyelesaian sebelumnya.
- Jika penyimpanan gagal, jangan tampilkan status selesai; berikan pesan kegagalan dan kesempatan mencoba kembali.
- Penyelesaian materi adalah catatan aktivitas belajar, bukan bukti penguasaan kompetensi atau prediksi kelulusan. Evaluasi pemahaman dilakukan melalui latihan/tes terpisah.

## Standar latihan setelah modul
- Pilihan: **A — Kuis singkat pada akhir setiap modul**.
- Setiap modul dapat diakhiri kuis singkat untuk memeriksa pemahaman terhadap pokok materi yang baru dipelajari.
- Jumlah soal, batas waktu (jika digunakan), metode penilaian, dan ketersediaan pembahasan harus dapat dikonfigurasi admin per kuis. Jangan mematok jumlah soal tetap untuk semua modul.
- Kuis hanya memuat soal yang relevan dengan tujuan dan isi modul. Konten soal serta kunci jawaban harus ditinjau sebelum dipublikasikan.
- Setelah peserta mengirim jawaban, tampilkan hasil yang jelas, termasuk skor atau ringkasan jawaban dan pembahasan sesuai pengaturan kuis.
- Kuis modul tidak otomatis menjadi syarat untuk membuka modul berikutnya, kecuali suatu jalur pembelajaran secara eksplisit dikonfigurasi demikian dan ketentuannya dijelaskan kepada peserta.
- Catat percobaan dan hasil kuis secara terpisah dari status **Tandai Selesai** pada materi. Jangan mengubah status penyelesaian materi hanya berdasarkan nilai kuis.
- Pengulangan kuis, batas percobaan, dan pengacakan soal/pilihan harus dapat diatur per kuis. Riwayat percobaan harus tetap konsisten dan tidak boleh ditimpa secara tidak sengaja.
- Jangan menyebut hasil kuis sebagai nilai resmi seleksi atau prediksi kelulusan.

## Standar umpan balik kuis modul
- Pilihan: **C — Mode umpan balik dapat dikonfigurasi admin**.
- Admin dapat memilih mode umpan balik per kuis: (1) langsung setelah setiap jawaban, atau (2) setelah seluruh kuis dikirim.
- Mode umpan balik harus dijelaskan sebelum peserta memulai kuis; peserta tidak boleh dikejutkan oleh aturan yang mengubah pengalaman pengerjaan.
- Pada mode langsung, tampilkan status benar/salah dan pembahasan setelah jawaban dikunci. Jika peserta boleh mengubah jawaban, aturan penguncian harus dijelaskan dan konsisten.
- Pada mode setelah selesai, jangan tampilkan kunci atau pembahasan selama pengerjaan. Tampilkan hasil dan pembahasan setelah jawaban dikirim dan dinilai.
- Admin dapat mengatur ketersediaan pembahasan. Jika pembahasan tidak tersedia atau belum disetujui, jangan membuat penjelasan otomatis yang tidak tervalidasi.
- Mode umpan balik tidak boleh mengubah jawaban peserta, skor, atau riwayat percobaan secara diam-diam.
- Untuk kuis yang dimaksudkan sebagai evaluasi tanpa bantuan, gunakan umpan balik setelah selesai. Mode langsung lebih sesuai untuk latihan formatif.

## Standar tampilan daftar modul
- Pilihan: **A — Kartu modul**.
- Daftar modul ditampilkan sebagai kartu-kartu konsisten yang mudah dipindai pada layar ponsel.
- Setiap kartu menampilkan nomor/urutan modul, judul, deskripsi singkat, dan status/progres penyelesaian jika tersedia.
- Gunakan indikator progres yang merepresentasikan halaman yang benar-benar selesai; jangan mengarang persentase atau menampilkan progres jika data belum tersedia.
- Kartu menyediakan tindakan yang jelas untuk membuka atau melanjutkan modul. Modul yang telah selesai tetap dapat dibuka kembali.
- Secara default, peserta boleh memilih modul yang tersedia tanpa harus menyelesaikan modul sebelumnya. Pembatasan urutan hanya boleh diterapkan jika admin mengaktifkannya secara eksplisit dan alasannya dijelaskan.
- Modul yang belum diterbitkan atau tidak tersedia untuk jalur peserta tidak ditampilkan sebagai konten aktif.
- Pertahankan hierarki visual judul, deskripsi, dan status; gunakan warna navy–gold, tipografi Poppins, jarak konsisten, dan area sentuh yang memadai.
- Jika suatu kategori belum memiliki modul aktif, tampilkan keadaan kosong yang informatif dan jangan membuat kartu modul fiktif.


## Standar pencarian dan filter daftar Materi Belajar
- Pilihan: **C — Pencarian dan filter gabungan**.
- Sediakan kolom pencarian yang mencocokkan judul modul dan kata kunci yang relevan. Pencarian harus mengabaikan perbedaan kapitalisasi.
- Sediakan filter kategori: Tes Akademik, Tes Psikologi, Tes Jasmani, dan Tes Kesehatan.
- Sediakan filter status progres: Belum dimulai, Sedang dipelajari, dan Selesai. Status harus dihitung dari catatan progres peserta yang tersimpan, bukan dari perkiraan tampilan.
- Pencarian teks dan filter kategori/status harus dapat diterapkan bersamaan; hasil yang ditampilkan memenuhi seluruh kriteria aktif.
- Sediakan tindakan untuk menghapus filter/kata pencarian agar peserta dapat kembali melihat seluruh modul yang tersedia.
- Tampilkan keadaan hasil kosong yang jelas ketika tidak ada modul yang cocok, tanpa menyamarkannya sebagai kesalahan sistem.
- Filter hanya berlaku pada modul yang telah diterbitkan dan tersedia untuk jalur peserta. Jangan membocorkan modul draf atau konten yang tidak diizinkan.
- Pada layar ponsel, kontrol pencarian dan filter harus ringkas, mudah dijangkau, dan tidak menghabiskan ruang lebih besar daripada daftar modul.


## Standar indikator progres pada kartu modul
- Pilihan: **C — Bar progres disertai angka halaman**.
- Setiap kartu modul menampilkan bar progres visual dan hitungan halaman selesai dibandingkan total halaman, misalnya **3/5 halaman**.
- Persentase progres dihitung dari jumlah halaman yang status selesainya telah berhasil tersimpan dibagi jumlah seluruh halaman aktif dalam modul.
- Hanya halaman yang secara eksplisit ditandai selesai dan berhasil dicatat oleh sistem yang dihitung. Halaman yang sekadar dibuka, digulir, atau pernah dikunjungi tidak menambah progres.
- Jika total halaman belum tersedia atau progres belum dapat dihitung, jangan menampilkan persentase atau angka perkiraan; tampilkan status yang sesuai seperti **Belum dimulai**.
- Untuk modul yang seluruh halamannya selesai, tampilkan status **Selesai** secara jelas. Peserta tetap dapat membuka kembali modul tanpa menghapus riwayat penyelesaian.
- Perubahan jumlah/struktur halaman oleh admin harus ditangani secara konsisten agar persentase tidak menyesatkan; progres historis tidak boleh dihapus atau ditandai selesai secara otomatis tanpa aturan migrasi yang jelas.
- Gunakan bar yang mudah terlihat, label angka yang terbaca, dan teks status; jangan mengandalkan warna saja untuk menyampaikan progres.
- Tata letak harus ringkas dan responsif agar indikator tidak mengalahkan judul serta deskripsi modul.


## Standar label status pada kartu modul
- Pilihan: **C — Label status disertai ikon dan persentase progres**.
- Tampilkan status dalam bentuk teks dan ikon yang konsisten: **Belum dimulai**, **Sedang dipelajari**, atau **Selesai**.
- Sertakan persentase progres yang dihitung dari halaman selesai yang berhasil tersimpan dibandingkan total halaman modul. Contoh: 0%, 60%, dan 100%.
- Status **Belum dimulai** hanya digunakan jika belum ada halaman modul yang tercatat selesai atau aktivitas belajar yang memenuhi definisi mulai belajar. Definisi aktivitas mulai belajar harus konsisten di seluruh aplikasi.
- Status **Sedang dipelajari** digunakan ketika modul sudah dimulai tetapi belum seluruh halamannya selesai.
- Status **Selesai** hanya digunakan ketika seluruh halaman aktif modul telah ditandai selesai dan penyimpanannya berhasil.
- Jangan menetapkan status selesai hanya berdasarkan nilai kuis atau halaman yang dibuka. Kuis dan penyelesaian materi tetap dicatat terpisah.
- Jangan mengandalkan warna saja: label teks dan ikon harus tetap menyampaikan status dengan jelas, termasuk bagi pengguna dengan gangguan persepsi warna.
- Jika data progres tidak tersedia atau gagal dimuat, tampilkan keadaan belum diketahui/gagal memuat; jangan mengasumsikan 0% atau 100%.
- Jaga komponen status ringkas dan konsisten dengan bar progres serta angka halaman pada kartu modul.


## Standar tata letak kontrol pencarian dan filter Materi Belajar
- Pilihan: **C — Filter cepat dan panel filter lanjutan**.
- Kolom pencarian judul/kata kunci ditempatkan di bagian atas daftar modul dan mudah ditemukan.
- Tampilkan pilihan kategori utama sebagai kontrol filter cepat yang terlihat langsung, dengan pilihan **Semua**, Akademik, Psikologi, Jasmani, dan Kesehatan.
- Tampilkan pilihan status utama sebagai filter cepat, sekurang-kurangnya **Semua**, **Belum dimulai**, **Sedang dipelajari**, dan **Selesai**. Gunakan istilah status yang sama dengan standar kartu modul.
- Sediakan tombol **Filter lainnya** atau kontrol setara untuk membuka panel filter lanjutan. Panel dapat memuat kategori/status lengkap dan filter tambahan di masa mendatang jika memang didukung data, seperti tingkat kesulitan atau estimasi durasi.
- Filter cepat dan filter dalam panel harus bekerja bersama dengan pencarian teks; hasil harus memenuhi seluruh kriteria yang sedang aktif.
- Tampilkan filter yang aktif sebagai chip/label yang dapat dihapus satu per satu, serta tindakan **Reset filter** untuk menghapus seluruh filter dan kata pencarian.
- Setelah panel diterapkan atau ditutup, ringkasan filter aktif harus tetap terlihat agar peserta memahami mengapa daftar modul terbatasi.
- Pada ponsel, panel filter dapat berupa bottom sheet atau panel ringkas yang mudah ditutup, tidak menutupi navigasi penting, dan mendukung ukuran teks/area sentuh yang memadai.
- Jangan menampilkan kontrol filter yang belum didukung sistem atau tidak memiliki data valid. Prioritaskan kesederhanaan dan hindari menambah filter hanya sebagai dekorasi.


## Standar keadaan kosong hasil pencarian Materi Belajar
- Pilihan: **C — Ilustrasi, pesan, dan tombol tindakan**.
- Jika pencarian dan/atau filter tidak menghasilkan modul yang cocok, tampilkan empty state khusus hasil kosong; jangan menyamarkannya sebagai kegagalan jaringan atau kesalahan sistem.
- Gunakan ilustrasi karakter pemandu BINTARA SMART dengan gaya Flat Modern dan palet navy–gold, konsisten dengan master karakter dan tidak menyerupai identitas resmi Polri.
- Tampilkan judul **Materi tidak ditemukan** dan penjelasan singkat bahwa tidak ada modul yang sesuai dengan kata kunci atau filter saat ini.
- Sediakan tombol utama **Reset Pencarian dan Filter**. Tombol ini menghapus kata kunci, seluruh filter kategori/status, dan chip filter aktif, lalu memuat kembali semua modul yang diterbitkan dan tersedia untuk jalur peserta.
- Reset hanya mengubah kriteria tampilan; tidak boleh menghapus data progres peserta.
- Jika memang belum ada modul yang diterbitkan, tampilkan empty state berbeda yang menjelaskan bahwa belum ada materi tersedia; jangan menyarankan reset pencarian sebagai solusi.
- Pastikan empty state responsif, ringkas, dan tombol dapat diakses melalui sentuhan maupun teknologi bantu.


## Standar format isi halaman Materi Belajar
- Pilihan: **C — Kombinasi artikel dan elemen visual**.
- Gunakan paragraf untuk menerangkan konsep dan konteks; gunakan subjudul untuk membagi topik menjadi bagian yang mudah dipindai.
- Gunakan daftar bernomor/tidak bernomor untuk urutan, klasifikasi, atau poin-poin; gunakan tabel hanya bila membantu membandingkan informasi.
- Gunakan kotak sorotan dengan gaya navy–gold untuk definisi, konsep inti, rumus, atau hal yang perlu diingat. Jangan memberi sorotan pada setiap paragraf.
- Ilustrasi, diagram, dan contoh kasus dapat digunakan bila menambah pemahaman; setiap visual harus relevan dengan materi, memiliki keterangan bila diperlukan, dan tidak sekadar dekoratif.
- Satu halaman membahas satu subtopik/gagasan utama sesuai standar Detail Modul. Hindari halaman terlalu padat, paragraf panjang tanpa jeda, dan ukuran huruf kecil.
- Pastikan kontras, hierarki heading, jarak antarbagian, dan lebar teks nyaman dibaca di ponsel serta mendukung pembaca layar.
- Materi faktual tentang seleksi harus menyertakan sumber dan tanggal pembaruan yang dapat ditelusuri. Jangan menampilkan contoh atau ilustrasi sebagai ketentuan resmi.
- Admin harus dapat menyusun konten melalui blok/elemen yang didukung sistem; jangan mengizinkan HTML atau skrip arbitrer yang dapat menimbulkan risiko keamanan.

## Standar penyimpanan materi favorit
- Pilihan: **A — Simpan seluruh halaman sebagai favorit**.
- Peserta dapat menandai satu halaman materi sebagai favorit melalui tindakan yang jelas, misalnya ikon bookmark dengan label aksesibel **Simpan ke Favorit**.
- Status favorit harus terlihat konsisten (tersimpan/belum tersimpan) dan dapat dibatalkan kapan saja melalui tindakan **Hapus dari Favorit**.
- Sediakan daftar **Materi Favorit** yang menampilkan halaman tersimpan beserta judul modul, judul halaman, dan kategori agar peserta dapat menemukannya kembali.
- Favorit adalah penanda pribadi untuk akses cepat; tidak mengubah progres belajar, status selesai, nilai kuis, XP, atau statistik kemampuan.
- Simpan favorit per akun peserta di backend dengan pembatasan akses sehingga hanya pemiliknya yang dapat melihat, menambah, atau menghapus favorit.
- Jika penyimpanan gagal, jangan menampilkan status favorit berhasil; beri pesan yang jelas dan sediakan kesempatan mencoba kembali.
- Hindari menyimpan salinan isi materi ke data favorit. Simpan referensi/ID halaman agar perubahan konten tetap mengikuti sumber materi yang diterbitkan.
- Jika halaman diarsipkan atau dihapus oleh admin, tangani referensi favorit secara aman dan tampilkan status konten tidak tersedia bila diperlukan; jangan mengarahkan peserta ke konten draf.
## Standar akses ke Materi Favorit
- Pilihan: **A — Ikon bookmark pada halaman Materi Belajar**.
- Tempatkan ikon bookmark pada area header halaman Materi Belajar, mudah ditemukan tetapi tidak mengalahkan judul halaman atau kontrol pencarian/filter.
- Ikon membuka halaman/daftar **Materi Favorit**; jangan gunakan ikon tanpa nama aksesibel. Berikan label teks atau tooltip **Materi Favorit** dan nama aksesibel yang setara untuk pembaca layar.
- Pada detail halaman materi, gunakan ikon bookmark untuk tindakan simpan/hapus halaman aktif. Status tersimpan harus dibedakan secara visual dan melalui label/status aksesibel.
- Daftar Materi Favorit harus dapat kembali ke halaman materi yang dirujuk dan tetap mengikuti hak akses serta status publikasi konten.
- Jangan menambahkan item Favorit ke navigasi bawah utama peserta; aksesnya tetap berada dalam konteks Materi Belajar.
## Standar urutan daftar Materi Favorit
- Pilihan: **A — Favorit terbaru disimpan di paling atas**.
- Urutkan halaman favorit berdasarkan waktu penyimpanan terbaru ke terlama (descending).
- Tampilkan informasi waktu/tanggal disimpan secara ringkas bila tersedia, menggunakan zona waktu lokal pengguna secara konsisten.
- Urutan diperbarui setelah peserta berhasil menyimpan favorit baru; penghapusan favorit menghilangkan item dari daftar setelah perubahan berhasil disimpan.
- Jangan mengubah urutan berdasarkan aktivitas membuka halaman; urutan merepresentasikan waktu favorit ditambahkan, bukan terakhir dikunjungi.
- Jika waktu penyimpanan tidak tersedia atau gagal dimuat, jangan mengarang tanggal; tetap tampilkan item dengan penanda waktu yang tidak tersedia.
## Standar pencarian dan filter Materi Favorit
- Pilihan: **C — Pencarian teks dan filter kategori**.
- Sediakan kolom pencarian untuk mencocokkan judul modul dan judul halaman favorit; pencarian mengabaikan perbedaan huruf besar/kecil.
- Sediakan filter kategori: Semua, Tes Akademik, Tes Psikologi, Tes Jasmani, dan Tes Kesehatan.
- Pencarian teks dan filter kategori harus dapat digunakan bersamaan; hasil wajib memenuhi kedua kriteria aktif.
- Kategori **Semua** menjadi kondisi awal. Perubahan kata kunci atau kategori tidak boleh mengubah urutan favorit terbaru-ke-terlama.
- Sediakan tindakan **Reset** untuk menghapus kata kunci dan mengembalikan kategori ke Semua.
- Tampilkan keadaan kosong yang berbeda untuk (1) tidak ada favorit tersimpan dan (2) tidak ada hasil yang cocok dengan pencarian/filter. Pada kondisi kedua, tawarkan reset pencarian/filter.
- Filter hanya berlaku pada favorit milik peserta yang sedang masuk. Jangan membocorkan judul atau konten favorit milik akun lain.
- Pada ponsel, kolom pencarian dan filter harus ringkas, mudah disentuh, serta tidak mengambil ruang berlebihan dari daftar.
## Standar penghapusan halaman dari Materi Favorit
- Pilihan: **A — Ikon bookmark untuk menghapus langsung**.
- Pada setiap item daftar Materi Favorit, tampilkan ikon bookmark dalam keadaan aktif/tersimpan. Peserta dapat mengetuk ikon tersebut untuk menghapus halaman dari daftar favorit tanpa dialog konfirmasi.
- Setelah permintaan penghapusan berhasil disimpan di backend, perbarui daftar dan tampilkan notifikasi singkat dengan tindakan **Urungkan**.
- Tindakan Urungkan hanya tersedia selama jangka waktu singkat yang ditetapkan aplikasi; jika dipilih, sistem menyimpan kembali referensi favorit dan memperbarui waktu penyimpanan sesuai aturan yang konsisten.
- Jika penghapusan gagal, pertahankan item pada daftar dan tampilkan pesan kegagalan; jangan memberi kesan bahwa item sudah terhapus.
- Penghapusan favorit hanya menghapus relasi favorit milik peserta. Jangan menghapus materi, halaman, progres belajar, hasil kuis, atau data peserta lainnya.
- Ikon harus memiliki label aksesibel yang berubah sesuai status, misalnya **Hapus dari Favorit** dan **Simpan ke Favorit**.


## Standar notifikasi saat menyimpan Materi Favorit
- Pilihan: **C — Snackbar dan perubahan ikon bookmark**.
- Setelah peserta meminta menyimpan halaman ke Materi Favorit, sistem mengirim perubahan ke backend terlebih dahulu.
- Hanya setelah backend mengonfirmasi penyimpanan berhasil, ubah ikon bookmark ke keadaan aktif/tersimpan dan tampilkan snackbar singkat, misalnya **Disimpan ke Materi Favorit**.
- Perubahan ikon memberikan indikator status yang tetap terlihat setelah snackbar menghilang; snackbar memberikan konfirmasi langsung atas tindakan peserta.
- Snackbar tidak boleh muncul sebagai konfirmasi berhasil sebelum penyimpanan backend dikonfirmasi.
- Jika penyimpanan gagal, jangan mengaktifkan ikon sebagai status tersimpan; tampilkan pesan kegagalan dan sediakan tindakan mencoba kembali.
- Notifikasi harus singkat, tidak menutupi kontrol penting, tidak menghalangi interaksi, dan dapat diakses pembaca layar melalui pengumuman status yang sesuai.
- Saat peserta menghapus favorit, ikuti standar penghapusan Materi Favorit yang telah ditetapkan, termasuk notifikasi singkat dan tindakan **Urungkan** setelah penghapusan berhasil.

## Standar tampilan item daftar Materi Favorit
- Pilihan: **C — Kartu dengan ikon kategori dan ringkasan singkat**.
- Setiap item favorit ditampilkan sebagai kartu ringkas yang memuat ikon kategori, judul halaman/materi, nama kategori, dan ringkasan singkat bila tersedia.
- Ikon kategori harus konsisten dengan empat kategori BINTARA SMART: Tes Akademik, Tes Psikologi, Tes Jasmani, dan Tes Kesehatan. Gunakan aset kategori yang telah ditetapkan; jangan mengganti dengan emoji atau ikon dari gaya visual berbeda.
- Tampilkan konteks modul/halaman (misalnya nama modul dan nomor halaman) agar peserta dapat mengenali lokasi materi yang disimpan.
- Tampilkan waktu/tanggal penyimpanan hanya jika tersedia dari data backend; jangan membuat tanggal contoh atau perkiraan.
- Sediakan ikon bookmark aktif sebagai tindakan **Hapus dari Favorit**, dengan label aksesibel. Penghapusan mengikuti standar penghapusan Materi Favorit, termasuk notifikasi dan tindakan **Urungkan** setelah backend mengonfirmasi keberhasilan.
- Seluruh kartu atau tindakan **Buka Materi** harus mengarahkan peserta ke halaman materi yang dirujuk, dengan pemeriksaan status publikasi dan hak akses terkini.
- Ringkasan bersifat opsional. Jika ringkasan tidak tersedia, jangan mengarang isi; tata letak harus tetap rapi tanpa ruang kosong yang tidak perlu.
- Prioritaskan keterbacaan dan kepadatan yang seimbang pada ponsel. Batasi ringkasan menjadi satu atau dua baris dengan pemotongan teks yang wajar; judul dan tindakan utama tidak boleh terpotong.
- Gunakan palet navy–gold, tipografi Poppins, kontras memadai, serta jarak dan area sentuh yang konsisten.

## Standar empty state Materi Favorit
- Pilihan: **C — Ilustrasi bookmark dan petunjuk langkah**.
- Jika peserta belum menyimpan halaman apa pun, tampilkan empty state khusus yang berfokus pada fungsi bookmark, bukan pesan kesalahan.
- Gunakan ilustrasi sederhana ikon bookmark-plus dengan gaya visual dan palet navy–gold BINTARA SMART. Tidak perlu menggunakan karakter pemandu pada keadaan kosong ini.
- Tampilkan judul yang mengarahkan tindakan, misalnya **Simpan Materi Pentingmu**.
- Sertakan petunjuk singkat: **Tekan ikon bookmark pada halaman materi untuk menyimpannya di sini.**
- Sediakan tindakan **Mulai Belajar** atau **Jelajahi Materi** yang mengarahkan peserta ke daftar Materi Belajar.
- Bedakan keadaan belum memiliki favorit dari keadaan gagal memuat data. Jika permintaan backend gagal, tampilkan pesan kegagalan dan tindakan coba lagi, bukan empty state.
- Empty state harus responsif, ringkas, mudah dipahami, dan dapat diakses melalui pembaca layar.


## Standar materi favorit yang sudah tidak tersedia
- Pilihan: **C — Pesan dengan pilihan tindakan**.
- Jika peserta membuka item favorit yang kontennya sudah diarsipkan, dihapus, tidak diterbitkan, atau tidak lagi dapat diakses, jangan tampilkan isi konten dan jangan mengarahkan ke versi draf.
- Tampilkan judul **Materi tidak tersedia** dan penjelasan singkat bahwa halaman yang disimpan sudah tidak tersedia atau tidak lagi dipublikasikan.
- Sediakan tindakan **Kembali ke Favorit** untuk kembali ke daftar Materi Favorit.
- Sediakan tindakan **Hapus dari Favorit** agar peserta dapat menghapus relasi favorit yang sudah tidak relevan. Penghapusan hanya dilakukan setelah peserta memilih tindakan tersebut dan backend mengonfirmasi keberhasilan.
- Jika penghapusan berhasil, perbarui daftar dan berikan konfirmasi singkat. Jika gagal, pertahankan item/referensinya dan tampilkan pesan kegagalan serta kesempatan mencoba kembali.
- Jangan menghapus favorit secara otomatis hanya karena konten tidak tersedia; jangan menghapus materi atau progres belajar sebagai efek samping tindakan ini.
- Jika penyebab spesifik tidak diketahui, gunakan penjelasan netral di atas. Jangan menyatakan konten dihapus atau diarsipkan secara pasti tanpa status backend yang mendukung.
- Tampilan harus konsisten dengan identitas navy–gold, responsif, dan menyediakan label aksesibel untuk seluruh tindakan.


## Standar navigasi saat membuka Materi Favorit
- Pilihan: **C — Buka halaman favorit dengan konteks modul**.
- Saat peserta memilih item Materi Favorit, arahkan langsung ke halaman spesifik yang disimpan, bukan otomatis ke halaman pertama modul.
- Pertahankan konteks modul: tampilkan identitas/judul modul, posisi halaman dalam urutan modul, dan navigasi ke halaman sebelum/sesudahnya sesuai struktur konten yang masih aktif.
- Tandai halaman yang sedang dibuka sebagai halaman favorit dengan status bookmark yang benar berdasarkan data backend.
- Sediakan akses ke daftar isi modul agar peserta dapat memahami susunan materi dan berpindah ke subtopik lain tanpa kehilangan konteks.
- Jangan mengubah progres penyelesaian hanya karena peserta membuka halaman favorit. Progres hanya berubah melalui tindakan penyelesaian yang telah ditetapkan dan berhasil disimpan.
- Jika halaman favorit tidak lagi tersedia atau peserta tidak lagi memiliki hak akses, ikuti standar **materi favorit yang sudah tidak tersedia**; jangan membuka konten draf atau versi yang tidak diizinkan.
- Navigasi harus konsisten dengan standar Detail Modul, responsif pada ponsel, dan menyediakan label aksesibel untuk kontrol navigasi.

## Standar posisi bookmark pada halaman Detail Modul
- Pilihan: **B — Ikon bookmark di pojok kanan atas header**.
- Tempatkan ikon bookmark di sisi kanan atas area header Detail Modul, sejajar dengan area judul tetapi tidak mengganggu keterbacaan judul maupun indikator halaman.
- Posisi ikon harus konsisten pada seluruh halaman/subhalaman materi dan tetap mudah dijangkau pada layar ponsel.
- Gunakan ikon bookmark dengan dua keadaan yang jelas: belum disimpan dan sudah disimpan. Sediakan nama aksesibel yang berubah sesuai tindakan, yaitu **Simpan ke Favorit** dan **Hapus dari Favorit**.
- Ikon hanya mengelola favorit untuk halaman materi yang sedang aktif; jangan mengubah progres, status penyelesaian, hasil kuis, XP, atau statistik.
- Perubahan status visual dan notifikasi berhasil hanya dilakukan setelah backend mengonfirmasi penyimpanan/penghapusan. Jika gagal, pertahankan status sebelumnya dan tampilkan pesan kegagalan.
- Jangan gunakan tombol bookmark mengambang yang menutupi isi materi atau kontrol navigasi. Pada layar sempit, pertahankan ruang aman dan jarak sentuh yang memadai.

## Standar header adaptif pada halaman Detail Modul
- Pilihan: **C — Header adaptif**.
- Header utama menampilkan navigasi kembali ke Materi Belajar, judul halaman/subtopik, ikon bookmark, indikator posisi halaman (misalnya 2/5), dan progres yang benar-benar tersimpan.
- Informasi konteks tambahan seperti kategori, bab, dan deskripsi modul dapat ditampilkan melalui detail yang dapat dibuka/tutup; jangan memenuhi area awal layar dengan metadata panjang.
- Pada ponsel, prioritaskan ruang baca: judul tetap terbaca, kontrol bookmark dan navigasi mudah dijangkau, dan header tidak mengambil tinggi berlebihan.
- Pada layar lebih lebar, detail tambahan boleh ditampilkan lebih terbuka selama hierarki visual tetap jelas.
- Indikator progres harus bersumber dari catatan penyelesaian halaman yang berhasil tersimpan. Jangan menghitung kunjungan atau scroll sebagai penyelesaian.
- Jika data progres belum dimuat atau gagal diperoleh, tampilkan status yang sesuai; jangan mengasumsikan 0% atau 100%.
- Header harus tetap konsisten dengan posisi bookmark yang telah ditetapkan di pojok kanan atas, serta mendukung pembaca layar dan area sentuh yang memadai.

## Standar ukuran teks pada halaman Materi Belajar
- Pilihan: **A — Ukuran teks tetap**.
- Gunakan ukuran teks yang telah ditetapkan dalam sistem desain secara konsisten pada seluruh halaman materi; jangan menambahkan kontrol untuk memperbesar atau memperkecil teks pada halaman Detail Modul.
- Tetapkan ukuran dasar yang nyaman dibaca pada ponsel, dengan hierarki jelas antara judul, subjudul, isi, keterangan, dan teks pendukung.
- Pastikan ukuran dasar, tinggi baris, lebar kolom teks, dan jarak antarparagraf mendukung keterbacaan tanpa mengharuskan peserta mengubah pengaturan.
- Jangan mengecilkan teks isi untuk memuat lebih banyak konten. Pecah materi yang terlalu panjang menjadi halaman/subtopik sesuai standar Detail Modul.
- Ukuran teks harus tetap responsif terhadap ukuran layar dan pengaturan pembesaran teks sistem operasi/browser sejauh didukung, tanpa merusak tata letak atau memotong konten.

## Standar navigasi antarhalaman Materi Belajar
- Pilihan: **C — Tombol bawah dan daftar isi**.
- Navigasi utama antarhalaman menggunakan tombol **Sebelumnya** dan **Berikutnya** di bagian bawah konten materi.
- Sediakan kontrol **Daftar Isi** yang dapat dibuka untuk menampilkan urutan halaman/subtopik dalam modul dan memungkinkan peserta menuju halaman tertentu secara langsung.
- Tandai halaman yang sedang aktif pada daftar isi; bila status penyelesaian tersedia, tampilkan status tersebut secara terpisah dan jangan menyamakan halaman aktif dengan halaman selesai.
- Perpindahan langsung melalui daftar isi maupun tombol sebelumnya/berikutnya tidak boleh menghapus jawaban kuis, progres, atau data yang sudah tersimpan.
- Simpan posisi halaman terakhir yang dibuka agar peserta dapat melanjutkan belajar dari posisi tersebut ketika kembali, sesuai autentikasi dan hak aksesnya.
- Pada halaman pertama, tombol Sebelumnya dinonaktifkan atau tidak ditampilkan. Pada halaman terakhir, tombol Berikutnya diganti dengan tindakan yang sesuai, misalnya **Lanjut ke Kuis** bila modul memiliki kuis, atau kembali ke daftar modul.
- Daftar isi harus mencerminkan struktur dan urutan konten yang diterbitkan; jangan menampilkan halaman draf atau halaman yang tidak dapat diakses peserta.
- Pastikan kontrol mudah disentuh, memiliki label aksesibel, dan tidak menutupi konten pada layar ponsel.


## Standar tampilan Daftar Isi Detail Modul
- Pilihan: **C — Dropdown di bagian atas halaman**.
- Tempatkan kontrol **Daftar Isi** pada area atas halaman Detail Modul, dekat judul/indikator posisi halaman, agar peserta dapat membuka navigasi tanpa harus menggulir ke bagian bawah.
- Saat dibuka, tampilkan daftar halaman/subtopik dalam panel dropdown yang terhubung secara visual dengan kontrol pemicunya; tutup kembali setelah peserta memilih halaman atau menutup panel.
- Tampilkan judul atau nomor setiap halaman secara ringkas. Tandai halaman aktif dengan pembeda visual dan label yang jelas; jika status penyelesaian tersedia, tampilkan secara terpisah dari status aktif.
- Pemilihan item harus membawa peserta langsung ke halaman yang dipilih dalam modul yang sama, mempertahankan konteks modul dan mengikuti aturan penyimpanan posisi terakhir.
- Dropdown harus dapat digunakan dengan sentuhan, keyboard, dan teknologi bantu; sediakan label aksesibel, fokus yang terlihat, serta perilaku tutup yang dapat dipahami.
- Pada layar ponsel, batasi tinggi panel dan izinkan daftar digulir bila panjang; jangan sampai panel menutupi seluruh materi atau kontrol navigasi penting.
- Jika daftar halaman sangat panjang, pastikan panel tetap mudah dipindai dan posisi halaman aktif terlihat. Jangan tampilkan halaman draf atau konten yang tidak dapat diakses peserta.
- Jika struktur daftar isi gagal dimuat, tampilkan pesan kegagalan dan tindakan coba lagi; jangan menampilkan daftar kosong seolah-olah modul tidak memiliki halaman.
- Dropdown dipilih untuk menjaga ruang baca tetap luas dan memberi akses cepat ke navigasi. Karena daftar panjang kurang nyaman dipindai dalam dropdown, gunakan judul singkat, penanda halaman aktif, dan area panel yang dapat digulir.


## Standar halaman pengantar Kuis Modul
- Pilihan: **B — Halaman pengantar ringkas**.
- Setelah peserta memilih **Lanjut ke Kuis** dari halaman terakhir modul, tampilkan halaman pengantar khusus sebelum sesi kuis dimulai.
- Informasi utama yang wajib terlihat: judul kuis, jumlah soal, durasi (jika diberlakukan), dan tombol **Mulai Kuis**.
- Tampilkan aturan tambahan hanya jika relevan dan telah dikonfigurasi, misalnya batas percobaan, navigasi soal, cara penilaian, atau waktu pengerjaan.
- Kebijakan umpan balik (setelah setiap jawaban atau setelah seluruh kuis) harus diinformasikan sebelum kuis dimulai, mengikuti konfigurasi admin yang berlaku.
- Jangan menampilkan durasi atau aturan yang tidak ditetapkan. Jika kuis tidak dibatasi waktu, nyatakan bahwa tidak ada batas waktu; jika jumlah soal belum dapat dimuat, jangan mengarang angka dan jangan mengizinkan sesi dimulai dengan konfigurasi tidak lengkap.
- Tombol **Mulai Kuis** memulai sesi hanya setelah konfigurasi kuis dan akses peserta berhasil divalidasi. Hindari memulai timer sebelum peserta menekan tombol tersebut.
- Halaman harus ringkas, mudah dipindai, responsif pada ponsel, dan konsisten dengan identitas navy–gold serta tipografi Poppins.
- Sediakan cara kembali ke materi tanpa memulai kuis. Kembali ke materi tidak boleh mengubah status penyelesaian modul atau menghapus progres yang telah tersimpan.


## Standar tampilan soal Kuis Modul
- Pilihan: **C — Satu soal per layar dengan panel nomor soal**.
- Tampilkan satu soal pada area utama agar peserta dapat fokus membaca pertanyaan dan pilihan jawaban tanpa gangguan soal lain.
- Sediakan panel nomor soal yang dapat dibuka untuk berpindah langsung ke nomor tertentu; tampilkan status setiap nomor secara jelas: aktif, sudah dijawab, dan belum dijawab.
- Panel nomor soal tidak boleh menutupi pertanyaan atau pilihan jawaban secara permanen. Pada ponsel, panel dapat dibuka/tutup sebagai panel ringkas atau bottom sheet.
- Tampilkan indikator posisi (nomor soal saat ini dan jumlah soal) serta sisa waktu hanya jika kuis memiliki batas waktu.
- Sediakan navigasi **Sebelumnya** dan **Berikutnya**. Perpindahan soal melalui tombol maupun panel nomor tidak boleh menghapus jawaban yang sudah dipilih.
- Jawaban harus tersimpan secara andal selama sesi. Jika penyimpanan tertunda atau gagal, tampilkan status yang jelas dan jangan mengklaim jawaban telah tersimpan.
- Jika umpan balik dikonfigurasi setelah setiap jawaban, tampilkan sesuai aturan yang sudah diinformasikan pada halaman pengantar; jika umpan balik ditunda sampai kuis selesai, jangan membocorkan kunci atau pembahasan selama pengerjaan.
- Pada soal terakhir, tampilkan tindakan **Selesaikan Kuis**. Sebelum mengakhiri, beri ringkasan jumlah soal yang sudah dijawab dan belum dijawab serta minta konfirmasi.
- Panel nomor soal dan seluruh kontrol harus dapat digunakan dengan sentuhan, keyboard, serta teknologi bantu; jangan mengandalkan warna saja untuk menunjukkan status.
- Desain harus responsif, mengutamakan keterbacaan dan area sentuh yang memadai, serta konsisten dengan gaya CAT profesional dan identitas navy–gold.


## Standar umpan balik Kuis Modul berdasarkan jenis sesi
- Keputusan: **dua mode umpan balik berdasarkan jenis aktivitas**, bukan satu pengaturan global yang sama untuk semua kuis.
- **Latihan mandiri:** setelah peserta memilih jawaban, sistem langsung menampilkan status benar/salah dan penjelasan untuk soal tersebut. Penjelasan harus sesuai kunci dan sumber materi yang telah diverifikasi. Peserta dapat melanjutkan ke soal berikutnya setelah umpan balik ditampilkan.
- **Simulasi tes:** selama sesi berlangsung, sistem tidak menampilkan kunci jawaban, status benar/salah, atau pembahasan. Jawaban peserta tetap direkam; hasil dan pembahasan baru ditampilkan setelah seluruh sesi/tahap simulasi selesai dan jawaban berhasil dikumpulkan.
- Jenis aktivitas (latihan mandiri atau simulasi tes) harus terlihat jelas sebelum peserta memulai agar ekspektasi umpan balik tidak mengejutkan.
- Konfigurasi backend/admin harus mengikat mode umpan balik pada jenis aktivitas yang dipilih. Jangan sampai simulasi tes tanpa sengaja menampilkan jawaban langsung atau latihan mandiri menahan pembahasan sampai akhir.
- Jika jawaban gagal tersimpan, jangan menampilkan konfirmasi penyimpanan berhasil. Pada simulasi, jangan mengakhiri sesi atau menilai hasil berdasarkan jawaban yang belum berhasil dikirim; sediakan penanganan kegagalan dan pemulihan yang aman.
- Setelah simulasi selesai, tampilkan ringkasan hasil dan pembahasan sesuai izin konten. Bedakan hasil simulasi dari nilai resmi seleksi dan jangan menyebutnya sebagai prediksi/jaminan kelulusan.


## Umpan Balik Jawaban — Latihan Mandiri (Pilihan A)
- Setelah peserta memilih jawaban, tampilkan umpan balik langsung di halaman soal yang sama, tepat di bawah pilihan jawaban.
- Tampilkan status benar/salah, kunci jawaban yang benar, dan penjelasan yang relevan.
- Sediakan tindakan utama **Soal Berikutnya** setelah umpan balik tampil; jangan memindahkan peserta ke halaman penjelasan terpisah.
- Pertahankan konteks soal dan pilihan jawaban agar peserta dapat memahami koreksi tanpa kehilangan posisi.
- Cegah pengiriman jawaban berulang untuk soal yang sama; perubahan status jawaban hanya dianggap tersimpan setelah backend mengonfirmasi.
- Jika penyimpanan gagal, tampilkan pesan kegagalan dan jangan menyatakan jawaban atau progres telah tersimpan.
- Aturan ini hanya berlaku untuk **latihan mandiri**. Dalam **simulasi tes**, kunci jawaban dan penjelasan tetap ditahan sampai seluruh sesi/tahap selesai dan jawaban diserahkan.
- Implementasi UI, integrasi backend, dan pengujian perilaku ini harus diverifikasi terpisah; pencatatan pedoman tidak membuktikan fitur sudah berjalan.


## Penguncian Jawaban — Latihan Mandiri (Pilihan A)
- Pada latihan mandiri, pilihan jawaban dikunci segera setelah peserta memilih satu opsi dan jawaban diterima oleh sistem.
- Setelah jawaban terkunci, tampilkan status benar/salah, kunci jawaban, dan penjelasan pada halaman soal yang sama sesuai standar umpan balik langsung.
- Peserta tidak dapat mengganti atau mengirim ulang jawaban pada soal yang sama setelah umpan balik ditampilkan.
- Sediakan tombol **Soal Berikutnya** untuk melanjutkan latihan.
- Cegah klik ganda dan pengiriman jawaban berulang. Terapkan penguncian secara konsisten di UI dan backend, bukan hanya menonaktifkan pilihan pada tampilan.
- Jika penyimpanan jawaban gagal, jangan mengunci jawaban secara permanen atau menampilkan status tersimpan; berikan pesan kegagalan dan mekanisme mencoba kembali yang aman.
- Ketentuan ini khusus **latihan mandiri**. Pada **simulasi tes**, jawaban dapat ditinjau dan diubah sebelum sesi diserahkan, sesuai aturan navigasi simulasi; kunci dan pembahasan tetap disembunyikan hingga sesi selesai.
- Pedoman ini belum membuktikan implementasi atau pengujian fitur. Verifikasi UI, persistensi backend, dan perilaku saat koneksi gagal secara terpisah.


## Indikator Status Nomor Soal — Pilihan A
- Panel navigasi nomor soal menggunakan tiga status visual yang konsisten:
  - **Sudah dijawab:** latar hijau lembut dengan ikon centang.
  - **Soal aktif:** latar biru dengan penanda fokus yang jelas.
  - **Belum dijawab:** latar netral/abu-abu tanpa ikon centang.
- Status tidak boleh dibedakan melalui warna saja; gunakan ikon atau penanda tambahan dan pastikan kontras serta keterbacaan memadai.
- Status aktif harus tetap terlihat berbeda dari status sudah dijawab, termasuk ketika soal aktif telah memiliki jawaban.
- Pada simulasi tes, indikator mengikuti status jawaban yang tersimpan dalam sesi dan diperbarui ketika peserta memilih atau mengubah jawaban.
- Pada latihan mandiri, setelah jawaban diterima dan dikunci, nomor soal berubah menjadi status sudah dijawab.
- Jangan menandai soal sebagai sudah dijawab sebelum sistem menerima dan menyimpan jawaban. Jika penyimpanan gagal, pertahankan status yang benar dan tampilkan kegagalan secara jelas.
- Panel nomor soal harus tetap mudah digunakan pada layar ponsel, mendukung navigasi langsung ke nomor yang dipilih, dan tidak menghilangkan status saat panel digulir.
- Pedoman visual ini perlu diterapkan dan diuji pada tampilan CAT; pencatatan pedoman bukan bukti implementasi.


## Konfirmasi Mengakhiri Simulasi — Pilihan A
- Ketika peserta memilih **Selesaikan Simulasi**, tampilkan dialog konfirmasi sebelum sesi diserahkan.
- Dialog memuat ringkasan jumlah soal **sudah dijawab** dan **belum dijawab**, dihitung dari status jawaban yang benar-benar tersimpan dalam sesi.
- Sediakan dua tindakan yang jelas: **Kembali** untuk melanjutkan atau memeriksa soal, dan **Akhiri Simulasi** untuk menyerahkan sesi.
- Jika masih ada soal belum dijawab, tampilkan jumlahnya secara jelas. Jangan mengisi jawaban secara otomatis.
- Mengakhiri simulasi adalah tindakan final setelah konfirmasi dan penyimpanan/penyerahan berhasil; cegah pengiriman ganda.
- Jangan menampilkan hasil akhir atau pembahasan sebelum jawaban sesi berhasil diserahkan dan diproses.
- Jika penyerahan gagal, pertahankan sesi dan jawaban yang tersimpan, tampilkan pesan kegagalan, dan sediakan cara mencoba kembali dengan aman.
- Ringkasan harus akurat terhadap data backend; jangan menghitung jawaban lokal yang belum tersimpan sebagai jawaban final.
- Dialog harus responsif, mudah diakses, dan dapat digunakan dengan keyboard maupun perangkat sentuh.
- Pedoman ini perlu diimplementasikan dan diuji, termasuk kondisi jaringan terputus dan jawaban belum lengkap; dokumentasi saja bukan bukti fitur berjalan.


## Halaman Hasil Simulasi — Dashboard Lengkap (Pilihan A)
- Setelah sesi simulasi berhasil diserahkan dan diproses, tampilkan dashboard hasil sebagai halaman pertama.
- Bagian utama menampilkan nilai akhir secara menonjol, status sesi selesai, serta ringkasan jumlah jawaban benar, salah, dan tidak dijawab.
- Tampilkan rincian performa per kategori jika sesi memang memiliki kategori dan data yang cukup; jangan menampilkan kategori atau angka yang tidak tersedia.
- Sediakan akses yang jelas ke **Lihat Pembahasan Soal**, yang membuka evaluasi per soal berisi jawaban peserta, kunci jawaban, status benar/salah/tidak dijawab, dan penjelasan yang tersedia.
- Nilai dan statistik harus dihitung dari jawaban yang berhasil diserahkan, menggunakan aturan penilaian yang dikonfigurasi untuk simulasi tersebut.
- Jangan menyebut nilai sebagai prediksi kelulusan atau membandingkannya dengan ambang kelulusan resmi kecuali ada dasar resmi, terverifikasi, relevan dengan jalur dan tahun seleksi, serta diberi konteks.
- Jika data kategori tidak tersedia, tampilkan ringkasan yang ada tanpa membuat nilai perkiraan. Jika pemrosesan hasil gagal, tampilkan status yang jelas dan jangan mengarang nilai.
- Pastikan halaman responsif, mudah dibaca, dan menyediakan navigasi kembali ke daftar simulasi atau latihan berikutnya tanpa mengubah hasil sesi yang sudah selesai.
- Contoh angka pada mockup hanya ilustrasi, bukan nilai aktual atau standar kelulusan Polri.
- Pedoman ini harus diterapkan dan diuji terhadap hasil sesi nyata; dokumentasi tidak membuktikan fitur telah berjalan.


## Grafik Perkembangan Nilai — Grafik Batang (Pilihan B)
- Pada halaman Statistik, gunakan grafik batang untuk membandingkan nilai setiap simulasi yang telah selesai.
- Setiap batang merepresentasikan satu sesi simulasi; sumbu kategori menampilkan urutan atau tanggal sesi yang tersedia, sedangkan sumbu nilai menggunakan skala konsisten 0–100 jika sistem penilaian memang menggunakan skala tersebut.
- Tampilkan nilai secara terbaca dan sediakan detail sesi saat peserta memilih batang, termasuk tanggal/nama simulasi jika tersedia.
- Urutkan sesi secara kronologis dan batasi jumlah batang awal agar tetap terbaca di layar ponsel; sediakan akses untuk melihat riwayat lebih lengkap.
- Hanya gunakan hasil simulasi yang sudah berhasil diserahkan dan diproses. Jangan memasukkan sesi yang sedang berlangsung, gagal, atau belum memiliki nilai.
- Jangan menyimpulkan peningkatan kemampuan dari satu sesi atau dari perbedaan yang tidak sebanding. Beri konteks jika jenis simulasi atau tingkat kesulitannya berbeda.
- Jika belum ada riwayat, tampilkan empty state yang menjelaskan bahwa grafik akan muncul setelah peserta menyelesaikan simulasi pertama; jangan membuat data contoh seolah-olah data nyata.
- Grafik harus memiliki label dan informasi yang dapat dipahami tanpa mengandalkan warna saja, serta responsif pada layar kecil.
- Pedoman ini perlu diterapkan dan diuji dengan data peserta yang sebenarnya; dokumentasi bukan bukti implementasi.


## Perbandingan Performa Antar Kategori — Grafik Batang Horizontal (Pilihan A)
- Tampilkan performa Akademik, Psikologi, Jasmani, dan Kesehatan menggunakan grafik batang horizontal pada halaman Statistik.
- Setiap kategori memiliki label yang jelas, nilai numerik, dan panjang batang yang merepresentasikan nilai pada skala yang sama.
- Gunakan skala konsisten (misalnya 0–100) hanya jika kategori tersebut memang dinilai dengan skala yang sebanding. Jangan membandingkan metrik berbeda seolah-olah setara.
- Nilai dihitung dari hasil latihan/simulasi yang relevan dan telah tersimpan. Beri konteks periode atau sumber penilaian jika tersedia.
- Jika kategori belum memiliki data, tampilkan status **Belum ada data**; jangan tampilkan nol yang dapat disalahartikan sebagai nilai peserta.
- Jangan menggabungkan data latihan mandiri dan simulasi tes tanpa penjelasan. Sediakan definisi ringkas tentang cara nilai kategori dihitung.
- Grafik harus tetap terbaca di layar ponsel, menampilkan angka dan label (bukan warna saja), serta tidak menyiratkan ambang kelulusan resmi.
- Angka pada contoh desain hanya ilustrasi, bukan data peserta.
- Pedoman ini perlu diimplementasikan dan diuji dengan data aktual; dokumentasi bukan bukti implementasi.


## Rekomendasi Belajar Otomatis — Kategori dengan Nilai Terendah (Pilihan A)
- Halaman Statistik menampilkan satu rekomendasi prioritas berdasarkan kategori dengan nilai terendah dari data penilaian yang memenuhi syarat.
- Rekomendasi menyebut kategori, nilai/periode penilaian yang menjadi dasar, serta tindakan belajar yang relevan (misalnya membuka materi atau latihan kategori tersebut).
- Gunakan data yang cukup dan sebanding. Jika kategori belum memiliki data atau jumlah percobaan tidak memadai, jangan menyebutnya sebagai kategori terlemah; tampilkan bahwa data belum cukup.
- Jika beberapa kategori memiliki nilai terendah yang sama, tampilkan semuanya atau jelaskan aturan pemilihan secara konsisten; jangan memilih secara acak.
- Jangan menyamakan nilai terendah dengan ketidakmampuan peserta atau peluang gagal seleksi. Gunakan bahasa netral seperti **Prioritas belajar** atau **Perlu latihan lebih lanjut**.
- Rekomendasi bersifat bantuan belajar, bukan keputusan kelulusan, diagnosis kemampuan resmi, atau pengganti evaluasi pelatih.
- Tautan tindakan harus menuju materi/latihan kategori yang sesuai dan hanya menampilkan konten yang tersedia serta dipublikasikan.
- Jika data berubah atau belum diperbarui, tampilkan periode/waktu data yang digunakan jika tersedia. Jangan membuat rekomendasi dari data gagal dimuat.
- Pedoman ini perlu diimplementasikan dan diuji dengan kondisi data kosong, data tidak seimbang, dan nilai seri; dokumentasi bukan bukti implementasi.


## Pengingat Belajar — Tanpa Notifikasi (Pilihan C)
- BINTARA SMART tidak mengirim pengingat belajar harian atau notifikasi pengingat terjadwal.
- Peserta mengakses materi dan latihan secara mandiri sesuai kebutuhan; tidak ada target harian yang memicu notifikasi.
- Jangan meminta izin notifikasi perangkat untuk tujuan pengingat belajar.
- Informasi progres dan rekomendasi belajar tetap dapat ditampilkan saat peserta membuka aplikasi, tanpa notifikasi push.
- Ketentuan ini tidak melarang pemberitahuan penting yang memang diperlukan untuk keamanan akun atau transaksi/aktivitas yang dimulai peserta; pemberitahuan semacam itu harus dibatasi pada kebutuhan fungsional dan dijelaskan terpisah.


## Target Belajar Pribadi — Tidak Disediakan (Pilihan C)
- BINTARA SMART tidak menyediakan fitur untuk menetapkan target belajar pribadi berbasis jumlah soal atau durasi.
- Jangan menampilkan target mingguan/harian, persentase pencapaian target, atau indikator target yang harus dipenuhi.
- Aplikasi tetap mencatat progres belajar dan hasil latihan/simulasi yang benar-benar terjadi, lalu menampilkannya sebagai riwayat dan statistik deskriptif.
- Jangan mengubah statistik aktivitas menjadi penilaian disiplin atau kepatuhan terhadap target yang tidak pernah ditetapkan peserta.
- Pilihan ini tidak menghapus fitur progres modul, riwayat latihan, atau rekomendasi belajar berbasis data yang telah disepakati.


## Riwayat Aktivitas Belajar — Timeline (Pilihan A)
- Tampilkan riwayat aktivitas peserta dalam urutan kronologis terbaru ke terlama menggunakan format timeline.
- Setiap entri menampilkan tanggal/waktu jika tersedia, jenis aktivitas, kategori atau nama modul/simulasi, serta hasil atau status yang relevan.
- Contoh jenis aktivitas: membuka/menyelesaikan modul, latihan mandiri, dan simulasi tes. Jangan mencatat aktivitas yang tidak benar-benar terjadi atau menyatakan modul selesai tanpa catatan penyelesaian yang tersimpan.
- Untuk latihan dan simulasi, tampilkan jumlah soal atau nilai hanya jika data tersebut tersedia dan tersimpan. Untuk materi, tampilkan status progres yang berasal dari rekaman progres.
- Kelompokkan entri berdasarkan hari/tanggal bila membantu pemindaian; gunakan zona waktu yang konsisten dan hindari tanggal buatan jika timestamp tidak tersedia.
- Riwayat hanya memuat aktivitas milik akun peserta yang sedang masuk. Terapkan otorisasi backend agar peserta tidak dapat membaca riwayat pengguna lain.
- Sediakan empty state yang menjelaskan bahwa riwayat akan muncul setelah peserta mulai belajar; bedakan dari kondisi gagal memuat.
- Tampilan harus responsif dan mudah dipindai pada ponsel; jangan memerlukan target harian/mingguan karena fitur target pribadi tidak digunakan.
- Data contoh pada mockup hanya ilustrasi, bukan aktivitas aktual.
- Pedoman ini perlu diimplementasikan dan diuji terhadap data akun yang berbeda; dokumentasi bukan bukti implementasi.


## Filter Riwayat Aktivitas — Jenis dan Periode (Pilihan A)
- Sediakan filter jenis aktivitas: **Semua**, **Materi**, **Latihan**, dan **Simulasi**.
- Sediakan filter rentang tanggal agar peserta dapat membatasi riwayat ke periode tertentu.
- Kedua filter dapat digunakan bersamaan; hasil harus memenuhi seluruh filter aktif.
- Tampilkan filter aktif secara jelas dan sediakan tindakan untuk menghapus/reset filter.
- Urutan hasil tetap terbaru ke terlama setelah filter diterapkan.
- Filter tanggal menggunakan timestamp aktivitas yang tersimpan dan zona waktu yang konsisten. Jangan mengarang tanggal ketika data waktu tidak tersedia.
- Jika tidak ada aktivitas yang cocok, tampilkan empty state hasil filter dengan tindakan reset; bedakan dari akun yang memang belum memiliki riwayat dan dari kegagalan memuat data.
- Filter hanya bekerja pada riwayat milik akun yang sedang masuk; otorisasi tetap ditegakkan di backend, bukan hanya melalui penyaringan tampilan.
- Antarmuka filter harus mudah digunakan pada layar ponsel dan tidak menutupi daftar secara permanen.
- Pedoman ini perlu diimplementasikan dan diuji dengan kombinasi filter, periode kosong, serta akun berbeda; dokumentasi bukan bukti implementasi.


## Ekspor Riwayat dan Hasil Belajar — PDF (Pilihan A)
- Peserta dapat mengekspor laporan riwayat dan hasil belajar dalam format PDF untuk disimpan atau dicetak.
- Laporan mencakup identitas akun peserta yang relevan, ringkasan aktivitas belajar, riwayat nilai simulasi yang telah selesai dan diproses, performa per kategori jika data tersedia, serta tanggal pembuatan laporan.
- Setiap nilai harus berasal dari data tersimpan milik peserta yang sedang masuk. Jangan memasukkan sesi yang belum selesai, gagal diproses, atau data contoh.
- Periode laporan dan cakupan data harus dijelaskan. Jika suatu bagian tidak memiliki data, tampilkan keterangan "Belum ada data" atau hilangkan bagian tersebut secara konsisten; jangan mengubah data kosong menjadi nilai nol.
- Tata letak PDF harus rapi, mudah dibaca, menggunakan identitas visual BINTARA SMART, dan mencantumkan nomor halaman bila laporan lebih dari satu halaman.
- Cantumkan penafian yang terlihat: "Laporan ini merupakan catatan latihan pada BINTARA SMART, bukan dokumen resmi Polri, bukan nilai seleksi resmi, dan bukan bukti atau jaminan kelulusan."
- Ekspor hanya boleh mengambil data milik akun yang terautentikasi. Validasi otorisasi di backend; jangan mengandalkan penyaringan di antarmuka.
- Sediakan penanganan jika pembuatan atau unduhan PDF gagal. Jangan menyatakan laporan berhasil dibuat sebelum proses selesai.
- Dokumentasi standar ini bukan bukti fitur ekspor telah diimplementasikan atau diuji. Implementasi perlu diuji pada perangkat seluler, termasuk kelengkapan data, pemformatan, dan pembatasan akses antar akun.


## Distribusi Laporan PDF — Unduh Saja (Pilihan A)
- Peserta hanya diberi tindakan **Unduh PDF** untuk menyimpan laporan ke perangkat.
- Jangan menyediakan tombol **Bagikan**, tautan publik, atau pengiriman otomatis ke aplikasi/pihak lain dari halaman laporan.
- Setelah unduhan berhasil, berikan konfirmasi yang jelas. Jika pembuatan atau unduhan gagal, tampilkan pesan kegagalan dan cara mencoba kembali; jangan mengklaim file telah tersimpan.
- File laporan harus dihasilkan dari data milik akun peserta yang terautentikasi. Hindari penyimpanan salinan laporan pada lokasi publik atau URL yang dapat diakses tanpa otorisasi.
- Peserta tetap dapat membagikan file secara manual melalui fitur perangkat setelah file tersimpan; aplikasi tidak memulai atau mengendalikan distribusi tersebut.
- Standar ini mengatur rancangan fitur, bukan bukti bahwa fungsi unduh telah diimplementasikan atau diuji.


## Kendali Privasi Akun Peserta — Nonaktifkan dan Hapus Akun (Pilihan C)
- Peserta memiliki dua tindakan terpisah: **Nonaktifkan akun sementara** dan **Ajukan penghapusan akun permanen**.
- **Nonaktifkan sementara:** akun tidak dapat digunakan untuk masuk atau mengakses fitur peserta selama status nonaktif. Data akun dan riwayat dipertahankan sesuai kebijakan retensi yang diinformasikan; pemulihan harus melalui autentikasi/verifikasi yang memadai.
- **Penghapusan permanen:** sediakan alur pengajuan yang menjelaskan data dan konsekuensi yang terpengaruh, minta autentikasi ulang/konfirmasi eksplisit, dan tampilkan status permintaan. Jangan menyatakan penghapusan selesai sebelum backend mengonfirmasikannya.
- Penghapusan harus mencakup data pribadi dan data terkait akun sesuai kebijakan yang dipublikasikan, termasuk profil, foto profil, progres, favorit, riwayat latihan, hasil simulasi, dan objek Storage terkait jika berlaku.
- Jelaskan pengecualian retensi untuk kewajiban hukum, keamanan, pencegahan penyalahgunaan, atau penyelesaian sengketa; batasi retensi, dokumentasikan dasar dan jangka waktunya, serta jangan menjanjikan penghapusan data yang secara sah wajib disimpan.
- Terapkan otorisasi backend dan proses penghapusan yang aman, dapat ditelusuri, serta memiliki penanganan kegagalan/percobaan ulang agar tidak meninggalkan data yatim. Jangan menghapus data hanya dari antarmuka.
- Nonaktifkan sementara dan hapus permanen harus dibedakan secara jelas agar peserta tidak salah memilih.
- Pemberitahuan hasil proses hanya dikirim melalui aplikasi atau kanal yang telah diverifikasi; jangan mengirim informasi sensitif ke alamat yang belum diverifikasi.
- Kebijakan privasi harus menjelaskan kategori data, tujuan pemrosesan, retensi, pihak pemroses, prosedur pemulihan/nonaktif, prosedur penghapusan, dan pengecualian retensi.
- Fitur ini perlu ditinjau terhadap ketentuan perlindungan data yang berlaku di Indonesia sebelum rilis. Pedoman ini bukan bukti implementasi atau kepatuhan hukum telah diverifikasi.


## Perlindungan Login — Pembatasan Otomatis Sementara (Pilihan A)
- Terapkan pembatasan percobaan login otomatis ketika terjadi kegagalan berulang dalam jangka waktu yang ditentukan.
- Gunakan pembatasan bertahap dengan jeda yang meningkat secara wajar, disertai batas maksimum dan mekanisme pemulihan; jangan mengunci akun secara permanen hanya karena kegagalan login.
- Terapkan rate limiting terutama di sisi server dan pertimbangkan kombinasi akun, alamat IP, serta sinyal risiko agar pembatasan tidak mudah dilewati atau disalahgunakan untuk mengunci akun orang lain.
- Pesan kepada pengguna harus netral dan tidak mengungkap apakah alamat email terdaftar. Tampilkan kapan pengguna dapat mencoba kembali atau jalur pemulihan yang aman.
- Catat peristiwa keamanan yang diperlukan secara proporsional untuk pemantauan penyalahgunaan; batasi akses dan masa retensi log.
- Jangan menyimpan kata sandi dalam log. Gunakan penyimpanan kata sandi yang aman melalui penyedia autentikasi dan jangan membangun mekanisme kata sandi sendiri tanpa kebutuhan.
- Pastikan pembatasan tidak menghalangi alur pemulihan akun yang sah; sediakan proses pemulihan yang terverifikasi.
- Uji skenario brute force, percobaan terdistribusi, penguncian akun yang disengaja oleh pihak lain, pemulihan, dan pengguna sah yang salah memasukkan kata sandi.
- Pedoman ini menetapkan rancangan keamanan; konfigurasi autentikasi, rate limit, pemantauan, dan pengujian aktual harus diverifikasi terpisah.



## Autentikasi Dua Faktor (2FA) — Tidak Diaktifkan pada Tahap Awal (Pilihan A)
- Pada tahap awal, BINTARA SMART menggunakan autentikasi email dan kata sandi tanpa mewajibkan atau menyediakan 2FA bagi peserta maupun administrator.
- Perlindungan login tetap wajib mengikuti standar **Perlindungan Login — Pembatasan Otomatis Sementara**: rate limiting sisi server, jeda bertahap, pesan netral, pemulihan akun terverifikasi, dan pencatatan keamanan secara proporsional.
- Ketiadaan 2FA bukan alasan untuk melonggarkan kontrol lain. Terapkan kata sandi yang memadai, verifikasi email, sesi yang aman, pembatasan hak akses berbasis peran, dan perlindungan backend/RLS.
- Akun administrator memiliki risiko dampak yang lebih tinggi. Batasi jumlah akun admin, berikan hak akses minimum, tinjau aktivitas admin, lindungi perangkat dan kredensial, serta jangan gunakan akun bersama.
- Evaluasi kembali keputusan tanpa 2FA sebelum rilis produksi atau ketika aplikasi menyimpan data yang lebih sensitif, jumlah admin bertambah, atau muncul indikasi penyalahgunaan. Pertimbangkan 2FA terlebih dahulu untuk akun dengan hak istimewa.
- Jangan menyatakan akun atau aplikasi terlindungi sepenuhnya hanya karena kontrol login dasar tersedia.
- Keputusan ini merupakan standar produk tahap awal; konfigurasi autentikasi dan pengamanan aktual harus diverifikasi serta diuji terpisah.



## Kebijakan Sesi Login Peserta — Berakhir Setelah 30 Hari Tidak Aktif (Pilihan B)
- Sesi login peserta tetap aktif selama peserta menggunakan aplikasi dan sesi masih valid.
- Jika tidak ada aktivitas selama **30 hari**, sesi harus berakhir dan peserta diminta masuk kembali.
- Definisikan aktivitas yang memperbarui masa tidak aktif secara jelas; jangan memperbarui sesi hanya karena proses latar belakang yang tidak mencerminkan penggunaan peserta.
- Terapkan masa hidup sesi absolut sebagai kontrol tambahan yang ditetapkan berdasarkan risiko; kebijakan 30 hari tidak aktif bukan berarti sesi berlaku tanpa batas.
- Saat sesi berakhir, arahkan peserta ke login dan pertahankan konteks yang aman bila memungkinkan. Jangan menyimpan atau memulihkan token sesi yang sudah kedaluwarsa.
- Sediakan tindakan logout yang mengakhiri sesi pada perangkat tersebut. Jika tersedia fitur pengelolaan sesi/perangkat, tampilkan sesi aktif secara akurat dan sediakan pencabutan sesi.
- Token akses dan refresh token harus dikelola oleh mekanisme autentikasi yang aman; jangan menyimpan kredensial mentah atau mengekspos token dalam log, URL, maupun pesan kesalahan.
- Untuk perangkat bersama atau perangkat yang tidak lagi dikuasai peserta, sarankan logout setelah selesai dan sediakan proses pemulihan akun yang terverifikasi.
- Akun administrator harus menggunakan kebijakan sesi lebih ketat daripada peserta, termasuk batas tidak aktif dan masa hidup absolut yang lebih pendek sesuai risiko hak akses.
- Uji kedaluwarsa karena tidak aktif, masa hidup absolut, logout, refresh token, pencabutan sesi, perpindahan perangkat, dan kondisi jaringan. Pastikan sesi yang kedaluwarsa tidak tetap dapat mengakses data melalui API.
- Keputusan ini adalah standar produk. Nilai konfigurasi aktual pada penyedia autentikasi, perilaku token, dan penegakan backend harus diverifikasi serta diuji terpisah.



## Batas Perangkat Login Peserta — Maksimal 2 Perangkat Aktif (Pilihan B)
- Satu akun peserta dapat memiliki maksimal **dua perangkat/sesi aktif** pada waktu yang sama.
- Jika peserta mencoba login pada perangkat ketiga, aplikasi harus meminta peserta memilih sesi lama yang akan diakhiri sebelum sesi baru diaktifkan.
- Jangan mengakhiri sesi lama secara otomatis tanpa pemberitahuan atau pilihan peserta, kecuali ada kebijakan keamanan darurat yang dijelaskan secara terpisah.
- Sediakan daftar sesi/perangkat aktif yang informatif, misalnya jenis perangkat/browser, waktu login terakhir, dan aktivitas terakhir jika tersedia secara andal. Jangan mengklaim identitas perangkat secara pasti bila hanya perkiraan teknis.
- Peserta harus dapat mengakhiri sesi lain yang tidak dikenali atau tidak lagi digunakan. Logout dari satu perangkat tidak boleh mengakhiri sesi lain kecuali peserta memilih tindakan **Keluar dari semua perangkat**.
- Terapkan batas perangkat dan pencabutan sesi di backend. Jangan hanya menghitung perangkat melalui penyimpanan lokal atau antarmuka karena hal itu mudah dilewati.
- Gunakan identitas sesi/perangkat yang aman dan hindari fingerprinting invasif. Jelaskan data teknis yang dicatat, tujuan, serta masa retensinya dalam kebijakan privasi.
- Tangani login bersamaan, refresh token, perangkat yang kehilangan koneksi, dan kegagalan pencabutan secara konsisten. Jangan mengaktifkan sesi baru sebelum batas dua sesi ditegakkan.
- Akun administrator tidak mengikuti batas peserta secara otomatis; gunakan kebijakan terpisah yang lebih ketat berdasarkan risiko dan kebutuhan operasional.
- Uji skenario login perangkat pertama, kedua, dan ketiga; pemilihan sesi untuk diakhiri; logout satu perangkat; logout semua perangkat; serta upaya memakai token sesi yang telah dicabut.
- Standar ini belum membuktikan fitur pengelolaan perangkat telah diimplementasikan atau diuji. Penegakan backend dan integrasi penyedia autentikasi harus diverifikasi terpisah.



## Pemberitahuan Login Perangkat Baru — Notifikasi Dalam Aplikasi (Pilihan B)
- Ketika akun peserta berhasil digunakan untuk login dari perangkat/sesi baru yang belum dikenali, catat peristiwa keamanan dan tampilkan pemberitahuan di dalam aplikasi.
- Pemberitahuan ditampilkan saat peserta membuka aplikasi atau pada kesempatan aman berikutnya; fitur ini tidak memerlukan izin push notification perangkat.
- Informasi yang ditampilkan dibatasi pada data yang tersedia secara andal, seperti waktu login, jenis perangkat/browser, dan lokasi perkiraan bila memang tersedia serta layak ditampilkan. Jangan menyebut lokasi atau identitas perangkat sebagai fakta pasti jika hanya hasil perkiraan teknis.
- Sediakan tindakan yang jelas jika login tidak dikenali, misalnya membuka pengaturan keamanan untuk mencabut sesi terkait, mengakhiri sesi lain, dan mengganti kata sandi melalui alur pemulihan terverifikasi.
- Jangan menampilkan kata sandi, token, alamat IP lengkap, atau data sensitif yang tidak diperlukan dalam notifikasi.
- Pemberitahuan harus berasal dari peristiwa autentikasi yang tercatat di backend, bukan sekadar deteksi lokal pada perangkat. Hindari notifikasi palsu atau duplikat; gunakan identitas peristiwa dan status telah dibaca yang konsisten.
- Jika pemberitahuan gagal dimuat, jangan menganggap tidak ada login baru. Tampilkan status pemuatan/kegagalan secara jelas dan sediakan akses ke riwayat keamanan bila tersedia.
- Pilihan ini hanya menetapkan notifikasi dalam aplikasi untuk login perangkat baru. Tidak ada email atau push notification otomatis untuk peristiwa tersebut pada tahap awal.
- Tinjau kembali kanal pemberitahuan sebelum produksi apabila risiko akun meningkat atau pengguna membutuhkan peringatan saat tidak membuka aplikasi.
- Standar ini belum membuktikan pencatatan peristiwa, pusat notifikasi, atau tindakan pengamanan telah diimplementasikan dan diuji.



## Riwayat Keamanan Akun Peserta — Tidak Ditampilkan (Pilihan A)
- Pada tahap awal, peserta tidak memiliki halaman atau daftar riwayat keamanan akun yang dapat ditelusuri.
- Pemberitahuan dalam aplikasi untuk login dari perangkat baru tetap berlaku sesuai standar **Pemberitahuan Login Perangkat Baru**.
- Ketiadaan riwayat yang terlihat oleh peserta tidak menghapus kebutuhan pencatatan keamanan internal di backend. Catat hanya peristiwa yang diperlukan untuk mendeteksi penyalahgunaan, investigasi insiden, dan menjaga keamanan layanan.
- Log internal harus membatasi data sensitif, menerapkan kontrol akses berbasis peran, melindungi integritas log, dan memiliki masa retensi yang ditetapkan berdasarkan tujuan serta kewajiban yang berlaku.
- Jangan menyimpan kata sandi, token akses/refresh, atau rahasia autentikasi dalam log. Hindari pencatatan data pribadi berlebihan.
- Jangan menambahkan menu **Riwayat Keamanan** pada pengaturan peserta selama keputusan ini berlaku.
- Peserta tetap harus dapat meninjau dan mencabut sesi/perangkat aktif sesuai standar batas maksimal dua perangkat; pengelolaan sesi aktif ini bukan halaman riwayat keamanan.
- Evaluasi kembali kebutuhan riwayat yang dapat dilihat peserta jika terjadi insiden, peningkatan risiko, atau kebutuhan transparansi yang lebih besar.
- Standar ini mengatur tampilan dan pengalaman peserta, bukan penghapusan log internal. Implementasi pencatatan, akses, dan retensi backend tetap harus diverifikasi.

## Kebijakan Penggantian dan Pemulihan Kata Sandi — Kedua Metode (Pilihan C)
- Sediakan dua jalur yang terpisah dan mudah ditemukan: **Ganti Kata Sandi** pada Pengaturan akun dan **Lupa Kata Sandi** pada halaman login.
- **Ganti Kata Sandi melalui Pengaturan:** hanya untuk pengguna yang sudah masuk. Minta kata sandi saat ini, kata sandi baru, dan konfirmasi kata sandi baru. Validasi kesesuaian kata sandi baru dan konfirmasi; jangan pernah menampilkan atau mencatat kata sandi dalam log.
- **Lupa Kata Sandi melalui email:** pada layar permintaan pemulihan, minta **alamat email saja**. Jangan tampilkan kolom kata sandi lama, kata sandi baru, atau konfirmasi kata sandi pada layar permintaan. Kirim instruksi/tautan pemulihan melalui mekanisme autentikasi ke alamat email yang terdaftar dan terverifikasi.
- Gunakan pesan respons yang netral agar layar permintaan tidak mengungkap apakah suatu email terdaftar. Sediakan penanganan untuk email tidak valid, permintaan berulang, kegagalan pengiriman, dan tautan kedaluwarsa tanpa membocorkan status akun.
- Tautan/token pemulihan harus berumur terbatas, sekali pakai bila didukung penyedia autentikasi, dan diverifikasi oleh backend. Setelah verifikasi berhasil, arahkan pengguna ke layar khusus untuk menetapkan kata sandi baru dan konfirmasinya.
- Setelah kata sandi berhasil diubah melalui salah satu jalur, tampilkan konfirmasi hanya setelah penyedia autentikasi/backend menyatakan berhasil. Terapkan kebijakan sesi dan pencabutan sesi lain sesuai kemampuan serta kebijakan keamanan yang berlaku; jangan mengklaim semua sesi telah berakhir jika tidak diverifikasi.
- Jangan mengirim kata sandi melalui email, URL, analitik, atau log. Jangan membuat mekanisme penyimpanan kata sandi sendiri; gunakan penyedia autentikasi yang aman.
- Uji kedua alur pada perangkat seluler dan web: kata sandi saat ini benar/salah, konfirmasi tidak cocok, email tidak terdaftar, permintaan berulang, email terlambat/gagal, tautan kedaluwarsa/digunakan ulang, perubahan berhasil, dan sesi setelah perubahan.
- Keputusan ini adalah standar pengalaman dan keamanan produk. Dokumentasi ini **bukan bukti** bahwa kedua alur telah diimplementasikan, terhubung ke Supabase, atau lulus pengujian end-to-end.

## Kebijakan Panjang Kata Sandi — Minimum 8 Karakter (Pilihan A)
- Kata sandi akun peserta dan administrator harus memiliki panjang minimum **8 karakter**.
- Terima kata sandi yang lebih panjang; jangan menetapkan batas maksimum yang terlalu rendah. Tetapkan batas maksimum teknis yang wajar dan konsisten dengan penyedia autentikasi.
- Jangan mewajibkan aturan komposisi yang tidak perlu seperti harus mengandung huruf besar, huruf kecil, angka, dan simbol sekaligus. Utamakan pemeriksaan kata sandi yang umum, mudah ditebak, atau diketahui pernah bocor jika mekanisme pemeriksaan tersedia.
- Jangan memotong, mengubah, atau menormalisasi kata sandi secara diam-diam. Pastikan kolom kata sandi dan konfirmasi diproses secara konsisten.
- Berikan indikator dan pesan validasi yang jelas sebelum pengiriman; jangan menampilkan kata sandi dalam log, analitik, URL, atau pesan kesalahan.
- Gunakan penyedia autentikasi untuk penyimpanan dan verifikasi kata sandi; jangan menyimpan kata sandi dalam teks biasa atau membuat skema hashing sendiri.
- Minimum 8 karakter adalah keputusan kebijakan produk tahap awal, bukan jaminan bahwa kata sandi otomatis kuat. Dorong penggunaan kata sandi unik dan pertimbangkan peningkatan minimum atau kontrol tambahan sebelum produksi berdasarkan penilaian risiko.
- Standar ini belum membuktikan validasi panjang kata sandi telah diterapkan pada seluruh alur pendaftaran, penggantian, dan pemulihan; implementasi serta pengujian harus diverifikasi terpisah.


## Verifikasi Email Saat Pendaftaran — Wajib Sebelum Login (Pilihan A)
- Setiap akun baru harus memverifikasi alamat email sebelum dapat masuk dan menggunakan fitur peserta.
- Setelah pendaftaran berhasil, kirim tautan verifikasi melalui penyedia autentikasi. Tampilkan instruksi yang jelas agar peserta memeriksa kotak masuk dan folder spam/junk.
- Akun berstatus belum terverifikasi tidak boleh memperoleh sesi login yang dapat mengakses fitur atau data peserta. Penegakan harus dilakukan oleh penyedia autentikasi/backend, bukan hanya dengan menyembunyikan halaman di antarmuka.
- Sediakan tindakan untuk mengirim ulang email verifikasi dengan pembatasan frekuensi dan penanganan kegagalan pengiriman. Jangan mengungkap apakah alamat email tertentu telah terdaftar melalui pesan yang berbeda.
- Tautan/token verifikasi harus memiliki masa berlaku terbatas dan diverifikasi oleh penyedia autentikasi. Setelah tautan kedaluwarsa, peserta dapat meminta tautan baru.
- Setelah verifikasi berhasil, peserta dapat masuk menggunakan kredensial yang telah didaftarkan. Tampilkan status berhasil hanya setelah penyedia autentikasi mengonfirmasi verifikasi.
- Pastikan alur berjalan konsisten pada web dan perangkat seluler, termasuk tautan yang dibuka dari aplikasi email, pengalihan kembali ke aplikasi, dan penanganan jika aplikasi tidak terpasang.
- Uji pendaftaran dengan email valid/tidak valid, email belum diverifikasi, verifikasi berhasil, tautan kedaluwarsa atau digunakan ulang, kirim ulang, permintaan berulang, kegagalan pengiriman, dan upaya mengakses API sebelum verifikasi.
- Keputusan ini menetapkan standar produk. Konfigurasi Supabase Auth, template dan pengiriman email, redirect URL, serta penegakan akses belum dianggap selesai sampai diuji end-to-end.


## Penggantian Alamat Email Akun — Verifikasi Email Baru (Pilihan A)
- Peserta yang sudah masuk dapat mengajukan perubahan alamat email melalui Pengaturan akun.
- Minta alamat email baru dan validasi formatnya. Jangan mengganti alamat email login yang aktif hanya berdasarkan input formulir.
- Kirim tautan verifikasi ke alamat email baru. Alamat email baru hanya menjadi alamat login utama setelah tautan diverifikasi melalui penyedia autentikasi.
- Sebelum verifikasi berhasil, pertahankan alamat email lama sebagai alamat akun yang berlaku. Tampilkan status permintaan perubahan secara jelas agar peserta mengetahui bahwa proses masih menunggu verifikasi.
- Tautan/token verifikasi harus memiliki masa berlaku terbatas dan diproses oleh penyedia autentikasi. Sediakan opsi kirim ulang dengan pembatasan frekuensi serta penanganan tautan kedaluwarsa.
- Setelah backend mengonfirmasi verifikasi dan perubahan email, perbarui tampilan akun. Jangan menyatakan perubahan berhasil sebelum konfirmasi backend diterima.
- Berikan pemberitahuan keamanan ke alamat email lama bila didukung penyedia autentikasi, tanpa menyertakan tautan yang dapat digunakan untuk mengambil alih akun. Pertimbangkan autentikasi ulang untuk perubahan yang berisiko.
- Jangan mengungkap apakah alamat email baru telah digunakan oleh akun lain melalui pesan yang dapat dimanfaatkan untuk enumerasi akun. Tampilkan pesan yang netral dan aman.
- Pastikan perubahan email tidak memindahkan kepemilikan akun, progres, favorit, riwayat latihan, atau hasil simulasi ke akun lain. Seluruh data tetap terikat pada identitas akun yang sama.
- Uji email baru valid/tidak valid, email sudah digunakan, tautan berhasil/kedaluwarsa/digunakan ulang, kirim ulang, perubahan dibatalkan, kegagalan jaringan, sesi setelah perubahan, serta pemberitahuan ke email lama.
- Standar ini belum membuktikan fitur perubahan email telah diimplementasikan atau diuji. Konfigurasi Supabase Auth, template email, redirect URL, dan alur end-to-end harus diverifikasi terpisah.


## Penghapusan Akun Permanen — Diproses Setelah Konfirmasi (Pilihan A)
- Peserta dapat mengajukan penghapusan permanen dari Pengaturan akun tanpa masa tunggu pembatalan yang ditetapkan aplikasi.
- Sebelum pengajuan dikirim, tampilkan ringkasan konsekuensi secara jelas, termasuk data yang akan dihapus, dampak terhadap akses akun, dan pengecualian retensi yang berlaku.
- Wajibkan autentikasi ulang yang memadai dan konfirmasi eksplisit yang tidak mudah terpicu secara tidak sengaja. Jangan mengandalkan satu ketukan pada tombol biasa sebagai persetujuan penghapusan.
- Setelah konfirmasi, cabut akses/sesi akun dan mulai proses penghapusan melalui backend yang terotorisasi. Jangan menunda proses dengan masa tunggu 7 atau 30 hari.
- Penghapusan mencakup profil, foto profil, progres, favorit, riwayat latihan, hasil simulasi, serta objek Storage terkait sesuai kebijakan retensi. Pertahankan keterikatan dan konsistensi data selama proses berjalan; tangani dependensi dan data yatim.
- Data yang wajib dipertahankan untuk kewajiban hukum, keamanan, pencegahan penyalahgunaan, atau penyelesaian sengketa dapat dikecualikan secara terbatas. Jelaskan dasar, kategori, dan masa retensinya; jangan menjanjikan penghapusan data yang secara sah harus disimpan.
- Jika penghapusan membutuhkan proses backend asinkron, tampilkan status **Sedang diproses** dan jangan menyatakan akun telah terhapus sebelum backend mengonfirmasi penyelesaian. Berikan status akhir yang akurat dan penanganan kegagalan/percobaan ulang yang aman.
- Setelah akses dicabut, akun tidak boleh dapat masuk atau mengakses data peserta. Jangan menyediakan pemulihan akun yang bertentangan dengan keputusan penghapusan permanen; pengguna dapat mendaftar kembali sebagai akun baru jika kebijakan produk mengizinkan.
- Catat bukti permintaan dan hasil proses secara minimal untuk audit, dengan pembatasan akses dan retensi yang sesuai. Jangan menyimpan kata sandi, token, atau data pribadi berlebihan dalam log.
- Uji autentikasi ulang, konfirmasi, pembatalan sebelum konfirmasi akhir, pencabutan sesi, penghapusan relasi dan objek Storage, pengecualian retensi, kegagalan sebagian, percobaan ulang, serta pencegahan akses setelah penghapusan.
- Pilihan ini menetapkan penghapusan tanpa masa tunggu pembatalan, bukan janji bahwa semua data fisik hilang seketika. Implementasi backend, prosedur retensi, dan pengujian end-to-end harus diverifikasi sebelum fitur dinyatakan aktif.


## Konektivitas Aplikasi — Wajib Online (Pilihan A)
- BINTARA SMART memerlukan koneksi internet aktif untuk menggunakan seluruh fitur peserta dan administrator. Tidak ada mode offline untuk materi, latihan, simulasi, atau pengelolaan akun.
- Materi dan paket latihan dimuat dari layanan/backend saat dibutuhkan; jawaban, progres, hasil latihan, dan hasil simulasi harus dikirim serta dikonfirmasi oleh backend.
- Jangan menampilkan jawaban, progres, atau hasil sebagai telah tersimpan sebelum server mengonfirmasi penyimpanan. Berikan indikator proses dan pesan kegagalan yang jelas.
- Jika koneksi terputus, hentikan tindakan yang membutuhkan server dan tampilkan pesan bahwa koneksi diperlukan beserta opsi mencoba kembali. Jangan membuat data lokal seolah-olah telah tersinkron.
- Pada sesi latihan atau simulasi, tangani putus koneksi secara eksplisit. Pertahankan jawaban di memori sesi selama halaman masih tersedia bila aman, beri tahu peserta bahwa perubahan belum tersimpan, dan jangan mengklaim sesi dapat dipulihkan setelah aplikasi ditutup atau perangkat kehilangan data.
- Untuk simulasi, jelaskan sebelum mulai bahwa koneksi stabil diperlukan. Jangan menilai atau menyatakan sesi selesai berdasarkan jawaban yang belum diterima backend. Aturan pemulihan sesi setelah gangguan harus ditentukan dan diuji sebelum fitur dirilis.
- Cache browser/service worker hanya boleh digunakan untuk aset antarmuka statis yang aman bila diperlukan; cache bukan mode offline dan tidak boleh menyimpan data pribadi atau hasil peserta tanpa kontrol keamanan yang sesuai.
- Tampilkan status koneksi dan sediakan tindakan coba lagi tanpa menghapus data yang masih tersedia pada sesi aktif. Tangani timeout, server tidak tersedia, koneksi lambat, dan pengiriman ulang agar tidak membuat jawaban atau transaksi duplikat.
- Uji aplikasi pada koneksi stabil, lambat, terputus, berpindah jaringan, timeout, dan server gagal; verifikasi bahwa jawaban/progres hanya dinyatakan tersimpan setelah konfirmasi backend.
- Keputusan ini menetapkan kebutuhan konektivitas produk. Implementasi, perilaku cache/service worker, ketahanan sesi, dan pengujian jaringan belum dianggap selesai sampai diverifikasi pada web dan perangkat Android.

## Strategi Platform — Website Responsif Terlebih Dahulu (Pilihan A)
- Prioritas pengembangan tahap pertama adalah **website responsif** yang dapat digunakan pada ponsel, tablet, dan desktop melalui browser.
- Website peserta dan panel admin menjadi implementasi utama untuk memvalidasi alur produk, autentikasi, materi, bank soal, latihan mandiri, simulasi CAT, statistik, dan pengelolaan konten.
- Terapkan pendekatan **mobile-first**: navigasi, kartu, formulir, soal, timer, panel nomor soal, tabel, dan grafik harus dapat digunakan pada layar ponsel tanpa scroll horizontal yang tidak perlu.
- Pastikan tampilan tetap adaptif pada tablet dan desktop; manfaatkan ruang lebih lebar untuk panel pendamping atau tata letak multi-kolom tanpa mengubah hierarki informasi.
- Bangun komponen dan logika aplikasi agar dapat digunakan kembali ketika tahap Android dimulai. Hindari ketergantungan pada perilaku browser yang tidak tersedia atau berbeda secara material di Android WebView.
- Sebelum packaging Android, website harus melewati pengujian fungsional dan keamanan, termasuk autentikasi, verifikasi email, pemulihan kata sandi, otorisasi admin/peserta, RLS Supabase, penyimpanan jawaban, simulasi, dan penanganan koneksi.
- Setelah website stabil, lanjutkan ke tahap Android dengan mengevaluasi PWA terlebih dahulu dan/atau packaging Android yang sesuai. Pilihan teknologi final harus mempertimbangkan kebutuhan akses perangkat, distribusi, pemeliharaan, dan kebijakan Google Play yang berlaku.
- Jangan menyebut aplikasi Android telah tersedia atau siap diuji sebelum paket Android benar-benar dibangun dan diuji pada perangkat fisik.
- Keputusan ini menetapkan urutan prioritas pengembangan; bukan bukti bahwa website telah selesai, terpublikasi, atau lulus pengujian.

## Halaman Awal Publik — Landing Page Ringkas (Pilihan C)
- Saat alamat website dibuka oleh pengunjung yang belum login, tampilkan landing page ringkas sebelum halaman autentikasi.
- Area utama menampilkan identitas BINTARA SMART, deskripsi singkat sebagai platform persiapan independen Bintara Polri PTU/SPKT, dan tagline **Belajar • Berlatih • Siap Seleksi**.
- Sediakan dua tindakan utama yang mudah ditemukan: **Daftar** dan **Login**. Keduanya mengarah ke alur autentikasi yang sesuai.
- Batasi konten landing page pada pengenalan produk yang penting: ringkasan fungsi belajar/latihan, cakupan kategori persiapan, dan penjelasan singkat bahwa layanan ini independen.
- Jangan membuat landing page panjang, penuh promosi, atau menampilkan statistik/testimoni/angka keberhasilan yang tidak dapat diverifikasi.
- Jangan menggunakan lambang, logo, atribut, atau klaim afiliasi resmi Polri; jangan menjanjikan atau memprediksi kelulusan.
- Gunakan desain mobile-first, responsif, ringan, dan konsisten dengan identitas Shield Modern navy–gold serta tipografi Poppins. Tombol Daftar dan Login harus tetap terlihat jelas pada layar ponsel.
- Jika pengguna sudah memiliki sesi login yang valid, arahkan ke beranda sesuai perannya; otorisasi peserta dan admin tetap ditegakkan di backend.
- Keputusan ini menetapkan rancangan halaman awal; implementasi routing, autentikasi, dan tampilan aktual harus diuji terpisah.

## Struktur Beranda Peserta — Fokus Kategori Tes (Pilihan A)
- Setelah autentikasi peserta berhasil, arahkan ke beranda yang memprioritaskan akses langsung ke empat kategori persiapan: **Tes Akademik, Tes Psikologi, Tes Jasmani, dan Tes Kesehatan**.
- Urutan konten beranda:
  1. **Profil ringkas**: avatar/foto, nama peserta, dan jalur Bintara PTU/SPKT.
  2. **Banner informasi**: tampil hanya jika ada pengumuman aktif dalam periode tayang; konten dikelola admin dan informasi seleksi harus memiliki sumber serta tanggal pembaruan.
  3. **Empat kartu kategori tes**: grid 2 × 2, dengan label, ilustrasi, deskripsi singkat, dan tindakan untuk membuka materi atau latihan.
  4. **Akses Materi Belajar**: tautan yang jelas menuju daftar modul/materi.
- Jangan menempatkan grafik statistik, riwayat aktivitas, target harian, XP, atau lencana sebagai elemen utama beranda; informasi tersebut berada pada halaman khusus sesuai standar masing-masing.
- Jangan menampilkan bagian banner kosong, placeholder pengumuman, atau pengumuman kedaluwarsa. Jika tidak ada pengumuman aktif, sembunyikan banner dan rapatkan jarak antarkomponen.
- Pertahankan navigasi bawah peserta: **Beranda, Tryout, Statistik, Pengaturan**. Materi Belajar dapat dibuka dari beranda tanpa menambah item navigasi bawah.
- Terapkan mobile-first, grid kategori yang konsisten, area sentuh memadai, dan urutan konten yang tetap logis pada tablet/desktop.
- Data profil dan pengumuman harus berasal dari sumber backend yang berwenang. Jangan menampilkan data contoh seolah-olah data peserta atau pengumuman nyata.
- Keputusan ini menetapkan hierarki dan susunan beranda; implementasi komponen, integrasi data, dan pengujian responsif harus diverifikasi terpisah.

## Kartu Kategori Tes Beranda — Ilustrasi Besar (Pilihan A)
- Setiap kategori utama ditampilkan sebagai kartu ilustratif dengan ilustrasi Flat Modern yang menonjol pada bagian atas kartu.
- Empat kartu: **Tes Akademik, Tes Psikologi, Tes Jasmani, dan Tes Kesehatan**. Gunakan aset ilustrasi kategori yang telah ditetapkan; jangan mengganti dengan emoji atau ilustrasi dari gaya berbeda.
- Di bawah ilustrasi, tampilkan nama kategori, deskripsi singkat yang menjelaskan cakupan persiapan, dan tindakan yang jelas untuk membuka kategori tersebut.
- Gunakan latar navy, ilustrasi dengan palet navy–gold–putih, serta teks berkontras tinggi. Jaga komposisi dan proporsi ilustrasi tetap konsisten di seluruh kartu.
- Pertahankan susunan grid 2 × 2 pada ponsel dan dua kolom pada layar lebih lebar selama ruang mencukupi. Kartu harus memiliki tinggi, padding, radius, dan jarak yang konsisten.
- Seluruh kartu harus dapat dikenali dan diakses tanpa scroll horizontal. Pada layar kecil, sesuaikan skala ilustrasi dan padding tanpa mengecilkan teks secara berlebihan.
- Jangan tampilkan progres, skor, atau statistik pada kartu kategori; informasi performa berada di halaman Statistik.
- Kartu harus memiliki area sentuh yang memadai, label aksesibel, serta status fokus/aktif yang jelas. Seluruh kartu membuka kategori yang benar dan tidak sekadar menjadi elemen dekoratif.
- Keputusan ini menetapkan desain visual kartu; implementasi dan pengujian responsif/aksesibilitas harus diverifikasi terpisah.

## Halaman Kategori Tes — Tiga Pilihan Aktivitas (Pilihan A)
- Setelah peserta membuka salah satu kategori (Akademik, Psikologi, Jasmani, atau Kesehatan), tampilkan tiga pilihan aktivitas utama secara terpisah:
  1. **Materi Belajar** — membuka daftar materi/modul kategori terkait.
  2. **Latihan Mandiri** — membuka daftar latihan kategori terkait; jawaban dan penjelasan ditampilkan segera setelah peserta menjawab setiap soal.
  3. **Simulasi CAT** — membuka daftar simulasi kategori terkait; kunci jawaban dan pembahasan hanya ditampilkan setelah satu sesi/tahap simulasi selesai dan dikirim.
- Ketiga pilihan menggunakan kartu atau panel tindakan yang konsisten dengan sistem visual BINTARA SMART. Nama aktivitas, deskripsi singkat, dan tindakan harus mudah dibedakan.
- Konteks kategori yang dipilih harus dipertahankan saat peserta berpindah ke daftar materi, latihan, atau simulasi; jangan menampilkan konten dari kategori lain.
- Beri penjelasan ringkas tentang perbedaan Latihan Mandiri dan Simulasi CAT sebelum peserta memulai aktivitas, agar aturan umpan balik tidak mengejutkan.
- Jangan mencampur materi, latihan mandiri, dan simulasi dalam satu daftar tanpa penanda jenis aktivitas.
- Keputusan ini menetapkan struktur halaman dan perilaku navigasi; implementasi, pemetaan kategori, serta pengujian alur dan umpan balik harus diverifikasi terpisah.

## Kartu Aktivitas pada Halaman Kategori — Vertikal (Pilihan A)
- Tampilkan tiga kartu aktivitas dalam satu kolom vertikal: **Materi Belajar**, **Latihan Mandiri**, dan **Simulasi CAT**.
- Setiap kartu memuat ikon/ilustrasi yang konsisten, judul aktivitas, deskripsi singkat, dan affordance tindakan yang jelas (misalnya tombol atau chevron dengan label akses).
- Ketiga kartu memiliki lebar, tinggi minimum, padding, radius, dan jarak yang konsisten. Jangan membuat salah satu aktivitas tampak lebih utama hanya karena ukuran atau warna.
- Gunakan hierarki tipografi yang jelas dan kontras sesuai palet navy–gold–putih. Pastikan deskripsi menjelaskan perbedaan aktivitas, terutama mekanisme umpan balik Latihan Mandiri dan Simulasi CAT.
- Seluruh kartu dapat diakses dengan area sentuh memadai, navigasi keyboard, indikator fokus, dan label aksesibel. Jangan mengandalkan ikon atau warna saja untuk menyampaikan makna.
- Pada layar ponsel, susunan tetap satu kolom tanpa scroll horizontal; pada layar lebih lebar, pertahankan keterbacaan dan konsistensi tata letak.
- Kartu mengarahkan peserta ke aktivitas sesuai kategori yang sedang dibuka.
- Keputusan ini menetapkan standar visual dan interaksi; implementasi dan pengujian responsif, aksesibilitas, serta ketepatan navigasi harus diverifikasi terpisah.


## Daftar Materi Belajar — Kartu Modul Informatif (Pilihan A)
- Tampilkan setiap modul dalam bentuk kartu informatif yang konsisten. Setiap kartu memuat nomor/urutan modul, judul, deskripsi singkat, status/progres belajar, dan tindakan **Buka** atau **Lanjutkan** sesuai keadaan modul.
- Status mengikuti catatan progres yang benar-benar tersimpan: **Belum dimulai**, **Sedang dipelajari**, atau **Selesai**. Jangan menyimpulkan status selesai hanya karena peserta membuka atau menggulir materi.
- Jika progres halaman tersedia, tampilkan indikator ringkas seperti halaman selesai dibanding total halaman; angka harus berasal dari data backend yang valid. Jika data belum tersedia atau gagal dimuat, jangan menggantinya dengan angka nol seolah-olah progres peserta memang nol.
- Modul yang belum dimulai menggunakan tindakan **Mulai** atau **Buka**; modul yang sedang dipelajari menggunakan **Lanjutkan** dan membuka posisi terakhir yang tersimpan; modul selesai tetap dapat dibuka kembali.
- Pertahankan urutan modul sesuai struktur kurikulum/konten yang ditetapkan admin. Jangan mengurutkan berdasarkan progres pribadi kecuali ada pilihan pengurutan yang jelas.
- Gunakan judul dan deskripsi yang ringkas agar mudah dipindai. Ikon/ilustrasi kecil boleh digunakan sebagai penanda kategori, tetapi jangan mengalahkan hierarki judul dan status.
- Kartu harus responsif, mudah dibaca, memiliki area sentuh memadai, serta konsisten dengan palet navy–gold dan tipografi Poppins. Hindari kepadatan informasi dan scroll horizontal pada ponsel.
- Hanya tampilkan modul yang telah diterbitkan dan tersedia bagi jalur peserta. Jika belum ada modul aktif, tampilkan empty state; bedakan kondisi kosong dari kegagalan memuat data.
- Keputusan ini menetapkan standar desain daftar modul. Implementasi komponen, sumber progres, navigasi lanjut belajar, dan pengujian responsif harus diverifikasi terpisah.


## Penanda Visual Kartu Modul — Nomor Modul Besar (Pilihan B)
- Gunakan nomor urut modul berukuran besar sebagai penanda visual utama pada kartu daftar materi.
- Nomor harus mengikuti urutan modul yang ditetapkan admin dan tetap konsisten dengan daftar/struktur bab. Jangan menggunakan nomor sebagai pengganti judul atau deskripsi.
- Jangan menambahkan thumbnail atau ilustrasi khusus pada setiap kartu modul. Pertahankan tampilan minimalis agar daftar mudah dipindai dan ringan dimuat.
- Judul, deskripsi singkat, status/progres, dan tindakan **Mulai**, **Lanjutkan**, atau **Buka** tetap ditampilkan sesuai standar kartu modul informatif.
- Pastikan nomor memiliki kontras yang cukup, tidak mendominasi informasi utama, dan tetap terbaca pada layar kecil. Gunakan palet navy–gold dan tipografi Poppins.
- Jika modul tidak memiliki urutan numerik yang bermakna, gunakan penanda netral yang tidak mengarang urutan.
- Keputusan ini menetapkan penanda visual kartu modul; implementasi dan pengujian responsif harus diverifikasi terpisah.


## Posisi Nomor Modul — Sisi Kiri Kartu (Pilihan A)
- Letakkan nomor modul berukuran besar di sisi kiri kartu, sementara judul, deskripsi, status/progres, dan tindakan akses berada di sisi kanan.
- Gunakan tata letak horizontal yang rapi dengan alignment vertikal konsisten; nomor tidak boleh menggeser atau menutupi judul dan informasi.
- Batasi lebar area nomor agar kolom informasi tetap cukup luas pada layar ponsel. Untuk nomor dua digit atau lebih, sediakan lebar yang stabil agar kartu tidak bergeser antarbaris.
- Nomor menggunakan gaya tipografi tegas dengan palet navy–gold, tetapi tetap sekunder terhadap judul modul.
- Pada layar sangat sempit, pertahankan susunan kiri-kanan selama konten tetap terbaca; jika perlu, sesuaikan ukuran nomor, padding, dan jarak tanpa mengubah urutan informasi.
- Keputusan ini menetapkan posisi nomor pada kartu modul; implementasi dan pengujian responsif harus diverifikasi terpisah.


## Tampilan Status Progres Modul — Ikon dan Teks Tanpa Badge (Pilihan C)
- Tampilkan status progres modul menggunakan ikon sederhana yang disertai label teks; jangan membungkus status dalam badge atau kapsul berwarna.
- Gunakan tiga status yang konsisten: **Belum dimulai** (ikon lingkaran kosong/penanda netral), **Sedang dipelajari** (ikon progres/lingkaran sebagian), dan **Selesai** (ikon centang).
- Ikon dan label harus tampil berdampingan agar status dapat dipahami tanpa mengandalkan warna atau bentuk ikon saja.
- Gunakan warna ikon secara hemat dan konsisten dengan palet BINTARA SMART; teks status harus memiliki kontras memadai.
- Tempatkan status dekat indikator progres atau informasi modul, tanpa mengalahkan judul dan deskripsi.
- Status harus bersumber dari catatan progres yang berhasil disimpan di backend. Jangan menandai modul selesai hanya karena dibuka atau digulir.
- Jika data progres gagal dimuat, tampilkan keadaan tidak tersedia/gagal dimuat; jangan mengasumsikan status **Belum dimulai**.
- Pertahankan ukuran ikon, jarak, alignment, dan tipografi yang konsisten pada seluruh kartu modul serta pastikan keterbacaan di layar ponsel.
- Keputusan ini menetapkan pedoman tampilan; implementasi dan pengujian aktual belum terkonfirmasi.


## Tombol Tindakan Kartu Modul — Tombol Teks Penuh (Pilihan A)
- Setiap kartu modul menampilkan tombol tindakan yang jelas dan terlihat, bukan hanya menjadikan seluruh kartu sebagai area klik dengan ikon petunjuk.
- Label tombol mengikuti status progres yang tersimpan:
  - **Mulai** atau **Mulai Belajar** untuk modul yang belum dimulai.
  - **Lanjutkan** untuk modul yang sedang dipelajari; tindakan membuka posisi terakhir yang berhasil disimpan.
  - **Buka Kembali** untuk modul yang telah selesai.
- Letakkan tombol secara konsisten pada bagian bawah kartu atau area tindakan yang mudah ditemukan, dengan ukuran sentuh memadai pada ponsel.
- Gunakan gaya tombol yang konsisten dengan sistem navy–gold, hierarki visual jelas, kontras memadai, serta status hover/focus/disabled yang aksesibel.
- Jangan menampilkan tombol **Lanjutkan** jika posisi terakhir tidak tersedia; gunakan tindakan yang sesuai dengan data aktual.
- Aksi hanya dinyatakan berhasil setelah navigasi/kondisi backend yang diperlukan terkonfirmasi. Cegah klik ganda yang dapat memicu permintaan berulang.
- Pertahankan perbedaan antara tombol tindakan dan area informasi kartu; jangan membuat elemen dekoratif tampak seperti tombol.
- Keputusan ini menetapkan pedoman desain dan perilaku tombol; implementasi dan pengujian aktual belum terkonfirmasi.


## Tampilan Detail Materi — Subtopik Accordion (Pilihan C)
- Halaman detail materi menggunakan susunan subtopik berbentuk **accordion** yang dapat dibuka dan ditutup oleh peserta.
- Tampilkan judul modul, ringkasan/tujuan pembelajaran, serta daftar subtopik secara hierarkis. Setiap baris accordion memuat judul subtopik dan indikator buka/tutup yang jelas.
- Saat subtopik dibuka, tampilkan isi materi di bawah judulnya dengan tata letak artikel yang telah ditetapkan: subjudul, paragraf, daftar, tabel, ilustrasi, atau elemen penjelas seperlunya.
- Pada perangkat ponsel, peserta dapat membuka satu subtopik tanpa harus meninggalkan halaman modul. Jaga agar kontrol accordion mudah disentuh, memiliki label aksesibel, dan menunjukkan status terbuka/tertutup.
- Tetapkan perilaku buka/tutup secara konsisten. Jika hanya satu subtopik boleh terbuka pada satu waktu, perpindahan ke subtopik lain harus mempertahankan konteks dan tidak menghapus progres yang telah tersimpan. Jika beberapa subtopik dapat terbuka bersamaan, pastikan halaman tetap mudah dipindai.
- Status penyelesaian subtopik harus berasal dari tindakan penyelesaian yang eksplisit dan catatan backend yang berhasil disimpan; membuka accordion atau menggulir isi tidak otomatis menandai selesai.
- Simpan posisi belajar terakhir secara andal agar peserta dapat kembali ke subtopik yang relevan. Jangan menyatakan posisi/progres tersimpan sebelum backend mengonfirmasi.
- Daftar subtopik hanya menampilkan konten yang telah diterbitkan dan tersedia bagi peserta. Tangani konten kosong, gagal dimuat, atau tidak lagi tersedia secara jelas.
- Accordion adalah pola navigasi/penyajian konten, bukan pengganti standar tombol **Tandai Selesai**, progres halaman, bookmark, atau kuis akhir modul yang telah ditetapkan.
- Keputusan ini menetapkan pedoman desain; implementasi accordion, penyimpanan posisi, integrasi progres, dan pengujian responsif/aksesibilitas belum terkonfirmasi.


## Perilaku Accordion Subtopik — Satu Bagian Terbuka (Pilihan A)
- Dalam satu halaman detail modul, hanya **satu subtopik** yang boleh terbuka pada satu waktu.
- Ketika peserta membuka subtopik lain, subtopik yang sebelumnya terbuka otomatis ditutup dan isi subtopik baru ditampilkan.
- Jika peserta menekan kembali subtopik yang sedang terbuka, bagian tersebut dapat ditutup sehingga daftar subtopik kembali ringkas.
- Status terbuka/tertutup harus terlihat jelas melalui indikator visual dan atribut aksesibilitas yang sesuai; kontrol dapat dioperasikan dengan sentuhan maupun keyboard.
- Perpindahan antar-subtopik tidak boleh menghapus jawaban kuis, progres, bookmark, atau posisi belajar yang telah berhasil disimpan.
- Jangan menganggap subtopik selesai hanya karena dibuka atau ditutup. Penyelesaian tetap mengikuti tindakan eksplisit dan konfirmasi penyimpanan backend.
- Pada perangkat seluler, pastikan judul subtopik tetap mudah dipindai, area sentuh memadai, dan perubahan tinggi konten tidak menyebabkan kontrol tertutup sulit ditemukan.
- Keputusan ini menetapkan perilaku accordion; implementasi dan pengujian aktual belum terkonfirmasi.


## Status Progres Subtopik — Tiga Tingkat dengan Ikon (Pilihan C)
- Setiap subtopik menampilkan satu dari tiga status yang berbeda:
  - **Belum dipelajari** — ikon lingkaran kosong.
  - **Sedang dipelajari** — ikon lingkaran sebagian/progres.
  - **Selesai** — ikon centang.
- Setiap ikon harus disertai label teks yang jelas; jangan mengandalkan warna atau bentuk ikon saja.
- Status **Belum dipelajari** digunakan hanya jika data progres berhasil dimuat dan memang belum ada aktivitas tercatat. Kegagalan memuat data harus ditampilkan sebagai kondisi gagal/tidak tersedia, bukan dianggap belum dipelajari.
- Status **Sedang dipelajari** ditetapkan berdasarkan aktivitas/progres yang benar-benar tersimpan sesuai aturan progres subtopik; membuka accordion saja tidak cukup.
- Status **Selesai** hanya diberikan setelah peserta melakukan tindakan penyelesaian yang ditetapkan dan backend mengonfirmasi penyimpanannya.
- Gunakan ikon, label, ukuran, jarak, dan alignment yang konsisten pada seluruh daftar subtopik. Pastikan kontras dan keterbacaan pada layar ponsel serta dukungan aksesibilitas.
- Perubahan status harus mengikuti data backend yang terotorisasi untuk peserta yang sedang login; jangan menampilkan progres peserta lain.
- Keputusan ini menetapkan pedoman tampilan status; definisi teknis ambang progres, implementasi backend, dan pengujian aktual belum terkonfirmasi.


## Tindakan Penyelesaian Subtopik — Tombol di Bagian Akhir (Pilihan A)
- Sediakan tombol **Tandai Selesai** pada bagian akhir setiap subtopik, setelah isi materi.
- Jangan menempatkan tindakan penyelesaian hanya di bagian atas atau menandai subtopik selesai secara otomatis berdasarkan scroll, waktu buka, atau ekspansi accordion.
- Saat peserta menekan tombol, kirim perubahan progres ke backend. Tampilkan status **Selesai** hanya setelah backend mengonfirmasi penyimpanan berhasil.
- Selama penyimpanan berlangsung, tampilkan indikator proses dan cegah pengiriman ganda. Jika penyimpanan gagal, pertahankan status sebelumnya, tampilkan pesan kegagalan, dan sediakan tindakan mencoba kembali.
- Setelah berhasil, perbarui indikator status subtopik dan progres modul secara konsisten. Jangan menghapus progres yang sudah tercatat ketika peserta membuka kembali subtopik.
- Tombol harus memiliki label teks yang jelas, area sentuh memadai, status fokus/disabled yang aksesibel, dan dapat digunakan pada layar ponsel.
- Jika subtopik telah selesai, tampilkan status selesai secara jelas; tindakan dapat berubah menjadi **Selesai** atau bentuk status nonaktif yang tidak memberi kesan bahwa penyimpanan baru sedang dilakukan.
- Keputusan ini menetapkan pedoman interaksi; integrasi backend, penanganan kegagalan, dan pengujian aktual belum terkonfirmasi.


## Setelah Subtopik Selesai — Konfirmasi dan Tombol Lanjut (Pilihan A)
- Setelah peserta menekan **Tandai Selesai** dan backend mengonfirmasi penyimpanan, tetap tampilkan peserta pada subtopik yang sama.
- Tampilkan konfirmasi yang jelas, misalnya **Subtopik berhasil diselesaikan**, disertai status selesai yang diperbarui.
- Sediakan tombol **Lanjut ke Subtopik Berikutnya** sebagai tindakan eksplisit; jangan otomatis berpindah halaman setelah penyimpanan berhasil.
- Jika subtopik tersebut merupakan subtopik terakhir dalam modul, ganti tindakan lanjut dengan aksi yang sesuai, misalnya **Lihat Ringkasan Modul** atau **Kembali ke Daftar Modul**. Jangan menampilkan tombol menuju subtopik yang tidak ada.
- Jika penyimpanan gagal, jangan tampilkan konfirmasi berhasil atau tombol lanjut seolah-olah progres sudah tersimpan. Tampilkan pesan kegagalan dan opsi mencoba kembali.
- Perpindahan ke subtopik berikutnya harus mempertahankan konteks modul dan posisi navigasi; jangan menghapus progres yang telah tercatat.
- Konfirmasi dan tombol harus mudah dibaca serta dioperasikan pada perangkat seluler, dengan status aksesibel dan tanpa mengandalkan warna saja.
- Keputusan ini menetapkan pedoman interaksi; implementasi backend, navigasi, dan pengujian aktual belum terkonfirmasi.
