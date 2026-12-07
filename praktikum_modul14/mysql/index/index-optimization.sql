-- Pembuatan indeks pada tabel distribusi
CREATE INDEX idx_distribusi_tanggal
ON distribusi(tanggal);

CREATE INDEX idx_distribusi_sekolah
ON distribusi(id_sekolah);

CREATE INDEX idx_uji_tanggal
ON distribusi(tanggal);

CREATE INDEX idx_uji_sekolah
ON distribusi(id_sekolah);

-- Covering index untuk filter tanggal & id_sekolah serta agregasi jumlah_porsi
CREATE INDEX idx_uji_tgl_sekolah_porsi
ON distribusi(tanggal, id_sekolah, jumlah_porsi);

-- Pembaruan statistik dan pemeriksaan indeks
ANALYZE TABLE distribusi;
SHOW INDEX FROM distribusi;
