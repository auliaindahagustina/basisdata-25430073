# LAPORAN PRAKTIKUM BASIS DATA UTS PROYEK TAHAP 1 - Pertemuan ke 8
## Implementasi Basis Data Koperasi Mahasiswa (Kopma)

**Nama:** Aulia Indah Agustina
**NIM:**25430073
**Kelas:** C
**Tanggal:** 27/10/2025
**Dosen:** Dedi Irawan, S.Kom., M.T.I.

## 1. Tujuan

1. Menggabungkan hasil pengerjaan Milestone 1 sampai 7 dalam satu proyek basis data Kopma.
2. Memastikan struktur tabel dan relasi telah dibuat sesuai rancangan.
3. Menguji proses instalasi basis data dari awal menggunakan berkas SQL.
4. Memeriksa integritas data melalui pengujian constraint.
5. Menyiapkan basis data untuk demonstrasi dan pengembangan lebih lanjut.

## 2. Dasar Teori

Basis data merupakan kumpulan data yang saling berhubungan dan disimpan secara terstruktur sehingga dapat dikelola dan diakses dengan mudah.

Dalam proyek Kopma, beberapa konsep basis data yang diterapkan adalah:

- **ERD:** digunakan untuk menggambarkan entitas, atribut, dan hubungan antartabel.
- **Normalisasi:** digunakan untuk mengurangi redundansi dan mencegah anomali data.
- **DDL (Data Definition Language):** digunakan untuk membuat struktur tabel dan menentukan constraint.
- **DML (Data Manipulation Language):** digunakan untuk memasukkan dan mengelola data.
- **Primary Key:** digunakan sebagai identitas unik setiap baris.
- **Foreign Key:** digunakan untuk menghubungkan tabel dan menjaga integritas referensial.
- **Constraint:** digunakan untuk membatasi data agar sesuai dengan aturan yang ditentukan.
- **SELECT:** digunakan untuk mengambil dan menampilkan data sesuai kebutuhan.

## 3. Alat dan Bahan

1. Laptop atau komputer.
2. XAMPP.
3. MariaDB.
4. phpMyAdmin.
5. Visual Studio Code atau editor teks.
6. Git dan GitHub.
7. Berkas proyek Milestone 1 sampai 7.

## 4. Pelaksanaan UTS

### 4.1 Persiapan Proyek

Proyek menggunakan database Kopma dengan nama `kopma_073`. Struktur dan data proyek disiapkan melalui berkas SQL yang telah dibuat pada milestone sebelumnya.

### 4.2 Instalasi Bersih

Instalasi bersih dilakukan untuk memastikan bahwa proyek dapat dibuat kembali dari awal menggunakan satu berkas SQL.

Berkas yang digunakan adalah:

`install_uts_25430073.sql`

Pengujian dilakukan pada database terpisah bernama `kopma_073_uji`, sehingga database utama tetap aman.

**Gambar 1. Bukti proses instalasi bersih database Kopma**
![Screenshot Hasil proses intalasi bersih database kopma.](./img/p08_01_instalasi_bersih.png.png)

### 4.3 Hasil Instalasi

Instalasi berhasil dijalankan dan menghasilkan delapan tabel utama.

| No. | Nama Tabel | Jumlah Data |
|---:|---|---:|
| 1 | petugas | 10 |
| 2 | barang | 10 |
| 3 | anggota | 10 |
| 4 | pemasok | 10 |
| 5 | penjualan | 10 |
| 6 | detail_penjualan | 12 |
| 7 | pembelian | 10 |
| 8 | detail_pembelian | 10 |
| | **Total** | **82** |

**Gambar 2. Hasil pembentukan delapan tabel pada database pengujian**
![Screenshot Hasil pembentukan delapan tabel pada database pengujian.](./img/p08_02_hasil_instalasi.png.png)

### 4.4 Pemeriksaan Struktur dan Relasi

Pemeriksaan dilakukan untuk memastikan tabel memiliki Primary Key, Foreign Key, dan atribut yang sesuai dengan rancangan basis data.

