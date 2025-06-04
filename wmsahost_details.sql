-- phpMyAdmin SQL Dump
-- version 4.9.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Feb 02, 2025 at 10:56 PM
-- Server version: 5.7.27
-- PHP Version: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `wmsahost_details`
--

-- --------------------------------------------------------

--
-- Table structure for table `labor`
--

CREATE TABLE `labor` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `labor`
--

INSERT INTO `labor` (`id`, `name`, `email`, `password`, `created_at`) VALUES
(1, 'Rama Krishnan ', 'ramakrishnan2024@gmail.com', 'ramakrishna', '2024-10-18 13:20:45');

-- --------------------------------------------------------

--
-- Table structure for table `login`
--

CREATE TABLE `login` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `notification_type` varchar(50) DEFAULT NULL,
  `task_id` int(11) DEFAULT NULL,
  `waste_type` varchar(100) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `reporter` varchar(100) DEFAULT NULL,
  `message` text NOT NULL,
  `is_read` tinyint(1) DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `notification_type`, `task_id`, `waste_type`, `location`, `latitude`, `longitude`, `reporter`, `message`, `is_read`, `created_at`) VALUES
(1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'hi ', 1, '2024-10-18 19:31:35'),
(2, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'this', 1, '2024-10-18 19:38:08'),
(3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'this', 1, '2024-10-18 19:42:15'),
(4, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'this is naveen ', 1, '2024-10-18 19:42:15'),
(5, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'my name is hemanth', 0, '2024-10-18 19:44:16'),
(6, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'why this much late', 1, '2024-10-18 19:46:19'),
(7, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'why this much late', 1, '2024-10-18 19:48:20'),
(8, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'this much late\r\n', 1, '2024-10-18 19:48:51'),
(9, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'this much late\r\n', 1, '2024-10-18 19:49:21'),
(10, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'hi ra pookie', 1, '2024-10-18 19:49:51'),
(11, 1, 'task_assigned', 35, 'Plastic', 'Delhi', NULL, NULL, 'hemanth', 'New task assigned: Plastic waste at Delhi', 1, '2024-10-18 20:13:01'),
(12, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'New task assigned: Plastic waste at Chennai', 1, '2024-10-18 20:16:01'),
(13, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'New task assigned: Organic waste at Pune', 1, '2024-10-18 20:24:41'),
(14, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'New task assigned: Textile waste at Surat', 1, '2024-10-18 20:25:39'),
(15, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'New task assigned: Hazardous waste at Kolkata', 1, '2024-10-18 20:27:43'),
(16, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'New task assigned: Plastic waste at Ahmedabad', 1, '2024-10-18 20:28:43'),
(17, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'New task assigned: Organic waste at Mumbai', 1, '2024-10-18 22:21:55'),
(18, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'New task assigned: Paper waste at Hyderabad', 1, '2024-10-19 04:09:56'),
(19, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'New task assigned: Glass waste at Ahmedabad', 1, '2024-10-19 04:31:22'),
(20, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'New task assigned: Metal waste at Pune', 1, '2024-10-19 04:59:18'),
(21, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'New task assigned: Plastic waste at Mumbai', 1, '2024-10-19 05:00:01'),
(22, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'New task assigned: Paper waste at Kolkata', 1, '2024-10-19 05:00:27'),
(23, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'New task assigned: E-waste waste at Surat', 1, '2024-10-19 05:01:42');

-- --------------------------------------------------------

--
-- Table structure for table `redemptions`
--

CREATE TABLE `redemptions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `points_redeemed` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_method` varchar(50) NOT NULL,
  `payment_details` text NOT NULL,
  `status` enum('pending','completed','rejected') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tasks`
--

CREATE TABLE `tasks` (
  `id` int(11) NOT NULL,
  `waste_id` int(11) NOT NULL,
  `labor_id` int(11) NOT NULL,
  `status` enum('assigned','in_progress','completed') DEFAULT 'assigned',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `notified` tinyint(1) DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tasks`
