-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 06, 2025 at 04:23 PM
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
(3, '4', '4', NULL, '2025-04-30 23:50:28', '2025-04-30 23:50:28');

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
(34, 'ujian', 'ujian', 2, NULL, '2025-06-29 06:03:47', '2025-06-29 06:03:47', NULL),
(35, 'ilun', 'ilun', 1, '2025-07-05 01:34:49', '2025-06-29 06:25:38', '2025-07-05 01:34:49', NULL),
(36, 'test', 'test', 2, '2025-07-05 02:29:29', '2025-07-05 02:29:19', '2025-07-05 02:29:29', NULL),
(37, 'IPS', 'ips', 1, '2025-07-05 02:30:04', '2025-07-05 02:29:44', '2025-07-05 02:30:04', NULL);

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
(369, 'Soekarno', 1, 94, NULL, '2025-06-29 06:04:10', '2025-06-29 06:04:10'),
(370, 'Habibie', 0, 94, NULL, '2025-06-29 06:04:10', '2025-06-29 06:04:10'),
(371, 'Jokowi', 0, 94, NULL, '2025-06-29 06:04:10', '2025-06-29 06:04:10'),
(372, 'SBY', 0, 94, NULL, '2025-06-29 06:04:10', '2025-06-29 06:04:10'),
(373, '15 Agustus 1945', 0, 95, NULL, '2025-06-29 06:04:10', '2025-06-29 06:04:10'),
(374, '17 Agustus 1945', 1, 95, NULL, '2025-06-29 06:04:10', '2025-06-29 06:04:10'),
(375, '20 Agustus 1945', 0, 95, NULL, '2025-06-29 06:04:10', '2025-06-29 06:04:10'),
(376, '22 Agustus 1945', 0, 95, NULL, '2025-06-29 06:04:10', '2025-06-29 06:04:10'),
(377, 'Jawa Tengah', 0, 96, NULL, '2025-06-29 06:04:10', '2025-06-29 06:04:10'),
(378, 'Jawa Barat', 1, 96, NULL, '2025-06-29 06:04:10', '2025-06-29 06:04:10'),
(379, 'Jawa Timur', 0, 96, NULL, '2025-06-29 06:04:10', '2025-06-29 06:04:10'),
(380, 'Kalimantan', 0, 96, NULL, '2025-06-29 06:04:10', '2025-06-29 06:04:10'),
(381, 'Soekarno', 1, 97, NULL, '2025-06-29 06:25:58', '2025-06-29 06:25:58'),
(382, 'Habibie', 0, 97, NULL, '2025-06-29 06:25:58', '2025-06-29 06:25:58'),
(383, 'Jokowi', 0, 97, NULL, '2025-06-29 06:25:58', '2025-06-29 06:25:58'),
(384, 'SBY', 0, 97, NULL, '2025-06-29 06:25:58', '2025-06-29 06:25:58'),
(385, '15 Agustus 1945', 0, 98, NULL, '2025-06-29 06:25:58', '2025-06-29 06:25:58'),
(386, '17 Agustus 1945', 1, 98, NULL, '2025-06-29 06:25:58', '2025-06-29 06:25:58'),
(387, '20 Agustus 1945', 0, 98, NULL, '2025-06-29 06:25:58', '2025-06-29 06:25:58'),
(388, '22 Agustus 1945', 0, 98, NULL, '2025-06-29 06:25:58', '2025-06-29 06:25:58'),
(389, 'Jawa Tengah', 0, 99, NULL, '2025-06-29 06:25:58', '2025-06-29 06:25:58'),
(390, 'Jawa Barat', 1, 99, NULL, '2025-06-29 06:25:58', '2025-06-29 06:25:58'),
(391, 'Jawa Timur', 0, 99, NULL, '2025-06-29 06:25:58', '2025-06-29 06:25:58'),
(392, 'Kalimantan', 0, 99, NULL, '2025-06-29 06:25:58', '2025-06-29 06:25:58');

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
(94, 'Siapakah presiden pertama Indonesia', 34, NULL, '2025-06-29 06:04:10', '2025-06-29 06:04:10', NULL),
(95, 'pada tanggal berapa indonesia merdeka', 34, NULL, '2025-06-29 06:04:10', '2025-06-29 06:04:10', NULL),
(96, 'Bandung berada di proivinsi mana?', 34, NULL, '2025-06-29 06:04:10', '2025-06-29 06:04:10', NULL),
(97, 'Siapakah presiden pertama Indonesia', 35, NULL, '2025-06-29 06:25:58', '2025-06-29 06:25:58', NULL),
(98, 'pada tanggal berapa indonesia merdeka', 35, NULL, '2025-06-29 06:25:58', '2025-06-29 06:25:58', NULL),
(99, 'Bandung berada di proivinsi mana?', 35, NULL, '2025-06-29 06:25:58', '2025-06-29 06:25:58', NULL);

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
(116, 27, 34, NULL, NULL, NULL),
(117, 28, 34, NULL, NULL, NULL),
(118, 28, 35, NULL, NULL, NULL),
(119, 6, 34, NULL, NULL, NULL),
(120, 7, 34, NULL, NULL, NULL),
(121, 8, 34, NULL, NULL, NULL),
(122, 9, 34, NULL, NULL, NULL),
(123, 10, 34, NULL, NULL, NULL),
(124, 11, 34, NULL, NULL, NULL),
(125, 12, 34, NULL, NULL, NULL),
(126, 13, 34, NULL, NULL, NULL),
(127, 14, 34, NULL, NULL, NULL),
(128, 15, 34, NULL, NULL, NULL),
(129, 16, 34, NULL, NULL, NULL),
(130, 17, 34, NULL, NULL, NULL),
(131, 18, 34, NULL, NULL, NULL),
(132, 19, 34, NULL, NULL, NULL),
(133, 20, 34, NULL, NULL, NULL),
(134, 21, 34, NULL, NULL, NULL),
(135, 22, 34, NULL, NULL, NULL),
(136, 23, 34, NULL, NULL, NULL),
(137, 24, 34, NULL, NULL, NULL),
(138, 25, 34, NULL, NULL, NULL),
(139, 26, 34, NULL, NULL, NULL);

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

