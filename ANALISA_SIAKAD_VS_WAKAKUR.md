# LAPORAN ANALISIS KOMPARATIF & PERENCANAAN ADAPTASI SISTEM
## Proyek Kita (`WAKAKUR-GEN`) vs Repository `ilzamafif/siakad`

---

## 1. Ringkasan Eksekutif (Executive Summary)

Berdasarkan hasil bedah kode menyeluruh terhadap repository [`ilzamafif/siakad`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/siakad) dan proyek kita [`WAKAKUR-GEN`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/index.html), kedua sistem berada pada domain yang sama (**Manajemen Akademik & Kurikulum Sekolah**), namun memiliki **fokus penyelesaian masalah dan generasi teknologi yang saling melengkapi**:

1. **Proyek Kita (`WAKAKUR-GEN`):**
   Berfokus pada **Otomatisasi Dokumen Perencanaan, Regulasi, & Supervisi Kurikulum** ( menghasilkan **36 Modul Dokumen Standar Waka Kurikulum** siap cetak PDF & Word `.docx` sesuai **Kurikulum Merdeka & Deep Learning**). Mengusung arsitektur modern *Local-First Single Page Application (SPA)* yang instan tanpa instalasi server.
2. **Repo `ilzamafif/siakad`:**
   Berfokus pada **Operasional Akademik Harian Multi-Role** (Penjadwalan jam harian per kelas, presensi masuk/pulang kartu guru & siswa, pemantauan kehadiran guru di kelas, pengisian nilai harian/UTS/UAS/rapor, dan cetak rapor) yang dirancang pada era **Kurikulum 2013 (K-13) khusus SMK** dengan arsitektur PHP 5.6 Native & MySQL.

> **Kesimpulan Utama:** Menu dan logika operasional di `siakad` **SANGAT BISA DIADAPTASI** ke dalam `WAKAKUR-GEN`, **bukan dengan menyalin kode PHP lawasnya**, melainkan dengan **mengadopsi struktur fitur operasionalnya ke dalam arsitektur modern `WAKAKUR-GEN`** dan menyelaraskannya dengan standar **Kurikulum Merdeka (KKTP, Fase A-F, Deep Learning)** sehingga `WAKAKUR-GEN` berevolusi dari *"Document Generator"* menjadi **"All-in-One Waka Kurikulum Workspace & Academic Operations System"**.

---

## 2. Bedah Isi & Arsitektur Repo `ilzamafif/siakad`

### 2.1 Struktur Modul & Portal Pengguna di `siakad`
Aplikasi `siakad` dibagi menjadi **6 modul direktori utama** berdasarkan peran pengguna (*role*):

| Modul / Folder | File Utama | Fungsi & Fitur di Dalamnya |
|---|---|---|
| **1. Layar Informasi Publik (Live Display)** | [`siakad/index.php`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/siakad/index.php) & [`templates/content.php`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/siakad/templates/content.php) | Layar monitor lobi sekolah (*auto-scrolling table* dengan `simplyScroll`) yang menampilkan jadwal KBM hari ini, guru pengajar, kelas, dan indikator warna status kehadiran guru (Hadir, Izin, Bertugas Keluar, Sakit) beserta papan pengumuman. |
| **2. Portal Waka Kurikulum** | [`siakad/waka/index.php`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/siakad/waka/index.php) & `waka/inc/*.php` | Dashboard grafik (Google Charts 3D Pie), Master Data (Jadwal per Kelas, Data Guru, Data Siswa), Nilai (Lihat & Entry Nilai), Kelas/Rombel & Paket Keahlian, Mata Pelajaran (Mapel, Deskripsi Capaian, KKM), Absensi Harian (Siswa & Guru), Rekap Absensi, Import/Export Excel, Pengumuman, & Pengaturan Semester/Tahun Ajaran. |
| **3. Portal Administrator** | [`siakad/admin/index.php`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/siakad/admin/index.php) & `admin/inc/*.php` | Hampir identik dengan Portal Waka (~95% duplikasi kode), ditambah fitur manajemen akun Admin (`tbl_admin`) dan kotak masuk **Pesan/Tiket Kendala** dari guru (`tbl_pesan`). |
| **4. Portal Guru & Wali Kelas** | [`siakad/guru/index.php`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/siakad/guru/index.php) & [`guru/inc/menu.php`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/siakad/guru/inc/menu.php) | Lihat jadwal mengajar pribadi, rekap kehadiran diri, entry nilai (Harian, UTS, UAS, Rapor), menu khusus **Wali Kelas** (kelola data siswa perwalian, input catatan sikap rapor, ekskul, prakerin, prestasi, cetak rapor), dan form "Hubungi Admin". |
| **5. Portal Siswa** | [`siakad/siswa/index.php`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/siakad/siswa/index.php) & [`siswa/inc/menu.php`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/siakad/siswa/inc/menu.php) | Lihat jadwal kelas, histori kehadiran masuk/pulang, lihat nilai & rapor, menu keuangan (stub/belum selesai), pengaturan profil, dan hubungi admin. |
| **6. Kiosk Presensi Mandiri** | [`siakad/absensi/index.php`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/siakad/absensi/index.php) & [`siakad/harian/index.php`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/siakad/harian/index.php) | Halaman input cepat nomor **ID Card Guru** (`harian/`) dan **NIS Siswa** (`absensi/`) untuk mencatat jam masuk & jam pulang harian lengkap dengan efek suara (`music/error2.wav`, `success.wav`). |

