# SYSTEM DESIGN & TECHNICAL ARCHITECTURE: WAKAKUR-GEN
## Versi: 2.0 (Hybrid Operational Workspace & Document Engine)

---

## 1. Arsitektur Sistem Tingkat Tinggi (High-Level Architecture)

WAKAKUR-GEN mengusung arsitektur **Hybrid Client-Side / Local-First Application**. Sistem ini menggabungkan fleksibilitas pengoperasian harian sekolah (manajemen rombel, jadwal harian, kehadiran KBM, dan nilai seperti pada `siakad`) dengan kecepatan generasi dokumen resmi (36 modul Kurikulum Merdeka) tanpa ketergantungan wajib pada server eksternal.

```mermaid
graph TD
    subgraph UI_Layer["1. Lapisan Antarmuka (Presentation Layer)"]
        UI_DASH[Dashboard Ringkasan & Grafik Statistik]
        UI_WIZARD[Wizard Master Data: Profil Sekolah & Semester]
        UI_ROMBEL[Manajemen Rombel, Jurusan & Wali Kelas]
        UI_TEACHER[Tabel Guru & Validator 24-40 JP]
        UI_SCHEDULE[Matriks Jadwal Pelajaran & Conflict Solver]
        UI_MONITOR[Monitoring Kehadiran KBM & Ceklis Perangkat Guru]
        UI_LEGER[Rekapitulasi Nilai & Ketuntasan KKTP]
        UI_KIOSK[Live Display Monitor KBM Hari Ini / Kiosk]
        UI_PREVIEW[Live Document Previewer & 36 Module Explorer]
        UI_EXPORT[Pusat Ekspor: Word .docx, PDF Dinas, Excel .xlsx]
    end

    subgraph State_Layer["2. Lapisan State & Penyimpanan (State & Storage Layer)"]
        STORE[Zustand / Reactive Store - Single Source of Truth]
        IDB_STORAGE[(IndexedDB / LocalStorage - Local-First)]
        EXCEL_ENGINE[SheetJS / xlsx Parser & Exporter Client-Side]
        JSON_SYNC[JSON Backup / Restore File Manager]
        CLOUD_ADAPTER[(Opsi Cloud: Neon / PostgreSQL / Supabase Sync)]
    end

    subgraph Logic_Layer["3. Mesin Kalkulasi & Logika Bisnis (Calculation Engine)"]
        CALC_HOURS[Kalkulator Beban Kerja Guru & Ekuivalensi 24-40 JP]
        CONFLICT_SOLVER[Schedule Conflict Solver & Jam Matching]
        CALC_MEP[Kalkulator Minggu Efektif Pembelajaran & Jam Tatap Muka]
        LEGER_ENGINE[Agregator Nilai Asesmen & Ketuntasan KKTP]
        SUPERVISI_ENGINE[Algoritma Distribusi Supervisi Deep Learning]
    end

    subgraph Document_Engine["4. Mesin Generator Dokumen (Document Engine)"]
        DOCX_BUILDER[Docx.js Native Browser Engine]
        STYLE_MANAGER[Styling Manager: Margin 4-4-3-3, Font TNR/Arial, Tabel Standar]
        MODULE_REGISTRY[36 Modul Generator Registry: Bagian 1, Bagian 2, Bagian 3]
        ZIP_BUNDLER[JSZip / FileSaver Utility]
    end

    UI_Layer <--> STORE
    STORE <--> IDB_STORAGE
    STORE <--> EXCEL_ENGINE
    STORE <--> JSON_SYNC
    STORE -.-> CLOUD_ADAPTER
    STORE --> Logic_Layer
    Logic_Layer --> Document_Engine
    Document_Engine --> UI_EXPORT
```

---

## 2. Pemilihan Teknologi (Technology Stack)

