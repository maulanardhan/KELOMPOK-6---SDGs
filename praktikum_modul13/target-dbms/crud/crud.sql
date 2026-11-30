-- CREATE
INSERT INTO distribusi (tanggal, waktu_tiba, jumlah_porsi, kondisi_makanan,
  tingkat_sisa_makanan, id_sppg, id_sekolah, id_menu)
VALUES ('2026-11-30','09:00:00',150,'Baik','Rendah',1,1,1);
 
-- READ
SELECT sr.nama_sekolah, d.tanggal, m.nama_menu, d.jumlah_porsi
FROM distribusi d
JOIN sekolah_ref sr ON sr.id_sekolah = d.id_sekolah
JOIN menu m ON m.id_menu = d.id_menu
WHERE d.tanggal = '2026-10-26';
 
-- UPDATE
UPDATE distribusi SET kondisi_makanan = 'Cukup'
WHERE tanggal = '2026-11-30' AND id_sekolah = 1;
 
-- DELETE (data uji)
DELETE FROM distribusi WHERE tanggal = '2026-11-30' AND id_sekolah = 1;
