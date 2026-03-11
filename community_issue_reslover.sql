-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 19, 2026 at 05:13 AM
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
-- Database: `community_issue_reslover`
--

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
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
(25, 'Can add login', 7, 'add_login'),
(26, 'Can change login', 7, 'change_login'),
(27, 'Can delete login', 7, 'delete_login'),
(28, 'Can view login', 7, 'view_login'),
(29, 'Can add state', 8, 'add_state'),
(30, 'Can change state', 8, 'change_state'),
(31, 'Can delete state', 8, 'delete_state'),
(32, 'Can view state', 8, 'view_state'),
(33, 'Can add worker category', 9, 'add_workercategory'),
(34, 'Can change worker category', 9, 'change_workercategory'),
(35, 'Can delete worker category', 9, 'delete_workercategory'),
(36, 'Can view worker category', 9, 'view_workercategory'),
(37, 'Can add district', 10, 'add_district'),
(38, 'Can change district', 10, 'change_district'),
(39, 'Can delete district', 10, 'delete_district'),
(40, 'Can view district', 10, 'view_district'),
(41, 'Can add user register', 11, 'add_userregister'),
(42, 'Can change user register', 11, 'change_userregister'),
(43, 'Can delete user register', 11, 'delete_userregister'),
(44, 'Can view user register', 11, 'view_userregister'),
(45, 'Can add complaint', 12, 'add_complaint'),
(46, 'Can change complaint', 12, 'change_complaint'),
(47, 'Can delete complaint', 12, 'delete_complaint'),
(48, 'Can view complaint', 12, 'view_complaint'),
(49, 'Can add worker register', 13, 'add_workerregister'),
(50, 'Can change worker register', 13, 'change_workerregister'),
(51, 'Can delete worker register', 13, 'delete_workerregister'),
(52, 'Can view worker register', 13, 'view_workerregister'),
(53, 'Can add feedback', 14, 'add_feedback'),
(54, 'Can change feedback', 14, 'change_feedback'),
(55, 'Can delete feedback', 14, 'delete_feedback'),
(56, 'Can view feedback', 14, 'view_feedback');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$720000$BOzGeF0KS2Xy0527Bnq8xd$hIWH+ZpC5zRrLgIvIDVR7cnRi/+3DJ61xmlLqZdXiXw=', NULL, 1, 'admin', '', '', '', 1, 1, '2025-12-13 08:23:19.925508');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(12, 'myapp', 'complaint'),
(10, 'myapp', 'district'),
(14, 'myapp', 'feedback'),
(7, 'myapp', 'login'),
(8, 'myapp', 'state'),
(11, 'myapp', 'userregister'),
(9, 'myapp', 'workercategory'),
(13, 'myapp', 'workerregister'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2025-12-13 08:21:59.445142'),
(2, 'auth', '0001_initial', '2025-12-13 08:22:00.367822'),
(3, 'admin', '0001_initial', '2025-12-13 08:22:00.554189'),
(4, 'admin', '0002_logentry_remove_auto_add', '2025-12-13 08:22:00.569812'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2025-12-13 08:22:00.569812'),
(6, 'contenttypes', '0002_remove_content_type_name', '2025-12-13 08:22:00.724494'),
(7, 'auth', '0002_alter_permission_name_max_length', '2025-12-13 08:22:00.845562'),
(8, 'auth', '0003_alter_user_email_max_length', '2025-12-13 08:22:00.851869'),
(9, 'auth', '0004_alter_user_username_opts', '2025-12-13 08:22:00.867503'),
(10, 'auth', '0005_alter_user_last_login_null', '2025-12-13 08:22:00.929991'),
(11, 'auth', '0006_require_contenttypes_0002', '2025-12-13 08:22:00.947644'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2025-12-13 08:22:00.956486'),
(13, 'auth', '0008_alter_user_username_max_length', '2025-12-13 08:22:00.961287'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2025-12-13 08:22:00.976922'),
(15, 'auth', '0010_alter_group_name_max_length', '2025-12-13 08:22:01.008160'),
(16, 'auth', '0011_update_proxy_permissions', '2025-12-13 08:22:01.008160'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2025-12-13 08:22:01.023786'),
(18, 'myapp', '0001_initial', '2025-12-13 08:22:02.257564'),
(19, 'sessions', '0001_initial', '2025-12-13 08:22:02.335522'),
(20, 'myapp', '0002_alter_workerregister_place_alter_district_table_and_more', '2025-12-27 06:02:06.755443'),
(21, 'myapp', '0003_complaint_assigned_worker', '2025-12-27 10:24:41.379413'),
(22, 'myapp', '0004_feedback', '2026-01-03 10:22:06.156279');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('8ob4renbmt6xr9l7f5w9gc64kpbpkdcz', 'eyJhbmFtZSI6ImFkbWluIiwic2xvZ2lkIjoxfQ:1veRKk:lJ0rohEefFD_avKNgNr4TdOKjMt_uhHciRzNgLsVXz4', '2026-01-24 05:16:18.703180'),
('a4o0y0q8pbwtzw6zbs3l3ox3uiktkxh2', 'eyJhbmFtZSI6ImFkbWluIiwic2xvZ2lkIjoyLCJ1bmFtZSI6ImthdnlhMTIiLCJ1c2VyX2lkIjoxfQ:1vZRMo:NkUyK3tId6ApodkJqPI3H9E0waP4xt70KI4zBwRW5_s', '2026-01-10 10:17:46.996125'),
('vvblqaf7lfjfndhh3umrbysb0x3g3slj', 'eyJ3bmFtZSI6InJhaHVsMTIiLCJzbG9naWQiOjF9:1vq7fL:8avgtB7dMEDSYZqKtBy09hVxlPjHDiMHhSPdvWutvpo', '2026-02-25 10:41:51.899545');

-- --------------------------------------------------------

--
-- Table structure for table `myapp_complaint`
--

CREATE TABLE `myapp_complaint` (
  `complaint_id` int(11) NOT NULL,
  `subject` varchar(200) NOT NULL,
  `complaint` longtext NOT NULL,
  `place` varchar(255) DEFAULT NULL,
  `image` varchar(100) DEFAULT NULL,
  `status` varchar(20) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `district_id` int(11) DEFAULT NULL,
  `state_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `assigned_worker_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `myapp_complaint`
--

INSERT INTO `myapp_complaint` (`complaint_id`, `subject`, `complaint`, `place`, `image`, `status`, `created_at`, `district_id`, `state_id`, `user_id`, `category_id`, `assigned_worker_id`) VALUES
(1, 'Road Maintenance', 'fgthyh', 'kozhencherry', 'complaint_images/ca1.png', 'Resolved', '2025-12-27 10:19:33.551407', 1, 1, 1, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_district`
--

CREATE TABLE `tbl_district` (
  `district_id` int(11) NOT NULL,
  `district_name` varchar(100) NOT NULL,
  `state_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_district`
--

INSERT INTO `tbl_district` (`district_id`, `district_name`, `state_id`) VALUES
(1, 'Pathanamthitta', 1),
(2, 'kjg', 2);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_feedback`
--

CREATE TABLE `tbl_feedback` (
  `fd_id` int(11) NOT NULL,
  `date` datetime(6) NOT NULL,
  `feedback` longtext DEFAULT NULL,
  `reply` longtext DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_feedback`
--

INSERT INTO `tbl_feedback` (`fd_id`, `date`, `feedback`, `reply`, `user_id`) VALUES
(1, '2026-01-03 10:29:48.178221', 'Nice', 'thanks', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_login`
--

CREATE TABLE `tbl_login` (
  `login_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` longtext NOT NULL,
  `Usertype` varchar(50) NOT NULL,
  `status` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_login`
--

INSERT INTO `tbl_login` (`login_id`, `username`, `password`, `Usertype`, `status`) VALUES
(1, 'rahul12', 'rahul12', 'Worker', 'Approved'),
(2, 'kavya12', 'kavya12', 'User', 'Approved'),
(3, 'fathima12', 'fathima12', 'User', 'Approved'),
(4, 'yedhu12', 'yedhu12', 'Worker', 'Approved');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_state`
--

CREATE TABLE `tbl_state` (
  `state_id` int(11) NOT NULL,
  `state_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_state`
--

INSERT INTO `tbl_state` (`state_id`, `state_name`) VALUES
(1, 'kerala'),
(2, 'Tamilnadu');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_user`
--

CREATE TABLE `tbl_user` (
  `user_id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `phone` bigint(20) DEFAULT NULL,
  `email` varchar(50) NOT NULL,
  `address` longtext NOT NULL,
  `login_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_user`
--

INSERT INTO `tbl_user` (`user_id`, `name`, `phone`, `email`, `address`, `login_id`) VALUES
(1, 'kavya M', 8954123649, 'kavya@gmail.com', 'Kavya villa', 2),
(2, 'fathima', 9874123645, 'fathima@gmail.com', 'fathima villa', 3);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_worker`
--

CREATE TABLE `tbl_worker` (
  `worker_id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `email` varchar(50) NOT NULL,
  `address` longtext NOT NULL,
  `place` varchar(50) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `district_id` int(11) DEFAULT NULL,
  `login_id` int(11) NOT NULL,
  `state_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_worker`
--

INSERT INTO `tbl_worker` (`worker_id`, `name`, `phone`, `email`, `address`, `place`, `category_id`, `district_id`, `login_id`, `state_id`) VALUES
(1, 'Rahul M', '8954123640', 'rahul12@gmail.com', 'rahul villa', 'kozhencherry', 1, 1, 1, 1),
(2, 'Yedhu', '9645142032', 'yedhu@gmail.com', 'yedhu villa', 'Pathanamthitta', 1, 1, 4, 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_worker_category`
--

CREATE TABLE `tbl_worker_category` (
  `category_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_worker_category`
--

INSERT INTO `tbl_worker_category` (`category_id`, `name`, `description`) VALUES
(1, 'Road Maintenance', '');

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
-- Indexes for table `myapp_complaint`
--
ALTER TABLE `myapp_complaint`
  ADD PRIMARY KEY (`complaint_id`),
  ADD KEY `myapp_complaint_district_id_62016f20_fk_myapp_dis` (`district_id`),
  ADD KEY `myapp_complaint_state_id_04c1d7dd_fk_myapp_state_state_id` (`state_id`),
  ADD KEY `myapp_complaint_user_id_5c342b76_fk_tbl_user_user_id` (`user_id`),
  ADD KEY `myapp_complaint_category_id_56ffad34_fk_myapp_wor` (`category_id`),
  ADD KEY `myapp_complaint_assigned_worker_id_93536c2e_fk_tbl_worke` (`assigned_worker_id`);

--
-- Indexes for table `tbl_district`
--
ALTER TABLE `tbl_district`
  ADD PRIMARY KEY (`district_id`),
  ADD KEY `myapp_district_state_id_03331ad2_fk_myapp_state_state_id` (`state_id`);

--
-- Indexes for table `tbl_feedback`
--
ALTER TABLE `tbl_feedback`
  ADD PRIMARY KEY (`fd_id`),
  ADD KEY `tbl_feedback_user_id_3cb0c17a_fk_tbl_user_user_id` (`user_id`);

--
-- Indexes for table `tbl_login`
--
ALTER TABLE `tbl_login`
  ADD PRIMARY KEY (`login_id`);

--
-- Indexes for table `tbl_state`
--
ALTER TABLE `tbl_state`
  ADD PRIMARY KEY (`state_id`),
  ADD UNIQUE KEY `state_name` (`state_name`);

--
-- Indexes for table `tbl_user`
--
ALTER TABLE `tbl_user`
  ADD PRIMARY KEY (`user_id`),
  ADD KEY `tbl_user_login_id_c01ffcaf_fk_tbl_login_login_id` (`login_id`);

--
-- Indexes for table `tbl_worker`
--
ALTER TABLE `tbl_worker`
  ADD PRIMARY KEY (`worker_id`),
  ADD KEY `tbl_worker_category_id_ebc9e136_fk_myapp_wor` (`category_id`),
  ADD KEY `tbl_worker_district_id_da6c19c8_fk_myapp_district_district_id` (`district_id`),
  ADD KEY `tbl_worker_login_id_e6f193e8_fk_tbl_login_login_id` (`login_id`),
  ADD KEY `tbl_worker_state_id_67b3f001_fk_myapp_state_state_id` (`state_id`);

--
-- Indexes for table `tbl_worker_category`
--
ALTER TABLE `tbl_worker_category`
  ADD PRIMARY KEY (`category_id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

--
-- AUTO_INCREMENT for table `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `myapp_complaint`
--
ALTER TABLE `myapp_complaint`
  MODIFY `complaint_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tbl_district`
--
ALTER TABLE `tbl_district`
  MODIFY `district_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tbl_feedback`
--
ALTER TABLE `tbl_feedback`
  MODIFY `fd_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tbl_login`
--
ALTER TABLE `tbl_login`
  MODIFY `login_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tbl_state`
--
ALTER TABLE `tbl_state`
  MODIFY `state_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tbl_user`
--
ALTER TABLE `tbl_user`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tbl_worker`
--
ALTER TABLE `tbl_worker`
  MODIFY `worker_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tbl_worker_category`
--
ALTER TABLE `tbl_worker_category`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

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

--
-- Constraints for table `myapp_complaint`
--
ALTER TABLE `myapp_complaint`
  ADD CONSTRAINT `myapp_complaint_assigned_worker_id_93536c2e_fk_tbl_worke` FOREIGN KEY (`assigned_worker_id`) REFERENCES `tbl_worker` (`worker_id`),
  ADD CONSTRAINT `myapp_complaint_category_id_56ffad34_fk_myapp_wor` FOREIGN KEY (`category_id`) REFERENCES `tbl_worker_category` (`category_id`),
  ADD CONSTRAINT `myapp_complaint_district_id_62016f20_fk_myapp_dis` FOREIGN KEY (`district_id`) REFERENCES `tbl_district` (`district_id`),
  ADD CONSTRAINT `myapp_complaint_state_id_04c1d7dd_fk_myapp_state_state_id` FOREIGN KEY (`state_id`) REFERENCES `tbl_state` (`state_id`),
  ADD CONSTRAINT `myapp_complaint_user_id_5c342b76_fk_tbl_user_user_id` FOREIGN KEY (`user_id`) REFERENCES `tbl_user` (`user_id`);

--
-- Constraints for table `tbl_district`
--
ALTER TABLE `tbl_district`
  ADD CONSTRAINT `myapp_district_state_id_03331ad2_fk_myapp_state_state_id` FOREIGN KEY (`state_id`) REFERENCES `tbl_state` (`state_id`);

--
-- Constraints for table `tbl_feedback`
--
ALTER TABLE `tbl_feedback`
  ADD CONSTRAINT `tbl_feedback_user_id_3cb0c17a_fk_tbl_user_user_id` FOREIGN KEY (`user_id`) REFERENCES `tbl_user` (`user_id`);

--
-- Constraints for table `tbl_user`
--
ALTER TABLE `tbl_user`
  ADD CONSTRAINT `tbl_user_login_id_c01ffcaf_fk_tbl_login_login_id` FOREIGN KEY (`login_id`) REFERENCES `tbl_login` (`login_id`);

--
-- Constraints for table `tbl_worker`
--
ALTER TABLE `tbl_worker`
  ADD CONSTRAINT `tbl_worker_category_id_ebc9e136_fk_myapp_wor` FOREIGN KEY (`category_id`) REFERENCES `tbl_worker_category` (`category_id`),
  ADD CONSTRAINT `tbl_worker_district_id_da6c19c8_fk_myapp_district_district_id` FOREIGN KEY (`district_id`) REFERENCES `tbl_district` (`district_id`),
  ADD CONSTRAINT `tbl_worker_login_id_e6f193e8_fk_tbl_login_login_id` FOREIGN KEY (`login_id`) REFERENCES `tbl_login` (`login_id`),
  ADD CONSTRAINT `tbl_worker_state_id_67b3f001_fk_myapp_state_state_id` FOREIGN KEY (`state_id`) REFERENCES `tbl_state` (`state_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
