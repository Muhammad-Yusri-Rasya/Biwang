-- Membuat Tabel Kategori
CREATE TABLE kategori (
    id_kategori INT AUTO_INCREMENT PRIMARY KEY,
    nama_kategori VARCHAR(50),
    ikon_kategori VARCHAR(100)
);

-- Membuat Tabel Target Tabungan (Sudah diperbaiki tanpa typo)
CREATE TABLE target_tabungan (
    id_tabungan INT AUTO_INCREMENT PRIMARY KEY,
    id_user INT,
    nama_target VARCHAR(100),
    target_nominal INT,
    saldo_terkumpul INT,
    status_tercapai BOOLEAN DEFAULT 0
);

-- Membuat Tabel Transaksi
CREATE TABLE transaksi (
    id_transaksi INT AUTO_INCREMENT PRIMARY KEY,
    id_user INT,
    id_kategori INT,
    jenis_transaksi ENUM('Masuk', 'Keluar'),
    jumlah_uang INT,
    tanggal_transaksi DATETIME,
    keterangan VARCHAR(255)
);

-- Membuat Tabel Users
CREATE TABLE users (
    id_user INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100),
    password VARCHAR(20),
    role ENUM('Pelajar', 'Mahasiswa', 'Karyawan'),
    batas_pengeluaran INT,
    saldo_akhir INT
);

-- Memasukkan Data Dummy Simulasi
INSERT INTO kategori (nama_kategori, ikon_kategori) VALUES 
('Minuman', 'logo_minuman.png'),
('Kebutuhan', 'logo_kebutuhan.png');

INSERT INTO users (username, password, role, batas_pengeluaran, saldo_akhir) 
VALUES ('Yusri', 'rahasia123', 'Mahasiswa', 1500000, 2000000);

INSERT INTO transaksi (id_user, id_kategori, jenis_transaksi, jumlah_uang, tanggal_transaksi, keterangan) 
VALUES 
(1, 2, 'Keluar', 1200000, '2026-07-21 08:00:00', 'Beli Quaker Oats dan kebutuhan harian'),
(1, 1, 'Keluar', 400000, '2026-07-21 14:00:00', 'Nongkrong beli kopi');