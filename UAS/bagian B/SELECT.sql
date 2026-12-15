--- 1. SELECT untuk Tanggal di MySQL
SELECT 
    d.tanggal
FROM distribusi d
JOIN sekolah s ON d.id_sekolah = s.id_sekolah
JOIN menu m ON d.id_menu = m.id_menu
WHERE d.tanggal BETWEEN '2026-10-26' AND '2026-10-30';

--- 2. SELECT untuk Tanggal di TiDB
SELECT d.tanggal
FROM db_distribusi_mbg.distribusi d
JOIN db_distribusi_mbg.sekolah s ON d.id_sekolah = s.id_sekolah
JOIN db_distribusi_mbg.menu m ON d.id_menu = m.id_menu
WHERE d.tanggal BETWEEN '2026-10-26' AND '2026-10-30';

--- 3. SELECT untuk Nama_Sekolah di MYSQL
SELECT
    s.nama_sekolah
FROM distribusi d
JOIN sekolah s ON d.id_sekolah = s.id_sekolah
JOIN menu m ON d.id_menu = m.id_menu
WHERE d.tanggal BETWEEN '2026-10-26' AND '2026-10-30';

--- 4. SELECT untuk Nama_Sekolah di TiDB
SELECT s.nama_sekolah
FROM sigap_mbg_tidb.distribusi d
JOIN sigap_mbg_tidb.sekolah_ref s ON d.id_sekolah = s.id_sekolah
JOIN sigap_mbg_tidb.menu m ON d.id_menu = m.id_menu
WHERE d.tanggal BETWEEN '2026-10-26' AND '2026-10-30';

--- 5. SELECT untuk Nama_Menu di MySQL
SELECT 
    m.nama_menu
FROM distribusi d
JOIN sekolah s ON d.id_sekolah = s.id_sekolah
JOIN menu m ON d.id_menu = m.id_menu
WHERE d.tanggal BETWEEN '2026-10-26' AND '2026-10-30';

--- 6. SELECT untuk Nama_Menu di TiDB
SELECT m.nama_menu
FROM backup_db_MBG.distribusi d
JOIN backup_db_MBG.sekolah s ON d.id_sekolah = s.id_sekolah
JOIN backup_db_MBG.menu m ON d.id_menu = m.id_menu
WHERE d.tanggal BETWEEN '2026-10-26' AND '2026-10-30';
