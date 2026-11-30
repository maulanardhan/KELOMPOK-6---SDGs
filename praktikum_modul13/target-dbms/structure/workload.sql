-- WORKLOAD 1: transaksi ACID
SELECT COUNT(*) FROM distribusi;
BEGIN;
INSERT INTO distribusi (tanggal, jumlah_porsi, kondisi_makanan,
  id_sppg, id_sekolah, id_menu)
VALUES ('2026-11-30', 100, 'Baik', 1, 1, 1);
UPDATE distribusi SET jumlah_porsi = jumlah_porsi + 1 WHERE tanggal = '2026-11-30';
ROLLBACK;
SELECT COUNT(*) FROM distribusi;   -- sama dengan sebelum BEGIN
 
-- WORKLOAD 2: rencana eksekusi
EXPLAIN ANALYZE SELECT * FROM distribusi
WHERE tanggal = '2026-10-26' AND id_sekolah = 1;
 
-- WORKLOAD 3: data terdistribusi
SHOW TABLE distribusi REGIONS;
 
-- WORKLOAD 4: pengganti kolom total_porsi
SELECT sr.nama_sekolah, COALESCE(SUM(d.jumlah_porsi),0) AS total_porsi
FROM sekolah_ref sr
LEFT JOIN distribusi d ON d.id_sekolah = sr.id_sekolah
GROUP BY sr.id_sekolah, sr.nama_sekolah;
 
-- UJI CONSTRAINT: harus ditolak
DELETE FROM menu WHERE id_menu = 1;
