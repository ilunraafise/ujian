-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 01, 2025 at 09:21 AM
-- Server version: 10.4.24-MariaDB
-- PHP Version: 8.1.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ujian`
--

-- --------------------------------------------------------

--
-- Table structure for table `attendances`
--

CREATE TABLE `attendances` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, '6', '6', NULL, '2025-04-30 23:50:28', '2025-04-30 23:50:28'),
(2, '5', '5', NULL, '2025-04-30 23:50:28', '2025-04-30 23:50:28'),
(3, '4', '4', NULL, '2025-04-30 23:50:28', '2025-04-30 23:50:28'),
(4, '3', '3', NULL, NULL, NULL),
(5, '2', '2', NULL, NULL, NULL),
(6, '1', '1', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `courses`
--

CREATE TABLE `courses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `teacher_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `courses`
--

INSERT INTO `courses` (`id`, `name`, `slug`, `category_id`, `deleted_at`, `created_at`, `updated_at`, `teacher_id`) VALUES
(39, 'Testing Fitur', 'testing-fitur', 1, '2025-07-29 16:19:32', '2025-07-12 06:19:04', '2025-07-29 16:19:32', NULL),
(40, 'APA', 'apa', 4, '2025-07-29 16:19:27', '2025-07-17 04:00:02', '2025-07-29 16:19:27', NULL),
(41, 'IPA', 'ipa', 2, NULL, '2025-07-22 01:38:24', '2025-07-29 16:19:18', NULL),
(42, 'Matematika', 'matematika', 1, NULL, '2025-07-22 02:31:59', '2025-07-29 16:17:56', NULL),
(43, 'Bahasa Indonesia', 'bahasa-indonesia', 1, NULL, '2025-07-28 19:17:02', '2025-07-29 16:15:47', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `course_answers`
--

CREATE TABLE `course_answers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `answer` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_correct` tinyint(1) NOT NULL,
  `course_question_id` bigint(20) UNSIGNED NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `course_answers`
--

INSERT INTO `course_answers` (`id`, `answer`, `is_correct`, `course_question_id`, `deleted_at`, `created_at`, `updated_at`) VALUES
(405, 'Soekarno', 1, 103, NULL, '2025-07-12 06:19:46', '2025-07-12 06:19:46'),
(406, 'Habibie', 0, 103, NULL, '2025-07-12 06:19:46', '2025-07-12 06:19:46'),
(407, 'Jokowi', 0, 103, NULL, '2025-07-12 06:19:46', '2025-07-12 06:19:46'),
(408, 'SBY', 0, 103, NULL, '2025-07-12 06:19:46', '2025-07-12 06:19:46'),
(409, '15 Agustus 1945', 0, 104, NULL, '2025-07-12 06:19:46', '2025-07-12 06:19:46'),
(410, '17 Agustus 1945', 1, 104, NULL, '2025-07-12 06:19:46', '2025-07-12 06:19:46'),
(411, '20 Agustus 1945', 0, 104, NULL, '2025-07-12 06:19:46', '2025-07-12 06:19:46'),
(412, '22 Agustus 1945', 0, 104, NULL, '2025-07-12 06:19:46', '2025-07-12 06:19:46'),
(413, 'Jawa Tengah', 0, 105, NULL, '2025-07-12 06:19:46', '2025-07-12 06:19:46'),
(414, 'Jawa Barat', 1, 105, NULL, '2025-07-12 06:19:46', '2025-07-12 06:19:46'),
(415, 'Jawa Timur', 0, 105, NULL, '2025-07-12 06:19:46', '2025-07-12 06:19:46'),
(416, 'Kalimantan', 0, 105, NULL, '2025-07-12 06:19:46', '2025-07-12 06:19:46'),
(417, 'Soekarno', 1, 106, NULL, '2025-07-22 01:38:35', '2025-07-22 01:38:35'),
(418, 'Habibie', 0, 106, NULL, '2025-07-22 01:38:35', '2025-07-22 01:38:35'),
(419, 'Jokowi', 0, 106, NULL, '2025-07-22 01:38:35', '2025-07-22 01:38:35'),
(420, 'SBY', 0, 106, NULL, '2025-07-22 01:38:35', '2025-07-22 01:38:35'),
(421, '15 Agustus 1945', 0, 107, NULL, '2025-07-22 01:38:35', '2025-07-22 01:38:35'),
(422, '17 Agustus 1945', 1, 107, NULL, '2025-07-22 01:38:35', '2025-07-22 01:38:35'),
(423, '20 Agustus 1945', 0, 107, NULL, '2025-07-22 01:38:35', '2025-07-22 01:38:35'),
(424, '22 Agustus 1945', 0, 107, NULL, '2025-07-22 01:38:35', '2025-07-22 01:38:35'),
(425, 'Jawa Tengah', 0, 108, NULL, '2025-07-22 01:38:35', '2025-07-22 01:38:35'),
(426, 'Jawa Barat', 1, 108, NULL, '2025-07-22 01:38:35', '2025-07-22 01:38:35'),
(427, 'Jawa Timur', 0, 108, NULL, '2025-07-22 01:38:35', '2025-07-22 01:38:35'),
(428, 'Kalimantan', 0, 108, NULL, '2025-07-22 01:38:35', '2025-07-22 01:38:35'),
(429, 'Soekarno', 1, 109, NULL, '2025-07-22 02:32:16', '2025-07-22 02:32:16'),
(430, 'Habibie', 0, 109, NULL, '2025-07-22 02:32:16', '2025-07-22 02:32:16'),
(431, 'Jokowi', 0, 109, NULL, '2025-07-22 02:32:16', '2025-07-22 02:32:16'),
(432, 'SBY', 0, 109, NULL, '2025-07-22 02:32:16', '2025-07-22 02:32:16'),
(433, '15 Agustus 1945', 0, 110, NULL, '2025-07-22 02:32:16', '2025-07-22 02:32:16'),
(434, '17 Agustus 1945', 1, 110, NULL, '2025-07-22 02:32:16', '2025-07-22 02:32:16'),
(435, '20 Agustus 1945', 0, 110, NULL, '2025-07-22 02:32:16', '2025-07-22 02:32:16'),
(436, '22 Agustus 1945', 0, 110, NULL, '2025-07-22 02:32:16', '2025-07-22 02:32:16'),
(437, 'Jawa Tengah', 0, 111, NULL, '2025-07-22 02:32:16', '2025-07-22 02:32:16'),
(438, 'Jawa Barat', 1, 111, NULL, '2025-07-22 02:32:16', '2025-07-22 02:32:16'),
(439, 'Jawa Timur', 0, 111, NULL, '2025-07-22 02:32:16', '2025-07-22 02:32:16'),
(440, 'Kalimantan', 0, 111, NULL, '2025-07-22 02:32:16', '2025-07-22 02:32:16'),
(441, 'Soekarno', 1, 112, NULL, '2025-07-28 19:17:41', '2025-07-28 19:17:41'),
(442, 'Habibie', 0, 112, NULL, '2025-07-28 19:17:41', '2025-07-28 19:17:41'),
(443, 'Jokowi', 0, 112, NULL, '2025-07-28 19:17:41', '2025-07-28 19:17:41'),
(444, 'SBY', 0, 112, NULL, '2025-07-28 19:17:41', '2025-07-28 19:17:41'),
(445, '15 Agustus 1945', 0, 113, NULL, '2025-07-28 19:17:41', '2025-07-28 19:17:41'),
(446, '17 Agustus 1945', 1, 113, NULL, '2025-07-28 19:17:41', '2025-07-28 19:17:41'),
(447, '20 Agustus 1945', 0, 113, NULL, '2025-07-28 19:17:41', '2025-07-28 19:17:41'),
(448, '22 Agustus 1945', 0, 113, NULL, '2025-07-28 19:17:41', '2025-07-28 19:17:41'),
(449, 'Jawa Tengah', 0, 114, NULL, '2025-07-28 19:17:41', '2025-07-28 19:17:41'),
(450, 'Jawa Barat', 1, 114, NULL, '2025-07-28 19:17:41', '2025-07-28 19:17:41'),
(451, 'Jawa Timur', 0, 114, NULL, '2025-07-28 19:17:41', '2025-07-28 19:17:41'),
(452, 'Kalimantan', 0, 114, NULL, '2025-07-28 19:17:41', '2025-07-28 19:17:41'),
(453, 'Soekarno', 1, 115, NULL, '2025-07-29 16:15:12', '2025-07-29 16:15:12'),
(454, 'Habibie', 0, 115, NULL, '2025-07-29 16:15:12', '2025-07-29 16:15:12'),
(455, 'Jokowi', 0, 115, NULL, '2025-07-29 16:15:12', '2025-07-29 16:15:12'),
(456, 'SBY', 0, 115, NULL, '2025-07-29 16:15:12', '2025-07-29 16:15:12'),
(457, '15 Agustus 1945', 0, 116, NULL, '2025-07-29 16:15:12', '2025-07-29 16:15:12'),
(458, '17 Agustus 1945', 1, 116, NULL, '2025-07-29 16:15:12', '2025-07-29 16:15:12'),
(459, '20 Agustus 1945', 0, 116, NULL, '2025-07-29 16:15:12', '2025-07-29 16:15:12'),
(460, '22 Agustus 1945', 0, 116, NULL, '2025-07-29 16:15:12', '2025-07-29 16:15:12'),
(461, 'Jawa Tengah', 0, 117, NULL, '2025-07-29 16:15:12', '2025-07-29 16:15:12'),
(462, 'Jawa Barat', 1, 117, NULL, '2025-07-29 16:15:12', '2025-07-29 16:15:12'),
(463, 'Jawa Timur', 0, 117, NULL, '2025-07-29 16:15:12', '2025-07-29 16:15:12'),
(464, 'Kalimantan', 0, 117, NULL, '2025-07-29 16:15:12', '2025-07-29 16:15:12'),
(465, 'Lurus hati', 1, 118, NULL, '2025-07-29 16:15:12', '2025-07-29 16:15:12'),
(466, 'Rendah hati', 0, 118, NULL, '2025-07-29 16:15:12', '2025-07-29 16:15:12'),
(467, 'lapang dada', 0, 118, NULL, '2025-07-29 16:15:12', '2025-07-29 16:15:12'),
(468, 'berjiwa besar', 0, 118, NULL, '2025-07-29 16:15:12', '2025-07-29 16:15:12'),
(469, 'pedendam', 0, 119, NULL, '2025-07-29 16:15:12', '2025-07-29 16:15:12'),
(470, 'penyendam', 0, 119, NULL, '2025-07-29 16:15:12', '2025-07-29 16:15:12'),
(471, 'pemdendam', 0, 119, NULL, '2025-07-29 16:15:12', '2025-07-29 16:15:12'),
(472, 'pendendam', 1, 119, NULL, '2025-07-29 16:15:12', '2025-07-29 16:15:12');

-- --------------------------------------------------------

--
-- Table structure for table `course_questions`
--

CREATE TABLE `course_questions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `question` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `course_questions`
--

