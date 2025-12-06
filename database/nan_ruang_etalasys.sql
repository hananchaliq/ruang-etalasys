-- phpMyAdmin SQL Dump
-- version 6.0.0-dev+20251026.88b7dfd0f0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 24, 2025 at 02:52 AM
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
(2, 'Sari', '081234000222', 'Nangatevi', '2025-11-23 13:39:43');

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
(6, 'Firsa', 'Staff', 'firsa@example.com', '0812340106', 'Geliting', '2024-01-16', '2025-11-23 13:39:43');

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
(3, 'Susu UHT', 9000, 3, 80, '2025-11-23 13:39:43');

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` int NOT NULL,
  `customer_id` int DEFAULT NULL,
  `total` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transaction_items`
--

CREATE TABLE `transaction_items` (
  `id` int NOT NULL,
  `transaction_id` int NOT NULL,
  `product_id` int NOT NULL,
  `qty` int NOT NULL,
  `price` int NOT NULL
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
(1, '2025-11-01', 'in', 15000.00, 'Penjualan tunai - nota #001', 1, NULL, '2025-11-24 01:22:10'),
(2, '2025-11-02', 'out', 4000.00, 'Beli kemasan', NULL, NULL, '2025-11-24 01:22:10'),
(3, '2025-11-03', 'in', 7500.00, 'Pelunasan piutang - Budi', 2, NULL, '2025-11-24 01:22:10');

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
  ADD PRIMARY KEY (`id`),
  ADD KEY `customer_id` (`customer_id`);

--
-- Indexes for table `transaction_items`
--
ALTER TABLE `transaction_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transaction_id` (`transaction_id`),
  ADD KEY `product_id` (`product_id`);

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
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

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
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `transaction_items`
--
ALTER TABLE `transaction_items`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transaction_logs`
--
ALTER TABLE `transaction_logs`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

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
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `transaction_items`
--
ALTER TABLE `transaction_items`
  ADD CONSTRAINT `transaction_items_ibfk_1` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transaction_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `transaction_logs`
--
ALTER TABLE `transaction_logs`
  ADD CONSTRAINT `transaction_logs_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
