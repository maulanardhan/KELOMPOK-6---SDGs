-- validasi/validasi.sql : jalankan di MySQL dan TiDB, lalu bandingkan hasilnya.

-- Jumlah baris (di TiDB, sekolah dan sppg adalah sekolah_ref dan sppg_ref)
SELECT 'pengguna'   AS tabel, COUNT(*) AS jumlah FROM pengguna
UNION ALL SELECT 'menu',       COUNT(*) FROM menu
UNION ALL SELECT 'distribusi', COUNT(*) FROM distribusi;

-- Total nilai
SELECT SUM(jumlah_porsi) AS total_porsi FROM distribusi;

-- Referensi yatim: distribusi tanpa menu (harus 0)
SELECT COUNT(*) AS distribusi_tanpa_menu
FROM distribusi d LEFT JOIN menu m ON m.id_menu = d.id_menu
WHERE m.id_menu IS NULL;

-- Khusus TiDB: referensi logis ke salinan sekolah_ref dan sppg_ref (harus 0)
SELECT COUNT(*) AS distribusi_sekolah_tidak_ada
FROM distribusi d LEFT JOIN sekolah_ref s ON s.id_sekolah = d.id_sekolah
WHERE s.id_sekolah IS NULL;

SELECT COUNT(*) AS distribusi_sppg_tidak_ada
FROM distribusi d LEFT JOIN sppg_ref p ON p.id_sppg = d.id_sppg
WHERE p.id_sppg IS NULL;