### 2.2 Skema Database `siakad.sql` (25 Tabel)
Berdasarkan [`siakad/siakad.sql`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/siakad/siakad.sql), database menggunakan MySQL/MariaDB (campuran engine `InnoDB` dan `MyISAM`) yang terdiri dari:
* **Konfigurasi & Auth:** `profil_sekolah`, `tbl_semester`, `tbl_admin`, `tbl_waka`, `tbl_info`, `tbl_lain`, `tbl_pesan`.
* **Master Akademik:** `tbl_guru`, `detail_guru`, `tbl_siswa`, `tbl_ortu_siswa`, `tbl_kelas`, `kelompok_mapel`, `tbl_mapel`, `tbl_guru_mapel`, `tbl_kkm`.
* **Penjadwalan & Presensi:** `tbl_hari`, `tbl_jadwal`, `tbl_kehadiran` (kode warna status guru di kelas), `tbl_harian` (presensi jam masuk/pulang guru), `tbl_rekap` (rekap kehadiran KBM guru per kelas/mapel), `absensi_siswa` (rekap sakit/izin/alfa), `tbl_absensi` (direferensikan di kode PHP untuk absen harian siswa, namun **tabelnya terlewat/tidak ada** di file dump `siakad.sql`).
* **Penilaian & Rapor (Format K-13):** `tbl_nilai_harian` (nilai 1 s.d. 6), `tbl_nilai_uts`, `tbl_nilai_uas`, `tbl_rapot` (nilai angka & predikat Pengetahuan `p_` dan Keterampilan `k_`), `tbl_deskripsi_pth`, `tbl_deskripsi_ktr`, `data_rapot` (deskripsi sikap & catatan wali kelas), `tbl_ekskul`, `tbl_prakerin`, `tbl_prestasi`.

---

## 3. Perbandingan Keunggulan & Kelemahan: `WAKAKUR-GEN` vs `SIAKAD`

### 3.1 Matriks Perbandingan Utama

| Dimensi Pembanding | Proyek Kita (`WAKAKUR-GEN`) | Repo `ilzamafif/siakad` |
|---|---|---|
| **Tujuan Utama** | Otomatisasi penyusunan **36 Modul Dokumen Resmi Waka Kurikulum** (Perencanaan, SK, Kaldik, Supervisi, Instrumen, Evaluasi). | Operasional harian sekolah (Jadwal kelas, presensi harian, input nilai rapor K-13, portal guru/siswa). |
| **Standar Kurikulum** | **Kurikulum Merdeka (Fase A-F) & Deep Learning** (*Mindful, Meaningful, Joyful Learning*), KKTP, P5/Kokurikuler. | **Kurikulum 2013 (K-13) SMK** (Kelompok A/B/C, KKM, Pengetahuan vs Keterampilan, Prakerin). |
| **Kepatuhan Regulasi Guru** | Menghitung otomatis **Beban Kerja 24-40 JP** + Ekuivalensi Tugas Tambahan (Waka 12 JP, Wali Kelas 2 JP, Kepala Lab 2 JP, Piket 1 JP). | Tidak ada perhitungan beban kerja JP maupun validasi syarat sertifikasi 24 JP. |
| **Kalender & Minggu Efektif** | Memiliki **Kalkulator Minggu Efektif Pembelajaran (MEP)** & total jam efektif otomatis per semester. | Hanya menyimpan teks status "Semester Ganjil/Genap" dan "Tahun Ajaran" (`tbl_semester`). |
| **Supervisi Akademik** | Memiliki **Generator Jadwal Supervisi & Instrumen Observasi Kelas** (Modul 15, 27, 28, 30). | Tidak memiliki fitur supervisi akademik maupun instrumen monitoring perangkat ajar. |
| **Output Dokumen Resmi** | Generator `.DOCX` (Microsoft Word asli) berformat standar dinas (margin 4-3-3-3, tabel rapi, lembar pengesahan) & Cetak PDF A4. | Ekspor berupa tabel HTML yang diberi header `.xls` ([`waka/export.php`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/siakad/waka/export.php)) dan `window.print()` mentah. |
| **Manajemen Operasional Kelas** | Belum memiliki CRUD Rombel detail, jadwal jam-ke-jam per kelas, absensi harian, dan leger nilai siswa. | **Lengkap**: Ada CRUD kelas, jadwal jam mulai-selesai, presensi guru di kelas, dan input nilai siswa. |
| **Arsitektur & Deployment** | **Modern Local-First SPA** (HTML5, Tailwind CSS, `docx.js`). Jalan 100% di browser/offline tanpa setup server. | **Legacy PHP 5.6 + MySQL**. Wajib instal XAMPP/Apache, import SQL, dan konfigurasi URL hardcoded. |

