# PRODUCT REQUIREMENTS DOCUMENT (PRD)
## Produk: WAKAKUR-GEN (Sistem Operasional Kurikulum & Generator Dokumen Administrasi Waka Kurikulum)
### Versi: 2.0 (Post-SIAKAD Comparative Analysis & Hybrid Architecture)

---

## 1. Ringkasan Eksekutif (Executive Summary)
Pekerjaan Wakil Kepala Sekolah Bidang Kurikulum (Waka Kurikulum) di Indonesia mencakup dua dimensi utama:
1. **Dimensi Perencanaan & Dokumen Formal (Semesteran/Tahunan):** Menyusun program tahunan, pembagian tugas mengajar, SK resmi, kaldik dan analisis minggu efektif, struktur jam, instrumen supervisi, hingga instrumen pemantauan dan evaluasi akhir (36 dokumen standar).
2. **Dimensi Operasional & Pengawasan Harian (Day-to-Day Execution):** Penempatan rombongan belajar (rombel), penugasan wali kelas, penyusunan jadwal pelajaran bebas bentrok, pemantauan keterlaksanaan KBM harian, verifikasi kelengkapan perangkat ajar guru, serta pengolahan ketuntasan nilai asesmen (Formatif, STS, SAS).

Berdasarkan analisis komparatif mendalam terhadap sistem operasional sekolah (studi kasus repo `ilzamafif/siakad`), **WAKAKUR-GEN v2.0** berevolusi dari sekadar *"Document Generator"* menjadi **"All-in-One Waka Kurikulum Workspace & Academic Operations System"**. 

Sistem ini memadukan kemudahan operasional harian sekolah dengan mesin generasi instan **1 paket komprehensif berisi 36 dokumen standar kurikulum** dalam waktu kurang dari 5 detik, 100% mematuhi **Kurikulum Merdeka**, **Pendekatan Deep Learning** (*Mindful, Meaningful, Joyful Learning*), dan standar naskah dinas pendidikan nasional.

---

## 2. Target Persona & Ruang Lingkup Sistem

### 2.1 Persona Utama: Pak Eko (Waka Kurikulum SMP/SMA/SMK)
* **Profil:** Guru senior dengan jam tatap muka plus tugas tambahan Waka Kurikulum (12 JP).
* **Tantangan:** 
  * Waktu sangat terbatas; harus mengurus dokumen akreditasi/dinas sekaligus mengawasi jadwal pelajaran dan kehadiran guru di kelas setiap hari.
  * Sering terjadi bentrok jadwal ruang/guru saat menyusun jadwal manual.
  * Kesulitan memvalidasi apakah seluruh guru sudah memenuhi syarat beban kerja 24-40 JP sesuai aturan sertifikasi.
* **Kebutuhan:** 
  * Platform tunggal berbasis *Single Source of Truth (SSOT)*: input rombel, guru, dan jadwal sekali saja, lalu seluruh matriks jam, jadwal supervisi, jurnal KBM, dan 36 dokumen Word/PDF langsung terbit otomatis.

### 2.2 Persona Sekunder: Tim Pengembang Kurikulum (TPK) & Guru Piket
* Membantu memvalidasi ceklis perangkat ajar (CP, ATP, Modul Ajar), mencatat status keterlaksanaan KBM harian, dan menyiapkan administrasi asesmen (STS/SAS).

### 2.3 Batasan Ruang Lingkup (Scope Demarcation)
* **Termasuk dalam Sistem (IN-SCOPE):**
  * Seluruh tupoksi akademik & kurikulum: profil sekolah, master rombel & paket keahlian, penugasan wali kelas, master guru & beban JP (24-40 JP), struktur kurikulum & KKTP, kalender akademik & MEP, penjadwalan pelajaran bebas bentrok, monitoring KBM & kehadiran harian guru, supervisi akademik Deep Learning, rekapitulasi leger nilai asesmen, display monitor jadwal harian, dan ekspor 36 modul dokumen kurikulum (.docx / .pdf).