| Komponen | Pilihan Rekomendasi Utama (Web Modern) | Alasan Teknis & Komparasi |
|---|---|---|
| **Frontend Framework** | React / Next.js (TypeScript) + Tailwind CSS | Komponen reaktif, pengetikan aman (*type-safe*), dan mudah dipaketkan ke desktop. |
| **State Management** | Zustand | Ringan (< 2 KB), mendukung sinkronisasi otomatis ke `localStorage` dan `IndexedDB`. |
| **Spreadsheet Engine** | SheetJS (`xlsx.mini.min.js`) | Menggantikan library `PHPExcel` (yang usang di repo `siakad`). Berjalan murni di browser untuk membaca/menulis `.xlsx`. |
| **Document Generator** | `docx` (npm library v9+) | Membuat file `.docx` murni di browser dengan styling tabel dan lembar pengesahan naskah dinas resmi. |
| **Print & PDF** | CSS Paged Media `@media print` + Web Print API | Kompatibel penuh dengan kertas A4 naskah dinas margin 4-3-3-3 cm tanpa watermark pihak ketiga. |
| **Penyimpanan Lokal** | IndexedDB via `idb-keyval` / `localStorage` | Data sekolah tersimpan aman di komputer klien tanpa risiko kebocoran data pribadi guru/siswa. |
| **Opsi Server/Cloud** | REST API / Neon Serverless Postgres / Supabase | Opsi sinkronisasi jika sekolah membutuhkan sistem multi-user (Waka, Guru Piket, Display TV Lobi). |

---

## 3. Desain Model Data Lengkap (Data Models & TypeScript Schemas)

Struktur data di bawah ini menjadi **Single Source of Truth (SSOT)** yang mengintegrasikan data perencanaan kurikulum dan data operasional harian:

