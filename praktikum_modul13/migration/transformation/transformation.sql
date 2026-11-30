SET @@allow_auto_random_explicit_insert = true;

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` (`id_menu`, `nama_menu`, `deskripsi`, `tanggal_menu`, `detail_menu`) VALUES (1,'Nasi Ayam Sayur','Nasi, ayam goreng, tumis sayur','2026-10-26','{\"jenis\": \"Makanan Utama\", \"kandungan_gizi\": {\"kalori\": \"450 kkal\", \"protein\": \"30 gram\", \"karbohidrat\": \"60 gram\", \"lemak\": \"12 gram\"}, \"komposisi\": [\"Nasi\", \"Ayam\", \"Sayur\", \"Buah\"], \"alergen\": [\"Tidak diketahui\"]}'),(2,'Nasi Ikan Tahu','Nasi, ikan, tahu, lalapan','2026-10-27','{\r\n    \"jenis\": \"Makanan Utama\",\r\n    \"kandungan_gizi\": {\r\n        \"kalori\": \"420 kkal\",\r\n        \"protein\": \"22 gram\",\r\n        \"karbohidrat\": \"55 gram\",\r\n        \"lemak\": \"10 gram\"\r\n    },\r\n    \"komposisi\": [\r\n        \"Nasi\",\r\n        \"Ikan\",\r\n        \"Tahu\",\r\n        \"Sayuran\"\r\n    ],\r\n    \"alergen\": [\r\n        \"Ikan\",\r\n        \"Kedelai\"\r\n    ]\r\n}'),(3,'Nasi Telur Bayam','Nasi, telur, sayur bayam','2026-10-28','{\r\n    \"jenis\": \"Makanan Utama\",\r\n    \"kandungan_gizi\": {\r\n        \"kalori\": \"400 kkal\",\r\n        \"protein\": \"18 gram\",\r\n        \"karbohidrat\": \"58 gram\",\r\n        \"lemak\": \"9 gram\"\r\n    },\r\n    \"komposisi\": [\r\n        \"Nasi\",\r\n        \"Telur\",\r\n        \"Bayam\",\r\n        \"Buah\"\r\n    ],\r\n    \"alergen\": [\r\n        \"Telur\"\r\n    ]\r\n}'),(4,'Nasi Goreng Telur','Nasi goreng dengan telur mata sapi','2026-10-29',NULL);
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;

/*!40000 ALTER TABLE `distribusi` DISABLE KEYS */;
INSERT INTO `distribusi` (`id_distribusi`, `tanggal`, `waktu_tiba`, `jumlah_porsi`, `kondisi_makanan`, `tingkat_sisa_makanan`, `id_sppg`, `id_sekolah`, `id_menu`) VALUES (1,'2026-10-26','09:30:00',190,'Sangat Baik','Rendah',1,1,1),(2,'2026-10-27','09:45:00',210,'Baik','Sedang',1,1,2),(3,'2026-10-28','10:00:00',205,'Baik','Rendah',1,1,3),(4,'2026-10-26','10:10:00',150,'Baik','Rendah',2,2,1),(5,'2026-10-27','10:20:00',155,'Cukup','Tinggi',2,2,2),(6,'2026-10-28','10:05:00',150,'Baik','Sedang',2,2,3),(7,'2026-10-26','11:00:00',300,'Baik','Rendah',1,3,1),(8,'2026-10-27','11:15:00',310,'Baik','Rendah',1,3,2);
/*!40000 ALTER TABLE `distribusi` ENABLE KEYS */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- 1. Penambahan izin eksplisit untuk kolom AUTO_RANDOM pada tabel distribusi:
SET @@allow_auto_random_explicit_insert = true;

-- 2. Pembersihan nilai gizi pada kolom JSON detail_menu (contoh: "450 kkal" -> 450):
UPDATE menu SET detail_menu = JSON_SET(detail_menu, '$.kalori', 450) WHERE id_menu = 1;

