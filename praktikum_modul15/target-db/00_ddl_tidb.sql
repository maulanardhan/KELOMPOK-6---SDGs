CREATE DATABASE IF NOT EXISTS sigap_mbg_tidb;
USE sigap_mbg_tidb;

-- Salinan referensi dari MySQL (untuk JOIN laporan)
CREATE TABLE sekolah_ref (
    id_sekolah   INT PRIMARY KEY,
    nama_sekolah VARCHAR(100) NOT NULL
);

CREATE TABLE sppg_ref (
    id_sppg   INT PRIMARY KEY,
    nama_sppg VARCHAR(100) NOT NULL
);

-- id_sekolah nullable (akun non-sekolah), password disimpan ter-hash
CREATE TABLE pengguna (
    id_pengguna INT AUTO_INCREMENT PRIMARY KEY,
    nama        VARCHAR(100) NOT NULL,
    username    VARCHAR(50)  NOT NULL UNIQUE,
    password    VARCHAR(255) NOT NULL,
    peran       VARCHAR(50),
    id_sekolah  INT NULL
);

-- detail_menu JSON berisi nilai gizi berupa angka murni
CREATE TABLE menu (
    id_menu      INT AUTO_INCREMENT PRIMARY KEY,
    nama_menu    VARCHAR(100) NOT NULL,
    deskripsi    TEXT,
    tanggal_menu DATE,
    detail_menu  JSON
);

-- PK BIGINT AUTO_RANDOM, aturan hapus RESTRICT
CREATE TABLE distribusi (
    id_distribusi        BIGINT AUTO_RANDOM PRIMARY KEY,
    tanggal              DATE NOT NULL,
    waktu_tiba           TIME,
    jumlah_porsi         INT,
    kondisi_makanan      VARCHAR(100),
    tingkat_sisa_makanan VARCHAR(50),
    id_sppg              INT NOT NULL,
    id_sekolah           INT NOT NULL,
    id_menu              INT NOT NULL,
    FOREIGN KEY (id_sppg)    REFERENCES sppg_ref(id_sppg)       ON DELETE RESTRICT,
    FOREIGN KEY (id_sekolah) REFERENCES sekolah_ref(id_sekolah) ON DELETE RESTRICT,
    FOREIGN KEY (id_menu)    REFERENCES menu(id_menu)           ON DELETE RESTRICT
);

CREATE INDEX idx_distribusi_tgl_sekolah ON distribusi(tanggal, id_sekolah);
ANALYZE TABLE distribusi;
