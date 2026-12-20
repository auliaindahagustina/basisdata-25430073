
-- =====================================================
-- MODUL 7: MILESTONE 7 - KUMPULAN KUERI SQL
-- Nama  : Aulia Indah Agustina
-- NIM   : 25430073
-- Kelas : C
-- Basis Data : kopma_073
-- =====================================================

USE kopma_073;

-- =====================================================
-- KI-01: Menampilkan barang yang masih tersedia
-- Pertanyaan sehari-hari:
-- Barang apa saja yang masih tersedia untuk dijual?
-- Hasil yang diharapkan:
-- Daftar barang dengan stok lebih dari 0,
-- diurutkan berdasarkan nama barang.
-- =====================================================

-- Kueri 1
SELECT
    kode_barang,
    nama_barang,
    stok_barang,
    harga_jual_barang
FROM barang
WHERE stok_barang > 0
ORDER BY nama_barang ASC;


-- =====================================================
-- KI-01: Menampilkan barang berdasarkan kategori
-- Pertanyaan sehari-hari:
-- Barang ATK apa saja yang tersedia di koperasi?
-- Hasil yang diharapkan:
-- Daftar barang dengan kategori ATK.
-- =====================================================

-- Kueri 2
SELECT
    kode_barang,
    nama_barang,
    kategori_barang,
    stok_barang
FROM barang
WHERE kategori_barang = 'ATK'
ORDER BY nama_barang ASC;


-- =====================================================
-- KI-01: Menampilkan barang berdasarkan harga
-- Pertanyaan sehari-hari:
-- Barang apa saja yang memiliki harga lebih dari Rp5.000?
-- Hasil yang diharapkan:
-- Daftar barang dengan harga jual di atas Rp5.000,
-- diurutkan dari harga tertinggi.
-- =====================================================

-- Kueri 3
SELECT
    kode_barang,
    nama_barang,
    harga_jual_barang
FROM barang
WHERE harga_jual_barang > 5000
ORDER BY harga_jual_barang DESC;


-- =====================================================
-- KI-01: Menampilkan barang dalam rentang harga
-- Pertanyaan sehari-hari:
-- Barang apa saja yang harganya antara Rp4.000 dan Rp6.000?
-- Hasil yang diharapkan:
-- Daftar barang dengan harga dalam rentang tersebut.
-- =====================================================

-- Kueri 4
SELECT
    kode_barang,
    nama_barang,
    harga_jual_barang
FROM barang
WHERE harga_jual_barang BETWEEN 4000 AND 6000
ORDER BY harga_jual_barang ASC;


-- =====================================================
-- KI-01: Menampilkan barang dari beberapa kategori
-- Pertanyaan sehari-hari:
-- Barang makanan dan minuman apa saja yang tersedia?
-- Hasil yang diharapkan:
-- Daftar barang dengan kategori makanan atau minuman.
-- =====================================================

-- Kueri 5
SELECT
    kode_barang,
    nama_barang,
    kategori_barang,
    stok_barang
FROM barang
WHERE kategori_barang IN ('makanan', 'minuman')
ORDER BY kategori_barang ASC, nama_barang ASC;


-- =====================================================
-- KI-05: Menampilkan barang dengan stok di bawah minimum
-- Pertanyaan sehari-hari:
-- Barang apa saja yang stoknya sudah di bawah batas minimum?
-- Hasil yang diharapkan:
-- Daftar barang yang stoknya kurang dari stok minimum.
-- =====================================================

-- Kueri 6
SELECT
    kode_barang,
    nama_barang,
    stok_barang,
    stok_min_barang
FROM barang
WHERE stok_barang < stok_min_barang
ORDER BY stok_barang ASC;


-- =====================================================
-- KI-01: Menampilkan barang dengan stok lebih dari 50
-- Pertanyaan sehari-hari:
-- Barang apa saja yang memiliki stok lebih dari 50?
-- Hasil yang diharapkan:
-- Daftar barang dengan jumlah stok di atas 50.
-- =====================================================

-- Kueri 7
SELECT
    kode_barang,
    nama_barang,
    stok_barang
FROM barang
WHERE stok_barang > 50
ORDER BY stok_barang DESC;


-- =====================================================
-- KI-01: Mengelompokkan kondisi stok menggunakan CASE
-- Pertanyaan sehari-hari:
-- Bagaimana kondisi stok setiap barang dibandingkan
-- dengan batas stok minimumnya?
-- Hasil yang diharapkan:
-- Daftar barang dengan keterangan stok aman atau
-- stok di bawah minimum.
-- =====================================================

