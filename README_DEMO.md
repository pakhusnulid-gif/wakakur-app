# PANDUAN DEMO PROTOTYPE: WAKAKUR-GEN

Dokumen ini berisi panduan singkat untuk mendemokan aplikasi prototipe **WAKAKUR-GEN** kepada calon klien (Kepala Sekolah, Waka Kurikulum, Pengawas, atau Yayasan Pendidikan).

---

## 1. Arsitektur & Tampilan Terbaru

Aplikasi telah diperbarui dengan spesifikasi teknis dan standar estetika institusional:
* **Sidebar Scroll Mandiri (*Independent Scrolling*):** Bilah sisi kiri (*sidebar*) memiliki area *scroll* terpisah (`overflow-y-auto`) dari lembar kerja utama. Navigasi tidak akan tergeser atau hilang saat Anda menelusuri dokumen panjang di sebelah kanan.
* **Jelajah 36 Modul Lengkap:** Menu baru **"Jelajah 36 Modul Kurikulum"** menampilkan ke-36 modul secara lengkap dengan filter bagian (Bagian 1, 2, 3) dan *quick jump dropdown* untuk melompat langsung ke nomor modul yang diinginkan.
* **Interaktivitas Penuh dengan Data Dummy:** Seluruh tombol (+ Tambah Guru, Hapus Guru, Ekuivalensi Beban, Hitung Jam, Validasi 24-40 JP, Reset Sampel, Backup JSON) berfungsi secara *real-time*.
* **Kepatuhan Anti-Slop (`.agents/rules`):** Tanpa gradien ungu norak, tanpa emoji di menu, ikon vektor SVG standar (*stroke 1.75*), dan 100% mematuhi aturan *Zero Em-Dash* (Rule 9.G).
* **100% Offline Ready:** Semua file skrip ada di folder `assets/`, tidak perlu koneksi internet saat presentasi ke klien.

---

## 2. Cara Menjalankan Aplikasi

Pilih salah satu cara berikut:

1. **Via NPM (Rekomendasi Dev):**
   ```bash
   npm run dev
   ```
   Server lokal akan otomatis berjalan di `http://localhost:3000`.

2. **Klik Ganda Langsung (Windows):**
   Buka file [run-demo.bat](file:///d:/1.+MIZTERGOOD/04+-+Keuangan+dan+Bisnis/JASA/19.+ALI/WAKAKUR/run-demo.bat) atau langsung buka [index.html](file:///d:/1.+MIZTERGOOD/04+-+Keuangan+dan+Bisnis/JASA/19.+ALI/WAKAKUR/index.html) di peramban Chrome atau Edge.

3. **Via Python:**
   ```powershell
   py -m http.server 3000
   ```
   Buka `http://localhost:3000`.

---

## 3. Skenario Demo untuk Meyakinkan Klien

1. **Tunjukkan Navigasi Sidebar Mandiri:**
   * Gulir (*scroll*) menu sidebar ke atas dan ke bawah secara independen.
   * Tunjukkan bahwa struktur menu tetap kokoh di tempatnya saat halaman utama ditelusuri.
2. **Eksplorasi 36 Modul Kurikulum (Fitur Kunci):**
   * Klik menu **"Jelajah 36 Modul Kurikulum"**.
   * Gunakan filter tab: *Bagian 1 (Perencanaan & Struktur)*, *Bagian 2 (Program Akademik & Supervisi)*, atau *Bagian 3 (Instrumen & Format Laporan)*.
   * Gunakan dropdown **"Lompat ke Modul"** untuk langsung menuju misalnya *Modul 26: Ceklis Administrasi Guru* atau *Modul 36: RTL & Lembar Pengesahan*.
3. **Simulasi Dinamis Beban Guru (24-40 JP):**
   * Buka menu **2. Guru & Beban Mengajar**.
   * Ubah jam salah satu guru atau tambahkan tugas tambahan. Tunjukkan kolom total dan badge status berubah seketika (*Memenuhi* vs *Kurang Jam*).
4. **Pembuktian Ekspor Dokumen:**
   * Klik tombol **"Download .DOCX"**: File Microsoft Word asli langsung terunduh dengan format tabel rapi dan lembar pengesahan tanda tangan.
   * Klik tombol **"Cetak PDF"**: Dialog cetak terbuka dalam format A4 standar naskah dinas.
