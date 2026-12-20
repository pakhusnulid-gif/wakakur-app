# PETA PRODUK & ARSITEKTUR INFORMASI: WAKAKUR-GEN
> **Sistem Generator & Manajemen Administrasi Waka Kurikulum Otomatis Berbasis Kurikulum Merdeka & Deep Learning**

---

## 1. Executive Concept & Vision
**WAKAKUR-GEN** adalah platform aplikasi (Web/Desktop) yang dirancang khusus untuk membebaskan Wakil Kepala Sekolah Bidang Kurikulum (Waka Kurikulum) dari beban administrasi dokumen repetitif. 

Sistem ini menggunakan paradigma **"Single Source of Truth (SSOT)"**: pengguna hanya menginput Master Data sekolah, guru, mata pelajaran, dan kalender pendidikan satu kali, lalu sistem secara otomatis mengkalkulasi jam belajar, menyusun matriks pembagian tugas, memetakan supervisi, dan mengompilasi menjadi **36 Dokumen Standar Administrasi Kurikulum** siap pakai dalam format `.docx` (Word yang dapat diedit) dan `.pdf` (siap cetak).

---

## 2. Peta Perjalanan Pengguna (User Journey Map)

```mermaid
flowchart TD
    A[Mulai: Buka WAKAKUR-GEN] --> B[Langkah 1: Setup Identitas Sekolah & Pejabat]
    B --> C[Langkah 2: Input Master Guru & Rombongan Belajar]
    C --> D[Langkah 3: Konfigurasi Kurikulum & Struktur Alokasi JP]
    D --> E[Langkah 4: Kalender Pendidikan & Hitung Minggu Efektif Otomatis]
    E --> F[Langkah 5: Matriks Pembagian Tugas & Ekuivalensi Beban Kerja]
    F --> G[Langkah 6: Matriks Jadwal Supervisi & Kalender Kegiatan]
    G --> H[Live Preview Dokumen & Validasi Data]
    H --> I{Pilih Model Ekspor}
    I -->|Paket Penuh| J[Download 1 Bundel Lengkap: 36 Dokumen .DOCX / .PDF]
    I -->|Modular / Satuan| K[Download Dokumen Tertentu misal SK Tugas, Program Kerja, Jadwal Supervisi]
```

---

## 3. Arsitektur Informasi Dokumen (Information Architecture: 36 Modul)

Dokumen paket terbagi menjadi 3 Bagian Besar dengan total 36 Modul Terstruktur:

```
WAKAKUR-GEN (36 Modul Dokumen)
│
├── BAGIAN 1: PERENCANAAN AKADEMIK & STRUKTUR KURIKULUM (11 Modul)
│   ├── 01. Program Kerja Tahunan Waka Kurikulum
│   ├── 02. Rencana Kerja Tahunan (Bulan ke Bulan)
│   ├── 03. Rencana Kerja Semester (Semester I & II)
│   ├── 04. Kalender Pendidikan Satuan Pendidikan
│   ├── 05. Analisis Kalender & Jam Efektif (Kalkulator Otomatis)
│   ├── 06. Jadwal Kegiatan Akademik Sekolah (Rutin & Tahunan)
│   ├── 07. Jadwal Pelajaran Mingguan Hakiki
│   ├── 08. SK & Matriks Pembagian Tugas Mengajar Guru
│   ├── 09. Struktur Kurikulum Satuan Pendidikan (Intra + P5/Koku + Mulok)
│   ├── 10. Pengaturan Beban Belajar Peserta Didik
│   └── 11. Pengaturan Beban Kerja & Ekuivalensi Guru (24-40 JP)
│
├── BAGIAN 2: PROGRAM AKADEMIK, SUPERVISI & PENGEMBANGAN MUTU (13 Modul)
│   ├── 12. Program Pembelajaran Berbasis Deep Learning (Mindful, Meaningful, Joyful)
│   ├── 13. Program Asesmen & Evaluasi Pembelajaran (Formatif, Sumatif, KKTP)
│   ├── 14. Program Remedial dan Pengayaan
│   ├── 15. Program & Jadwal Supervisi Akademik (Bersama Kepala Sekolah)
│   ├── 16. Program Monitoring Pelaksanaan Pembelajaran Harian & Mingguan
│   ├── 17. Program Pengembangan Kompetensi Guru (IHT, PMM, Pelatihan)
│   ├── 18. Program Komunitas Belajar (Kombel / MGMP Sekolah)
│   ├── 19. Program Rapat Koordinasi Kurikulum (Bulanan & Insidental)
│   ├── 20. Program Persiapan Asesmen / Ujian Sekolah (STS, SAS, SAT, Kelulusan)
│   ├── 21. Program Pengolahan Nilai & Leger Hasil Belajar
│   ├── 22. Program & Kriteria Kenaikan Kelas (Fase D/E/F)
│   ├── 23. Program & Kriteria Kelulusan Akhir Jenjang
│   └── 24. Program Pembagian Rapor & Refleksi Wali Murid
│
└── BAGIAN 3: INSTRUMEN MONITORING, SUPERVISI & FORMAT LAPORAN (12 Modul)
    ├── 25. Standar Daftar Administrasi Perangkat Ajar Guru
    ├── 26. Ceklis Monitoring Kelengkapan Administrasi Guru (Format Siap Nilai)
    ├── 27. Instrumen Monitoring Pembelajaran Kelas Berbasis Deep Learning
    ├── 28. Instrumen Supervisi Akademik (Perencanaan, Pelaksanaan, Refleksi)
    ├── 29. Instrumen Evaluasi Keterlaksanaan Kurikulum
    ├── 30. Format Tindak Lanjut Hasil Supervisi (Coaching & Mentoring)
    ├── 31. Format Rekapitulasi Kehadiran & Jam Mengajar Guru
    ├── 32. Format Rekapitulasi Kesiapan Perangkat Ajar Guru
    ├── 33. Format Laporan Pelaksanaan Program Kurikulum
    ├── 34. Format Evaluasi Capaian Program Kerja
    ├── 35. Format Kerangka Laporan Akhir Tahun Waka Kurikulum
    └── 36. Rencana Tindak Lanjut (RTL), Rekomendasi, & Lembar Pengesahan Resmi
```

