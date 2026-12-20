# DESIGN SYSTEM SPECIFICATION: WAKAKUR-GEN
## Standar Antarmuka, Token Desain & Panduan Kepatuhan Visual Institusional
### Basis: Standar Naskah Dinas Pendidikan & Aturan Anti-Slop Frontend

---

## 1. Filosofi & Karakter Visual Produk

WAKAKUR-GEN adalah instrumen kerja resmi bagi **Wakil Kepala Sekolah Bidang Kurikulum**, **Pengawas Sekolah**, dan **Kepala Satuan Pendidikan**. Karakter visual antarmuka harus mencerminkan:
1. **Otoritatif & Formal (Institutional Authority):** Bernuansa kedinasan profesional, teratur, presisi, dan dapat dipertanggungjawabkan saat dicetak atau dipresentasikan ke yayasan/dinas pendidikan.
2. **Bebas Polusi Visual (Anti-Slop Strict Compliance):** Menghindari gradien ungu/violet generik AI, tanpa elemen mengapung (*floating blobs*), tanpa animasi berlebihan, tanpa emoji di menu kedinasan, dan menggunakan ikon vektor SVG geometris yang fungsional.
3. **Ergonomis untuk Data Padat (High Information Density):** Mendukung tabel lebar data guru, jadwal pelajaran jam-ke-jam, dan rekapitulasi beban mengajar dengan kontras tajam serta keterbacaan tinggi.

---

## 2. Palet Warna (Color Tokens)

Sistem menggunakan warna fungsional berbasis peran informasi tanpa skema warna hiasan yang mengalihkan fokus:

```
+-------------------------------------------------------------------------------------------------------+
| NAMA TOKEN          | KODE HEX   | PENGGUNAAN UTAMA                                                    |
+-------------------------------------------------------------------------------------------------------+
| --slate-900 (Dark)  | #0f172a   | Teks heading utama, latar sidebar mandiri, badge naskah resmi       |
| --slate-800         | #1e293b   | Border gelap, header bagian naskah modul, dropdown header           |
| --slate-500 (Muted) | #64748b   | Teks pendukung, label input sekunder, timestamp, keterangan JP      |
| --slate-100 (Light) | #f1f5f9   | Latar header tabel, container selang-seling (*zebra striping*)      |
| --slate-50 (Canvas) | #f8fafc   | Latar belakang kanvas aplikasi (*body canvas background*)           |
|                                                                                                       |
| --blue-600 (Primary)| #2563eb   | Tombol aksi primer (Download .DOCX, Navigasi Tab Aktif)             |
| --blue-700 (Hover)  | #1d4ed8   | Status interaksi hover tombol utama                                 |
| --blue-50 (Subtle)  | #eff6ff   | Latar info panel, highlight alokasi intrakurikuler                  |
|                                                                                                       |
| --emerald-700 (Pass)| #047857   | Teks status beban terpenuhi (≥ 24 JP), hadir KBM, verifikasi tuntas |
| --emerald-50 (Subtle| #ecfdf5   | Latar badge "Memenuhi SKTP", "100% Siap", "Hadir di Kelas"          |
|                                                                                                       |
| --amber-700 (Alert) | #b45309   | Teks tugas tambahan khusus, alokasi kokurikuler P5, telaah catatan  |
| --amber-50 (Subtle) | #fffbeb   | Latar badge "Perlu Review", "Piket/Izin", banner modul naskah       |
|                                                                                                       |
| --rose-700 (Danger) | #be123c   | Teks peringatan jam kurang (< 24 JP), konflik/bentrok jadwal KBM    |
| --rose-50 (Subtle)  | #fff1f2   | Latar badge "Kurang Jam", "Bentrok Jadwal", error validasi          |
+-------------------------------------------------------------------------------------------------------+
```

---

## 3. Tipografi & Hierarki Font

### 3.1 Antarmuka Aplikasi (Web GUI)
* **Font Sans Utama:** `Plus Jakarta Sans`, `-apple-system`, `BlinkMacSystemFont`, `Segoe UI`, `Roboto`, `sans-serif`.
  * Dipilih karena memiliki tinggi x-height yang jelas, bentuk geometris formal, dan sangat mudah dibaca pada layar monitor laptop sekolah.
* **Font Monospace Data:** `JetBrains Mono`, `Consolas`, `monospace`.
  * Digunakan untuk angka NIP, NISN, NPSN, kalkulasi durasi jam KBM, dan kode mata pelajaran (`MP-01`, `UM-02`).

### 3.2 Naskah Cetak & File Word (.DOCX)
* Sesuai regulasi Permendikbudristek dan tata naskah dinas pendidikan:
  * **Font Utama Dokumen:** `Times New Roman` (12 pt untuk isi teks narasi, 14 pt Bold untuk judul modul, 10 pt untuk sel tabel naskah).
  * **Spasi Garis:** 1.15 s.d. 1.5 baris dengan spasi setelah paragraf (*spacing after*) 6 pt.
  * **Margin Kertas Resmi:** Atas: 3 cm, Kiri: 4 cm, Bawah: 3 cm, Kanan: 3 cm (Standar Naskah Dinas Pendidikan / Format Folio & A4).