---

### 3.2 Keunggulan & Kelemahan Proyek Kita (`WAKAKUR-GEN`)

#### Keunggulan `WAKAKUR-GEN`:
1. **Menjawab Pain-Point Terberat Waka Kurikulum:** Menyelesaikan 36 dokumen administrasi wajib (yang biasanya memakan waktu berminggu-minggu dengan *copy-paste* Word) hanya dalam hitungan menit dengan paradigma *Single Source of Truth (SSOT)*.
2. **Sangat Relevan dengan Regulasi Pendidikan Terbaru (2026/2027):** Sudah mengadopsi terminologi resmi **Kurikulum Merdeka**, **Deep Learning (Mindful, Meaningful, Joyful)**, **KKTP**, **Komunitas Belajar (Kombel)**, dan perhitungan **Ekuivalensi Tugas Tambahan (24-40 JP)**.
3. **Kualitas Ekspor Dokumen Kelas Institusional:** Menghasilkan file `.docx` murni yang bisa diedit di Microsoft Word dan cetak PDF standar naskah dinas lengkap dengan tanda tangan Kepala Sekolah & Waka Kurikulum.
4. **Zero-Config & Responsif Modern:** Desain UI/UX bersih (bebas *AI slop*, sidebar mandiri, mendukung mobile & desktop), cepat, aman, dan bisa langsung didemokan/dipakai secara offline.

#### Kelemahan `WAKAKUR-GEN` Saat Ini:
1. **Belum Menyentuh Operasional Harian (Day-to-Day Execution):** Setelah 36 dokumen selesai dicetak di awal semester, Waka Kurikulum masih butuh alat harian untuk memantau apakah jadwal pelajaran berjalan, siapa guru yang hadir/izin hari ini, dan bagaimana rekap nilai siswa.
2. **Data Rombel & Jadwal Masih Makro (Per Tingkat):** Alokasi jam guru saat ini diisi per tingkat (Kelas VII, VIII, IX), belum dirinci ke dalam Rombel spesifik (misal VII-A, VII-B) atau slot jam harian (Senin 07.00 - 08.20).
3. **Belum Ada Fitur Import/Export Spreadsheet `.xlsx`:** Di PRD sudah direncanakan (FR-02.5), namun di prototipe saat ini baru tersedia backup/restore `.json`, belum ada import daftar guru/mapel dari file Excel sebagaimana yang ada di `siakad`.
4. **Modul Instrumen (Bagian 3) Masih Berupa Format/Template Kosong:** Modul seperti *Modul 26 (Ceklis Administrasi Guru)*, *Modul 31 (Rekap Kehadiran Guru)*, dan *Modul 21 (Pengolahan Nilai)* baru menghasilkan format tabel siap isi, belum terisi dari data transaksi riil harian.

---

### 3.3 Keunggulan & Kelemahan Repo `ilzamafif/siakad`

#### Keunggulan `ilzamafif/siakad`:
1. **Alur Operasional Waka Kurikulum yang Nyata:** Memetakan relasi konkret antara **Guru ↔ Mata Pelajaran ↔ Kelas/Rombel ↔ Wali Kelas ↔ Jadwal Harian ↔ Kehadiran KBM ↔ Nilai Rapor**.
2. **Fitur Pemantauan KBM Real-Time (Live Schedule & Teacher Presence):** Fitur di [`siakad/waka/inc/jadwal.php`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/siakad/waka/inc/jadwal.php) dan [`siakad/index.php`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/siakad/index.php) sangat menarik karena Waka/Piket bisa menandai status guru pada jam pelajaran berlangsung (*Hadir, Izin, Tugas Luar, Sakit*) dan menampilkannya di layar monitor sekolah.
3. **Fitur Mass Import via Template Excel:** Memudahkan operator/Waka mengunggah ratusan data guru, siswa, kelas, mapel, KKM, dan deskripsi sekaligus menggunakan template Excel.
4. **Dukungan Spesifik SMK & Wali Kelas:** Memiliki pencatatan Prakerin/PKL (`tbl_prakerin`), Prestasi (`tbl_prestasi`), Ekstrakurikuler (`tbl_ekskul`), dan pembagian Paket Keahlian.

