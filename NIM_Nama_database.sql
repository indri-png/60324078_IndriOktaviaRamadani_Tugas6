-- =========================================
-- DATABASE PERPUSTAKAAN LENGKAP
-- =========================================

-- 1. CREATE DATABASE
CREATE DATABASE perpustakaan_lengkap;
USE perpustakaan_lengkap;

-- =========================================
-- 2. TABEL KATEGORI BUKU
-- =========================================
CREATE TABLE kategori_buku (
    id_kategori INT AUTO_INCREMENT PRIMARY KEY,
    nama_kategori VARCHAR(50) NOT NULL UNIQUE,
    deskripsi TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================================
-- 3. TABEL PENERBIT
-- =========================================
CREATE TABLE penerbit (
    id_penerbit INT AUTO_INCREMENT PRIMARY KEY,
    nama_penerbit VARCHAR(100) NOT NULL,
    alamat TEXT,
    telepon VARCHAR(15),
    email VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================================
-- 4. TABEL BUKU (RELASI)
-- =========================================
CREATE TABLE buku (
    id_buku INT AUTO_INCREMENT PRIMARY KEY,
    kode_buku VARCHAR(20) UNIQUE,
    judul VARCHAR(200),
    id_kategori INT,
    id_penerbit INT,
    pengarang VARCHAR(100),
    tahun_terbit INT,
    harga DECIMAL(10,2),
    stok INT,
    FOREIGN KEY (id_kategori) REFERENCES kategori_buku(id_kategori),
    FOREIGN KEY (id_penerbit) REFERENCES penerbit(id_penerbit)
);

-- =========================================
-- 5. INSERT DATA KATEGORI
-- =========================================
INSERT INTO kategori_buku (nama_kategori, deskripsi) VALUES
('Programming', 'Buku coding'),
('Database', 'Buku database'),
('Web Design', 'Desain web'),
('Networking', 'Jaringan'),
('AI', 'Artificial Intelligence');

-- =========================================
-- 6. INSERT DATA PENERBIT
-- =========================================
INSERT INTO penerbit (nama_penerbit, alamat, telepon, email) VALUES
('Informatika', 'Bandung', '081111', 'info@inf.com'),
('Erlangga', 'Jakarta', '082222', 'info@erl.com'),
('Andi', 'Yogyakarta', '083333', 'info@andi.com'),
('Gramedia', 'Jakarta', '084444', 'info@gram.com'),
('Graha Ilmu', 'Yogyakarta', '085555', 'info@graha.com');

-- =========================================
-- 7. INSERT DATA BUKU (15 DATA)
-- =========================================
INSERT INTO buku (kode_buku, judul, id_kategori, id_penerbit, pengarang, tahun_terbit, harga, stok) VALUES
('BK-001','Pemrograman PHP Dasar',1,1,'Budi Raharjo',2023,75000,10),
('BK-002','Belajar MySQL',2,5,'Andi Nugroho',2022,90000,5),
('BK-003','Web Design Modern',3,3,'Dedi Santoso',2023,85000,7),
('BK-004','Jaringan Komputer',4,2,'Rina Wijaya',2021,95000,3),
('BK-005','Dasar AI',5,4,'Siti Aminah',2024,120000,6),

('BK-006','Laravel Advanced',1,1,'Budi Raharjo',2024,125000,8),
('BK-007','PostgreSQL Lanjut',2,5,'Ahmad Yani',2023,115000,6),
('BK-008','UI UX Design',3,3,'Dedi Santoso',2022,80000,9),
('BK-009','Keamanan Jaringan',4,2,'Rina Wijaya',2023,110000,4),
('BK-010','Machine Learning',5,4,'Siti Aminah',2024,130000,5),

('BK-011','JavaScript Modern',1,1,'Budi Raharjo',2023,85000,12),
('BK-012','Database Oracle',2,5,'Andi Nugroho',2021,100000,3),
('BK-013','HTML CSS Lengkap',3,3,'Dedi Santoso',2022,78000,11),
('BK-014','Cisco Networking',4,2,'Rina Wijaya',2023,140000,2),
('BK-015','Deep Learning',5,4,'Siti Aminah',2024,150000,4);

-- =========================================
-- 8. QUERY JOIN
-- =========================================

-- 1. Buku + kategori + penerbit
SELECT 
    b.judul,
    k.nama_kategori,
    p.nama_penerbit
FROM buku b
JOIN kategori_buku k ON b.id_kategori = k.id_kategori
JOIN penerbit p ON b.id_penerbit = p.id_penerbit;

-- 2. Jumlah buku per kategori
SELECT k.nama_kategori, COUNT(*) jumlah
FROM buku b
JOIN kategori_buku k ON b.id_kategori = k.id_kategori
GROUP BY k.nama_kategori;

-- 3. Jumlah buku per penerbit
SELECT p.nama_penerbit, COUNT(*) jumlah
FROM buku b
JOIN penerbit p ON b.id_penerbit = p.id_penerbit
GROUP BY p.nama_penerbit;