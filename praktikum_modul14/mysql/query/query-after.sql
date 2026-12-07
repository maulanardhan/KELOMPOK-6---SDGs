-- Query rekapitulasi total porsi per sekolah pada rentang tanggal 26-28 Oktober 2026
SELECT
    s.id_sekolah,
    s.nama_sekolah,
    SUM(d.jumlah_porsi) AS total_porsi
FROM distribusi d
JOIN sekolah s
    ON d.id_sekolah = s.id_sekolah
WHERE d.tanggal BETWEEN '2026-10-26' AND '2026-10-28'
GROUP BY
    s.id_sekolah,
    s.nama_sekolah
ORDER BY total_porsi DESC;

-- Rencana eksekusi sesudah optimasi
EXPLAIN
SELECT
    s.id_sekolah,
    s.nama_sekolah,
    SUM(d.jumlah_porsi) AS total_porsi
FROM distribusi d
JOIN sekolah s
    ON d.id_sekolah = s.id_sekolah
WHERE d.tanggal BETWEEN '2026-10-26' AND '2026-10-28'
GROUP BY
    s.id_sekolah,
    s.nama_sekolah
ORDER BY total_porsi DESC;

ANALYZE
SELECT
    s.id_sekolah,
    s.nama_sekolah,
    SUM(d.jumlah_porsi) AS total_porsi
FROM distribusi d
JOIN sekolah s
    ON d.id_sekolah = s.id_sekolah
WHERE d.tanggal BETWEEN '2026-10-26' AND '2026-10-28'
GROUP BY
    s.id_sekolah,
    s.nama_sekolah
ORDER BY total_porsi DESC;

-- Cek jumlah data tabel master & umpan balik di MySQL
SELECT 'sekolah' AS tabel, COUNT(*) AS jumlah FROM sekolah
UNION ALL
SELECT 'sppg', COUNT(*) FROM sppg
UNION ALL
SELECT 'umpan_balik', COUNT(*) FROM umpan_balik;

-- Query di TiDB (sigap_mbg_tidb): rekap laporan per tanggal & total porsi per sekolah
SELECT
    sr.nama_sekolah,
    d.tanggal,
    m.nama_menu,
    d.jumlah_porsi
FROM distribusi d
JOIN sekolah_ref sr
    ON sr.id_sekolah = d.id_sekolah
JOIN menu m
    ON m.id_menu = d.id_menu
WHERE d.tanggal = '2026-10-26';

SELECT
    sr.nama_sekolah,
    COALESCE(SUM(d.jumlah_porsi), 0) AS total_porsi
FROM sekolah_ref sr
LEFT JOIN distribusi d
    ON d.id_sekolah = sr.id_sekolah
GROUP BY
    sr.id_sekolah,
    sr.nama_sekolah;