--

INSERT INTO `tasks` (`id`, `waste_id`, `labor_id`, `status`, `created_at`, `notified`) VALUES
(1, 8, 1, 'completed', '2024-10-18 13:21:17', 0),
(2, 7, 1, 'completed', '2024-10-18 13:30:37', 0),
(3, 7, 1, 'assigned', '2024-10-18 13:30:53', 0),
(4, 9, 1, 'completed', '2024-10-18 15:31:27', 0),
(5, 9, 1, 'assigned', '2024-10-18 15:31:47', 0),
(6, 9, 1, 'assigned', '2024-10-18 15:38:45', 0),
(7, 9, 1, 'assigned', '2024-10-18 15:40:01', 0),
(8, 9, 1, 'assigned', '2024-10-18 15:43:31', 0),
(9, 28, 1, 'completed', '2024-10-18 17:10:45', 0),
(10, 29, 1, 'completed', '2024-10-18 17:15:04', 0),
(11, 30, 1, 'assigned', '2024-10-18 17:24:52', 0),
(12, 27, 1, 'assigned', '2024-10-18 17:25:08', 0),
(13, 26, 1, 'assigned', '2024-10-18 17:25:49', 0),
(14, 25, 1, 'assigned', '2024-10-18 17:59:38', 0),
(15, 25, 1, 'assigned', '2024-10-18 18:01:34', 0),
(16, 31, 1, 'assigned', '2024-10-18 18:19:03', 0),
(17, 31, 1, 'assigned', '2024-10-18 18:23:35', 0),
(18, 31, 1, 'completed', '2024-10-18 18:45:15', 0),
(19, 32, 1, 'assigned', '2024-10-18 18:45:19', 0),
(20, 32, 1, 'assigned', '2024-10-18 18:46:22', 0),
(21, 33, 1, 'assigned', '2024-10-18 18:47:44', 0),
(22, 33, 1, 'assigned', '2024-10-18 18:47:56', 0),
(23, 34, 1, 'assigned', '2024-10-18 18:51:11', 0),
(24, 34, 1, 'assigned', '2024-10-18 19:00:19', 0),
(25, 34, 1, 'assigned', '2024-10-18 19:00:25', 0),
(26, 34, 1, 'assigned', '2024-10-18 19:04:44', 0),
(27, 34, 1, 'assigned', '2024-10-18 19:11:50', 0),
(28, 37, 1, 'assigned', '2024-10-18 19:11:56', 0),
(29, 36, 1, 'assigned', '2024-10-18 19:58:21', 0),
(30, 35, 1, 'assigned', '2024-10-18 20:01:51', 0),
(31, 35, 1, 'assigned', '2024-10-18 20:04:51', 0),
(32, 35, 1, 'assigned', '2024-10-18 20:06:21', 0),
(33, 38, 1, 'assigned', '2024-10-18 20:06:51', 0),
(34, 39, 1, 'assigned', '2024-10-18 20:10:48', 0),
(35, 39, 1, 'assigned', '2024-10-18 20:13:01', 0),
(36, 40, 1, 'assigned', '2024-10-18 20:16:01', 0),
(37, 41, 1, 'assigned', '2024-10-18 20:24:41', 0),
(38, 42, 1, 'assigned', '2024-10-18 20:25:39', 0),
(39, 43, 1, 'assigned', '2024-10-18 20:27:43', 0),
(40, 44, 1, 'assigned', '2024-10-18 20:28:43', 0),
(41, 45, 1, 'assigned', '2024-10-18 22:21:55', 0),
(42, 46, 1, 'completed', '2024-10-19 04:09:56', 0),
(43, 47, 1, 'completed', '2024-10-19 04:31:22', 0),
(44, 48, 1, 'assigned', '2024-10-19 04:59:18', 0),
(45, 49, 1, 'assigned', '2024-10-19 05:00:01', 0),
(46, 50, 1, 'assigned', '2024-10-19 05:00:27', 0),
(47, 51, 1, 'assigned', '2024-10-19 05:01:42', 0);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `created_at`) VALUES
(1, 'Naveen Mayandi', 'naveenthakur1907@gmail.com', '$2y$10$EJ.3N/1OIlA8vzptTcmZr.egnExz74y0kb7hb525Ji7fcPh9l4LvS', '2024-10-18 16:40:19'),
(2, 'uvteja', 'uvteja99@gmail.com', '$2y$10$Bmu.oO1VldbsEaLu4d2d4eTNT7OLVb0WFqx5JV2crEm1i.OrKpEt2', '2024-10-18 16:42:34'),
(3, 'hemanth', 'hemanth01@gmail.com', '$2y$10$7EqAcLOMjDBabEX4xRVK0O9zFHomN3pLftcG1jEYKwBS4I4nG4AjC', '2024-10-18 16:56:19'),
(4, 'venkatesh madaka', 'venkateshmadaka28@gmail.com', '$2y$10$cyo78qrrM9R0RZ15gIo0/em3khBQcOEZ8FLeczQAVtT4wbuj1RaeC', '2024-10-18 23:23:59'),
(5, 'hemanth k', 'hemanth@gmail.com', '$2y$10$zaBAA9m04L2UnZ4q04nwou8AuAzXSz2IN/B9/m595ew32e//tfj0u', '2024-10-19 04:16:49'),
(6, 'Surisetty Lavanya', 'lavanyasurisetty1@gmail.com', '$2y$10$QnSpM5g33aPN5knNgqldoOQbI1nfxLaFEemdUG/VlujEOPwkyplLq', '2024-10-23 15:14:32'),
(7, 'SURISETTI BHAGYA SRI', 'bhagyasri200327@gmail.com', '$2y$10$aluf9opMwIgUmANbDZ78KuY16CFhcf4tdB1SNTPLxCBEjd7w21nem', '2024-10-23 16:26:04');

