-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 16, 2026 at 08:08 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `lokapos_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `finance_transactions`
--

CREATE TABLE `finance_transactions` (
  `id` int(11) UNSIGNED NOT NULL,
  `user_id` int(11) UNSIGNED DEFAULT NULL,
  `type` varchar(20) NOT NULL,
  `amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `description` varchar(255) DEFAULT NULL,
  `date` date NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `finance_transactions`
--

INSERT INTO `finance_transactions` (`id`, `user_id`, `type`, `amount`, `description`, `date`, `created_at`, `updated_at`) VALUES
(1, 3, 'income', 500000.00, 'donasi dari dhias', '2026-06-13', '2026-06-13 13:21:08', '2026-06-13 13:21:08'),
(2, 3, 'expense', 1500000.00, 'Restock bahan bahan', '2026-06-13', '2026-06-13 13:26:09', '2026-06-13 13:26:09'),
(3, 3, 'income', 150000.00, 'Pemasukan Test', '2026-06-16', '2026-06-16 05:51:23', '2026-06-16 05:51:23');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `version` varchar(255) NOT NULL,
  `class` varchar(255) NOT NULL,
  `group` varchar(255) NOT NULL,
  `namespace` varchar(255) NOT NULL,
  `time` int(11) NOT NULL,
  `batch` int(11) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `version`, `class`, `group`, `namespace`, `time`, `batch`) VALUES