* **Di Luar Sistem (OUT-OF-SCOPE - Mengacu pada analisis repo SIAKAD):**
  * Portal login individual siswa/wali murid untuk bayar SPP/keuangan (ranah Bendahara/TU).
  * Data kependudukan detail orang tua/KK (ranah Operator Dapodik).
  * Absensi sidik jari / RFID gerbang gerak cepat siswa (ranah Kesiswaan).

---

## 3. Fitur Utama & Spesifikasi Fungsional (Functional Requirements)

### FR-01: Wizard Master Data Satuan Pendidikan & Semester Aktif
* **F-01.1:** Input profil sekolah: Nama Sekolah, NPSN, Alamat, Jenjang (SD/SMP/SMA/SMK), Fase Kurikulum (Fase A s.d. Fase F).
* **F-01.2:** Pengaturan Tahun Pelajaran (default `2026/2027`) dan Semester Aktif (Ganjil / Genap) yang langsung mengondisikan perhitungan kalender dan jadwal KBM.
* **F-01.3:** Input data pejabat penandatangan:
  * Kepala Sekolah (Nama Lengkap, Gelar, NIP/NUPTK, Pangkat/Golongan).
  * Waka Kurikulum (Nama Lengkap, Gelar, NIP/NUPTK, Pangkat/Golongan).
  * Titimangsa dokumen (Kota/Kabupaten dan tanggal penetapan dokumen).

### FR-02: Manajemen Rombel, Program Keahlian, & Penugasan Wali Kelas *(Adaptasi SIAKAD)*
* **F-02.1:** CRUD Rombongan Belajar (Rombel) per tingkat (contoh: VII-A s.d. VII-F; atau X AKL 1, X DKV 2 untuk SMK).
* **F-02.2:** Dukungan Bidang / Program / Konsentrasi Keahlian (otomatis aktif jika jenjang dipilih SMA Peminatan atau SMK).
* **F-02.3:** Penugasan Wali Kelas per Rombel:
  * Saat seorang guru ditetapkan sebagai Wali Kelas, sistem secara **otomatis menambahkan Tugas Tambahan Wali Kelas (+2 JP)** ke guru bersangkutan di tabel beban kerja tanpa perlu input ulang.
* **F-02.4:** Rekapitulasi jumlah peserta didik per rombel (Laki-laki, Perempuan, Total) untuk keperluan analisis beban belajar peserta didik (Modul 10).

### FR-03: Manajemen Master Guru, Beban Mengajar & Validasi Sertifikasi (24-40 JP)
* **F-03.1:** Tabel Guru: Tambah, edit, hapus data guru (Nama, Gelar, NIP/NUPTK, Status Kepegawaian ASN/PPPK/GTT, Mapel Utama).
* **F-03.2:** Alokasi Beban Jam Tatap Muka per Rombel / Tingkat Kelas.
* **F-03.3:** Penugasan Tugas Tambahan dengan auto-ekuivalensi jam resmi Kemendikbudristek:
  * Waka Kurikulum / Kesiswaan / Sarpras / Humas: 12 JP.
  * Wali Kelas: 2 JP.
  * Kepala Laboratorium: 2 JP.
  * Kepala Perpustakaan: 2 JP.
  * Pembina OSIS / Ekstrakurikuler: 2 JP.
  * Guru Piket: 1 JP.
* **F-03.4:** Indikator Validasi Beban Kerja Real-Time: Meter indikator visual (Hijau: 24-40 JP terpenuhi; Merah: Kurang dari 24 JP; Kuning: Melebihi 40 JP).
* **F-03.5:** Fitur Mass Import / Export Template Excel (`.xlsx` via SheetJS client-side).

### FR-04: Konfigurasi Struktur Kurikulum, KKTP & Bank Capaian Pembelajaran *(Modernisasi SIAKAD)*
* **F-04.1:** Alokasi Jam Intrakurikuler, Kokurikuler (P5 / Karakter Kebangsaan), dan Muatan Lokal.
* **F-04.2:** Standar Kriteria Ketercapaian Tujuan Pembelajaran (KKTP) per Mata Pelajaran (menggantikan konsep KKM K-13).
* **F-04.3:** Bank Capaian Pembelajaran (CP) dan Tujuan Pembelajaran (TP) per Mapel untuk keperluan narasi perangkat ajar dan deskripsi rapor.
* **F-04.4:** Penyesuaian durasi jam pelajaran (SMP: 40 menit/JP; SMA/SMK: 45 menit/JP; SD: 35 menit/JP).