#### Kelemahan Teknis & Fungsional `ilzamafif/siakad`:
1. **Teknologi Usang & Tidak Kompatibel dengan PHP Modern (PHP 8.x):**
   * Dibuat untuk PHP 5.6 (tahun 2017-2021).
   * Menggunakan library `PHPExcel` ([`function/core.php`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/siakad/function/core.php#L9)) yang sudah *deprecated/abandoned* dan akan menghasilkan *Fatal Error* di PHP 8+.
2. **Celah Keamanan Serius (SQL Injection & Hardcoded Config):**
   * Fungsi `anti_inject()` di [`function/main.php`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/siakad/function/main.php#L11-L16) hanya menggunakan `strip_tags` dan `htmlspecialchars` tanpa *Prepared Statements* (`mysqli_prepare`), sehingga masih rentan SQL Injection.
   * Base URL di-hardcode ke `http://localhost/siakad/` ([`function/main.php`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/siakad/function/main.php#L6)).
3. **Banyak Bug & Fitur Belum Selesai di Repo Asli:**
   * Di [`readme.md`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/siakad/readme.md#L19-L45), pembuatnya sendiri mencatat banyak fitur masih `-` (belum selesai), seperti CRUD ruang, set kurikulum, penempatan guru mengajar, dan rekap siswa.
   * Terdapat bug sintaks JS `if (tanya == tre)` (typo `true`) di [`guru/index.php`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/siakad/guru/index.php#L65) dan [`siswa/index.php`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/siakad/siswa/index.php#L75).
   * Nama jurusan/paket keahlian SMK di-hardcode di query dashboard ([`waka/index.php`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/siakad/waka/index.php#L34-L40): Akuntansi, Administrasi Perkantoran, Multimedia, dll.).
   * Tabel `tbl_absensi` yang dipanggil di [`absensi/index.php`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/siakad/absensi/index.php#L89) tidak ada di dalam `siakad.sql`.
   * Kode di [`waka/inc/import-guru.php`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/siakad/waka/inc/import-guru.php#L109-L117) masih meninggalkan `var_dump()` dan `die()` saat proses import.

---

## 4. Evaluasi: Apakah Menu & Sistem SIAKAD Bisa Diadaptasi ke Proyek Kita?

**Sangat Bisa.** Bahkan, mengadaptasi menu-menu esensial dari `siakad` ke dalam `WAKAKUR-GEN` akan membuat **seluruh 36 Modul Dokumen memiliki data operasional hidup (live data)**, bukan sekadar template statis.

Namun, agar aplikasi kita tetap fokus pada pengguna utama (**Waka Kurikulum & Tim Kurikulum**) serta tidak terbebani fitur luar tupoksi, kita perlu memilah adaptasi menjadi **3 Kategori Prioritas**:

```mermaid
flowchart LR
    subgraph SIAKAD["Fitur & Menu di Repo SIAKAD"]
        S1[Master Kelas, Rombel, Jurusan & Wali Kelas]
        S2[Jadwal Pelajaran Harian & Jam Mengajar]
        S3[Monitoring Kehadiran Guru di Kelas / KBM]
        S4[Master KKTP / KKM & Deskripsi Capaian Mapel]
        S5[Import / Export Data via Excel .XLSX]
        S6[Rekap Nilai, Leger, Ekskul & PKL/Prakerin]
        S7[Layar Live Jadwal Harian / TV Sekolah]
        S8[Portal Login Siswa & Keuangan SPP]
    end

    subgraph ADAPTASI["Strategi Adaptasi ke WAKAKUR-GEN"]
        P1["PRIORITAS 1 (Inti Waka Kurikulum)<br/>Integrasi Langsung ke Wizard & 36 Modul"]
        P2["PRIORITAS 2 (Operasional & Monitoring)<br/>Modul Harian Waka & Guru Piket"]
        P3["PRIORITAS 3 (Opsional / Fase Lanjut)<br/>Mode Multi-Role / Ekstensi"]
        DROP["TIDAK DIADAPTASI<br/>Di luar tupoksi Waka Kurikulum"]
    end

    S1 --> P1
    S2 --> P1
    S4 --> P1
    S5 --> P1
    S3 --> P2
    S6 --> P2
    S7 --> P3
    S8 --> DROP
```

### 4.1 Daftar Menu SIAKAD dan Cara Adaptasinya ke `WAKAKUR-GEN`

| No | Menu / Fitur di `siakad` | Status Adaptasi | Bentuk Adaptasi di Proyek Kita (`WAKAKUR-GEN`) | Terhubung ke Modul Dokumen Nomor Berapa? |
|---|---|---|---|---|
| 1 | **Master Kelas / Rombel, Wali Kelas, & Paket Keahlian** (`waka/kelas`) | **Sangat Layak (Prioritas 1)** | Menambahkan manajemen **Rombongan Belajar (Rombel)**, **Wali Kelas** (otomatis memberi +2 JP ke beban kerja guru terkait!), dan **Program Keahlian** (aktif otomatis jika jenjang = SMA Peminatan / SMK). | **Modul 07** (Jadwal), **Modul 08** (SK Tugas & Wali Kelas), **Modul 10** (Beban Siswa), **Modul 11** (Ekuivalensi 2 JP Wali Kelas). |
| 2 | **Mata Pelajaran + KKM + Deskripsi Capaian** (`waka/mata-pelajaran`, `data-kkm`, `data-deskripsi`) | **Sangat Layak dengan Modernisasi (Prioritas 1)** | KKM (K-13) diadaptasi menjadi **KKTP (Kriteria Ketercapaian Tujuan Pembelajaran)**. Deskripsi Pengetahuan/Keterampilan diadaptasi menjadi **Bank Capaian Pembelajaran (CP) & Tujuan Pembelajaran (TP)** per Mapel. | **Modul 09** (Struktur Kurikulum), **Modul 13** (Program Asesmen & Standar KKTP), **Modul 14** (Remedial & Pengayaan), **Modul 25 & 26** (Perangkat Ajar). |
| 3 | **Import / Export Template Excel (`.xlsx`)** (`waka/import-*`, `export.php`) | **Sangat Layak (Prioritas 1)** | Menggantikan `PHPExcel` lawas dengan library modern **SheetJS (`xlsx`) client-side**. Pengguna bisa unduh template Excel Guru/Mapel/Kelas/Jadwal, isi di Excel, lalu upload langsung ke browser tanpa server. | Mempercepat input Master Data untuk **seluruh 36 Modul**. |
| 4 | **Jadwal Pelajaran Per Kelas & Per Guru** (`waka/jadwal`, `jadwal-kelas`) | **Sangat Layak (Prioritas 1)** | Membuat menu **Matriks Jadwal Pelajaran Mingguan** (Senin-Jumat/Sabtu, Jam ke-1 s.d. ke-10) dengan **Auto-Conflict Checker** (mendeteksi jika 1 guru dijadwalkan di 2 kelas pada jam yang sama) dan otomatis menjumlahkan JP guru. | **Modul 07** (Jadwal Pelajaran Mingguan Hakiki) & **Modul 08** (SK Pembagian Tugas Mengajar). |
| 5 | **Absensi Harian Guru & Rekap KBM per Kelas** (`waka/absensi-harian`, `rekap-absensi`, `jadwal.php`) | **Layak untuk Operasional (Prioritas 2)** | Diadaptasi menjadi menu **"Jurnal & Monitoring Kehadiran KBM Guru"** (Hadir, Izin, Sakit, Tugas Dinas) yang diisi oleh Waka Kurikulum / Guru Piket. | Mengisi otomatis data riil pada **Modul 16** (Monitoring KBM Harian/Mingguan) dan **Modul 31** (Format Rekapitulasi Kehadiran & Jam Mengajar Guru). |
| 6 | **Rekap Nilai (Formatif, STS, SAS, Leger Rapor)** (`waka/nilai`, `result-nilai`) | **Layak dengan Modernisasi (Prioritas 2)** | Diadaptasi dari istilah UTS/UAS (K-13) menjadi **Leger Nilai Asesmen Formatif, STS (Sumatif Tengah Semester), dan SAS/SAT (Sumatif Akhir)** beserta rekap ketuntasan KKTP per kelas. | Mengisi otomatis **Modul 20** (Program Asesmen), **Modul 21** (Pengolahan Nilai & Leger), **Modul 22** (Kenaikan Kelas), & **Modul 23** (Kelulusan). |
| 7 | **Data Ekskul, Prestasi, & Prakerin/PKL** (`tbl_ekskul`, `tbl_prestasi`, `tbl_prakerin`) | **Layak Secara Modular (Prioritas 2/3)** | Diadaptasi sebagai sub-modul **Kokurikuler (P5), Ekstrakurikuler, & PKL (khusus jenjang SMK Fase F)** untuk kelengkapan laporan kurikulum akhir semester. | **Modul 09** (Kokurikuler), **Modul 33** (Laporan Pelaksanaan Program), & **Modul 35** (Laporan Akhir Tahun Waka). |
| 8 | **Layar Live Jadwal KBM Hari Ini** (`siakad/index.php` scroller) | **Opsional / Fitur Bonus (Prioritas 3)** | Menambahkan tombol **"Mode Layar Monitor / TV Piket"** (Full-Screen Kiosk View) di `WAKAKUR-GEN` yang menampilkan jadwal pelajaran hari ini, guru yang bertugas di tiap kelas, status kehadiran, dan pengumuman akademik. | Nilai tambah visual yang sangat tinggi saat didemokan ke Kepala Sekolah / Yayasan. |
| 9 | **Pengumuman Akademik & Pesan/Catatan Koordinasi** (`waka/pengumuman`, `admin/pesan`) | **Opsional (Prioritas 3)** | Diadaptasi menjadi **Papan Agenda & Catatan Rapat Koordinasi Kurikulum / Tindak Lanjut Supervisi**. | **Modul 19** (Rapat Koordinasi Kurikulum) & **Modul 30** (Tindak Lanjut Supervisi). |
| 10 | **Portal Login Siswa Individual, Data Ortu Detail, & Keuangan** (`siswa/`, `tbl_ortu_siswa`) | **Tidak Perlu Diadaptasi ke WAKAKUR-GEN** | Data orang tua detail per siswa, login siswa, dan pembayaran keuangan/SPP adalah ranah **Dapodik / Tata Usaha / Bendahara**, bukan tupoksi Waka Kurikulum. Memasukkannya justru membuat aplikasi Waka Kurikulum menjadi berat dan tidak fokus. | *Tidak relevan dengan 36 Modul Waka Kurikulum.* |

---

## 5. Perencanaan Detail Adaptasi ke Proyek Kita (`WAKAKUR-GEN`)

Berikut adalah rencana teknis terperinci untuk mengintegrasikan fitur-fitur terbaik `siakad` ke dalam `WAKAKUR-GEN` secara bertahap tanpa mengorbankan kecepatan, kemudahan, dan prinsip *Local-First* yang sudah ada.

### 5.1 Rancangan Struktur Navigasi Sidebar Baru (`WAKAKUR-GEN v2.0`)

Saat ini sidebar `WAKAKUR-GEN` memiliki 3 grup menu. Dengan adaptasi fitur `siakad`, struktur menu dapat diperluas secara rapi menjadi **4 Grup Terintegrasi**:

```
WAKAKUR-GEN v2.0 (Sidebar Navigation)
│
├── GRUP 1: RINGKASAN & LIVE MONITOR
│   ├── Dashboard & Statistik Kurikulum (Upgrade: +Grafik Visual PTK, Rombel, & Keterlaksanaan)
│   └── Mode Monitor KBM Hari Ini (Adaptasi dari Live Display siakad/index.php)
│
├── GRUP 2: KONFIGURASI MASTER DATA (Single Source of Truth)
│   ├── 1. Profil Sekolah, Pejabat & Semester Aktif (Adaptasi pengaturan semester SIAKAD)
│   ├── 2. Master Kelas / Rombel, Jurusan & Wali Kelas [BARU - Adaptasi SIAKAD]
│   ├── 3. Guru, Beban Mengajar & Validasi 24-40 JP (Upgrade: +Import/Export Excel .xlsx)
│   ├── 4. Struktur Kurikulum, Mapel, KKTP & CP [UPGRADE - Adaptasi KKM & Deskripsi SIAKAD]
│   └── 5. Kalender Pendidikan & Kalkulator Minggu Efektif
│
├── GRUP 3: OPERASIONAL & MONITORING AKADEMIK [BARU - Adaptasi SIAKAD]
│   ├── 6. Penyusunan Jadwal Pelajaran & Cek Bentrok [Adaptasi waka/jadwal SIAKAD]
│   ├── 7. Monitoring Kehadiran Guru & Jurnal KBM [Adaptasi waka/absensi & rekap SIAKAD]
│   ├── 8. Supervisi Akademik & Ceklis Perangkat Ajar [Upgrade: Status Kesiapan Riil]
│   └── 9. Rekap Leger Nilai (Formatif, STS, SAS) & Ketuntasan [Adaptasi waka/nilai SIAKAD]
│
└── GRUP 4: NASKAH & PUSAT EKSPOR (36 MODUL)
    ├── Jelajah 36 Modul Kurikulum Lengkap (Terisi otomatis dari Grup 2 & Grup 3)
    ├── Pratinjau Naskah Cetak (A4 Dinas)
    └── Export Word (.DOCX), Excel (.XLSX) & Cetak PDF
```

---

### 5.2 Perluasan Skema Data (`appState`) di `WAKAKUR-GEN`

Agar fitur dari `siakad` dapat berjalan di dalam mesin `WAKAKUR-GEN` (baik disimpan di `localStorage` / `IndexedDB` maupun diekspor ke JSON/Excel), struktur `appState` cukup diperluas dengan 4 entitas baru berikut:

```typescript
// Perluasan Skema Data WAKAKUR-GEN v2.0 (Adaptasi dari SIAKAD)

export interface RombelKelas {
  id: string;
  namaKelas: string;          // Contoh: "VII-A", "X AKL 1" (Adaptasi tbl_kelas)
  tingkat: string;            // Contoh: "VII", "VIII", "IX" atau "X", "XI", "XII"
  programKeahlian?: string;   // Khusus SMA/SMK, misal: "Akuntansi", "TKJ" (Dinamis, tidak hardcoded)
  waliKelasGuruId: string;    // Relasi ke ID Guru -> Otomatis menambah Tugas Tambahan Wali Kelas (+2 JP)
  jumlahSiswaL: number;       // Rekap statistik siswa laki-laki di kelas ini
  jumlahSiswaP: number;       // Rekap statistik siswa perempuan di kelas ini
}

export interface MapelKurikulum {
  id: number;
  kodeMapel: string;          // Contoh: "UM-01" (Adaptasi tbl_mapel.kode_mapel)
  kelompok: 'Intrakurikuler Wajib' | 'Muatan Lokal' | 'Kejuruan / Pilihan' | 'Kokurikuler (P5)';
  mapel: string;
  intra: number;              // Alokasi JP Intrakurikuler
  koku: number;               // Alokasi JP Kokurikuler P5
  kktp: number;               // Adaptasi dari tbl_kkm (misal: 75)
  deskripsiCP: string;        // Adaptasi dari tbl_deskripsi_pth/ktr menjadi Capaian Pembelajaran
}

export interface JadwalPelajaranSlot {
  id: string;
  hari: 'Senin' | 'Selasa' | 'Rabu' | 'Kamis' | 'Jumat' | 'Sabtu';
  jamKe: number;              // Jam ke-1 s.d. 10
  waktuMulai: string;         // Contoh: "07:00"
  waktuSelesai: string;       // Contoh: "07:40"
  rombelId: string;           // Relasi ke RombelKelas
  mapelId: number;            // Relasi ke MapelKurikulum
  guruId: number;             // Relasi ke Guru
}

export interface RekapKehadiranGuru {
  guruId: number;
  bulan: string;              // Contoh: "Juli 2026"
  targetJP: number;
  hadirJP: number;            // Adaptasi dari tbl_guru (hadir, izin, tugas, sakit) & tbl_rekap
  izinJP: number;
  sakitJP: number;
  tugasDinasJP: number;
  kelengkapanPerangkat: {     // Menghubungkan ke Modul 26 & 32
    cpAtp: boolean;
    modulAjar: boolean;
    instrumenAsesmen: boolean;
    jurnalMengajar: boolean;
  };
}
```

---

### 5.3 Dampak Langsung Adaptasi terhadap Kualitas 36 Modul Dokumen

Dengan masuknya modul-modul adaptasi dari `siakad` tersebut, beberapa modul di dalam 36 dokumen `WAKAKUR-GEN` akan naik kelas secara drastis:

1. **Modul 07 (Jadwal Pelajaran Mingguan Hakiki):**
   Tidak lagi hanya berisi narasi pengaturan durasi JP, melainkan langsung mencetak **Tabel Matriks Jadwal Pelajaran per Rombel & Jadwal Mengajar Guru** yang disusun di menu Jadwal.
2. **Modul 08 & Modul 11 (SK Pembagian Tugas Mengajar & Ekuivalensi 24-40 JP):**
   Saat Waka menetapkan seorang guru sebagai **Wali Kelas** di menu *Master Kelas/Rombel*, sistem otomatis memberikan tugas tambahan `Wali Kelas (2 JP)` ke guru tersebut di tabel beban kerja tanpa perlu input dua kali.
3. **Modul 13 (Program Asesmen & Standar KKTP):**
   Tabel batas ketuntasan minimal (KKTP) dan deskripsi ketercapaian setiap mata pelajaran langsung dirender dari menu *Mapel, KKTP & CP* (hasil adaptasi `tbl_kkm` dan `tbl_deskripsi` di `siakad`).
4. **Modul 21 (Program Pengolahan Nilai & Leger Hasil Belajar):**
   Dilengkapi dengan rekapitulasi ketuntasan nilai per rombel dan rata-rata capaian STS/SAS.
5. **Modul 26 & Modul 32 (Ceklis & Rekap Kesiapan Perangkat Ajar Guru):**
   Terisi langsung dengan status centang (`✓ Lengkap` / `Belum`) per nama guru sesuai pantauan nyata Waka Kurikulum.
6. **Modul 31 (Format Rekapitulasi Kehadiran & Jam Mengajar Guru):**
   Menampilkan persentase kehadiran mengajar masing-masing guru (Hadir, Izin, Sakit, Tugas Dinas) yang dihitung dari menu *Monitoring Kehadiran Guru*.

---

### 5.4 Peta Jalan Implementasi (Implementation Roadmap)

Jika Anda ingin mengimplementasikan adaptasi ini ke kode proyek `WAKAKUR-GEN`, berikut urutan tahapan paling efisien dan minim risiko:

#### Tahap 1: Integrasi Master Rombel, Wali Kelas, KKTP, & Import/Export Excel (Quick Wins)
* **Target:** Memperkaya data master tanpa mengubah alur sederhana yang sudah ada.
* **Detail Pekerjaan:**
  1. Menambahkan kolom/tab **Master Rombel & Wali Kelas** (otomatis sinkron dengan penugasan Wali Kelas 2 JP di tabel Guru dan rekap jumlah siswa per tingkat/jurusan).
  2. Menambahkan kolom **KKTP** dan **Ringkasan CP/TP** pada tabel Struktur Kurikulum.
  3. Menambahkan fitur **Import & Export Excel (`.xlsx`)** menggunakan SheetJS (`xlsx.mini.min.js` lokal di folder `assets/`) untuk tabel Guru, Rombel, dan Mata Pelajaran.

#### Tahap 2: Modul Penyusunan Jadwal Pelajaran & Auto-Conflict Detection
* **Target:** Mengadopsi fitur terkuat `siakad` (`waka/jadwal` & `waka/jadwal-kelas`) dengan UX modern.
* **Detail Pekerjaan:**
  1. Membuat tampilan matriks jadwal pelajaran per kelas (Senin s.d. Jumat/Sabtu).
  2. Menambahkan pendeteksi bentrok jadwal otomatis (*Conflict Detector*: memberi peringatan merah jika Guru A ditempatkan di Kelas VII-A dan VII-B pada hari dan jam yang sama).
  3. Menambahkan fitur cetak/ekspor jadwal per kelas dan jadwal per guru ke dalam **Modul 07** `.docx` dan `.pdf`.

#### Tahap 3: Modul Monitoring Kehadiran Guru, Ceklis Perangkat, & Leger Nilai Ringkas
* **Target:** Menghidupkan instrumen monitoring (Bagian 3 dari 36 Modul) dengan data aktual.
* **Detail Pekerjaan:**
  1. Membuat tabel interaktif **Monitoring Kehadiran KBM & Kelengkapan Administrasi Guru** (mengadaptasi `tbl_rekap` dan `tbl_kehadiran` dari `siakad`).
  2. Membuat tabel **Rekapitulasi Ketuntasan Nilai (STS/SAS)** per kelas/mapel.
  3. Menyinkronkan hasilnya langsung ke cetakan **Modul 21, 26, 31, dan 32**.

#### Tahap 4 (Opsional): Mode Layar Live KBM & Penyimpanan Database Server/Cloud
* **Target:** Jika klien sekolah menginginkan penggunaan bersama (*multi-user* antara Waka, Admin, Guru, dan Layar Lobi Sekolah seperti di `siakad`).
* **Detail Pekerjaan:**
  1. Menambahkan tampilan **Live Monitor KBM Hari Ini** (adaptasi dari `siakad/index.php`).
  2. Menyediakan opsi sinkronisasi data dari `localStorage` ke database cloud/lokal (misalnya menggunakan **Supabase / Neon PostgreSQL / SQLite** dengan API modern, menggantikan arsitektur PHP 5.6 + MySQL lawas milik `siakad`).
