-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 23, 2025 at 11:02 AM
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
-- Database: `inventory_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `inventory`
--

CREATE TABLE `inventory` (
  `item_id` int(11) NOT NULL,
  `item_code` varchar(50) NOT NULL,
  `item_name` varchar(255) NOT NULL,
  `category` varchar(100) DEFAULT NULL,
  `brand` varchar(100) DEFAULT NULL,
  `quantity` int(11) DEFAULT 0,
  `unit_price` decimal(12,2) DEFAULT 0.00,
  `total_value` decimal(15,2) GENERATED ALWAYS AS (`quantity` * `unit_price`) STORED,
  `reorder_level` int(11) DEFAULT 5,
  `status` varchar(50) DEFAULT 'In Stock',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `inventory`
--

INSERT INTO `inventory` (`item_id`, `item_code`, `item_name`, `category`, `brand`, `quantity`, `unit_price`, `reorder_level`, `status`, `created_at`, `updated_at`) VALUES
(1, 'CAM001', 'Canon EOS R5', 'Camera', 'Canon', 15, 185000.00, 5, 'Medium Stock', '2025-10-23 09:02:28', '2025-10-23 09:02:28'),
(2, 'LEN001', 'Canon RF 24-70mm f/2.8L', 'Lens', 'Canon', 8, 135000.00, 3, 'Medium Stock', '2025-10-23 09:02:28', '2025-10-23 09:02:28'),
(3, 'LIG001', 'Godox AD200Pro', 'Lighting', 'Godox', 25, 18000.00, 5, 'Medium Stock', '2025-10-23 09:02:28', '2025-10-23 09:02:28');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_orders`
--

CREATE TABLE `purchase_orders` (
  `order_id` int(11) NOT NULL,
  `item_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `status` enum('Pending','Approved','Received') DEFAULT 'Pending',
  `requested_by` int(11) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `purchase_orders`
--

INSERT INTO `purchase_orders` (`order_id`, `item_id`, `quantity`, `status`, `requested_by`, `created_at`) VALUES
(4, 3, 5, 'Pending', 1, '2025-10-23 16:51:27'),
(5, 10, 4, 'Approved', 1, '2025-10-23 16:51:27'),
(6, 8, 20, 'Received', 2, '2025-10-23 16:51:27');

-- --------------------------------------------------------

--
-- Table structure for table `restock_alerts`
--

CREATE TABLE `restock_alerts` (
  `alert_id` int(11) NOT NULL,
  `item_id` int(11) NOT NULL,
  `alert_message` text DEFAULT NULL,
  `status` enum('Unread','Acknowledged') DEFAULT 'Unread',
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `restock_alerts`
--

INSERT INTO `restock_alerts` (`alert_id`, `item_id`, `alert_message`, `status`, `created_at`) VALUES
(3, 3, 'Low stock alert: Sony Alpha A7 IV is below reorder level.', 'Unread', '2025-10-23 16:52:22'),
(4, 10, 'Low stock alert: Godox V1 Flash for Canon is below reorder level.', 'Unread', '2025-10-23 16:52:22');

-- --------------------------------------------------------

--
-- Table structure for table `stock_transactions`
--

CREATE TABLE `stock_transactions` (
  `transaction_id` int(11) NOT NULL,
  `item_id` int(11) NOT NULL,
  `type` enum('IN','OUT') NOT NULL,
  `quantity` int(11) NOT NULL,
  `remarks` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stock_transactions`
--

INSERT INTO `stock_transactions` (`transaction_id`, `item_id`, `type`, `quantity`, `remarks`, `created_at`) VALUES
(5, 1, 'OUT', 2, 'Sold 2 Canon EOS R5 units to customer', '2025-10-23 16:52:07'),
(6, 5, 'IN', 10, 'Received new Canon 50mm lenses from supplier', '2025-10-23 16:52:07'),
(7, 8, 'OUT', 5, 'Memory cards sold to walk-in clients', '2025-10-23 16:52:07'),
(8, 10, 'IN', 3, 'Restocked Godox V1 Flash from distributor', '2025-10-23 16:52:07');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('Purchasing Manager','Inventory Manager') NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `username`, `password`, `role`, `created_at`) VALUES
(1, 'pmanager', '$2y$10$7GZzR2Xq2R0fErPUEjDQSuWd8DY/oxZ6LfTxzyZbDk4I2Up7wK0ru', 'Purchasing Manager', '2025-10-23 16:20:59'),
(2, 'imanager', '$2y$10$7GZzR2Xq2R0fErPUEjDQSuWd8DY/oxZ6LfTxzyZbDk4I2Up7wK0ru', 'Inventory Manager', '2025-10-23 16:20:59');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `inventory`
--
ALTER TABLE `inventory`
  ADD PRIMARY KEY (`item_id`),
  ADD UNIQUE KEY `item_code` (`item_code`);

--
-- Indexes for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `item_id` (`item_id`),
  ADD KEY `requested_by` (`requested_by`);

--
-- Indexes for table `restock_alerts`
--
ALTER TABLE `restock_alerts`
  ADD PRIMARY KEY (`alert_id`),
  ADD KEY `item_id` (`item_id`);

--
-- Indexes for table `stock_transactions`
--
ALTER TABLE `stock_transactions`
  ADD PRIMARY KEY (`transaction_id`),
  ADD KEY `item_id` (`item_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `inventory`
--
ALTER TABLE `inventory`
  MODIFY `item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `restock_alerts`
--
ALTER TABLE `restock_alerts`
  MODIFY `alert_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `stock_transactions`
--
ALTER TABLE `stock_transactions`
  MODIFY `transaction_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  ADD CONSTRAINT `purchase_orders_ibfk_1` FOREIGN KEY (`item_id`) REFERENCES `inventory` (`item_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_orders_ibfk_2` FOREIGN KEY (`requested_by`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `restock_alerts`
--
ALTER TABLE `restock_alerts`
  ADD CONSTRAINT `restock_alerts_ibfk_1` FOREIGN KEY (`item_id`) REFERENCES `inventory` (`item_id`) ON DELETE CASCADE;

--
-- Constraints for table `stock_transactions`
--
ALTER TABLE `stock_transactions`
  ADD CONSTRAINT `stock_transactions_ibfk_1` FOREIGN KEY (`item_id`) REFERENCES `inventory` (`item_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