(1, '20260519033000', 'App\\Database\\Migrations\\CreateSystemSettings', 'default', 'App', 1781071853, 1),
(2, '20260519034500', 'App\\Database\\Migrations\\CreateFinanceTransactions', 'default', 'App', 1781071853, 1),
(3, '20260519035000', 'App\\Database\\Migrations\\AddUserIdToStores', 'default', 'App', 1781071853, 1),
(4, '20260519110000', 'App\\Database\\Migrations\\AddUserIdToFinanceTransactions', 'default', 'App', 1781071853, 1),
(5, '20260519120000', 'App\\Database\\Migrations\\AddUserIdToSuppliers', 'default', 'App', 1781071853, 1),
(6, '20260519130000', 'App\\Database\\Migrations\\IntegrateLokaGroupWithWarkopMamih', 'default', 'App', 1781071853, 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock` int(11) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `store_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `price`, `stock`, `image`, `store_id`, `created_at`, `updated_at`) VALUES
(7, 'Kopi Hitam', 8000.00, 8, 'product_images/ndllTw0XbINIaw2Z60nnAI8M8B3RdTZVu2x8Hneb.jpg', 3, '2026-04-28 12:01:51', '2026-06-13 13:23:14'),
(8, 'Kopi Susu', 12000.00, 10, 'product_images/gTOoirx6y4WEc5YS52rLTO7crXcAXSCFEWTX7ufJ.jpg', 3, '2026-04-28 12:01:51', '2026-04-28 20:56:09'),
(9, 'Es Kopi Susu', 15000.00, 5, 'product_images/hIwkKXEzis4fMdaEGifW902NaqPfANIvcuwhTiFy.jpg', 3, '2026-04-28 12:01:51', '2026-06-13 13:23:14'),
(10, 'Teh Tarik', 10000.00, 0, 'product_images/wDc29bwiHbZwVYJw3T7wDIlKsmvQ1DOucZKlwcNE.jpg', 3, '2026-04-28 12:01:51', '2026-04-28 20:53:45'),
(11, 'Es Teh Manis', 7000.00, 89, 'product_images/rh9dJI7mO8W6Xq3HAI5u8dAcRSA7EQ8q1Uy4Miia.jpg', 3, '2026-04-28 12:01:51', '2026-04-28 12:13:28'),
(12, 'Lemon Tea', 12000.00, 19, 'product_images/pvKQ6KJ45KWXvDd3AcU3O4KkyGeaXYMSyroaojCk.jpg', 3, '2026-04-28 12:01:51', '2026-06-13 13:23:14'),
(13, 'Roti Bakar Cokelat', 12000.00, 45, 'product_images/tcGoJLBw7qkStAudm55lvlLkqIaVS61iMHguFDMM.jpg', 3, '2026-04-28 12:01:51', '2026-04-28 12:14:14'),
(14, 'Roti Bakar Keju', 13000.00, 45, 'product_images/PMAFNGdDUmGSf60Hxna9W8vPso03lhACX0FUastm.jpg', 3, '2026-04-28 12:01:51', '2026-04-28 12:21:00'),
(15, 'Pisang Goreng', 10000.00, 40, 'product_images/n35hNYcZ78NQzqIbiXTIMLTu7DddVCnRgtkzCTAc.jpg', 3, '2026-04-28 12:01:51', '2026-04-28 12:21:40'),
(16, 'Mendoan', 9000.00, 35, 'product_images/rZP595BNLRzU5xQPtCUvBZQKg7XUUUnnhdFipnt7.jpg', 3, '2026-04-28 12:01:51', '2026-04-28 12:22:42'),
(19, 'Bakwan Goreng', 10000.00, 29, 'product_images/5GoqmDUt53YRZ93mR9K7IIF46gRqIZoJaS6JtLnu.jpg', 3, '2026-04-28 12:01:51', '2026-06-13 13:23:14'),
(20, 'Bakso Urat', 15000.00, 57, NULL, 4, '2026-04-28 12:01:51', '2026-06-16 05:15:29'),
(21, 'Bakso Halus', 13000.00, 79, NULL, 4, '2026-04-28 12:01:51', '2026-06-16 05:15:05'),
(22, 'Mie Bakso', 18000.00, 60, NULL, 4, '2026-04-28 12:01:51', '2026-04-28 12:01:51'),
(23, 'Es Teh Manis', 7000.00, 77, NULL, 4, '2026-04-28 12:01:51', '2026-06-16 05:15:29'),
(24, 'Teh Manis', 6000.00, 100, NULL, 4, '2026-04-28 12:01:51', '2026-04-28 12:01:51'),
(25, 'Lontong', 7000.00, 50, NULL, 4, '2026-04-28 12:01:51', '2026-04-28 12:01:51'),
(26, 'Siomay', 12000.00, 40, NULL, 4, '2026-04-28 12:01:51', '2026-04-28 12:01:51'),
(55, 'Mie Rebus Telur', 9000.00, 35, 'product_images/8bm77M9icVY0WbgVn1RDQkiHg4PYKZ03CiIsphxQ.jpg', 3, '2026-04-28 12:01:51', '2026-04-28 12:22:27'),
(56, 'Kopi Hitam Kapal Api', 4000.00, 50, NULL, 4, '2026-04-28 12:01:51', '2026-04-28 12:01:51'),
(57, 'Kopi Susu Indocafe', 5000.00, 50, NULL, 4, '2026-04-28 12:01:51', '2026-04-28 12:01:51'),
(58, 'Indomie Telur Kornet', 12000.00, 29, NULL, 4, '2026-04-28 12:01:51', '2026-06-16 05:15:05'),
(59, 'Nutrisari Jeruk (Es)', 4000.00, 60, NULL, 4, '2026-04-28 12:01:51', '2026-04-28 12:01:51'),
(60, 'Roti Bakar Coklat Keju', 12000.00, 20, NULL, 4, '2026-04-28 12:01:51', '2026-04-28 12:01:51'),
(61, 'Gorengan Mendoan', 2000.00, 99, NULL, 4, '2026-04-28 12:01:51', '2026-06-16 05:15:05'),
(62, 'Omelet / Telur Dadar', 6000.00, 40, NULL, 4, '2026-04-28 12:01:51', '2026-04-28 12:01:51'),
(63, 'Extra Joss Susu', 5000.00, 50, NULL, 4, '2026-04-28 12:01:51', '2026-04-28 12:01:51'),
(64, 'Mie Rebus Telur', 9000.00, 35, NULL, 4, '2026-04-28 12:01:51', '2026-04-28 12:01:51');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('cXSCBWLauXjBtnW3O3xlsGsKw89HbRHXZivjhnp1', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', 'YTo1OntzOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjY6Il90b2tlbiI7czo0MDoiUnZlZDNQOGFadTBnYmFiSmE1cjM5YjhFM1lOb1JFQnVUTjJicTQyaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9vcmRlcnMiO3M6NToicm91dGUiO3M6Njoib3JkZXJzIjt9czo4OiJzdG9yZV9pZCI7aTo0O3M6MTA6InN0b3JlX25hbWUiO3M6MTQ6IkJha3NvIFBhayBKYXlhIjt9', 1781589444),
('JZMQ6Np4QhhOfZgDXNUjFbuUYfqQwDDIMVAJLYWF', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', 'YTo1OntzOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjY6Il90b2tlbiI7czo0MDoiWnVvS3BDSXJNanYyaUE1cGRrQ3NaSUprSTRrMUZFSkQxSjVPWlNXRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9vcmRlcnMiO3M6NToicm91dGUiO3M6Njoib3JkZXJzIjt9czo4OiJzdG9yZV9pZCI7aTo3O3M6MTA6InN0b3JlX25hbWUiO3M6MTI6IldhcmtvcCBQYXBpaCI7fQ==', 1781358959);

-- --------------------------------------------------------

--
-- Table structure for table `stores`
--

CREATE TABLE `stores` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `pin` varchar(6) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `stores`
--

INSERT INTO `stores` (`id`, `name`, `pin`, `created_at`, `updated_at`, `user_id`) VALUES
(3, 'Warkop Mamih', '123456', '2026-04-28 12:01:51', '2026-06-15 22:14:13', 3),
(4, 'Bakso Pak Jaya', '654321', '2026-04-28 12:01:51', '2026-04-28 12:01:51', 3);

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(11) UNSIGNED DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `products_supplied` text DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `suppliers`
--

INSERT INTO `suppliers` (`id`, `user_id`, `name`, `phone`, `address`, `products_supplied`, `is_active`, `created_at`, `updated_at`) VALUES
(1, NULL, 'PT. Sumber Makmur', '08123456789', 'Jl. Sudirman No. 123, Jakarta Selatan', 'Roti, Pisang, Mendoan', 1, '2026-04-28 12:01:51', '2026-04-28 21:08:16'),
(2, NULL, 'CV. Fresh Drink', '08198765432', 'Jl. Kemayoran No. 456, Jakarta Pusat', 'Teh cap kaki bango, Teh Tarik, Susu', 1, '2026-04-28 12:01:51', '2026-04-28 21:08:35'),
(3, NULL, 'Toko Grosir ABC', '08155666777', 'Jl. Munjul No. 789, Jakarta Timur', 'Telur, Minyak, Gula, Tepung', 0, '2026-04-28 12:01:51', '2026-04-28 21:08:57'),
(4, 2, 'Indo Kopi Lestari (Kopi & Gula)', '081234567890', 'Jl. Kopi Harum No. 12, Bandung', 'Kopi Bubuk, Biji Kopi, Teh Celup, Gula Pasir', 1, '2026-06-13 13:32:55', '2026-06-13 13:32:55'),
(5, 2, 'Mitra Dairy (Susu & Krimer)', '081987654321', 'Kawasan Industri Sentul, Bogor', 'Susu Kental Manis (SKM), Susu UHT, Krimer Bubuk', 1, '2026-06-13 13:32:55', '2026-06-13 13:32:55'),
(6, 2, 'CV Indo Pangan (Mi & Sembako)', '082122334455', 'Ruko Sukses Makmur Blok B-5, Depok', 'Indomie Goreng/Kuah, Telur Ayam, Minyak Goreng, Beras', 1, '2026-06-13 13:32:55', '2026-06-13 13:32:55'),
(7, 2, 'Sumber Segar (Es & Air Galon)', '085711223344', 'Jl. Es Balok No. 3A, Jakarta', 'Es Batu Kristal, Air Mineral Galon/Botol', 1, '2026-06-13 13:32:55', '2026-06-13 13:32:55'),
(8, 2, 'Roti Barokah (Roti & Cemilan)', '081399887766', 'Jl. Roti Hangat No. 17, Tangerang', 'Roti Tawar, Pisang Uli, Cemilan Kemasan', 1, '2026-06-13 13:32:55', '2026-06-13 13:32:55'),
(9, 3, 'Indo Kopi Lestari (Kopi & Gula)', '081234567890', 'Jl. Kopi Harum No. 12, Bandung', 'Kopi Bubuk, Biji Kopi, Teh Celup, Gula Pasir', 1, '2026-06-13 13:32:55', '2026-06-13 13:32:55'),
(10, 3, 'Mitra Dairy (Susu & Krimer)', '081987654321', 'Kawasan Industri Sentul, Bogor', 'Susu Kental Manis (SKM), Susu UHT, Krimer Bubuk', 1, '2026-06-13 13:32:55', '2026-06-13 13:32:55'),
(11, 3, 'CV Indo Pangan (Mi & Sembako)', '082122334455', 'Ruko Sukses Makmur Blok B-5, Depok', 'Indomie Goreng/Kuah, Telur Ayam, Minyak Goreng, Beras', 1, '2026-06-13 13:32:55', '2026-06-13 13:32:55'),
(12, 3, 'Sumber Segar (Es & Air Galon)', '085711223344', 'Jl. Es Balok No. 3A, Jakarta', 'Es Batu Kristal, Air Mineral Galon/Botol', 1, '2026-06-13 13:32:55', '2026-06-13 13:32:55'),
(13, 3, 'Roti Barokah (Roti & Cemilan)', '081399887766', 'Jl. Roti Hangat No. 17, Tangerang', 'Roti Tawar, Pisang Uli, Cemilan Kemasan', 1, '2026-06-13 13:32:55', '2026-06-13 13:32:55'),
(14, 3, 'PT. Daging Indostra', '0812332112', 'jl rumah dhias no 12', 'daging giling dan kecap', 1, '2026-06-15 22:20:35', '2026-06-15 22:20:35');

-- --------------------------------------------------------

--
-- Table structure for table `system_settings`
--

CREATE TABLE `system_settings` (
  `id` int(11) UNSIGNED NOT NULL,
  `setting_key` varchar(191) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `system_settings`
--

INSERT INTO `system_settings` (`id`, `setting_key`, `setting_value`, `created_at`, `updated_at`) VALUES
(1, 'owner_email', 'dhiastharwan2006@gmail.com', NULL, NULL),
(2, 'business_name', 'Warkop Mamih', NULL, NULL),
(3, 'owner_email', 'akhairunisand@gmail.com', NULL, NULL),
(4, 'business_name', 'Warkop Mamih', NULL, NULL),
(5, 'owner_email', 'muhammaddhiastharwan02@gmail.com', NULL, NULL),
(6, 'business_name', 'Warkop Mamih', NULL, NULL),
(7, 'owner_email', 'dhiastharwan2006@gmail.com', NULL, NULL),
(8, 'business_name', 'Warkop Mamih', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `store_id` bigint(20) UNSIGNED NOT NULL,
  `total_amount` decimal(12,2) NOT NULL,
  `paid_amount` decimal(12,2) NOT NULL,
  `change_amount` decimal(12,2) DEFAULT NULL,
  `status` enum('pending','success','completed','cancelled','expired') NOT NULL DEFAULT 'pending',
  `payment_method` varchar(255) NOT NULL DEFAULT 'cash',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`id`, `store_id`, `total_amount`, `paid_amount`, `change_amount`, `status`, `payment_method`, `created_at`, `updated_at`) VALUES
(29, 3, 65000.00, 65000.00, 0.00, 'success', 'cash', '2026-04-09 16:19:51', '2026-04-28 12:27:57'),
(30, 3, 21000.00, 21000.00, 0.00, 'success', 'cash', '2026-04-12 15:03:51', '2026-04-28 12:27:57'),
(31, 3, 48000.00, 48000.00, 0.00, 'success', 'qris', '2026-04-12 05:30:51', '2026-04-28 12:27:57'),
(32, 3, 12000.00, 12000.00, 0.00, 'success', 'qris', '2026-04-14 21:24:51', '2026-04-28 12:27:57'),
(33, 3, 67000.00, 67000.00, 0.00, 'success', 'qris', '2026-04-09 02:20:51', '2026-04-28 12:27:57'),
(34, 3, 43000.00, 63000.00, 20000.00, 'success', 'cash', '2026-04-11 01:38:51', '2026-04-28 12:27:57'),
(35, 3, 44000.00, 44000.00, 0.00, 'success', 'cash', '2026-04-06 22:09:51', '2026-04-28 12:27:57'),
(36, 3, 18000.00, 18000.00, 0.00, 'success', 'cash', '2026-03-30 11:34:51', '2026-04-28 12:27:57'),
(37, 3, 79000.00, 79000.00, 0.00, 'success', 'transfer', '2026-04-02 05:02:51', '2026-04-28 12:27:57'),
(38, 3, 74000.00, 74000.00, 0.00, 'success', 'transfer', '2026-04-09 08:45:51', '2026-04-28 12:27:57'),
(39, 3, 12000.00, 12000.00, 0.00, 'success', 'qris', '2026-04-17 14:42:51', '2026-04-28 12:27:57'),
(40, 3, 10000.00, 10000.00, 0.00, 'success', 'transfer', '2026-04-26 13:29:51', '2026-04-28 12:27:57'),
(41, 3, 51000.00, 51000.00, 0.00, 'success', 'transfer', '2026-04-06 04:32:51', '2026-04-28 12:27:57'),
(42, 4, 19000.00, 19000.00, 0.00, 'success', 'transfer', '2026-04-27 10:08:51', '2026-04-28 12:27:57'),
(43, 4, 38000.00, 38000.00, 0.00, 'success', 'transfer', '2026-04-03 19:59:51', '2026-04-28 12:27:57'),
(44, 4, 62000.00, 62000.00, 0.00, 'success', 'qris', '2026-04-06 01:32:51', '2026-04-28 12:27:57'),
(45, 4, 24000.00, 24000.00, 0.00, 'success', 'cash', '2026-04-25 09:02:51', '2026-04-28 12:27:57'),
(46, 4, 99000.00, 99000.00, 0.00, 'success', 'qris', '2026-04-13 04:42:51', '2026-04-28 12:27:57'),
(47, 4, 111000.00, 141000.00, 30000.00, 'success', 'cash', '2026-04-23 01:58:51', '2026-04-28 12:27:57'),
(48, 4, 24000.00, 64000.00, 40000.00, 'success', 'cash', '2026-04-24 18:07:51', '2026-04-28 12:27:57'),
(49, 4, 66000.00, 66000.00, 0.00, 'success', 'qris', '2026-04-07 05:35:51', '2026-04-28 12:27:57'),
(50, 4, 66000.00, 66000.00, 0.00, 'success', 'qris', '2026-04-09 00:05:51', '2026-04-28 12:27:57'),
(51, 4, 108000.00, 108000.00, 0.00, 'success', 'qris', '2026-04-16 23:24:51', '2026-04-28 12:27:57'),
(52, 4, 2000.00, 2000.00, 0.00, 'success', 'qris', '2026-04-22 14:24:51', '2026-04-28 12:27:57'),
(53, 4, 102000.00, 102000.00, 0.00, 'success', 'transfer', '2026-03-31 05:47:51', '2026-04-28 12:27:57'),
(54, 4, 90000.00, 140000.00, 50000.00, 'success', 'cash', '2026-04-18 22:51:51', '2026-04-28 12:27:57'),
(55, 4, 51000.00, 51000.00, 0.00, 'success', 'qris', '2026-03-30 09:25:51', '2026-04-28 12:27:57'),
(56, 3, 7000.00, 7000.00, 0.00, 'success', 'online', '2026-04-28 12:09:53', '2026-04-28 12:09:53'),
(57, 3, 105000.00, 115000.00, 10000.00, 'success', 'cash', '2026-06-13 13:23:13', '2026-06-13 13:23:13'),
(58, 4, 42000.00, 50000.00, 8000.00, 'success', 'cash', '2026-06-16 05:15:05', '2026-06-16 05:15:05'),
(59, 4, 271000.00, 300000.00, 29000.00, 'success', 'cash', '2026-06-16 05:15:29', '2026-06-16 05:15:29');

-- --------------------------------------------------------

--
-- Table structure for table `transaction_details`
--

CREATE TABLE `transaction_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `transaction_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transaction_details`
--

INSERT INTO `transaction_details` (`id`, `transaction_id`, `product_id`, `quantity`, `price`, `subtotal`, `created_at`, `updated_at`) VALUES
(74, 29, 15, 3, 10000.00, 30000.00, '2026-04-09 16:19:51', '2026-04-09 16:19:51'),
(75, 29, 19, 3, 10000.00, 30000.00, '2026-04-09 16:19:51', '2026-04-09 16:19:51'),
(77, 30, 15, 1, 10000.00, 10000.00, '2026-04-12 15:03:51', '2026-04-12 15:03:51'),
(80, 31, 7, 3, 8000.00, 24000.00, '2026-04-12 05:30:51', '2026-04-12 05:30:51'),
(81, 31, 11, 1, 7000.00, 7000.00, '2026-04-12 05:30:51', '2026-04-12 05:30:51'),
(82, 31, 16, 1, 9000.00, 9000.00, '2026-04-12 05:30:51', '2026-04-12 05:30:51'),
(85, 33, 8, 2, 12000.00, 24000.00, '2026-04-09 02:20:51', '2026-04-09 02:20:51'),
(86, 33, 11, 3, 7000.00, 21000.00, '2026-04-09 02:20:51', '2026-04-09 02:20:51'),
(87, 33, 12, 1, 12000.00, 12000.00, '2026-04-09 02:20:51', '2026-04-09 02:20:51'),
(89, 34, 7, 2, 8000.00, 16000.00, '2026-04-11 01:38:51', '2026-04-11 01:38:51'),
(90, 34, 10, 2, 10000.00, 20000.00, '2026-04-11 01:38:51', '2026-04-11 01:38:51'),
(91, 34, 11, 1, 7000.00, 7000.00, '2026-04-11 01:38:51', '2026-04-11 01:38:51'),
(95, 36, 16, 2, 9000.00, 18000.00, '2026-03-30 11:34:51', '2026-03-30 11:34:51'),
(96, 37, 7, 1, 8000.00, 8000.00, '2026-04-02 05:02:51', '2026-04-02 05:02:51'),
(97, 37, 16, 1, 9000.00, 9000.00, '2026-04-02 05:02:51', '2026-04-02 05:02:51'),
(100, 38, 9, 3, 15000.00, 45000.00, '2026-04-09 08:45:51', '2026-04-09 08:45:51'),
(101, 38, 19, 2, 10000.00, 20000.00, '2026-04-09 08:45:51', '2026-04-09 08:45:51'),
(102, 38, 55, 1, 9000.00, 9000.00, '2026-04-09 08:45:51', '2026-04-09 08:45:51'),
(103, 39, 8, 1, 12000.00, 12000.00, '2026-04-17 14:42:51', '2026-04-17 14:42:51'),
(104, 40, 10, 1, 10000.00, 10000.00, '2026-04-26 13:29:51', '2026-04-26 13:29:51'),
(105, 41, 7, 1, 8000.00, 8000.00, '2026-04-06 04:32:51', '2026-04-06 04:32:51'),
(106, 41, 11, 1, 7000.00, 7000.00, '2026-04-06 04:32:51', '2026-04-06 04:32:51'),
(108, 42, 20, 1, 15000.00, 15000.00, '2026-04-27 10:08:51', '2026-04-27 10:08:51'),
(109, 42, 61, 2, 2000.00, 4000.00, '2026-04-27 10:08:51', '2026-04-27 10:08:51'),
(110, 43, 24, 2, 6000.00, 12000.00, '2026-04-03 19:59:51', '2026-04-03 19:59:51'),
(111, 43, 25, 2, 7000.00, 14000.00, '2026-04-03 19:59:51', '2026-04-03 19:59:51'),
(112, 43, 26, 1, 12000.00, 12000.00, '2026-04-03 19:59:51', '2026-04-03 19:59:51'),
(113, 44, 56, 3, 4000.00, 12000.00, '2026-04-06 01:32:51', '2026-04-06 01:32:51'),
(114, 44, 58, 3, 12000.00, 36000.00, '2026-04-06 01:32:51', '2026-04-06 01:32:51'),
(115, 44, 59, 3, 4000.00, 12000.00, '2026-04-06 01:32:51', '2026-04-06 01:32:51'),
(116, 44, 61, 1, 2000.00, 2000.00, '2026-04-06 01:32:51', '2026-04-06 01:32:51'),
(117, 45, 58, 2, 12000.00, 24000.00, '2026-04-25 09:02:51', '2026-04-25 09:02:51'),
(118, 46, 26, 2, 12000.00, 24000.00, '2026-04-13 04:42:51', '2026-04-13 04:42:51'),
(119, 46, 58, 1, 12000.00, 12000.00, '2026-04-13 04:42:51', '2026-04-13 04:42:51'),
(120, 46, 60, 3, 12000.00, 36000.00, '2026-04-13 04:42:51', '2026-04-13 04:42:51'),
(121, 46, 64, 3, 9000.00, 27000.00, '2026-04-13 04:42:51', '2026-04-13 04:42:51'),
(122, 47, 21, 3, 13000.00, 39000.00, '2026-04-23 01:58:51', '2026-04-23 01:58:51'),
(123, 47, 25, 3, 7000.00, 21000.00, '2026-04-23 01:58:51', '2026-04-23 01:58:51'),
(124, 47, 60, 2, 12000.00, 24000.00, '2026-04-23 01:58:51', '2026-04-23 01:58:51'),
(125, 47, 64, 3, 9000.00, 27000.00, '2026-04-23 01:58:51', '2026-04-23 01:58:51'),
(126, 48, 60, 2, 12000.00, 24000.00, '2026-04-24 18:07:51', '2026-04-24 18:07:51'),
(127, 49, 21, 3, 13000.00, 39000.00, '2026-04-07 05:35:51', '2026-04-07 05:35:51'),
(128, 49, 25, 1, 7000.00, 7000.00, '2026-04-07 05:35:51', '2026-04-07 05:35:51'),
(129, 49, 56, 2, 4000.00, 8000.00, '2026-04-07 05:35:51', '2026-04-07 05:35:51'),
(130, 49, 59, 3, 4000.00, 12000.00, '2026-04-07 05:35:51', '2026-04-07 05:35:51'),
(131, 50, 24, 3, 6000.00, 18000.00, '2026-04-09 00:05:51', '2026-04-09 00:05:51'),
(132, 50, 58, 1, 12000.00, 12000.00, '2026-04-09 00:05:51', '2026-04-09 00:05:51'),
(133, 50, 60, 3, 12000.00, 36000.00, '2026-04-09 00:05:51', '2026-04-09 00:05:51'),
(134, 51, 22, 3, 18000.00, 54000.00, '2026-04-16 23:24:51', '2026-04-16 23:24:51'),
(135, 51, 26, 3, 12000.00, 36000.00, '2026-04-16 23:24:51', '2026-04-16 23:24:51'),
(136, 51, 64, 2, 9000.00, 18000.00, '2026-04-16 23:24:51', '2026-04-16 23:24:51'),
(137, 52, 61, 1, 2000.00, 2000.00, '2026-04-22 14:24:51', '2026-04-22 14:24:51'),
(138, 53, 22, 3, 18000.00, 54000.00, '2026-03-31 05:47:51', '2026-03-31 05:47:51'),
(139, 53, 26, 1, 12000.00, 12000.00, '2026-03-31 05:47:51', '2026-03-31 05:47:51'),
(140, 53, 60, 3, 12000.00, 36000.00, '2026-03-31 05:47:51', '2026-03-31 05:47:51'),
(141, 54, 20, 3, 15000.00, 45000.00, '2026-04-18 22:51:51', '2026-04-18 22:51:51'),
(142, 54, 25, 3, 7000.00, 21000.00, '2026-04-18 22:51:51', '2026-04-18 22:51:51'),
(143, 54, 26, 2, 12000.00, 24000.00, '2026-04-18 22:51:51', '2026-04-18 22:51:51'),
(144, 55, 25, 1, 7000.00, 7000.00, '2026-03-30 09:25:51', '2026-03-30 09:25:51'),
(145, 55, 59, 2, 4000.00, 8000.00, '2026-03-30 09:25:51', '2026-03-30 09:25:51'),
(146, 55, 60, 3, 12000.00, 36000.00, '2026-03-30 09:25:51', '2026-03-30 09:25:51'),
(147, 56, 11, 1, 7000.00, 7000.00, '2026-04-28 12:09:53', '2026-04-28 12:09:53'),
(148, 57, 7, 1, 8000.00, 8000.00, '2026-06-13 13:23:14', '2026-06-13 13:23:14'),
(149, 57, 9, 5, 15000.00, 75000.00, '2026-06-13 13:23:14', '2026-06-13 13:23:14'),
(150, 57, 19, 1, 10000.00, 10000.00, '2026-06-13 13:23:14', '2026-06-13 13:23:14'),
(151, 57, 12, 1, 12000.00, 12000.00, '2026-06-13 13:23:14', '2026-06-13 13:23:14'),
(152, 58, 21, 1, 13000.00, 13000.00, '2026-06-16 05:15:05', '2026-06-16 05:15:05'),
(153, 58, 20, 1, 15000.00, 15000.00, '2026-06-16 05:15:05', '2026-06-16 05:15:05'),
(154, 58, 61, 1, 2000.00, 2000.00, '2026-06-16 05:15:05', '2026-06-16 05:15:05'),
(155, 58, 58, 1, 12000.00, 12000.00, '2026-06-16 05:15:05', '2026-06-16 05:15:05'),
(156, 59, 20, 12, 15000.00, 180000.00, '2026-06-16 05:15:29', '2026-06-16 05:15:29'),
(157, 59, 23, 13, 7000.00, 91000.00, '2026-06-16 05:15:29', '2026-06-16 05:15:29');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(3, 'Boss Warkop 777', 'dhiastharwan2006@gmail.com', NULL, '$2y$10$BmLS1WaIBrjozIzBXM8VheTFYUzLGxuqAnOMuvkEb9kvRXyFhbbqu', NULL, '2026-06-13 13:19:43', '2026-06-13 07:02:36');

--
-- Indexes for dumped tables
--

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
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `finance_transactions`
--
ALTER TABLE `finance_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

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
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_store_id_foreign` (`store_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `stores`
--
ALTER TABLE `stores`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `system_settings`
--
ALTER TABLE `system_settings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `setting_key` (`setting_key`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transactions_store_id_foreign` (`store_id`);

--
-- Indexes for table `transaction_details`
--
ALTER TABLE `transaction_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transaction_details_transaction_id_foreign` (`transaction_id`),
  ADD KEY `transaction_details_product_id_foreign` (`product_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `finance_transactions`
--
ALTER TABLE `finance_transactions`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT for table `stores`
--
ALTER TABLE `stores`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `system_settings`
--
ALTER TABLE `system_settings`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=60;

--
-- AUTO_INCREMENT for table `transaction_details`
--
ALTER TABLE `transaction_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=158;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_store_id_foreign` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_store_id_foreign` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `transaction_details`
--
ALTER TABLE `transaction_details`
  ADD CONSTRAINT `transaction_details_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transaction_details_transaction_id_foreign` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
