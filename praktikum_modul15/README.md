# Proyek Perancangan & Migrasi Basis Data: MySQL ke TiDB (Studi Kasus MBG)

## 1. Ringkasan Proses Bisnis
Sistem ini mendukung operasional distribusi **Makan Bergizi Gratis (MBG)** yang mencakup pengelolaan dapur penyedia (**SPPG**), pendataan penerima manfaat (**Sekolah**), manajemen daftar **Menu**, pencatatan transaksi **Distribusi** harian, serta hak akses **Pengguna** (petugas).

## 2. Rancangan Basis Data
- **Database:** `backup_db_MBG`
- **Entitas Master:** `sppg`, `sekolah`, `menu`, `pengguna`
- **Entitas Transaksi:** `distribusi` (terhubung melalui *foreign key* `id_sppg`, `id_sekolah`, dan `id_menu`).
- Detail ERD tersedia di folder [`design/`](./design/).

## 3. Panduan Menjalankan DBMS Tujuan (TiDB Cluster)
1. Pastikan Docker Desktop aktif.
2. Jalankan cluster TiDB (PD, TiKV, TiDB Server) melalui Docker Compose:
   ```bash
   docker compose up -d
   ```
3. Akses TiDB melalui klien MySQL atau phpMyAdmin pada port `4000` (atau sesuai konfigurasi port Docker).
4. Import skrip dari folder `target-db/` untuk membuat struktur tabel, mengisi data migrasi, dan menguji operasi CRUD.