-- Kueri 8
SELECT
    kode_barang,
    nama_barang,
    stok_barang,
    stok_min_barang,
    CASE
        WHEN stok_barang < stok_min_barang
            THEN 'Stok di bawah minimum'
        ELSE 'Stok aman'
    END AS keterangan_stok
FROM barang
ORDER BY nama_barang ASC;


-- =====================================================
-- KI-01: Mengubah nama barang menjadi huruf kapital
-- Pertanyaan sehari-hari:
-- Bagaimana menampilkan nama barang dengan huruf kapital?
-- Hasil yang diharapkan:
-- Nama barang ditampilkan menggunakan huruf kapital.
-- =====================================================

-- Kueri 9
SELECT
    kode_barang,
    UPPER(nama_barang) AS nama_barang,
    kategori_barang,
    harga_jual_barang
FROM barang
ORDER BY nama_barang ASC;


-- =====================================================
-- KI-01: Menampilkan harga dengan format Rupiah
-- Pertanyaan sehari-hari:
-- Bagaimana menampilkan harga barang dalam format Rupiah?
-- Hasil yang diharapkan:
-- Daftar barang beserta harga yang diberi awalan Rp
-- dan pemisah ribuan.
-- =====================================================

-- Kueri 10
SELECT
    kode_barang,
    nama_barang,
    CONCAT('Rp', FORMAT(harga_jual_barang, 0, 'id_ID')) AS harga
FROM barang
ORDER BY harga_jual_barang DESC;


-- =====================================================
-- KI-01: Mencari barang berdasarkan sebagian nama
-- Pertanyaan sehari-hari:
-- Barang apa saja yang namanya mengandung huruf 'a'?
-- Hasil yang diharapkan:
-- Daftar barang yang nama barangnya mengandung huruf 'a'.
-- =====================================================

-- Kueri 11
SELECT
    kode_barang,
    nama_barang,
    kategori_barang,
    stok_barang
FROM barang
WHERE nama_barang LIKE '%a%'
ORDER BY nama_barang ASC;


-- =====================================================
-- KI PENDUKUNG: Memeriksa kelengkapan data anggota
-- Pertanyaan sehari-hari:
-- Anggota mana saja yang belum memiliki nomor HP?
-- Hasil yang diharapkan:
-- Daftar anggota dengan nomor HP yang bernilai NULL.
-- Catatan:
-- Kueri ini merupakan pemeriksaan kelengkapan data anggota,
-- bukan jawaban langsung untuk KI-02.
-- =====================================================

-- Kueri 12
SELECT
    no_anggota,
    nama_anggota,
    no_hp_anggota
FROM anggota
WHERE no_hp_anggota IS NULL
ORDER BY nama_anggota ASC;


-- =====================================================
-- KI-02: Menampilkan daftar penjualan berdasarkan periode
-- Pertanyaan sehari-hari:
-- Penjualan apa saja yang terjadi selama September 2026?
-- Hasil yang diharapkan:
-- Nomor nota dan tanggal penjualan dalam format
-- hari-bulan-tahun.
-- =====================================================

-- Kueri 13
SELECT
    no_nota_penjualan,
    DATE_FORMAT(tgl_penjualan, '%d-%m-%Y') AS tanggal_penjualan
FROM penjualan
WHERE tgl_penjualan >= '2026-09-01'
  AND tgl_penjualan < '2026-10-01'
ORDER BY tgl_penjualan ASC;


-- =====================================================
-- CATATAN KI YANG BELUM DAPAT DIJAWAB SECARA LENGKAP
-- =====================================================

-- KI-02:
-- Menampilkan pesanan beserta detail barangnya.
-- Membutuhkan penggabungan tabel pesanan dan detail pesanan.
-- Kueri 13 hanya menampilkan daftar penjualan berdasarkan
-- periode, belum menampilkan detail barang yang dibeli.

-- KI-03:
-- Menghitung total penjualan berdasarkan periode.
-- Membutuhkan penggabungan tabel penjualan, detail penjualan,
-- dan tabel pembayaran sesuai struktur basis data.

-- KI-04:
-- Menampilkan pesanan berdasarkan status pembayaran
-- dan status pengiriman.
-- Membutuhkan penggabungan tabel pesanan, pembayaran,
-- dan pengiriman.

-- Catatan:
-- KI yang membutuhkan JOIN ditandai belum dapat dijawab
-- secara lengkap pada tahap ini karena materi JOIN
-- akan dipelajari pada pertemuan berikutnya.
