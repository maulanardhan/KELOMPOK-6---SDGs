-- 1. CREATE (INSERT)
INSERT INTO distribusi 
(id_distribusi, tanggal, waktu_tiba, jumlah_porsi, kondisi_makanan, tingkat_sisa_makanan, id_sppg, id_sekolah, id_menu)
VALUES (99, '2026-10-29', '09:30:00', 200, 'Baik', 'Rendah', 1, 3, 1);

-- 2. READ (SELECT)
SELECT * FROM distribusi WHERE id_distribusi = 99;

-- Query Laporan JOIN Lintas Referensi
SELECT d.id_distribusi, d.tanggal, s.nama_sekolah, m.nama_menu, d.jumlah_porsi 
FROM distribusi d 
JOIN sekolah_ref s ON d.id_sekolah = s.id_sekolah 
JOIN menu m ON d.id_menu = m.id_menu 
WHERE d.tanggal BETWEEN '2026-10-26' AND '2026-10-29';

-- 3. UPDATE
UPDATE distribusi
SET jumlah_porsi = 333, kondisi_makanan = 'Sangat Baik'
WHERE id_distribusi = 99;

SELECT id_distribusi, jumlah_porsi, kondisi_makanan
FROM distribusi WHERE id_distribusi = 99;

-- 4. DELETE & VERIFIKASI
DELETE FROM distribusi WHERE id_distribusi = 99;
SELECT * FROM distribusi WHERE id_distribusi = 99;
SELECT COUNT(*) AS jumlah_akhir FROM distribusi;

-- 5. BUKTI MULTINODE TIDB CLUSTER
SELECT TYPE, INSTANCE, STATUS_ADDRESS FROM information_schema.CLUSTER_INFO;
SHOW TABLE backup_db_MBG.distribusi REGIONS;
