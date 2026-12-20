# WIREFRAMES & DESAIN ANTARMUKA: WAKAKUR-GEN
## Versi: 2.0 (All-in-One Kurikulum Workspace & Document Engine)

Dokumen ini memvisualisasikan arsitektur antarmuka pengguna (UI/UX) untuk aplikasi **WAKAKUR-GEN v2.0** yang menggabungkan kemudahan manajemen operasional harian sekolah (adaptasi fitur terbaik repo `ilzamafif/siakad`) dengan mesin otomatisasi 36 modul dokumen Kurikulum Merdeka.

---

## 1. Navigasi & Struktur Layar Aplikasi

```
+-------------------------------------------------------------------------------------------------------+
|  [W] WAKAKUR-GEN v2.0  |  SMP Nusantara - TP 2026/2027 (Fase D)             [ Live TV Kiosk ] [ Export ]|
+-------------------------------------------------------------------------------------------------------+
|  BILAH SISI (SIDEBAR MANDIRI - OVERFLOW-Y AUTO)  |  AREA KERJA KONTEN UTAMA (INDEPENDENT SCROLL)      |
|                                                  |                                                    |
|  [ RINGKASAN ]                                   |  [Header Kontekstual & Indikator Status]           |
|  • Dashboard & Status Beban Guru                 |  ------------------------------------------------  |
|  • Monitor KBM Hari Ini (Live)                   |                                                    |
|                                                  |                                                    |
|  [ MASTER DATA (SSOT) ]                          |                                                    |
|  1. Profil Satuan Pendidikan & Pejabat           |                                                    |
|  2. Rombel, Jurusan & Wali Kelas (+2 JP)         |                                                    |
|  3. Guru & Validasi Beban Kerja (24-40 JP)       |                                                    |
|  4. Struktur Kurikulum, KKTP & Bank CP           |                                                    |
|  5. Kalender Pendidikan & Kalkulator MEP         |                                                    |
|                                                  |                                                    |
|  [ OPERASIONAL & MONITORING ]                    |                                                    |
|  6. Matriks Jadwal Pelajaran & Cek Bentrok       |                                                    |
|  7. Monitoring Kehadiran Guru & Jurnal KBM       |                                                    |
|  8. Supervisi Akademik & Ceklis Perangkat        |                                                    |
|  9. Rekap Leger Nilai & Ketuntasan KKTP          |                                                    |
|                                                  |                                                    |
|  [ NASKAH RESMI ]                                |                                                    |
|  • Jelajah 36 Modul Kurikulum Lengkap            |                                                    |
|  • Pratinjau Naskah Cetak (A4 Dinas)             |                                                    |
|  • Pusat Ekspor (Word .DOCX, PDF, Excel .XLSX)   |                                                    |
+--------------------------------------------------+----------------------------------------------------+
```

---

## 2. Layar Dashboard & Status Kurikulum Terpadu

```
+-------------------------------------------------------------------------------------------------------+
|  WAKAKUR-GEN  |  Dashboard & Ringkasan Status                              [+ Tahun Ajaran Baru]      |
+-------------------------------------------------------------------------------------------------------+
|                                                                                                       |
|  +-------------------------------------------------------------------------------------------------+  |
|  |  STATUS PERANGKAT KERJA WAKA KURIKULUM - TP 2026/2027 (SEMESTER 1 - GANJIL)                     |  |
|  |  Satuan Pendidikan: SMP Nusantara | Kurikulum Merdeka Fase D + Pendekatan Deep Learning         |  |
|  +-------------------------------------------------------------------------------------------------+  |
|                                                                                                       |
|  +----------------------+ +----------------------+ +----------------------+ +----------------------+  |
|  | KELENGKAPAN NASKAH   | | BEBAN GURU (24-40 JP)| | ROMBEL & WALI KELAS  | | JADWAL PELAJARAN     |  |
|  |      [ 36 / 36 ]     | |     [ 11 / 11 ]      | |      [ 9 KELAS ]     | |    [ BEBAS BENTROK ] |  |
|  |  100% Siap Diterbitkan| |  Semua Tuntas SKTP   | |  9 Wali Kelas Aktif  | |  39 JP Terdistribusi |  |
|  +----------------------+ +----------------------+ +----------------------+ +----------------------+  |
|                                                                                                       |
|  AKSI CEPAT:                                                                                          |
|  [ 📄 Download Paket Lengkap (36 Dokumen .DOCX) ]      [ 📥 Impor Master Data (Excel .XLSX) ]         |
|  [ 🖨️ Cetak Naskah Dinas PDF Standar A4 ]             [ 📺 Buka Layar Kiosk KBM Lobi ]               |
|                                                                                                       |
|  STATUS KETERLAKSANAAN KBM HARI INI (SENIN, 13 JULI 2026):                                            |
|  • Total Jam Berjalan Hari Ini: 8 Jam Pelajaran                                                       |
|  • Kehadiran Guru: 9 Hadir | 1 Izin Dinas Luar (Guru Pengganti Siap) | 0 Tanpa Keterangan             |
+-------------------------------------------------------------------------------------------------------+
```

