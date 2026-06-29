-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 29, 2026 at 10:21 AM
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
-- Database: `kepegawaian-db`
--

-- --------------------------------------------------------

--
-- Table structure for table `activities`
--

CREATE TABLE `activities` (
  `id` bigint(20) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `content` mediumtext DEFAULT NULL,
  `ua` varchar(256) DEFAULT NULL,
  `ip` varchar(64) DEFAULT NULL,
  `url` text DEFAULT NULL,
  `browser` varchar(64) DEFAULT NULL,
  `platform` varchar(64) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `activities`
--

INSERT INTO `activities` (`id`, `title`, `content`, `ua`, `ip`, `url`, `browser`, `platform`, `created_at`, `updated_at`, `created_by`, `updated_by`) VALUES
(1, 'Login', 'User \"superadmin\" berhasil login.', 'Thunder Client (https://www.thunderclient.com)', '::ffff:127.0.0.1', '/api/auth/login', NULL, NULL, '2026-06-28 02:36:24', '2026-06-28 02:36:24', 1, 1),
(2, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 08:04:45', '2026-06-28 08:04:45', 1, 1),
(3, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 08:04:51', '2026-06-28 08:04:51', 1, 1),
(4, 'Logout', 'User \"superadmin\" logout.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/logout', NULL, NULL, '2026-06-28 08:07:45', '2026-06-28 08:07:45', 1, 1),
(5, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 08:08:32', '2026-06-28 08:08:32', 1, 1),
(6, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 08:11:57', '2026-06-28 08:11:57', 1, 1),
(7, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 08:16:06', '2026-06-28 08:16:06', 1, 1),
(8, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 08:23:46', '2026-06-28 08:23:46', 1, 1),
(9, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 08:26:48', '2026-06-28 08:26:48', 1, 1),
(10, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 08:36:50', '2026-06-28 08:36:50', 1, 1),
(11, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 08:36:55', '2026-06-28 08:36:55', 1, 1),
(12, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 08:46:02', '2026-06-28 08:46:02', 1, 1),
(13, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 08:46:06', '2026-06-28 08:46:06', 1, 1),
(14, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 08:53:25', '2026-06-28 08:53:25', 1, 1),
(15, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 08:53:30', '2026-06-28 08:53:30', 1, 1),
(16, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 08:53:39', '2026-06-28 08:53:39', 1, 1),
(17, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 09:00:33', '2026-06-28 09:00:33', 1, 1),
(18, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 09:09:35', '2026-06-28 09:09:35', 1, 1),
(19, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 09:14:14', '2026-06-28 09:14:14', 1, 1),
(20, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 09:21:05', '2026-06-28 09:21:05', 1, 1),
(21, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 09:24:39', '2026-06-28 09:24:39', 1, 1),
(22, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 09:30:26', '2026-06-28 09:30:26', 1, 1),
(23, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 09:37:09', '2026-06-28 09:37:09', 1, 1),
(24, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 09:42:34', '2026-06-28 09:42:34', 1, 1),
(25, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 12:53:32', '2026-06-28 12:53:32', 1, 1),
(26, 'Login', 'User \"managerhrd\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 13:03:44', '2026-06-28 13:03:44', 2, 2),
(27, 'Login', 'User \"managerhrd\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 13:15:42', '2026-06-28 13:15:42', 2, 2),
(28, 'Login', 'User \"adminhrd\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 13:18:32', '2026-06-28 13:18:32', 3, 3),
(29, 'Login', 'User \"adminhrd\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 13:25:37', '2026-06-28 13:25:37', 3, 3),
(30, 'Tambah Setting Tunjangan', 'Base fare: Rp5.000/km, berlaku: 2026-06-29', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/tunjangan/setting', NULL, NULL, '2026-06-28 13:27:43', '2026-06-28 13:27:43', 3, 3),
(31, 'Login', 'User \"adminhrd\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 13:32:45', '2026-06-28 13:32:45', 3, 3),
(32, 'Hitung Tunjangan', 'Hitung tunjangan Juni 2026: 0 penerima, total Rp0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/tunjangan/hitung', NULL, NULL, '2026-06-28 13:33:39', '2026-06-28 13:33:39', 3, 3),
(33, 'Hitung Tunjangan', 'Hitung tunjangan Juni 2026: 0 penerima, total Rp0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/tunjangan/hitung', NULL, NULL, '2026-06-28 13:33:53', '2026-06-28 13:33:53', 3, 3),
(34, 'Hitung Tunjangan', 'Hitung tunjangan Juni 2026: 0 penerima, total Rp0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/tunjangan/hitung', NULL, NULL, '2026-06-28 13:34:07', '2026-06-28 13:34:07', 3, 3),
(35, 'Hitung Tunjangan', 'Hitung tunjangan Juni 2026: 0 penerima, total Rp0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/tunjangan/hitung', NULL, NULL, '2026-06-28 13:34:19', '2026-06-28 13:34:19', 3, 3),
(36, 'Hitung Tunjangan', 'Hitung tunjangan Juni 2026: 1 penerima, total Rp760.000', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/tunjangan/hitung', NULL, NULL, '2026-06-28 13:35:06', '2026-06-28 13:35:06', 3, 3),
(37, 'Login', 'User \"adminhrd\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 13:40:31', '2026-06-28 13:40:31', 3, 3),
(38, 'Login', 'User \"adminhrd\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 13:45:12', '2026-06-28 13:45:12', 3, 3),
(39, 'Login', 'User \"adminhrd\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 13:47:17', '2026-06-28 13:47:17', 3, 3),
(40, 'Login', 'User \"adminhrd\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 13:50:58', '2026-06-28 13:50:58', 3, 3),
(41, 'Login', 'User \"adminhrd\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 13:52:35', '2026-06-28 13:52:35', 3, 3),
(42, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 13:59:03', '2026-06-28 13:59:03', 1, 1),
(43, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 14:02:41', '2026-06-28 14:02:41', 1, 1),
(44, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 14:12:04', '2026-06-28 14:12:04', 1, 1),
(45, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 14:16:17', '2026-06-28 14:16:17', 1, 1),
(46, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 17:47:23', '2026-06-28 17:47:23', 1, 1),
(47, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 17:57:56', '2026-06-28 17:57:56', 1, 1),
(48, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 18:05:37', '2026-06-28 18:05:37', 1, 1),
(49, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 18:05:43', '2026-06-28 18:05:43', 1, 1),
(50, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 18:05:46', '2026-06-28 18:05:46', 1, 1),
(51, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 18:05:47', '2026-06-28 18:05:47', 1, 1),
(52, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 18:06:54', '2026-06-28 18:06:54', 1, 1),
(53, 'Login', 'User \"adminhrd\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 18:10:52', '2026-06-28 18:10:52', 3, 3),
(54, 'Login', 'User \"adminhrd\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 18:19:36', '2026-06-28 18:19:36', 3, 3),
(55, 'Login', 'User \"adminhrd\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 18:24:21', '2026-06-28 18:24:21', 3, 3),
(56, 'Tambah Pegawai', 'Menambahkan pegawai: Putra (NIP: 11223344)', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/pegawai', NULL, NULL, '2026-06-28 18:27:01', '2026-06-28 18:27:01', 3, 3),
(57, 'Login', 'User \"adminhrd\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 18:29:15', '2026-06-28 18:29:15', 3, 3),
(58, 'Login', 'User \"adminhrd\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 18:37:03', '2026-06-28 18:37:03', 3, 3),
(59, 'Login', 'User \"adminhrd\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 18:43:58', '2026-06-28 18:43:58', 3, 3),
(60, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 18:49:35', '2026-06-28 18:49:35', 1, 1),
(61, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 19:01:05', '2026-06-28 19:01:05', 1, 1),
(62, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 19:08:52', '2026-06-28 19:08:52', 1, 1),
(63, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 19:16:08', '2026-06-28 19:16:08', 1, 1),
(64, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 19:23:10', '2026-06-28 19:23:10', 1, 1),
(65, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 19:24:23', '2026-06-28 19:24:23', 1, 1),
(66, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 19:27:56', '2026-06-28 19:27:56', 1, 1),
(67, 'Edit Pegawai', 'Mengubah data pegawai ID: 3', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/pegawai/3', NULL, NULL, '2026-06-28 19:29:05', '2026-06-28 19:29:05', 1, 1),
(68, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 22:56:14', '2026-06-28 22:56:14', 1, 1),
(69, 'Edit Pegawai', 'Mengubah data pegawai ID: 3', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/pegawai/3', NULL, NULL, '2026-06-28 22:56:32', '2026-06-28 22:56:32', 1, 1),
(70, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 23:07:47', '2026-06-28 23:07:47', 1, 1),
(71, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 23:08:42', '2026-06-28 23:08:42', 1, 1),
(72, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 23:12:36', '2026-06-28 23:12:36', 1, 1),
(73, 'Login', 'User \"managerhrd\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 23:14:01', '2026-06-28 23:14:01', 2, 2),
(74, 'Login', 'User \"adminhrd\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 23:15:14', '2026-06-28 23:15:14', 3, 3),
(75, 'Login', 'User \"managerhrd\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 23:16:29', '2026-06-28 23:16:29', 2, 2),
(76, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 23:18:14', '2026-06-28 23:18:14', 1, 1),
(77, 'Login', 'User \"managerhrd\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 23:20:08', '2026-06-28 23:20:08', 2, 2),
(78, 'Login', 'User \"adminhrd\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 23:23:01', '2026-06-28 23:23:01', 3, 3),
(79, 'Login', 'User \"adminhrd\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 23:30:37', '2026-06-28 23:30:37', 3, 3),
(80, 'Login', 'User \"adminhrd\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-28 23:34:26', '2026-06-28 23:34:26', 3, 3),
(81, 'Tambah Pegawai', 'Menambahkan pegawai: Putri (NIP: 12345678)', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/pegawai', NULL, NULL, '2026-06-28 23:35:39', '2026-06-28 23:35:39', 3, 3),
(82, 'Tambah Pegawai', 'Menambahkan pegawai: Putri (NIP: 1122)', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/pegawai', NULL, NULL, '2026-06-28 23:36:33', '2026-06-28 23:36:33', 3, 3),
(83, 'Hapus Pegawai', 'Menghapus 1 pegawai. ID: 6', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/pegawai', NULL, NULL, '2026-06-28 23:36:41', '2026-06-28 23:36:41', 3, 3),
(84, 'Ubah Status Pegawai', 'Mengubah status 2 pegawai menjadi \"Nonaktif\". ID: 3, 4', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/pegawai/status', NULL, NULL, '2026-06-28 23:38:07', '2026-06-28 23:38:07', 3, 3),
(85, 'Hitung Tunjangan', 'Hitung tunjangan Juni 2026: 1 penerima, total Rp1.500.000', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/tunjangan/hitung', NULL, NULL, '2026-06-28 23:40:24', '2026-06-28 23:40:24', 3, 3),
(86, 'Hitung Tunjangan', 'Hitung tunjangan Juni 2026: 0 penerima, total Rp0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/tunjangan/hitung', NULL, NULL, '2026-06-28 23:40:58', '2026-06-28 23:40:58', 3, 3),
(87, 'Logout', 'User \"adminhrd\" logout.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/logout', NULL, NULL, '2026-06-28 23:54:53', '2026-06-28 23:54:53', 3, 3),
(88, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-29 08:36:11', '2026-06-29 08:36:11', 1, 1),
(89, 'Logout', 'User \"superadmin\" logout.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/logout', NULL, NULL, '2026-06-29 08:36:32', '2026-06-29 08:36:32', 1, 1),
(90, 'Login', 'User \"managerhrd\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-29 08:36:59', '2026-06-29 08:36:59', 2, 2),
(91, 'Login', 'User \"managerhrd\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-29 08:44:25', '2026-06-29 08:44:25', 2, 2),
(92, 'Logout', 'User \"managerhrd\" logout.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/logout', NULL, NULL, '2026-06-29 08:44:47', '2026-06-29 08:44:47', 2, 2),
(93, 'Login', 'User \"adminhrd\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-29 08:45:05', '2026-06-29 08:45:05', 3, 3),
(94, 'Logout', 'User \"adminhrd\" logout.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/logout', NULL, NULL, '2026-06-29 08:45:35', '2026-06-29 08:45:35', 3, 3),
(95, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-29 08:51:17', '2026-06-29 08:51:17', 1, 1),
(96, 'Logout', 'User \"superadmin\" logout.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/logout', NULL, NULL, '2026-06-29 08:54:16', '2026-06-29 08:54:16', 1, 1),
(97, 'Login', 'User \"managerhrd\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-29 08:54:54', '2026-06-29 08:54:54', 2, 2),
(98, 'Logout', 'User \"managerhrd\" logout.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/logout', NULL, NULL, '2026-06-29 08:55:07', '2026-06-29 08:55:07', 2, 2),
(99, 'Login', 'User \"adminhrd\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-29 08:55:29', '2026-06-29 08:55:29', 3, 3),
(100, 'Logout', 'User \"adminhrd\" logout.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/logout', NULL, NULL, '2026-06-29 08:55:59', '2026-06-29 08:55:59', 3, 3),
(101, 'Login', 'User \"managerhrd\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-29 08:56:31', '2026-06-29 08:56:31', 2, 2),
(102, 'Logout', 'User \"managerhrd\" logout.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/logout', NULL, NULL, '2026-06-29 08:58:10', '2026-06-29 08:58:10', 2, 2),
(103, 'Login', 'User \"adminhrd\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-29 08:58:41', '2026-06-29 08:58:41', 3, 3),
(104, 'Hapus Pegawai', 'Menghapus 1 pegawai. ID: 3', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/pegawai', NULL, NULL, '2026-06-29 08:59:31', '2026-06-29 08:59:31', 3, 3),
(105, 'Tambah Pegawai', 'Menambahkan pegawai: Putri (NIP: 11222)', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/pegawai', NULL, NULL, '2026-06-29 09:00:15', '2026-06-29 09:00:15', 3, 3),
(106, 'Logout', 'User \"adminhrd\" logout.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/logout', NULL, NULL, '2026-06-29 09:01:09', '2026-06-29 09:01:09', 3, 3),
(107, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-29 09:01:31', '2026-06-29 09:01:31', 1, 1),
(108, 'Tambah User', 'Menambahkan user baru: pput01', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/user', NULL, NULL, '2026-06-29 09:04:40', '2026-06-29 09:04:40', 1, 1),
(109, 'Hapus User', 'Menghapus user ID: 4', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/user/4', NULL, NULL, '2026-06-29 09:04:51', '2026-06-29 09:04:51', 1, 1),
(110, 'Logout', 'User \"superadmin\" logout.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/logout', NULL, NULL, '2026-06-29 09:05:32', '2026-06-29 09:05:32', 1, 1),
(111, 'Login', 'User \"managerhrd\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-29 09:05:58', '2026-06-29 09:05:58', 2, 2),
(112, 'Logout', 'User \"managerhrd\" logout.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/logout', NULL, NULL, '2026-06-29 09:06:28', '2026-06-29 09:06:28', 2, 2),
(113, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '::1', '/api/auth/login', NULL, NULL, '2026-06-29 09:06:49', '2026-06-29 09:06:49', 1, 1),
(114, 'Login', 'User \"adminhrd\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/auth/login', NULL, NULL, '2026-06-29 09:26:33', '2026-06-29 09:26:33', 3, 3),
(115, 'Logout', 'User \"adminhrd\" logout.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/auth/logout', NULL, NULL, '2026-06-29 09:26:47', '2026-06-29 09:26:47', 3, 3),
(116, 'Login', 'User \"managerhrd\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/auth/login', NULL, NULL, '2026-06-29 09:27:30', '2026-06-29 09:27:30', 2, 2),
(117, 'Login', 'User \"superadmin\" berhasil login.', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '::1', '/api/auth/login', NULL, NULL, '2026-06-29 09:33:39', '2026-06-29 09:33:39', 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `master_data`
--

CREATE TABLE `master_data` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `tipe` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `master_data`
--

INSERT INTO `master_data` (`id`, `nama`, `tipe`) VALUES
(1, 'Manager', 'jabatan'),
(2, 'Staff HRD', 'jabatan'),
(3, 'Programmer', 'jabatan'),
(4, 'System Analyst', 'jabatan'),
(5, 'Akuntan', 'jabatan'),
(6, 'Marketing', 'jabatan'),
(7, 'Admin', 'jabatan'),
(8, 'Supervisor', 'jabatan'),
(9, 'HRD', 'departemen'),
(10, 'IT', 'departemen'),
(11, 'Finance', 'departemen'),
(12, 'Marketing', 'departemen'),
(13, 'Produksi', 'departemen'),
(14, 'Operasional', 'departemen');

-- --------------------------------------------------------

--
-- Table structure for table `master_wilayah`
--

CREATE TABLE `master_wilayah` (
  `id` int(11) NOT NULL,
  `kecamatan` varchar(100) DEFAULT NULL,
  `kabupaten` varchar(100) DEFAULT NULL,
  `provinsi` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pegawai`
--

CREATE TABLE `pegawai` (
  `id` int(11) NOT NULL,
  `foto_pegawai` varchar(255) DEFAULT NULL,
  `nip` varchar(30) DEFAULT NULL,
  `nama_pegawai` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `nomor_hp` varchar(20) DEFAULT NULL,
  `tempat_lahir` varchar(100) DEFAULT NULL,
  `id_kecamatan` int(11) DEFAULT NULL,
  `alamat_lengkap` text DEFAULT NULL,
  `jarak_rumah_kantor` tinyint(2) DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `jenis_kelamin` enum('L','P') DEFAULT 'L',
  `status_kawin` enum('kawin','tidak kawin') DEFAULT NULL,
  `jumlah_anak` tinyint(2) DEFAULT 0,
  `tanggal_masuk` date DEFAULT NULL,
  `status_kontrak` enum('PKWTT','PKWT','Magang') DEFAULT 'PKWT' COMMENT 'PKWTT=Tetap, PKWT=Kontrak, Magang=Peserta Magang',
  `id_jabatan` int(11) DEFAULT NULL,
  `id_departemen` int(11) DEFAULT NULL,
  `usia` int(11) DEFAULT NULL,
  `status` enum('Aktif','Nonaktif') DEFAULT 'Aktif',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pegawai`
--

INSERT INTO `pegawai` (`id`, `foto_pegawai`, `nip`, `nama_pegawai`, `email`, `nomor_hp`, `tempat_lahir`, `id_kecamatan`, `alamat_lengkap`, `jarak_rumah_kantor`, `tanggal_lahir`, `jenis_kelamin`, `status_kawin`, `jumlah_anak`, `tanggal_masuk`, `status_kontrak`, `id_jabatan`, `id_departemen`, `usia`, `status`, `created_at`, `updated_at`) VALUES
(1, NULL, '00001', 'Manager HRD', 'manager@kepegawaian.com', '+6281234567891', NULL, NULL, NULL, 10, '1990-01-01', 'L', NULL, 0, '2020-01-01', 'PKWTT', NULL, NULL, NULL, 'Aktif', '2026-06-28 06:01:37', '2026-06-28 06:01:37'),
(2, NULL, '00002', 'Admin HRD', 'admin@kepegawaian.com', '+6281234567892', NULL, NULL, NULL, 8, '1992-01-01', 'L', NULL, 0, '2021-01-01', 'PKWTT', NULL, NULL, NULL, 'Aktif', '2026-06-28 06:01:37', '2026-06-28 06:01:37'),
(4, NULL, '12345678', 'Putri', 'putri@gmail.com', '+62876543599', 'Surakarta', NULL, 'Solo', 5, '2002-03-21', 'L', 'tidak kawin', 0, '2026-06-05', 'PKWT', 5, 12, 24, 'Nonaktif', '2026-06-28 16:35:39', '2026-06-28 16:38:07'),
(7, NULL, '11222', 'Putri', 'putri22@gmail.com', '+62876543599', 'Surakarta', NULL, '', 5, '2002-03-21', 'L', 'tidak kawin', 0, '2026-06-05', 'PKWT', 7, 11, 24, 'Aktif', '2026-06-29 02:00:15', '2026-06-29 02:00:15');

-- --------------------------------------------------------

--
-- Table structure for table `pegawai_pendidikan`
--

CREATE TABLE `pegawai_pendidikan` (
  `id` int(11) NOT NULL,
  `id_pegawai` int(11) DEFAULT NULL,
  `tingkat_pendidikan` varchar(50) DEFAULT NULL,
  `nama_sekolah` varchar(255) DEFAULT NULL,
  `tahun_lulus` year(4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pegawai_pendidikan`
--

INSERT INTO `pegawai_pendidikan` (`id`, `id_pegawai`, `tingkat_pendidikan`, `nama_sekolah`, `tahun_lulus`) VALUES
(4, 4, 'S1', 'UI', NULL),
(6, 7, 'S1', 'UI', '2021');

-- --------------------------------------------------------

--
-- Table structure for table `role_permission`
--

CREATE TABLE `role_permission` (
  `id` int(11) NOT NULL,
  `id_role` smallint(6) DEFAULT NULL,
  `modul_fitur` varchar(100) DEFAULT NULL,
  `akses` tinyint(1) DEFAULT 0,
  `create` tinyint(1) DEFAULT 0,
  `read` enum('All','Own','No') DEFAULT 'No',
  `update` enum('All','Own','No') DEFAULT 'No',
  `delete` enum('All','Own','No') DEFAULT 'No'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `role_permission`
--

INSERT INTO `role_permission` (`id`, `id_role`, `modul_fitur`, `akses`, `create`, `read`, `update`, `delete`) VALUES
(1, 1, 'Login/Logout', 1, 0, 'All', 'No', 'No'),
(2, 1, 'Kelola Role', 1, 0, 'All', 'No', 'No'),
(3, 1, 'Kelola User', 1, 1, 'All', 'All', 'All'),
(4, 1, 'My Profile', 1, 0, 'Own', 'Own', 'No'),
(5, 1, 'Dashboard', 1, 0, 'All', 'No', 'No'),
(7, 1, 'Tunjangan Transport', 0, 0, 'No', 'No', 'No'),
(8, 1, 'Setting Tunjangan', 0, 0, 'No', 'No', 'No'),
(9, 1, 'Modul Log', 1, 0, 'All', 'No', 'No'),
(10, 2, 'Login/Logout', 1, 0, 'All', 'No', 'No'),
(11, 2, 'Kelola Role', 0, 0, 'No', 'No', 'No'),
(12, 2, 'Kelola User', 0, 0, 'No', 'No', 'No'),
(13, 2, 'My Profile', 1, 0, 'Own', 'Own', 'No'),
(14, 2, 'Dashboard', 1, 0, 'All', 'No', 'No'),
(15, 2, 'Modul Data Pegawai', 1, 0, 'All', 'No', 'No'),
(16, 2, 'Tunjangan Transport', 1, 0, 'Own', 'No', 'No'),
(17, 2, 'Setting Tunjangan', 0, 0, 'No', 'No', 'No'),
(18, 2, 'Modul Log', 0, 0, 'No', 'No', 'No'),
(19, 3, 'Login/Logout', 1, 0, 'All', 'No', 'No'),
(20, 3, 'Kelola Role', 0, 0, 'No', 'No', 'No'),
(21, 3, 'Kelola User', 0, 0, 'No', 'No', 'No'),
(22, 3, 'My Profile', 1, 0, 'Own', 'Own', 'No'),
(23, 3, 'Dashboard', 1, 0, 'All', 'No', 'No'),
(25, 3, 'Tunjangan Transport', 1, 0, 'Own', 'No', 'No'),
(26, 3, 'Setting Tunjangan', 1, 1, 'All', 'All', 'All'),
(27, 3, 'Modul Log', 0, 0, 'No', 'No', 'No'),
(28, 1, 'Modul Data Pegawai', 1, 1, 'All', 'All', 'All'),
(29, 3, 'Modul Data Pegawai', 1, 1, 'All', 'All', 'All');

-- --------------------------------------------------------

--
-- Table structure for table `tunjangan_setting`
--

CREATE TABLE `tunjangan_setting` (
  `id` int(11) NOT NULL,
  `base_fare` decimal(10,2) NOT NULL COMMENT 'Tarif per km dalam rupiah',
  `berlaku_mulai` date NOT NULL COMMENT 'Tanggal mulai berlaku',
  `min_km` tinyint(3) NOT NULL DEFAULT 5 COMMENT 'Jarak minimal (km) untuk dapat tunjangan',
  `max_km` tinyint(3) NOT NULL DEFAULT 25 COMMENT 'Jarak maksimal (km) yang dihitung tunjangan',
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Setting tarif tunjangan transport per km';

--
-- Dumping data for table `tunjangan_setting`
--

INSERT INTO `tunjangan_setting` (`id`, `base_fare`, `berlaku_mulai`, `min_km`, `max_km`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 5000.00, '2025-01-01', 5, 25, NULL, '2026-06-27 13:42:04', '2026-06-27 13:42:04'),
(2, 5000.00, '2026-06-29', 5, 25, 3, '2026-06-28 06:27:43', '2026-06-28 06:27:43');

-- --------------------------------------------------------

--
-- Table structure for table `tunjangan_transport`
--

CREATE TABLE `tunjangan_transport` (
  `id` int(11) NOT NULL,
  `id_pegawai` int(11) NOT NULL,
  `id_setting` int(11) NOT NULL COMMENT 'Setting tarif yang dipakai saat hitung',
  `bulan` tinyint(2) NOT NULL COMMENT '1=Januari, 2=Februari, dst.',
  `tahun` year(4) NOT NULL,
  `km` tinyint(3) NOT NULL COMMENT 'Jarak rumah-kantor pegawai (dibulatkan sesuai aturan)',
  `hari_masuk` tinyint(2) NOT NULL COMMENT 'Jumlah hari masuk kerja bulan berjalan',
  `nominal` decimal(15,2) NOT NULL DEFAULT 0.00 COMMENT 'Hasil perhitungan tunjangan = base_fare x km x hari_masuk',
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Hasil perhitungan tunjangan transport bulanan per pegawai';

--
-- Dumping data for table `tunjangan_transport`
--

INSERT INTO `tunjangan_transport` (`id`, `id_pegawai`, `id_setting`, `bulan`, `tahun`, `km`, `hari_masuk`, `nominal`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 2, 1, 6, '2026', 8, 19, 760000.00, 3, '2026-06-28 06:35:06', '2026-06-28 06:35:06'),
(2, 1, 1, 6, '2026', 10, 30, 1500000.00, 3, '2026-06-28 16:40:24', '2026-06-28 16:40:24');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `id_role` smallint(6) DEFAULT NULL,
  `id_pegawai` int(11) DEFAULT NULL,
  `username` varchar(100) DEFAULT NULL,
  `password_hash` varchar(255) DEFAULT NULL,
  `nama` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `last_session` varchar(255) DEFAULT NULL,
  `last_login` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `disabled` tinyint(4) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `id_role`, `id_pegawai`, `username`, `password_hash`, `nama`, `email`, `last_session`, `last_login`, `updated_at`, `created_at`, `disabled`) VALUES
(1, 1, NULL, 'superadmin', '$2b$12$kgmgU9gL6F2SLL5BtwDIcOlCbOS4zG1k9/97V6Q0iA4v/v8/D6EFG', 'Super Administrator', 'superadmin@kepegawaian.com', NULL, '2026-06-29 02:33:39', '2026-06-29 02:33:39', '2026-06-27 19:31:29', 0),
(2, 2, 1, 'managerhrd', '$2b$12$z7WgkHrVu/j/gi/Mrcx8V.TNvDgPAmUQCnJ6TQX2DOwvv0ICqApzy', 'Manager HRD', 'manager@kepegawaian.com', NULL, '2026-06-29 02:27:30', '2026-06-29 02:27:30', '2026-06-28 06:01:37', 0),
(3, 3, 2, 'adminhrd', '$2b$12$OSsc6KYyAw.Q5LgHK6.3Lehhd.jXbrS/r9iwzfRRj8Fb/uwo2sMHa', 'Admin HRD', 'admin@kepegawaian.com', NULL, '2026-06-29 02:26:33', '2026-06-29 02:26:33', '2026-06-28 06:01:37', 0);

-- --------------------------------------------------------

--
-- Table structure for table `user_role`
--

CREATE TABLE `user_role` (
  `id` smallint(6) NOT NULL,
  `nama_role` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_role`
--

INSERT INTO `user_role` (`id`, `nama_role`, `created_at`) VALUES
(1, 'Superadmin', '2026-06-27 13:42:04'),
(2, 'Manager HRD', '2026-06-27 13:42:04'),
(3, 'Admin HRD', '2026-06-27 13:42:04');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activities`
--
ALTER TABLE `activities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_activities_created` (`created_by`),
  ADD KEY `fk_activities_updated` (`updated_by`);

--
-- Indexes for table `master_data`
--
ALTER TABLE `master_data`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `master_wilayah`
--
ALTER TABLE `master_wilayah`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_kecamatan` (`kecamatan`);

--
-- Indexes for table `pegawai`
--
ALTER TABLE `pegawai`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nip` (`nip`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `fk_pegawai_jabatan` (`id_jabatan`),
  ADD KEY `fk_pegawai_departemen` (`id_departemen`),
  ADD KEY `fk_pegawai_kecamatan` (`id_kecamatan`);

--
-- Indexes for table `pegawai_pendidikan`
--
ALTER TABLE `pegawai_pendidikan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_pendidikan_pegawai` (`id_pegawai`);

--
-- Indexes for table `role_permission`
--
ALTER TABLE `role_permission`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_permission_role` (`id_role`);

--
-- Indexes for table `tunjangan_setting`
--
ALTER TABLE `tunjangan_setting`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_tunjset_created` (`created_by`);

--
-- Indexes for table `tunjangan_transport`
--
ALTER TABLE `tunjangan_transport`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_pegawai_bulan_tahun` (`id_pegawai`,`bulan`,`tahun`) COMMENT 'Satu pegawai hanya punya 1 record per bulan per tahun',
  ADD KEY `fk_tunjtr_setting` (`id_setting`),
  ADD KEY `fk_tunjtr_created` (`created_by`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`) USING BTREE,
  ADD UNIQUE KEY `username` (`username`) USING BTREE,
  ADD KEY `user_ibfk_1` (`id_role`),
  ADD KEY `fk_user_pegawai` (`id_pegawai`);

--
-- Indexes for table `user_role`
--
ALTER TABLE `user_role`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activities`
--
ALTER TABLE `activities`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=118;

--
-- AUTO_INCREMENT for table `master_data`
--
ALTER TABLE `master_data`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `master_wilayah`
--
ALTER TABLE `master_wilayah`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pegawai`
--
ALTER TABLE `pegawai`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `pegawai_pendidikan`
--
ALTER TABLE `pegawai_pendidikan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `role_permission`
--
ALTER TABLE `role_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `tunjangan_setting`
--
ALTER TABLE `tunjangan_setting`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tunjangan_transport`
--
ALTER TABLE `tunjangan_transport`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `user_role`
--
ALTER TABLE `user_role`
  MODIFY `id` smallint(6) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activities`
--
ALTER TABLE `activities`
  ADD CONSTRAINT `fk_activities_created` FOREIGN KEY (`created_by`) REFERENCES `user` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_activities_updated` FOREIGN KEY (`updated_by`) REFERENCES `user` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `pegawai`
--
ALTER TABLE `pegawai`
  ADD CONSTRAINT `fk_pegawai_departemen` FOREIGN KEY (`id_departemen`) REFERENCES `master_data` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pegawai_jabatan` FOREIGN KEY (`id_jabatan`) REFERENCES `master_data` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pegawai_kecamatan` FOREIGN KEY (`id_kecamatan`) REFERENCES `master_wilayah` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `pegawai_pendidikan`
--
ALTER TABLE `pegawai_pendidikan`
  ADD CONSTRAINT `fk_pendidikan_pegawai` FOREIGN KEY (`id_pegawai`) REFERENCES `pegawai` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `role_permission`
--
ALTER TABLE `role_permission`
  ADD CONSTRAINT `fk_permission_role` FOREIGN KEY (`id_role`) REFERENCES `user_role` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `tunjangan_setting`
--
ALTER TABLE `tunjangan_setting`
  ADD CONSTRAINT `fk_tunjset_created` FOREIGN KEY (`created_by`) REFERENCES `user` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `tunjangan_transport`
--
ALTER TABLE `tunjangan_transport`
  ADD CONSTRAINT `fk_tunjtr_created` FOREIGN KEY (`created_by`) REFERENCES `user` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_tunjtr_pegawai` FOREIGN KEY (`id_pegawai`) REFERENCES `pegawai` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_tunjtr_setting` FOREIGN KEY (`id_setting`) REFERENCES `tunjangan_setting` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `user`
--
ALTER TABLE `user`
  ADD CONSTRAINT `fk_user_pegawai` FOREIGN KEY (`id_pegawai`) REFERENCES `pegawai` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `user_ibfk_1` FOREIGN KEY (`id_role`) REFERENCES `user_role` (`id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
