# RENCANA AKSI & IMPLEMENTASI PENGEMBANGAN: WAKAKUR-GEN
## Roadmap Evolusi: Dari Document Generator Menjadi Workspace Operasional Kurikulum Terpadu
### Basis Rujukan: Analisis Komparatif Repo `ilzamafif/siakad` vs `WAKAKUR-GEN`

---

## 1. Latar Belakang & Sasaran Strategis

Berdasarkan hasil analisis komparatif dalam dokumen [`ANALISA_SIAKAD_VS_WAKAKUR.md`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/ANALISA_SIAKAD_VS_WAKAKUR.md), proyek `WAKAKUR-GEN` saat ini telah berhasil memvalidasi kebutuhan administratif krusial (menghasilkan 36 dokumen kurikulum resmi dalam format `.docx` dan PDF A4).

Namun, untuk menjadi produk bernilai jual tinggi bagi sekolah (SMP, SMA, SMK) dan mendampingi Waka Kurikulum sepanjang tahun ajaran, sistem perlu mengadopsi modul-modul operasional unggulan dari sistem informasi akademik seperti `siakad`, dengan tetap mempertahankan arsitektur modern yang **ringan, cepat, bebas bug PHP lawas, dan berstandar Kurikulum Merdeka**.

### Sasaran Utama:
1. Menghadirkan **manajemen rombongan belajar (rombel)** dan penugasan wali kelas yang otomatis tersinkronisasi ke beban kerja guru (+2 JP).
2. Menyediakan **penyusun jadwal pelajaran mingguan bebas bentrok (*Schedule Conflict Solver*)**.
3. Menyediakan **pencatat kehadiran KBM guru harian dan ceklis perangkat ajar** yang otomatis mengisi data riil pada Modul Dokumen 16, 26, 31, dan 32.
4. Mendukung **impor/ekspor massal via spreadsheet Excel (`.xlsx`)** menggunakan engine client-side SheetJS tanpa ketergantungan server.

---

## 2. Batasan Ruang Lingkup (Scope Boundaries)

| Kategori | Fitur yang Diadopsi (IN-SCOPE) | Fitur yang Ditinggalkan (OUT-OF-SCOPE) |
|---|---|---|
| **Akademik & Rombel** | Master Rombel, Wali Kelas (+2 JP), Program Keahlian SMK/SMA. | Pendaftaran SPMB siswa baru (ranah Kesiswaan). |
| **Kurikulum & Mapel** | KKTP per mapel, Bank Capaian Pembelajaran (CP) & Tujuan Pembelajaran (TP). | Nilai K-13 Pengetahuan/Keterampilan terpisah (sudah usang). |
| **Penjadwalan** | Matriks slot jam Senin-Sabtu, Conflict Solver Guru/Ruang, Cetak jadwal per kelas & guru. | Penjadwalan ujian berbasis komputer/CBT. |
| **Presensi & KBM** | Jurnal KBM harian guru, status kehadiran guru (Hadir, Izin, Sakit, Tugas), Ceklis perangkat ajar. | Presensi siswa dengan barcode/RFID gerbang masuk (ranah Kesiswaan/TU). |
| **Pengguna & Akses** | Single-user Waka Kurikulum (default) & Opsi Multi-role (Waka + Guru Piket). | Portal akun individual siswa & modul tagihan SPP/keuangan (ranah Bendahara). |

---

## 3. Rencana Fase Implementasi (4-Phase Implementation Plan)

```mermaid
gantt
    title Roadmap Pengembangan WAKAKUR-GEN v2.0
    dateFormat  YYYY-MM-DD
    section Fase 1: Rombel & Excel
    Master Rombel & Auto-Wali Kelas (+2 JP)    :active, f1_1, 2026-11-01, 5d
    KKTP & Bank Capaian Pembelajaran          :active, f1_2, after f1_1, 4d
    Parser & Exporter Excel (.xlsx SheetJS)   :active, f1_3, after f1_2, 5d
    section Fase 2: Penjadwalan
    Matriks Slot Jadwal Pelajaran Mingguan    :f2_1, after f1_3, 6d
    Mesin Deteksi Bentrok (Conflict Solver)   :f2_2, after f2_1, 5d
    Binding Jadwal ke Modul 07 (.docx/pdf)    :f2_3, after f2_2, 4d
    section Fase 3: Monitoring & Nilai
    Jurnal KBM Harian & Kehadiran Guru        :f3_1, after f2_3, 5d
    Ceklis Administrasi Guru & Binding M26/32 :f3_2, after f3_1, 4d
    Rekap Leger Nilai & Binding M21/22/23     :f3_3, after f3_2, 5d
    section Fase 4: Kiosk & Sync
    Mode Monitor TV Lobi (Live Kiosk Display) :f4_1, after f3_3, 4d
    Opsi Sinkronisasi Cloud (Neon/Postgres)   :f4_2, after f4_1, 6d
```