---

## 3. Layar Manajemen Rombel, Program Keahlian, & Wali Kelas *(Adaptasi SIAKAD)*

```
+-------------------------------------------------------------------------------------------------------+
|  2. MANAJEMEN ROMBEL, PROGRAM KEAHLIAN & WALI KELAS                     [ + Tambah ] [ Impor Excel ]  |
+-------------------------------------------------------------------------------------------------------+
|                                                                                                       |
|  Info: Menetapkan guru sebagai Wali Kelas otomatis menambahkan beban ekuivalensi +2 JP pada tabel guru|
|                                                                                                       |
|  +----+------------+---------+--------------------+-------------------------+-------+-------+-------+ |
|  | No | Nama Kelas | Tingkat | Program Keahlian   | Wali Kelas (Guru)       | Jml L | Jml P | Total | |
|  +----+------------+---------+--------------------+-------------------------+-------+-------+-------+ |
|  | 1  | VII-A      | VII     | Umum (Fase D)      | [ Eko Puji, S.Pd.    v] | 16    | 16    | 32    | |
|  | 2  | VII-B      | VII     | Umum (Fase D)      | [ Siti Aminah, M.Pd. v] | 15    | 17    | 32    | |
|  | 3  | VII-C      | VII     | Umum (Fase D)      | [ Hendra, S.Pd.      v] | 16    | 15    | 31    | |
|  | 4  | VIII-A     | VIII    | Umum (Fase D)      | [ Ahmad Dahlan, S.Pd v] | 17    | 15    | 32    | |
|  | 5  | VIII-B     | VIII    | Umum (Fase D)      | [ Sri Rahayu, S.Pd.  v] | 14    | 18    | 32    | |
|  | 6  | IX-A       | IX      | Umum (Fase D)      | [ Bambang, S.Pd.     v] | 16    | 16    | 32    | |
|  +----+------------+---------+--------------------+-------------------------+-------+-------+-------+ |
|       | TOTAL PESERTA DIDIK                       |                         | 94    | 97    | 191   | |
|                                                                                                       |
|  [ <- Kembali ke Profil Sekolah ]                                    [ Lanjut ke Master Guru -> ]     |
+-------------------------------------------------------------------------------------------------------+
```

---

## 4. Layar Master Guru & Validasi Beban Mengajar (24-40 JP)

```
+-------------------------------------------------------------------------------------------------------+
|  3. TENAGA PENDIDIK & VALIDASI BEBAN MENGAJAR (24-40 JP)                [ + Tambah ] [ Impor Excel ]  |
+-------------------------------------------------------------------------------------------------------+
|                                                                                                       |
|  TABEL BEBAN KERJA & EKUIVALENSI:                                                                     |
|  +----+----------------------+--------------+-----+-----+-----+-------------------+-------+---------+ |
|  | No | Nama Guru & NIP      | Mapel Utama  | VII | VIII| IX  | Tugas Tambahan    | Total | Status  | |
|  +----+----------------------+--------------+-----+-----+-----+-------------------+-------+---------+ |
|  | 1  | Eko Puji, S.Pd.      | B. Indonesia | 6   | 6   | 6   | Waka Kurik. (12)  | 30 JP | [PAS OK]| |
|  | 2  | Ahmad Dahlan, S.Pd.  | PAI & BP     | 6   | 6   | 6   | Ka. Lab IPA (2)   | 20 JP | [!KURANG| |
|  |    |                      |              |     |     |     | Wali Kls VIII-A(2)| 22 JP | [!KURANG| |
|  |    |                      |              |     |     |     | Pembina OSIS (2)  | 24 JP | [PAS OK]| |
|  | 3  | Siti Aminah, M.Pd.   | Matematika   | 5   | 5   | 5   | Wali Kls VII-B (2)| 17 JP | [!KURANG| |
|  +----+----------------------+--------------+-----+-----+-----+-------------------+-------+---------+ |
|                                                                                                       |
|  VALIDATOR REGULASI SERTIFIKASI GURU (Permendikbudristek):                                            |
|  • Syarat beban kerja guru sertifikasi: minimal 24 JP s.d. maksimal 40 JP per minggu.                 |
|  • Tugas Wali Kelas terisi otomatis dari menu Rombel (+2 JP).                                        |
|                                                                                                       |
|  [ <- Kembali ke Rombel ]                                      [ Lanjut ke Struktur Kurikulum -> ]    |
+-------------------------------------------------------------------------------------------------------+
```

