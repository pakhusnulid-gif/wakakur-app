# LOG PERKEMBANGAN PROYEK: ADAPTASI FITUR SIAKAD & PEMBARUAN PROTOTIPE
**Tanggal:** 31 Oktober 2026 (31/10/26)  
**ID Log:** `log-siakad-adaptation.311026`  
**Proyek:** WAKAKUR-GEN (Sistem Terpadu Penjamin Mutu & Otomasi Administrasi Waka Kurikulum)  
**Tautan Repositori Acuan:** `https://github.com/ilzamafif/siakad`  

---

## 1. Latar Belakang & Konteks

Pengguna meminta evaluasi komparatif antara repositori warisan **SIAKAD** (`ilzamafif/siakad`) dan sistem **WAKAKUR-GEN** yang sedang dikembangkan. Tujuannya adalah mengidentifikasi fitur, alur kerja, dan keunggulan dari SIAKAD yang dapat diadopsi ke dalam domain kerja Wakil Kepala Sekolah Bidang Kurikulum (Waka Kurikulum) tanpa mengorbankan arsitektur modern *Local-First*, kepatuhan standar *Kurikulum Merdeka*, serta prinsip desain kelembagaan (*anti-slop*).

---

## 2. Analisis Komparatif: SIAKAD vs WAKAKUR-GEN

### 2.1 Profil Singkat Repositori SIAKAD
- **Teknologi:** PHP 5.6 Native, MySQL (MariaDB), Apache web server, Bootstrap 3/AdminLTE lama, modul PHPExcel lawas.
- **Kondisi Teknis:** 
  - Terdapat kerentanan keamanan SQL Injection (`$_POST` tanpa sanitasi/prepared statement).
  - Skrip ekspor Excel mengalami *fatal error* pada PHP 7+ dan PHP 8+.
  - Tabel absensi guru pada *dump* basis data (`siakad.sql`) tidak sinkron dengan *query* kode.
  - Memerlukan instalasi XAMPP/Web server untuk dapat dijalankan.
- **Nilai Bisnis & Alur yang Berguna:**
  - Pemisahan rombel, jenjang tingkat, dan penugasan wali kelas.
  - Alokasi jadwal mata pelajaran mingguan per kelas.
  - Layar monitor lobi (*TV Display Kiosk*) yang menampilkan jadwal berlangsung dan pengumuman.
  - Monitoring kehadiran harian guru dan jurnal KBM harian.

### 2.2 Batasan Ruang Lingkup (Scope Boundaries)
- **Diadopsi (In-Scope Waka Kurikulum):**
  1. **Manajemen Rombel & Wali Kelas:** Penataan kelas dan sinkronisasi otomatis beban ekuivalensi guru (+2 JP bagi Wali Kelas).
  2. **Struktur Kurikulum & KKTP:** Penentuan beban JP intrakurikuler/P5 serta Kriteria Ketercapaian Tujuan Pembelajaran (KKTP) dan ringkasan CP.
  3. **Matriks Jadwal & Conflict Solver:** Grid jadwal mingguan kelas dilengkapi mesin deteksi bentrok pengajar secara *real-time*.
  4. **Jurnal & Kehadiran KBM Harian:** Monitoring kehadiran guru (Hadir/Izin/Sakit/Tugas Luar) dan keterlaksanaan KBM per jam.
  5. **Ceklis Administrasi Guru:** Verifikasi kelengkapan perangkat ajar (CP, ATP, Modul Ajar, KKTP, Buku Nilai).
  6. **Layar Monitor TV Kiosk:** Tampilan informasi KBM aktif untuk monitor lobi sekolah.
- **Dikecualikan (Out-of-Scope - Ditangani TU/Kesiswaan/Dapodik):**
  - Portal login akun siswa individual.
  - Manajemen buku induk dan data wali murid perorangan.
  - Modul keuangan sekolah / pembayaran SPP.

---

## 3. Pembaruan Dokumen Spesifikasi & Rencana Proyek

Semua dokumen perencanaan telah dimutakhirkan secara terpadu:

1. **[`ANALISA_SIAKAD_VS_WAKAKUR.md`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/ANALISA_SIAKAD_VS_WAKAKUR.md)**  
   - Dokumen laporan mendalam yang merinci perbandingan arsitektur, tabel komparasi modul, hasil audit kelemahan keamanan SIAKAD, serta justifikasi adopsi fitur.
2. **[`PRD.md`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/PRD.md) (v2.0):**  
   - Pemutakhiran daftar kebutuhan fungsional (FR-01 s.d. FR-11) dengan memasukkan Rombel & Wali Kelas, Standar KKTP, Conflict Solver Jadwal, Jurnal KBM Harian, Ceklis Administrasi Guru, dan Kiosk Lobi TV.
3. **[`system_design.md`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/system_design.md):**  
   - Penambahan interface TypeScript (`Rombel`, `JadwalItem`, `ScheduleConflict`, `KBMEntry`, `TeacherChecklist`).
   - Algoritma pendeteksi konflik jadwal: $O(N)$ lookup map `hari:jamKe:guruId`.
   - Pola reaktif Local-First State Store (`window.appState`).
4. **[`wireframes.md`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/wireframes.md):**  
   - Diagram wireframe ASCII untuk Layar Manajemen Rombel, Matriks Jadwal + Panel Bentrok, Jurnal KBM & Ceklis Guru, serta Tampilan Fullscreen Monitor TV Kiosk.
