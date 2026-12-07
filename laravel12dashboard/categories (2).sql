-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 07, 2026 at 03:33 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.36

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `laravel12dashboard`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint UNSIGNED NOT NULL,
  `cat_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `cat_name`, `created_at`, `updated_at`) VALUES
(1, 'repellendus', '2026-12-05 00:00:40', '2026-12-05 00:00:40'),
(2, 'ducimus', '2026-12-05 00:00:40', '2026-12-05 00:00:40'),
(3, 'quas', '2026-12-05 00:00:40', '2026-12-05 00:00:40'),
(4, 'sapiente', '2026-12-05 00:00:40', '2026-12-05 00:00:40'),
(5, 'quia', '2026-12-05 00:00:40', '2026-12-05 00:00:40'),
(6, 'sit', '2026-12-05 00:00:40', '2026-12-05 00:00:40'),
(7, 'rerum', '2026-12-05 00:00:40', '2026-12-05 00:00:40'),
(8, 'eum', '2026-12-05 00:00:40', '2026-12-05 00:00:40'),
(9, 'voluptatem', '2026-12-05 00:00:40', '2026-12-05 00:00:40'),
(10, 'eius', '2026-12-05 00:00:40', '2026-12-05 00:00:40'),
(11, 'sunt', '2026-12-05 00:00:40', '2026-12-05 00:00:40'),
(12, 'veniam', '2026-12-05 00:00:40', '2026-12-05 00:00:40'),
(13, 'odio', '2026-12-05 00:00:40', '2026-12-05 00:00:40'),
(14, 'sint', '2026-12-05 00:00:40', '2026-12-05 00:00:40'),
(15, 'nemo', '2026-12-05 00:00:40', '2026-12-05 00:00:40'),
(16, 'earum', '2026-12-05 00:00:40', '2026-12-05 00:00:40'),
(17, 'quo', '2026-12-05 00:00:40', '2026-12-05 00:00:40'),
(18, 'molestias', '2026-12-05 00:00:40', '2026-12-05 00:00:40'),
(19, 'rem', '2026-12-05 00:00:40', '2026-12-05 00:00:40'),
(20, 'eos', '2026-12-05 00:00:40', '2026-12-05 00:00:40'),
(21, 'numquam', '2026-12-05 00:12:20', '2026-12-05 00:12:20'),
(22, 'ducimus', '2026-12-05 00:12:20', '2026-12-05 00:12:20'),
(23, 'nostrum', '2026-12-05 00:12:20', '2026-12-05 00:12:20'),
(24, 'maiores', '2026-12-05 00:12:20', '2026-12-05 00:12:20'),
(25, 'debitis', '2026-12-05 00:12:20', '2026-12-05 00:12:20'),
(26, 'quis', '2026-12-05 00:12:20', '2026-12-05 00:12:20'),
(27, 'enim', '2026-12-05 00:12:20', '2026-12-05 00:12:20'),
(28, 'eum', '2026-12-05 00:12:20', '2026-12-05 00:12:20'),
(29, 'non', '2026-12-05 00:12:20', '2026-12-05 00:12:20'),
(30, 'fugit', '2026-12-05 00:12:20', '2026-12-05 00:12:20'),
(31, 'sint', '2026-12-05 00:12:20', '2026-12-05 00:12:20'),
(32, 'est', '2026-12-05 00:12:20', '2026-12-05 00:12:20'),
(33, 'velit', '2026-12-05 00:12:20', '2026-12-05 00:12:20'),
(34, 'voluptas', '2026-12-05 00:12:20', '2026-12-05 00:12:20'),
(35, 'temporibus', '2026-12-05 00:12:20', '2026-12-05 00:12:20'),
(36, 'at', '2026-12-05 00:12:20', '2026-12-05 00:12:20'),
(37, 'ut', '2026-12-05 00:12:20', '2026-12-05 00:12:20'),
(38, 'dolorem', '2026-12-05 00:12:20', '2026-12-05 00:12:20'),
(39, 'esse', '2026-12-05 00:12:20', '2026-12-05 00:12:20'),
(40, 'culpa', '2026-12-05 00:12:20', '2026-12-05 00:12:20');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