---

## 4. Standar Komponen UI

### 4.1 Bilah Sisi Navigasi Mandiri (Independent Scroll Sidebar)
* **Lebar Statis:** `w-72` (288 px).
* **Perilaku Scroll:** Memiliki container scroll mandiri (`overflow-y-auto` dengan custom scrollbar halus) yang terisolasi total dari lembar kerja konten utama sebelah kanan.
* **Status Item:**
  * Item aktif: Latar `bg-blue-600`, teks `text-white font-semibold`, dan indikator badge yang kontras.
  * Item non-aktif: Latar transparan, teks `text-slate-300`, hover `bg-slate-800 text-white`.

### 4.2 Tabel Data Terstruktur (Data Grid)
* **Header Tabel:** Latar `#f1f5f9` (abu-abu terang), teks `text-slate-700`, ukuran font `11px font-bold`, border bawah 1 px `#e2e8f0`.
* **Pemisah Baris:** Garis tipis 1 px `#f1f5f9` dengan status hover halus `hover:bg-slate-50/70`.
* **Perataan Kolom (Alignment Rules):**
  * Nomor urut & status: Tengah (*Center Alignment*).
  * Angka jam (JP), durasi, dan nilai: Tengah (*Center Alignment*).
  * Nama guru, rombel, dan mata pelajaran: Kiri (*Left Alignment*).

### 4.3 Hirarki Badge & Status Tag

| Tipe Status | Tampilan Badge | Contoh Kontekstual |
|---|---|---|
| **Sukses / Terpenuhi** | `bg-emerald-50 text-emerald-700 border border-emerald-200 text-[10px] font-semibold px-2 py-0.5 rounded` | `24-40 JP Memenuhi`, `Hadir di Kelas`, `100% Siap` |
| **Peringatan / Kurang** | `bg-rose-50 text-rose-700 border border-rose-200 text-[10px] font-semibold px-2 py-0.5 rounded` | `Kurang Jam (<24 JP)`, `Bentrok Terdeteksi` |
| **Info / Tugas Tambahan** | `bg-blue-50 text-blue-700 border border-blue-200 text-[10px] font-semibold px-2 py-0.5 rounded` | `Wali Kelas (+2 JP)`, `Waka (+12 JP)`, `Intrakurikuler` |
| **Khusus / Kokurikuler** | `bg-amber-50 text-amber-700 border border-amber-200 text-[10px] font-semibold px-2 py-0.5 rounded` | `Kokurikuler P5 (8 JP)`, `Tugas Luar Dinas` |

### 4.4 Tombol Aksi (Action Buttons)
* **Primer (Cetak / Ekspor Dokumen):** Latar `bg-blue-600 hover:bg-blue-700`, teks putih tebal, radius sudut `rounded-lg`, bayangan halus `shadow-sm`, dan feedback visual saat ditekan `active:scale-[0.98]`.
* **Sekunder (Kembali / Reset / Template):** Latar `bg-white hover:bg-slate-50`, border `border-slate-300`, teks `text-slate-700`.
* **Tindakan Kritis (Hapus Row Guru/Rombel):** Ikon silang `✕` dengan transisi warna halus dari `text-slate-400` ke `text-rose-600`.

---

## 5. Standar Layar Kiosk / TV Display Lobi (Adaptasi SIAKAD)

Untuk kebutuhan layar penuh monitor TV lobi sekolah:
* **Latar Belakang:** Kontras gelap tinggi (`bg-slate-900`) atau putih kedinasan (`bg-white border-2 border-slate-300`).
* **Ukuran Font Display:**
  * Judul jadwal & waktu: `text-2xl font-bold` (dapat terbaca dari jarak 3-5 meter).
  * Baris kelas & mapel: `text-base font-semibold` dengan indikator status berkedip atau berarsir warna jelas.
* **Auto-Refreshing:** Perbaruan jam dan status KBM berjalan secara reaktif berbasis waktu lokal perangkat (`Date()`) tanpa me-reload peramban.

---

## 6. Checklist Kepatuhan Desain Anti-Slop

- [x] Tidak ada gradien ungu / pink AI murahan pada tombol atau latar belakang.
- [x] Tidak ada emoji kartun sebagai pengganti ikon menu resmi; seluruh ikon menggunakan SVG 24x24 stroke 1.75 pt.
- [x] Margin dan padding proporsional (menggunakan kelipatan 4 px / skala Tailwind).
- [x] Sidebar memiliki scrollbar mandiri tanpa memotong atau menggeser konten utama.
- [x] Mode cetak (`@media print`) menyembunyikan navigasi dan menghasilkan tata letak A4 resmi.
- [x] Seluruh input formulir memiliki fokus ring presisi (`focus:ring-2 focus:ring-blue-600`).
