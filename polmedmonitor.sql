-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Aug 05, 2026 at 04:23 PM
-- Server version: 8.4.3
-- PHP Version: 8.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `polmedmonitor`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_prodi`
--

CREATE TABLE `admin_prodi` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `prodi_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_prodi`
--

INSERT INTO `admin_prodi` (`id`, `user_id`, `prodi_id`, `created_at`, `updated_at`) VALUES
(3, 4, 7, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(6, 3, 17, '2026-06-23 15:23:02', '2026-06-23 15:23:02'),
(7, 2, 17, '2026-06-23 15:23:15', '2026-06-23 15:23:15'),
(8, 2, 7, '2026-06-23 15:23:15', '2026-06-23 15:23:15');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `dosen_mata_kuliah`
--

CREATE TABLE `dosen_mata_kuliah` (
  `id` bigint UNSIGNED NOT NULL,
  `dosen_id` bigint UNSIGNED NOT NULL,
  `mata_kuliah_id` bigint UNSIGNED NOT NULL,
  `kelas_id` bigint UNSIGNED NOT NULL,
  `semester` int NOT NULL,
  `tahun_akademik` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `dosen_mata_kuliah`
--

INSERT INTO `dosen_mata_kuliah` (`id`, `dosen_id`, `mata_kuliah_id`, `kelas_id`, `semester`, `tahun_akademik`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 19, 1, 1, 1, '2026/2027 Genap', 1, '2026-06-22 04:02:37', '2026-06-22 04:02:37');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jurusan`
--

