-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 08, 2026 at 09:11 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `eduswap`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `Adm_id` int(11) NOT NULL,
  `Adm_name` varchar(255) NOT NULL,
  `Adm_email` varchar(255) NOT NULL,
  `Adm_password` varchar(255) NOT NULL,
  `Adm_phone` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ads`
--

CREATE TABLE `ads` (
  `Ads_id` int(11) NOT NULL,
  `Ads_date` date NOT NULL,
  `Ads_status` enum('نشط','منتهي') NOT NULL,
  `Ads_name` varchar(255) NOT NULL,
  `Us_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `booking`
--

CREATE TABLE `booking` (
  `B_id` int(11) NOT NULL,
  `B_name` varchar(255) NOT NULL,
  `B_date` date NOT NULL,
  `B_Quantity` int(11) NOT NULL,
  `R_date` date NOT NULL,
  `Adm_id` int(11) DEFAULT NULL,
  `It_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `chats`
--

CREATE TABLE `chats` (
  `Ch_id` int(11) NOT NULL,
  `Ch_send` varchar(255) NOT NULL,
  `Ch_receive` varchar(255) NOT NULL,
  `Ch_text` varchar(255) NOT NULL,
  `Ch_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `items`
--

CREATE TABLE `items` (
  `It_id` int(11) NOT NULL,
  `It_name` varchar(255) NOT NULL,
  `It_type` enum('كتاب','اداه') NOT NULL,
  `It_description` varchar(255) DEFAULT NULL,
  `It_price` decimal(10,2) NOT NULL,
  `It_picture` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `types`
--

CREATE TABLE `types` (
  `Ty_id` int(11) NOT NULL,
  `Ty_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `types`
--

INSERT INTO `types` (`Ty_id`, `Ty_name`) VALUES
(1, 'بائع'),
(2, 'مشتري');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `Us_id` int(11) NOT NULL,
  `Us_name` varchar(255) NOT NULL,
  `Us_email` varchar(255) NOT NULL,
  `Us_password` varchar(255) NOT NULL,
  `Us_phone` varchar(255) DEFAULT NULL,
  `Ty_id` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`Us_id`, `Us_name`, `Us_email`, `Us_password`, `Us_phone`, `Ty_id`) VALUES
(14, 'moh hega', 'hegamoh8@gmail.com', '$2a$10$ZmVra87DnwVBNDg5JBcw5OjciDIFeh3Mq75HHy7pni9UnozIah80i', 'rrrrr', 1),
(16, 'moh hega', 'hegamo@gmail.com', '123456', NULL, 1),
(19, 'moh hegazy', 'hegam3o@gmail.com', '1233456', NULL, 1),
(20, 'mahmoud adel ', 'mahmoudadel12@gmail.com', '123223456', NULL, 2),
(21, 'mahmoud el nagdy ', 'mahmoudinnddl12@gmail.com', '12322ddddd3456', NULL, 1),
(22, 'mohamed mahmoud ali hegazy ', 'hegazy2003@gmail.com', '3456', NULL, 2);

-- --------------------------------------------------------

--
-- Table structure for table `users_booking`
--

CREATE TABLE `users_booking` (
  `Us_id` int(11) NOT NULL,
  `B_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users_chats`
--

CREATE TABLE `users_chats` (
  `Us_id` int(11) NOT NULL,
  `Ch_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users_items`
--

CREATE TABLE `users_items` (
  `Us_id` int(11) NOT NULL,
  `It_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`Adm_id`);

--
-- Indexes for table `ads`
--
ALTER TABLE `ads`
  ADD PRIMARY KEY (`Ads_id`),
  ADD KEY `fk_ads_users` (`Us_id`);

--
-- Indexes for table `booking`
--
ALTER TABLE `booking`
  ADD PRIMARY KEY (`B_id`),
  ADD KEY `fk_booking_admins` (`Adm_id`),
  ADD KEY `fk_booking_items` (`It_id`);

--
-- Indexes for table `chats`
--
ALTER TABLE `chats`
  ADD PRIMARY KEY (`Ch_id`);

--
-- Indexes for table `items`
--
ALTER TABLE `items`
  ADD PRIMARY KEY (`It_id`);

--
-- Indexes for table `types`
--
ALTER TABLE `types`
  ADD PRIMARY KEY (`Ty_id`),
  ADD UNIQUE KEY `Ty_name` (`Ty_name`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`Us_id`),
  ADD UNIQUE KEY `Us_email` (`Us_email`),
  ADD KEY `fk_users_types` (`Ty_id`);

--
-- Indexes for table `users_booking`
--
ALTER TABLE `users_booking`
  ADD PRIMARY KEY (`Us_id`,`B_id`),
  ADD KEY `fk_ub_booking` (`B_id`);

--
-- Indexes for table `users_chats`
--
ALTER TABLE `users_chats`
  ADD PRIMARY KEY (`Us_id`,`Ch_id`),
  ADD KEY `fk_uc_chats` (`Ch_id`);

--
-- Indexes for table `users_items`
--
ALTER TABLE `users_items`
  ADD PRIMARY KEY (`Us_id`,`It_id`),
  ADD KEY `fk_ui_items` (`It_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `Adm_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ads`
--
ALTER TABLE `ads`
  MODIFY `Ads_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `booking`
--
ALTER TABLE `booking`
  MODIFY `B_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `chats`
--
ALTER TABLE `chats`
  MODIFY `Ch_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `items`
--
ALTER TABLE `items`
  MODIFY `It_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `types`
--
ALTER TABLE `types`
  MODIFY `Ty_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `Us_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `ads`
--
ALTER TABLE `ads`
  ADD CONSTRAINT `fk_ads_users` FOREIGN KEY (`Us_id`) REFERENCES `users` (`Us_id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `booking`
--
ALTER TABLE `booking`
  ADD CONSTRAINT `fk_booking_admins` FOREIGN KEY (`Adm_id`) REFERENCES `admins` (`Adm_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_booking_items` FOREIGN KEY (`It_id`) REFERENCES `items` (`It_id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_users_types` FOREIGN KEY (`Ty_id`) REFERENCES `types` (`Ty_id`) ON UPDATE CASCADE;

--
-- Constraints for table `users_booking`
--
ALTER TABLE `users_booking`
  ADD CONSTRAINT `fk_ub_booking` FOREIGN KEY (`B_id`) REFERENCES `booking` (`B_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_ub_users` FOREIGN KEY (`Us_id`) REFERENCES `users` (`Us_id`) ON DELETE CASCADE;

--
-- Constraints for table `users_chats`
--
ALTER TABLE `users_chats`
  ADD CONSTRAINT `fk_uc_chats` FOREIGN KEY (`Ch_id`) REFERENCES `chats` (`Ch_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_uc_users` FOREIGN KEY (`Us_id`) REFERENCES `users` (`Us_id`) ON DELETE CASCADE;

--
-- Constraints for table `users_items`
--
ALTER TABLE `users_items`
  ADD CONSTRAINT `fk_ui_items` FOREIGN KEY (`It_id`) REFERENCES `items` (`It_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_ui_users` FOREIGN KEY (`Us_id`) REFERENCES `users` (`Us_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
