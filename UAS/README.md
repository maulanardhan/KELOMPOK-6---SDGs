# SIGAP-MBG: Migrasi Selektif MySQL ke TiDB

Sistem Informasi Pengawasan Publik dan Pelaporan Partisipatif Program Makan Bergizi Gratis (SDGs 2: Tanpa Kelaparan).
Mata kuliah Basis Data, D4 TRPL 1B, **Kelompok 6 "Windows"**.

| Nama | NIM |
|---|---|
| Ardhan Irsyad Maulana | 264311038 |
| Heksa Abdillah Al Ghofar | 264311044 |
| Keylila Edenia Vinca Susanto | 264311045 |

## Ringkasan

| | MySQL (sumber) | TiDB (tujuan) |
|---|---|---|
| Kategori | RDBMS relasional (XAMPP, port 3306) | DBMS (NewSQL / Distributed SQL) |
| Versi | [isi dari `SELECT VERSION();`] | 8.0.11-TiDB-v7.5.1 (Docker, port 4000) |
| Tabel | `pengguna`, `sekolah`, `sppg`, `menu`, `distribusi`, `umpan_balik` | `pengguna`, `menu`, `distribusi`, `sekolah`, `sppg` |
| Tetap di MySQL | `sekolah`, `sppg`, `umpan_balik` | - |

## Struktur Repositori

```
.
├── README.md
├── mysql/        skema dan data awal MySQL
├── tidb/         skema tujuan dan skrip migrasi (migrasi.sql)
├── validasi/     skrip pemeriksaan hasil migrasi (validasi.sql)
├── evidence/     screenshot bukti (SHOW CREATE TABLE, EXPLAIN, hasil migrasi)
└── docs/         diagram ERD dan alur proses
```

## Menjalankan TiDB (Docker)

1. Pastikan Docker Desktop berjalan.
2. Di folder yang berisi `docker-compose.yml`: `docker compose up -d`
3. Akses TiDB di `127.0.0.1:4000` (user `root`) dan phpMyAdmin di `http://localhost:8080`.
4. Jalankan `tidb/migrasi.sql`, lalu `validasi/validasi.sql`.
5. Mematikan: `docker compose down` (jangan memakai `-v` agar data tidak hilang).

## Bagian A: Identifikasi Kebutuhan dan Rancangan Struktur Data

### 1. Proses bisnis: pencatatan distribusi makanan MBG

**Alur**
1. SPPG menyiapkan menu harian.
2. Petugas SPPG mengirim makanan ke sekolah tujuan.
3. Makanan tiba, petugas mencatat tanggal, waktu tiba, dan jumlah porsi.
4. Kondisi makanan saat diterima dicatat.
5. Setelah makan, tingkat sisa makanan dicatat.
6. Data tersimpan di `distribusi` dan dipakai untuk laporan berbasis tanggal.

**Aktor:** petugas SPPG, petugas sekolah, admin (pengawas laporan).

**Data yang dicatat:** `tanggal`, `waktu_tiba`, `jumlah_porsi`, `kondisi_makanan`, `tingkat_sisa_makanan`, `id_sppg`, `id_sekolah`, `id_menu`.

**Aturan bisnis**
- Jumlah porsi harus lebih dari 0. [pastikan divalidasi di aplikasi]
- Setiap distribusi merujuk ke menu, sekolah, dan SPPG yang terdaftar.
- Satu catatan distribusi untuk satu sekolah dan satu menu pada satu tanggal. [pastikan sesuai aplikasi]

### 2. Struktur tabel dan relasi

| Tabel | Primary Key | Foreign Key | Alasan |
|---|---|---|---|
| `distribusi` | `id_distribusi` (`BIGINT AUTO_RANDOM`) | `id_menu` → `menu` (dalam TiDB); `id_sppg`, `id_sekolah` → referensi logis ke MySQL | Tabel transaksi yang terus bertambah, `AUTO_RANDOM` menyebar beban tulis |
| `menu` | `id_menu` | Dirujuk oleh `distribusi` | `detail_menu` bertipe JSON untuk nilai gizi yang bervariasi |
| `sekolah_ref` | `id_sekolah` | Dirujuk lewat referensi logis | Salinan id dan nama agar JOIN laporan tetap berjalan |

Tipe data penting: `tanggal` DATE, `waktu_tiba` TIME, `jumlah_porsi` INT, `kondisi_makanan` VARCHAR(20), `tingkat_sisa_makanan` VARCHAR(50), `detail_menu` JSON.

### 3. Pemetaan skema dan penyesuaian rancangan

| MySQL | TiDB | Penyesuaian |
|---|---|---|
| `distribusi` (`INT AUTO_INCREMENT`) | PK `BIGINT AUTO_RANDOM`, indeks `(tanggal, id_sekolah)` | Mencegah hotspot tulis dan mempercepat laporan per tanggal |
| `menu` (JSON) | `menu` (JSON) | Nilai gizi dibersihkan jadi angka ("450 kkal" menjadi 450) |
| `pengguna` | `pengguna` | Password di-hash (SHA2-256), `id_sekolah` nullable |
| `sekolah`, `sppg` | `sekolah_ref`, `sppg_ref` | Hanya id dan nama, disinkronkan berkala |
| `ON DELETE CASCADE` | `RESTRICT` | FK di TiDB v7.5.1 masih eksperimental |
| FK lintas DBMS | Referensi logis | Divalidasi di aplikasi atau ETL |

## ERD

```mermaid
erDiagram
    MENU ||--o{ DISTRIBUSI : "FK di TiDB"
    PENGGUNA {
        int id_pengguna PK
        string username UK
        int id_sekolah "nullable, referensi logis"
    }
    MENU {
        int id_menu PK
        json detail_menu
    }
    DISTRIBUSI {
        bigint id_distribusi PK "AUTO_RANDOM"
        date tanggal
        int jumlah_porsi
        int id_sppg "referensi logis ke MySQL"
        int id_sekolah "referensi logis ke MySQL"
        int id_menu FK
    }
```

Relasi `distribusi` ke `sekolah` dan `sppg`, `pengguna` ke `sekolah`, serta `umpan_balik` ke `pengguna` melintasi dua DBMS dan dijaga lewat salinan referensi serta validasi aplikasi atau ETL (digambarkan sebagai garis putus-putus di `docs/`).

## Validasi Migrasi

Jalankan `validasi/validasi.sql` di MySQL dan TiDB, lalu bandingkan hasilnya. Jumlah baris dan total `SUM(jumlah_porsi)` harus sama.

## Catatan

- Foreign key TiDB v7.5.1 masih eksperimental, dan TiDB tidak mendukung trigger.
- Jangan menyimpan password asli atau kredensial di repositori.
