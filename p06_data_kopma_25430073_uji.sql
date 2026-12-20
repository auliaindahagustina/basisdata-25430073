
-- =====================================================
-- MODUL 6: DATA KOPERASI MAHASISWA (KOPMA)
-- NIM  : 25430073
-- KELAS: C
-- DATABASE: kopma_073
-- =====================================================

USE kopma_073_uji;

-- =====================================================
-- D.1 DATA INDUK
-- =====================================================

-- 1. DATA PETUGAS (10 DATA)

INSERT INTO petugas
(kode_petugas, nama_petugas, peran_petugas)
VALUES
('K01', 'Dimas', 'kasir'),
('K02', 'Sari', 'kasir'),
('K03', 'Rina', 'kasir'),
('G01', 'Joko', 'gudang'),
('P01', 'Ketua Kopma', 'ketua'),
('K04', 'Andi', 'kasir'),
('K05', 'Maya', 'kasir'),
('G02', 'Bambang', 'gudang'),
('K06', 'Dewi', 'kasir'),
('G03', 'Rudi', 'gudang');


-- 2. DATA BARANG (10 DATA)

INSERT INTO barang
(kode_barang, nama_barang, kategori_barang,
 harga_jual_barang, stok_barang, stok_min_barang)
VALUES
('ATK-001', 'Pulpen Gel 0.5', 'ATK', 4000, 120, 20),
('ATK-002', 'Buku Tulis 58', 'ATK', 6500, 80, 20),
('MNM-001', 'Air Mineral 600', 'minuman', 4000, 48, 24),
('MKN-001', 'Roti Cokelat', 'makanan', 5000, 60, 10),
('ATK-003', 'Pensil 2B', 'ATK', 3000, 100, 20),
('ATK-004', 'Penghapus', 'ATK', 2000, 75, 15),
('MNM-002', 'Teh Kotak', 'minuman', 5000, 50, 15),
('MKN-002', 'Biskuit Cokelat', 'makanan', 7000, 40, 10),
('ATK-005', 'Penggaris 30 cm', 'ATK', 4500, 65, 15),
('MNM-003', 'Susu UHT', 'minuman', 6000, 45, 12);


-- 3. DATA ANGGOTA (10 DATA)

INSERT INTO anggota
(no_anggota, nim_anggota, nama_anggota,
 prodi_anggota, no_hp_anggota, status_anggota,
 tgl_daftar_anggota)
VALUES
('A00001', '2301010123', 'Andi Saputra',
 'Sistem Informasi', '081234567801', 'aktif', '2024-09-10'),

('A00002', '2301010124', 'Budi Santoso',
 'Informatika', '081234567802', 'aktif', '2025-02-15'),

('A00003', '2301010125', 'Citra Lestari',
 'Sistem Informasi', '081234567803', 'nonaktif', '2024-05-20'),

('A00004', '2301010126', 'Dewi Anggraini',
 'Manajemen', '081234567804', 'aktif', '2025-03-12'),

('A00005', '2301010127', 'Eko Prasetyo',
 'Informatika', '081234567805', 'aktif', '2025-04-18'),

('A00006', '2301010128', 'Fitri Amelia',
 'Sistem Informasi', '081234567806', 'aktif', '2025-06-21'),

('A00007', '2301010129', 'Gilang Ramadhan',
 'Manajemen', '081234567807', 'aktif', '2025-07-09'),

('A00008', '2301010130', 'Hana Putri',
 'Informatika', '081234567808', 'nonaktif', '2024-11-15'),

('A00009', '2301010131', 'Indra Kurniawan',
 'Sistem Informasi', '081234567809', 'aktif', '2026-01-10'),

('A00010', '2301010132', 'Jihan Safitri',
 'Manajemen', '081234567810', 'aktif', '2026-02-05');


-- 4. DATA PEMASOK (10 DATA)

INSERT INTO pemasok
(nama_pemasok, telepon_pemasok, alamat_pemasok)
VALUES
('CV Sumber Makmur', '081234567811', 'Metro'),
('PT Berkah Sejahtera', '081234567812', 'Bandar Lampung'),
('CV Mitra Niaga', '081234567813', 'Lampung Tengah'),
('Toko Jaya Abadi', '081234567814', 'Metro'),
('PT Sinar Pangan', '081234567815', 'Bandar Lampung'),
('CV Aneka ATK', '081234567816', 'Pringsewu'),
('UD Maju Bersama', '081234567817', 'Metro'),
('PT Indo Minuman', '081234567818', 'Lampung Selatan'),
('CV Cipta Usaha', '081234567819', 'Lampung Timur'),
('Toko Sejahtera', '081234567820', 'Bandar Lampung');


