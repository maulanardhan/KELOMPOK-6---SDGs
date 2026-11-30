SHOW VARIABLES LIKE 'tidb_enable_foreign_key';
SET GLOBAL tidb_enable_foreign_key = ON;   
 
CREATE DATABASE IF NOT EXISTS sigap_mbg_tidb;
USE sigap_mbg_tidb;
 
-- 1. Tabel Pengguna (password sudah di-hash, id_sekolah boleh NULL)
CREATE TABLE IF NOT EXISTS pengguna (
    id_pengguna INT PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    peran VARCHAR(30) NOT NULL,
    id_sekolah INT NULL
);

-- 2. Tabel Menu (mendukung kolom JSON detail_menu)
CREATE TABLE IF NOT EXISTS menu (
    id_menu INT PRIMARY KEY,
    nama_menu VARCHAR(100) NOT NULL,
    deskripsi TEXT,
    tanggal_menu DATE,
    detail_menu JSON
);

-- 3. Tabel Salinan Referensi Sekolah (dari MySQL)
CREATE TABLE IF NOT EXISTS sekolah_ref (
    id_sekolah INT PRIMARY KEY,
    nama_sekolah VARCHAR(150) NOT NULL
);

-- 4. Tabel Salinan Referensi SPPG (dari MySQL)
CREATE TABLE IF NOT EXISTS sppg_ref (
    id_sppg INT PRIMARY KEY,
    nama_sppg VARCHAR(150) NOT NULL
);

-- 5. Tabel Distribusi (PK AUTO_RANDOM, Indeks Gabungan, & FK RESTRICT ke menu)
CREATE TABLE IF NOT EXISTS distribusi (
    id_distribusi BIGINT PRIMARY KEY AUTO_RANDOM,
    tanggal DATE NOT NULL,
    waktu_tiba TIME NOT NULL,
    jumlah_porsi INT NOT NULL,
    kondisi_makanan VARCHAR(20),
    tingkat_sisa_makanan VARCHAR(50),
    id_sppg INT NOT NULL,
    id_sekolah INT NOT NULL,
    id_menu INT NOT NULL,
    INDEX idx_distribusi_tanggal_sekolah (tanggal, id_sekolah),
    CONSTRAINT fk_distribusi_menu FOREIGN KEY (id_menu) REFERENCES menu(id_menu) ON DELETE RESTRICT
);