--
-- Dumping data for table `exam_sessions`
--

INSERT INTO `exam_sessions` (`id`, `user_id`, `course_id`, `question_order`, `created_at`, `updated_at`) VALUES
(1, 25, 34, '[95,94,96]', '2025-07-06 02:17:37', '2025-07-06 02:17:37'),
(2, 26, 34, '[96,94,95]', '2025-07-06 02:19:33', '2025-07-06 02:19:33');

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
(2, 'App\\Models\\User', 29);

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
(126, 'correct', 27, 94, 369, NULL, '2025-06-29 06:05:13', '2025-06-29 06:05:13'),
(127, 'correct', 27, 95, 374, NULL, '2025-06-29 06:06:12', '2025-06-29 06:06:12'),
(128, 'correct', 27, 96, 378, NULL, '2025-06-29 06:06:45', '2025-06-29 06:06:45'),
(129, 'correct', 28, 94, 369, NULL, '2025-06-29 06:24:36', '2025-06-29 06:24:36'),
(130, 'correct', 28, 95, 374, NULL, '2025-06-29 06:24:46', '2025-06-29 06:24:46'),
(131, 'correct', 28, 96, 378, NULL, '2025-06-29 06:25:12', '2025-06-29 06:25:12'),
(132, 'correct', 28, 97, 381, NULL, '2025-06-29 06:26:35', '2025-06-29 06:26:35'),
(133, 'correct', 28, 98, 386, NULL, '2025-06-29 06:26:52', '2025-06-29 06:26:52'),
(134, 'wrong', 28, 99, NULL, NULL, '2025-06-29 06:27:31', '2025-06-29 06:27:31'),
(135, 'wrong', 25, 95, 373, NULL, '2025-07-06 02:19:55', '2025-07-06 02:19:55'),
(136, 'wrong', 26, 96, 377, NULL, '2025-07-06 02:20:03', '2025-07-06 02:20:03'),
(137, 'correct', 25, 96, 378, NULL, '2025-07-06 02:20:11', '2025-07-06 02:20:11'),
(138, 'wrong', 23, 95, 373, NULL, '2025-07-06 02:25:55', '2025-07-06 02:27:55'),
(139, 'wrong', 22, 96, 379, NULL, '2025-07-06 02:26:02', '2025-07-06 02:29:35'),
(140, 'wrong', 23, 96, 377, NULL, '2025-07-06 02:26:31', '2025-07-06 02:28:03'),
(141, 'correct', 23, 94, 369, NULL, '2025-07-06 02:27:22', '2025-07-06 02:27:22'),
(142, 'correct', 22, 94, 369, NULL, '2025-07-06 02:28:28', '2025-07-06 02:28:28'),
(143, 'correct', 22, 95, 374, NULL, '2025-07-06 02:28:45', '2025-07-06 02:28:45');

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
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'guru', 'guru@gmail.com', NULL, '$2y$10$w8clNo7znayG8n9hC5OTa.5tUnIMcGiPPgAOk1vFhU8rN/hpoh8nq', NULL, '2025-04-30 23:50:28', '2025-05-23 05:43:02'),
(6, 'RISKI ALVINO', 'riski@kelas6.siswa', NULL, '$2y$10$mZLYDzApbEdCH1IN1wQ6XOMcX/TCeMHOVGZL7fFhd11zwys8TalPi', NULL, '2025-05-19 08:16:17', '2025-05-19 08:16:17'),
(7, 'RIZKI APRIANA', 'rizki@kelas6.siswa', NULL, '$2y$10$ZaZajNwKfIdqXb2mprZZXeAAhRH5ItM82HMTZ5zTR8L09bD3bCzOO', NULL, '2025-05-19 08:16:52', '2025-05-19 08:16:52'),
(8, 'MIZANUL AQLI IBNIL BAHRI', 'mizanul@kelas6.siswa', NULL, '$2y$10$kOPqOo.fmPJSfhlCiPc9Te99ramVSa1pTiNa8tEB6NT63T4HHIZ3W', NULL, '2025-05-19 08:17:33', '2025-05-19 08:17:33'),
(9, 'M.FAHMI AL-FARIZ', 'm.fahmi@kelas6.siswa', NULL, '$2y$10$xm4sKparmjXg0tDVs99JKeiFI6ec.TR/HN4MHhIQEw.3fPMkZABQi', NULL, '2025-05-19 08:18:06', '2025-05-19 08:18:06'),
(10, 'M.PATAN SUGIONO', 'm.patan@kelas6.siswa', NULL, '$2y$10$KY7f34yCVCeerOAhu.OVpuTHC0Lg7ityT2UP8RWQaTUWLi0d6zUme', NULL, '2025-05-20 00:06:45', '2025-05-20 00:06:45'),
(11, 'ANISA NUR RAIHANA', 'anisa@kelas6.siswa', NULL, '$2y$10$2OGptE9nq9FN5IT/H95s7./wIzw.rDqZBpeJhedgVqu38EX9XzeWe', NULL, '2025-05-20 00:07:20', '2025-05-20 00:07:20'),
(12, 'AGIN BACHTIAR SAPUTRA', 'agin@kelas6.siswa', NULL, '$2y$10$JV6H3cyyLODOJ5tKoJHDtOLwbGUbg1ld6pAP/KsZ85aqqHcKhg2lm', NULL, '2025-05-20 00:07:56', '2025-05-20 00:07:56'),
(13, 'DELEN AHLANI AMUROBBI', 'delen@kelas6.siswa', NULL, '$2y$10$siaiDbNRC/0MQQ9T18dEXuc8TXqxzpG66AMUOIht0eboEsTnCg7Bq', NULL, '2025-05-20 00:10:35', '2025-05-20 00:10:35'),
(14, 'AERLYN BELLVANIA CINTAKIRANA', 'aerlyn@kelas6.siswa', NULL, '$2y$10$APcrpjZnEQ/GDzGefY1zLOyTj787A752nPC0kmuaSRknvQVvmOJDe', NULL, '2025-05-20 00:11:11', '2025-05-20 00:11:11'),
(15, 'SABRINA ALIYA AZ ZAHRA', 'sabrina@kelas6.siswa', NULL, '$2y$10$Au2mxJgN0cp3RyFv5BUVkO10pOqmF6s/zF/XgAGNZRBZH9aWaBkS2', NULL, '2025-05-20 00:11:43', '2025-05-20 00:11:43'),
(16, 'YANI ANDRIYANI', 'yani@kelas6.siswa', NULL, '$2y$10$bQ.9CrGZUH4aF8qnVBrF4.LP7XCiADiSOPZkhvhUcLkzEdh5ooM6i', NULL, '2025-05-20 00:12:10', '2025-05-20 00:12:10'),
(17, 'LAIL\'A HANA PUTRI', 'lail\'a@kelas6.siswa', NULL, '$2y$10$spot9Rx.8H1LpzNfPej9z.UUcuxIjdVZKK4BUO./iuJkEdGdE3kVK', NULL, '2025-05-20 00:12:47', '2025-05-20 00:12:47'),
(18, 'ANIF MUFLIH ADIDA', 'anif@kelas6.siswa', NULL, '$2y$10$Vw5CotAMITV9ffydoAAlm.RRxLhaj5an6413DGOOZhA8KgKZi8sha', NULL, '2025-05-20 00:13:15', '2025-05-20 00:13:15'),
(19, 'FANNY AGUSTINA', 'fanny@kelas6.siswa', NULL, '$2y$10$zQdpbuxpeczL74dBGCAMt.gA0PSQpsgxr02/ikEVt4L92CBIxsdVa', NULL, '2025-05-20 00:13:41', '2025-05-20 00:13:41'),
(20, 'AKMAL KHAIRISYAFA SURYANA', 'akmal@kelas6.siswa', NULL, '$2y$10$0N6bwp0N72CuN2iaJcgryOhsuV0yzwqB6b1GCzIvZR2kqgmJnFTFK', NULL, '2025-05-20 00:14:12', '2025-05-20 00:14:12'),
(21, 'RAFAEL BILAL PRATAMA', 'rafael@kelas6.siswa', NULL, '$2y$10$NDQyoviQEVcv60AMs13MbOoMVHJ/5U9FehqCHt4drnidg5Jdd0y1y', NULL, '2025-05-20 00:14:37', '2025-05-20 00:14:37'),
(22, 'CAHYA SENJA BAETI PRATAMA', 'cahya@kelas6.siswa', NULL, '$2y$10$d.Bn0xTD2WJsSLD0l8vRkuwW2zDaokLjPfyzPXNjRa3f2BKCWEW/C', NULL, '2025-05-20 00:15:06', '2025-05-20 00:15:06'),
(23, 'KRISTINA', 'kristina@kelas6.siswa', NULL, '$2y$10$3gqlgWi4dtPN9n1VqNGyUug/E0kiR0RRlxoAuT18ub3cvo1iM8geu', NULL, '2025-05-20 00:15:31', '2025-05-20 00:15:31'),
(24, 'PUPUT APRILIA', 'puput@kelas6.siswa', NULL, '$2y$10$vL5Pe0c2Wo10aYCfQQG.oeoF4KTxPatiiEnUOjlPc3SkWMiv2Ucg.', NULL, '2025-05-20 00:15:58', '2025-05-20 00:15:58'),
(25, 'AIRIN NURLAELI FADILAH', 'airin@kelas6.siswa', NULL, '$2y$10$vF4XKedyZ0TBsQkVuOg1FeUU0K1csjpNiAUjtkeziP7s4DBEUImWG', NULL, '2025-05-20 00:16:28', '2025-05-20 00:16:28'),
(26, 'ABBYGEIL VERONICA MAKSUDI', 'abbygeil@kelas6.siswa', NULL, '$2y$10$doP1a0ahBFlhBzxMOAg7S.7rDrdWCbRqbIF1LBfDqBH8SpYwzP6B2', NULL, '2025-05-20 00:16:53', '2025-05-20 00:16:53'),
(27, 'Siswa', 'siswa@cobaan.com', NULL, '$2y$10$9koBZ52RH/J7NZ7JLgrOKOKJ.GaebjHQDaAp1xbHudUquRZzKAWN6', NULL, '2025-05-20 22:25:40', '2025-05-20 22:25:40'),
(28, 'Siswa 1', 'siswa1@cobaan.com', NULL, '$2y$10$gzBFhynw9zlZ1tAGCSADIuqIZsPw5azy57wSutOCCAkFZs8PUmsNm', NULL, '2025-05-21 00:19:49', '2025-05-21 00:19:49'),
(29, 'Siswa 2', 'siswa2@cobaan.com', NULL, '$2y$10$Dqppfil5EwYXRGaaRhY50OHw1hc303Fppj0z.uGV3/Wr3WNSC8SDe', NULL, '2025-05-21 00:20:58', '2025-05-21 00:20:58');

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `courses`
--
ALTER TABLE `courses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `course_answers`
--
ALTER TABLE `course_answers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=393;

--
-- AUTO_INCREMENT for table `course_questions`
--
ALTER TABLE `course_questions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=100;

--
-- AUTO_INCREMENT for table `course_students`
--
ALTER TABLE `course_students`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=140;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=144;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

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
