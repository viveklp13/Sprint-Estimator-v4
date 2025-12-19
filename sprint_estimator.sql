-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 10.123.0.78:3306
-- Generation Time: Dec 17, 2025 at 07:48 AM
-- Server version: 8.0.16
-- PHP Version: 8.2.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `udathu_sprint_estimator`
--

-- --------------------------------------------------------

--
-- Table structure for table `features`
--

CREATE TABLE `features` (
  `id` int(11) NOT NULL,
  `project_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `org_productivity` decimal(10,2) NOT NULL,
  `man_days_hours` decimal(10,2) NOT NULL,
  `total_story_points` decimal(10,2) DEFAULT '0.00',
  `total_man_days` decimal(10,2) DEFAULT '0.00',
  `estimated_start_date` date DEFAULT NULL,
  `target_end_date` date DEFAULT NULL,
  `actual_req_man_days` decimal(10,2) DEFAULT '0.00',
  `actual_design_man_days` decimal(10,2) DEFAULT '0.00',
  `actual_dev_man_days` decimal(10,2) DEFAULT '0.00',
  `actual_testing_man_days` decimal(10,2) DEFAULT '0.00',
  `actual_pm_man_days` decimal(10,2) DEFAULT '0.00',
  `actual_total_man_days` decimal(10,2) DEFAULT '0.00',
  `sit_defects` int(11) DEFAULT '0',
  `uat_defects` int(11) DEFAULT '0',
  `defect_removal_efficiency` decimal(5,2) DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci TABLESPACE `udathu_sprint_estimator`;

--
-- Dumping data for table `features`
--

INSERT INTO `features` (`id`, `project_id`, `name`, `org_productivity`, `man_days_hours`, `total_story_points`, `total_man_days`, `estimated_start_date`, `target_end_date`, `actual_req_man_days`, `actual_design_man_days`, `actual_dev_man_days`, `actual_testing_man_days`, `actual_pm_man_days`, `actual_total_man_days`, `sit_defects`, `uat_defects`, `defect_removal_efficiency`, `created_at`, `updated_at`) VALUES
(1, 1, 'Sprint 1', 1.15, 8.00, 10.06, 8.75, '2025-11-17', '2025-11-21', 4.38, 4.38, 9.25, 7.29, 4.38, 29.68, 8, 3, 72.73, '2025-12-12 15:51:02', '2025-12-16 05:27:51'),
(2, 1, 'Sprint 2', 1.15, 8.00, 17.25, 15.00, '2025-11-24', '2025-12-05', 7.50, 7.50, 16.25, 12.50, 7.50, 51.25, 15, 6, 71.43, '2025-12-12 15:51:55', '2025-12-12 15:55:00'),
(5, 1, 'Sprint 3', 1.15, 8.00, 11.50, 10.00, '2025-11-17', '2025-11-21', 5.00, 5.00, 9.38, 8.33, 5.00, 32.71, 1, 1, 50.00, '2025-12-12 19:29:02', '2025-12-12 19:30:16');

-- --------------------------------------------------------

--
-- Table structure for table `productivity_data`
--

CREATE TABLE `productivity_data` (
  `id` int(11) NOT NULL,
  `feature_id` int(11) NOT NULL,
  `story_id` int(11) NOT NULL,
  `hours_taken` decimal(10,2) NOT NULL,
  `efforts_man_days` decimal(10,2) NOT NULL,
  `actual_start_date` date DEFAULT NULL,
  `actual_end_date` date DEFAULT NULL,
  `is_completed` tinyint(1) DEFAULT '0',
  `productivity` decimal(10,4) DEFAULT '0.0000',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci TABLESPACE `udathu_sprint_estimator`;

--
-- Dumping data for table `productivity_data`
--

INSERT INTO `productivity_data` (`id`, `feature_id`, `story_id`, `hours_taken`, `efforts_man_days`, `actual_start_date`, `actual_end_date`, `is_completed`, `productivity`, `created_at`, `updated_at`) VALUES
(8, 2, 3, 60.00, 7.50, '0000-00-00', '0000-00-00', 1, 1.0615, '2025-12-12 15:56:01', '2025-12-12 15:56:01'),
(9, 2, 4, 50.00, 6.25, '0000-00-00', '0000-00-00', 0, 1.0615, '2025-12-12 15:56:01', '2025-12-12 15:56:01'),
(10, 2, 5, 20.00, 2.50, '0000-00-00', '0000-00-00', 1, 1.0615, '2025-12-12 15:56:01', '2025-12-12 15:56:01'),
(19, 5, 13, 75.00, 9.38, '0000-00-00', '0000-00-00', 1, 1.2267, '2025-12-12 19:30:16', '2025-12-12 19:30:16'),
(48, 1, 38, 42.00, 5.25, '0000-00-00', '0000-00-00', 1, 1.0876, '2025-12-16 05:32:41', '2025-12-16 05:32:41'),
(49, 1, 39, 32.00, 4.00, '0000-00-00', '0000-00-00', 1, 1.0876, '2025-12-16 05:32:41', '2025-12-16 05:32:41');

-- --------------------------------------------------------

--
-- Table structure for table `projects`
--

CREATE TABLE `projects` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci TABLESPACE `udathu_sprint_estimator`;

--
-- Dumping data for table `projects`
--

INSERT INTO `projects` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Deputy', '', '2025-12-12 15:50:10', '2025-12-12 15:50:10'),
(21, 'Aekatra', 'HRMS', '2025-12-16 09:30:43', '2025-12-16 09:30:43');

-- --------------------------------------------------------

--
-- Table structure for table `user_stories`
--

CREATE TABLE `user_stories` (
  `id` int(11) NOT NULL,
  `feature_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `hours` decimal(10,2) NOT NULL,
  `man_days` decimal(10,2) NOT NULL,
  `story_points` decimal(10,2) NOT NULL,
  `estimated_start_date` date DEFAULT NULL,
  `target_end_date` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci TABLESPACE `udathu_sprint_estimator`;

--
-- Dumping data for table `user_stories`
--

INSERT INTO `user_stories` (`id`, `feature_id`, `title`, `hours`, `man_days`, `story_points`, `estimated_start_date`, `target_end_date`, `created_at`) VALUES
(3, 2, 'Story 1', 55.00, 6.88, 7.91, '0000-00-00', '0000-00-00', '2025-12-12 15:51:55'),
(4, 2, 'Story 2', 45.00, 5.63, 6.47, '0000-00-00', '0000-00-00', '2025-12-12 15:51:55'),
(5, 2, 'Story 3', 20.00, 2.50, 2.88, '0000-00-00', '0000-00-00', '2025-12-12 15:51:55'),
(13, 5, 'Story 1', 80.00, 10.00, 11.50, '0000-00-00', '0000-00-00', '2025-12-12 19:29:02'),
(38, 1, 'Story 1', 40.00, 5.00, 5.75, '2025-11-17', '2025-11-21', '2025-12-16 05:26:10'),
(39, 1, 'Story 2', 30.00, 3.75, 4.31, '2025-11-17', '2025-11-21', '2025-12-16 05:26:10');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `features`
--
ALTER TABLE `features`
  ADD PRIMARY KEY (`id`),
  ADD KEY `project_id` (`project_id`);

--
-- Indexes for table `productivity_data`
--
ALTER TABLE `productivity_data`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_story_productivity` (`feature_id`,`story_id`),
  ADD KEY `story_id` (`story_id`);

--
-- Indexes for table `projects`
--
ALTER TABLE `projects`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_stories`
--
ALTER TABLE `user_stories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `feature_id` (`feature_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `features`
--
ALTER TABLE `features`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=58;

--
-- AUTO_INCREMENT for table `productivity_data`
--
ALTER TABLE `productivity_data`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=99;

--
-- AUTO_INCREMENT for table `projects`
--
ALTER TABLE `projects`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `user_stories`
--
ALTER TABLE `user_stories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=90;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `features`
--
ALTER TABLE `features`
  ADD CONSTRAINT `features_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `productivity_data`
--
ALTER TABLE `productivity_data`
  ADD CONSTRAINT `productivity_data_ibfk_1` FOREIGN KEY (`feature_id`) REFERENCES `features` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `productivity_data_ibfk_2` FOREIGN KEY (`story_id`) REFERENCES `user_stories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_stories`
--
ALTER TABLE `user_stories`
  ADD CONSTRAINT `user_stories_ibfk_1` FOREIGN KEY (`feature_id`) REFERENCES `features` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
