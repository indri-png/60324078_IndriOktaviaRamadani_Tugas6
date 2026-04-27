=====================
TUGAS DATABASE
=====================

A. Statistik Buku
1. Total Buku
SELECT COUNT(*) AS total_buku FROM buku;

2. Total nilai inventaris
SELECT SUM(harga * stok) AS total_nilai FROM buku;

3. Rata-rata harga
SELECT AVG(harga) AS rata_rata_harga FROM buku;

4. Buku termahal
SELECT judul, harga FROM buku ORDER BY harga DESC LIMIT 1;

5. Stok terbanyak
SELECT judul, stok FROM buku ORDER BY stok DESC LIMIT 1;

B. Filter dan Pencarian
1. Programing + harga > 100.000
SELECT * FROM buku 
WHERE kategori='Programming' AND harga < 100000;

2. Judul php atau MySQL
SELECT * FROM buku 
WHERE judul LIKE '%PHP%' OR judul LIKE '%MySQL%';

3. Buku tahun 2024
SELECT * FROM buku WHERE tahun_terbit = 2024;

4. Stok antara 5-10
SELECT * FROM buku WHERE stok BETWEEN 5 AND 10;

5. Pengarang Budi
SELECT * FROM buku WHERE pengarang='Budi Raharjo';

C. Grouping
1. Jumlah buku perkategori
SELECT kategori, COUNT(*) jumlah, SUM(stok) total_stok 
FROM buku GROUP BY kategori;

2. Rata-rata perkategori
SELECT kategori, AVG(harga) rata 
FROM buku GROUP BY kategori;

3. Nilai inventaris terbesar
SELECT kategori, SUM(harga*stok) total 
FROM buku 
GROUP BY kategori 
ORDER BY total DESC 
LIMIT 1;

D. Update
1. Naikan harga 5%
UPDATE buku SET harga = harga * 1.05 WHERE kategori='Programming';

2. Tambah stok
UPDATE buku SET stok = stok + 10 WHERE stok < 5;

E. Laporan
1. Buku perlu restock
SELECT * FROM buku WHERE stok < 5;

2. Top 5 termahal
SELECT * FROM buku ORDER BY harga DESC LIMIT 5;