### FR-05: Mesin Kalkulator Kalender Akademik & Hari Efektif
* **F-05.1:** Input kalender Semester I (Juli - Desember) dan Semester II (Januari - Juni).
* **F-05.2:** Auto-Calculator Minggu Efektif Pembelajaran (MEP) dan Total Jam Tatap Muka Efektif per mata pelajaran setelah dikurangi minggu non-efektif (MPLS, STS, SAS, SAT, libur hari besar, libur semester).

### FR-06: Penyusunan Jadwal Pelajaran & Schedule Conflict Solver *(Adaptasi SIAKAD)*
* **F-06.1:** Matriks penempatan jadwal pelajaran harian (Senin s.d. Jumat/Sabtu, Jam ke-1 s.d. ke-10).
* **F-06.2:** Mesin Pendeteksi Bentrok (*Conflict Solver*):
  * Memperingatkan secara visual jika 1 guru dijadwalkan di 2 kelas berbeda pada hari dan jam yang sama.
  * Menghitung sinkronisasi apakah total jam di jadwal cocok dengan beban JP di SK pembagian tugas.
* **F-06.3:** Dua model tampilan jadwal: Tampilan Jadwal per Rombel/Kelas dan Tampilan Jadwal per Guru.

### FR-07: Monitoring KBM Harian Guru & Ceklis Perangkat Ajar *(Adaptasi SIAKAD)*
* **F-07.1:** Pencatatan status harian guru saat jam KBM berlangsung (*Hadir, Izin, Sakit, Tugas Dinas Luar*) oleh Waka Kurikulum atau Guru Piket.
* **F-07.2:** Ceklis Verifikasi Kesiapan Perangkat Ajar Guru (CP/ATP, Modul Ajar Deep Learning, KKTP, Bahan Asesmen, Jurnal KBM).
* **F-07.3:** Data monitoring ini secara otomatis mengisi data riil pada **Modul 16, 26, 31, dan 32** pada naskah dokumen resmi.

### FR-08: Generator Jadwal Supervisi Akademik Berbasis Deep Learning
* **F-08.1:** Distribusi otomatis jadwal observasi kelas guru (Semester I di Sep-Okt, Semester II di Feb-Mar).
* **F-08.2:** Pemetaan fokus pendampingan berbasis pilar Deep Learning (*Mindful, Meaningful, Joyful Learning*).
* **F-08.3:** Penetapan supervisor (Kepala Sekolah, Waka Kurikulum, atau Guru Senior).

### FR-09: Rekapitulasi Leger Asesmen (Formatif, STS, SAS) & Ketuntasan *(Modernisasi SIAKAD)*
* **F-09.1:** Rekap nilai rata-rata asesmen formatif, sumatif tengah semester (STS), dan sumatif akhir semester (SAS/SAT).
* **F-09.2:** Evaluasi ketuntasan KKTP per kelas untuk mendukung rapat kenaikan kelas (Modul 22) dan kelulusan (Modul 23).

### FR-10: Mode Monitor Display KBM Hari Ini / Kiosk View *(Adaptasi SIAKAD)*
* **F-10.1:** Layar penuh (*Full-Screen Kiosk Display*) yang menampilkan jadwal pelajaran yang sedang berlangsung hari ini, nama guru pengajar, kelas, indikator status kehadiran, dan pengumuman kurikulum sekolah.

### FR-11: Engine Generator Dokumen & Rendering 36 Modul Lengkap
* **F-11.1:** Merender secara presisi ke dalam **36 Modul Dokumen Kurikulum** terstandar Permendikbudristek.
* **F-11.2:** Dua mode ekspor utama:
  1. **Full Bundle (.docx):** 36 dokumen digabung menjadi 1 buku perangkat utuh dengan cover resmi, kata pengantar, daftar isi, tabel terformat rapi, dan lembar penetapan.
  2. **Cetak Naskah Dinas (.pdf):** Format A4 dengan margin 4-3-3-3 cm dan tipografi Times New Roman/Arial standar kedinasan.
