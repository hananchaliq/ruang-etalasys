-- phpMyAdmin SQL Dump
-- version 6.0.0-dev+20251026.88b7dfd0f0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 25, 2025 at 05:17 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `nan_ruang_etalasys`
--

-- --------------------------------------------------------

--
-- Table structure for table `attendance`
--

CREATE TABLE `attendance` (
  `id` int NOT NULL,
  `employee_id` int NOT NULL,
  `date` date NOT NULL,
  `status` enum('present','absent','late','leave') NOT NULL,
  `note` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `attendance`
--

INSERT INTO `attendance` (`id`, `employee_id`, `date`, `status`, `note`, `created_at`) VALUES
(1, 1, '2025-01-03', 'present', 'On time', '2025-11-24 01:34:17'),
(2, 2, '2025-01-03', 'late', 'Traffic jam', '2025-11-24 01:34:17'),
(3, 3, '2025-01-03', 'absent', 'Sakit, izin', '2025-11-24 01:34:17'),
(4, 4, '2025-01-04', 'present', 'Datang tepat waktu', '2025-11-24 01:34:17'),
(5, 5, '2025-01-04', 'leave', 'Acara keluarga', '2025-11-24 01:34:17'),
(6, 1, '2025-01-05', 'late', 'Bangun kesiangan', '2025-11-24 01:34:17'),
(7, 2, '2025-01-05', 'present', 'Normal', '2025-11-24 01:34:17'),
(8, 3, '2025-01-05', 'present', 'Normal', '2025-11-24 01:34:17'),
(9, 4, '2025-01-06', 'absent', 'Tanpa keterangan', '2025-11-24 01:34:17'),
(10, 5, '2025-01-06', 'present', 'On time', '2025-11-24 01:34:17');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`) VALUES
(1, 'Food'),
(2, 'Drink'),
(3, 'Stuff');

-- --------------------------------------------------------

--
-- Table structure for table `clients`
--

CREATE TABLE `clients` (
  `id` int NOT NULL,
  `company_name` varchar(255) NOT NULL,
  `contact_person` varchar(150) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `address` text,
  `contract_start` date DEFAULT NULL,
  `contract_duration_months` int DEFAULT NULL,
  `targets` text,
  `segment_focus` varchar(100) DEFAULT NULL,
  `status` enum('active','completed','paused') DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `clients`
--

INSERT INTO `clients` (`id`, `company_name`, `contact_person`, `email`, `phone`, `address`, `contract_start`, `contract_duration_months`, `targets`, `segment_focus`, `status`, `created_at`) VALUES
(1, 'Alpha Corp', 'John Doe', 'john@alpha.com', '08123456789', NULL, '2025-01-01', 12, 'Increase sales, Improve branding', 'Retail', 'active', '2025-11-24 02:18:46'),
(2, 'Beta Ltd', 'Jane Smith', 'jane@beta.com', '08198765432', NULL, '2025-03-15', 6, 'Product Launch, Market Research', 'Technology', 'active', '2025-11-24 02:18:46'),
(3, 'Gamma Inc', 'Bob Tan', 'bob@gamma.com', '08112233445', NULL, '2025-02-10', 18, 'Customer Retention, Expansion', 'Healthcare', 'active', '2025-11-24 02:18:46'),
(4, 'Delta Solutions', 'Alice Lee', 'alice@delta.com', '08133445566', NULL, '2025-04-01', 10, 'Launch campaign, boost leads', 'Finance', 'active', '2025-11-24 02:24:51'),
(5, 'Epsilon Tech', 'Charlie Kim', 'charlie@epsilon.com', '08155667788', NULL, '2025-05-10', 8, 'Prototype testing, market survey', 'Technology', 'active', '2025-11-24 02:24:51');

-- --------------------------------------------------------

--
-- Table structure for table `client_attendance`
--

CREATE TABLE `client_attendance` (
  `id` int NOT NULL,
  `client_id` int NOT NULL,
  `date` date NOT NULL,
  `status` enum('present','absent') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `client_attendance`
--

INSERT INTO `client_attendance` (`id`, `client_id`, `date`, `status`) VALUES
(1, 1, '2025-03-01', 'present'),
(2, 1, '2025-03-05', 'absent'),
(3, 1, '2025-04-02', 'present'),
(4, 1, '2025-04-10', 'present'),
(5, 1, '2025-05-03', 'present'),
(6, 1, '2025-05-12', 'present'),
(7, 1, '2025-06-01', 'absent'),
(8, 1, '2025-06-08', 'present'),
(9, 1, '2025-07-05', 'present'),
(10, 1, '2025-07-10', 'present'),
(11, 1, '2025-08-02', 'present'),
(12, 1, '2025-08-15', 'absent'),
(13, 2, '2025-03-02', 'present'),
(14, 2, '2025-03-06', 'present'),
(15, 2, '2025-04-03', 'absent'),
(16, 2, '2025-04-11', 'present'),
(17, 2, '2025-05-05', 'present'),
(18, 2, '2025-05-13', 'present'),
(19, 2, '2025-06-02', 'present'),
(20, 2, '2025-06-09', 'present'),
(21, 2, '2025-07-06', 'absent'),
(22, 2, '2025-07-11', 'present'),
(23, 2, '2025-08-03', 'present'),
(24, 2, '2025-08-16', 'present'),
(25, 3, '2025-03-03', 'absent'),
(26, 3, '2025-03-07', 'present'),
(27, 3, '2025-04-04', 'present'),
(28, 3, '2025-04-12', 'absent'),
(29, 3, '2025-05-06', 'present'),
(30, 3, '2025-05-14', 'present'),
(31, 3, '2025-06-03', 'present'),
(32, 3, '2025-06-10', 'absent'),
(33, 3, '2025-07-07', 'present'),
(34, 3, '2025-07-12', 'present'),
(35, 3, '2025-08-04', 'present'),
(36, 3, '2025-08-17', 'absent'),
(37, 4, '2025-03-04', 'present'),
(38, 4, '2025-03-08', 'present'),
(39, 4, '2025-04-05', 'absent'),
(40, 4, '2025-04-13', 'present'),
(41, 4, '2025-05-07', 'present'),
(42, 4, '2025-05-15', 'present'),
(43, 4, '2025-06-04', 'absent'),
(44, 4, '2025-06-11', 'present'),
(45, 4, '2025-07-08', 'present'),
(46, 4, '2025-07-13', 'present'),
(47, 4, '2025-08-05', 'present'),
(48, 4, '2025-08-18', 'absent'),
(49, 5, '2025-03-05', 'present'),
(50, 5, '2025-03-09', 'absent'),
(51, 5, '2025-04-06', 'present'),
(52, 5, '2025-04-14', 'present'),
(53, 5, '2025-05-08', 'present'),
(54, 5, '2025-05-16', 'absent'),
(55, 5, '2025-06-05', 'present'),
(56, 5, '2025-06-12', 'present'),
(57, 5, '2025-07-09', 'present'),
(58, 5, '2025-07-14', 'present'),
(59, 5, '2025-08-06', 'absent'),
(60, 5, '2025-08-19', 'present');

-- --------------------------------------------------------

--
-- Table structure for table `client_progress`
--

CREATE TABLE `client_progress` (
  `id` int NOT NULL,
  `client_id` int NOT NULL,
  `month_index` int NOT NULL,
  `progress_percent` int NOT NULL,
  `notes` text,
  `recorded_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `client_progress`
--

INSERT INTO `client_progress` (`id`, `client_id`, `month_index`, `progress_percent`, `notes`, `recorded_at`) VALUES
(1, 1, 1, 5, NULL, '2025-11-24 02:23:33'),
(2, 1, 2, 15, NULL, '2025-11-24 02:23:33'),
(3, 1, 3, 30, NULL, '2025-11-24 02:23:33'),
(4, 1, 4, 45, NULL, '2025-11-24 02:23:33'),
(5, 1, 5, 60, NULL, '2025-11-24 02:23:33'),
(6, 1, 6, 75, NULL, '2025-11-24 02:23:33'),
(7, 1, 7, 90, NULL, '2025-11-24 02:23:33'),
(8, 1, 8, 100, NULL, '2025-11-24 02:23:33'),
(9, 2, 1, 10, NULL, '2025-11-24 02:23:33'),
(10, 2, 2, 20, NULL, '2025-11-24 02:23:33'),
(11, 2, 3, 35, NULL, '2025-11-24 02:23:33'),
(12, 2, 4, 50, NULL, '2025-11-24 02:23:33'),
(13, 2, 5, 65, NULL, '2025-11-24 02:23:33'),
(14, 2, 6, 80, NULL, '2025-11-24 02:23:33'),
(15, 3, 1, 8, NULL, '2025-11-24 02:23:33'),
(16, 3, 2, 18, NULL, '2025-11-24 02:23:33'),
(17, 3, 3, 28, NULL, '2025-11-24 02:23:33'),
(18, 3, 4, 38, NULL, '2025-11-24 02:23:33'),
(19, 3, 5, 48, NULL, '2025-11-24 02:23:33'),
(20, 3, 6, 58, NULL, '2025-11-24 02:23:33'),
(21, 3, 7, 68, NULL, '2025-11-24 02:23:33'),
(22, 3, 8, 78, NULL, '2025-11-24 02:23:33'),
(23, 3, 9, 88, NULL, '2025-11-24 02:23:33'),
(24, 3, 10, 98, NULL, '2025-11-24 02:23:33'),
(25, 4, 1, 5, NULL, '2025-11-24 02:24:59'),
(26, 4, 2, 12, NULL, '2025-11-24 02:24:59'),
(27, 4, 3, 8, NULL, '2025-11-24 02:24:59'),
(28, 4, 4, 15, NULL, '2025-11-24 02:24:59'),
(29, 4, 5, 20, NULL, '2025-11-24 02:24:59'),
(30, 4, 6, 18, NULL, '2025-11-24 02:24:59'),
(31, 4, 7, 25, NULL, '2025-11-24 02:24:59'),
(32, 4, 8, 30, NULL, '2025-11-24 02:24:59'),
(33, 4, 9, 28, NULL, '2025-11-24 02:24:59'),
(34, 4, 10, 35, NULL, '2025-11-24 02:24:59'),
(35, 5, 1, 10, NULL, '2025-11-24 02:24:59'),
(36, 5, 2, 18, NULL, '2025-11-24 02:24:59'),
(37, 5, 3, 12, NULL, '2025-11-24 02:24:59'),
(38, 5, 4, 20, NULL, '2025-11-24 02:24:59'),
(39, 5, 5, 22, NULL, '2025-11-24 02:24:59'),
(40, 5, 6, 19, NULL, '2025-11-24 02:24:59'),
(41, 5, 7, 25, NULL, '2025-11-24 02:24:59'),
(42, 5, 8, 28, NULL, '2025-11-24 02:24:59');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` int NOT NULL,
  `name` varchar(150) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `address` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `name`, `phone`, `address`, `created_at`) VALUES
(1, 'Budi', '081234000111', 'Geliting', '2025-11-23 13:39:43'),
(2, 'Sari', '081234000222', 'Nangatevi', '2025-11-23 13:39:43'),
(3, 'Andi', '081234000333', 'Mebung', '2025-11-23 05:39:43'),
(4, 'Dewi', '081234000444', 'Air Besi', '2025-11-23 05:39:43'),
(5, 'Rian', '081234000555', 'Kalabahi', '2025-11-23 05:39:43'),
(6, 'Tina', '081234000666', 'Atabakul', '2025-11-23 05:39:43'),
(7, 'Eko', '081234000777', 'Leladema', '2025-11-23 05:39:43'),
(8, 'Fitri', '081234000888', 'Pantar', '2025-11-23 05:39:43'),
(9, 'Rika', '081234000999', 'Alor', '2025-11-23 05:39:43'),
(10, 'Dedi', '081234001000', 'Kalimutu', '2025-11-23 05:39:43');

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `id` int NOT NULL,
  `name` varchar(150) NOT NULL,
  `position` varchar(100) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `address` text,
  `joined_date` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`id`, `name`, `position`, `email`, `phone`, `address`, `joined_date`, `created_at`) VALUES
(1, 'Hanan', 'Staff', 'hanan@example.com', '0812340101', 'Geliting', '2024-01-05', '2025-11-23 13:39:43'),
(2, 'Fahim', 'Staff', 'fahim@example.com', '0812340102', 'Geliting', '2024-01-10', '2025-11-23 13:39:43'),
(3, 'Hanum', 'Staff', 'hanum@example.com', '0812340103', 'Geliting', '2024-01-11', '2025-11-23 13:39:43'),
(4, 'Farras', 'Staff', 'farras@example.com', '0812340104', 'Geliting', '2024-01-12', '2025-11-23 13:39:43'),
(5, 'Falih', 'Staff', 'falih@example.com', '0812340105', 'Geliting', '2024-01-15', '2025-11-23 13:39:43'),
(6, 'Firsa', 'Staff', 'firsa@example.com', '0812340106', 'Geliting', '2024-01-16', '2025-11-23 13:39:43'),
(7, 'Ozil', 'Staff', 'ozilhanif@gmail.com', '082234678871', 'Waidoko', '2024-10-12', '2025-11-24 07:02:59');

-- --------------------------------------------------------

--
-- Table structure for table `expenses`
--

CREATE TABLE `expenses` (
  `id` int NOT NULL,
  `tx_date` date NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `description` varchar(500) DEFAULT NULL,
  `employee_id` int DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `partners`
--

CREATE TABLE `partners` (
  `id` int NOT NULL,
  `company_name` varchar(255) NOT NULL,
  `contact_person` varchar(150) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `address` text,
  `contract_start` date DEFAULT NULL,
  `contract_duration_months` int DEFAULT NULL,
  `status` enum('active','completed','paused') DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `partners`
--

INSERT INTO `partners` (`id`, `company_name`, `contact_person`, `email`, `phone`, `address`, `contract_start`, `contract_duration_months`, `status`, `created_at`) VALUES
(1, 'PT Sukses Makmur', 'Rian', 'rian@sukses.com', '0812000111', 'Kupang', '2024-12-01', 6, 'active', '2025-11-23 13:39:44');

-- --------------------------------------------------------

--
-- Table structure for table `partner_progress`
--

CREATE TABLE `partner_progress` (
  `id` int NOT NULL,
  `partner_id` int NOT NULL,
  `month_index` int NOT NULL,
  `progress_percent` int NOT NULL,
  `notes` text,
  `recorded_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `partner_progress`
--

INSERT INTO `partner_progress` (`id`, `partner_id`, `month_index`, `progress_percent`, `notes`, `recorded_at`) VALUES
(1, 1, 1, 20, 'Setup awal berjalan', '2025-11-23 13:39:44'),
(2, 1, 2, 40, 'Integrasi sistem 40%', '2025-11-23 13:39:44'),
(3, 1, 3, 60, 'Progres stabil', '2025-11-23 13:39:44');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `price` int NOT NULL,
  `category_id` int NOT NULL,
  `stock` int NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `price`, `category_id`, `stock`, `created_at`) VALUES