---

## 4. Matriks Dependensi Data (Data Dependency Map)

Menjelaskan hubungan antara data master yang diinput sekali dengan dokumen-dokumen yang dihasilkan:

| Data Master Input | Modul Dokumen Yang Terisi Otomatis |
|---|---|
| **Identitas Sekolah & Pejabat** (Nama Sekolah, NPSN, Kota/Kab, Nama/NIP Kepala Sekolah, Nama/NIP Waka Kurikulum, Titimangsa) | Terdistribusi ke seluruh 36 dokumen, cover, kop surat, header, footer, dan lembar pengesahan. |
| **Data Guru & Tugas Tambahan** (Nama, NIP, Golongan, Status ASN/GTT, Mapel, Tugas Tambahan Wali Kelas/Kepala Lab/Piket) | Dokumen 08 (Pembagian Tugas), Dokumen 11 (Beban Kerja 24-40 JP), Dokumen 15 (Supervisi), Dokumen 26, 30, 31, 32. |
| **Struktur Kurikulum & Jenjang** (Kelas VII-IX / Fase D, Alokasi JP Intra, Kokurikuler/P5, Mulok Daerah) | Dokumen 07 (Jadwal Pelajaran), Dokumen 09 (Struktur Kurikulum), Dokumen 10 (Beban Belajar), Dokumen 12 (Deep Learning). |
| **Kalender Pendidikan Daerah** (Awal TP, Rentang Bulan, Hari Libur Nasional, Libur Puasa/Hari Raya, Hari Efektif) | Dokumen 02 (RKT), Dokumen 03 (Rencana Semester), Dokumen 04 (Kaldik), Dokumen 05 (Analisis Minggu Efektif), Dokumen 06 (Agenda Rutin). |
| **Konfigurasi Pendekatan Belajar** (Mindful, Meaningful, Joyful, Pola Asesmen, Batas KKTP) | Dokumen 01 (Program Kerja), Dokumen 12 (Pedagogi), Dokumen 13 (Asesmen), Dokumen 14 (Remedial), Dokumen 27 & 28 (Supervisi). |

---

## 5. Fitur Utama & Value Proposition
1. **Zero Redundancy Data Entry:** Ganti nama kepala sekolah atau guru di satu kolom, semua tabel dalam 36 dokumen langsung berubah seketika.
2. **Auto-Calculating Academic Engine:** Menghitung otomatis minggu efektif per semester, jam tatap muka efektif per mapel, ekuivalensi beban kerja (minimal 24 JP), hingga rasio keterlaksanaan KBM.
3. **Format Kurikulum Merdeka Terkini & Deep Learning:** Dilengkapi narasi pedagogi terkini (*Mindful, Meaningful, Joyful Learning*) sesuai standar kebijakan Kemendikbudristek.
4. **Editable Output Guarantee:** Format output utama adalah file `.docx` dengan *table styling* rapi dan margin standar instansi pendidikan, sehingga sekolah tetap bisa menambahkan logo resmi atau catatan khusus kapan saja.