-- --------------------------------------------------------

--
-- Table structure for table `waste`
--

CREATE TABLE `waste` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `image_path` varchar(255) NOT NULL,
  `location` varchar(255) NOT NULL,
  `waste_type` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` enum('pending','approved') DEFAULT 'pending',
  `reward_points` int(11) DEFAULT '0',
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `waste`
--

INSERT INTO `waste` (`id`, `user_id`, `image_path`, `location`, `waste_type`, `created_at`, `status`, `reward_points`, `latitude`, `longitude`) VALUES
(25, 1, 'uploads/ifpd_Dehli_garbage-collection.jpeg', 'Mumbai', 'E-waste', '2024-10-18 16:41:15', 'pending', 0, NULL, NULL),
(26, 2, 'uploads/ifpd_Dehli_garbage-collection.jpeg', 'proodatur', 'Plastic', '2024-10-18 16:43:08', 'pending', 0, NULL, NULL),
(27, 3, 'uploads/download.jpg', 'vizag', 'Glass', '2024-10-18 16:57:38', 'pending', 0, NULL, NULL),
(28, 3, 'uploads/download.jpg', 'Bangalore', 'Plastic', '2024-10-18 17:10:09', 'pending', 0, NULL, NULL),
(29, 3, 'uploads/download.jpg', 'Mumbai', 'Organic', '2024-10-18 17:14:35', 'approved', 10, NULL, NULL),
(30, 3, 'uploads/download.jpg', 'Mumbai', 'Organic', '2024-10-18 17:16:32', 'pending', 0, NULL, NULL),
(31, 3, 'uploads/download.jpg', 'Jaipur', 'Plastic', '2024-10-18 18:18:51', 'pending', 0, NULL, NULL),
(32, 3, 'uploads/download.jpg', 'Jaipur', 'Plastic', '2024-10-18 18:45:08', 'approved', 30, NULL, NULL),
(33, 3, 'uploads/download.jpg', 'Jaipur', 'Plastic', '2024-10-18 18:46:40', 'pending', 0, NULL, NULL),
(34, 3, 'uploads/download.jpg', 'Ahmedabad', 'E-waste', '2024-10-18 18:51:02', 'pending', 0, NULL, NULL),
(35, 3, 'uploads/download.jpg', 'Ahmedabad', 'E-waste', '2024-10-18 19:00:16', 'pending', 0, NULL, NULL),
(36, 3, 'uploads/download.jpg', 'Ahmedabad', 'E-waste', '2024-10-18 19:04:19', 'pending', 0, NULL, NULL),
(37, 3, 'uploads/download.jpg', 'Bangalore', 'Plastic', '2024-10-18 19:11:39', 'pending', 0, NULL, NULL),
(38, 3, 'uploads/download.jpg', 'Hyderabad', 'Organic', '2024-10-18 20:05:21', 'pending', 0, NULL, NULL),
(39, 3, 'uploads/download.jpg', 'Delhi', 'Plastic', '2024-10-18 20:10:42', 'pending', 0, NULL, NULL),
(40, 3, 'uploads/download.jpg', 'Chennai', 'Plastic', '2024-10-18 20:14:51', 'pending', 0, NULL, NULL),
(41, 3, 'uploads/download.jpg', 'Pune', 'Organic', '2024-10-18 20:24:17', 'pending', 0, NULL, NULL),
(42, 3, 'uploads/download.jpg', 'Surat', 'Textile', '2024-10-18 20:25:32', 'pending', 0, NULL, NULL),
(43, 3, 'uploads/download.jpg', 'Kolkata', 'Hazardous', '2024-10-18 20:27:38', 'pending', 0, NULL, NULL),
(44, 3, 'uploads/download.jpg', 'Ahmedabad', 'Plastic', '2024-10-18 20:28:38', 'pending', 0, NULL, NULL),
(45, 1, 'uploads/ifpd_Dehli_garbage-collection.jpeg', 'Mumbai', 'Organic', '2024-10-18 22:03:20', 'approved', 100, NULL, NULL),
(46, 4, 'uploads/1000073342.jpg', 'Hyderabad', 'Paper', '2024-10-18 23:25:00', 'approved', 0, NULL, NULL),
(47, 5, 'uploads/download.jpg', 'Ahmedabad', 'Glass', '2024-10-19 04:30:19', 'pending', 0, NULL, NULL),
(48, 5, 'uploads/download.jpg', 'Pune', 'Metal', '2024-10-19 04:59:02', 'pending', 0, NULL, NULL),
(49, 1, 'uploads/ifpd_Dehli_garbage-collection.jpeg', 'Mumbai', 'Plastic', '2024-10-19 04:59:48', 'pending', 0, NULL, NULL),
(50, 5, 'uploads/download.jpg', 'Kolkata', 'Paper', '2024-10-19 05:00:10', 'pending', 0, NULL, NULL),
(51, 5, 'uploads/download.jpg', 'Surat', 'E-waste', '2024-10-19 05:01:30', 'pending', 0, NULL, NULL),
(52, 1, 'uploads/1000138528.jpg', 'Delhi', 'Metal', '2024-10-19 05:43:30', 'pending', 0, NULL, NULL),
(53, 4, 'uploads/1000074141.jpg', 'Chennai', 'Glass', '2024-10-28 09:58:08', 'pending', 0, NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `labor`
--
ALTER TABLE `labor`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `login`
--
ALTER TABLE `login`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `redemptions`
--
ALTER TABLE `redemptions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `tasks`
--
ALTER TABLE `tasks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `waste_id` (`waste_id`),
  ADD KEY `labor_id` (`labor_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `waste`
--
ALTER TABLE `waste`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `labor`
--
ALTER TABLE `labor`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `login`
--
ALTER TABLE `login`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `redemptions`
--
ALTER TABLE `redemptions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tasks`
--
ALTER TABLE `tasks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `waste`
--
ALTER TABLE `waste`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `redemptions`
--
ALTER TABLE `redemptions`
  ADD CONSTRAINT `redemptions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
