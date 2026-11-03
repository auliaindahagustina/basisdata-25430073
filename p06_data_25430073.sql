
USE toko_073;

-- ==================================================
-- MODUL 6: DATA TOKO DARING AULIA INDAH
-- NIM: 25430073
-- ==================================================

-- 1. DATA PELANGGAN
INSERT INTO pelanggan
(id_pelanggan, nama_pelanggan, no_hp_pelanggan,
 email_pelanggan, alamat_pelanggan, poin_loyalitas)
VALUES
('PLG001', 'Andi Saputra', '081234567801', 'andi@gmail.com', 'Jl. Melati No. 10, Bandar Lampung', 100),
('PLG002', 'Budi Santoso', '081234567802', 'budi@gmail.com', 'Jl. Mawar No. 12, Bandar Lampung', 50),
('PLG003', 'Citra Amelia', '081234567803', 'citra@gmail.com', 'Jl. Kenanga No. 5, Metro', 75),
('PLG004', 'Dewi Anggraini', '081234567804', 'dewi@gmail.com', 'Jl. Diponegoro No. 8, Bandar Lampung', 120),
('PLG005', 'Eko Pratama', '081234567805', 'eko@gmail.com', 'Jl. Ahmad Yani No. 15, Metro', 25);

-- 2. DATA BARANG
INSERT INTO barang
(kode_barang, nama_barang, kategori_barang,
 harga_barang, stok_barang, batas_minimum_stok)
VALUES
('BRG001', 'Mouse Wireless', 'Elektronik', 85000, 30, 5),
('BRG002', 'Keyboard Mechanical', 'Elektronik', 250000, 20, 5),
('BRG003', 'Flashdisk 32GB', 'Aksesoris', 65000, 40, 10),
('BRG004', 'Headset', 'Elektronik', 120000, 15, 5),
('BRG005', 'Mouse Pad', 'Aksesoris', 30000, 50, 10);

-- 3. DATA PESANAN
INSERT INTO pesanan
(no_pesanan, id_pelanggan, tanggal_pesanan,
 status_pesanan, alamat_pengiriman, ongkos_kirim)
VALUES
('PSN001', 'PLG001', '2026-10-01 09:00:00', 'Selesai', 'Jl. Melati No. 10, Bandar Lampung', 15000),
('PSN002', 'PLG002', '2026-10-01 10:30:00', 'Selesai', 'Jl. Mawar No. 12, Bandar Lampung', 15000),
('PSN003', 'PLG003', '2026-10-01 13:00:00', 'Selesai', 'Jl. Kenanga No. 5, Metro', 20000),
('PSN004', 'PLG004', '2026-10-02 08:30:00', 'Selesai', 'Jl. Diponegoro No. 8, Bandar Lampung', 15000),
('PSN005', 'PLG005', '2026-10-02 11:00:00', 'Selesai', 'Jl. Ahmad Yani No. 15, Metro', 20000),
('PSN006', 'PLG001', '2026-10-02 14:00:00', 'Selesai', 'Jl. Melati No. 10, Bandar Lampung', 15000),
('PSN007', 'PLG002', '2026-10-03 09:15:00', 'Selesai', 'Jl. Mawar No. 12, Bandar Lampung', 15000),
('PSN008', 'PLG003', '2026-10-03 10:45:00', 'Selesai', 'Jl. Kenanga No. 5, Metro', 20000),
('PSN009', 'PLG004', '2026-10-03 13:30:00', 'Selesai', 'Jl. Diponegoro No. 8, Bandar Lampung', 15000),
('PSN010', 'PLG005', '2026-10-03 15:00:00', 'Selesai', 'Jl. Ahmad Yani No. 15, Metro', 20000);

-- 4. DATA DETAIL PESANAN
INSERT INTO detail_pesanan
(no_pesanan, kode_barang, qty, harga_saat_transaksi)
VALUES
('PSN001', 'BRG001', 2, 85000),
('PSN002', 'BRG002', 1, 250000),
('PSN003', 'BRG003', 2, 65000),
('PSN004', 'BRG004', 1, 120000),
('PSN005', 'BRG005', 3, 30000),
('PSN006', 'BRG001', 1, 85000),
('PSN007', 'BRG002', 2, 250000),
('PSN008', 'BRG003', 1, 65000),
('PSN009', 'BRG004', 2, 120000),
('PSN010', 'BRG005', 2, 30000);

-- 5. DATA PEMBAYARAN
INSERT INTO pembayaran
(id_pembayaran, no_pesanan, tanggal_pembayaran,
 metode_pembayaran, jumlah_pembayaran, status_pembayaran)
VALUES
('BYR001', 'PSN001', '2026-10-01 09:15:00', 'Transfer', 200000, 'Dikonfirmasi'),
('BYR002', 'PSN002', '2026-10-01 10:45:00', 'Transfer', 265000, 'Dikonfirmasi'),
('BYR003', 'PSN003', '2026-10-01 13:15:00', 'E-Wallet', 150000, 'Dikonfirmasi'),
('BYR004', 'PSN004', '2026-10-02 08:45:00', 'Transfer', 135000, 'Dikonfirmasi'),
('BYR005', 'PSN005', '2026-10-02 11:15:00', 'COD', 110000, 'Dikonfirmasi'),
('BYR006', 'PSN006', '2026-10-02 14:15:00', 'E-Wallet', 100000, 'Dikonfirmasi'),
('BYR007', 'PSN007', '2026-10-03 09:30:00', 'Transfer', 515000, 'Dikonfirmasi'),
('BYR008', 'PSN008', '2026-10-03 11:00:00', 'E-Wallet', 85000, 'Dikonfirmasi'),
('BYR009', 'PSN009', '2026-10-03 13:45:00', 'Transfer', 255000, 'Dikonfirmasi'),
('BYR010', 'PSN010', '2026-10-03 15:15:00', 'COD', 80000, 'Dikonfirmasi');

-- 6. DATA PENGIRIMAN
INSERT INTO pengiriman
(id_pengiriman, no_pesanan, jasa_pengiriman,
 nomor_resi, status_pengiriman)
VALUES
('KRM001', 'PSN001', 'JNE', 'JNE0010001', 'Terkirim'),
('KRM002', 'PSN002', 'J&T', 'JT0020002', 'Terkirim'),
('KRM003', 'PSN003', 'SiCepat', 'SC0030003', 'Terkirim'),
('KRM004', 'PSN004', 'JNE', 'JNE0040004', 'Terkirim'),
('KRM005', 'PSN005', 'J&T', 'JT0050005', 'Terkirim'),
('KRM006', 'PSN006', 'SiCepat', 'SC0060006', 'Terkirim'),
('KRM007', 'PSN007', 'JNE', 'JNE0070007', 'Terkirim'),
('KRM008', 'PSN008', 'J&T', 'JT0080008', 'Terkirim'),
('KRM009', 'PSN009', 'SiCepat', 'SC0090009', 'Terkirim'),
('KRM010', 'PSN010', 'JNE', 'JNE0100010', 'Terkirim');
