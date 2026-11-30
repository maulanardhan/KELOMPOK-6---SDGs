-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 30, 2026 at 05:21 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_distribusi_mbg`
--

-- --------------------------------------------------------

--
-- Table structure for table `distribusi`
--

CREATE TABLE `distribusi` (
  `id_distribusi` int(11) NOT NULL,
  `tanggal` date NOT NULL,
  `waktu_tiba` time DEFAULT NULL,
  `jumlah_porsi` int(11) DEFAULT NULL,
  `kondisi_makanan` varchar(100) DEFAULT NULL,
  `tingkat_sisa_makanan` varchar(50) DEFAULT NULL,
  `id_sppg` int(11) NOT NULL,
  `id_sekolah` int(11) NOT NULL,
  `id_menu` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `distribusi`
--

INSERT INTO `distribusi` (`id_distribusi`, `tanggal`, `waktu_tiba`, `jumlah_porsi`, `kondisi_makanan`, `tingkat_sisa_makanan`, `id_sppg`, `id_sekolah`, `id_menu`) VALUES
(1, '2026-10-26', '09:30:00', 190, 'Sangat Baik', 'Rendah', 1, 1, 1),
(2, '2026-10-27', '09:45:00', 210, 'Baik', 'Sedang', 1, 1, 2),
(3, '2026-10-28', '10:00:00', 205, 'Baik', 'Rendah', 1, 1, 3),
(4, '2026-10-26', '10:10:00', 150, 'Baik', 'Rendah', 2, 2, 1),
(5, '2026-10-27', '10:20:00', 155, 'Cukup', 'Tinggi', 2, 2, 2),
(6, '2026-10-28', '10:05:00', 150, 'Baik', 'Sedang', 2, 2, 3),
(7, '2026-10-26', '11:00:00', 300, 'Baik', 'Rendah', 1, 3, 1),
(8, '2026-10-27', '11:15:00', 310, 'Baik', 'Rendah', 1, 3, 2);

-- --------------------------------------------------------

--
-- Table structure for table `menu`
--

CREATE TABLE `menu` (
  `id_menu` int(11) NOT NULL,
  `nama_menu` varchar(100) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `tanggal_menu` date DEFAULT NULL,
  `detail_menu` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`detail_menu`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `menu`
--

INSERT INTO `menu` (`id_menu`, `nama_menu`, `deskripsi`, `tanggal_menu`, `detail_menu`) VALUES
(1, 'Nasi Ayam Sayur', 'Nasi, ayam goreng, tumis sayur', '2026-10-26', '{\"jenis\": \"Makanan Utama\", \"kandungan_gizi\": {\"kalori\": \"450 kkal\", \"protein\": \"30 gram\", \"karbohidrat\": \"60 gram\", \"lemak\": \"12 gram\"}, \"komposisi\": [\"Nasi\", \"Ayam\", \"Sayur\", \"Buah\"], \"alergen\": [\"Tidak diketahui\"]}'),
(2, 'Nasi Ikan Tahu', 'Nasi, ikan, tahu, lalapan', '2026-10-27', '{\r\n    \"jenis\": \"Makanan Utama\",\r\n    \"kandungan_gizi\": {\r\n        \"kalori\": \"420 kkal\",\r\n        \"protein\": \"22 gram\",\r\n        \"karbohidrat\": \"55 gram\",\r\n        \"lemak\": \"10 gram\"\r\n    },\r\n    \"komposisi\": [\r\n        \"Nasi\",\r\n        \"Ikan\",\r\n        \"Tahu\",\r\n        \"Sayuran\"\r\n    ],\r\n    \"alergen\": [\r\n        \"Ikan\",\r\n        \"Kedelai\"\r\n    ]\r\n}'),
(3, 'Nasi Telur Bayam', 'Nasi, telur, sayur bayam', '2026-10-28', '{\r\n    \"jenis\": \"Makanan Utama\",\r\n    \"kandungan_gizi\": {\r\n        \"kalori\": \"400 kkal\",\r\n        \"protein\": \"18 gram\",\r\n        \"karbohidrat\": \"58 gram\",\r\n        \"lemak\": \"9 gram\"\r\n    },\r\n    \"komposisi\": [\r\n        \"Nasi\",\r\n        \"Telur\",\r\n        \"Bayam\",\r\n        \"Buah\"\r\n    ],\r\n    \"alergen\": [\r\n        \"Telur\"\r\n    ]\r\n}'),
(4, 'Nasi Goreng Telur', 'Nasi goreng dengan telur mata sapi', '2026-10-29', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `menu_objek`
--

CREATE TABLE `menu_objek` (
  `id_objek` int(11) NOT NULL,
  `nama_menu` varchar(150) NOT NULL,
  `jenis_menu` varchar(50) NOT NULL,
  `detail_menu` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`detail_menu`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `menu_objek`
--

INSERT INTO `menu_objek` (`id_objek`, `nama_menu`, `jenis_menu`, `detail_menu`) VALUES
(1, 'Nasi Ayam Sayur', 'MenuUtama', '{\"kalori\":450,\"protein\":30,\"komposisi\":[\"Nasi\",\"Ayam\",\"Sayur\"]}'),
(2, 'Nasi Ikan Tahu', 'MenuProtein', '{\"kalori\":420,\"protein\":28,\"sumber_protein\":[\"Ikan\",\"Tahu\"]}'),
(3, 'Nasi Sayur Tempe', 'MenuVegetarian', '{\"kalori\":380,\"protein\":18,\"komposisi\":[\"Nasi\",\"Sayur\",\"Tempe\"]}');

-- --------------------------------------------------------

--
-- Table structure for table `pengguna`
--

CREATE TABLE `pengguna` (
  `id_pengguna` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `peran` varchar(50) DEFAULT NULL,
  `id_sekolah` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pengguna`
