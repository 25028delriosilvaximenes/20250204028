-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 01, 2026 at 01:26 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_portfolio`
--

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint NOT NULL,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 3, 'add_permission'),
(6, 'Can change permission', 3, 'change_permission'),
(7, 'Can delete permission', 3, 'delete_permission'),
(8, 'Can view permission', 3, 'view_permission'),
(9, 'Can add group', 2, 'add_group'),
(10, 'Can change group', 2, 'change_group'),
(11, 'Can delete group', 2, 'delete_group'),
(12, 'Can view group', 2, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add edukasaun', 7, 'add_edukasaun'),
(26, 'Can change edukasaun', 7, 'change_edukasaun'),
(27, 'Can delete edukasaun', 7, 'delete_edukasaun'),
(28, 'Can view edukasaun', 7, 'view_edukasaun'),
(29, 'Can add experiensia', 8, 'add_experiensia'),
(30, 'Can change experiensia', 8, 'change_experiensia'),
(31, 'Can delete experiensia', 8, 'delete_experiensia'),
(32, 'Can view experiensia', 8, 'view_experiensia'),
(33, 'Can add kontaktu_mensajen', 9, 'add_kontaktu_mensajen'),
(34, 'Can change kontaktu_mensajen', 9, 'change_kontaktu_mensajen'),
(35, 'Can delete kontaktu_mensajen', 9, 'delete_kontaktu_mensajen'),
(36, 'Can view kontaktu_mensajen', 9, 'view_kontaktu_mensajen'),
(37, 'Can add perfil', 10, 'add_perfil'),
(38, 'Can change perfil', 10, 'change_perfil'),
(39, 'Can delete perfil', 10, 'delete_perfil'),
(40, 'Can view perfil', 10, 'view_perfil'),
(41, 'Can add projetu', 11, 'add_projetu'),
(42, 'Can change projetu', 11, 'change_projetu'),
(43, 'Can delete projetu', 11, 'delete_projetu'),
(44, 'Can view projetu', 11, 'view_projetu'),
(45, 'Can add skill', 12, 'add_skill'),
(46, 'Can change skill', 12, 'change_skill'),
(47, 'Can delete skill', 12, 'delete_skill'),
(48, 'Can view skill', 12, 'view_skill');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$1500000$6i7zRxAUBZVGRqDJYZEevO$MZ9yALDNBBudSqYo3UxnzvLz2e4OK9isbz0asrVTd54=', '2026-11-29 14:39:49.766454', 1, 'admin', '', '', '', 1, 1, '2026-11-29 14:31:21.644552');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint NOT NULL,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint NOT NULL,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint UNSIGNED NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL
) ;

--
-- Dumping data for table `django_admin_log`
--

INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
(1, '2026-11-29 14:54:59.835750', '1', 'Delrio Silva Ximenes', 1, '[{\"added\": {}}]', 10, 1),
(2, '2026-11-29 15:00:20.589893', '1', 'Universidade Nasional Timor Lorosa\'e (UNTL) - Ensinu Superior', 1, '[{\"added\": {}}]', 7, 1),
(3, '2026-11-29 15:01:05.617876', '1', 'Python', 1, '[{\"added\": {}}]', 12, 1),
(4, '2026-11-29 15:01:17.083710', '2', 'HTML', 1, '[{\"added\": {}}]', 12, 1),
(5, '2026-11-29 15:01:30.521909', '3', 'MySQL', 1, '[{\"added\": {}}]', 12, 1),
(6, '2026-11-29 15:01:40.618557', '4', 'CSS', 1, '[{\"added\": {}}]', 12, 1),
(7, '2026-11-29 15:01:51.832989', '5', 'Javascript', 1, '[{\"added\": {}}]', 12, 1),
(8, '2026-11-29 15:01:59.490534', '6', 'PHP', 1, '[{\"added\": {}}]', 12, 1),
(9, '2026-11-29 15:02:05.153946', '7', 'Java', 1, '[{\"added\": {}}]', 12, 1),
(10, '2026-11-29 15:08:52.885383', '1', 'Blog Portofolio', 1, '[{\"added\": {}}]', 11, 1),
(11, '2026-11-29 15:16:57.294879', '1', 'Blog Portofolio', 2, '[{\"changed\": {\"fields\": [\"Teknologia\"]}}]', 11, 1),
(12, '2026-11-29 15:56:59.394819', '1', 'Délrio Silva Ximenes', 2, '[{\"changed\": {\"fields\": [\"Naran kompletu\", \"Titlu\", \"Biografia\"]}}]', 10, 1),
(13, '2026-11-29 16:00:26.011820', '1', 'Délrio Silva Ximenes', 2, '[{\"changed\": {\"fields\": [\"Imajen\"]}}]', 10, 1),
(14, '2026-11-29 16:46:14.925100', '1', 'Délrio Silva Ximenes', 2, '[{\"changed\": {\"fields\": [\"Imajen\"]}}]', 10, 1),
(15, '2026-11-29 17:35:12.855465', '1', 'Délrio Silva Ximenes', 2, '[{\"changed\": {\"fields\": [\"Titlu\", \"Introdusaun\", \"Biografia\", \"Email\"]}}]', 10, 1),
(16, '2026-11-29 17:43:24.935370', '2', 'EBC Sagrado Coração de Jesus - Ensinu Primariu to\'o Ensinu Sekundariu', 1, '[{\"added\": {}}]', 7, 1),
(17, '2026-11-29 17:46:23.528864', '2', 'ESC Sagrado Coração de Jesus - Ensinu Sekundariu', 2, '[{\"changed\": {\"fields\": [\"Instituisaun\", \"Nivel edukasaun\", \"Tinan hahu\"]}}]', 7, 1),
(18, '2026-11-29 17:48:29.263336', '3', 'Eskola Katolika Sagrado Coração de Jesus - Ensinu Pre-Sekundariu', 1, '[{\"added\": {}}]', 7, 1),
(19, '2026-11-29 17:48:40.357875', '2', 'Eskola Katolika Sagrado Coração de Jesus - Ensinu Sekundariu', 2, '[{\"changed\": {\"fields\": [\"Instituisaun\"]}}]', 7, 1),
(20, '2026-11-29 17:49:09.524685', '4', 'Eskola Katolika Sagrado Coração de Jesus - Ensinu Primariu', 1, '[{\"added\": {}}]', 7, 1),
(21, '2026-11-29 17:51:09.213328', '5', 'Eskola Katolika Santa Maria Goretti - Jardin Infantil', 1, '[{\"added\": {}}]', 7, 1),
(22, '2026-11-29 17:52:28.482790', '2', 'Eskola Katólika Sagrado Coração de Jesus - Ensinu Sekundariu', 2, '[{\"changed\": {\"fields\": [\"Instituisaun\"]}}]', 7, 1),
(23, '2026-11-29 17:52:35.790466', '3', 'Eskola Katólika Sagrado Coração de Jesus - Ensinu Pre-Sekundariu', 2, '[{\"changed\": {\"fields\": [\"Instituisaun\"]}}]', 7, 1),
(24, '2026-11-29 17:52:43.882197', '4', 'Eskola Katólika Sagrado Coração de Jesus - Ensinu Primariu', 2, '[{\"changed\": {\"fields\": [\"Instituisaun\"]}}]', 7, 1),
(25, '2026-11-29 17:52:52.611895', '5', 'Eskola Katólika Santa Maria Goretti - Jardin Infantil', 2, '[{\"changed\": {\"fields\": [\"Instituisaun\"]}}]', 7, 1),
(26, '2026-11-29 18:00:38.055850', '1', 'Blog Portofóliu', 2, '[{\"changed\": {\"fields\": [\"Naran projetu\", \"Deskrisaun\"]}}]', 11, 1),
(27, '2026-11-29 18:11:41.491772', '2', 'Sistema Rejistrasaun Kursus Simples', 1, '[{\"added\": {}}]', 11, 1),
(28, '2026-11-29 18:12:14.989726', '2', 'Sistema Rejistrasaun Kursus Simples', 2, '[{\"changed\": {\"fields\": [\"Imajen\"]}}]', 11, 1),
(29, '2026-11-29 18:16:11.891652', '3', 'Replikasaun Sistema Informasaun Akademika', 1, '[{\"added\": {}}]', 11, 1),
(30, '2026-11-29 18:17:20.170710', '1', 'Délrio Silva Ximenes', 2, '[{\"changed\": {\"fields\": [\"Biografia\", \"Enderesu\", \"Telefone\"]}}]', 10, 1),
(31, '2026-11-29 23:31:48.858075', '1', 'Délrio Silva Ximenes', 2, '[{\"changed\": {\"fields\": [\"Titlu\"]}}]', 10, 1),
(32, '2026-11-29 23:43:48.717348', '4', 'Loja Laptop – Desktop E-Commerce Application', 1, '[{\"added\": {}}]', 11, 1),
(33, '2026-11-29 23:46:40.524548', '3', 'Replikasaun Sistema Informasaun Akademika', 2, '[{\"changed\": {\"fields\": [\"Deskrisaun\", \"Teknologia\"]}}]', 11, 1),
(34, '2026-11-29 23:46:58.594231', '2', 'Sistema Rejistrasaun Kursus Simples', 2, '[{\"changed\": {\"fields\": [\"Deskrisaun\"]}}]', 11, 1),
(35, '2026-11-29 23:47:29.260202', '1', 'Blog Portofóliu', 2, '[]', 11, 1),
(36, '2026-11-29 23:47:40.037197', '4', 'Loja Laptop – Desktop E-Commerce Application', 2, '[{\"changed\": {\"fields\": [\"Deskrisaun\"]}}]', 11, 1),
(37, '2026-11-29 23:48:19.130776', '1', 'Blog Portofóliu', 2, '[{\"changed\": {\"fields\": [\"Deskrisaun\"]}}]', 11, 1),
(38, '2026-11-29 23:48:56.502579', '4', 'Loja Laptop – Desktop E-Commerce Application', 2, '[{\"changed\": {\"fields\": [\"Teknologia\"]}}]', 11, 1),
(39, '2026-11-29 23:51:59.330961', '5', 'CRUD', 1, '[{\"added\": {}}]', 11, 1),
(40, '2026-11-29 23:56:51.881238', '6', 'Sistema Jestaun Kioske', 1, '[{\"added\": {}}]', 11, 1),
(41, '2026-11-29 23:57:30.705879', '3', 'Replikasaun Sistema Informasaun Akademika', 2, '[{\"changed\": {\"fields\": [\"Teknologia\"]}}]', 11, 1),
(42, '2026-11-29 23:57:57.882376', '3', 'Replikasaun Sistema Informasaun Akademika', 2, '[{\"changed\": {\"fields\": [\"Teknologia\"]}}]', 11, 1),
(43, '2026-12-01 01:04:09.149845', '1', 'Délrio Silva Ximenes', 2, '[{\"changed\": {\"fields\": [\"Imajen\"]}}]', 10, 1),
(44, '2026-12-01 01:04:29.538935', '6', 'Sistema Jestaun Kioske', 2, '[{\"changed\": {\"fields\": [\"Imajen\"]}}]', 11, 1),
(45, '2026-12-01 01:04:42.171123', '5', 'CRUD', 2, '[{\"changed\": {\"fields\": [\"Imajen\"]}}]', 11, 1),
(46, '2026-12-01 01:04:57.521019', '4', 'Loja Laptop – Desktop E-Commerce Application', 2, '[{\"changed\": {\"fields\": [\"Imajen\"]}}]', 11, 1),
(47, '2026-12-01 01:05:09.319656', '3', 'Replikasaun Sistema Informasaun Akademika', 2, '[{\"changed\": {\"fields\": [\"Imajen\"]}}]', 11, 1),
(48, '2026-12-01 01:05:35.974534', '2', 'Sistema Rejistrasaun Kursus Simples', 2, '[{\"changed\": {\"fields\": [\"Imajen\"]}}]', 11, 1),
(49, '2026-12-01 01:05:48.451793', '1', 'Blog Portofóliu', 2, '[{\"changed\": {\"fields\": [\"Imajen\"]}}]', 11, 1);

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(2, 'auth', 'group'),
(3, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(7, 'main', 'edukasaun'),
(8, 'main', 'experiensia'),
(9, 'main', 'kontaktu_mensajen'),
(10, 'main', 'perfil'),
(11, 'main', 'projetu'),
(12, 'main', 'skill'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2026-11-29 14:27:52.822557'),
(2, 'auth', '0001_initial', '2026-11-29 14:27:53.836334'),
(3, 'admin', '0001_initial', '2026-11-29 14:27:54.083278'),
(4, 'admin', '0002_logentry_remove_auto_add', '2026-11-29 14:27:54.091501'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2026-11-29 14:27:54.101008'),
(6, 'contenttypes', '0002_remove_content_type_name', '2026-11-29 14:27:54.206845'),
(7, 'auth', '0002_alter_permission_name_max_length', '2026-11-29 14:27:54.346138'),
(8, 'auth', '0003_alter_user_email_max_length', '2026-11-29 14:27:54.390871'),
(9, 'auth', '0004_alter_user_username_opts', '2026-11-29 14:27:54.400579'),
(10, 'auth', '0005_alter_user_last_login_null', '2026-11-29 14:27:54.491978'),
(11, 'auth', '0006_require_contenttypes_0002', '2026-11-29 14:27:54.496214'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2026-11-29 14:27:54.504039'),
(13, 'auth', '0008_alter_user_username_max_length', '2026-11-29 14:27:54.605057'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2026-11-29 14:27:54.707551'),
(15, 'auth', '0010_alter_group_name_max_length', '2026-11-29 14:27:54.745020'),
(16, 'auth', '0011_update_proxy_permissions', '2026-11-29 14:27:54.755482'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2026-11-29 14:27:54.857532'),
(18, 'main', '0001_initial', '2026-11-29 14:27:55.046819'),
(19, 'sessions', '0001_initial', '2026-11-29 14:27:55.093266'),
(20, 'main', '0002_projetu_teknologia', '2026-11-29 15:15:33.439351');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('62f7kjpq043zvwh42513bf4ebhrtrluj', '.eJxVjMsOwiAQRf-FtSHlOeDSvd9ABhikaiAp7cr479qkC93ec859sYDbWsM2aAlzZmcm2Ol3i5ge1HaQ79hunafe1mWOfFf4QQe_9kzPy-H-HVQc9VsnWyB6QEvKWBFRyQkQNaJJzjkblRY22xx19r7QRDqRKdIRGAApQLD3B-6NN-I:1xXfzR:Uq_KByyutEtjGamfl-oPhN1ktq8fO2FymnfZv4vTi_0', '2026-12-13 14:34:53.544310'),
('krcdskmf07mxkfo1piqqfobb0da801rt', '.eJxVjMsOwiAQRf-FtSHlOeDSvd9ABhikaiAp7cr479qkC93ec859sYDbWsM2aAlzZmcm2Ol3i5ge1HaQ79hunafe1mWOfFf4QQe_9kzPy-H-HVQc9VsnWyB6QEvKWBFRyQkQNaJJzjkblRY22xx19r7QRDqRKdIRGAApQLD3B-6NN-I:1xXg4D:yI0TW5jn5p1CI9_vJUwxDr9bS2HzjvlXemkEAyX6UV0', '2026-12-13 14:39:49.772998');

-- --------------------------------------------------------

--
-- Table structure for table `main_edukasaun`
--

CREATE TABLE `main_edukasaun` (
  `id` bigint NOT NULL,
  `instituisaun` varchar(150) NOT NULL,
  `nivel_edukasaun` varchar(100) NOT NULL,
  `tinan_hahu` int UNSIGNED NOT NULL,
  `tinan_remata` int UNSIGNED DEFAULT NULL
) ;

--
-- Dumping data for table `main_edukasaun`
--

INSERT INTO `main_edukasaun` (`id`, `instituisaun`, `nivel_edukasaun`, `tinan_hahu`, `tinan_remata`) VALUES
(1, 'Universidade Nasional Timor Lorosa\'e (UNTL)', 'Ensinu Superior', 2025, NULL),
(2, 'Eskola Katólika Sagrado Coração de Jesus', 'Ensinu Sekundariu', 2022, 2024),
(3, 'Eskola Katólika Sagrado Coração de Jesus', 'Ensinu Pre-Sekundariu', 2019, 2021),
(4, 'Eskola Katólika Sagrado Coração de Jesus', 'Ensinu Primariu', 2013, 2018),
(5, 'Eskola Katólika Santa Maria Goretti', 'Jardin Infantil', 2011, 2012);

-- --------------------------------------------------------

--
-- Table structure for table `main_experiensia`
--

CREATE TABLE `main_experiensia` (
  `id` bigint NOT NULL,
  `naran_kompania` varchar(150) NOT NULL,
  `pozisaun` varchar(100) NOT NULL,
  `data_hahu` date NOT NULL,
  `data_remata` date DEFAULT NULL,
  `deskrisaun` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `main_kontaktu_mensajen`
--

CREATE TABLE `main_kontaktu_mensajen` (
  `id` bigint NOT NULL,
  `naran` varchar(100) NOT NULL,
  `email` varchar(254) NOT NULL,
  `sujeitu` varchar(150) NOT NULL,
  `mensajen` longtext NOT NULL,
  `data_kriasaun` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `main_kontaktu_mensajen`
--

INSERT INTO `main_kontaktu_mensajen` (`id`, `naran`, `email`, `sujeitu`, `mensajen`, `data_kriasaun`) VALUES
(1, 'Délrio Silva Ximenes', 'domximenes3@gmail.com', 'Dadus lakon', 'Husu ba admin atu halo kontrolu masimu  tanba foin lalais ha\'u nia dadus pessoal lakon', '2026-11-29 15:53:19.105442'),
(2, 'Malale Varudo', 'malalevarudo@gmail.com', 'Hakarak Aprende ho ita', 'Ha\'u hare ona ita boot nia website portfolio, furak demais hodi nune\'e ha\'u hakarak aprende ho ita kona-ba web development', '2026-11-29 17:38:17.921573');

-- --------------------------------------------------------

--
-- Table structure for table `main_perfil`
--

CREATE TABLE `main_perfil` (
  `id` bigint NOT NULL,
  `naran_kompletu` varchar(100) NOT NULL,
  `imajen` varchar(100) NOT NULL,
  `titlu` varchar(100) NOT NULL,
  `introdusaun` longtext NOT NULL,
  `biografia` longtext NOT NULL,
  `data_moris` date DEFAULT NULL,
  `enderesu` varchar(200) NOT NULL,
  `email` varchar(254) NOT NULL,
  `telefone` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `main_perfil`
--

INSERT INTO `main_perfil` (`id`, `naran_kompletu`, `imajen`, `titlu`, `introdusaun`, `biografia`, `data_moris`, `enderesu`, `email`, `telefone`) VALUES
(1, 'Délrio Silva Ximenes', 'profile/file_00000000edc882079f4d05da098ab565.webp', 'Délrio Portofólio', 'Olá! Ha\'u mak Délrio Silva Ximenes, ne\'ebé hola knaar hanesan Junior Web Developer. Atualmente, ha\'u kontinua hela hau-nia estudu iha Universidade Nasional Timor Lorosa\'e (UNTL), ho interese no motivasaun boot iha área Teknolojia Informasaun, liuliu iha dezenvolvimentu website (Web Development), aplikasaun (Application Development), Artificial Intelligence and Machine Learning (AI/ML), no Internet of Things (IoT).', 'Naran kompletu: Délrio Silva Ximenes\r\nPozisaun: Junior Web Developer\r\nFatin-moris: Bidau-Tokobaru, Dili\r\nUniversidade: UNTL\r\nFakuldade: FEST\r\nDepartamentu: Enjenaria Informatika (DEI)\r\nKontijente: 2025\r\nKarakter: Disiplina, badinas, responsavel no gosta aprende\r\nInterese: Web Development, App Development, AI/ML no IOT', '2007-03-25', 'Bekora/Bemutin', '25028delriosilvaximenes@gmail.com', '+670 74595590');

-- --------------------------------------------------------

--
-- Table structure for table `main_projetu`
--

CREATE TABLE `main_projetu` (
  `id` bigint NOT NULL,
  `naran_projetu` varchar(50) NOT NULL,
  `deskrisaun` longtext NOT NULL,
  `imajen` varchar(100) NOT NULL,
  `link` varchar(200) NOT NULL,
  `teknologia` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `main_projetu`
--

INSERT INTO `main_projetu` (`id`, `naran_projetu`, `deskrisaun`, `imajen`, `link`, `teknologia`) VALUES
(1, 'Blog Portofóliu', 'Projetu ida-ne\'e mak plataforma dijitál atu fahe artigu, informasaun no koñesimentu kona-ba teknolojia, programasaun no esperiénsia aprendizajen ba visitante sira.', 'projects/Cuplikan_layar_2026-11-30_000723.webp', 'https://delriosjourney.blogspot.com/', 'HTML 5, CSS 3, Javascript no Blogger'),
(2, 'Sistema Rejistrasaun Kursus Simples', 'Projetu ida-ne\'e mak sistema rejistrasaun kursus atu fasilita rejistrasaun partisipante, jestaun dadus no organizasaun informasaun kursus ho maneira dijitál, simples no efisiente.', 'projects/code.webp', '', 'Java'),
(3, 'Replikasaun Sistema Informasaun Akademika', 'Projetu ida-ne\'e mak replikasaun sistema informasaun akademika atu fasilita jestaun dadus estudante, kursu no informasaun akademika ho maneira dijitál, simples no efisiente', 'projects/Cuplikan_layar_2026-11-30_031413.webp', '', 'HTML 5, CSS 3, Javascript, PHP no Bootstrap'),
(4, 'Loja Laptop – Desktop E-Commerce Application', 'Projetu ida-ne\'e mak aplikasaun desktop e-commerce atu fasilita prosesu sosa no fa\'an laptop, jestaun produtu, kliente no transasaun ho maneira dijitál, simples no efisiente.', 'projects/Cuplikan_layar_2026-11-30_083448.webp', '', 'Python, MySQL, PySide6 no Laragon'),
(5, 'CRUD', 'Projetu ida-ne\'e mak sistema jestaun dadus ne\'ebé permite utilizadór atu kria, haree, atualiza no muda estadu dadus ho maneira dijitál, simples no efisiente.', 'projects/Cuplikan_layar_2026-11-30_084955.webp', 'http://delrio-silva-ximenes.infinityfree.me/', 'HTML 5, CSS 3, Javascript, PHP no Laragon'),
(6, 'Sistema Jestaun Kioske', 'Projetu ida-ne\'e mak sistema dijitál atu fasilita jestaun produtu, kontrolu stok, rejistu vendas no relatóriu tranzasaun ho maneira simples, organizada no efisiente.', 'projects/Cuplikan_layar_2026-11-30_085526.webp', '', 'HTML 5, CSS 3, Javascript no Bootstrap');

-- --------------------------------------------------------

--
-- Table structure for table `main_skill`
--

CREATE TABLE `main_skill` (
  `id` bigint NOT NULL,
  `naran_skill` varchar(50) NOT NULL,
  `grau` int UNSIGNED NOT NULL
) ;

--
-- Dumping data for table `main_skill`
--

INSERT INTO `main_skill` (`id`, `naran_skill`, `grau`) VALUES
(1, 'Python', 90),
(2, 'HTML', 100),
(3, 'MySQL', 95),
(4, 'CSS', 70),
(5, 'Javascript', 60),
(6, 'PHP', 60),
(7, 'Java', 80);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indexes for table `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indexes for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indexes for table `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indexes for table `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indexes for table `main_edukasaun`
--
ALTER TABLE `main_edukasaun`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `main_experiensia`
--
ALTER TABLE `main_experiensia`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `main_kontaktu_mensajen`
--
ALTER TABLE `main_kontaktu_mensajen`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `main_perfil`
--
ALTER TABLE `main_perfil`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `main_projetu`
--
ALTER TABLE `main_projetu`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `main_skill`
--
ALTER TABLE `main_skill`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `main_edukasaun`
--
ALTER TABLE `main_edukasaun`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `main_experiensia`
--
ALTER TABLE `main_experiensia`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `main_kontaktu_mensajen`
--
ALTER TABLE `main_kontaktu_mensajen`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `main_perfil`
--
ALTER TABLE `main_perfil`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `main_projetu`
--
ALTER TABLE `main_projetu`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `main_skill`
--
ALTER TABLE `main_skill`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Constraints for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Constraints for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