5. **[`plan.md`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/plan.md):**  
   - Roadmap eksekusi 4 fase (Fase 1: State & Rombel, Fase 2: Jadwal & Solver, Fase 3: Monitoring & Kiosk, Fase 4: Integrasi Dokumen & Validasi).
   - Matriks pengujian unit dan rencana mitigasi risiko performa browser.
6. **[`design_system.md`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/design_system.md):**  
   - Penegasan pedoman *anti-slop* institusi pendidikan formal: Navy (`#0F2C59`), Slate, Cream tint; larangan pemakaian gradien ungu AI / neon violet; standar stroke SVG 1.75 pt.

---

## 4. Pembaruan Prototipe Klien (`index.html`)

File prototipe interaktif [`index.html`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/index.html) telah diperbarui dengan implementasi fungsional menyeluruh:

| Tab / Fitur | Implementasi di Prototipe | Mekanisme Interaktif |
|---|---|---|
| **1. Identitas Sekolah** | Form data sekolah, semester, akreditasi, kepala sekolah & waka. | Input tersinkron ke header & dokumen cetak. |
| **2. Rombel & Wali Kelas** *(Baru)* | Tabel 6 Rombel (VII-A s.d. IX-B), kuota siswa, pemilihan Wali Kelas. | **Auto-sync:** Mengganti wali kelas otomatis menambah `+2 JP` pada beban guru bersangkutan di tab Pendidik. |
| **3. Data Pendidik & Tendik** | Tabel guru, NIP, pangkat, status sertifikasi, beban JP tatap muka & tugas tambahan. | Status beban dinamis (`Kurang`, `Ideal (24-40 JP)`, `Kelebihan`) dengan indikator warna resmi. |
| **4. Struktur Kurikulum** | Alokasi JP Intrakurikuler, P5, target **KKTP** (misal 75), dan ringkasan CP. | Menjadi dasar validasi pembagian mata pelajaran. |
| **5. Pembagian Beban Mengajar** | Matriks penugasan guru terhadap mata pelajaran per kelas. | Rekapitulasi otomatis total jam mengajar riil. |
| **6. Jadwal & Cek Bentrok** *(Baru)* | Matriks jadwal mingguan (Senin–Jumat, 8 jam pelajaran) untuk setiap rombel. | **Conflict Solver Real-Time:** Jika guru mengajar di dua rombel pada hari dan jam yang sama, muncul alert merah beserta detail bentrokannya. |
| **7. Monitoring KBM & Ceklis** *(Baru)* | Jurnal kehadiran guru harian + Ceklis 5 instrumen perangkat ajar guru. | Input kehadiran instan dan rekapitulasi persentase kelengkapan berkas guru. |
| **8. Generator 36 Dokumen** | Mesin pembuat bundel dokumen resmi `.docx` menggunakan `docx.js`. | Menghasilkan bundel lengkap Kurikulum Merdeka (SK, Lampiran, Matriks Jadwal, KKTP, dsb). |
| **Layar TV Kiosk** *(Baru)* | Modal fullscreen dengan jam digital WIB aktif per detik, jam ke berapa yang sedang berlangsung, kartu kelas aktif, dan running text pengumuman. | Dapat dibuka/tutup dari tombol header atas kapan saja. |

---

## 5. Cara Pengoperasian & Verifikasi Prototipe

Aplikasi bersifat *zero-dependency* di sisi server:
1. **Jalankan Secara Lokal:**
   - Cukup klik ganda [`run-demo.bat`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/run-demo.bat), atau
   - Buka langsung [`index.html`](file:///D:/1.%20MIZTERGOOD/04%20-%20Keuangan%20dan%20Bisnis/JASA/19.%20ALI/WAKAKUR/index.html) menggunakan peramban Google Chrome / Microsoft Edge.
2. **Skenario Pengujian:**
   - **Uji Wali Kelas:** Masuk ke Tab 2, ubah Wali Kelas VII-A ke guru lain. Buka Tab 3, pastikan beban guru tersebut otomatis mendapat tambahan 2 JP.
   - **Uji Bentrok Jadwal:** Masuk ke Tab 6, pilih Rombel VII-B, tambahkan sesi pada Senin Jam 1 dengan guru yang sama yang sedang mengajar di VII-A. Banner bentrok warna merah akan muncul otomatis.
   - **Uji TV Kiosk:** Klik tombol "Layar TV Kiosk" di bar atas. Perhatikan jam digital yang berdetik serta teks berjalan di bagian bawah. Tekan "Tutup Kiosk" atau tombol silang untuk kembali.
   - **Uji Ekspor Word:** Klik "Unduh Paket 36 Dokumen (.docx)" di Tab 8 untuk memverifikasi dokumen hasil unduhan.

---

## 6. Tindak Lanjut Berikutnya
- Evaluasi integrasi parser berkas Excel (`SheetJS` / `xlsx.mini.js`) ke direktori lokal `assets/` agar pengguna dapat melakukan impor jadwal dan data guru langsung dari berkas `.xlsx` Dapodik tanpa mengetik ulang.
- Finalisasi template dokumen individual nomor 1 s.d. 36 apabila ada format lampiran khusus yang diminta oleh pengawas atau dinas pendidikan setempat.