--

INSERT INTO `pengguna` (`id_pengguna`, `nama`, `username`, `password`, `peran`, `id_sekolah`) VALUES
(1, 'Titiek', 'titiek', 'titiekwati_1', 'guru', 1),
(2, 'Budi', 'Budi', 'budipangestu_2', 'guru', 2),
(3, 'Yuni', 'yuni', 'yunisanti_3', 'admin', 3),
(4, 'Tri', 'tri', 'tribudi_4', 'guru', 4);

-- --------------------------------------------------------

--
-- Table structure for table `sekolah`
--

CREATE TABLE `sekolah` (
  `id_sekolah` int(11) NOT NULL,
  `nama_sekolah` varchar(100) NOT NULL,
  `alamat` text DEFAULT NULL,
  `npsn` varchar(50) DEFAULT NULL,
  `total_porsi` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sekolah`
--

INSERT INTO `sekolah` (`id_sekolah`, `nama_sekolah`, `alamat`, `npsn`, `total_porsi`) VALUES
(1, 'SDN 02 Mojorejo Taman', 'Jl. Abdul Rahman Saleh No. 1A, Madiun', '20534262', 615),
(2, 'SDN 01 Taman', 'Jl. Kemiri No. 1', '20534131', 455),
(3, 'SMPN 4 Madiun', 'Jl. Abdul Rahman Saleh No. 3', ' 20534168', 610),
(4, 'SMAN 1 Madiun', 'Jl. Mastrip No.19', '20534125', 0);

-- --------------------------------------------------------

--
-- Table structure for table `sppg`
--

CREATE TABLE `sppg` (
  `id_sppg` int(11) NOT NULL,
  `nama_sppg` varchar(100) NOT NULL,
  `divisi` varchar(50) DEFAULT NULL,
  `wilayah` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sppg`
--

INSERT INTO `sppg` (`id_sppg`, `nama_sppg`, `divisi`, `wilayah`) VALUES
(1, 'SPPG Mojorejo', 'Distribusi', 'Kel. Mojorejo'),
(2, 'SPPG Kota Madiun Taman Demangan', 'Distribusi', 'Kel. Demangan');

-- --------------------------------------------------------

--
-- Table structure for table `umpan_balik`
--

CREATE TABLE `umpan_balik` (
  `id_umpan_balik` int(11) NOT NULL,
  `jenis` varchar(50) DEFAULT NULL,
  `isi` text NOT NULL,
  `tingkat_kepuasan` varchar(50) DEFAULT NULL,
  `tanggal` date NOT NULL,
  `id_pengguna` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `umpan_balik`
--

INSERT INTO `umpan_balik` (`id_umpan_balik`, `jenis`, `isi`, `tingkat_kepuasan`, `tanggal`, `id_pengguna`) VALUES
(1, 'Saran', 'Porsi sayur ditambah', 'Puas', '2026-10-26', 1),
(2, 'Keluhan', 'Makanan agak dingin', 'Kurang puas', '2026-10-27', 2),
(3, 'Pujian', 'Menu variatif dan enak', 'Sangat puas', '2026-10-28', 3);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `distribusi`
--
ALTER TABLE `distribusi`
  ADD PRIMARY KEY (`id_distribusi`),
  ADD KEY `id_sppg` (`id_sppg`),
  ADD KEY `id_menu` (`id_menu`),
  ADD KEY `fk_distribusi_sekolah` (`id_sekolah`),
  ADD KEY `idx_tanggal_distribusi` (`tanggal`);

--
-- Indexes for table `menu`
--
ALTER TABLE `menu`
  ADD PRIMARY KEY (`id_menu`);

--
-- Indexes for table `menu_objek`
--
ALTER TABLE `menu_objek`
  ADD PRIMARY KEY (`id_objek`);

--
-- Indexes for table `pengguna`
--
ALTER TABLE `pengguna`
  ADD PRIMARY KEY (`id_pengguna`),
  ADD UNIQUE KEY `username` (`username`),
  ADD KEY `id_sekolah` (`id_sekolah`);

--
-- Indexes for table `sekolah`
--
ALTER TABLE `sekolah`
  ADD PRIMARY KEY (`id_sekolah`);

--
-- Indexes for table `sppg`
--
ALTER TABLE `sppg`
  ADD PRIMARY KEY (`id_sppg`);

--
-- Indexes for table `umpan_balik`
--
ALTER TABLE `umpan_balik`
  ADD PRIMARY KEY (`id_umpan_balik`),
  ADD KEY `id_pengguna` (`id_pengguna`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `distribusi`
--
ALTER TABLE `distribusi`
  MODIFY `id_distribusi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `menu`
--
ALTER TABLE `menu`
  MODIFY `id_menu` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `menu_objek`
--
ALTER TABLE `menu_objek`
  MODIFY `id_objek` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `pengguna`
--
ALTER TABLE `pengguna`
  MODIFY `id_pengguna` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `sekolah`
--
ALTER TABLE `sekolah`
  MODIFY `id_sekolah` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `sppg`
--
ALTER TABLE `sppg`
  MODIFY `id_sppg` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `umpan_balik`
--
ALTER TABLE `umpan_balik`
  MODIFY `id_umpan_balik` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `distribusi`
--
ALTER TABLE `distribusi`
  ADD CONSTRAINT `distribusi_ibfk_1` FOREIGN KEY (`id_sppg`) REFERENCES `sppg` (`id_sppg`) ON DELETE CASCADE,
  ADD CONSTRAINT `distribusi_ibfk_3` FOREIGN KEY (`id_menu`) REFERENCES `menu` (`id_menu`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_distribusi_sekolah` FOREIGN KEY (`id_sekolah`) REFERENCES `sekolah` (`id_sekolah`);

--
-- Constraints for table `pengguna`
--
ALTER TABLE `pengguna`
  ADD CONSTRAINT `pengguna_ibfk_1` FOREIGN KEY (`id_sekolah`) REFERENCES `sekolah` (`id_sekolah`) ON DELETE CASCADE;

--
-- Constraints for table `umpan_balik`
--
ALTER TABLE `umpan_balik`
  ADD CONSTRAINT `umpan_balik_ibfk_1` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id_pengguna`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
