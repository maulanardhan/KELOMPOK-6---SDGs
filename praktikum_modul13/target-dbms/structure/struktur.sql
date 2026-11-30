SHOW VARIABLES LIKE 'tidb_enable_foreign_key';
SET GLOBAL tidb_enable_foreign_key = ON;   
 
CREATE DATABASE IF NOT EXISTS sigap_mbg_tidb;
USE sigap_mbg_tidb;
 
CREATE TABLE menu (
  id_menu INT PRIMARY KEY,
  nama_menu VARCHAR(100) NOT NULL,
  deskripsi TEXT,
  tanggal_menu DATE,
  detail_menu JSON
);
 
CREATE TABLE pengguna (
  id_pengguna INT PRIMARY KEY,
  nama VARCHAR(100) NOT NULL,
  username VARCHAR(50) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  peran VARCHAR(30) NOT NULL,
  id_sekolah INT NULL
);
 
CREATE TABLE sekolah_ref (id_sekolah INT PRIMARY KEY, nama_sekolah VARCHAR(100));
CREATE TABLE sppg_ref (id_sppg INT PRIMARY KEY, nama_sppg VARCHAR(100));
 
CREATE TABLE distribusi (
  id_distribusi BIGINT AUTO_RANDOM PRIMARY KEY,
  tanggal DATE NOT NULL,
  waktu_tiba TIME,
  jumlah_porsi INT,
  kondisi_makanan VARCHAR(20),
  tingkat_sisa_makanan VARCHAR(50),
  id_sppg INT NOT NULL,
  id_sekolah INT NOT NULL,
  id_menu INT NOT NULL,
  CONSTRAINT fk_distribusi_menu FOREIGN KEY (id_menu)
    REFERENCES menu(id_menu) ON DELETE RESTRICT,
  INDEX idx_distribusi_tanggal_sekolah (tanggal, id_sekolah)
);