```typescript
// ============================================================================
// 1. Profil Satuan Pendidikan & Konfigurasi Semester
// ============================================================================
export interface SchoolProfile {
  namaSekolah: string;         // Contoh: "SMP Nusantara"
  npsn: string;                // Contoh: "20109988"
  jenjang: 'SD' | 'SMP' | 'SMA' | 'SMK';
  fase: 'Fase A' | 'Fase B' | 'Fase C' | 'Fase D' | 'Fase E' | 'Fase F';
  tahunPelajaran: string;      // Contoh: "2026/2027"
  semesterAktif: 1 | 2;        // 1: Ganjil, 2: Genap (Adaptasi tbl_semester)
  pendekatan: string;          // "Kurikulum Merdeka (Deep Learning)"
  durasiMenitPerJP: number;    // Default: SMP 40, SMA 45, SD 35
  kotaPenetapan: string;       // Contoh: "Surabaya"
  tanggalDokumen: string;      // Contoh: "13 Juli 2026"
  kepalaSekolah: {
    nama: string;
    gelar: string;
    nip: string;
    pangkatGolongan?: string;
  };
  wakaKurikulum: {
    nama: string;
    gelar: string;
    nip: string;
    pangkatGolongan?: string;
  };
}

// ============================================================================
// 2. Rombongan Belajar (Rombel), Paket Keahlian & Wali Kelas (Adaptasi SIAKAD)
// ============================================================================
export interface RombelClass {
  id: string;                  // e.g. "ROMBEL-01"
  namaKelas: string;          // e.g. "VII-A", "X AKL 1"
  tingkat: 'VII' | 'VIII' | 'IX' | 'X' | 'XI' | 'XII';
  programKeahlian?: string;   // Khusus SMK/SMA Peminatan, misal: "Akuntansi", "DKV"
  waliKelasGuruId: string;    // Relasi ke Guru -> Otomatis trigger ekuivalensi 2 JP!
  kapasitasSiswa: {
    lakiLaki: number;
    perempuan: number;
    total: number;
  };
}

// ============================================================================
// 3. Tenaga Pendidik & Beban Kerja (24-40 JP)
// ============================================================================
export interface Teacher {
  id: string;
  nama: string;
  gelar: string;
  nip: string;
  statusKepegawaian: 'PNS' | 'PPPK' | 'GTT' | 'Guru Yayasan';
  mataPelajaranUtama: string;
  bebanJamPerTingkat: {
    [tingkat: string]: number; // e.g. { "VII": 6, "VIII": 6, "IX": 6 }
  };
  tugasTambahan: {
    namaTugas: 'Waka Kurikulum' | 'Wali Kelas' | 'Kepala Laboratorium' | 'Kepala Perpustakaan' | 'Pembina OSIS' | 'Guru Piket' | 'Lainnya';
    ekuivalensiJP: number;     // Waka: 12 JP, Wali: 2 JP, Lab: 2 JP, Piket: 1 JP
    keteranganRombelId?: string; // Menyimpan ID Rombel jika bertugas sbg Wali Kelas
  }[];
  totalJP?: number;            // Dihitung otomatis: Tatap Muka + Ekuivalensi
  statusSertifikasi?: 'TERPENUHI' | 'KURANG' | 'LEBIH'; // Batas: 24 s.d. 40 JP
}

// ============================================================================
// 4. Struktur Kurikulum, KKTP & Bank Capaian Pembelajaran (Modernisasi SIAKAD)
// ============================================================================
export interface SubjectCurriculum {
  id: number;
  kodeMapel: string;          // e.g. "MP-01" (Adaptasi tbl_mapel)
  kategori: 'INTRAKURIKULER' | 'KOKURIKULER_P5' | 'MUATAN_LOKAL';
  namaMapel: string;
  intrakurikulerJP: number;
  kokurikulerJP: number;
  totalJP: number;
  kktp: number;               // Kriteria Ketercapaian Tujuan Pembelajaran (e.g. 75)
  ringkasanCP: string;        // Capaian Pembelajaran untuk narasi rapor & perangkat
}

// ============================================================================
// 5. Matriks Jadwal Pelajaran Mingguan & Deteksi Bentrok (Adaptasi SIAKAD)
// ============================================================================
export interface ScheduleSlot {
  id: string;
  hari: 'Senin' | 'Selasa' | 'Rabu' | 'Kamis' | 'Jumat' | 'Sabtu';
  jamKe: number;              // Slot jam ke-1 s.d. 10
  jamMulai: string;           // "07:00"
  jamSelesai: string;         // "07:40"
  rombelId: string;           // Relasi ke RombelClass
  mapelId: number;            // Relasi ke SubjectCurriculum
  guruId: string;             // Relasi ke Teacher
  statusKehadiranKBM?: 'HADIR' | 'IZIN' | 'SAKIT' | 'TUGAS_LUAR' | 'BELUM_DIMULAI';
}

// ============================================================================
// 6. Monitoring KBM Harian Guru & Ceklis Perangkat Ajar
// ============================================================================
export interface DailyKBMRecord {
  tanggal: string;            // "YYYY-MM-DD"
  slotId: string;
  guruId: string;
  status: 'HADIR' | 'IZIN' | 'SAKIT' | 'TUGAS_LUAR';
  materiDiajarkan: string;
  catatanPiket?: string;
}

export interface TeacherDocumentChecklist {
  guruId: string;
  tahunPelajaran: string;
  semester: 1 | 2;
  kelengkapan: {
    alpaCapaianPembelajaran: boolean;
    alurTujuanPembelajaran: boolean;
    modulAjarDeepLearning: boolean;
    kktpTercantum: boolean;
    instrumenAsesmenFormatif: boolean;
    bukuNilaiDanJurnal: boolean;
  };
  statusKesiapan: 'LENGKAP' | 'BELUM_LENGKAP';
  catatanSupervisor?: string;
}

// ============================================================================
// 7. Rekapitulasi Leger Nilai & Ketuntasan Siswa (Modernisasi SIAKAD)
// ============================================================================
export interface StudentGradeRecord {
  rombelId: string;
  siswaNama: string;
  nis: string;
  mapelId: number;
  nilaiFormatifRata: number;
  nilaiSTS: number;           // Sumatif Tengah Semester
  nilaiSAS: number;           // Sumatif Akhir Semester
  nilaiAkhir: number;
  ketercapaianKKTP: 'TERCAPAI' | 'BELUM_TERCAPAI';
}
```

---

## 4. Logika Mesin Kalkulasi & Algoritma (Business Logic Engines)

