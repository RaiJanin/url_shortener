-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 29, 2025 at 03:09 AM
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
-- Database: `url_stn`
--

-- --------------------------------------------------------

--
-- Table structure for table `url_clicks`
--

CREATE TABLE `url_clicks` (
  `id` int(11) NOT NULL,
  `url_id` int(11) NOT NULL,
  `clicked_at` datetime NOT NULL DEFAULT current_timestamp(),
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `referrer` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `url_clicks`
--

INSERT INTO `url_clicks` (`id`, `url_id`, `clicked_at`, `ip_address`, `user_agent`, `referrer`) VALUES
(3, 50, '2025-08-14 10:48:23', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Direct'),
(4, 50, '2025-08-14 10:49:30', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', 'Direct'),
(5, 50, '2025-08-14 10:52:20', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Direct'),
(6, 49, '2025-08-14 10:52:44', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Direct'),
(7, 54, '2025-08-14 11:15:48', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Direct'),
(8, 55, '2025-08-14 15:08:09', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Direct'),
(9, 55, '2025-08-16 08:48:36', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Direct'),
(10, 56, '2025-08-16 10:38:47', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Direct'),
(11, 50, '2025-08-16 10:43:25', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Direct'),
(12, 56, '2025-08-16 11:20:59', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Direct'),
(13, 52, '2025-08-18 07:59:05', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Direct'),
(14, 49, '2025-08-18 16:02:30', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Direct'),
(15, 49, '2025-08-19 14:49:37', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Direct'),
(16, 49, '2025-08-26 09:35:37', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Direct'),
(17, 66, '2025-08-26 09:36:22', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Direct'),
(18, 61, '2025-08-26 09:51:13', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Direct'),
(19, 62, '2025-08-26 12:52:49', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Direct'),
(20, 60, '2025-08-26 15:30:38', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Direct'),
(21, 67, '2025-08-26 16:21:00', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Direct'),
(22, 51, '2025-08-27 08:43:38', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Direct'),
(23, 49, '2025-08-27 10:10:03', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Direct'),
(24, 49, '2025-08-27 17:01:53', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Direct'),
(25, 50, '2025-08-27 17:02:06', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Direct'),
(28, 49, '2025-08-28 14:14:46', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Direct'),
(29, 67, '2025-08-28 14:21:13', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Direct'),
(30, 50, '2025-08-28 16:53:52', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Direct'),
(31, 67, '2025-08-28 17:58:03', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Direct');

-- --------------------------------------------------------

--
-- Table structure for table `url_codes`
--

CREATE TABLE `url_codes` (
  `id` int(11) NOT NULL,
  `url_name` varchar(100) NOT NULL,
  `long_url` varchar(255) NOT NULL,
  `short_code` varchar(10) NOT NULL,
  `clicks` int(12) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `url_codes`
--

INSERT INTO `url_codes` (`id`, `url_name`, `long_url`, `short_code`, `clicks`, `created_at`, `expires_at`) VALUES
(49, 'URL Codes Database', 'http://localhost/phpmyadmin/index.php?route=/sql&db=url_stn&table=url_codes', 'xct4p8', 7, '2025-08-14 00:44:28', NULL),
(50, 'GDrive Janino Websites', 'https://drive.google.com/drive/folders/10H5yyOLZQnsgFaLVY9cVMo7KV8e1FUpX', 'yulVJN', 6, '2025-08-14 00:45:05', NULL),
(51, 'Janino\'s Pinned Facebook Post', 'https://www.facebook.com/reel/611744281791593', 'cPqnzW', 1, '2025-08-14 00:45:43', '2025-09-08 14:16:18'),
(52, 'OCS Time Keeping', 'http://100.102.205.120:8080/hris-2023/timekeeping', 'XXH5id', 2, '2025-08-14 00:46:10', NULL),
(53, 'CompTech 2025 Food Ordering System', 'https://grp4foodwebpos.com/client/costumerpage.php', '41OpbE', 0, '2025-08-14 00:47:46', NULL),
(54, 'Sample (Youtube)', 'https://www.youtube.com/watch?v=cALy3S728CQ', 'RKymP2', 1, '2025-08-14 03:15:40', NULL),
(55, 'Adobe', 'https://new.express.adobe.com/id/urn:aaid:sc:AP:c120458d-6997-4575-8726-c8927cce4a9d?taskID=flyer&category=templates&assetCollection=urn%3Aaaid%3Asc%3AVA6C2%3Af05ef460-1717-49f7-8731-89cfa5104360&tab=templates', 'VWe7o6', 2, '2025-08-14 07:08:02', '2025-08-31 14:16:38'),
(56, 'Adobe Flow Chart Template', 'https://new.express.adobe.com/id/urn:aaid:sc:AP:c120458d-6997-4575-8726-c8927cce4a9d?taskID=flyer&category=templates&assetCollection=urn%3Aaaid%3Asc%3AVA6C2%3Af05ef460-1717-49f7-8731-89cfa5104360&tab=templates', 'rVMbHD', 2, '2025-08-16 02:35:26', '2025-08-31 14:16:50'),
(58, 'Rob Daniel - Ikaw Sana x Nandito Ako | Wish 107.5 Live Cover', 'https://www.youtube.com/watch?v=FRTvF-OR4M4&list=RDFRTvF-OR4M4&start_radio=1', '2ctCD1', 0, '2025-08-18 08:02:06', '2025-09-27 14:17:07'),
(59, 'Shamrock - Alipin (Khel Pangilinan) | Bandroom Sessions', 'https://www.youtube.com/watch?v=oguRGRv59W8&list=RDoguRGRv59W8&start_radio=1', 'Axx3Cd', 0, '2025-08-18 08:06:13', '2025-09-05 14:15:25'),
(60, 'Ako\'y Sayo at Ika\'y Akin Lamang (Khel Pangilinan) | Bandroom Sessions', 'https://www.youtube.com/watch?v=ODzAuOyMI3I&list=RDODzAuOyMI3I&start_radio=1', 'IAXEbr', 1, '2025-08-18 08:11:11', '2025-09-05 14:15:43'),
(61, 'Khel Pangilinan | BTBT Takeover Full Performance Ep 1', 'https://www.youtube.com/watch?v=nWGpdUhl4KU&list=RDnWGpdUhl4KU&start_radio=1', 'uq5OIG', 1, '2025-08-18 08:16:36', NULL),
(62, 'RAI Rookies Time Keeping', 'https://raihr.com/rairookies/timekeeping', 'nikfjS', 1, '2025-08-18 08:39:14', NULL),
(63, 'REST API w/ PHP Tutorial', 'https://www.youtube.com/watch?v=X51KOJKrofU&t=379s', 'hOpaZQ', 0, '2025-08-26 01:25:59', '2025-09-18 14:16:03'),
(64, 'Create a PHP REST API', 'https://www.youtube.com/watch?v=X51KOJKrofU&t=379s', 'xM6zs3', 0, '2025-08-26 01:29:34', NULL),
(65, 'How to Build a REST API With Laravel', 'https://www.youtube.com/watch?v=YGqCZjdgJJk&t=1s', 'RESTLV', 0, '2025-08-26 01:31:08', NULL),
(66, 'Laravel REST API Tutorial', 'https://www.youtube.com/watch?v=YGqCZjdgJJk&t=1s', 'rstLvl', 1, '2025-08-26 01:34:55', NULL),
(67, 'FA Trash Icon', 'https://fontawesome.com/icons/trash-can?f=classic&s=solid', 'L2H4Bg', 3, '2025-08-26 06:15:00', '2025-09-02 08:15:00');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `url_clicks`
--
ALTER TABLE `url_clicks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `url_id` (`url_id`);

--
-- Indexes for table `url_codes`
--
ALTER TABLE `url_codes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `short_irl` (`short_code`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `url_clicks`
--
ALTER TABLE `url_clicks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `url_codes`
--
ALTER TABLE `url_codes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=69;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `url_clicks`
--
ALTER TABLE `url_clicks`
  ADD CONSTRAINT `url_clicks_ibfk_1` FOREIGN KEY (`url_id`) REFERENCES `url_codes` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
