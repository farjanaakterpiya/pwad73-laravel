-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 23, 2026 at 03:01 AM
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
-- Database: `laravel12cms`
--

-- --------------------------------------------------------

--
-- Table structure for table `applications`
--

CREATE TABLE `applications` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `department_id` bigint UNSIGNED NOT NULL,
  `previous_school` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gpa` decimal(4,2) DEFAULT NULL,
  `message` text COLLATE utf8mb4_unicode_ci,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attendances`
--

CREATE TABLE `attendances` (
  `id` bigint UNSIGNED NOT NULL,
  `course_id` bigint UNSIGNED NOT NULL,
  `student_id` bigint UNSIGNED NOT NULL,
  `date` date NOT NULL,
  `status` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'present',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `attendances`
--

INSERT INTO `attendances` (`id`, `course_id`, `student_id`, `date`, `status`, `created_at`, `updated_at`) VALUES
(1, 3, 1, '2026-12-20', 'present', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(2, 3, 1, '2026-12-18', 'present', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(3, 3, 1, '2026-12-16', 'present', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(4, 3, 1, '2026-12-14', 'present', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(5, 3, 1, '2026-12-12', 'present', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(6, 3, 1, '2026-12-10', 'absent', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(7, 3, 2, '2026-12-20', 'present', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(8, 3, 2, '2026-12-18', 'present', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(9, 3, 2, '2026-12-16', 'absent', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(10, 3, 2, '2026-12-14', 'present', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(11, 3, 2, '2026-12-12', 'present', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(12, 3, 2, '2026-12-10', 'present', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(13, 3, 3, '2026-12-20', 'present', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(14, 3, 3, '2026-12-18', 'present', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(15, 3, 3, '2026-12-16', 'present', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(16, 3, 3, '2026-12-14', 'present', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(17, 3, 3, '2026-12-12', 'absent', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(18, 3, 3, '2026-12-10', 'present', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(19, 3, 4, '2026-12-20', 'present', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(20, 3, 4, '2026-12-18', 'present', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(21, 3, 4, '2026-12-16', 'present', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(22, 3, 4, '2026-12-14', 'present', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(23, 3, 4, '2026-12-12', 'absent', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(24, 3, 4, '2026-12-10', 'present', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(25, 3, 5, '2026-12-20', 'present', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(26, 3, 5, '2026-12-18', 'absent', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(27, 3, 5, '2026-12-16', 'present', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(28, 3, 5, '2026-12-14', 'present', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(29, 3, 5, '2026-12-12', 'present', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(30, 3, 5, '2026-12-10', 'absent', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(31, 3, 6, '2026-12-20', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(32, 3, 6, '2026-12-18', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(33, 3, 6, '2026-12-16', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(34, 3, 6, '2026-12-14', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(35, 3, 6, '2026-12-12', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(36, 3, 6, '2026-12-10', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(37, 3, 7, '2026-12-20', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(38, 3, 7, '2026-12-18', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(39, 3, 7, '2026-12-16', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(40, 3, 7, '2026-12-14', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(41, 3, 7, '2026-12-12', 'absent', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(42, 3, 7, '2026-12-10', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(43, 3, 8, '2026-12-20', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(44, 3, 8, '2026-12-18', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(45, 3, 8, '2026-12-16', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(46, 3, 8, '2026-12-14', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(47, 3, 8, '2026-12-12', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(48, 3, 8, '2026-12-10', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(49, 3, 9, '2026-12-20', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(50, 3, 9, '2026-12-18', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(51, 3, 9, '2026-12-16', 'absent', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(52, 3, 9, '2026-12-14', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(53, 3, 9, '2026-12-12', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(54, 3, 9, '2026-12-10', 'absent', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(55, 3, 10, '2026-12-20', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(56, 3, 10, '2026-12-18', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(57, 3, 10, '2026-12-16', 'absent', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(58, 3, 10, '2026-12-14', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(59, 3, 10, '2026-12-12', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(60, 3, 10, '2026-12-10', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(61, 4, 1, '2026-12-20', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(62, 4, 1, '2026-12-18', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(63, 4, 1, '2026-12-16', 'absent', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(64, 4, 1, '2026-12-14', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(65, 4, 1, '2026-12-12', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(66, 4, 1, '2026-12-10', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(67, 4, 2, '2026-12-20', 'absent', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(68, 4, 2, '2026-12-18', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(69, 4, 2, '2026-12-16', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(70, 4, 2, '2026-12-14', 'absent', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(71, 4, 2, '2026-12-12', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(72, 4, 2, '2026-12-10', 'absent', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(73, 4, 3, '2026-12-20', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(74, 4, 3, '2026-12-18', 'absent', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(75, 4, 3, '2026-12-16', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(76, 4, 3, '2026-12-14', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(77, 4, 3, '2026-12-12', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(78, 4, 3, '2026-12-10', 'absent', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(79, 4, 4, '2026-12-20', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(80, 4, 4, '2026-12-18', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(81, 4, 4, '2026-12-16', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(82, 4, 4, '2026-12-14', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(83, 4, 4, '2026-12-12', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(84, 4, 4, '2026-12-10', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(85, 4, 5, '2026-12-20', 'absent', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(86, 4, 5, '2026-12-18', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(87, 4, 5, '2026-12-16', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(88, 4, 5, '2026-12-14', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(89, 4, 5, '2026-12-12', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(90, 4, 5, '2026-12-10', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(91, 4, 6, '2026-12-20', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(92, 4, 6, '2026-12-18', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(93, 4, 6, '2026-12-16', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(94, 4, 6, '2026-12-14', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(95, 4, 6, '2026-12-12', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(96, 4, 6, '2026-12-10', 'absent', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(97, 4, 7, '2026-12-20', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(98, 4, 7, '2026-12-18', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(99, 4, 7, '2026-12-16', 'absent', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(100, 4, 7, '2026-12-14', 'absent', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(101, 4, 7, '2026-12-12', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(102, 4, 7, '2026-12-10', 'present', '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(103, 4, 8, '2026-12-20', 'absent', '2026-12-21 22:57:31', '2026-12-21 22:57:31'),
(104, 4, 8, '2026-12-18', 'present', '2026-12-21 22:57:31', '2026-12-21 22:57:31'),
(105, 4, 8, '2026-12-16', 'present', '2026-12-21 22:57:31', '2026-12-21 22:57:31'),
(106, 4, 8, '2026-12-14', 'present', '2026-12-21 22:57:31', '2026-12-21 22:57:31'),
(107, 4, 8, '2026-12-12', 'present', '2026-12-21 22:57:31', '2026-12-21 22:57:31'),
(108, 4, 8, '2026-12-10', 'present', '2026-12-21 22:57:31', '2026-12-21 22:57:31'),
(109, 4, 9, '2026-12-20', 'present', '2026-12-21 22:57:31', '2026-12-21 22:57:31'),
(110, 4, 9, '2026-12-18', 'present', '2026-12-21 22:57:31', '2026-12-21 22:57:31'),
(111, 4, 9, '2026-12-16', 'present', '2026-12-21 22:57:31', '2026-12-21 22:57:31'),
(112, 4, 9, '2026-12-14', 'present', '2026-12-21 22:57:31', '2026-12-21 22:57:31'),
(113, 4, 9, '2026-12-12', 'present', '2026-12-21 22:57:31', '2026-12-21 22:57:31'),
(114, 4, 9, '2026-12-10', 'absent', '2026-12-21 22:57:31', '2026-12-21 22:57:31'),
(115, 4, 10, '2026-12-20', 'present', '2026-12-21 22:57:31', '2026-12-21 22:57:31'),
(116, 4, 10, '2026-12-18', 'present', '2026-12-21 22:57:31', '2026-12-21 22:57:31'),
(117, 4, 10, '2026-12-16', 'present', '2026-12-21 22:57:31', '2026-12-21 22:57:31'),
(118, 4, 10, '2026-12-14', 'absent', '2026-12-21 22:57:31', '2026-12-21 22:57:31'),
(119, 4, 10, '2026-12-12', 'present', '2026-12-21 22:57:31', '2026-12-21 22:57:31'),
(120, 4, 10, '2026-12-10', 'present', '2026-12-21 22:57:31', '2026-12-21 22:57:31');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-5c785c036466adea360111aa28563bfd556b5fba', 'i:1;', 1797994928),
('laravel-cache-5c785c036466adea360111aa28563bfd556b5fba:timer', 'i:1797994928;', 1797994928),
('laravel-cache-student@gmail.com|127.0.0.1', 'i:2;', 1797916708),
('laravel-cache-student@gmail.com|127.0.0.1:timer', 'i:1797916708;', 1797916708);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

CREATE TABLE `contact_messages` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `contact_messages`
--

INSERT INTO `contact_messages` (`id`, `name`, `email`, `subject`, `message`, `is_read`, `created_at`, `updated_at`) VALUES
(1, 'Farjana akter Piya', 'farjanaakterpiya29@gmail.com', 'bangla', 'sdsfghjkl;', 0, '2026-12-21 21:09:38', '2026-12-21 21:09:38'),
(2, 'admin', 'admin@gmail.com', 'bangla', 'asdffgfdhghjkmj', 0, '2026-12-22 21:01:08', '2026-12-22 21:01:08');

-- --------------------------------------------------------

--
-- Table structure for table `courses`
--

CREATE TABLE `courses` (
  `id` bigint UNSIGNED NOT NULL,
  `department_id` bigint UNSIGNED NOT NULL,
  `teacher_id` bigint UNSIGNED DEFAULT NULL,
  `code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `credit` decimal(3,1) NOT NULL DEFAULT '3.0',
  `semester` tinyint UNSIGNED NOT NULL DEFAULT '1',
  `description` text COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `courses`
--

INSERT INTO `courses` (`id`, `department_id`, `teacher_id`, `code`, `title`, `slug`, `credit`, `semester`, `description`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'CSE101', 'Introduction to Programming', 'introduction-to-programming', 3.0, 1, 'Introduction to Programming - course outline goes here.', 1, '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(2, 1, 1, 'CSE201', 'Data Structures', 'data-structures', 3.0, 2, 'Data Structures - course outline goes here.', 1, '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(3, 1, 2, 'CSE301', 'Database Management Systems', 'database-management-systems', 3.0, 3, 'Database Management Systems - course outline goes here.', 1, '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(4, 1, 1, 'CSE305', 'Web Engineering', 'web-engineering', 3.0, 3, 'Web Engineering - course outline goes here.', 1, '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(5, 2, 3, 'BBA101', 'Principles of Management', 'principles-of-management', 3.0, 1, 'Principles of Management - course outline goes here.', 1, '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(6, 2, 3, 'BBA201', 'Marketing Fundamentals', 'marketing-fundamentals', 3.0, 2, 'Marketing Fundamentals - course outline goes here.', 1, '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(7, 3, 4, 'EEE101', 'Basic Electrical Circuits', 'basic-electrical-circuits', 3.0, 1, 'Basic Electrical Circuits - course outline goes here.', 1, '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(8, 4, 5, 'ENG101', 'English Composition', 'english-composition', 3.0, 1, 'English Composition - course outline goes here.', 1, '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(9, 5, 6, 'PHY101', 'Mechanics & Waves', 'mechanics-waves', 3.0, 1, 'Mechanics & Waves - course outline goes here.', 1, '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(10, 6, 6, 'MAT101', 'Calculus I', 'calculus-i', 3.0, 1, 'Calculus I - course outline goes here.', 1, '2026-12-21 22:57:29', '2026-12-21 22:57:29');

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

CREATE TABLE `departments` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(12) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `head_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `icon` varchar(8) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`id`, `name`, `code`, `slug`, `head_name`, `icon`, `description`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Computer Science & Engineering', 'CSE', 'computer-science-engineering', 'Dr. CSE Head', '💻', 'Programming, databases, networking and software engineering for the digital age.', 1, '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(2, 'Business Administration', 'BBA', 'business-administration', 'Dr. BBA Head', '📈', 'Management, marketing, finance and entrepreneurship with real case studies.', 1, '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(3, 'Electrical & Electronic Engineering', 'EEE', 'electrical-electronic-engineering', 'Dr. EEE Head', '⚡', 'Circuits, power systems, electronics and embedded technology.', 1, '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(4, 'English', 'ENG', 'english', 'Dr. ENG Head', '📖', 'Language, literature and communication skills for global careers.', 1, '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(5, 'Physics', 'PHY', 'physics', 'Dr. PHY Head', '🔬', 'Classical and modern physics with hands-on laboratory work.', 1, '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(6, 'Mathematics', 'MAT', 'mathematics', 'Dr. MAT Head', '➗', 'Pure and applied mathematics, statistics and data analysis.', 1, '2026-12-21 22:57:29', '2026-12-21 22:57:29');

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `location` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `starts_at` date NOT NULL,
  `ends_at` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`id`, `title`, `slug`, `location`, `description`, `starts_at`, `ends_at`, `created_at`, `updated_at`) VALUES
(1, 'Annual Sports Day', 'annual-sports-day', 'College Ground', 'Annual Sports Day - details will be announced soon.', '2027-01-03', NULL, '2026-12-21 22:57:31', '2026-12-21 22:57:31'),
(2, 'Science & Tech Fair', 'science-tech-fair', 'Main Auditorium', 'Science & Tech Fair - details will be announced soon.', '2027-01-16', NULL, '2026-12-21 22:57:31', '2026-12-21 22:57:31'),
(3, 'Cultural Evening', 'cultural-evening', 'Auditorium', 'Cultural Evening - details will be announced soon.', '2027-01-31', NULL, '2026-12-21 22:57:31', '2026-12-21 22:57:31');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `fees`
--

CREATE TABLE `fees` (
  `id` bigint UNSIGNED NOT NULL,
  `student_id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `paid` decimal(10,2) NOT NULL DEFAULT '0.00',
  `due_date` date DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unpaid',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `fees`
--

INSERT INTO `fees` (`id`, `student_id`, `title`, `amount`, `paid`, `due_date`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 'Semester 3 Tuition', 15000.00, 10000.00, '2027-01-11', 'partial', '2026-12-21 22:57:31', '2026-12-21 22:57:31'),
(2, 1, 'Exam Fee', 2000.00, 2000.00, '2026-12-12', 'paid', '2026-12-21 22:57:31', '2026-12-21 22:57:31');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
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
(4, '2026_12_19_000001_add_role_to_users_table', 1),
(5, '2026_12_19_000002_create_college_academic_tables', 1),
(6, '2026_12_19_000003_create_college_public_tables', 1),
(7, '2026_12_19_000004_create_college_records_tables', 1),
(8, '2026_12_22_000001_normalize_user_roles', 2);

-- --------------------------------------------------------

--
-- Table structure for table `notices`
--

CREATE TABLE `notices` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'General',
  `body` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `published_at` date DEFAULT NULL,
  `is_published` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notices`
--

INSERT INTO `notices` (`id`, `title`, `slug`, `category`, `body`, `published_at`, `is_published`, `created_at`, `updated_at`) VALUES
(1, 'Admission Open for 2027 Session', 'admission-open-for-2027-session', 'Admission', 'Online applications are now open for all departments. Apply before the deadline.', '2026-12-22', 1, '2026-12-21 22:57:31', '2026-12-21 22:57:31'),
(2, 'Mid-term Examination Schedule Published', 'mid-term-examination-schedule-published', 'Exam', 'The mid-term examination routine is available.\nPlease collect your admit card from the office.', '2026-12-19', 1, '2026-12-21 22:57:31', '2026-12-21 22:57:31'),
(3, 'Winter Vacation Notice', 'winter-vacation-notice', 'Holiday', 'The college will remain closed for winter vacation as per the academic calendar.', '2026-12-16', 1, '2026-12-21 22:57:31', '2026-12-21 22:57:31'),
(4, 'Semester 2 Results Published', 'semester-2-results-published', 'Result', 'Results are now available in the student portal.', '2026-12-13', 1, '2026-12-21 22:57:31', '2026-12-21 22:57:31');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `results`
--

CREATE TABLE `results` (
  `id` bigint UNSIGNED NOT NULL,
  `student_id` bigint UNSIGNED NOT NULL,
  `course_id` bigint UNSIGNED NOT NULL,
  `semester` tinyint UNSIGNED NOT NULL,
  `marks` decimal(5,2) NOT NULL,
  `grade` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `gpa` decimal(3,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `results`
--

INSERT INTO `results` (`id`, `student_id`, `course_id`, `semester`, `marks`, `grade`, `gpa`, `created_at`, `updated_at`) VALUES
(1, 1, 3, 3, 71.00, 'A-', 3.50, '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(2, 2, 3, 3, 85.00, 'A+', 4.00, '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(3, 3, 3, 3, 66.00, 'B+', 3.25, '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(4, 4, 3, 3, 93.00, 'A+', 4.00, '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(5, 5, 3, 3, 83.00, 'A+', 4.00, '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(6, 6, 3, 3, 95.00, 'A+', 4.00, '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(7, 7, 3, 3, 93.00, 'A+', 4.00, '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(8, 8, 3, 3, 76.00, 'A', 3.75, '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(9, 9, 3, 3, 53.00, 'C+', 2.50, '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(10, 10, 3, 3, 62.00, 'B', 3.00, '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(11, 1, 4, 3, 92.00, 'A+', 4.00, '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(12, 2, 4, 3, 66.00, 'B+', 3.25, '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(13, 3, 4, 3, 77.00, 'A', 3.75, '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(14, 4, 4, 3, 74.00, 'A-', 3.50, '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(15, 5, 4, 3, 70.00, 'A-', 3.50, '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(16, 6, 4, 3, 82.00, 'A+', 4.00, '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(17, 7, 4, 3, 80.00, 'A+', 4.00, '2026-12-21 22:57:30', '2026-12-21 22:57:30'),
(18, 8, 4, 3, 66.00, 'B+', 3.25, '2026-12-21 22:57:31', '2026-12-21 22:57:31'),
(19, 9, 4, 3, 80.00, 'A+', 4.00, '2026-12-21 22:57:31', '2026-12-21 22:57:31'),
(20, 10, 4, 3, 86.00, 'A+', 4.00, '2026-12-21 22:57:31', '2026-12-21 22:57:31');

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
('0X0MZJikivNSUVGVOHZkHkMDqrvcPhayiUpvU0nO', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicGZpMXRVMGhGYkFMTEczSXBkQW9pc1Q4MkF0eVM1RTRRaThyaE1FQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2NS9hYm91dCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797914755),
('13RJjetb0LHEZFJOD2WxZmt2m1I6kroMONrkiwvf', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib1FWOHJSbmpEbTREclJnSVA2SndYb2xlNWxGWDlmdG1PYVVmcVBLYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2NS9kZXBhcnRtZW50cyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797914669),
('1N0nAf6saqas6DQQ2qoUxP03abwhmbM1LCZ9MzAT', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUHhNQURaaGQyNm9HVjdvTFVVR3hSMGkwTXlWYlJCcmdvYTV3bldUdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2Ni9yZWdpc3RlciI7czo1OiJyb3V0ZSI7czo4OiJyZWdpc3RlciI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1797915373),
('2lBHksIZVrGmyyZAYfxiR8pElRHok5AYQWItZifp', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZUtlZ0JnWnltTFFNNWNKSTk1TGFSbXZ6NlBKY0RHbDZVeGJ2UDFoViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2NS9ldmVudHMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1797914670),
('2MR3klpafh1mlMq20xMaJJORJmChFK4TyVQU6pht', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ0QyNk9zSzNwYmJoYUVaOGhnWmxDRTRUVkZHV3diVVF0NlhRS09kNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2NS9kZXBhcnRtZW50cyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797914698),
('48KuFchgi2sHhNpBueEfAC8Brw5wZlpF6jDcfISR', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMld3MElMOW1nWjN2bXh6TjhmMUhsQk5LSHNXU0s1Y3dsckVvOG1NWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2Ni9yZWdpc3RlciI7czo1OiJyb3V0ZSI7czo4OiJyZWdpc3RlciI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1797915366),
('5MkQR6iaoxo2Aw6UpuBZDftpcLTCFe9WxLBvVANk', 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiemJ1a2VWenBoZ2xRRFpnbEtzb0tQaWhtdkNlcVU3MWxmS3BqallxQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2Ni90ZWFjaGVyIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aTo1O3M6MTc6InBhc3N3b3JkX2hhc2hfd2ViIjtzOjY0OiJlNzZlNGUzYjBjN2VlOGRlMTJiOWEzYjUzOWU3YTc1NTM0NmY2NzNlYzQ0MzA0ODlkN2RlMDA2NDI3MzNlNjRlIjt9', 1797915484),
('8al215qik46xRmqbKCDa1dKDpCuQyWFYgsnRWNwr', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQWpPMTFPR3N1a1NkMFlmb2JBZFRjZkpGUUp3VEUybEhpSGk3Rzk1eiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2NS9jb250YWN0IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797914670),
('9ks2IE5A7T7K6jKT5Iswzyw6QqXuCEI7fsAYAJjR', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicFF2UTRud2RzZTBXdHZhNEVMbk40MDR3YWk5b3pYaHlrUUUzMFJLbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2NS9ub3RpY2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797914699),
('a49v9Hit79w5QtTvaJBMrADYPSI7U30wO33hZg7p', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiak9OYXpjU1p0bUY1TkhlZHBkT3dCeWZ3QUNnTHpLUUJkS3lXVUdLbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2NS9mYWN1bHR5IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797914699),
('aJ1AfTGOPJO8DsJZSaj9UvDaos62gLt6Qn0UNVwy', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQkpkZ0w2ZDQzZWo4dHVRa2Y2TUo4ejV1b1Iwemx4S0lNVk5KWE9MZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2NSI7czo1OiJyb3V0ZSI7czoxMjoiY29sbGVnZS5ob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797914668),
('ApNYq7PMR1Y9xRNawmAq9GqwHK5qgMi6NNNs7eJP', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU1I3T3dMU25uSmZMR3NnaTJCVHlob2F4NUVDMWhsQUQ0V2RxUGxEQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2NSI7czo1OiJyb3V0ZSI7czoxMjoiY29sbGVnZS5ob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797914755),
('bj6wiorRSZlOgUzevgFk0p38zvxqFWUg57TL9VlA', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNnJxUDFFcHBwcjY1UW13dGN4a1hFbllmUTBjWVlsV0x1b3htM0VBVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2NS9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1797914757),
('btaN4YNH0HqcX2uDT2eniF037i4ZZaPMt3XsALXz', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRUZUcE42bE5iMnk2eExJQlVieVMzRkJTTGtQZ3FhNkMxbGM3T0hyUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2NS9hZG1pc3Npb25zIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797914669),
('cmLv9Lrm9FYTKq5EicyxVLJh6aXMNUbgPTrMEyuy', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT05GY2N2Q3ViZFVYS1lyYmR2VUFoMlM4WXVlZm1haVNqclVCT2ZxWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2NS9hZG1pc3Npb25zIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797914756),
('dDepde3skSxvHMD4VvgHTR6M1xx5caHESNdhFnFJ', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibUM4TTkxQnNzM2JiVEthV1dwUUNEQU43UFlSSmdCam5aY1FMaXpXeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2NS9ub3RpY2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797914670),
('e6R1n99fG0BPPqIYRiZaLZ4ywIKiiq7gJJDmBPhV', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZHRwQXRuSzZ4VWNRbmVzdFlGeHh3SWNxd2U2Z1V1Z0lva0pjeU9pMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2NS9ldmVudHMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1797914699),
('EsHipMeBI96njTppSfEIrlrwTlWgtPuOjAJuSuQW', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWmJsblJrQ253clpud0h6eFU4SGk5cDhlRWozNjhCZjVXd292UThybSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2NS9kZXBhcnRtZW50cyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797914755),
('ewRwPAib1QITxLWM4dR0ancv0inWEbbCndXaBpRs', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMHJmbzVnZUZqczVIYmo5UmVkVGR1UTdWc0poQWxZa3A0S1JMNkM3WiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2NS9nYWxsZXJ5IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797914699),
('eXtUhxjvknYTvy5J9D4UPo3djNd4aN8zI8y5bOQJ', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV2RjM2hoUkxRRDUzd2U2ZEMwUmV5MmZrck9hTGNvbzhiaWM4Qlh0WCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2NS9jb3Vyc2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797914669),
('GlMGIKcs7wIxQvjgtjuhVLDDArnFaWyxV6siPZmW', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoibU1uWjZzZ09pNHNuWlBwMkFYSkpwWmdSZTR3R0E4SXFKQXhTNzRXTSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797994882),
('gWm1IGAgiY2UVOxLnt5vlRb639qQqaWmFOyA3PU1', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYWZnc04zSjRlbmVJbkdBTnhGTEcxdEp0cThwZTNxdDc4c1plMHlDYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2NS9nYWxsZXJ5IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797914670),
('hsdqxUNCohRMKXv7cRBeaLoGCqfEJYWampkicHrN', 8, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoibHVrbExoTzZrOHBkNmFXM3k2Y2Q3Z1BFWURYcGlMSkh0TVVUbGs4OSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2OC90ZWFjaGVyIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aTo4O3M6MTc6InBhc3N3b3JkX2hhc2hfd2ViIjtzOjY0OiIyOTg2Nzg4MTk4YTcxMGI1YjhiMjBhNzEyNzhjYTFkODQ0MTI3MTU3MzM5ZDdkNTA5MjJhN2JjZmU4ZTk5M2EyIjt9', 1797915899),
('hXw3vldfrRiRQO1GBb2C2PFN2rrgdaqbM2wIrKik', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiekNBT1dDQjRhTnMzZUFKOHdjQUJCUHpEeHBIV3ZCcVozS3NNZDY0SiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hYm91dCI7czo1OiJyb3V0ZSI7Tjt9fQ==', 1797918493),
('iZB6DIBIDg5NLrK9PHKGp4tnPxtCPsfH5KddSyiP', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQTlENVowRzhKa2M1MDhaNkFyazlndjE1ZWhnUGxFblowTG9EZGs1WSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2NS9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1797914670),
('JJpG8QXksjIXvCkafdZSdCChYB2CW6BapnLDbIjF', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUGFyUnFNeHJXa0dmMzZJbUI1VGdlSGJsMjBaTmpuS2RvNlNWV1BFNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2NS9ldmVudHMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1797914756),
('kZeZBy3jD6DlDLUJUgWF5IJXkOtk6oxIO3n2R9NQ', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaEsxdG1VekFmSkZNMk5sTE11RllqVWtUbjdJQTQ1SnlWbWJsbEdMayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2NS9jb3Vyc2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797914755),
('mM5MGYdpFj9hvoVgFqxt9C30uosRaJWjVeERBGIA', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSzJsSjhkREhFR0ZRREVQbXcxR1hzSGpzdmY0SHphamE2QkZoSDU1aSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2NSI7czo1OiJyb3V0ZSI7czoxMjoiY29sbGVnZS5ob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797914698),
('NgYm3wUmuX86CEwSaNN5MkYc1vc0jTIKFa1eIF8O', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidFV0aUhPT3RUSzEwWEF2WXliaEZuM0ZCRzhJZnhnSE1YeTRUUmdIdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2NS9hZG1pc3Npb25zIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797914699),
('OSHWqDM2Ugt4ZPcp2lIsHir0k7rfpgXivcD918EY', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicWpEY01YSXFJc0ZiQW1WaVh3NHJSTUZUR3dqT1VtRVNxSzhJN2M1bSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2NS9mYWN1bHR5IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797914669),
('Sr4ehufCHgoeXWqtWy4Av048uBD1azRIIRXafQB4', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQUhPWkl0Z1QzcjM4VHlyY0pIZzF4U001YlZEYU9DNEU2bzB4eUxwRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2NS9jb250YWN0IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797914700),
('taKkpYdqLnNsAl4KEIA2gsVLvhVVwLDpwPkRqPZQ', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY0F4b21mb3Z5bTUzWmxxMm4zRUJNNUJ1MWZ5MEVUM2VYdm9OZWZrMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2NS9nYWxsZXJ5IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797914756),
('U3Em6uY0miiVhS8W4t9NsBDRxnSkV2Ms2bqeN29P', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMHJSUjNwNERsSFlGR0pSaTNwcTRBNVJ1TjRCemRCS2drcUUzcUtPeSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2NS9jb3Vyc2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797914698),
('uKdi4iXX4ctb1n9NV5osb2ZzqdP2FRSTnCrYooRz', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidG5BZ3hNN3A4SVpNZmp2ZW1nTzkxSXJYb0ttWVBURGZWUUFIeERWeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2NS9hYm91dCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797914698),
('UKPz7WVKf5os9ZSxnBNEOUI4aFYYNa8MYVy3Vzjo', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSWZ6VzBTTFUwcXk4dUFRYzlWQTIwZkxMbmpOMWE1bjlNZGNaR0poMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2NS9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1797914700),
('V8F3CheTw3rLkDO0ou6PWgNakTBCP7EVcpj1SYzg', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVzJCUjhZM0tVUWZST2FZd1VzR2FHbmlTYmJSZHlrMjdhVW4wcEdFSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2NS9jb250YWN0IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797914756),
('vmlaSOV2b5ZL7bJbTrmvbr66BcVtojYYH1PwNnRF', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQnNZMm5ZTTI5V3dyMjhTRG9pWEJNWUU4bEpvRGV4RW4weHNkS1BtQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2NS9hYm91dCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797914669),
('WQdc7Ms8lBa4CIBmm8pPzg5moQCbisYC2NurCVWv', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUkM1TDNJWTF1bUVwaU9FR1VOQWJ2a0FFY0hiWUZzYUk4bHc5d3Z5ciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2NS9mYWN1bHR5IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797914755),
('WWxzKYKJlhwwpP1QU5NEoDlaioPDhMLMBDKCHpGk', 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiQlBPNTFYbkFIbzk1d0pOR1V6WG41eUZSaDlvSWNhSmdBeXMyT0k0biI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2Ni9zdHVkZW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aTo2O3M6MTc6InBhc3N3b3JkX2hhc2hfd2ViIjtzOjY0OiI0YTlkYTkwOTNlNjFiNTRlYzQxYTFhYTAyZjQxYzdhNzgwY2I0ZDQ3N2IxNmE3MzJiYWFmZmQwMTAzY2I1MTI3Ijt9', 1797915485),
('X6RQHDwb8IInje36alOoP36bbt6YgjAaNZcWX7im', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRjJjekNCQ3hkQWlmVm9NcUxYdzNwaUI5bDFoRmtNRThWaTdhdlNpcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2NS9ub3RpY2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797914756),
('Yv0Zp0g3rfFrlMpwJGlUrGdbx0Bmnrh9fBNkadFz', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiNnNramxhdXIwc2NiSGZXU0YxZVpaU016NUtGVTV0SjVkTGljNERZVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2Ni9zdHVkZW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aTozO3M6MTc6InBhc3N3b3JkX2hhc2hfd2ViIjtzOjY0OiIxMTYwYzQxNzQxOTM0OTBkZTFmZjcyMzE3ZDliNDQ2ZmI0OWMzZDFiYjkwZDk1NWZhMmZhNGQ1NmNjZjFiMjA0Ijt9', 1797915382),
('yXJq0XLewh0iSd5hN5VMZUhvIcyyFEC7Hq91g57w', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiZkQwOHhJWWdENG5VeGpxYVpFb2FycUp3YlV1RTBhcTBMb1ZheHpEZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2Ni9hZG1pbiI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6NDtzOjE3OiJwYXNzd29yZF9oYXNoX3dlYiI7czo2NDoiZjJkZTFhZWQyN2EzY2M2MzliNjUzMzA0MjBlMDJhNjYxM2Q2YzQ3MzIxZDc5ODEwNzhhZTQxZDU3ZDQyNmM3YiI7fQ==', 1797915483),
('zR8cONKVFMnafbcdb4fJxiDfQa73YKkHDmL3CeEK', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoicFJYeWNoOGhoUjVxUEROVGxMaWN6S1RaTGdhZjVxZDg3YzVpMnFDbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODc2Ni9zdHVkZW50IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aTo3O3M6MTc6InBhc3N3b3JkX2hhc2hfd2ViIjtzOjY0OiJjMzgxYTQ5MDc1MGFiMzcwM2E4Yzk1M2Y5NjczMjg0ZjUyYTcxZjYxNjQzNGI4OWZiYTFmYzVmM2YwYzNmNTdlIjt9', 1797915470);

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `department_id` bigint UNSIGNED NOT NULL,
  `roll` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `semester` tinyint UNSIGNED NOT NULL DEFAULT '1',
  `session` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gender` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `user_id`, `department_id`, `roll`, `name`, `email`, `phone`, `semester`, `session`, `gender`, `dob`, `address`, `status`, `created_at`, `updated_at`) VALUES
(1, 6, 1, '2026001', 'Farhan Ahmed', 'farhan.ahmed@student.test', NULL, 3, '2025-26', 'male', NULL, NULL, 'active', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(2, NULL, 1, '2026002', 'Ayesha Siddika', 'ayesha.siddika@student.test', NULL, 3, '2025-26', 'female', NULL, NULL, 'active', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(3, NULL, 1, '2026003', 'Tanvir Hasan', 'tanvir.hasan@student.test', NULL, 3, '2025-26', 'male', NULL, NULL, 'active', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(4, NULL, 1, '2026004', 'Mim Akter', 'mim.akter@student.test', NULL, 3, '2025-26', 'female', NULL, NULL, 'active', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(5, NULL, 1, '2026005', 'Rafiq Islam', 'rafiq.islam@student.test', NULL, 3, '2025-26', 'male', NULL, NULL, 'active', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(6, NULL, 1, '2026006', 'Nadia Sultana', 'nadia.sultana@student.test', NULL, 3, '2025-26', 'female', NULL, NULL, 'active', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(7, NULL, 1, '2026007', 'Sabbir Hossain', 'sabbir.hossain@student.test', NULL, 3, '2025-26', 'male', NULL, NULL, 'active', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(8, NULL, 1, '2026008', 'Tasnim Jahan', 'tasnim.jahan@student.test', NULL, 3, '2025-26', 'female', NULL, NULL, 'active', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(9, NULL, 1, '2026009', 'Arif Mahmud', 'arif.mahmud@student.test', NULL, 3, '2025-26', 'male', NULL, NULL, 'active', '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(10, NULL, 1, '2026010', 'Lamia Karim', 'lamia.karim@student.test', NULL, 3, '2025-26', 'female', NULL, NULL, 'active', '2026-12-21 22:57:29', '2026-12-21 22:57:29');

-- --------------------------------------------------------

--
-- Table structure for table `teachers`
--

CREATE TABLE `teachers` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `department_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `designation` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Lecturer',
  `qualification` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bio` text COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `teachers`
--

INSERT INTO `teachers` (`id`, `user_id`, `department_id`, `name`, `email`, `phone`, `designation`, `qualification`, `bio`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 5, 1, 'Dr. Rahim Uddin', 'teacher@college.test', NULL, 'Associate Professor', 'PhD in Computer Science', NULL, 1, '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(2, NULL, 1, 'Nusrat Jahan', 'nusrat@college.test', NULL, 'Lecturer', 'MSc in Software Engineering', NULL, 1, '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(3, NULL, 2, 'Kamal Hossain', 'kamal@college.test', NULL, 'Assistant Professor', 'MBA, University of Dhaka', NULL, 1, '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(4, NULL, 3, 'Sadia Rahman', 'sadia@college.test', NULL, 'Lecturer', 'MSc in Electrical Engineering', NULL, 1, '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(5, NULL, 4, 'Imran Khan', 'imran@college.test', NULL, 'Senior Lecturer', 'MA in English Literature', NULL, 1, '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(6, NULL, 5, 'Dr. Anwar Hossain', 'anwar@college.test', NULL, 'Professor', 'PhD in Physics', NULL, 1, '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(7, 8, 2, 'New Teacher', 'teacherac1348c0@test.local', NULL, 'Lecturer', NULL, NULL, 1, '2026-12-21 23:04:59', '2026-12-21 23:04:59'),
(8, 9, 4, 'Farjana akter Piya', 'farjanaakterpiya29@gmail.com', NULL, 'Lecturer', NULL, NULL, 1, '2026-12-21 23:10:50', '2026-12-21 23:10:50');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('admin','teacher','student') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'student',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `role`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Test User', 'test@example.com', 'student', '2026-12-19 23:31:10', '$2y$12$w/w/v32L7C/L3jmBoNZlqeSFQEv1ffxBROjtSauxWJoYjtdv7MSsK', 'JP8wxZd7qP', '2026-12-19 23:31:10', '2026-12-19 23:31:10'),
(2, 'admin', 'admin@gmail.com', 'admin', NULL, '$2y$12$igRhGc57NL2f9pRsAxpq.eG9gPBgtHwhgH7zxLMm921EOMwDfFcgO', NULL, '2026-12-21 22:24:25', '2026-12-21 23:02:44'),
(3, 'Smoke Test', 'smoke6fb8f9f3@test.local', 'student', NULL, '$2y$12$rHC7XoTHbQeThYX90AFyXuTgUuvRHR9H1TmjOlqJd3P1rsd9b9/2u', NULL, '2026-12-21 22:56:22', '2026-12-21 22:56:22'),
(4, 'College Admin', 'admin@college.test', 'admin', '2026-12-21 22:57:28', '$2y$12$PN07nXg18BAW4OqFf2TonOta/MPNgZTa1dLZFrz9YY41PGcvSr6be', NULL, '2026-12-21 22:57:28', '2026-12-21 22:57:28'),
(5, 'Dr. Rahim Uddin', 'teacher@college.test', 'teacher', '2026-12-21 22:57:28', '$2y$12$QcaMN0tW0ofOyNkS1lI7keRRD9ZHIl.RkJurbVgfnwL1JmputEvca', NULL, '2026-12-21 22:57:28', '2026-12-21 22:57:28'),
(6, 'Farhan Ahmed', 'student@college.test', 'student', '2026-12-21 22:57:29', '$2y$12$pmsA1SQKvdU55OgXD84JnuTJVttLpEwpUQKkECSozyLJMn67/6U6C', NULL, '2026-12-21 22:57:29', '2026-12-21 22:57:29'),
(7, 'Smoke Student', 'smokef60bf244@test.local', 'student', NULL, '$2y$12$83r6qTI78NXX4n5ZUy9s1e01V2PP1Eohq/cXoqzB80nUyb4jRBr3a', NULL, '2026-12-21 22:57:49', '2026-12-21 22:57:49'),
(8, 'New Teacher', 'teacherac1348c0@test.local', 'teacher', NULL, '$2y$12$QDBRLOAi3Sos5JDC.JBp1unoT5DjR1oRCxQN/A3BmY1xUGPluaCBO', NULL, '2026-12-21 23:04:59', '2026-12-21 23:04:59'),
(9, 'Farjana akter Piya', 'farjanaakterpiya29@gmail.com', 'teacher', NULL, '$2y$12$GOeVSeke03OOdYbGGoO0rugYUBh86QbBiYfkI35pwNdkl3r7pKDHO', NULL, '2026-12-21 23:10:50', '2026-12-21 23:10:50'),
(10, 'mitu', 'mitu@gmail.com', 'student', NULL, '$2y$12$tjETXsOGajVfZ5ffiq8FueAyX.N6lLXkH9O.yvWSbfOcv3YS0k1ZK', NULL, '2026-12-21 23:18:46', '2026-12-21 23:18:46'),
(11, 'tanni', 'tanni@gmail.com', 'student', NULL, '$2y$12$Z9UMrzMLsm/r4o7ae2hAYuFVMLSPD.R2Pc1rOwuxeveIhokHk/F6m', NULL, '2026-12-22 20:58:56', '2026-12-22 20:58:56');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `applications`
--
ALTER TABLE `applications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `applications_department_id_foreign` (`department_id`);

--
-- Indexes for table `attendances`
--
ALTER TABLE `attendances`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `attendances_course_id_student_id_date_unique` (`course_id`,`student_id`,`date`),
  ADD KEY `attendances_student_id_foreign` (`student_id`);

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
-- Indexes for table `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `courses`
--
ALTER TABLE `courses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `courses_code_unique` (`code`),
  ADD UNIQUE KEY `courses_slug_unique` (`slug`),
  ADD KEY `courses_department_id_foreign` (`department_id`),
  ADD KEY `courses_teacher_id_foreign` (`teacher_id`);

--
-- Indexes for table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `departments_code_unique` (`code`),
  ADD UNIQUE KEY `departments_slug_unique` (`slug`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `events_slug_unique` (`slug`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `fees`
--
ALTER TABLE `fees`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fees_student_id_foreign` (`student_id`);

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
-- Indexes for table `notices`
--
ALTER TABLE `notices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `notices_slug_unique` (`slug`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `results`
--
ALTER TABLE `results`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `results_student_id_course_id_unique` (`student_id`,`course_id`),
  ADD KEY `results_course_id_foreign` (`course_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `students_roll_unique` (`roll`),
  ADD KEY `students_user_id_foreign` (`user_id`),
  ADD KEY `students_department_id_foreign` (`department_id`);

--
-- Indexes for table `teachers`
--
ALTER TABLE `teachers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `teachers_email_unique` (`email`),
  ADD KEY `teachers_user_id_foreign` (`user_id`),
  ADD KEY `teachers_department_id_foreign` (`department_id`);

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
-- AUTO_INCREMENT for table `applications`
--
ALTER TABLE `applications`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `attendances`
--
ALTER TABLE `attendances`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=121;

--
-- AUTO_INCREMENT for table `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `courses`
--
ALTER TABLE `courses`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `departments`
--
ALTER TABLE `departments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `fees`
--
ALTER TABLE `fees`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `notices`
--
ALTER TABLE `notices`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `results`
--
ALTER TABLE `results`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `teachers`
--
ALTER TABLE `teachers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `applications`
--
ALTER TABLE `applications`
  ADD CONSTRAINT `applications_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `attendances`
--
ALTER TABLE `attendances`
  ADD CONSTRAINT `attendances_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `attendances_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `courses`
--
ALTER TABLE `courses`
  ADD CONSTRAINT `courses_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `courses_teacher_id_foreign` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `fees`
--
ALTER TABLE `fees`
  ADD CONSTRAINT `fees_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `results`
--
ALTER TABLE `results`
  ADD CONSTRAINT `results_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `results_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `students`
--
ALTER TABLE `students`
  ADD CONSTRAINT `students_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `students_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `teachers`
--
ALTER TABLE `teachers`
  ADD CONSTRAINT `teachers_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `teachers_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