-- =====================================================
-- D.2 DATA TRANSAKSI PENJUALAN
-- =====================================================

-- 5. DATA PENJUALAN (10 DATA)

INSERT INTO penjualan
(no_nota_penjualan, tgl_penjualan, id_petugas,
 id_anggota, bayar_penjualan)
VALUES
('PJ-2609-0142', '2026-09-24 10:15:00', 3, 1, 30000),
('PJ-2609-0143', '2026-09-24 11:20:00', 1, 2, 6500),
('PJ-2609-0144', '2026-09-25 09:30:00', 2, 4, 5000),
('PJ-2609-0145', '2026-09-25 13:10:00', 6, 5, 3000),
('PJ-2609-0146', '2026-09-26 08:45:00', 7, 6, 4000),
('PJ-2609-0147', '2026-09-26 10:00:00', 8, 7, 7000),
('PJ-2609-0148', '2026-09-27 11:15:00', 9, NULL, 4500),
('PJ-2609-0149', '2026-09-27 14:20:00', 4, 9, 6000),
('PJ-2609-0150', '2026-09-28 09:00:00', 5, 10, 5000),
('PJ-2609-0151', '2026-09-28 15:30:00', 10, NULL, 2000);


-- 6. DETAIL PENJUALAN (12 DATA)

INSERT INTO detail_penjualan
(id_penjualan, id_barang,
 qty_detail_penjualan, harga_satuan_detail_penjualan)
VALUES
(1, 1, 3, 4000),
(1, 2, 2, 6500),
(1, 4, 1, 5000),
(2, 2, 1, 6500),
(3, 4, 1, 5000),
(4, 5, 1, 3000),
(5, 3, 1, 4000),
(6, 8, 1, 7000),
(7, 9, 1, 4500),
(8, 10, 1, 6000),
(9, 7, 1, 5000),
(10, 6, 1, 2000);


-- =====================================================
-- DATA TRANSAKSI PEMBELIAN
-- =====================================================

-- 7. DATA PEMBELIAN (10 DATA)

INSERT INTO pembelian
(no_faktur_pembelian, tgl_pembelian,
 id_pemasok, status_pembelian)
VALUES
('PB-2609-0001', '2026-09-01', 1, 'diterima'),
('PB-2609-0002', '2026-09-03', 2, 'diterima'),
('PB-2609-0003', '2026-09-05', 3, 'dipesan'),
('PB-2609-0004', '2026-09-07', 4, 'diterima'),
('PB-2609-0005', '2026-09-09', 5, 'diterima'),
('PB-2609-0006', '2026-09-11', 6, 'dipesan'),
('PB-2609-0007', '2026-09-13', 7, 'diterima'),
('PB-2609-0008', '2026-09-15', 8, 'diterima'),
('PB-2609-0009', '2026-09-17', 9, 'dipesan'),
('PB-2609-0010', '2026-09-19', 10, 'diterima');


-- 8. DETAIL PEMBELIAN (10 DATA)

INSERT INTO detail_pembelian
(id_pembelian, id_barang,
 qty_detail_pembelian, harga_beli_detail_pembelian)
VALUES
(1, 1, 50, 3000),
(2, 2, 40, 5000),
(3, 3, 30, 3000),
(4, 4, 25, 3500),
(5, 5, 40, 2000),
(6, 6, 30, 1200),
(7, 7, 25, 3500),
(8, 8, 20, 5000),
(9, 9, 30, 3000),
(10, 10, 25, 4500);


-- =====================================================
-- PEMERIKSAAN JUMLAH DATA
-- =====================================================

SELECT 'petugas' AS nama_tabel, COUNT(*) AS jumlah_data
FROM petugas
UNION ALL
SELECT 'barang', COUNT(*) FROM barang
UNION ALL
SELECT 'anggota', COUNT(*) FROM anggota
UNION ALL
SELECT 'pemasok', COUNT(*) FROM pemasok
UNION ALL
SELECT 'penjualan', COUNT(*) FROM penjualan
UNION ALL
SELECT 'detail_penjualan', COUNT(*) FROM detail_penjualan
UNION ALL
SELECT 'pembelian', COUNT(*) FROM pembelian
UNION ALL
SELECT 'detail_pembelian', COUNT(*) FROM detail_pembelian;

