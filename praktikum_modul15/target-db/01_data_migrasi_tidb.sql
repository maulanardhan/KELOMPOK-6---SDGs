USE sigap_mbg_tidb;

INSERT INTO sekolah_ref (id_sekolah, nama_sekolah) VALUES
(1, 'SDN 02 Mojorejo Taman'),
(2, 'SDN 01 Taman'),
(3, 'SMPN 4 Madiun'),
(4, 'SMAN 1 Madiun');

INSERT INTO sppg_ref (id_sppg, nama_sppg) VALUES
(1, 'SPPG Mojorejo'),
(2, 'SPPG Kota Madiun Taman Demangan');

-- Password: ganti dengan hash asli dari aplikasi
INSERT INTO pengguna (nama, username, password, peran, id_sekolah) VALUES
('Titiek', 'titiek', 'HASH_DUMMY_1', 'guru',  1),
('Budi',   'Budi',   'HASH_DUMMY_2', 'guru',  2),
('Yuni',   'yuni',   'HASH_DUMMY_3', 'admin', 3),
('Tri',    'tri',    'HASH_DUMMY_4', 'guru',  4);

-- Nilai gizi di detail_menu adalah CONTOH, ganti dengan data aslimu
INSERT INTO menu (id_menu, nama_menu, deskripsi, tanggal_menu, detail_menu) VALUES
(1, 'Nasi Ayam Sayur',  'Nasi, ayam goreng, tumis sayur', '2026-10-26', '{"kalori": 450, "protein": 20, "lemak": 12}'),
(2, 'Nasi Ikan Tahu',   'Nasi, ikan, tahu, lalapan',      '2026-10-27', '{"kalori": 430, "protein": 22, "lemak": 10}'),
(3, 'Nasi Telur Bayam', 'Nasi, telur, sayur bayam',       '2026-10-28', '{"kalori": 400, "protein": 18, "lemak": 11}'),
(4, 'Nasi Goreng Telur','Nasi goreng dengan telur mata sapi', '2026-10-29', '{"kalori": 480, "protein": 17, "lemak": 15}');

INSERT INTO distribusi
(tanggal, waktu_tiba, jumlah_porsi, kondisi_makanan, tingkat_sisa_makanan, id_sppg, id_sekolah, id_menu) VALUES
('2026-10-26', '09:30:00', 200, 'Baik',  'Rendah', 1, 1, 1),
('2026-10-27', '09:45:00', 210, 'Baik',  'Sedang', 1, 1, 2),
('2026-10-28', '10:00:00', 205, 'Baik',  'Rendah', 1, 1, 3),
('2026-10-26', '10:10:00', 150, 'Baik',  'Rendah', 2, 2, 1),
('2026-10-27', '10:20:00', 155, 'Cukup', 'Tinggi', 2, 2, 2),
('2026-10-28', '10:05:00', 150, 'Baik',  'Sedang', 2, 2, 3),
('2026-10-26', '11:00:00', 300, 'Baik',  'Rendah', 1, 3, 1),
('2026-10-27', '11:15:00', 310, 'Baik',  'Rendah', 1, 3, 2);

ANALYZE TABLE distribusi;
