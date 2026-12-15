-- tidb/migrasi.sql : skema tujuan di TiDB (v7.5.1) untuk SIGAP-MBG
-- Urutan: menu -> pengguna -> sekolah_ref/sppg_ref -> distribusi
-- Sesuaikan tipe data dengan DDL asli kelompok bila berbeda.

CREATE DATABASE IF NOT EXISTS sigap_mbg_tidb;
USE sigap_mbg_tidb;

CREATE TABLE IF NOT EXISTS menu (
  id_menu      INT PRIMARY KEY,
  nama_menu    VARCHAR(100) NOT NULL,
  deskripsi    TEXT,
  tanggal_menu DATE,
  detail_menu  JSON NULL
);

CREATE TABLE IF NOT EXISTS pengguna (
  id_pengguna INT PRIMARY KEY,
  nama        VARCHAR(100) NOT NULL,
  username    VARCHAR(50)  NOT NULL UNIQUE,
  password    VARCHAR(255) NOT NULL,   -- sudah di-hash (SHA2-256)
  peran       VARCHAR(30),
  id_sekolah  INT NULL                 -- referensi logis ke sekolah di MySQL
);

CREATE TABLE IF NOT EXISTS sekolah_ref (
  id_sekolah   INT PRIMARY KEY,
  nama_sekolah VARCHAR(150) NOT NULL
);

CREATE TABLE IF NOT EXISTS sppg_ref (
  id_sppg   INT PRIMARY KEY,
  nama_sppg VARCHAR(150) NOT NULL
);

CREATE TABLE IF NOT EXISTS distribusi (
  id_distribusi        BIGINT AUTO_RANDOM PRIMARY KEY,
  tanggal              DATE NOT NULL,
  waktu_tiba           TIME,
  jumlah_porsi         INT NOT NULL,
  kondisi_makanan      VARCHAR(20),
  tingkat_sisa_makanan VARCHAR(50),
  id_sppg              INT NOT NULL,   -- referensi logis ke MySQL
  id_sekolah           INT NOT NULL,   -- referensi logis ke MySQL
  id_menu              INT NOT NULL,
  CONSTRAINT fk_distribusi_menu FOREIGN KEY (id_menu)
    REFERENCES menu (id_menu) ON DELETE RESTRICT,
  INDEX idx_distribusi_tanggal_sekolah (tanggal, id_sekolah)
);

-- Memuat data hasil ekspor MySQL (ID lama dipertahankan):
-- SET @@allow_auto_random_explicit_insert = TRUE;
-- lalu impor file hasil mysqldump / INSERT sesuai urutan di atas.

ANALYZE TABLE menu, pengguna, sekolah_ref, sppg_ref, distribusi;