---

## 5. Layar Struktur Kurikulum, KKTP & Bank Capaian Pembelajaran *(Modernisasi SIAKAD)*

```
+-------------------------------------------------------------------------------------------------------+
|  4. STRUKTUR KURIKULUM, KKTP & BANK CAPAIAN PEMBELAJARAN (CP)               [ Gunakan Preset v]       |
+-------------------------------------------------------------------------------------------------------+
|                                                                                                       |
|  +----+-------+------------------------------------+-------+------+-------+------+------------------+ |
|  | No | Kode  | Mata Pelajaran                     | Intra | Koku | Total | KKTP | Ringkasan CP/TP  | |
|  +----+-------+------------------------------------+-------+------+-------+------+------------------+ |
|  | 1  | MP-01 | Pendidikan Agama & Budi Pekerti    | 2 JP  | 1 JP | 3 JP  | [75] | Memahami Al-Qur' | |
|  | 2  | MP-02 | Pendidikan Pancasila               | 2 JP  | 1 JP | 3 JP  | [75] | Penerapan nilai  | |
|  | 3  | MP-03 | Bahasa Indonesia                   | 5 JP  | 1 JP | 6 JP  | [75] | Menulis teks info| |
|  | 4  | MP-04 | Matematika                         | 4 JP  | 1 JP | 5 JP  | [72] | Bilangan rasional| |
|  | 5  | MP-05 | Ilmu Pengetahuan Alam (IPA)        | 4 JP  | 1 JP | 5 JP  | [72] | Sel & mikroskopis| |
|  +----+-------+------------------------------------+-------+------+-------+------+------------------+ |
|       | TOTAL ALOKASI PER MINGGU                   | 31 JP | 8 JP | 39 JP |      |                  | |
|                                                                                                       |
|  [ <- Kembali ke Data Guru ]                                   [ Lanjut ke Kalender Akademik -> ]     |
+-------------------------------------------------------------------------------------------------------+
```

---

## 6. Layar Matriks Penjadwalan Pelajaran & Deteksi Bentrok *(Adaptasi SIAKAD)*

```
+-------------------------------------------------------------------------------------------------------+
|  6. MATRIKS JADWAL PELAJARAN MINGGUAN                         [ Pilih Kelas: VII-A v] [ + Slot KBM ]  |
+-------------------------------------------------------------------------------------------------------+
|                                                                                                       |
|  STATUS SISTEM PENJADWALAN:                                                                           |
|  [ v ] TOTAL JP TERJADWAL: 39 / 39 JP (Lengkap)                                                       |
|  [ v ] STATUS KONFLIK GURU: 0 Bentrok Terdeteksi (Valid)                                              |
|                                                                                                       |
|  MATRIKS KELAS VII-A:                                                                                 |
|  +-----+---------------+-------------------------------+---------------------+----------------------+ |
|  | Jam | Waktu         | SENIN                         | SELASA              | RABU                 | |
|  +-----+---------------+-------------------------------+---------------------+----------------------+ |
|  | 0   | 07:00 - 07:40 | [ UPACARA BENDERA           ] | [ LITERASI/MINDFUL] | [ PEMBIASAAN PAGI  ] | |
|  | 1   | 07:40 - 08:20 | B. Indonesia (Eko Puji, S.Pd) | IPA (Hendra, S.Pd)  | Matematika (Siti A.) | |
|  | 2   | 08:20 - 09:00 | B. Indonesia (Eko Puji, S.Pd) | IPA (Hendra, S.Pd)  | Matematika (Siti A.) | |
|  | 3   | 09:00 - 09:40 | PAI & BP (Ahmad Dahlan)       | IPS (Bambang, S.Pd) | Bahasa Inggris       | |
|  | -   | 09:40 - 10:00 | [ ISTIRAHAT I               ] | [ ISTIRAHAT I     ] | [ ISTIRAHAT I      ] | |
|  | 4   | 10:00 - 10:40 | PAI & BP (Ahmad Dahlan)       | IPS (Bambang, S.Pd) | Bahasa Inggris       | |
|  +-----+---------------+-------------------------------+---------------------+----------------------+ |
|                                                                                                       |
|  SIMULASI JIKA TERJADI BENTROK:                                                                       |
|  [!] PERINGATAN BENTROK: Hendra, S.Pd dijadwalkan di VII-A dan VII-B pada SELASA Jam Ke-1!           |
|                                                                                                       |
|  [ Cetak Jadwal Kelas Ini ]            [ Cetak Jadwal Semua Kelas ]            [ Ekspor Excel .XLSX ] |
+-------------------------------------------------------------------------------------------------------+
```

