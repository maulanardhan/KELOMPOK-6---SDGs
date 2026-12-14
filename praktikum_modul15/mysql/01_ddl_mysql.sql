-- 1. Membuat basis data
DROP DATABASE IF EXISTS db_distribusi_mbg;
CREATE DATABASE db_distribusi_mbg;
USE db_distribusi_mbg;

-- 2. Entitas SEKOLAH
CREATE TABLE sekolah (
    id_sekolah INT AUTO_INCREMENT PRIMARY KEY,
    nama_sekolah VARCHAR(100) NOT NULL,
    alamat TEXT,
    npsn VARCHAR(50)
);

-- 3. Entitas PENGGUNA (Berelasi 1-N dengan SEKOLAH melalui relasi "memiliki")
CREATE TABLE pengguna (
    id_pengguna INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    peran VARCHAR(50),
    id_sekolah INT NOT NULL,
    FOREIGN KEY (id_sekolah) REFERENCES sekolah(id_sekolah) ON DELETE CASCADE
);

-- 4. Entitas SPPG
CREATE TABLE sppg (
    id_sppg INT AUTO_INCREMENT PRIMARY KEY,
    nama_sppg VARCHAR(100) NOT NULL,
    divisi VARCHAR(50),
    wilayah VARCHAR(100)
);

-- 5. Entitas MENU
CREATE TABLE menu (
    id_menu INT AUTO_INCREMENT PRIMARY KEY,
    nama_menu VARCHAR(100) NOT NULL,
    deskripsi TEXT,
    tanggal_menu DATE
);

-- 6. Entitas DISTRIBUSI
CREATE TABLE distribusi (
    id_distribusi INT AUTO_INCREMENT PRIMARY KEY,
    tanggal DATE NOT NULL,
    waktu_tiba TIME,
    jumlah_porsi INT,
    kondisi_makanan VARCHAR(100),
    tingkat_sisa_makanan VARCHAR(50),
    id_sppg INT NOT NULL,
    id_sekolah INT NOT NULL,
    id_menu INT NOT NULL,
    FOREIGN KEY (id_sppg) REFERENCES sppg(id_sppg) ON DELETE CASCADE,
    FOREIGN KEY (id_sekolah) REFERENCES sekolah(id_sekolah) ON DELETE CASCADE,
    FOREIGN KEY (id_menu) REFERENCES menu(id_menu) ON DELETE CASCADE
);

-- 7. Entitas UMPAN_BALIK
CREATE TABLE umpan_balik (
    id_umpan_balik INT AUTO_INCREMENT PRIMARY KEY,
    jenis VARCHAR(50),
    isi TEXT NOT NULL,
    tingkat_kepuasan VARCHAR(50),
    tanggal DATE NOT NULL,
    id_pengguna INT NOT NULL,
    FOREIGN KEY (id_pengguna) REFERENCES pengguna(id_pengguna) ON DELETE CASCADE
);