### 4.1 Mesin Sinkronisasi Wali Kelas & Validasi Beban Mengajar Guru
```typescript
export function recalculateAllTeacherHours(teachers: Teacher[], rombels: RombelClass[]): Teacher[] {
  // 1. Buat pemetaan rombel ke guru wali kelas
  const waliKelasMap = new Map<string, string>(); // guruId -> rombelName
  rombels.forEach(r => {
    if (r.waliKelasGuruId) {
      waliKelasMap.set(r.waliKelasGuruId, r.namaKelas);
    }
  });

  return teachers.map(teacher => {
    // 2. Hitung total jam tatap muka
    const jamTatapMuka = Object.values(teacher.bebanJamPerTingkat || {}).reduce((sum, val) => sum + (Number(val) || 0), 0);

    // 3. Sinkronkan tugas tambahan Wali Kelas otomatis
    let updatedTugas = [...(teacher.tugasTambahan || [])];
    const isWali = waliKelasMap.has(teacher.id);

    // Filter keluar wali kelas lama untuk diperbarui
    updatedTugas = updatedTugas.filter(t => t.namaTugas !== 'Wali Kelas');
    if (isWali) {
      updatedTugas.push({
        namaTugas: 'Wali Kelas',
        ekuivalensiJP: 2,
        keteranganRombelId: waliKelasMap.get(teacher.id)
      });
    }

    // 4. Hitung jam ekuivalensi
    const jamEkuivalensi = updatedTugas.reduce((sum, t) => sum + (Number(t.ekuivalensiJP) || 0), 0);
    const total = jamTatapMuka + jamEkuivalensi;

    let status: 'TERPENUHI' | 'KURANG' | 'LEBIH' = 'TERPENUHI';
    if (total < 24) status = 'KURANG';
    else if (total > 40) status = 'LEBIH';

    return {
      ...teacher,
      tugasTambahan: updatedTugas,
      totalJP: total,
      statusSertifikasi: status
    };
  });
}
```

### 4.2 Mesin Deteksi Bentrok Jadwal Pelajaran (Schedule Conflict Solver)
```typescript
export interface ConflictIssue {
  type: 'TEACHER_COLLISION' | 'ROOM_COLLISION';
  description: string;
  hari: string;
  jamKe: number;
  slotIds: string[];
}

export function detectScheduleConflicts(slots: ScheduleSlot[], teachers: Teacher[]): ConflictIssue[] {
  const conflicts: ConflictIssue[] = [];
  const teacherMap = new Map(teachers.map(t => [t.id, t.nama]));

  // Grup slot berdasarkan hari dan jamKe
  const timeBuckets = new Map<string, ScheduleSlot[]>();
  slots.forEach(slot => {
    const key = `${slot.hari}_JAM_${slot.jamKe}`;
    const bucket = timeBuckets.get(key) || [];
    bucket.push(slot);
    timeBuckets.set(key, bucket);
  });

  // Periksa tabrakan guru pada jam yang sama di rombel berbeda
  timeBuckets.forEach((bucket, key) => {
    const teacherSlots = new Map<string, ScheduleSlot[]>();
    bucket.forEach(slot => {
      const gSlots = teacherSlots.get(slot.guruId) || [];
      gSlots.push(slot);
      teacherSlots.set(slot.guruId, gSlots);
    });

    teacherSlots.forEach((gSlots, guruId) => {
      if (gSlots.length > 1) {
        const teacherName = teacherMap.get(guruId) || 'Guru';
        conflicts.push({
          type: 'TEACHER_COLLISION',
          description: `Bentrok: ${teacherName} dijadwalkan mengajar pada ${gSlots.length} kelas sekaligus di ${gSlots[0].hari} jam ke-${gSlots[0].jamKe}`,
          hari: gSlots[0].hari,
          jamKe: gSlots[0].jamKe,
          slotIds: gSlots.map(s => s.id)
        });
      }
    });
  });

  return conflicts;
}
```

---

## 5. Integrasi Data Riil ke Mesin Pembuatan 36 Modul Dokumen (.DOCX)

Dengan adanya modul adaptasi dari `siakad`, seluruh data operasional riil diikat langsung (*live data-binding*) ke generator dokumen:

```
[Master Rombel & Wali Kelas] -------> Modul 08 (SK Tugas) & Modul 10 (Beban Siswa)
[Matriks Jadwal Pelajaran] ---------> Modul 07 (Jadwal Mingguan Hakiki)
[KKTP & Bank CP/TP] -----------------> Modul 09 (Struktur) & Modul 13 (Standar Asesmen KKTP)
[Jurnal Monitoring KBM] ------------> Modul 16 (Monitoring KBM) & Modul 31 (Rekap Kehadiran)
[Ceklis Administrasi Guru] ---------> Modul 26 (Ceklis Verifikasi) & Modul 32 (Rekap Perangkat)
[Rekap Leger Formatif/STS/SAS] ------> Modul 21 (Leger Nilai) & Modul 22-23 (Kenaikan/Kelulusan)
```

Fungsi `generateFullBundle()` membaca state terpusat ini dan menghasilkan dokumen Microsoft Word terpadu dengan penomoran bab, margin standar 4-3-3-3 cm, tabel rapi berarsir, dan lembar penetapan resmi Kepala Sekolah & Waka Kurikulum.