Hubungan antartabel meliputi:
- `penjualan` berhubungan dengan `petugas` dan `anggota`.
- `detail_penjualan` berhubungan dengan `penjualan` dan `barang`.
- `pembelian` berhubungan dengan `pemasok`.
- `detail_pembelian` berhubungan dengan `pembelian` dan `barang`.

### 4.5 Pengujian Constraint

Pengujian constraint dilakukan untuk mengetahui apakah database dapat menolak data yang tidak sesuai dengan aturan.

Pengujian yang menjadi perhatian dalam proyek ini meliputi:

1. UNIQUE untuk mencegah kode atau nomor yang sama.
2. FOREIGN KEY untuk mencegah referensi ke data yang tidak tersedia.
3. CHECK untuk membatasi nilai tertentu, seperti stok tidak boleh negatif.
4. CHECK jumlah barang untuk memastikan kuantitas harus lebih dari nol.

Hasil pengujian menunjukkan bahwa constraint yang telah diterapkan dapat menjaga konsistensi data sesuai aturan yang didefinisikan.

## 5. Analisis Hasil

Berdasarkan pengujian instalasi bersih, berkas `install_uts_25430073.sql` berhasil membentuk database pengujian dengan delapan tabel utama dan total 82 baris data.

Struktur tabel telah menggunakan Primary Key dan Foreign Key untuk menjaga hubungan antardata. Constraint UNIQUE dan CHECK juga digunakan untuk membatasi data yang tidak sesuai.

Penggunaan tabel detail penjualan dan detail pembelian membantu mengelola transaksi yang memiliki lebih dari satu barang. Harga satuan disimpan pada detail transaksi agar harga pada saat transaksi tetap tercatat.

Pengujian pada database terpisah juga membantu memastikan proses instalasi dapat dilakukan tanpa mengganggu database utama.

Namun, hasil pengerjaan Milestone 7 masih berfokus pada latihan SELECT dan fungsi skalar. Kebutuhan informasi Kopma KI-01 sampai KI-06 tetap perlu dibedakan dari kueri latihan tersebut dan dikembangkan sesuai kebutuhan proyek.

## 6. Kendala dan Penyelesaian

Kendala yang diperhatikan selama pengerjaan proyek adalah memastikan urutan pembuatan tabel dan hubungan Foreign Key sesuai dengan ketergantungan antartabel.

Penyelesaiannya dilakukan dengan menyusun proses instalasi secara teratur, menggunakan database pengujian terpisah, serta memeriksa kembali hasil pembentukan tabel dan jumlah data.

## 7. Kesimpulan

Berdasarkan pelaksanaan UTS Proyek Tahap 1, rancangan dan implementasi basis data Kopma telah disiapkan melalui tahapan identifikasi kebutuhan, perancangan ERD, normalisasi, pembuatan tabel, pengisian data, dan pembuatan kueri.

Pengujian instalasi bersih berhasil dilakukan pada database `kopma_073_uji` dengan hasil delapan tabel utama dan total 82 baris data.

Dengan demikian, berkas proyek telah memiliki dasar untuk digunakan dalam demonstrasi dan pengembangan berikutnya.

## 8. Pernyataan Penggunaan AI

Dalam pengerjaan proyek ini, AI digunakan sebagai alat bantu untuk memahami konsep basis data, membantu penulisan dan pemeriksaan perintah SQL, serta merapikan dokumentasi laporan.

Seluruh proses implementasi, pengujian, pemeriksaan hasil, dan penyesuaian proyek dilakukan dengan memeriksa kembali hasilnya secara langsung.

## 10. Bukti Git (tautan repositori + hash commit)
**Tautan repositori GitHub:** (https://github.com/auliaindahagustina/basisdata-25430073)
**Hash commit Modul 7:** `45860d0`
Pesan commit: p08 : uts proyek 1

![Bukti Push Github](./img/p08_buktipushGitHub.png.png)
