# Pemetaan Proses Bisnis ke Struktur Database (MySQL -> TiDB)

| No | Proses Bisnis Utama | Tabel Sumber (MySQL) | Struktur / Penyesuaian di DBMS Tujuan (TiDB) |
| :--- | :--- | :--- | :--- |
| 1 | Manajemen Master Sekolah & SPPG | `sekolah`, `sppg` | Salinan referensi `sekolah_ref (id_sekolah, nama_sekolah)` dan `sppg_ref (id_sppg, nama_sppg)` untuk kebutuhan `JOIN` laporan di TiDB. |
| 2 | Manajemen Akun & Peran Pengguna | `pengguna` | Password di-hash, kolom `id_sekolah` dibuat *nullable* (untuk akun non-sekolah), validasi relasi dijaga di aplikasi/ETL. |
| 3 | Penyusunan Menu & Informasi Gizi | `menu` | Nilai gizi pada atribut JSON `detail_menu` dinormalisasi menjadi angka murni (contoh: `"450 kkal"` -> `450`) agar mudah difilter. |
| 4 | Pencatatan & Pemantauan Distribusi | `distribusi` | PK menggunakan `BIGINT AUTO_RANDOM`, aturan hapus `RESTRICT`, indeks komposit `(tanggal, id_sekolah)` + `ANALYZE TABLE`. |
| 5 | Pelaporan Umpan Balik & Kepuasan | `umpan_balik` | Tetap dipertahankan di MySQL (validasi lintas DBMS dijaga lewat aplikasi/ETL). |