---

## 7. Layar Monitoring Kehadiran KBM Guru & Jurnal Harian *(Adaptasi SIAKAD)*

```
+-------------------------------------------------------------------------------------------------------+
|  7. MONITORING KEHADIRAN KBM GURU & JURNAL HARIAN            [ Tanggal: 13 Juli 2026 ] [ Guru Piket ] |
+-------------------------------------------------------------------------------------------------------+
|                                                                                                       |
|  +----+----------------------+---------+---------------+---------------+-------------------+--------+ |
|  | No | Nama Guru Pengajar   | Kelas   | Mata Pelajaran| Jam Ke-       | Status Kehadiran  | Aksi   | |
|  +----+----------------------+---------+---------------+---------------+-------------------+--------+ |
|  | 1  | Eko Puji, S.Pd.      | VII-A   | B. Indonesia  | 1 - 2 (07:40) | (*) Hadir di Kelas| [ Catat] |
|  | 2  | Hendra, S.Pd.        | VII-B   | IPA           | 1 - 2 (07:40) | ( ) Tugas Dinas   | [ Ganti] |
|  | 3  | Siti Aminah, M.Pd.   | VIII-A  | Matematika    | 1 - 2 (07:40) | (*) Hadir di Kelas| [ Catat] |
|  | 4  | Ahmad Dahlan, S.Pd.  | IX-A    | PAI & BP      | 1 - 2 (07:40) | (*) Hadir di Kelas| [ Catat] |
|  +----+----------------------+---------+---------------+---------------+-------------------+--------+ |
|                                                                                                       |
|  Keterangan: Data ini otomatis mengisi tabel rekapitulasi pada Modul 16 dan Modul 31.                 |
+-------------------------------------------------------------------------------------------------------+
```

---

## 8. Layar Kiosk / Live Display Jadwal KBM Hari Ini (Layar Monitor Lobi)

```
+-------------------------------------------------------------------------------------------------------+
|  SMP NUSANTARA | JADWAL KBM HARI INI: SENIN, 13 JULI 2026                          JAM: 08:15:30 WIB  |
+-------------------------------------------------------------------------------------------------------+
|                                                                                                       |
|   JAM KE-2 (08:20 - 09:00 WIB) - SEDANG BERLANGSUNG                                                   |
|   +---------+------------------------------+-------------------------+------------------------------+ |
|   | RUANG   | MATA PELAJARAN               | GURU PENGAJAR           | STATUS KEHADIRAN             | |
|   +---------+------------------------------+-------------------------+------------------------------+ |
|   | VII-A   | Bahasa Indonesia             | Eko Puji, S.Pd.         | [ v HADIR DI KELAS ]         | |
|   | VII-B   | Ilmu Pengetahuan Alam (IPA)  | Hendra, S.Pd.           | [ ~ GURU PENGGANTI: PIKET ]  | |
|   | VII-C   | Matematika                   | Siti Aminah, M.Pd.      | [ v HADIR DI KELAS ]         | |
|   | VIII-A  | Pendidikan Agama & BP        | Ahmad Dahlan, S.Pd.     | [ v HADIR DI KELAS ]         | |
|   | VIII-B  | Bahasa Inggris               | Sri Rahayu, S.Pd.       | [ v HADIR DI KELAS ]         | |
|   | IX-A    | Ilmu Pengetahuan Sosial      | Bambang, S.Pd.          | [ v HADIR DI KELAS ]         | |
|   +---------+------------------------------+-------------------------+------------------------------+ |
|                                                                                                       |
|   PENGUMUMAN KURIKULUM:                                                                               |
|   • Seluruh guru wajib mengunggah Modul Ajar Deep Learning sebelum batas akhir 20 Juli 2026.          |
|   • Jadwal Supervisi Akademik Gelombang 1 akan dimulai pada 1 September 2026.                        |
+-------------------------------------------------------------------------------------------------------+
```