* **F-11.3:** Ekspor Excel (.xlsx) untuk tabel master data (daftar guru, rombel, jadwal, dan leger nilai).

---

## 4. Persyaratan Non-Fungsional (Non-Functional Requirements)

| Kategori | Spesifikasi Teknis |
|---|---|
| **Arsitektur & Privacy** | **Local-First & Client-Side**. Data sekolah dan guru tersimpan di peramban pengguna (`localStorage` / `IndexedDB`). Tidak ada pengiriman data guru/siswa ke server pihak ketiga tanpa izin. |
| **Kompatibilitas Dokumen** | Output `.docx` wajib 100% kompatibel dibuka dan diedit di Microsoft Word 2013 s.d. 2024, Microsoft 365, Google Docs, dan LibreOffice Writer tanpa tabel terpotong. |
| **Performa Kompilasi** | Waktu kompilasi dan pembuatan naskah 36 dokumen lengkap harus selesai dalam waktu kurang dari 5 detik. |
| **Kepatuhan Desain (Anti-Slop)** | Mematuhi standar institusional naskah dinas: tanpa gradien ungu norak, tanpa emoji di menu resmi, ikon vektor SVG standar, tipografi tajam, dan navigasi sidebar mandiri (*independent scroll*). |
| **Kemudahan Pengoperasian** | Dapat dijalankan 100% offline langsung dari peramban (Chrome, Edge, Firefox) atau dipaketkan ke desktop executable (.exe). |

---

## 5. Rencana Rilis & Roadmap

```mermaid
flowchart LR
    F1["Fase 1: Inti Dokumen (Selesai)<br/>• 36 Modul Generator<br/>• Profil & Guru 24-40 JP<br/>• Kaldik & MEP<br/>• Ekspor .DOCX & PDF"] --> F2["Fase 2: Adaptasi Rombel & Jadwal (Q1)<br/>• Master Rombel & Jurusan<br/>• Auto Wali Kelas (+2 JP)<br/>• Matriks Jadwal Pelajaran<br/>• Conflict Solver Engine<br/>• Import/Export Excel (.xlsx)"]
    F2 --> F3["Fase 3: Monitoring KBM & Nilai (Q2)<br/>• Jurnal Kehadiran Guru Harian<br/>• Ceklis Perangkat Guru<br/>• Leger Ketuntasan KKTP<br/>• Data Binding ke Modul 16, 21, 26, 31"]
    F3 --> F4["Fase 4: Live Kiosk & Multi-User (Q3)<br/>• Display Monitor TV KBM Lobi<br/>• Opsional Cloud Sync (Neon/PostgreSQL)<br/>• Multi-Role Waka & Guru Piket"]
```

* **Fase 1 (MVP - Telah Terimplementasi):**
  * Wizard Identitas, Guru 24-40 JP, Struktur Kurikulum, Kaldik, dan Supervisi.
  * Generator 36 Dokumen `.docx` murni dan Cetak PDF standar dinas.
* **Fase 2 (Rombel, Penjadwalan & Excel Engine - Prioritas Terdekat):**
  * Manajemen Rombel & Program Keahlian dengan auto-ekuivalensi wali kelas 2 JP.
  * Matriks jadwal pelajaran mingguan dengan pendeteksi bentrok (*Conflict Solver*).
  * Parser template Excel (`.xlsx`) via SheetJS client-side.
* **Fase 3 (Monitoring KBM & Rekap Leger Nilai):**
  * Pencatatan kehadiran harian guru dan verifikasi perangkat ajar.
  * Rekapitulasi nilai formatif, STS, dan SAS berbasis KKTP.
  * Pengikatan otomatis ke Modul Dokumen 16, 21, 26, 31, dan 32.
* **Fase 4 (Kiosk View & Ekosistem Lanjutan):**
  * Layar penuh Live Monitor KBM untuk layar TV lobi sekolah.
  * Opsi sinkronisasi database cloud/server lokal bagi sekolah yang membutuhkan kolaborasi multi-user.
