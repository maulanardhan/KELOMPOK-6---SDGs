-- Query awal sebelum optimasi (mengambil seluruh kolom dengan SELECT *)
SELECT *
FROM distribusi d
JOIN sekolah s
    ON d.id_sekolah = s.id_sekolah
WHERE d.tanggal BETWEEN '2026-10-26' AND '2026-10-28';

-- Rencana eksekusi sebelum optimasi
EXPLAIN
SELECT *
FROM distribusi d
JOIN sekolah s
    ON d.id_sekolah = s.id_sekolah
WHERE d.tanggal BETWEEN '2026-10-26' AND '2026-10-28';