---

### Fase 1: Master Rombel, Wali Kelas, KKTP, & Engine Excel (Quick Wins)
* **Tujuan:** Memperkaya data master tanpa mengubah struktur dokumen inti yang sudah berjalan.
* **Rincian Tugas:**
  1. **Tabel Rombel & Jurusan:**
     * Tambah form/tabel Rombongan Belajar (Nama Rombel, Tingkat, Pilihan Program Keahlian SMK/SMA, Wali Kelas).
     * Buat event reaktif: saat guru dipilih sebagai wali kelas di suatu rombel, tabel Guru otomatis menambahkan `Wali Kelas (2 JP)` dan memperbarui meter 24-40 JP.
  2. **Field KKTP & Ringkasan CP pada Struktur Kurikulum:**
     * Perbarui tabel Struktur Kurikulum dengan input KKTP (angka) dan ringkasan CP untuk narasi rapor.
  3. **Integrasi SheetJS (`assets/xlsx.mini.min.js`):**
     * Sediakan tombol "Download Template Excel" untuk data Guru, Rombel, dan Mapel.
     * Buat fungsi parser drop/upload file `.xlsx` langsung ke state aplikasi secara offline.
* **Kriteria Keberhasilan (Acceptance Criteria):**
  * Pengguna dapat mengimpor 30 data guru dari file Excel dalam 1 klik.
  * Menetapkan 3 wali kelas langsung menambah jam pada 3 guru terkait dan terverifikasi pada Modul 08 dan Modul 11.

---

### Fase 2: Matriks Jadwal Pelajaran Mingguan & Mesin Pendeteksi Bentrok
* **Tujuan:** Menyelesaikan salah satu pekerjaan tersulit Waka Kurikulum yaitu menyusun jadwal pelajaran bebas bentrok.
* **Rincian Tugas:**
  1. **UI Matriks Jadwal Pelajaran:**
     * Tampilan grid waktu: Hari (Senin - Jumat/Sabtu) x Jam Pelajaran (Jam ke-1 s.d. 10).
     * Filter pemilihan jadwal per Rombel/Kelas dan jadwal per Guru.
     * Dropdown cepat pemilihan mapel dan guru pengajar pada setiap slot.
  2. **Algoritma Schedule Conflict Solver:**
     * Validasi real-time saat slot dipilih: cek apakah guru tersebut sudah mengajar di kelas lain pada hari dan jam yang sama.
     * Tampilkan peringatan visual merah (*Collision Warning*) jika bentrok terjadi.
     * Counter pencocokan alokasi jam: apakah total jam mapel yang dijadwalkan sudah sesuai dengan struktur kurikulum mingguan (misal Bahasa Indonesia 6 JP).
  3. **Data Binding ke Modul 07:**
     * Matriks jadwal yang tersusun otomatis dirender rapi ke dalam tabel **Modul 07 (Jadwal Pelajaran Mingguan)** pada file `.docx` dan PDF.
* **Kriteria Keberhasilan (Acceptance Criteria):**
  * Bentrok jadwal terdeteksi seketika sebelum dokumen dicetak.
  * Tabel jadwal pada Modul 07 terisi lengkap sesuai kelas yang dikonfigurasi.

---

