# Tahap Loading (Pemuatan Data ke Klaster TiDB)

Tahap ini menjelaskan proses menjalankan klaster TiDB multi-node menggunakan Docker serta urutan pemuatan data hasil transformasi ke dalam database `sigap_mbg_tidb`.

## 1. Menjalankan Klaster TiDB Multi-Node
Jalankan perintah berikut pada direktori yang berisi file `docker-compose.yml`:
```bash
docker compose up -d
```
Pastikan seluruh 5 container berstatus `Up` (`pd-server`, `tidb-cluster-server`, `tikv-1`, `tikv-2`, `tikv-3`).

## 2. Urutan Wajib Pemuatan Data (Import)
Pemuatan data ke database `sigap_mbg_tidb` (Port `4000`) harus dilakukan secara berurutan agar tidak melanggar aturan relasi (*Foreign Key*) dan referensi data:

1. **Pembuatan Struktur Tabel:** Jalankan skrip `target-dbms/structure/create_tables_tidb.sql` terlebih dahulu.
2. **Import Tabel `menu`:** Impor file `data_menu.sql` (tabel induk bagi `distribusi`).
3. **Import Tabel `pengguna`:** Impor file `pengguna_clean.csv` ke tabel `pengguna`.
4. **Import Tabel Referensi `sekolah_ref`:** Impor file `sekolah_clean.csv` ke tabel `sekolah_ref`.
5. **Import Tabel Referensi `sppg_ref`:** Impor file `sppg_clean.csv` ke tabel `sppg_ref`.
6. **Import Tabel `distribusi`:** Terakhir, impor file `data_distribusi.sql` (yang sudah dilengkapi perintah `SET @@allow_auto_random_explicit_insert = true;` agar ID lama tetap masuk ke kolom `AUTO_RANDOM`).

## 3. Verifikasi Hasil Loading
Jalankan query berikut di TiDB (Port `4000`) untuk memastikan seluruh jumlah baris sesuai dengan database sumber:
```sql
SELECT 'pengguna' AS tabel, COUNT(*) AS jumlah_baris FROM pengguna
UNION ALL SELECT 'menu', COUNT(*) FROM menu
UNION ALL SELECT 'distribusi', COUNT(*) FROM distribusi
UNION ALL SELECT 'sekolah_ref', COUNT(*) FROM sekolah_ref
UNION ALL SELECT 'sppg_ref', COUNT(*) FROM sppg_ref;
```
