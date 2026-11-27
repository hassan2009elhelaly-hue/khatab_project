-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 27, 2026 at 05:17 PM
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
-- Database: `platform`
--

-- --------------------------------------------------------

--
-- Table structure for table `articles`
--

CREATE TABLE `articles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(225) NOT NULL,
  `content` longtext NOT NULL,
  `status` enum('draft','published') NOT NULL DEFAULT 'draft',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `category_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `articles`
--

INSERT INTO `articles` (`id`, `title`, `content`, `status`, `created_at`, `category_id`) VALUES
(1, 'Mrs.', 'Deleniti rerum voluptate autem illo suscipit qui quisquam optio. Et velit perspiciatis sint voluptate suscipit qui qui. Quod qui quae ab aliquid animi ut ut ut.', 'published', '2026-11-25 10:12:52', 4),
(2, 'Prof.', 'Reprehenderit ut est est quam. Deserunt in laboriosam magni blanditiis. Iste exercitationem quia perferendis deserunt dolores illo.', 'published', '2026-11-25 10:12:52', 3),
(3, 'Dr.', 'Quia veniam et ex laudantium porro inventore tenetur. At magnam quo in qui occaecati. Illo dolorem ut velit veniam amet aut.', 'published', '2026-11-25 10:12:52', 9),
(4, 'Mr.', 'Vel nulla earum qui qui. Quis cupiditate eum tempore alias eligendi molestiae exercitationem. Temporibus cumque est hic repudiandae.', 'draft', '2026-11-25 10:12:52', 8),
(5, 'Mr.', 'Aspernatur quis itaque vel dignissimos consequatur vitae. Sit aut tempora sit officia harum doloribus et quo. Nihil quia laborum eos aut. Molestiae nostrum nesciunt et a commodi nostrum.', 'published', '2026-11-25 10:12:52', 6),
(6, 'Mrs.', 'Ab accusamus voluptatem culpa id facilis repellat quis. Saepe et eveniet repellat. Quae quo voluptatem perferendis quae ut. Eum qui iure et commodi.', 'published', '2026-11-25 10:12:52', 6),
(7, 'Dr.', 'Veritatis molestias adipisci dolorem commodi aut. Repellat porro asperiores in officiis maxime. In ut id consectetur voluptate aut.', 'draft', '2026-11-25 10:12:52', 1),
(8, 'Dr.', 'Quia minima rem inventore doloremque adipisci nemo similique. Voluptatum nulla et ab. Debitis et quia non minima excepturi.', 'published', '2026-11-25 10:12:52', 5),
(9, 'Dr.', 'Quis aperiam nam odit et eum. Harum et qui ratione eos aut aut aut. Impedit deleniti a enim quo eum sed doloribus. Dolor ut veritatis iure qui minima voluptatibus molestiae.', 'published', '2026-11-25 10:12:52', 3),
(10, 'vaccism', 'dfasdfasdf', 'published', '2026-11-25 10:12:52', 9);

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Zechariah Wilkinson DDS', '2026-11-25 10:12:29', '2026-11-25 10:12:29'),
(2, 'Eliseo Schoen', '2026-11-25 10:12:29', '2026-11-25 10:12:29'),
(3, 'Vicky Kutch', '2026-11-25 10:12:29', '2026-11-25 10:12:29'),
(4, 'Matilda Moore', '2026-11-25 10:12:29', '2026-11-25 10:12:29'),
(5, 'Dr. Isaiah Walter', '2026-11-25 10:12:29', '2026-11-25 10:12:29'),
(6, 'Jamie Bartell', '2026-11-25 10:12:29', '2026-11-25 10:12:29'),
(7, 'Mr. Keshaun Wiegand Jr.', '2026-11-25 10:12:29', '2026-11-25 10:12:29'),
(8, 'Dr. Letha Prosacco MD', '2026-11-25 10:12:29', '2026-11-25 10:12:29'),
(9, 'Victor Boehm', '2026-11-25 10:12:29', '2026-11-25 10:12:29'),
(10, 'Mozell Hartmann', '2026-11-25 10:12:29', '2026-11-25 10:12:29'),
(11, 'Kiara Bauch', '2026-11-25 10:12:52', NULL),
(12, 'Sam Langworth', '2026-11-25 10:12:52', NULL),
(13, 'Prof. Louisa Bosco', '2026-11-25 10:12:52', NULL),
(14, 'Kyleigh Vandervort', '2026-11-25 10:12:52', NULL),
(15, 'Dr. Jovani Greenfelder V', '2026-11-25 10:12:52', NULL),
(16, 'Javonte Lebsack Jr.', '2026-11-25 10:12:52', NULL),
(17, 'Shayne Langosh', '2026-11-25 10:12:52', NULL),
(18, 'Marilou Glover', '2026-11-25 10:12:52', NULL),
(19, 'Filomena Leannon', '2026-11-25 10:12:52', NULL),
(20, 'Prof. Chadd Yundt', '2026-11-25 10:12:52', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `childrens`
--

CREATE TABLE `childrens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `date_of_birth` date NOT NULL,
  `gender` enum('male','female') NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `parent_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `childrens`
--

INSERT INTO `childrens` (`id`, `full_name`, `date_of_birth`, `gender`, `created_at`, `parent_id`) VALUES
(2, 'Brandyn Rempel', '1976-02-28', 'male', '2026-11-25 07:44:48', 13),
(4, 'Emely Runolfsson', '1977-06-26', 'female', '2026-11-25 07:44:48', 8),
(5, 'Kristin Conroy DVM', '2013-10-10', 'male', '2026-11-25 07:44:48', 1),
(6, 'Jeramie Haag', '2020-09-23', 'male', '2026-11-25 07:44:48', 10),
(7, 'Gunnar Haag', '2004-01-13', 'female', '2026-11-25 07:44:48', 5),
(8, 'Audreanne Berge MD', '1970-10-12', 'male', '2026-11-25 07:44:48', 9),
(9, 'Hoyt Denesik', '2017-10-20', 'male', '2026-11-25 07:44:48', 5),
(10, 'Cordell Harris', '2008-06-23', 'female', '2026-11-25 07:44:48', 2),
(11, 'Yoshiko Abbott', '2003-03-25', 'female', '2026-11-25 07:44:48', 3),
(13, 'mohamed', '2025-07-07', 'male', '2026-11-25 10:27:57', 11);

-- --------------------------------------------------------

--
-- Table structure for table `child_vaccinations`
--

CREATE TABLE `child_vaccinations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `due_date` date NOT NULL,
  `vaccination_date` date NOT NULL,
  `status` enum('upcoming','completed') NOT NULL DEFAULT 'upcoming',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `child_id` bigint(20) UNSIGNED NOT NULL,
  `does_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `child_vaccinations`
--

INSERT INTO `child_vaccinations` (`id`, `due_date`, `vaccination_date`, `status`, `created_at`, `child_id`, `does_id`) VALUES
(5, '0000-00-00', '0000-00-00', 'upcoming', '2026-11-25 10:23:18', 6, 3);

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_11_10_214415_create_childrens_table', 1),
(5, '2026_11_10_214852_create_vaccines_table', 1),
(6, '2026_11_10_214904_create_vaccines_doses_table', 1),
(7, '2026_11_10_214930_create_child_vaccinations_table', 1),
(8, '2026_11_10_215232_create_categories_table', 1),
(9, '2026_11_10_215251_create_articles_table', 1),
(10, '2026_11_10_215310_create_notifications_table', 1),
(11, '2026_11_10_215333_create_notification_responses_table', 1),
(12, '2026_11_24_133213_create_personal_access_tokens_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `message` text NOT NULL,
  `scheduled_at` datetime NOT NULL,
  `sent_at` datetime NOT NULL,
  `status` enum('pending','sent','failed') NOT NULL DEFAULT 'pending',
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `child_vaccination_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notification_responses`
--

CREATE TABLE `notification_responses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `response` enum('yes','no') NOT NULL,
  `responded_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `notification_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 13, 'api-token', '414ce9d220db9c713c8c2d74234073eb3b570af533d739a9d54dbefcaa0cf9c4', '[\"*\"]', NULL, NULL, '2026-11-26 09:42:23', '2026-11-26 09:42:23'),
(2, 'App\\Models\\User', 13, 'api-token', '3ded1ba7e3bebfaced94bb0db34754022da6923808e612011ada4b81c818fff0', '[\"*\"]', NULL, NULL, '2026-11-26 09:48:01', '2026-11-26 09:48:01'),
(5, 'App\\Models\\User', 13, 'api-token', 'ea6ff39a2fdc8b6700c6b98ddece4d7659ea77b16ca0fac480d0b1c9f2abdc67', '[\"*\"]', NULL, NULL, '2026-11-26 10:22:47', '2026-11-26 10:22:47'),
(6, 'App\\Models\\User', 13, 'api-token', '01d057a894ed69bb2081c727fb37c30a7d278ab40be60826523049edac5706d7', '[\"*\"]', NULL, NULL, '2026-11-26 10:24:43', '2026-11-26 10:24:43'),
(8, 'App\\Models\\User', 13, 'api-token', '965d345c956f671fda4527700f6ad882c284231b7d6795eb4f54f9781df12981', '[\"*\"]', NULL, NULL, '2026-11-26 10:29:51', '2026-11-26 10:29:51'),
(10, 'App\\Models\\User', 13, 'api-token', '72b50df6e17821f11752bcbf17849429ea49ef3e2394d062ece751f4dd8ed240', '[\"*\"]', '2026-11-26 10:32:48', NULL, '2026-11-26 10:30:27', '2026-11-26 10:32:48'),
(11, 'App\\Models\\User', 14, 'api-token', 'cd3b9378ee12784fa5d0ed9277fff276d96faaab9725dcff98496206649baa4d', '[\"*\"]', '2026-11-26 10:42:55', NULL, '2026-11-26 10:40:26', '2026-11-26 10:42:55'),
(12, 'App\\Models\\User', 14, 'api-token', 'cec5dd42ed9c3e91c36c50505b0e6153820db90b7a0347714b44ab541608ea0c', '[\"*\"]', '2026-11-26 10:45:17', NULL, '2026-11-26 10:44:19', '2026-11-26 10:45:17'),
(13, 'App\\Models\\User', 13, 'api-token', '4e0b67dd5d435591f591b0f1848a6d367be8951110159974a256ec9bb31a5bc6', '[\"*\"]', '2026-11-26 12:41:27', NULL, '2026-11-26 10:45:42', '2026-11-26 12:41:27'),
(14, 'App\\Models\\User', 14, 'api-token', '1d2687cdf751454e43a77d13b46e94cc201c8f1e95a5bea17e7e3a9986ada28a', '[\"*\"]', '2026-11-27 12:28:23', NULL, '2026-11-26 12:42:25', '2026-11-27 12:28:23'),
(16, 'App\\Models\\User', 15, 'api-token', '27e2088cb5862443d72670cebc8762b6d7a5062dca0f1ccf209676b2365e764a', '[\"*\"]', NULL, NULL, '2026-11-27 12:51:55', '2026-11-27 12:51:55'),
(17, 'App\\Models\\User', 15, 'api-token', 'af8a866d5887f99dbc88364e7734c536e6b79abf93b86fc39f80554759a3bd88', '[\"*\"]', NULL, NULL, '2026-11-27 12:58:23', '2026-11-27 12:58:23'),
(18, 'App\\Models\\User', 15, 'api-token', '16af4327a72915ab48509829fe7743f37daedf0cc71578bbecff3939091131c0', '[\"*\"]', NULL, NULL, '2026-11-27 12:59:00', '2026-11-27 12:59:00'),
(19, 'App\\Models\\User', 15, 'api-token', 'b15ccc7c88f31689decc8ce9476e686cfa74ac2b8e845e88a1f1b0e5b8204ecd', '[\"*\"]', '2026-11-27 13:19:28', NULL, '2026-11-27 12:59:17', '2026-11-27 13:19:28');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('4SSeSGg9TVBrSHwYVG48OnBD7byjGqDYycVEfYPf', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidzhxRTN4eW9UNlpSWDE1SEhsRExScGROUFU3QXBlWHRDNkFFdFY2WCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHA6Ly9sb2NhbGhvc3QvcHJvamVjdF9raGF0YWJfbGFyYXZlbC9wdWJsaWMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1795531380),
('63FxPNEQzBkRtnOwzgJBvtktDbkDEZWztRfl55ef', NULL, '::1', 'PostmanRuntime/2.17.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaEJmbnZ3OHA4dElvSnNLUTlHMTBCMWJwQ2lZVzNlWTQwU3VnMDdBeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHA6Ly9sb2NhbGhvc3QvcHJvamVjdF9raGF0YWJfbGFyYXZlbC9wdWJsaWMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1795604730),
('8WcjD6aOfF17n3Layg7aP64xHK2a6jJRpCqkEABr', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYXJoQWw1TFlrWTVhbkF3NUdHSjc5ZkxTUm43ZDBIbDlkMVpOYVU3SiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHA6Ly9sb2NhbGhvc3QvcHJvamVjdF9raGF0YWJfbGFyYXZlbC9wdWJsaWMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1795596453),
('IZH25XK45sIZt9YTrEh6Cbu1nKV3eu6VpRXNgCTq', NULL, '::1', 'PostmanRuntime/2.17.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRnZsWTB1R0Z3UDViN2FnTExVVkhBUnpES0syck1SRDlpUWpBd0h4ZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHA6Ly9sb2NhbGhvc3QvcHJvamVjdF9raGF0YWJfbGFyYXZlbC9wdWJsaWMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1795695748),
('SJrlYJZYS1I1YdCJB1LISJf89zYH6flk8sb8hqXX', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidXdlN2o1cnlUeHEyeTZ3S1B6SFoxd05ORHBhWjJ1RmptTTRWUWl2NCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDY6Imh0dHA6Ly9sb2NhbGhvc3QvcHJvamVjdF9raGF0YWJfbGFyYXZlbC9wdWJsaWMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1795684443);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('parent','admin') NOT NULL DEFAULT 'parent',
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'patient', 'patient@gmail.com', NULL, '123456789', 'parent', NULL, '2026-11-25 09:35:39', '2026-11-25 09:35:39'),
(2, 'Julianne Runolfsson', 'flavie.beer@example.org', '2026-11-25 07:44:46', '$2y$12$tKh9QC4HLGM/TG4gFenpqeFVAlz21E./j8PMfeGKw303oE0zluTY2', 'parent', 'W3RlbB6XPZ', '2026-11-25 07:44:46', '2026-11-25 07:44:46'),
(3, 'Mustafa McLaughlin', 'mweber@example.org', '2026-11-25 07:44:46', '$2y$12$tKh9QC4HLGM/TG4gFenpqeFVAlz21E./j8PMfeGKw303oE0zluTY2', 'parent', 'PCzvhhQGI1', '2026-11-25 07:44:47', '2026-11-25 07:44:47'),
(4, 'Buck Lynch', 'afton20@example.org', '2026-11-25 07:44:46', '$2y$12$tKh9QC4HLGM/TG4gFenpqeFVAlz21E./j8PMfeGKw303oE0zluTY2', 'parent', 'nZne1OpAiK', '2026-11-25 07:44:47', '2026-11-25 07:44:47'),
(5, 'Cesar Kling', 'antoinette21@example.com', '2026-11-25 07:44:46', '$2y$12$tKh9QC4HLGM/TG4gFenpqeFVAlz21E./j8PMfeGKw303oE0zluTY2', 'parent', '57PL1Q8W4T', '2026-11-25 07:44:47', '2026-11-25 07:44:47'),
(6, 'Mariana Stark', 'schmeler.jaida@example.com', '2026-11-25 07:44:46', '$2y$12$tKh9QC4HLGM/TG4gFenpqeFVAlz21E./j8PMfeGKw303oE0zluTY2', 'parent', 'AeBjKLvSow', '2026-11-25 07:44:48', '2026-11-25 07:44:48'),
(7, 'Marjolaine Collins', 'grutherford@example.org', '2026-11-25 07:44:46', '$2y$12$tKh9QC4HLGM/TG4gFenpqeFVAlz21E./j8PMfeGKw303oE0zluTY2', 'parent', 'AlMZNsWu9W', '2026-11-25 07:44:48', '2026-11-25 07:44:48'),
(8, 'Angeline Hermiston', 'wilton.lehner@example.com', '2026-11-25 07:44:46', '$2y$12$tKh9QC4HLGM/TG4gFenpqeFVAlz21E./j8PMfeGKw303oE0zluTY2', 'parent', 'IjJbnYCvVc', '2026-11-25 07:44:48', '2026-11-25 07:44:48'),
(9, 'Natasha Abernathy', 'rasheed.hauck@example.net', '2026-11-25 07:44:46', '$2y$12$tKh9QC4HLGM/TG4gFenpqeFVAlz21E./j8PMfeGKw303oE0zluTY2', 'parent', 's8mPTvUDRi', '2026-11-25 07:44:48', '2026-11-25 07:44:48'),
(10, 'Prof. Vern Wolf', 'wehner.libbie@example.org', '2026-11-25 07:44:46', '$2y$12$tKh9QC4HLGM/TG4gFenpqeFVAlz21E./j8PMfeGKw303oE0zluTY2', 'parent', '62yJrVBzLT', '2026-11-25 07:44:48', '2026-11-25 07:44:48'),
(11, 'Dr. Polly Larson', 'lortiz@example.com', '2026-11-25 07:44:46', '$2y$12$tKh9QC4HLGM/TG4gFenpqeFVAlz21E./j8PMfeGKw303oE0zluTY2', 'parent', 'aZuVbziPig', '2026-11-25 07:44:48', '2026-11-25 07:44:48'),
(13, 'hassan', 'hassan2005@gmail.com', NULL, '$2y$12$g0va.i8U7ATOHLWYz82qCO5M0T/ordVqDjj.q862A/UA8RV16E/LC', 'parent', NULL, '2026-11-26 09:42:23', '2026-11-26 09:42:23'),
(14, 'admin', 'admin@admin.com', NULL, '$2y$12$aca2wju1kj7wsEDOZOgnjORWEDkzM.2QokAsfDNu806reJHrMlNZC', 'admin', NULL, '2026-11-26 10:39:46', '2026-11-26 12:43:53'),
(15, 'elshar', 'elshar@gmail.com', NULL, '$2y$12$LB/xbnJlN.Xque6xZiIL/O9Qhu4RESUKElZvua6YMZhycXlMbfQCu', 'parent', NULL, '2026-11-27 12:51:55', '2026-11-27 12:51:55');

-- --------------------------------------------------------

--
-- Table structure for table `vaccines`
--

CREATE TABLE `vaccines` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `description` text NOT NULL,
  `side_effects` text NOT NULL,
  `precautions` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `vaccines`
--

INSERT INTO `vaccines` (`id`, `name`, `description`, `side_effects`, `precautions`) VALUES
(2, 'sdsd', 'dsds', 'dsds', 'dssd');

-- --------------------------------------------------------

--
-- Table structure for table `vaccines_doses`
--

CREATE TABLE `vaccines_doses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `does_number` int(10) UNSIGNED NOT NULL,
  `does_name` varchar(255) NOT NULL,
  `target_age_months` int(10) UNSIGNED NOT NULL,
  `vaccine_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `vaccines_doses`
--

INSERT INTO `vaccines_doses` (`id`, `does_number`, `does_name`, `target_age_months`, `vaccine_id`, `created_at`, `updated_at`) VALUES
(3, 1, 'adsad', 0, 2, NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `articles`
--
ALTER TABLE `articles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `articles_category_id_foreign` (`category_id`),
  ADD KEY `idx_articles_status` (`status`);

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
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_name_unique` (`name`);

--
-- Indexes for table `childrens`
--
ALTER TABLE `childrens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `childrens_parent_id_foreign` (`parent_id`);

--
-- Indexes for table `child_vaccinations`
--
ALTER TABLE `child_vaccinations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_child_dose` (`child_id`,`does_id`),
  ADD KEY `child_vaccinations_dose_id_foreign` (`does_id`),
  ADD KEY `idx_child_due_date` (`child_id`,`due_date`),
  ADD KEY `idx_vaccination_status` (`status`,`due_date`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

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
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_user_id_foreign` (`user_id`),
  ADD KEY `notifications_child_vaccination_id_foreign` (`child_vaccination_id`),
  ADD KEY `idx_notifications_schedule` (`status`,`scheduled_at`);

--
-- Indexes for table `notification_responses`
--
ALTER TABLE `notification_responses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notification_responses_notification_id_foreign` (`notification_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `vaccines`
--
ALTER TABLE `vaccines`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `vaccines_doses`
--
ALTER TABLE `vaccines_doses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `vaccines_doses_vaccine_id_dose_number_unique` (`vaccine_id`,`does_number`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `articles`
--
ALTER TABLE `articles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `childrens`
--
ALTER TABLE `childrens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `child_vaccinations`
--
ALTER TABLE `child_vaccinations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notification_responses`
--
ALTER TABLE `notification_responses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `vaccines`
--
ALTER TABLE `vaccines`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `vaccines_doses`
--
ALTER TABLE `vaccines_doses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `articles`
--
ALTER TABLE `articles`
  ADD CONSTRAINT `articles_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `childrens`
--
ALTER TABLE `childrens`
  ADD CONSTRAINT `childrens_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `child_vaccinations`
--
ALTER TABLE `child_vaccinations`
  ADD CONSTRAINT `child_vaccinations_child_id_foreign` FOREIGN KEY (`child_id`) REFERENCES `childrens` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `child_vaccinations_dose_id_foreign` FOREIGN KEY (`does_id`) REFERENCES `vaccines_doses` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_child_vaccination_id_foreign` FOREIGN KEY (`child_vaccination_id`) REFERENCES `child_vaccinations` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `notifications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `notification_responses`
--
ALTER TABLE `notification_responses`
  ADD CONSTRAINT `notification_responses_notification_id_foreign` FOREIGN KEY (`notification_id`) REFERENCES `notifications` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `vaccines_doses`
--
ALTER TABLE `vaccines_doses`
  ADD CONSTRAINT `vaccines_doses_vaccine_id_foreign` FOREIGN KEY (`vaccine_id`) REFERENCES `vaccines` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
