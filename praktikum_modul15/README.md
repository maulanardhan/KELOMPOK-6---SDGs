# SIGAP-MBG (Sistem Informasi Gizi dan Distribusi Makan Bergizi Gratis)
**Tema:** SDGs 2 — Tanpa Kelaparan  
**Kelompok:** Kelompok 6 Windows (Kelas 1B — D4 Teknologi Rekayasa Perangkat Lunak)  
**Anggota:**
1. Ardhan Irsyad Maulana (264311038)
2. Heksa Abdillah Al Ghofar (264311044)
3. Keylila Edenia Vinca Susanto (264311045)

---

## Ringkasan Proses Bisnis & Rancangan
Sistem **SIGAP-MBG** mengelola alur distribusi makanan bergizi gratis dari dapur penyedia (SPPG) ke sekolah penerima manfaat:
1. **Manajemen Master Sekolah & SPPG:** Pendataan profil dapur penyedia (`sppg`) dan sekolah penerima (`sekolah`).
2. **Manajemen Akun & Peran Pengguna:** Pengelolaan hak akses petugas lapangan dan admin (`pengguna`).
3. **Penyusunan Menu & Informasi Gizi:** Pencatatan jadwal menu harian beserta kandungan kalori/gizi (`menu`).
4. **Pencatatan & Pemantauan Distribusi MBG:** Transaksi utama pengiriman harian, waktu tiba, jumlah porsi, dan kondisi makanan (`distribusi`).
5. **Pelaporan Umpan Balik & Kepuasan:** Evaluasi layanan oleh pengguna (`umpan_balik`).

## Arsitektur Migrasi DBMS
* **DBMS Sumber:** MySQL
* **DBMS Tujuan:** TiDB Community Edition (`8.0.11-TiDB-v7.5.1`, kategori *NewSQL / Distributed SQL*) berjalan di Docker (Port `4000`) dan dikelola via phpMyAdmin.

## Struktur Direktori
```text
praktikum-basis-data/
├── README.md                          # Ringkasan proses bisnis, rancangan, & panduan jalan
├── design/                            # Diagram/rancangan basis data berbasis proses bisnis
├── mysql/                             # Skrip DDL & data uji MySQL/MariaDB
├── target-db/                         # Struktur, data migrasi, & skrip CRUD (SELECT/INSERT/UPDATE/DELETE)
├── evidence/                          # Screenshot bukti unjuk kerja CRUD DBMS tujuan
└── docs/
    └── lembar_kerja_modul_15.md       # Dokumentasi lembar kerja Modul 15
```

## Panduan Menjalankan Proyek
1. **Jalankan Cluster TiDB di Docker:** Pastikan container `PD`, `TiKV`, `TiDB` (port `4000`), dan `phpMyAdmin` aktif dalam satu jaringan Docker yang sama.
2. **Inisialisasi Skema & Data:** Jalankan skrip DDL dan data awal dari folder `target-db/` ke dalam database `backup_db_MBG` pada TiDB.
3. **Pengujian CRUD & Multinode:** Jalankan kueri pengujian dari `target-db/crud_test.sql` satu per satu di tab SQL phpMyAdmin atau MySQL CLI.