### Fase 3: Monitoring KBM Harian, Ceklis Administrasi Guru, & Rekap Leger Nilai
* **Tujuan:** Mengisi instrumen monitoring pada Bagian 3 dokumen dengan data transaksi riil.
* **Rincian Tugas:**
  1. **Jurnal Monitoring KBM Harian Guru:**
     * Formulir cepat harian: tanggal KBM, rombel, guru, status kehadiran (*Hadir, Izin, Sakit, Tugas Dinas Luar*), dan materi ajar.
     * Penghitungan otomatis persentase kehadiran guru per semester.
     * Data langsung mengisi tabel pada **Modul 16 (Monitoring KBM)** dan **Modul 31 (Rekap Kehadiran Guru)**.
  2. **Ceklis Verifikasi Administrasi Guru:**
     * Tabel ceklis kesiapan perangkat ajar per guru (CP, ATP, Modul Ajar Deep Learning, KKTP, Buku Nilai).
     * Mengisi tabel pada **Modul 26 (Ceklis Verifikasi Perangkat)** dan **Modul 32 (Rekapitulasi Kesiapan)**.
  3. **Rekapitulasi Leger Nilai Sederhana:**
     * Tabel rekap capaian nilai formatif, STS, dan SAS per rombel.
     * Status ketercapaian KKTP per siswa/kelas.
     * Mengisi data tabel pada **Modul 21 (Leger Hasil Belajar)** dan **Modul 22-23 (Kenaikan Kelas & Kelulusan)**.
* **Kriteria Keberhasilan (Acceptance Criteria):**
  * Modul 16, 21, 26, 31, dan 32 tidak lagi berupa tabel kosong, melainkan berisi data agregat aktual yang siap ditandatangani.

---

### Fase 4: Mode Kiosk TV Monitor KBM & Opsi Sinkronisasi Cloud
* **Tujuan:** Nilai tambah visual tinggi untuk presentasi/display lobi sekolah dan opsi kolaborasi multi-user.
* **Rincian Tugas:**
  1. **Layar Kiosk KBM Lobi Sekolah:**
     * Halaman full-screen responsif untuk TV monitor lobi.
     * Menampilkan jam KBM yang sedang berlangsung, daftar kelas, nama guru, status kehadiran, dan running text pengumuman kurikulum.
  2. **Opsi Sinkronisasi Database (Cloud / LAN Server):**
     * Menambahkan opsi koneksi REST API / PostgreSQL (Neon / Supabase) untuk sekolah yang menginginkan guru piket menginput absensi dari meja piket sementara Waka memantau dari ruang kerjanya.
* **Kriteria Keberhasilan (Acceptance Criteria):**
  * Tampilan Kiosk dapat berjalan otomatis di layar monitor/TV tanpa intervensi mouse.

---

## 4. Manajemen Risiko & Mitigasi

| Risiko Potensial | Dampak | Strategi Mitigasi |
|---|---|---|
| **Aplikasi Menjadi Lambat karena Fitur Bertambah** | UX menurun, loading lambat. | Tetap gunakan *vanilla state* yang reaktif, hindari dependensi pihak ketiga yang berat, dan gunakan pagination/virtual scroll pada tabel data siswa/jadwal yang besar. |
| **Ukuran File Excel Sangat Besar Saat Diimpor** | Browser *freeze* atau crash memori. | Gunakan SheetJS versi *stream reader* dan validasi batasan baris maksimal (maks 500 guru / 2.000 siswa per sekolah). |
| **Data Hilang Saat Browser Dibersihkan (Clear Cache)** | Pengguna kehilangan konfigurasi jadwal/guru. | Tambahkan fitur peringatan auto-backup berkala ke file `.json` lokal dan tombol *"Unduh Cadangan Lengkap"* sebelum menutup tab. |
| **Kerusakan Format Tabel pada File Word (.docx)** | Hasil cetak tidak rapi saat dibuka di Microsoft Word lama. | Pertahankan aturan *Styling Manager* (lebar sel bertipe persentase, margin eksplisit, dan font fallback TNR/Arial). |

---

## 5. Matriks Verifikasi & Pengujian

Sebelum rilis setiap fase, wajib dilakukan pengujian berikut:
1. **Verifikasi Sinkronisasi Wali Kelas:** Ganti wali kelas di Rombel VII-A dari Guru 1 ke Guru 2; pastikan total JP Guru 1 berkurang 2 JP dan Guru 2 bertambah 2 JP secara seketika.
2. **Verifikasi Conflict Solver:** Tempatkan Guru X pada Senin Jam Ke-1 di Kelas VII-A dan VII-B; pastikan badge merah muncul dan dokumen memberi tanda peringatan bentrok.
3. **Verifikasi Kualitas Cetak 36 Modul:** Buka hasil `.docx` di Microsoft Word 2016, Word 2021, dan Google Docs; pastikan tidak ada tabel yang terpotong margin atau layout yang melompat.