(1, 'Aqua Botol', 5000, 2, 120, '2025-11-23 13:39:43'),
(2, 'Indomie Goreng', 3500, 1, 130, '2025-11-23 13:39:43'),
(3, 'Susu UHT', 9000, 3, 80, '2025-11-23 13:39:43'),
(4, 'Teh Kotak', 4000, 2, 100, '2025-11-23 05:39:43'),
(5, 'Roti Tawar', 12000, 1, 60, '2025-11-23 05:39:43'),
(6, 'Telur Ayam 1kg', 25000, 3, 50, '2025-11-23 05:39:43'),
(7, 'Minyak Goreng', 20000, 1, 70, '2025-11-23 05:39:43'),
(8, 'Gula Pasir', 15000, 1, 80, '2025-11-23 05:39:43'),
(9, 'Kopi Sachet', 8000, 3, 90, '2025-11-23 05:39:43'),
(10, 'Sarden Kaleng', 12000, 1, 40, '2025-11-23 05:39:43'),
(11, 'Biskuit Marie', 7000, 1, 100, '2025-11-23 05:39:43'),
(12, 'Mie Instant', 3500, 1, 150, '2025-11-23 05:39:43'),
(13, 'Teh Celup', 6000, 2, 80, '2025-11-23 05:39:43'),
(14, 'Susu Kental Manis', 10000, 3, 70, '2025-11-23 05:39:43'),
(15, 'Air Mineral Galon', 40000, 2, 30, '2025-11-23 05:39:43'),
(16, 'Kecap Manis', 12000, 1, 50, '2025-11-23 05:39:43'),
(17, 'Saus Tomat', 10000, 1, 60, '2025-11-23 05:39:43'),
(18, 'Jagung Kaleng', 9000, 1, 40, '2025-11-23 05:39:43'),
(19, 'Sereal Sarapan', 18000, 3, 50, '2025-11-23 05:39:43'),
(20, 'Snack Coklat', 12000, 1, 100, '2025-11-23 05:39:43');

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` int NOT NULL,
  `tx_date` date NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `description` varchar(500) DEFAULT NULL,
  `customer_id` int DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transaction_logs`