CREATE TABLE `jurusan` (
  `id` bigint UNSIGNED NOT NULL,
  `nama_jurusan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deskripsi` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `jurusan`
--

INSERT INTO `jurusan` (`id`, `nama_jurusan`, `slug`, `deskripsi`, `created_at`, `updated_at`) VALUES
(1, 'Teknik Mesin', 'teknik-mesin', NULL, '2026-06-22 03:59:40', '2026-06-22 03:59:40'),
(2, 'Teknik Sipil', 'teknik-sipil', NULL, '2026-06-22 03:59:40', '2026-06-22 03:59:40'),
(3, 'Teknik Elektro', 'teknik-elektro', NULL, '2026-06-22 03:59:40', '2026-06-22 03:59:40'),
(4, 'Teknik Komputer dan Informatika', 'teknik-komputer-dan-informatika', NULL, '2026-06-22 03:59:40', '2026-06-22 03:59:40'),
(5, 'Akuntansi', 'akuntansi', NULL, '2026-06-22 03:59:40', '2026-06-22 03:59:40'),
(6, 'Administrasi Niaga', 'administrasi-niaga', NULL, '2026-06-22 03:59:40', '2026-06-22 03:59:40');

-- --------------------------------------------------------

--
-- Table structure for table `kelas`
--

CREATE TABLE `kelas` (
  `id` bigint UNSIGNED NOT NULL,
  `nama_kelas` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_kelas` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `prodi_id` bigint UNSIGNED NOT NULL,
  `angkatan` year NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kelas`
--

INSERT INTO `kelas` (`id`, `nama_kelas`, `kode_kelas`, `prodi_id`, `angkatan`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'MI-1A', 'PR-261', 17, '2026', 1, '2026-06-22 04:01:49', '2026-06-22 04:01:49');

-- --------------------------------------------------------

--
-- Table structure for table `kuesioner_periode`
--

CREATE TABLE `kuesioner_periode` (
  `id` bigint UNSIGNED NOT NULL,
  `prodi_id` bigint UNSIGNED DEFAULT NULL,
  `nama_periode` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tanggal_mulai` date NOT NULL,
  `tanggal_selesai` date NOT NULL,
  `status` enum('draft','aktif','tutup') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `target_jurusan` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target_role` enum('mahasiswa','dosen','both') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'both',
  `target_prodi_id` bigint UNSIGNED DEFAULT NULL,
  `target_jenjang` enum('sarjana','pascasarjana','internasional','all') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'all',
  `tujuan` text COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '0',
  `is_dosen_required` tinyint(1) NOT NULL DEFAULT '1' COMMENT 'Apakah dosen wajib diisi saat mahasiswa mengisi kuesioner',
  `allow_multiple_dosen` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Apakah mahasiswa bisa memilih lebih dari 1 dosen',
  `is_mata_kuliah_required` tinyint(1) NOT NULL DEFAULT '1' COMMENT 'Apakah mata kuliah wajib diisi saat mahasiswa mengisi kuesioner',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kuesioner_periode`
--

INSERT INTO `kuesioner_periode` (`id`, `prodi_id`, `nama_periode`, `tanggal_mulai`, `tanggal_selesai`, `status`, `target_jurusan`, `target_role`, `target_prodi_id`, `target_jenjang`, `tujuan`, `is_active`, `is_dosen_required`, `allow_multiple_dosen`, `is_mata_kuliah_required`, `created_at`, `updated_at`) VALUES
(3, NULL, 'Ganjil 2025/2026', '2026-02-10', '2027-06-24', 'draft', NULL, 'both', NULL, 'all', 'Evaluasi layanan akademik semester ganjil 2025/2026', 0, 1, 0, 1, '2026-06-22 03:59:46', '2026-06-22 04:03:21'),
(4, 17, 'Genap 2026/2027', '2026-06-20', '2026-09-26', 'aktif', NULL, 'mahasiswa', NULL, 'sarjana', NULL, 1, 1, 0, 1, '2026-06-22 04:09:23', '2026-06-22 04:09:29');

-- --------------------------------------------------------

--
-- Table structure for table `kuesioner_responses`
--

CREATE TABLE `kuesioner_responses` (
  `id` bigint UNSIGNED NOT NULL,
  `periode_id` bigint UNSIGNED DEFAULT NULL,
  `responden_id` bigint UNSIGNED NOT NULL,
  `responden_nama` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `responden_nim` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `responden_nidn` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` enum('mahasiswa','dosen') COLLATE utf8mb4_unicode_ci NOT NULL,
  `kelas` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mata_kuliah` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dosen_id` bigint UNSIGNED DEFAULT NULL,
  `dosen_nama` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dosen_list` json DEFAULT NULL COMMENT 'Daftar dosen jika multiple choice',
  `jawaban` json NOT NULL,
  `rata_rata` decimal(3,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `log_aktivitas`
--

CREATE TABLE `log_aktivitas` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `user_nama` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_role` enum('admin','dosen','mahasiswa') COLLATE utf8mb4_unicode_ci NOT NULL,
  `aktivitas` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `log_aktivitas`
--

INSERT INTO `log_aktivitas` (`id`, `user_id`, `user_nama`, `user_role`, `aktivitas`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES
(1, 1, 'Super Administrator', 'admin', 'Menambahkan kelas: MI-1A (PR-261)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 04:01:49', '2026-06-22 04:01:49'),
(2, 1, 'Super Administrator', 'admin', 'Menambahkan mata kuliah: WEB - web program', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 04:02:16', '2026-06-22 04:02:16'),
(3, 1, 'Super Administrator', 'admin', 'Menambahkan dosen mengajar: Mardiana, S.T., M.Kom - WEB (MI-1A)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 04:02:37', '2026-06-22 04:02:37'),
(4, 3, 'Admin Manajemen Informatika', 'admin', 'Memperbarui mahasiswa: Cindy Amelia -> Cindy Amelia', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 04:05:03', '2026-06-22 04:05:03'),
(5, 3, 'Admin Manajemen Informatika', 'admin', 'Memperbarui mahasiswa: Cindy Amelia -> Cindy Amelia', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 04:05:04', '2026-06-22 04:05:04'),
(6, 3, 'Admin Manajemen Informatika', 'admin', 'Mengubah status global kuesioner menjadi Terbuka', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 04:08:21', '2026-06-22 04:08:21'),
(7, 3, 'Admin Manajemen Informatika', 'admin', 'Menambahkan periode kuesioner: Genap 2026/2027', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 04:09:23', '2026-06-22 04:09:23'),
(8, 3, 'Admin Manajemen Informatika', 'admin', 'diaktifkan periode kuesioner: Genap 2026/2027', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 04:09:29', '2026-06-22 04:09:29'),
(9, 3, 'Admin Manajemen Informatika', 'admin', 'Mengekspor laporan penilaian dosen', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-23 05:05:13', '2026-06-23 05:05:13'),
(10, 19, 'Mardiana, S.T., M.Kom', 'dosen', 'Mengakses dashboard dosen', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-23 15:00:30', '2026-06-23 15:00:30'),
(11, 19, 'Mardiana, S.T., M.Kom', 'dosen', 'Mengakses dashboard dosen', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-23 15:02:07', '2026-06-23 15:02:07'),
(12, 19, 'Mardiana, S.T., M.Kom', 'dosen', 'Mengakses dashboard dosen', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-23 15:02:36', '2026-06-23 15:02:36'),
(13, 1, 'Super Administrator', 'admin', 'Memperbarui akses admin: Admin Manajemen Informatika', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-23 15:23:02', '2026-06-23 15:23:02'),
(14, 1, 'Super Administrator', 'admin', 'Memperbarui akses admin: Admin Teknik Informatika', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-23 15:23:15', '2026-06-23 15:23:15'),
(15, 3, 'Admin Manajemen Informatika', 'admin', 'Menambahkan mahasiswa: hadi Prtyy (NIM: 2305102056)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-24 07:12:59', '2026-07-24 07:12:59'),
(16, 3, 'Admin Manajemen Informatika', 'admin', 'Menambahkan mahasiswa: jhovian (NIM: 2305102055)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-07-24 07:52:20', '2026-07-24 07:52:20');

-- --------------------------------------------------------

--
-- Table structure for table `mata_kuliah`
--

CREATE TABLE `mata_kuliah` (
  `id` bigint UNSIGNED NOT NULL,
  `kode` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sks` int NOT NULL DEFAULT '3',
  `semester` int NOT NULL,
  `prodi_id` bigint UNSIGNED NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `mata_kuliah`
--

INSERT INTO `mata_kuliah` (`id`, `kode`, `nama`, `sks`, `semester`, `prodi_id`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'WEB', 'web program', 3, 1, 17, 1, '2026-06-22 04:02:16', '2026-06-22 04:02:16');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_05_18_150601_add_role_and_extra_fields_to_users_table', 1),
(5, '2026_05_18_150601_create_pertanyaan_table', 1),
(6, '2026_05_18_150602_create_kuesioner_responses_table', 1),
(7, '2026_05_18_150603_create_penilaian_dosen_table', 1),
(8, '2026_05_18_150603_create_penilaian_fasilitas_table', 1),
(9, '2026_05_18_150604_create_notifikasi_table', 1),
(10, '2026_05_18_150605_create_system_settings_table', 1),
(11, '2026_05_18_150607_create_log_aktivitas_table', 1),
(12, '2026_05_18_164805_create_kuesioner_periode_table', 1),
(13, '2026_05_18_164941_add_periode_id_to_kuesioner_responses', 1),
(14, '2026_05_18_164942_add_periode_id_to_penilaian_dosen', 1),
(15, '2026_05_18_164945_add_periode_id_to_penilaian_fasilitas', 1),
(16, '2026_05_18_181332_create_jurusan_table', 1),
(17, '2026_05_18_181334_create_prodi_table', 1),
(18, '2026_05_18_181337_add_prodi_id_to_users_table', 1),
(19, '2026_05_18_190641_add_targeting_columns_to_kuesioner_periode_table', 1),
(20, '2026_05_21_084717_add_tipe_penilaian_and_kategori_to_pertanyaan', 1),
(21, '2026_05_21_134239_update_target_role_enum_in_pertanyaan_table', 1),
(22, '2026_06_19_180712_update_database_for_admin_prodi_and_kuesioner', 1),
(23, '2026_06_19_190653_add_kelas_mata_kuliah_and_dosen_teaching_tables', 1),
(24, '2026_06_19_220457_add_prodi_id_to_pertanyaan_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `notifikasi`
--

CREATE TABLE `notifikasi` (
  `id` bigint UNSIGNED NOT NULL,
  `type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `target_role` enum('admin','dosen','mahasiswa','all') COLLATE utf8mb4_unicode_ci NOT NULL,
  `target_user_id` bigint UNSIGNED DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `password_reset_tokens`
--

INSERT INTO `password_reset_tokens` (`email`, `token`, `created_at`) VALUES
('superadmin@polmed.ac.id', '$2y$12$VXKdHbvqShubWF4p7bAeWundCHUpHHWmooYj4gGw6ZdSK9n3WEfry', '2026-07-24 07:04:46');

-- --------------------------------------------------------

--
-- Table structure for table `penilaian_dosen`
--

CREATE TABLE `penilaian_dosen` (
  `id` bigint UNSIGNED NOT NULL,
  `periode_id` bigint UNSIGNED DEFAULT NULL,
  `prodi_id` bigint UNSIGNED DEFAULT NULL,
  `dosen_id` bigint UNSIGNED NOT NULL,
  `dosen_nama` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mahasiswa_id` bigint UNSIGNED NOT NULL,
  `mahasiswa_nama` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mahasiswa_nim` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kelas` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mata_kuliah` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nilai` json NOT NULL,
  `rata_rata` decimal(3,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `penilaian_dosen`
--

INSERT INTO `penilaian_dosen` (`id`, `periode_id`, `prodi_id`, `dosen_id`, `dosen_nama`, `mahasiswa_id`, `mahasiswa_nama`, `mahasiswa_nim`, `kelas`, `mata_kuliah`, `nilai`, `rata_rata`, `created_at`, `updated_at`) VALUES
(1, 4, 16, 19, 'Mardiana, S.T., M.Kom', 27, 'Cindy Amelia', '2305102006', 'MI-1A', 'web program', '\"{\\\"58\\\":4,\\\"59\\\":4,\\\"60\\\":5,\\\"61\\\":4,\\\"62\\\":5,\\\"63\\\":3,\\\"64\\\":4,\\\"65\\\":4,\\\"66\\\":5,\\\"67\\\":5,\\\"68\\\":5,\\\"69\\\":5,\\\"70\\\":5,\\\"71\\\":5,\\\"72\\\":5,\\\"73\\\":5,\\\"74\\\":5,\\\"75\\\":5,\\\"76\\\":5,\\\"77\\\":5,\\\"78\\\":4,\\\"79\\\":5,\\\"80\\\":4,\\\"81\\\":5,\\\"82\\\":4,\\\"83\\\":5,\\\"84\\\":4,\\\"85\\\":5,\\\"86\\\":4,\\\"87\\\":5}\"', 4.60, '2026-06-22 04:19:55', '2026-06-22 04:19:55'),
(3, 4, 17, 19, 'Mardiana, S.T., M.Kom', 30, 'hadi Prtyy', '2305102056', 'MI-1A', 'web program', '\"{\\\"58\\\":4,\\\"59\\\":2,\\\"60\\\":1,\\\"61\\\":5,\\\"62\\\":3,\\\"63\\\":1,\\\"64\\\":5,\\\"65\\\":5,\\\"66\\\":5,\\\"67\\\":3,\\\"68\\\":1,\\\"69\\\":1,\\\"70\\\":2,\\\"71\\\":1,\\\"72\\\":5,\\\"73\\\":1,\\\"74\\\":1,\\\"75\\\":1,\\\"76\\\":3,\\\"77\\\":5,\\\"78\\\":1,\\\"79\\\":5,\\\"80\\\":5,\\\"81\\\":5,\\\"82\\\":5,\\\"83\\\":1,\\\"84\\\":2,\\\"85\\\":3,\\\"86\\\":4,\\\"87\\\":5}\"', 3.03, '2026-07-24 07:26:41', '2026-07-24 07:26:41'),
(4, 4, 17, 19, 'Mardiana, S.T., M.Kom', 31, 'jhovian', '2305102055', 'MI-1A', 'web program', '\"{\\\"58\\\":4}\"', 4.00, '2026-07-24 07:53:01', '2026-07-24 07:53:01');

-- --------------------------------------------------------

--
-- Table structure for table `penilaian_fasilitas`
--

CREATE TABLE `penilaian_fasilitas` (
  `id` bigint UNSIGNED NOT NULL,
  `periode_id` bigint UNSIGNED DEFAULT NULL,
  `prodi_id` bigint UNSIGNED DEFAULT NULL,
  `mahasiswa_id` bigint UNSIGNED NOT NULL,
  `mahasiswa_nama` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mahasiswa_nim` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nilai` json NOT NULL,
  `rata_rata` decimal(3,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `penilaian_fasilitas`
--

INSERT INTO `penilaian_fasilitas` (`id`, `periode_id`, `prodi_id`, `mahasiswa_id`, `mahasiswa_nama`, `mahasiswa_nim`, `nilai`, `rata_rata`, `created_at`, `updated_at`) VALUES
(1, 4, 17, 27, 'Cindy Amelia', '2305102006', '\"{\\\"88\\\":5,\\\"89\\\":5,\\\"90\\\":5,\\\"91\\\":4,\\\"92\\\":5,\\\"93\\\":4,\\\"94\\\":5,\\\"95\\\":4,\\\"96\\\":5,\\\"97\\\":4,\\\"98\\\":5,\\\"99\\\":4,\\\"100\\\":5,\\\"101\\\":4,\\\"102\\\":5,\\\"103\\\":4,\\\"104\\\":5,\\\"105\\\":4,\\\"106\\\":5,\\\"107\\\":5,\\\"108\\\":4,\\\"109\\\":5,\\\"110\\\":4,\\\"111\\\":5,\\\"112\\\":4,\\\"113\\\":4,\\\"114\\\":5,\\\"115\\\":4,\\\"116\\\":5,\\\"117\\\":4,\\\"118\\\":5,\\\"119\\\":4}\"', 4.53, '2026-06-22 04:18:33', '2026-06-22 04:18:33'),
(2, 4, 17, 30, 'hadi Prtyy', '2305102056', '\"{\\\"88\\\":3,\\\"89\\\":4,\\\"90\\\":3,\\\"91\\\":3,\\\"92\\\":3,\\\"93\\\":3,\\\"94\\\":3,\\\"95\\\":3,\\\"96\\\":3,\\\"97\\\":3,\\\"98\\\":3,\\\"99\\\":3,\\\"100\\\":3,\\\"101\\\":3,\\\"102\\\":3,\\\"103\\\":3,\\\"104\\\":3,\\\"105\\\":3,\\\"106\\\":3,\\\"107\\\":1,\\\"108\\\":1,\\\"109\\\":2,\\\"110\\\":3,\\\"111\\\":4,\\\"112\\\":5,\\\"113\\\":5,\\\"114\\\":5,\\\"115\\\":4,\\\"116\\\":3,\\\"117\\\":4,\\\"118\\\":4,\\\"119\\\":5}\"', 3.25, '2026-07-24 07:28:36', '2026-07-24 07:28:36'),
(3, 4, 17, 31, 'jhovian', '2305102055', '\"{\\\"88\\\":1}\"', 1.00, '2026-07-24 07:53:35', '2026-07-24 07:53:35');

-- --------------------------------------------------------

--
-- Table structure for table `pertanyaan`
--

CREATE TABLE `pertanyaan` (
  `id` bigint UNSIGNED NOT NULL,
  `prodi_id` bigint UNSIGNED DEFAULT NULL,
  `teks` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipe_penilaian` enum('penilaian_dosen','penilaian_fasilitas') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'penilaian_dosen',
  `kategori_fasilitas` enum('umum','peralatan','ruangan','akses','infrastruktur') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pertanyaan`
--

INSERT INTO `pertanyaan` (`id`, `prodi_id`, `teks`, `tipe_penilaian`, `kategori_fasilitas`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 16, 'Dosen memiliki penguasaan materi yang baik dan kompeten di bidangnya', 'penilaian_dosen', NULL, 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(2, 16, 'Dosen menjelaskan materi dengan cara yang mudah dimengerti', 'penilaian_dosen', NULL, 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(3, 16, 'Dosen memberikan contoh-contoh relevan untuk memperjelas materi', 'penilaian_dosen', NULL, 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(4, 16, 'Dosen mampu menjawab pertanyaan mahasiswa dengan baik', 'penilaian_dosen', NULL, 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(5, 16, 'Materi pembelajaran yang disajikan dosen mudah dipahami', 'penilaian_dosen', NULL, 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(6, 16, 'Dosen menggunakan media pembelajaran yang menarik (LCD, presentasi, dll)', 'penilaian_dosen', NULL, 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(7, 16, 'Dosen menyediakan bahan ajar yang lengkap (modul, slide, dll)', 'penilaian_dosen', NULL, 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(8, 16, 'Materi perkuliahan disampaikan sesuai dengan RPS (Rencana Pembelajaran Semester)', 'penilaian_dosen', NULL, 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(9, 16, 'Dosen memberikan penilaian yang konsisten dan sesuai dengan bobot tugas', 'penilaian_dosen', NULL, 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(10, 16, 'Dosen memberikan umpan balik yang konstruktif terhadap tugas mahasiswa', 'penilaian_dosen', NULL, 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(11, 16, 'Dosen hadir tepat waktu sesuai jadwal yang ditentukan', 'penilaian_dosen', NULL, 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(12, 16, 'Dosen berpakaian rapi dan profesional saat mengajar', 'penilaian_dosen', NULL, 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(13, 16, 'Dosen mengembalikan hasil tugas/ujian tepat waktu', 'penilaian_dosen', NULL, 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(14, 16, 'Dosen melaksanakan ujian sesuai jadwal yang ditetapkan', 'penilaian_dosen', NULL, 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(15, 16, 'Penilaian yang diberikan dosen transparan dan adil', 'penilaian_dosen', NULL, 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(16, 16, 'Dosen cepat merespon pertanyaan mahasiswa di dalam kelas', 'penilaian_dosen', NULL, 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(17, 16, 'Dosen bersedia memberikan bimbingan di luar jam perkuliahan', 'penilaian_dosen', NULL, 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(18, 16, 'Dosen tanggap terhadap kesulitan belajar mahasiswa', 'penilaian_dosen', NULL, 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(19, 16, 'Dosen memberikan informasi yang jelas tentang jadwal dan tugas', 'penilaian_dosen', NULL, 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(20, 16, 'Dosen memberikan motivasi dan semangat belajar kepada mahasiswa', 'penilaian_dosen', NULL, 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(21, 16, 'Dosen memahami kesulitan belajar mahasiswa', 'penilaian_dosen', NULL, 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(22, 16, 'Dosen memberikan perhatian individual kepada mahasiswa yang membutuhkan', 'penilaian_dosen', NULL, 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(23, 16, 'Dosen bersikap ramah dan menghargai mahasiswa', 'penilaian_dosen', NULL, 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(24, 16, 'Dosen mendengarkan aspirasi dan keluhan mahasiswa', 'penilaian_dosen', NULL, 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(25, 16, 'Dosen memiliki kredibilitas dan wawasan yang luas', 'penilaian_dosen', NULL, 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(26, 16, 'Fasilitas ruang kuliah (AC, kursi, meja) dalam kondisi baik dan nyaman', 'penilaian_fasilitas', 'umum', 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(27, 16, 'Kebersihan dan kenyamanan lingkungan kampus terjaga', 'penilaian_fasilitas', 'umum', 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(28, 16, 'Fasilitas umum kampus berfungsi dengan baik saat dibutuhkan', 'penilaian_fasilitas', 'umum', 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(29, 16, 'Keluhan tentang fasilitas cepat ditindaklanjuti', 'penilaian_fasilitas', 'umum', 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(30, 16, 'Keamanan fasilitas kampus terjamin untuk digunakan', 'penilaian_fasilitas', 'umum', 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(31, 16, 'Pihak kampus peduli dengan kenyamanan pengguna fasilitas', 'penilaian_fasilitas', 'umum', 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(32, 16, 'Komputer dan laptop untuk dosen dalam kondisi baik', 'penilaian_fasilitas', 'peralatan', 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(33, 16, 'Proyektor dan sound system di ruang kuliah berfungsi dengan baik', 'penilaian_fasilitas', 'peralatan', 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(34, 16, 'Peralatan laboratorium dan praktikum lengkap dan berfungsi', 'penilaian_fasilitas', 'peralatan', 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(35, 16, 'Peralatan pendukung pengajaran selalu tersedia saat dibutuhkan', 'penilaian_fasilitas', 'peralatan', 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(36, 16, 'Perbaikan peralatan yang rusak cepat ditangani', 'penilaian_fasilitas', 'peralatan', 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(37, 16, 'Kualitas peralatan pembelajaran memenuhi standar', 'penilaian_fasilitas', 'peralatan', 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(38, 16, 'Terdapat perhatian terhadap kebutuhan peralatan terbaru', 'penilaian_fasilitas', 'peralatan', 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(39, 16, 'Ruangan kelas bersih, nyaman, dan memiliki pencahayaan baik', 'penilaian_fasilitas', 'ruangan', 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(40, 16, 'Laboratorium dan ruang praktikum memadai untuk kegiatan belajar', 'penilaian_fasilitas', 'ruangan', 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(41, 16, 'Ketersediaan ruangan sesuai dengan jadwal yang ditentukan', 'penilaian_fasilitas', 'ruangan', 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(42, 16, 'Pemesanan ruangan mudah dan cepat diproses', 'penilaian_fasilitas', 'ruangan', 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(43, 16, 'Keamanan ruangan kelas dan laboratorium terjamin', 'penilaian_fasilitas', 'ruangan', 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(44, 16, 'Terdapat ruang diskusi yang nyaman untuk belajar kelompok', 'penilaian_fasilitas', 'ruangan', 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(45, 16, 'Akses internet Wi-Fi tersedia di seluruh area kampus', 'penilaian_fasilitas', 'akses', 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(46, 16, 'Sistem informasi akademik mudah diakses dan user-friendly', 'penilaian_fasilitas', 'akses', 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(47, 16, 'Koneksi internet stabil untuk mengakses materi pembelajaran online', 'penilaian_fasilitas', 'akses', 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(48, 16, 'Gangguan akses internet cepat ditangani', 'penilaian_fasilitas', 'akses', 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(49, 16, 'Keamanan data pribadi pengguna terjamin', 'penilaian_fasilitas', 'akses', 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(50, 16, 'Terdapat layanan bantuan untuk masalah akses sistem', 'penilaian_fasilitas', 'akses', 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(51, 16, 'Area parkir kampus memadai dan aman', 'penilaian_fasilitas', 'infrastruktur', 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(52, 16, 'Toilet kampus bersih dan tersedia di setiap gedung', 'penilaian_fasilitas', 'infrastruktur', 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(53, 16, 'Musholla dan fasilitas ibadah bersih dan nyaman', 'penilaian_fasilitas', 'infrastruktur', 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(54, 16, 'Ketersediaan air bersih dan listrik terjamin', 'penilaian_fasilitas', 'infrastruktur', 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(55, 16, 'Kerusakan infrastruktur cepat diperbaiki', 'penilaian_fasilitas', 'infrastruktur', 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(56, 16, 'Bangunan kampus terawat dan aman untuk aktivitas', 'penilaian_fasilitas', 'infrastruktur', 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(57, 16, 'Terdapat fasilitas yang ramah bagi pengguna berkebutuhan khusus', 'penilaian_fasilitas', 'infrastruktur', 1, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(58, 17, 'Dosen memiliki penguasaan materi yang baik dan kompeten di bidang Manajemen Informatika', 'penilaian_dosen', NULL, 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(59, 17, 'Dosen menjelaskan materi dengan cara yang mudah dimengerti', 'penilaian_dosen', NULL, 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(60, 17, 'Dosen memberikan contoh-contoh kasus nyata yang relevan dengan Manajemen Informatika', 'penilaian_dosen', NULL, 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(61, 17, 'Dosen mampu menjawab pertanyaan mahasiswa dengan baik dan jelas', 'penilaian_dosen', NULL, 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(62, 17, 'Materi pembelajaran yang disajikan dosen sesuai dengan perkembangan teknologi informasi terkini', 'penilaian_dosen', NULL, 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(63, 17, 'Dosen menggunakan media pembelajaran yang menarik dan interaktif (LCD, presentasi, demo software)', 'penilaian_dosen', NULL, 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(64, 17, 'Dosen menyediakan bahan ajar yang lengkap (modul, slide, video tutorial)', 'penilaian_dosen', NULL, 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(65, 17, 'Materi perkuliahan disampaikan sesuai dengan RPS (Rencana Pembelajaran Semester)', 'penilaian_dosen', NULL, 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(66, 17, 'Dosen memberikan penilaian yang konsisten dan sesuai dengan bobot tugas', 'penilaian_dosen', NULL, 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(67, 17, 'Dosen memberikan umpan balik yang konstruktif terhadap tugas mahasiswa', 'penilaian_dosen', NULL, 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(68, 17, 'Dosen hadir tepat waktu sesuai jadwal yang ditentukan', 'penilaian_dosen', NULL, 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(69, 17, 'Dosen berpakaian rapi dan profesional saat mengajar', 'penilaian_dosen', NULL, 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(70, 17, 'Dosen mengembalikan hasil tugas/ujian tepat waktu', 'penilaian_dosen', NULL, 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(71, 17, 'Dosen melaksanakan ujian sesuai jadwal yang ditetapkan', 'penilaian_dosen', NULL, 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(72, 17, 'Penilaian yang diberikan dosen transparan dan adil', 'penilaian_dosen', NULL, 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(73, 17, 'Dosen cepat merespon pertanyaan mahasiswa di dalam kelas', 'penilaian_dosen', NULL, 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(74, 17, 'Dosen bersedia memberikan bimbingan di luar jam perkuliahan (konsultasi)', 'penilaian_dosen', NULL, 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(75, 17, 'Dosen tanggap terhadap kesulitan belajar mahasiswa', 'penilaian_dosen', NULL, 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(76, 17, 'Dosen memberikan informasi yang jelas tentang jadwal dan tugas', 'penilaian_dosen', NULL, 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(77, 17, 'Dosen memberikan motivasi dan semangat belajar kepada mahasiswa', 'penilaian_dosen', NULL, 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(78, 17, 'Dosen memahami kesulitan belajar mahasiswa', 'penilaian_dosen', NULL, 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(79, 17, 'Dosen memberikan perhatian individual kepada mahasiswa yang membutuhkan', 'penilaian_dosen', NULL, 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(80, 17, 'Dosen bersikap ramah dan menghargai mahasiswa', 'penilaian_dosen', NULL, 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(81, 17, 'Dosen mendengarkan aspirasi dan keluhan mahasiswa', 'penilaian_dosen', NULL, 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(82, 17, 'Dosen memiliki kredibilitas dan wawasan yang luas di bidang Manajemen Informatika', 'penilaian_dosen', NULL, 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(83, 17, 'Dosen memberikan keterampilan praktis yang dapat diterapkan di dunia kerja', 'penilaian_dosen', NULL, 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(84, 17, 'Dosen mengajarkan penggunaan software/alat yang relevan dengan industri', 'penilaian_dosen', NULL, 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(85, 17, 'Dosen memberikan studi kasus yang berkaitan dengan Manajemen Informatika', 'penilaian_dosen', NULL, 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(86, 17, 'Dosen mendorong mahasiswa untuk berpikir kritis dan inovatif', 'penilaian_dosen', NULL, 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(87, 17, 'Dosen memberikan arahan yang jelas untuk tugas akhir/proyek', 'penilaian_dosen', NULL, 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(88, 17, 'Fasilitas ruang kuliah (AC, kursi, meja) dalam kondisi baik dan nyaman untuk belajar', 'penilaian_fasilitas', 'umum', 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(89, 17, 'Kebersihan dan kenyamanan lingkungan kampus terjaga dengan baik', 'penilaian_fasilitas', 'umum', 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(90, 17, 'Fasilitas umum kampus berfungsi dengan baik saat dibutuhkan', 'penilaian_fasilitas', 'umum', 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(91, 17, 'Keluhan tentang fasilitas cepat ditindaklanjuti oleh pihak kampus', 'penilaian_fasilitas', 'umum', 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(92, 17, 'Keamanan fasilitas kampus terjamin untuk digunakan', 'penilaian_fasilitas', 'umum', 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(93, 17, 'Pihak kampus peduli dengan kenyamanan pengguna fasilitas', 'penilaian_fasilitas', 'umum', 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(94, 17, 'Komputer dan laptop di laboratorium dalam kondisi baik dan siap pakai', 'penilaian_fasilitas', 'peralatan', 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(95, 17, 'Proyektor dan sound system di ruang kuliah berfungsi dengan baik', 'penilaian_fasilitas', 'peralatan', 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(96, 17, 'Peralatan laboratorium komputer (PC, server, jaringan) lengkap dan berfungsi', 'penilaian_fasilitas', 'peralatan', 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(97, 17, 'Peralatan pendukung pembelajaran (printer, scanner) selalu tersedia saat dibutuhkan', 'penilaian_fasilitas', 'peralatan', 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(98, 17, 'Perbaikan peralatan yang rusak cepat ditangani oleh teknisi', 'penilaian_fasilitas', 'peralatan', 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(99, 17, 'Kualitas peralatan pembelajaran memenuhi standar industri', 'penilaian_fasilitas', 'peralatan', 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(100, 17, 'Terdapat perhatian terhadap kebutuhan peralatan terbaru untuk mendukung pembelajaran', 'penilaian_fasilitas', 'peralatan', 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(101, 17, 'Ruangan kelas bersih, nyaman, dan memiliki pencahayaan yang baik', 'penilaian_fasilitas', 'ruangan', 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(102, 17, 'Laboratorium komputer dan ruang praktikum memadai untuk kegiatan belajar', 'penilaian_fasilitas', 'ruangan', 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(103, 17, 'Ketersediaan ruangan sesuai dengan jadwal yang ditentukan', 'penilaian_fasilitas', 'ruangan', 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(104, 17, 'Pemesanan ruangan mudah dan cepat diproses', 'penilaian_fasilitas', 'ruangan', 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(105, 17, 'Keamanan ruangan kelas dan laboratorium terjamin', 'penilaian_fasilitas', 'ruangan', 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(106, 17, 'Terdapat ruang diskusi yang nyaman untuk belajar kelompok', 'penilaian_fasilitas', 'ruangan', 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(107, 17, 'Akses internet Wi-Fi tersedia di seluruh area kampus dengan kecepatan memadai', 'penilaian_fasilitas', 'akses', 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(108, 17, 'Sistem informasi akademik (SIAKAD) mudah diakses dan user-friendly', 'penilaian_fasilitas', 'akses', 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(109, 17, 'Koneksi internet stabil untuk mengakses materi pembelajaran online', 'penilaian_fasilitas', 'akses', 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(110, 17, 'Gangguan akses internet cepat ditangani oleh tim IT', 'penilaian_fasilitas', 'akses', 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(111, 17, 'Keamanan data pribadi pengguna terjamin', 'penilaian_fasilitas', 'akses', 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(112, 17, 'Terdapat layanan bantuan (helpdesk) untuk masalah akses sistem', 'penilaian_fasilitas', 'akses', 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(113, 17, 'Area parkir kampus memadai dan aman', 'penilaian_fasilitas', 'infrastruktur', 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(114, 17, 'Toilet kampus bersih dan tersedia di setiap gedung', 'penilaian_fasilitas', 'infrastruktur', 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(115, 17, 'Musholla dan fasilitas ibadah bersih dan nyaman', 'penilaian_fasilitas', 'infrastruktur', 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(116, 17, 'Ketersediaan air bersih dan listrik terjamin selama jam kuliah', 'penilaian_fasilitas', 'infrastruktur', 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(117, 17, 'Kerusakan infrastruktur cepat diperbaiki', 'penilaian_fasilitas', 'infrastruktur', 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(118, 17, 'Bangunan kampus terawat dan aman untuk aktivitas belajar', 'penilaian_fasilitas', 'infrastruktur', 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00'),
(119, 17, 'Terdapat fasilitas yang ramah bagi pengguna berkebutuhan khusus (ramp, toilet khusus)', 'penilaian_fasilitas', 'infrastruktur', 1, '2026-06-22 04:08:00', '2026-06-22 04:08:00');

-- --------------------------------------------------------

--
-- Table structure for table `prodi`
--

CREATE TABLE `prodi` (
  `id` bigint UNSIGNED NOT NULL,
  `jurusan_id` bigint UNSIGNED NOT NULL,
  `nama_prodi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenjang` enum('sarjana','pascasarjana','internasional') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'sarjana',
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `prodi`
--

INSERT INTO `prodi` (`id`, `jurusan_id`, `nama_prodi`, `jenjang`, `slug`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 1, 'Program Studi Teknik Mesin', 'sarjana', 'program-studi-teknik-mesin', 1, '2026-06-22 03:59:40', '2026-06-22 03:59:40'),
(2, 1, 'Program Studi Teknik Konversi Energi', 'sarjana', 'program-studi-teknik-konversi-energi', 1, '2026-06-22 03:59:40', '2026-06-22 03:59:40'),
(3, 1, 'Program Studi Teknologi Rekayasa Pengelasan dan Fabrikasi', 'sarjana', 'program-studi-teknologi-rekayasa-pengelasan-dan-fabrikasi', 1, '2026-06-22 03:59:40', '2026-06-22 03:59:40'),
(4, 1, 'Program Studi Teknologi Rekayasa Energi Terbarukan', 'sarjana', 'program-studi-teknologi-rekayasa-energi-terbarukan', 1, '2026-06-22 03:59:40', '2026-06-22 03:59:40'),
(5, 1, 'Program Studi Teknologi Rekayasa Kimia Industri', 'sarjana', 'program-studi-teknologi-rekayasa-kimia-industri', 1, '2026-06-22 03:59:40', '2026-06-22 03:59:40'),
(6, 1, 'Program Studi Teknologi Rekayasa Manufaktur', 'sarjana', 'program-studi-teknologi-rekayasa-manufaktur', 1, '2026-06-22 03:59:40', '2026-06-22 03:59:40'),
(7, 2, 'Program Studi Teknik Sipil', 'sarjana', 'program-studi-teknik-sipil', 1, '2026-06-22 03:59:40', '2026-06-22 03:59:40'),
(8, 2, 'Program Studi Teknik Perancangan Jalan dan Jembatan', 'sarjana', 'program-studi-teknik-perancangan-jalan-dan-jembatan', 1, '2026-06-22 03:59:40', '2026-06-22 03:59:40'),
(9, 2, 'Program Studi Manajemen Rekayasa Konstruksi Gedung', 'sarjana', 'program-studi-manajemen-rekayasa-konstruksi-gedung', 1, '2026-06-22 03:59:40', '2026-06-22 03:59:40'),
(10, 3, 'Program Studi Teknik Listrik', 'sarjana', 'program-studi-teknik-listrik', 1, '2026-06-22 03:59:40', '2026-06-22 03:59:40'),
(11, 3, 'Program Studi Teknik Elektronika', 'sarjana', 'program-studi-teknik-elektronika', 1, '2026-06-22 03:59:40', '2026-06-22 03:59:40'),
(12, 3, 'Program Studi Teknik Telekomunikasi', 'sarjana', 'program-studi-teknik-telekomunikasi', 1, '2026-06-22 03:59:40', '2026-06-22 03:59:40'),
(13, 3, 'Program Studi Teknologi Rekayasa Jaringan Telekomunikasi', 'sarjana', 'program-studi-teknologi-rekayasa-jaringan-telekomunikasi', 1, '2026-06-22 03:59:40', '2026-06-22 03:59:40'),
(14, 3, 'Program Studi Teknologi Rekayasa Instalasi Listrik', 'sarjana', 'program-studi-teknologi-rekayasa-instalasi-listrik', 1, '2026-06-22 03:59:40', '2026-06-22 03:59:40'),
(15, 3, 'Program Studi Teknologi Rekayasa Otomasi', 'sarjana', 'program-studi-teknologi-rekayasa-otomasi', 1, '2026-06-22 03:59:40', '2026-06-22 03:59:40'),
(16, 4, 'Program Studi Teknik Komputer', 'sarjana', 'program-studi-teknik-komputer', 1, '2026-06-22 03:59:40', '2026-06-22 03:59:40'),
(17, 4, 'Program Studi Manajemen Informatika', 'sarjana', 'program-studi-manajemen-informatika', 1, '2026-06-22 03:59:40', '2026-06-22 03:59:40'),
(18, 4, 'Program Studi Teknologi Rekayasa Perangkat Lunak', 'sarjana', 'program-studi-teknologi-rekayasa-perangkat-lunak', 1, '2026-06-22 03:59:40', '2026-06-22 03:59:40'),
(19, 4, 'Program Studi Teknologi Rekayasa Multimedia Grafis', 'sarjana', 'program-studi-teknologi-rekayasa-multimedia-grafis', 1, '2026-06-22 03:59:40', '2026-06-22 03:59:40'),
(20, 5, 'Program Studi Akuntansi', 'sarjana', 'program-studi-akuntansi', 1, '2026-06-22 03:59:40', '2026-06-22 03:59:40'),
(21, 5, 'Program Studi Keuangan dan Perbankan', 'sarjana', 'program-studi-keuangan-dan-perbankan', 1, '2026-06-22 03:59:40', '2026-06-22 03:59:40'),
(22, 5, 'Program Studi Keuangan dan Perbankan Syariah', 'sarjana', 'program-studi-keuangan-dan-perbankan-syariah', 1, '2026-06-22 03:59:40', '2026-06-22 03:59:40'),
(23, 5, 'Program Studi Akuntansi Keuangan Publik', 'sarjana', 'program-studi-akuntansi-keuangan-publik', 1, '2026-06-22 03:59:40', '2026-06-22 03:59:40'),
(24, 5, 'Magister Terapan Sistem Informasi Akuntansi', 'pascasarjana', 'magister-terapan-sistem-informasi-akuntansi', 1, '2026-06-22 03:59:40', '2026-06-22 03:59:40'),
(25, 6, 'Program Studi Administrasi Bisnis', 'sarjana', 'program-studi-administrasi-bisnis', 1, '2026-06-22 03:59:40', '2026-06-22 03:59:40'),
(26, 6, 'Program Studi Manajemen Bisnis', 'sarjana', 'program-studi-manajemen-bisnis', 1, '2026-06-22 03:59:40', '2026-06-22 03:59:40'),
(27, 6, 'Program Studi Usaha Jasa Konvensi, Perjalanan Insentif dan Pameran', 'sarjana', 'program-studi-usaha-jasa-konvensi-perjalanan-insentif-dan-pameran', 1, '2026-06-22 03:59:40', '2026-06-22 03:59:40'),
(28, 6, 'Program Studi Bahasa Inggris', 'sarjana', 'program-studi-bahasa-inggris', 1, '2026-06-22 03:59:40', '2026-06-22 03:59:40');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('8gPFHSnZ3SmlHyEvnPozUcUnL74U9dIZJa6rsXmC', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJLSVJMenJDWGFMV01PODNINWl3NTJMZXREbG9WenM2dTRUajU4NzFhIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2FkbWluXC9kb3NlblwvY3JlYXRlIiwicm91dGUiOiJhZG1pbi5kb3Nlbi5jcmVhdGUifSwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjN9', 1785945688),
('slNUGpZC7efgNQLV1qz9eH5HPg4NWBZlt0hhnaoD', NULL, '127.0.0.1', 'curl/8.21.0', 'eyJfdG9rZW4iOiJ1OUFSMXhFVzVjRTJBelROZHc1R01iYUptcVlCdFNRSnJ1bmQ0UDdyIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==', 1785942853);

-- --------------------------------------------------------

--
-- Table structure for table `system_settings`
--

CREATE TABLE `system_settings` (
  `id` bigint UNSIGNED NOT NULL,
  `setting_key` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `setting_value` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `system_settings`
--

INSERT INTO `system_settings` (`id`, `setting_key`, `setting_value`, `created_at`, `updated_at`) VALUES
(1, 'app_name', 'Sistem Monitoring Kepuasan Layanan POLMED', '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(2, 'app_version', '1.0.0', '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(3, 'app_timezone', 'Asia/Jakarta', '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(4, 'app_locale', 'id', '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(5, 'kuesioner_min_nilai', '1', '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(6, 'kuesioner_max_nilai', '5', '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(7, 'kuesioner_default_status', 'draft', '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(8, 'kuesioner_tahun_akademik', '2024/2025', '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(9, 'kuesioner_semester', 'Genap', '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(10, 'maintenance_mode', 'false', '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(11, 'maintenance_message', 'Sistem sedang dalam pemeliharaan. Silakan coba lagi nanti.', '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(12, 'kuesioner_status', 'open', '2026-06-22 04:08:21', '2026-06-22 04:08:21');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `username` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('super_admin','admin','dosen','mahasiswa') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'mahasiswa',
  `nidn` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nim` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kelas` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kelas_id` bigint UNSIGNED DEFAULT NULL,
  `jurusan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `prodi_id` bigint UNSIGNED DEFAULT NULL,
  `admin_prodi_id` bigint UNSIGNED DEFAULT NULL,
  `avatar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `last_login` timestamp NULL DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `name`, `email`, `email_verified_at`, `password`, `role`, `nidn`, `nim`, `kelas`, `kelas_id`, `jurusan`, `prodi_id`, `admin_prodi_id`, `avatar`, `tanggal_lahir`, `last_login`, `is_active`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'superadmin', 'Super Administrator', 'superadmin@polmed.ac.id', NULL, '$2a$12$sJOrxQL3C.WXmv94akB8heeoet/KwegWtTcG1z1/Q9hxWCSOZdKQS', 'super_admin', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, '2026-06-22 03:59:41', '2026-06-22 03:59:41'),
(2, 'admin.ti', 'Admin Teknik Informatika', 'admin.ti@polmed.ac.id', NULL, '$2y$12$DSDGB1QmzLTwYS.k5MrY7e1KtpE2EGEO6L/jjEwK3H42o6uc2MRdi', 'admin', NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL, 1, NULL, '2026-06-22 03:59:41', '2026-06-22 03:59:41'),
(3, 'admin.mi', 'Admin Manajemen Informatika', 'admin.mi@polmed.ac.id', NULL, '$2y$12$VgDaRyKxADhDsJHOueJDoO1ppms9VyFIRqMQp.kgVIR/slHJ4sMhC', 'admin', NULL, NULL, NULL, NULL, NULL, 17, NULL, NULL, NULL, NULL, 1, NULL, '2026-06-22 03:59:41', '2026-06-22 03:59:41'),
(4, 'admin.sipil', 'Admin Teknik Sipil', 'admin.sipil@polmed.ac.id', NULL, '$2y$12$86AVcWmKmDc/5riLoICSGuYf0Z77T9iJeDTwHN1TkMm1iCiqKUsqe', 'admin', NULL, NULL, NULL, NULL, NULL, 7, NULL, NULL, NULL, NULL, 1, NULL, '2026-06-22 03:59:41', '2026-06-22 03:59:41'),
(5, 'wiwin.banjarnahor', 'Wiwin Sry Adinda Banjarnahor, S.Kom., M.Sc.', 'wiwin.banjarnahor@polmed.ac.id', NULL, '$2y$12$B3vMaz4Wv/TenhCFcd3KDO4DeOZ/ftSKW6nQiMKp6RDjo3Y9PhaZe', 'dosen', '0120078505', NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL, 1, NULL, '2026-06-22 03:59:41', '2026-06-22 03:59:41'),
(6, 'benny.nasution', 'Dr. Benny Benyamin Nasution, Dipl. Ing., M. Eng', 'benny.nasution@polmed.ac.id', NULL, '$2y$12$REicbTbN89mFyNK4YoxK7.2EaF9wVNILY3GZwiwzLqrn9w6PdMsCK', 'dosen', '0009086807', NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL, 1, NULL, '2026-06-22 03:59:42', '2026-06-22 03:59:42'),
(7, 'yunita.siregar', 'Yunita Sari Siregar, S.T.,M.Kom', 'yunita.siregar@polmed.ac.id', NULL, '$2y$12$1GRlr6vjR8uFdE2hC5Prkuw8nXz9MUDqonjV0RkQr32/10glh3nuW', 'dosen', NULL, NULL, NULL, NULL, NULL, 17, NULL, NULL, NULL, NULL, 1, NULL, '2026-06-22 03:59:42', '2026-06-22 03:59:42'),
(8, 'marliana.sari', 'Marliana Sari, S.T., M.MSI', 'marliana.sari@polmed.ac.id', NULL, '$2y$12$BLAFcpkB4jy4lmDUD.WCheTPT07fgBC.yEjLGlH0Tz2NUuSlOS3tS', 'dosen', '0327037701', NULL, NULL, NULL, NULL, 17, NULL, NULL, NULL, NULL, 1, NULL, '2026-06-22 03:59:42', '2026-06-22 03:59:42'),
(9, 'junus.sinuraya', 'Junus Sinuraya, S.T., M. Kom.', 'junus.sinuraya@polmed.ac.id', NULL, '$2y$12$rjDttMXs3eL5n5W3JGw2qOxeQxs1qV2yS/GC6ls0LiX3sNQlQu/PS', 'dosen', '0110068103', NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL, 1, NULL, '2026-06-22 03:59:42', '2026-06-22 03:59:42'),
(10, 'orli.tumanggor', 'Orli Binta Tumanggor, S.Pd., M.Hum.', 'orli.tumanggor@polmed.ac.id', NULL, '$2y$12$xBLIFfFSs76i3BAIk200s.G8qu2oA2YEakAovVmMxsjaC/zKsHzxu', 'dosen', '0014069204', NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL, 1, NULL, '2026-06-22 03:59:42', '2026-06-22 03:59:42'),
(11, 'suci.khairani', 'Suci Khairani, S.Pd., M.Si', 'suci.khairani@polmed.ac.id', NULL, '$2y$12$bL90D3D6hLn3fQov6utPaO1mKGc7cq2Jzwt8f84dUIDM.gDO6Rp0m', 'dosen', '199208042019032029', NULL, NULL, NULL, NULL, 17, NULL, NULL, NULL, NULL, 1, NULL, '2026-06-22 03:59:42', '2026-06-22 03:59:42'),
(12, 'azanuddin', 'Azanuddin, S.Kom., M.Kom.', 'azanuddin@polmed.ac.id', NULL, '$2y$12$OVcAiUrmweKRI80JQnNjluCs3lI27uhOXdvnIi3EO1hbYQRuDdT1a', 'dosen', '2305112041', NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL, 1, NULL, '2026-06-22 03:59:43', '2026-06-22 03:59:43'),
(13, 'weno.syechu', 'Weno Syechu, M.Kom', 'weno.syechu@polmed.ac.id', NULL, '$2y$12$aJhna0.7kzFw7NVVk0yeyuRyAxA75Ii7/qBEq1H/v4Utuw2/y2Zwu', 'dosen', NULL, NULL, NULL, NULL, NULL, 17, NULL, NULL, NULL, NULL, 1, NULL, '2026-06-22 03:59:43', '2026-06-22 03:59:43'),
(14, 'amir.saleh', 'Amir Saleh, S.Pd.,M.Kom', 'amir.saleh@polmed.ac.id', NULL, '$2y$12$FU9SZJLhhgNHa.8UPfnK6uYl2cL6.lMthV/DOStcyo8/uac4399Dq', 'dosen', NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL, 1, NULL, '2026-06-22 03:59:43', '2026-06-22 03:59:43'),
(15, 'achmad.yani', 'Achmad Yani, S.T., M.Kom.', 'achmad.yani@polmed.ac.id', NULL, '$2y$12$PydMX3Q2zzgMAHgLFgmIzOQeeflvtnelJspJ52XwaVVdD74U2jaLa', 'dosen', NULL, NULL, NULL, NULL, NULL, 17, NULL, NULL, NULL, NULL, 1, NULL, '2026-06-22 03:59:43', '2026-06-22 03:59:43'),
(16, 'gunawan', 'Gunawan, S.T., M.Kom', 'gunawan@polmed.ac.id', NULL, '$2y$12$PFgIabmykcgsxIGkl2EEG.Zqb1mG.0j/MO3l36/D.joMerYKqZPyS', 'dosen', '19750604200003002', NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL, 1, NULL, '2026-06-22 03:59:43', '2026-06-22 03:59:43'),
(17, 'ajulio.sembiring', 'Ajulio Padly Sembiring, S.T., M.Kom.', 'ajulio.sembiring@polmed.ac.id', NULL, '$2y$12$xytLOdAd9RArsfrlbLuc0u2Xr9ZTzExcDaM7/DcKlmb1rn5HmBQnO', 'dosen', '0016079203', NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL, 1, NULL, '2026-06-22 03:59:44', '2026-06-22 03:59:44'),
(18, 'muhammad.riki', 'Muhammad Riki Atsauri, S.T.,M.Kom', 'muhammad.riki@polmed.ac.id', NULL, '$2y$12$C1YXnbfiOH7mtOjsXADJd.7s.HjTQg6iAf4slO30.ZhE3n2EgjI02', 'dosen', NULL, NULL, NULL, NULL, NULL, 17, NULL, NULL, NULL, NULL, 1, NULL, '2026-06-22 03:59:44', '2026-06-22 03:59:44'),
(19, 'mardiana', 'Mardiana, S.T., M.Kom', 'mardiana@polmed.ac.id', NULL, '$2y$12$FHEpZjZF6NAt8GJDk8HRm.9LXuxzV443mFfqhLMZBBwlnB1zHz3gq', 'dosen', NULL, NULL, NULL, NULL, NULL, 17, NULL, NULL, NULL, NULL, 1, NULL, '2026-06-22 03:59:44', '2026-06-22 03:59:44'),
(20, 'kadri.yusuf', 'Kadri Yusuf, S.T., M.Kom.', 'kadri.yusuf@polmed.ac.id', NULL, '$2y$12$gJ/.sY6Klil5CbT7cdG9DO7mgefHdb8JQh.ptGENGhXgalkGhIXEC', 'dosen', NULL, NULL, NULL, NULL, NULL, 17, NULL, NULL, NULL, NULL, 1, NULL, '2026-06-22 03:59:44', '2026-06-22 03:59:44'),
(21, 'winda.syafitri', 'Winda Syafitri, S.Pd., M.Pd.', 'winda.syafitri@polmed.ac.id', NULL, '$2y$12$RCAnqlu3kwJD.yWsNXlmROGgJZ2B8qGLHz8seXH3EipDDq6r6Kqly', 'dosen', NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL, 1, NULL, '2026-06-22 03:59:44', '2026-06-22 03:59:44'),
(22, 'aprilza.aswani', 'Aprilza Aswani, SPd., M.A.', 'aprilza.aswani@polmed.ac.id', NULL, '$2y$12$B2wd9Sm1AZLmeukByEtg.ON/kIuecT03szwhg/CIBwErYF43h9iTG', 'dosen', NULL, NULL, NULL, NULL, NULL, 17, NULL, NULL, NULL, NULL, 1, NULL, '2026-06-22 03:59:44', '2026-06-22 03:59:44'),
(23, 'purwa.putra', 'Purwa Hasan Putra, M.Kom', 'purwa.putra@polmed.ac.id', NULL, '$2y$12$9ZI2Gx97FoM2TAw1q.g41uWuOlwIu81ZF7mpLB6cEuJ6Ls15LiU4a', 'dosen', NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL, 1, NULL, '2026-06-22 03:59:45', '2026-06-22 03:59:45'),
(24, 'hermansyah.sembiring', 'Hermansyah Sembiring', 'hermansyah.sembiring@polmed.ac.id', NULL, '$2y$12$qosPDJkEUIP3LGagkdzsu.rWOr1bMltP.P5hGLMul0MJJ7GXJB.sG', 'dosen', NULL, NULL, NULL, NULL, NULL, 17, NULL, NULL, NULL, NULL, 1, NULL, '2026-06-22 03:59:45', '2026-06-22 03:59:45'),
(25, '202401001', 'Andi Saputra', 'andi.saputra@students.polmed.ac.id', NULL, '$2y$12$mtmyejaR4aK3hzcayDup4.9pyUjLxsmq.EDgYzv0g3nL0UEOMggba', 'mahasiswa', NULL, '202401001', 'TI-1A', NULL, NULL, 16, NULL, NULL, '2002-05-15', NULL, 1, NULL, '2026-06-22 03:59:45', '2026-06-22 03:59:45'),
(26, '202401002', 'Budi Santoso', 'budi.santoso@students.polmed.ac.id', NULL, '$2y$12$/F6vjmOk6Droc1QXd8tG0OJnpD4vBqyMI6ikF5Nh0TTYw1uwLYa3W', 'mahasiswa', NULL, '202401002', 'TI-1B', NULL, NULL, 16, NULL, NULL, '2001-10-20', NULL, 1, NULL, '2026-06-22 03:59:45', '2026-06-22 03:59:45'),
(27, '2305102006', 'Cindy Amelia', 'cindy.amelia@students.polmed.ac.id', NULL, '$2y$12$DkkFMV.BpObi.w4O8aLkyeEEm1otp13zWbBRBrdYm0.XaaZFaZIHW', 'mahasiswa', NULL, '2305102006', 'MI-1A', 1, 'Teknik Komputer dan Informatika', 17, NULL, NULL, '2026-06-22', NULL, 1, NULL, '2026-06-22 03:59:45', '2026-06-22 04:05:03'),
(28, '202401004', 'Doni Pratama', 'doni.pratama@students.polmed.ac.id', NULL, '$2y$12$IWP3U/jj32R1gVmGFW8sPO1Da1I6cXZFUywHm.vn/NONZuBCX9Biq', 'mahasiswa', NULL, '202401004', 'MI-1B', NULL, NULL, 17, NULL, NULL, '2002-07-25', NULL, 1, NULL, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(29, '202401005', 'Eka Fitriani', 'eka.fitriani@students.polmed.ac.id', NULL, '$2y$12$RA8N.jBt/jEDjW2r/PYfc.AGkhKcrZbt/gh2H2rCsXWk/zi/C8Icu', 'mahasiswa', NULL, '202401005', 'TI-1A', NULL, NULL, 16, NULL, NULL, '2003-01-05', NULL, 1, NULL, '2026-06-22 03:59:46', '2026-06-22 03:59:46'),
(30, 'hadi prayitno', 'hadi Prtyy', 'hadi.prayitno@students.polmed.ac.id', NULL, '$2y$12$Iz7j0QgTMYh5CvEeYi6dGuJ1NEnTbcrfmP/Wj/QAbgE02B8JfzpNO', 'mahasiswa', NULL, '2305102056', 'MI-1A', 1, 'Teknik Komputer dan Informatika', 17, NULL, NULL, '2004-11-11', NULL, 1, NULL, '2026-07-24 07:12:59', '2026-07-24 07:12:59'),
(31, 'jhovian', 'jhovian', 'jhovian@students.polmed.ac.id', NULL, '$2y$12$f1GAJQy2ocTvznhuZfUSUev.cEjzO.bjk2oGQ4/vuoESrmJ6C9PEm', 'mahasiswa', NULL, '2305102055', 'MI-1A', 1, 'Teknik Komputer dan Informatika', 17, NULL, NULL, '2026-07-21', NULL, 1, NULL, '2026-07-24 07:52:20', '2026-07-24 07:52:20');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_prodi`
--
ALTER TABLE `admin_prodi`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admin_prodi_user_id_prodi_id_unique` (`user_id`,`prodi_id`),
  ADD KEY `admin_prodi_prodi_id_foreign` (`prodi_id`),
  ADD KEY `admin_prodi_user_id_prodi_id_index` (`user_id`,`prodi_id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `dosen_mata_kuliah`
--
ALTER TABLE `dosen_mata_kuliah`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_dosen_mk_kelas` (`dosen_id`,`mata_kuliah_id`,`kelas_id`,`semester`,`tahun_akademik`),
  ADD KEY `dosen_mata_kuliah_dosen_id_index` (`dosen_id`),
  ADD KEY `dosen_mata_kuliah_mata_kuliah_id_index` (`mata_kuliah_id`),
  ADD KEY `dosen_mata_kuliah_kelas_id_index` (`kelas_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  ADD KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jurusan`
--
ALTER TABLE `jurusan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `jurusan_slug_unique` (`slug`);

--
-- Indexes for table `kelas`
--
ALTER TABLE `kelas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kelas_kode_kelas_unique` (`kode_kelas`),
  ADD KEY `kelas_prodi_id_index` (`prodi_id`),
  ADD KEY `kelas_angkatan_index` (`angkatan`);

--
-- Indexes for table `kuesioner_periode`
--
ALTER TABLE `kuesioner_periode`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kuesioner_periode_status_index` (`status`),
  ADD KEY `kuesioner_periode_is_active_index` (`is_active`),
  ADD KEY `kuesioner_periode_tanggal_mulai_index` (`tanggal_mulai`),
  ADD KEY `kuesioner_periode_tanggal_selesai_index` (`tanggal_selesai`),
  ADD KEY `kuesioner_periode_target_prodi_id_foreign` (`target_prodi_id`),
  ADD KEY `kuesioner_periode_prodi_id_index` (`prodi_id`);

--
-- Indexes for table `kuesioner_responses`
--
ALTER TABLE `kuesioner_responses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kuesioner_responses_responden_id_index` (`responden_id`),
  ADD KEY `kuesioner_responses_role_index` (`role`),
  ADD KEY `kuesioner_responses_dosen_id_index` (`dosen_id`),
  ADD KEY `kuesioner_responses_created_at_index` (`created_at`),
  ADD KEY `kuesioner_responses_periode_id_index` (`periode_id`),
  ADD KEY `kuesioner_responses_mata_kuliah_index` (`mata_kuliah`);

--
-- Indexes for table `log_aktivitas`
--
ALTER TABLE `log_aktivitas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `log_aktivitas_user_id_index` (`user_id`),
  ADD KEY `log_aktivitas_user_role_index` (`user_role`),
  ADD KEY `log_aktivitas_created_at_index` (`created_at`);

--
-- Indexes for table `mata_kuliah`
--
ALTER TABLE `mata_kuliah`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `mata_kuliah_kode_unique` (`kode`),
  ADD KEY `mata_kuliah_prodi_id_index` (`prodi_id`),
  ADD KEY `mata_kuliah_semester_index` (`semester`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifikasi`
--
ALTER TABLE `notifikasi`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifikasi_target_role_index` (`target_role`),
  ADD KEY `notifikasi_target_user_id_index` (`target_user_id`),
  ADD KEY `notifikasi_is_read_index` (`is_read`),
  ADD KEY `notifikasi_created_at_index` (`created_at`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `penilaian_dosen`
--
ALTER TABLE `penilaian_dosen`
  ADD PRIMARY KEY (`id`),
  ADD KEY `penilaian_dosen_dosen_id_index` (`dosen_id`),
  ADD KEY `penilaian_dosen_mahasiswa_id_index` (`mahasiswa_id`),
  ADD KEY `penilaian_dosen_created_at_index` (`created_at`),
  ADD KEY `penilaian_dosen_periode_id_index` (`periode_id`),
  ADD KEY `penilaian_dosen_prodi_id_index` (`prodi_id`);

--
-- Indexes for table `penilaian_fasilitas`
--
ALTER TABLE `penilaian_fasilitas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `penilaian_fasilitas_mahasiswa_id_index` (`mahasiswa_id`),
  ADD KEY `penilaian_fasilitas_created_at_index` (`created_at`),
  ADD KEY `penilaian_fasilitas_periode_id_index` (`periode_id`),
  ADD KEY `penilaian_fasilitas_prodi_id_index` (`prodi_id`);

--
-- Indexes for table `pertanyaan`
--
ALTER TABLE `pertanyaan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pertanyaan_is_active_index` (`is_active`),
  ADD KEY `pertanyaan_prodi_id_index` (`prodi_id`);

--
-- Indexes for table `prodi`
--
ALTER TABLE `prodi`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `prodi_slug_unique` (`slug`),
  ADD KEY `prodi_jurusan_id_foreign` (`jurusan_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `system_settings`
--
ALTER TABLE `system_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `system_settings_setting_key_unique` (`setting_key`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_username_unique` (`username`),
  ADD KEY `users_prodi_id_foreign` (`prodi_id`),
  ADD KEY `users_admin_prodi_id_index` (`admin_prodi_id`),
  ADD KEY `users_kelas_id_index` (`kelas_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_prodi`
--
ALTER TABLE `admin_prodi`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `dosen_mata_kuliah`
--
ALTER TABLE `dosen_mata_kuliah`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jurusan`
--
ALTER TABLE `jurusan`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `kelas`
--
ALTER TABLE `kelas`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `kuesioner_periode`
--
ALTER TABLE `kuesioner_periode`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `kuesioner_responses`
--
ALTER TABLE `kuesioner_responses`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `log_aktivitas`
--
ALTER TABLE `log_aktivitas`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `mata_kuliah`
--
ALTER TABLE `mata_kuliah`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `notifikasi`
--
ALTER TABLE `notifikasi`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `penilaian_dosen`
--
ALTER TABLE `penilaian_dosen`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `penilaian_fasilitas`
--
ALTER TABLE `penilaian_fasilitas`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `pertanyaan`
--
ALTER TABLE `pertanyaan`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=120;

--
-- AUTO_INCREMENT for table `prodi`
--
ALTER TABLE `prodi`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `system_settings`
--
ALTER TABLE `system_settings`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `admin_prodi`
--
ALTER TABLE `admin_prodi`
  ADD CONSTRAINT `admin_prodi_prodi_id_foreign` FOREIGN KEY (`prodi_id`) REFERENCES `prodi` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `admin_prodi_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `dosen_mata_kuliah`
--
ALTER TABLE `dosen_mata_kuliah`
  ADD CONSTRAINT `dosen_mata_kuliah_dosen_id_foreign` FOREIGN KEY (`dosen_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `dosen_mata_kuliah_kelas_id_foreign` FOREIGN KEY (`kelas_id`) REFERENCES `kelas` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `dosen_mata_kuliah_mata_kuliah_id_foreign` FOREIGN KEY (`mata_kuliah_id`) REFERENCES `mata_kuliah` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `kelas`
--
ALTER TABLE `kelas`
  ADD CONSTRAINT `kelas_prodi_id_foreign` FOREIGN KEY (`prodi_id`) REFERENCES `prodi` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `kuesioner_periode`
--
ALTER TABLE `kuesioner_periode`
  ADD CONSTRAINT `kuesioner_periode_prodi_id_foreign` FOREIGN KEY (`prodi_id`) REFERENCES `prodi` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `kuesioner_periode_target_prodi_id_foreign` FOREIGN KEY (`target_prodi_id`) REFERENCES `prodi` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `kuesioner_responses`
--
ALTER TABLE `kuesioner_responses`
  ADD CONSTRAINT `kuesioner_responses_dosen_id_foreign` FOREIGN KEY (`dosen_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `kuesioner_responses_periode_id_foreign` FOREIGN KEY (`periode_id`) REFERENCES `kuesioner_periode` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `kuesioner_responses_responden_id_foreign` FOREIGN KEY (`responden_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `log_aktivitas`
--
ALTER TABLE `log_aktivitas`
  ADD CONSTRAINT `log_aktivitas_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `mata_kuliah`
--
ALTER TABLE `mata_kuliah`
  ADD CONSTRAINT `mata_kuliah_prodi_id_foreign` FOREIGN KEY (`prodi_id`) REFERENCES `prodi` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `notifikasi`
--
ALTER TABLE `notifikasi`
  ADD CONSTRAINT `notifikasi_target_user_id_foreign` FOREIGN KEY (`target_user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `penilaian_dosen`
--
ALTER TABLE `penilaian_dosen`
  ADD CONSTRAINT `penilaian_dosen_dosen_id_foreign` FOREIGN KEY (`dosen_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `penilaian_dosen_mahasiswa_id_foreign` FOREIGN KEY (`mahasiswa_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `penilaian_dosen_periode_id_foreign` FOREIGN KEY (`periode_id`) REFERENCES `kuesioner_periode` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `penilaian_dosen_prodi_id_foreign` FOREIGN KEY (`prodi_id`) REFERENCES `prodi` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `penilaian_fasilitas`
--
ALTER TABLE `penilaian_fasilitas`
  ADD CONSTRAINT `penilaian_fasilitas_mahasiswa_id_foreign` FOREIGN KEY (`mahasiswa_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `penilaian_fasilitas_periode_id_foreign` FOREIGN KEY (`periode_id`) REFERENCES `kuesioner_periode` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `penilaian_fasilitas_prodi_id_foreign` FOREIGN KEY (`prodi_id`) REFERENCES `prodi` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `pertanyaan`
--
ALTER TABLE `pertanyaan`
  ADD CONSTRAINT `pertanyaan_prodi_id_foreign` FOREIGN KEY (`prodi_id`) REFERENCES `prodi` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `prodi`
--
ALTER TABLE `prodi`
  ADD CONSTRAINT `prodi_jurusan_id_foreign` FOREIGN KEY (`jurusan_id`) REFERENCES `jurusan` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_admin_prodi_id_foreign` FOREIGN KEY (`admin_prodi_id`) REFERENCES `prodi` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `users_kelas_id_foreign` FOREIGN KEY (`kelas_id`) REFERENCES `kelas` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `users_prodi_id_foreign` FOREIGN KEY (`prodi_id`) REFERENCES `prodi` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
