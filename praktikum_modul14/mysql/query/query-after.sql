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