--

CREATE TABLE `transaction_logs` (
  `id` int NOT NULL,
  `tx_date` date NOT NULL,
  `type` enum('in','out') NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `description` varchar(500) DEFAULT NULL,
  `customer_id` int DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `transaction_logs`
--

INSERT INTO `transaction_logs` (`id`, `tx_date`, `type`, `amount`, `description`, `customer_id`, `created_by`, `created_at`) VALUES
(1, '2025-11-01', 'in', 50000.00, 'Penjualan Aqua Botol 10 pcs', 1, 1, '2025-11-24 05:26:32'),
(2, '2025-11-01', 'in', 105000.00, 'Penjualan Indomie Goreng 30 pcs', 2, 2, '2025-11-24 05:26:32'),
(3, '2025-11-01', 'in', 90000.00, 'Penjualan Susu UHT 10 pcs', 3, 3, '2025-11-24 05:26:32'),
(4, '2025-11-02', 'in', 40000.00, 'Penjualan Teh Kotak 10 pcs', 4, 1, '2025-11-24 05:26:32'),
(5, '2025-11-02', 'in', 120000.00, 'Penjualan Roti Tawar 10 pcs', 5, 2, '2025-11-24 05:26:32'),
(6, '2025-11-02', 'in', 50000.00, 'Penjualan Telur Ayam 1kg 2 pcs', 6, 3, '2025-11-24 05:26:32'),
(7, '2025-11-03', 'in', 100000.00, 'Penjualan Minyak Goreng 5 pcs', 7, 1, '2025-11-24 05:26:32'),
(8, '2025-11-03', 'in', 45000.00, 'Penjualan Gula Pasir 3 pcs', 8, 2, '2025-11-24 05:26:32'),
(9, '2025-11-03', 'in', 80000.00, 'Penjualan Kopi Sachet 10 pcs', 9, 3, '2025-11-24 05:26:32'),
(10, '2025-11-04', 'in', 120000.00, 'Penjualan Sarden Kaleng 10 pcs', 10, 1, '2025-11-24 05:26:32'),
(11, '2025-11-04', 'in', 70000.00, 'Penjualan Biskuit Marie 10 pcs', 1, 2, '2025-11-24 05:26:32'),
(12, '2025-11-04', 'in', 105000.00, 'Penjualan Mie Instant 30 pcs', 2, 3, '2025-11-24 05:26:32'),
(13, '2025-11-05', 'in', 48000.00, 'Penjualan Teh Celup 8 pcs', 3, 1, '2025-11-24 05:26:32'),
(14, '2025-11-05', 'in', 20000.00, 'Penjualan Susu Kental Manis 2 pcs', 4, 2, '2025-11-24 05:26:32'),
(15, '2025-11-05', 'in', 40000.00, 'Penjualan Air Mineral Galon 1 pcs', 5, 3, '2025-11-24 05:26:32'),
(16, '2025-11-06', 'in', 60000.00, 'Penjualan Kecap Manis 5 pcs', 6, 1, '2025-11-24 05:26:32'),
(17, '2025-11-06', 'in', 50000.00, 'Penjualan Saus Tomat 5 pcs', 7, 2, '2025-11-24 05:26:32'),
(18, '2025-11-06', 'in', 36000.00, 'Penjualan Jagung Kaleng 4 pcs', 8, 3, '2025-11-24 05:26:32'),
(19, '2025-11-07', 'in', 90000.00, 'Penjualan Sereal Sarapan 5 pcs', 9, 1, '2025-11-24 05:26:32'),
(20, '2025-11-07', 'in', 120000.00, 'Penjualan Snack Coklat 10 pcs', 10, 2, '2025-11-24 05:26:32'),
(21, '2025-11-07', 'in', 45000.00, 'Penjualan Teh Kotak 5 pcs', 1, 3, '2025-11-24 05:26:32'),
(22, '2025-11-08', 'in', 60000.00, 'Penjualan Aqua Botol 12 pcs', 2, 1, '2025-11-24 05:26:32'),
(23, '2025-11-08', 'in', 35000.00, 'Penjualan Indomie Goreng 10 pcs', 3, 2, '2025-11-24 05:26:32'),
(24, '2025-11-08', 'in', 81000.00, 'Penjualan Susu UHT 9 pcs', 4, 3, '2025-11-24 05:26:32'),
(25, '2025-11-09', 'in', 42000.00, 'Penjualan Teh Celup 7 pcs', 5, 1, '2025-11-24 05:26:32'),
(26, '2025-11-09', 'in', 100000.00, 'Penjualan Roti Tawar 10 pcs', 6, 2, '2025-11-24 05:26:32'),
(27, '2025-11-09', 'in', 120000.00, 'Penjualan Snack Coklat 10 pcs', 7, 3, '2025-11-24 05:26:32'),
(28, '2025-11-10', 'in', 54000.00, 'Penjualan Kopi Sachet 6 pcs', 8, 1, '2025-11-24 05:26:32'),
(29, '2025-11-10', 'in', 20000.00, 'Penjualan Susu Kental Manis 2 pcs', 9, 2, '2025-11-24 05:26:32'),
(30, '2025-11-10', 'in', 40000.00, 'Penjualan Air Mineral Galon 1 pcs', 10, 3, '2025-11-24 05:26:32'),
(31, '2025-11-11', 'in', 70000.00, 'Penjualan Biskuit Marie 10 pcs', 1, 1, '2025-11-24 05:26:32'),
(32, '2025-11-11', 'in', 105000.00, 'Penjualan Mie Instant 30 pcs', 2, 2, '2025-11-24 05:26:32'),
(33, '2025-11-11', 'in', 36000.00, 'Penjualan Jagung Kaleng 4 pcs', 3, 3, '2025-11-24 05:26:32'),
(34, '2025-11-12', 'in', 48000.00, 'Penjualan Teh Celup 8 pcs', 4, 1, '2025-11-24 05:26:32'),
(35, '2025-11-12', 'in', 60000.00, 'Penjualan Kecap Manis 5 pcs', 5, 2, '2025-11-24 05:26:32'),
(36, '2025-11-12', 'in', 50000.00, 'Penjualan Saus Tomat 5 pcs', 6, 3, '2025-11-24 05:26:32'),
(37, '2025-11-13', 'in', 90000.00, 'Penjualan Sereal Sarapan 5 pcs', 7, 1, '2025-11-24 05:26:32'),
(38, '2025-11-13', 'in', 120000.00, 'Penjualan Snack Coklat 10 pcs', 8, 2, '2025-11-24 05:26:32'),
(39, '2025-11-13', 'in', 40000.00, 'Penjualan Teh Kotak 10 pcs', 9, 3, '2025-11-24 05:26:32'),
(40, '2025-11-14', 'in', 50000.00, 'Penjualan Aqua Botol 10 pcs', 10, 1, '2025-11-24 05:26:32'),
(41, '2025-11-14', 'in', 105000.00, 'Penjualan Indomie Goreng 30 pcs', 1, 2, '2025-11-24 05:26:32'),
(42, '2025-11-14', 'in', 90000.00, 'Penjualan Susu UHT 10 pcs', 2, 3, '2025-11-24 05:26:32'),
(43, '2025-11-15', 'in', 40000.00, 'Penjualan Teh Celup 10 pcs', 3, 1, '2025-11-24 05:26:32'),
(44, '2025-11-15', 'in', 120000.00, 'Penjualan Roti Tawar 10 pcs', 4, 2, '2025-11-24 05:26:32'),
(45, '2025-11-15', 'in', 50000.00, 'Penjualan Telur Ayam 1kg 2 pcs', 5, 3, '2025-11-24 05:26:32'),
(46, '2025-11-16', 'in', 100000.00, 'Penjualan Minyak Goreng 5 pcs', 6, 1, '2025-11-24 05:26:32'),
(47, '2025-11-16', 'in', 45000.00, 'Penjualan Gula Pasir 3 pcs', 7, 2, '2025-11-24 05:26:32'),
(48, '2025-11-16', 'in', 80000.00, 'Penjualan Kopi Sachet 10 pcs', 8, 3, '2025-11-24 05:26:32'),
(49, '2025-11-17', 'in', 120000.00, 'Penjualan Sarden Kaleng 10 pcs', 9, 1, '2025-11-24 05:26:32'),
(50, '2025-11-17', 'in', 70000.00, 'Penjualan Biskuit Marie 10 pcs', 10, 2, '2025-11-24 05:26:32'),
(51, '2025-11-17', 'in', 105000.00, 'Penjualan Mie Instant 30 pcs', 1, 3, '2025-11-24 05:26:32'),
(52, '2025-11-18', 'in', 48000.00, 'Penjualan Teh Celup 8 pcs', 2, 1, '2025-11-24 05:26:32'),
(53, '2025-11-18', 'in', 20000.00, 'Penjualan Susu Kental Manis 2 pcs', 3, 2, '2025-11-24 05:26:32'),
(54, '2025-11-18', 'in', 40000.00, 'Penjualan Air Mineral Galon 1 pcs', 4, 3, '2025-11-24 05:26:32'),
(55, '2025-11-19', 'in', 60000.00, 'Penjualan Kecap Manis 5 pcs', 5, 1, '2025-11-24 05:26:32'),
(56, '2025-11-19', 'in', 50000.00, 'Penjualan Saus Tomat 5 pcs', 6, 2, '2025-11-24 05:26:32'),
(57, '2025-11-19', 'in', 36000.00, 'Penjualan Jagung Kaleng 4 pcs', 7, 3, '2025-11-24 05:26:32'),
(58, '2025-11-20', 'in', 90000.00, 'Penjualan Sereal Sarapan 5 pcs', 8, 1, '2025-11-24 05:26:32'),
(59, '2025-11-20', 'in', 120000.00, 'Penjualan Snack Coklat 10 pcs', 9, 2, '2025-11-24 05:26:32'),
(60, '2025-11-20', 'in', 40000.00, 'Penjualan Teh Kotak 10 pcs', 10, 3, '2025-11-24 05:26:32'),
(61, '2025-11-21', 'in', 50000.00, 'Penjualan Aqua Botol 10 pcs', 1, 1, '2025-11-24 05:26:32'),
(62, '2025-11-21', 'in', 105000.00, 'Penjualan Indomie Goreng 30 pcs', 2, 2, '2025-11-24 05:26:32'),
(63, '2025-11-21', 'in', 90000.00, 'Penjualan Susu UHT 10 pcs', 3, 3, '2025-11-24 05:26:32'),
(64, '2025-11-22', 'in', 40000.00, 'Penjualan Teh Celup 10 pcs', 4, 1, '2025-11-24 05:26:32'),
(65, '2025-11-22', 'in', 120000.00, 'Penjualan Roti Tawar 10 pcs', 5, 2, '2025-11-24 05:26:32'),
(66, '2025-11-22', 'in', 50000.00, 'Penjualan Telur Ayam 1kg 2 pcs', 6, 3, '2025-11-24 05:26:32'),
(67, '2025-11-23', 'in', 100000.00, 'Penjualan Minyak Goreng 5 pcs', 7, 1, '2025-11-24 05:26:32'),
(68, '2025-11-23', 'in', 45000.00, 'Penjualan Gula Pasir 3 pcs', 8, 2, '2025-11-24 05:26:32'),
(69, '2025-11-23', 'in', 80000.00, 'Penjualan Kopi Sachet 10 pcs', 9, 3, '2025-11-24 05:26:32'),
(70, '2025-11-23', 'in', 120000.00, 'Penjualan Sarden Kaleng 10 pcs', 10, 1, '2025-11-24 05:26:32'),
(71, '2025-11-24', 'out', 50000.00, 'Beli stok Aqua Botol 50 pcs', 1, 1, '2025-11-24 05:32:09'),
(72, '2025-11-24', 'out', 75000.00, 'Beli stok Indomie Goreng 50 pcs', 2, 2, '2025-11-24 05:32:09'),
(73, '2025-11-25', 'out', 60000.00, 'Beli stok Susu UHT 20 pcs', 3, 3, '2025-11-24 05:32:09'),
(74, '2025-11-25', 'out', 40000.00, 'Beli stok Teh Kotak 10 pcs', 4, 1, '2025-11-24 05:32:09'),
(75, '2025-11-26', 'out', 120000.00, 'Beli stok Roti Tawar 10 pcs', 5, 2, '2025-11-24 05:32:09'),
(76, '2025-11-26', 'out', 50000.00, 'Beli stok Telur Ayam 1kg 10 pcs', 6, 3, '2025-11-24 05:32:09'),
(77, '2025-11-27', 'out', 100000.00, 'Beli stok Minyak Goreng 5 pcs', 7, 1, '2025-11-24 05:32:09'),
(78, '2025-11-27', 'out', 45000.00, 'Beli stok Gula Pasir 3 pcs', 8, 2, '2025-11-24 05:32:09'),
(79, '2025-11-28', 'out', 80000.00, 'Beli stok Kopi Sachet 10 pcs', 9, 3, '2025-11-24 05:32:09'),
(80, '2025-11-28', 'out', 120000.00, 'Beli stok Sarden Kaleng 10 pcs', 10, 1, '2025-11-24 05:32:09'),
(81, '2025-11-29', 'out', 70000.00, 'Beli stok Biskuit Marie 10 pcs', 1, 2, '2025-11-24 05:32:09'),
(82, '2025-11-29', 'out', 105000.00, 'Beli stok Mie Instant 30 pcs', 2, 3, '2025-11-24 05:32:09'),
(83, '2025-11-30', 'out', 48000.00, 'Beli stok Teh Celup 8 pcs', 3, 1, '2025-11-24 05:32:09'),
(84, '2025-11-30', 'out', 20000.00, 'Beli stok Susu Kental Manis 2 pcs', 4, 2, '2025-11-24 05:32:09'),
(85, '2025-12-01', 'out', 40000.00, 'Beli stok Air Mineral Galon 1 pcs', 5, 3, '2025-11-24 05:32:09'),
(86, '2025-12-01', 'out', 60000.00, 'Beli stok Kecap Manis 5 pcs', 6, 1, '2025-11-24 05:32:09'),
(87, '2025-12-02', 'out', 50000.00, 'Beli stok Saus Tomat 5 pcs', 7, 2, '2025-11-24 05:32:09'),
(88, '2025-12-02', 'out', 36000.00, 'Beli stok Jagung Kaleng 4 pcs', 8, 3, '2025-11-24 05:32:09'),
(89, '2025-12-03', 'out', 90000.00, 'Beli stok Sereal Sarapan 5 pcs', 9, 1, '2025-11-24 05:32:09'),
(90, '2025-12-03', 'out', 120000.00, 'Beli stok Snack Coklat 10 pcs', 10, 2, '2025-11-24 05:32:09');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `username` varchar(100) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin') DEFAULT 'admin',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `role`, `created_at`) VALUES
(1, 'admin', '$2y$10$bUyo4ZW2omwhz9lklg8a1ONzVpFjq1Q1ISpOhdecYvn.FIuUjDCHu', 'admin', '2025-11-23 13:39:43');

-- --------------------------------------------------------

--
-- Table structure for table `warehouse_stock`
--

CREATE TABLE `warehouse_stock` (
  `id` int NOT NULL,
  `item_name` varchar(255) NOT NULL,
  `qty` int NOT NULL,
  `location` varchar(150) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `warehouse_stock`
--

INSERT INTO `warehouse_stock` (`id`, `item_name`, `qty`, `location`, `created_at`) VALUES
(1, 'Kardus Besar', 120, 'Rak A1', '2025-11-23 13:39:43'),
(2, 'Bubble Wrap', 300, 'Rak B2', '2025-11-23 13:39:43'),
(3, 'Plastik Packing', 500, 'Rak C1', '2025-11-23 13:39:43');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `attendance`
--
ALTER TABLE `attendance`
  ADD PRIMARY KEY (`id`),
  ADD KEY `employee_id` (`employee_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `clients`
--
ALTER TABLE `clients`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `client_attendance`
--
ALTER TABLE `client_attendance`
  ADD PRIMARY KEY (`id`),
  ADD KEY `client_id` (`client_id`);

--
-- Indexes for table `client_progress`
--
ALTER TABLE `client_progress`
  ADD PRIMARY KEY (`id`),
  ADD KEY `client_id` (`client_id`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `expenses`
--
ALTER TABLE `expenses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `partners`
--
ALTER TABLE `partners`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `partner_progress`
--
ALTER TABLE `partner_progress`
  ADD PRIMARY KEY (`id`),
  ADD KEY `partner_id` (`partner_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_category` (`category_id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transaction_logs`
--
ALTER TABLE `transaction_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tx_date` (`tx_date`),
  ADD KEY `type` (`type`),
  ADD KEY `customer_id` (`customer_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `warehouse_stock`
--
ALTER TABLE `warehouse_stock`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `attendance`
--
ALTER TABLE `attendance`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `clients`
--
ALTER TABLE `clients`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `client_attendance`
--
ALTER TABLE `client_attendance`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT for table `client_progress`
--
ALTER TABLE `client_progress`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `expenses`
--
ALTER TABLE `expenses`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `partners`
--
ALTER TABLE `partners`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `partner_progress`
--
ALTER TABLE `partner_progress`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transaction_logs`
--
ALTER TABLE `transaction_logs`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=91;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `warehouse_stock`
--
ALTER TABLE `warehouse_stock`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `attendance`
--
ALTER TABLE `attendance`
  ADD CONSTRAINT `attendance_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `client_attendance`
--
ALTER TABLE `client_attendance`
  ADD CONSTRAINT `client_attendance_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `client_progress`
--
ALTER TABLE `client_progress`
  ADD CONSTRAINT `client_progress_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `partner_progress`
--
ALTER TABLE `partner_progress`
  ADD CONSTRAINT `partner_progress_ibfk_1` FOREIGN KEY (`partner_id`) REFERENCES `partners` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `fk_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);

--
-- Constraints for table `transaction_logs`
--
ALTER TABLE `transaction_logs`
  ADD CONSTRAINT `transaction_logs_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
