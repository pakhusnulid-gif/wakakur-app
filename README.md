# Wakakur App

Lapisan koordinasi untuk Wakil Kepala Sekolah Bidang Kurikulum SMP:
pembagian tugas dan beban guru, jadwal pelajaran anti-bentrok, penanganan
kelas kosong saat guru berhalangan, kalender dan tenggat akademik, ceklis
perangkat, supervisi dan tindak lanjut, serta dokumen kurikulum inti dari
satu master data sekolah.

## Status saat ini

Prototipe satu berkas HTML di `public/index.html` dengan data contoh
SMP Nusantara. Belum ada login, backend, atau database; perubahan di
peramban hilang saat halaman dimuat ulang. Arah produk yang dikunci:
SaaS multi-sekolah khusus SMP dengan Neon Postgres, Netlify Functions,
dan Neon Auth. Dokumen yang belum dihasilkan aplikasi tidak diklaim
sebagai fitur jadi.

Wakakur tidak menggantikan Dapodik, e-Rapor SMP, Ruang GTK, atau Sispena,
dan tidak membuat modul ajar maupun soal ujian.

## Menjalankan prototipe

```bash
npm install
npm run dev
```

Lalu buka http://localhost:3000. Tailwind dan font dimuat dari CDN,
jadi tetap butuh internet. Pustaka docx dan FileSaver tersedia lokal di
`public/assets/` sebagai cadangan.

## Struktur repo

- `public/` berkas yang diterbitkan Netlify: `index.html`, `assets/`,
  `_redirects`.
- `netlify.toml` konfigurasi publish dan header keamanan. Publish
  dibatasi ke `public/` agar dokumen internal tidak ikut terbit.
- Dokumen perencanaan (PRD, analisa, desain) berada di root repo dan
  tidak diterbitkan.
- `node_modules/` tidak disimpan di repo; pasang lewat `npm install`.
