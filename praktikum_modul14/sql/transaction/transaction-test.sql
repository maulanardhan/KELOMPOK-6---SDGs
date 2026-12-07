## Transaksi Berhasil

START TRANSACTION;
UPDATE distribusi
SET jumlah_porsi = 220
WHERE id_distribusi = 1;
COMMIT;

## Transaksi Dibatalkan

START TRANSACTION;
UPDATE distribusi
SET jumlah_porsi = 999
WHERE id_distribusi = 1;
ROLLBACK;

## Beberapa Operasi

START TRANSACTION;
UPDATE distribusi
SET kondisi_makanan = 'Baik'
WHERE id_distribusi = 2;
UPDATE sekolah
SET nama_sekolah = 'SDN 02 Mojorejo'
WHERE id_sekolah = 1;
COMMIT;
