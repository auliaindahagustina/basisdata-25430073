-- =====================================================
-- INSTALL UTS PROYEK BASIS DATA
-- NIM       : 25430073
-- KELAS     : C
-- DATABASE  : kopma_073_uji
-- =====================================================

CREATE DATABASE IF NOT EXISTS kopma_073_uji
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE kopma_073_uji;

-- 1. Membuat struktur tabel dan constraint
SOURCE p05_ddl_kopma_25430073_uji.sql;

-- 2. Memasukkan data proyek
SOURCE p06_data_kopma_25430073_uji.sql;

-- =====================================================
-- SELESAI INSTALASI
-- =====================================================