INSERT INTO `course_questions` (`id`, `question`, `course_id`, `deleted_at`, `created_at`, `updated_at`, `image`) VALUES
(103, 'Siapakah presiden pertama Indonesia', 39, NULL, '2025-07-12 06:19:46', '2025-07-12 06:19:46', NULL),
(104, 'pada tanggal berapa indonesia merdeka', 39, NULL, '2025-07-12 06:19:46', '2025-07-12 06:19:46', NULL),
(105, 'Bandung berada di proivinsi mana?', 39, NULL, '2025-07-12 06:19:46', '2025-07-12 06:19:46', NULL),
(106, 'Siapakah presiden pertama Indonesia', 41, NULL, '2025-07-22 01:38:35', '2025-07-22 01:38:35', NULL),
(107, 'pada tanggal berapa indonesia merdeka', 41, NULL, '2025-07-22 01:38:35', '2025-07-22 01:38:35', NULL),
(108, 'Bandung berada di proivinsi mana?', 41, NULL, '2025-07-22 01:38:35', '2025-07-22 01:38:35', NULL),
(109, 'Siapakah presiden pertama Indonesia', 42, NULL, '2025-07-22 02:32:16', '2025-07-22 02:32:16', NULL),
(110, 'pada tanggal berapa indonesia merdeka', 42, NULL, '2025-07-22 02:32:16', '2025-07-22 02:32:16', NULL),
(111, 'Bandung berada di proivinsi mana?', 42, NULL, '2025-07-22 02:32:16', '2025-07-22 02:32:16', NULL),
(112, 'Siapakah presiden pertama Indonesia', 43, '2025-07-29 16:14:49', '2025-07-28 19:17:41', '2025-07-29 16:14:49', NULL),
(113, 'pada tanggal berapa indonesia merdeka', 43, '2025-07-29 16:14:44', '2025-07-28 19:17:41', '2025-07-29 16:14:44', NULL),
(114, 'Bandung berada di proivinsi mana?', 43, '2025-07-29 16:14:40', '2025-07-28 19:17:41', '2025-07-29 16:14:40', NULL),
(115, 'Siapakah presiden pertama Indonesia', 43, NULL, '2025-07-29 16:15:12', '2025-07-29 16:15:12', NULL),
(116, 'pada tanggal berapa indonesia merdeka', 43, NULL, '2025-07-29 16:15:12', '2025-07-29 16:15:12', NULL),
(117, 'Bandung berada di proivinsi mana?', 43, NULL, '2025-07-29 16:15:12', '2025-07-29 16:15:12', NULL),
(118, 'Miska ada seorang siswa kelas 5 dasar. Dia dikenal sebagai siswi yang jujur, sehingga banyak orang yang menyukai kepribadiannya tersebut. Kata jujur pada kalimat di atas memiliki makna?..,', 43, NULL, '2025-07-29 16:15:12', '2025-07-29 16:15:12', NULL),
(119, 'Kata \"dendam\" jika diberikan imbuhan pe-akan menjadi kata…', 43, NULL, '2025-07-29 16:15:12', '2025-07-29 16:15:12', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `course_students`
--

CREATE TABLE `course_students` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `course_students`
--

INSERT INTO `course_students` (`id`, `user_id`, `course_id`, `deleted_at`, `created_at`, `updated_at`) VALUES
(162, 31, 39, NULL, NULL, NULL),
(163, 32, 39, NULL, NULL, NULL),
(164, 33, 39, NULL, NULL, NULL),
(165, 34, 39, NULL, NULL, NULL),
(166, 35, 39, NULL, NULL, NULL),
(167, 36, 39, NULL, NULL, NULL),
(168, 37, 39, NULL, NULL, NULL),
(169, 38, 39, NULL, NULL, NULL),
(170, 39, 39, NULL, NULL, NULL),
(171, 40, 39, NULL, NULL, NULL),
(172, 41, 39, NULL, NULL, NULL),
(173, 42, 39, NULL, NULL, NULL),
(174, 43, 39, NULL, NULL, NULL),
(175, 44, 39, NULL, NULL, NULL),
(176, 45, 39, NULL, NULL, NULL),
(177, 46, 39, NULL, NULL, NULL),
(178, 47, 39, NULL, NULL, NULL),
(179, 48, 39, NULL, NULL, NULL),
(180, 49, 39, NULL, NULL, NULL),
(181, 50, 39, NULL, NULL, NULL),
(182, 51, 39, NULL, NULL, NULL),
(183, 31, 41, NULL, NULL, NULL),
(184, 32, 41, NULL, NULL, NULL),
(185, 33, 41, NULL, NULL, NULL),
(186, 34, 41, NULL, NULL, NULL),
(187, 35, 41, NULL, NULL, NULL),
(188, 36, 41, NULL, NULL, NULL),
(189, 37, 41, NULL, NULL, NULL),
(190, 38, 41, NULL, NULL, NULL),
(191, 39, 41, NULL, NULL, NULL),
(192, 40, 41, NULL, NULL, NULL),
(193, 41, 41, NULL, NULL, NULL),
(194, 42, 41, NULL, NULL, NULL),
(195, 43, 41, NULL, NULL, NULL),
(196, 44, 41, NULL, NULL, NULL),
(197, 45, 41, NULL, NULL, NULL),
(198, 46, 41, NULL, NULL, NULL),
(199, 47, 41, NULL, NULL, NULL),
(200, 48, 41, NULL, NULL, NULL),
(201, 49, 41, NULL, NULL, NULL),
(202, 50, 41, NULL, NULL, NULL),
(203, 51, 41, NULL, NULL, NULL),
(204, 31, 42, NULL, NULL, NULL),
(205, 32, 42, NULL, NULL, NULL),
(206, 33, 42, NULL, NULL, NULL),
(207, 34, 42, NULL, NULL, NULL),
(208, 35, 42, NULL, NULL, NULL),
(209, 36, 42, NULL, NULL, NULL),
(210, 37, 42, NULL, NULL, NULL),
(211, 38, 42, NULL, NULL, NULL),
(212, 39, 42, NULL, NULL, NULL),
(213, 40, 42, NULL, NULL, NULL),
(214, 41, 42, NULL, NULL, NULL),
(215, 42, 42, NULL, NULL, NULL),
(216, 43, 42, NULL, NULL, NULL),
(217, 44, 42, NULL, NULL, NULL),
(218, 45, 42, NULL, NULL, NULL),
(219, 46, 42, NULL, NULL, NULL),
(220, 47, 42, NULL, NULL, NULL),
(221, 48, 42, NULL, NULL, NULL),
(222, 49, 42, NULL, NULL, NULL),
(223, 50, 42, NULL, NULL, NULL),
(224, 51, 42, NULL, NULL, NULL),
(225, 31, 43, NULL, NULL, NULL),
(226, 32, 43, NULL, NULL, NULL),
(227, 33, 43, NULL, NULL, NULL),
(228, 34, 43, NULL, NULL, NULL),
(229, 35, 43, NULL, NULL, NULL),
(230, 36, 43, NULL, NULL, NULL),
(231, 37, 43, NULL, NULL, NULL),
(232, 38, 43, NULL, NULL, NULL),
(233, 39, 43, NULL, NULL, NULL),
(234, 40, 43, NULL, NULL, NULL),
(235, 41, 43, NULL, NULL, NULL),
(236, 42, 43, NULL, NULL, NULL),
(237, 43, 43, NULL, NULL, NULL),
(238, 44, 43, NULL, NULL, NULL),
(239, 45, 43, NULL, NULL, NULL),
(240, 46, 43, NULL, NULL, NULL),
(241, 47, 43, NULL, NULL, NULL),
(242, 48, 43, NULL, NULL, NULL),
(243, 49, 43, NULL, NULL, NULL),
(244, 50, 43, NULL, NULL, NULL),
(245, 51, 43, NULL, NULL, NULL),
(246, 54, 43, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `exam_sessions`
--

CREATE TABLE `exam_sessions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `question_order` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`question_order`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2025_02_15_044022_create_permission_tables', 1),
(6, '2025_02_17_133937_create_categories_table', 1),
(7, '2025_02_17_134158_create_courses_table', 1),
(8, '2025_02_17_134235_create_course_students_table', 1),
(9, '2025_02_17_134318_create_course_questions_table', 1),
(10, '2025_02_17_134345_create_course_answers_table', 1),
(11, '2025_02_17_134418_create_student_answers_table', 1),
(12, '2025_05_03_055527_remove_cover_from_courses', 2),
(13, '2025_05_04_024820_add_image_to_course_questions', 3),
(21, '2025_05_22_111149_add_started_at_to_course_students_table', 4),
(22, '2025_05_22_115456_create_course_student_table', 5),
(23, '2025_05_23_034448_alter_question_column_in_course_questions_table', 6),
(24, '2025_05_31_080847_create_attendances_table', 7),
(25, '2025_06_29_100229_add_answer_id_to_student_answers_table', 7),
(26, '2025_07_06_090900_create_exam_sessions_table', 8);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(2, 'App\\Models\\User', 2),
(2, 'App\\Models\\User', 3),
(2, 'App\\Models\\User', 4),
(2, 'App\\Models\\User', 5),
(2, 'App\\Models\\User', 6),
(2, 'App\\Models\\User', 7),
(2, 'App\\Models\\User', 8),
(2, 'App\\Models\\User', 9),
(2, 'App\\Models\\User', 10),
(2, 'App\\Models\\User', 11),
(2, 'App\\Models\\User', 12),
(2, 'App\\Models\\User', 13),
(2, 'App\\Models\\User', 14),
(2, 'App\\Models\\User', 15),
(2, 'App\\Models\\User', 16),
(2, 'App\\Models\\User', 17),
(2, 'App\\Models\\User', 18),
(2, 'App\\Models\\User', 19),
(2, 'App\\Models\\User', 20),
(2, 'App\\Models\\User', 21),
(2, 'App\\Models\\User', 22),
(2, 'App\\Models\\User', 23),
(2, 'App\\Models\\User', 24),
(2, 'App\\Models\\User', 25),
(2, 'App\\Models\\User', 26),
(2, 'App\\Models\\User', 27),
(2, 'App\\Models\\User', 28),
(2, 'App\\Models\\User', 29),
(2, 'App\\Models\\User', 30),
(2, 'App\\Models\\User', 31),
(2, 'App\\Models\\User', 32),
(2, 'App\\Models\\User', 33),
(2, 'App\\Models\\User', 34),
(2, 'App\\Models\\User', 35),
(2, 'App\\Models\\User', 36),
(2, 'App\\Models\\User', 37),
(2, 'App\\Models\\User', 38),
(2, 'App\\Models\\User', 39),
(2, 'App\\Models\\User', 40),
(2, 'App\\Models\\User', 41),
(2, 'App\\Models\\User', 42),
(2, 'App\\Models\\User', 43),
(2, 'App\\Models\\User', 44),
(2, 'App\\Models\\User', 45),
(2, 'App\\Models\\User', 46),
(2, 'App\\Models\\User', 47),
(2, 'App\\Models\\User', 48),
(2, 'App\\Models\\User', 49),
(2, 'App\\Models\\User', 50),
(2, 'App\\Models\\User', 51),
(2, 'App\\Models\\User', 52),
(2, 'App\\Models\\User', 53),
(2, 'App\\Models\\User', 54);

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
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'view courses', 'web', '2025-04-30 23:50:28', '2025-04-30 23:50:28'),
(2, 'create courses', 'web', '2025-04-30 23:50:28', '2025-04-30 23:50:28'),
(3, 'edit courses', 'web', '2025-04-30 23:50:28', '2025-04-30 23:50:28'),
(4, 'delete courses', 'web', '2025-04-30 23:50:28', '2025-04-30 23:50:28');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'teacher', 'web', '2025-04-30 23:50:28', '2025-04-30 23:50:28'),
(2, 'student', 'web', '2025-04-30 23:50:28', '2025-04-30 23:50:28');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 1),
(1, 2),
(2, 1),
(3, 1),
(4, 1);

-- --------------------------------------------------------

--
-- Table structure for table `student_answers`
--

CREATE TABLE `student_answers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `answer` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `course_question_id` bigint(20) UNSIGNED NOT NULL,
  `answer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `student_answers`
--

INSERT INTO `student_answers` (`id`, `answer`, `user_id`, `course_question_id`, `answer_id`, `deleted_at`, `created_at`, `updated_at`) VALUES
(147, 'correct', 51, 106, 417, NULL, '2025-07-22 01:40:25', '2025-07-22 01:40:25'),
(148, 'wrong', 51, 107, 421, NULL, '2025-07-22 01:40:45', '2025-07-22 01:40:45'),
(149, 'wrong', 51, 108, NULL, NULL, '2025-07-22 01:41:32', '2025-07-22 01:41:32'),
(150, 'correct', 51, 103, 405, NULL, '2025-07-22 02:29:09', '2025-07-22 02:29:09'),
(151, 'correct', 51, 104, 410, NULL, '2025-07-22 02:29:15', '2025-07-22 02:29:15'),
(152, 'wrong', 51, 105, NULL, NULL, '2025-07-22 02:29:54', '2025-07-22 02:29:54'),
(153, 'wrong', 31, 109, 430, NULL, '2025-07-26 06:23:28', '2025-07-26 06:23:28'),
(154, 'wrong', 32, 109, 432, NULL, '2025-07-26 06:23:36', '2025-07-26 06:23:36'),
(155, 'correct', 32, 110, 434, NULL, '2025-07-26 06:23:44', '2025-07-26 06:23:44'),
(156, 'wrong', 32, 111, 440, NULL, '2025-07-26 06:23:51', '2025-07-26 06:23:51'),
(157, 'wrong', 31, 110, 435, NULL, '2025-07-26 06:24:19', '2025-07-26 06:24:19'),
(158, 'correct', 31, 111, 438, NULL, '2025-07-26 06:24:23', '2025-07-26 06:24:23'),
(159, 'correct', 32, 106, 417, NULL, '2025-07-26 06:59:23', '2025-07-26 06:59:23'),
(160, 'wrong', 32, 107, NULL, NULL, '2025-07-26 07:00:20', '2025-07-26 07:00:20'),
(161, 'wrong', 32, 108, NULL, NULL, '2025-07-26 07:01:27', '2025-07-26 07:01:27'),
(162, 'correct', 32, 103, 405, NULL, '2025-07-26 07:04:45', '2025-07-26 07:04:45'),
(163, 'correct', 32, 104, 410, NULL, '2025-07-26 07:27:08', '2025-07-26 07:27:08'),
(164, 'wrong', 32, 105, NULL, NULL, '2025-07-26 07:28:09', '2025-07-26 07:28:09'),
(165, 'correct', 54, 112, 441, NULL, '2025-07-28 19:26:55', '2025-07-28 19:26:55'),
(166, 'correct', 54, 113, 446, NULL, '2025-07-28 19:27:09', '2025-07-28 19:27:09'),
(167, 'correct', 54, 114, 450, NULL, '2025-07-28 19:27:19', '2025-07-28 19:27:19'),
(168, 'correct', 54, 115, 453, NULL, '2025-07-29 16:16:36', '2025-07-29 16:16:36'),
(169, 'correct', 54, 116, 458, NULL, '2025-07-29 16:16:50', '2025-07-29 16:16:50'),
(170, 'correct', 54, 117, 462, NULL, '2025-07-29 16:16:57', '2025-07-29 16:16:57'),
(171, 'correct', 54, 118, 465, NULL, '2025-07-29 16:17:08', '2025-07-29 16:17:08'),
(172, 'correct', 54, 119, 472, NULL, '2025-07-29 16:17:15', '2025-07-29 16:17:15');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `class` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `class`) VALUES
(1, 'guru', 'guru@gmail.com', NULL, '$2y$10$h.w9g/s9A6JmLdfKjYZRLea15W3QIgipffXrJFJs3CR/uXZOjIDuy', NULL, '2025-04-30 23:50:28', '2025-07-09 23:55:19', NULL),
(30, 'siswa kelas 6', 'siswa6@cobaan.com', NULL, '$2y$10$yxpvPRrTml.Q7.AQaXIzSeIM81I9SbVkUJtkHON0fvZw73osbCR3C', NULL, '2025-07-12 05:41:29', '2025-07-12 05:41:29', 6),
(31, 'RISKI ALVINO', 'riski@kelas6.siswa', NULL, '$2y$10$FPqR7fotDuFzK1LiMAFSBeOg.lcpmDWCtglRRkIozRCLjnoYjhINa', NULL, '2025-07-12 06:02:59', '2025-07-12 06:02:59', 6),
(32, 'RIZKI APRIANA', 'rizki@kelas6.siswa', NULL, '$2y$10$iR4spad/ZusEPh7JVgFjaOpZ/fRxbw/wLrQjZqw9tylEstAY3AVKC', NULL, '2025-07-12 06:03:57', '2025-07-12 06:03:57', 6),
(33, 'MIZANUL AQLI IBNIL BAHRI', 'mizanul@kelas6.siswa', NULL, '$2y$10$7Ly3VpnsjTgBBv6QgrblJOaWhxWfo8Vh0d65N10Al69l3z8P9ClYe', NULL, '2025-07-12 06:04:26', '2025-07-12 06:04:26', 6),
(34, 'M.FAHMI AL-FARIZ', 'm.fahmi@kelas6.siswa', NULL, '$2y$10$2x6w7apBbDW/MVQ7RXqqFu4GTSA7Xjs7Gi8ex6za5fje4KWNuQ8G2', NULL, '2025-07-12 06:05:00', '2025-07-12 06:05:00', 6),
(35, 'M.PATAN SUGIONO', 'm.patan@kelas6.siswa', NULL, '$2y$10$X8RLye5E3zxHW2k1qzCire8UleiHLtBMabQ/OusPj19iMTfiI.jyO', NULL, '2025-07-12 06:05:30', '2025-07-12 06:05:30', 6),
(36, 'ANISA NUR RAIHANA', 'anisa@kelas6.siswa', NULL, '$2y$10$ZZL15B5y7CGogZfX8xpS6.X7HLwEYbOWOWhghJr0S/fO1bMOKEfu.', NULL, '2025-07-12 06:05:59', '2025-07-12 06:05:59', 6),
(37, 'AGIN BACHTIAR SAPUTRA', 'agin@kelas6.siswa', NULL, '$2y$10$DuW0OOAMlvJnnsOyLf.k.u93QEQuDJESEeDCbv1W6nPKvaTbWuuvC', NULL, '2025-07-12 06:06:29', '2025-07-12 06:06:29', 6),
(38, 'DELEN AHLANI AMUROBBI', 'delen@kelas6.siswa', NULL, '$2y$10$22ei4Q0lvbnQ8Lk2XJeh2.cXp9s0kp4OOB51LpNVrZ8xuo9W1SHLa', NULL, '2025-07-12 06:07:00', '2025-07-12 06:07:00', 6),
(39, 'AERLYN BELLVANIA CINTAKIRANA', 'aerlyn@kelas6.siswa', NULL, '$2y$10$4UJ5722y1kDdDyA/PA90nOLhJiIACnM6.B..0zkF5tFbB.d60Au2m', NULL, '2025-07-12 06:07:39', '2025-07-12 06:07:39', 6),
(40, 'SABRINA ALIYA AZ ZAHRA', 'sabrina@kelas6.siswa', NULL, '$2y$10$f.WCAh28G4UfybTonk/bjO8xHVzJqwdRDQqnmQjHnhBdKuyEf7OIC', NULL, '2025-07-12 06:08:10', '2025-07-12 06:08:10', 6),
(41, 'YANI ANDRIYANI', 'yani@kelas6.siswa', NULL, '$2y$10$q5R95fdHgUBuiTcF1VY/pu5BKPqnIGleNIKnH3dfChYwwd8sl.YK.', NULL, '2025-07-12 06:08:40', '2025-07-12 06:08:40', 6),
(42, 'LAIL\'A HANA PUTRI', 'lail\'a@kelas6.siswa', NULL, '$2y$10$8i1aOUDU/9dHW7crv8mFT.5/U0opklEN8CojzeRvbXEUtu0DolE1K', NULL, '2025-07-12 06:09:09', '2025-07-12 06:09:09', 6),
(43, 'ANIF MUFLIH ADIDA', 'anif@kelas6.siswa', NULL, '$2y$10$0QxnmKTxrJs1PSQStfb2Seb36m7oA6umtJAKtd6XycF5caow5A4Aq', NULL, '2025-07-12 06:09:36', '2025-07-12 06:09:36', 6),
(44, 'FANNY AGUSTINA', 'fanny@kelas6.siswa', NULL, '$2y$10$iK/oOw7uePzBvBbDW0IEpuEbyskeR5AkKE6RrqUeZpAHWhzeNap8i', NULL, '2025-07-12 06:10:04', '2025-07-12 06:10:04', 6),
(45, 'AKMAL KHAIRISYAFA SURYANA', 'akmal@kelas6.siswa', NULL, '$2y$10$4Z65pJ6sCfQwdje59OSrnuBDjM2Fx3w1BtXhHcW5nIGax9rskYkye', NULL, '2025-07-12 06:10:33', '2025-07-12 06:10:33', 6),
(46, 'RAFAEL BILAL PRATAMA', 'rafael@kelas6.siswa', NULL, '$2y$10$oKdAXsZw8LU3z8bECKebfuWzkfgsI6ghLk6ExouCohPGXAcm/.hAy', NULL, '2025-07-12 06:11:12', '2025-07-12 06:11:12', 6),
(47, 'CAHYA SENJA BAETI PRATAMA', 'cahya@kelas6.siswa', NULL, '$2y$10$4GndPWOyeqN51E1LO8sPdOIZ69P6y7eVFpGoVljwMsejC3NK31QNG', NULL, '2025-07-12 06:11:38', '2025-07-12 06:11:38', 6),
(48, 'KRISTINA', 'kristina@kelas6.siswa', NULL, '$2y$10$AFqcu7y2yXAcCQ4REogzneJmNloxTNrkBAFvCh6bBYbSeRVzjUzru', NULL, '2025-07-12 06:12:07', '2025-07-12 06:12:07', 6),
(49, 'PUPUT APRILIA', 'puput@kelas6.siswa', NULL, '$2y$10$INdnhviX1rf3NadC2CsAuuMlSOhkibP89e94asXmMCCoQDI3Z8UXC', NULL, '2025-07-12 06:12:33', '2025-07-12 06:12:33', 6),
(50, 'AIRIN NURLAELI FADILAH', 'airin@kelas6.siswa', NULL, '$2y$10$auIGWXeKkvpgP5RjbPh/ZOSLFwMDvu129.0L1s5kfw4qYN2mfWUQi', NULL, '2025-07-12 06:13:11', '2025-07-12 06:13:11', 6),
(51, 'ABBYGEIL VERONICA MAKSUDI', 'abbygeil@kelas6.siswa', NULL, '$2y$10$K16qRwbyZYSEv0MUqZ6RDeeD1Y1914AyBbJszBtA4zHsfLMIvuZk2', NULL, '2025-07-12 06:13:39', '2025-07-12 06:13:39', 6),
(52, 'siswa sabrina', 'sabrina@siswacobaan.com', NULL, '$2y$10$ZCIWLTrcdKAFjltaqoT6Wem7DfLW9c1kgHs0CjxJrfLwjV6lgTBoG', NULL, '2025-07-12 11:15:27', '2025-07-12 11:15:27', 5),
(53, 'siswa kelas 2', 'siswa@kelas2.com', NULL, '$2y$10$wYzDqCh7zDOIWNDpmVxFpOQWJBMxYqbKufAaeVDxJM7euBgEsYVKS', NULL, '2025-07-17 07:15:25', '2025-07-17 07:15:25', 2),
(54, 'siswa cobaan', 'siswa@cobaan.com', NULL, '$2y$10$hRZMsqWcxfa/bTDyO8NTr.ganb7ITXQH68bcu4DJqbkCsDx.BgAre', NULL, '2025-07-28 19:26:17', '2025-07-28 19:26:17', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `attendances`
--
ALTER TABLE `attendances`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `courses`
--
ALTER TABLE `courses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `courses_category_id_foreign` (`category_id`);

--
-- Indexes for table `course_answers`
--
ALTER TABLE `course_answers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `course_answers_course_question_id_foreign` (`course_question_id`);

--
-- Indexes for table `course_questions`
--
ALTER TABLE `course_questions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `course_questions_course_id_foreign` (`course_id`);

--
-- Indexes for table `course_students`
--
ALTER TABLE `course_students`
  ADD PRIMARY KEY (`id`),
  ADD KEY `course_students_user_id_foreign` (`user_id`),
  ADD KEY `course_students_course_id_foreign` (`course_id`);

--
-- Indexes for table `exam_sessions`
--
ALTER TABLE `exam_sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `exam_sessions_user_id_foreign` (`user_id`),
  ADD KEY `exam_sessions_course_id_foreign` (`course_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `student_answers`
--
ALTER TABLE `student_answers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `student_answers_user_id_foreign` (`user_id`),
  ADD KEY `student_answers_course_question_id_foreign` (`course_question_id`);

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
-- AUTO_INCREMENT for table `attendances`
--
ALTER TABLE `attendances`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `courses`
--
ALTER TABLE `courses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `course_answers`
--
ALTER TABLE `course_answers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=473;

--
-- AUTO_INCREMENT for table `course_questions`
--
ALTER TABLE `course_questions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=120;

--
-- AUTO_INCREMENT for table `course_students`
--
ALTER TABLE `course_students`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=247;

--
-- AUTO_INCREMENT for table `exam_sessions`
--
ALTER TABLE `exam_sessions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `student_answers`
--
ALTER TABLE `student_answers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=173;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `courses`
--
ALTER TABLE `courses`
  ADD CONSTRAINT `courses_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `course_answers`
--
ALTER TABLE `course_answers`
  ADD CONSTRAINT `course_answers_course_question_id_foreign` FOREIGN KEY (`course_question_id`) REFERENCES `course_questions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `course_questions`
--
ALTER TABLE `course_questions`
  ADD CONSTRAINT `course_questions_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `course_students`
--
ALTER TABLE `course_students`
  ADD CONSTRAINT `course_students_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `course_students_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `exam_sessions`
--
ALTER TABLE `exam_sessions`
  ADD CONSTRAINT `exam_sessions_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `exam_sessions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `student_answers`
--
ALTER TABLE `student_answers`
  ADD CONSTRAINT `student_answers_course_question_id_foreign` FOREIGN KEY (`course_question_id`) REFERENCES `course_questions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `student_answers_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
