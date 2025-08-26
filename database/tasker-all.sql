-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 23, 2024 at 04:12 PM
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
-- Database: `tasker`
--
CREATE DATABASE IF NOT EXISTS `tasker` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `tasker`;

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `admin_name` varchar(100) NOT NULL,
  `admin_password` varchar(200) NOT NULL,
  `admin_mn` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `comment_s`
--

CREATE TABLE `comment_s` (
  `comment_id` int(11) NOT NULL,
  `Suggestion_id` int(11) DEFAULT NULL,
  `employee_id` int(11) DEFAULT NULL,
  `content` varchar(1000) NOT NULL,
  `upload_date` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `company`
--

CREATE TABLE `company` (
  `company_id` int(11) NOT NULL,
  `company_name` varchar(50) NOT NULL,
  `public_name` varchar(100) NOT NULL,
  `phone_number` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `profile_path` varchar(300) DEFAULT NULL,
  `job` varchar(100) NOT NULL,
  `about` varchar(200) DEFAULT NULL,
  `country` varchar(100) NOT NULL,
  `city` varchar(100) DEFAULT NULL,
  `state` tinyint(1) DEFAULT 1,
  `security_key` varchar(200) NOT NULL,
  `company_password` varchar(100) NOT NULL,
  `room_ID` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `company`
--

INSERT INTO `company` (`company_id`, `company_name`, `public_name`, `phone_number`, `email`, `profile_path`, `job`, `about`, `country`, `city`, `state`, `security_key`, `company_password`, `room_ID`) VALUES
(4, 'admin2', 'dfg', '23235', 'admin2@admin.com', NULL, 'drfgrg', NULL, 'Safari', NULL, 1, 'admin2123', '$2b$10$MnI2pyU.AL4gzlLN7cRmDOrj9doeowp4yog4KiTwhw/NNeb8QefgW', 'admin2d82e7ca09c'),
(5, 'admin1', 'company1', '34536456', 'company1@gmail.com', NULL, 'software', NULL, 'Edge', NULL, 1, 'admin1123', '$2b$10$KBRURefL3lxaLtYm5kd3ju/oOdUu8dutVxBney.qdE4xPlduzpDk2', 'admin100cde2a7d7');

-- --------------------------------------------------------

--
-- Table structure for table `company_clip`
--

CREATE TABLE `company_clip` (
  `clip_id` int(11) NOT NULL,
  `company_id` int(11) DEFAULT NULL,
  `title` varchar(300) DEFAULT NULL,
  `path` varchar(3000) DEFAULT NULL,
  `create_date` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `company_clip`
--

INSERT INTO `company_clip` (`clip_id`, `company_id`, `title`, `path`, `create_date`) VALUES
(1, 4, 'screen-recording-2024-6-14-6-46-41.webm', 'uploads\\company\\4\\clip', '2024-07-14 03:46:41'),
(2, 4, 'screen-recording-2024-6-18-17-23-30.webm', 'uploads\\company\\4\\clip', '2024-07-18 14:23:30'),
(3, 4, 'screen-recording-2024-6-20-16-5-53.webm', 'uploads\\company\\4\\clip', '2024-07-20 13:05:53'),
(4, 4, 'screen-recording-2024-6-20-17-47-40.webm', 'uploads\\company\\4\\clip', '2024-07-20 14:47:40');

-- --------------------------------------------------------

--
-- Table structure for table `company_note`
--

CREATE TABLE `company_note` (
  `note_id` int(11) NOT NULL,
  `content` varchar(5000) DEFAULT NULL,
  `create_date` date DEFAULT NULL,
  `company_id` int(11) DEFAULT NULL,
  `title` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `company_note`
--

INSERT INTO `company_note` (`note_id`, `content`, `create_date`, `company_id`, `title`) VALUES
(1, '<p>alalkjflkw woiejfowijelfkw ef wefg wge</p>', '2024-07-13', 4, 'alazy'),
(2, '<p>alalkjflkw woiejfowijelfkw ef wefg wge</p>', '2024-07-13', 4, 'alazy');

-- --------------------------------------------------------

--
-- Table structure for table `company_notification`
--

CREATE TABLE `company_notification` (
  `notification_id` int(11) NOT NULL,
  `company_id` int(11) DEFAULT NULL,
  `title` varchar(200) NOT NULL,
  `content` varchar(2000) NOT NULL,
  `send_date` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employee`
--

CREATE TABLE `employee` (
  `employee_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `company_id` int(11) DEFAULT NULL,
  `job_for` varchar(100) NOT NULL,
  `manager` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employee`
--

INSERT INTO `employee` (`employee_id`, `user_id`, `company_id`, `job_for`, `manager`) VALUES
(4, 116, 4, 'designer', 0),
(5, 117, 4, 'manager', 0),
(7, 113, 4, 'software', 0),
(8, 114, 4, 'designer', 0);

-- --------------------------------------------------------

--
-- Table structure for table `join_orders`
--

CREATE TABLE `join_orders` (
  `user_id` int(11) DEFAULT NULL,
  `company_id` int(11) DEFAULT NULL,
  `company_name` varchar(50) DEFAULT NULL,
  `job` varchar(100) DEFAULT NULL,
  `state` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `meeting`
--

CREATE TABLE `meeting` (
  `meet_id` varchar(200) NOT NULL,
  `creator` varchar(200) NOT NULL,
  `space_id` varchar(100) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `message_notification`
--

CREATE TABLE `message_notification` (
  `notification_id` int(11) NOT NULL,
  `reciever_id` int(11) DEFAULT NULL,
  `pri_room_id` varchar(100) DEFAULT NULL,
  `room_id` varchar(200) DEFAULT NULL,
  `ms_id` int(11) DEFAULT NULL,
  `pri_ms_id` int(11) DEFAULT NULL,
  `send_date` datetime NOT NULL,
  `state` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `phase_event`
--

CREATE TABLE `phase_event` (
  `event_id` int(11) NOT NULL,
  `phase_id` int(11) DEFAULT NULL,
  `title` varchar(100) NOT NULL,
  `description` varchar(1000) NOT NULL,
  `start_date` datetime NOT NULL,
  `end_date` datetime NOT NULL,
  `time_type` varchar(30) NOT NULL,
  `flag` varchar(40) NOT NULL,
  `state` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `plan_phase`
--

CREATE TABLE `plan_phase` (
  `phase_id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `description` mediumtext NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `state` varchar(20) NOT NULL,
  `project_id` varchar(200) NOT NULL,
  `phase_number` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `plan_phase`
--

INSERT INTO `plan_phase` (`phase_id`, `title`, `description`, `start_date`, `end_date`, `state`, `project_id`, `phase_number`) VALUES
(54, 'etheth', '<p>rthrthrth</p>', '2024-07-09', '2024-07-09', 'todo', '4744b7e90b0fdae0c7e7e', 1),
(55, 'rthrth', '<p>rthrthrth</p>', '2024-07-16', '2024-07-24', 'todo', '4744b7e90b0fdae0c7e7e', 2),
(56, 'gnfgnfgn', '<p>fgnfgn</p>', '2024-07-09', '2024-07-26', 'todo', '4744b7e90b0fdae0c7e7e', 3),
(57, 'gyjty', '<p>gnjfgnj</p>', '2024-07-16', '2024-07-24', 'todo', '44daf888dc925ba9d8fc8', 1),
(58, 'fddfh', '<p>dfdfgh</p>', '2024-07-07', '2024-07-16', 'todo', '44daf888dc925ba9d8fc8', 2),
(59, 'dfhdfh', '<p>dfhdfhnfgmn</p>', '2024-07-24', '2024-07-17', 'todo', '44daf888dc925ba9d8fc8', 3);

-- --------------------------------------------------------

--
-- Table structure for table `private_room`
--

CREATE TABLE `private_room` (
  `room_id` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pri_message_file`
--

CREATE TABLE `pri_message_file` (
  `ms_id` int(11) DEFAULT NULL,
  `path` varchar(300) NOT NULL,
  `type` varchar(50) NOT NULL,
  `size` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pri_room_message`
--

CREATE TABLE `pri_room_message` (
  `ms_id` int(11) NOT NULL,
  `sender_id` int(11) DEFAULT NULL,
  `reciever_id` int(11) DEFAULT NULL,
  `room_id` varchar(100) DEFAULT NULL,
  `send_date` datetime NOT NULL,
  `type` varchar(50) NOT NULL,
  `content` varchar(2000) NOT NULL,
  `state` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project`
--

CREATE TABLE `project` (
  `project_id` varchar(200) NOT NULL,
  `company_id` int(11) DEFAULT NULL,
  `project_manager` int(11) DEFAULT NULL,
  `title` varchar(100) NOT NULL,
  `description` mediumtext NOT NULL,
  `state` varchar(30) NOT NULL,
  `space_id` varchar(200) NOT NULL,
  `priority` varchar(50) DEFAULT 'normal',
  `assgin_phase` tinyint(1) DEFAULT 0,
  `phase_number` int(11) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `project`
--

INSERT INTO `project` (`project_id`, `company_id`, `project_manager`, `title`, `description`, `state`, `space_id`, `priority`, `assgin_phase`, `phase_number`, `start_date`, `end_date`) VALUES
('44daf888dc925ba9d8fc8', 4, 117, 'fghdf', '<p>dfhdfhn</p>', 'todo', '44daf888dc9', 'normal', 1, 3, '2024-07-16', '2024-07-17'),
('458d39140016c8786c2e5', 4, 113, 'er', '<p>t5t5t</p>', 'todo', '458d3914001', 'high', 0, 3, '2024-07-25', '2024-08-10'),
('4744b7e90b0fdae0c7e7e', 4, 113, 'ergerg', '<p>erger gergerg</p>', 'todo', '4744b7e90b0', 'normal', 1, 3, '2024-07-24', '2024-07-18');

-- --------------------------------------------------------

--
-- Table structure for table `project_file_44daf888dc925ba9d8fc8`
--

CREATE TABLE `project_file_44daf888dc925ba9d8fc8` (
  `file_id` int(11) NOT NULL,
  `file_path` varchar(2000) NOT NULL,
  `task_id` int(11) DEFAULT NULL,
  `project_id` varchar(200) NOT NULL DEFAULT '44daf888dc925ba9d8fc8',
  `employee_id` int(11) DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `type` varchar(50) NOT NULL,
  `upload_date` datetime DEFAULT NULL,
  `size` varchar(30) NOT NULL,
  `folder_id` int(11) NOT NULL,
  `kind` varchar(50) DEFAULT 'file'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `project_file_44daf888dc925ba9d8fc8`
--

INSERT INTO `project_file_44daf888dc925ba9d8fc8` (`file_id`, `file_path`, `task_id`, `project_id`, `employee_id`, `name`, `type`, `upload_date`, `size`, `folder_id`, `kind`) VALUES
(1, 'E:\\ملفاتي\\Server\\uploads\\company\\4\\space\\44daf888dc9\\project\\44daf888dc925ba9d8fc8\\cgnfgn\\work-environment.docx', NULL, '44daf888dc925ba9d8fc8', NULL, 'work-environment.docx', 'application/vnd.openxmlformats-officedocument.word', '2024-07-20 13:00:10', '7232687', 2, 'file');

-- --------------------------------------------------------

--
-- Table structure for table `project_file_48dcc4588bbbdbc2539a6`
--

CREATE TABLE `project_file_48dcc4588bbbdbc2539a6` (
  `file_id` int(11) NOT NULL,
  `file_path` varchar(2000) NOT NULL,
  `task_id` int(11) DEFAULT NULL,
  `project_id` varchar(200) NOT NULL DEFAULT '48dcc4588bbbdbc2539a6',
  `employee_id` int(11) DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `type` varchar(50) NOT NULL,
  `upload_date` datetime DEFAULT NULL,
  `size` varchar(30) NOT NULL,
  `folder_id` int(11) NOT NULL,
  `kind` varchar(50) DEFAULT 'file'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_file_458d39140016c8786c2e5`
--

CREATE TABLE `project_file_458d39140016c8786c2e5` (
  `file_id` int(11) NOT NULL,
  `file_path` varchar(2000) NOT NULL,
  `task_id` int(11) DEFAULT NULL,
  `project_id` varchar(200) NOT NULL DEFAULT '458d39140016c8786c2e5',
  `employee_id` int(11) DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `type` varchar(50) NOT NULL,
  `upload_date` datetime DEFAULT NULL,
  `size` varchar(30) NOT NULL,
  `folder_id` int(11) NOT NULL,
  `kind` varchar(50) DEFAULT 'file'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `project_file_458d39140016c8786c2e5`
--

INSERT INTO `project_file_458d39140016c8786c2e5` (`file_id`, `file_path`, `task_id`, `project_id`, `employee_id`, `name`, `type`, `upload_date`, `size`, `folder_id`, `kind`) VALUES
(1, 'E:\\ملفاتي\\Server\\uploads\\company\\4\\space\\458d3914001\\project\\458d39140016c8786c2e5\\public\\work-environment.docx', NULL, '458d39140016c8786c2e5', NULL, 'work-environment.docx', 'application/vnd.openxmlformats-officedocument.word', '2024-07-21 07:07:31', '7232928', 1, 'file'),
(3, 'E:\\ملفاتي\\Server\\uploads\\company\\4\\space\\458d3914001\\project\\458d39140016c8786c2e5\\public\\final-doc-20-07-2023-1--.docx', NULL, '458d39140016c8786c2e5', NULL, 'final-doc-20-07-2023-1--.docx', 'application/vnd.openxmlformats-officedocument.word', '2024-07-21 07:07:31', '7954960', 1, 'file');

-- --------------------------------------------------------

--
-- Table structure for table `project_file_489ca3503f7ec587261e9`
--

CREATE TABLE `project_file_489ca3503f7ec587261e9` (
  `file_id` int(11) NOT NULL,
  `file_path` varchar(2000) NOT NULL,
  `task_id` int(11) DEFAULT NULL,
  `project_id` varchar(200) NOT NULL DEFAULT '489ca3503f7ec587261e9',
  `employee_id` int(11) DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `type` varchar(50) NOT NULL,
  `upload_date` datetime DEFAULT NULL,
  `size` varchar(30) NOT NULL,
  `folder_id` int(11) NOT NULL,
  `kind` varchar(50) DEFAULT 'file'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_file_4744b7e90b0fdae0c7e7e`
--

CREATE TABLE `project_file_4744b7e90b0fdae0c7e7e` (
  `file_id` int(11) NOT NULL,
  `file_path` varchar(2000) NOT NULL,
  `task_id` int(11) DEFAULT NULL,
  `project_id` varchar(200) NOT NULL DEFAULT '4744b7e90b0fdae0c7e7e',
  `employee_id` int(11) DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `type` varchar(50) NOT NULL,
  `upload_date` datetime DEFAULT NULL,
  `size` varchar(30) NOT NULL,
  `folder_id` int(11) NOT NULL,
  `kind` varchar(50) DEFAULT 'file'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `project_file_4744b7e90b0fdae0c7e7e`
--

INSERT INTO `project_file_4744b7e90b0fdae0c7e7e` (`file_id`, `file_path`, `task_id`, `project_id`, `employee_id`, `name`, `type`, `upload_date`, `size`, `folder_id`, `kind`) VALUES
(1, 'E:\\ملفاتي\\Server\\uploads\\company\\4\\space\\4744b7e90b0\\project\\4744b7e90b0fdae0c7e7e\\public\\dfdrg\\1_yhv2oc8-an0w1zn2frvwvw.png', NULL, '4744b7e90b0fdae0c7e7e', NULL, '1_yhv2oc8-an0w1zn2frvwvw.png', 'image/png', '2024-07-18 14:46:45', '37371', 3, 'file');

-- --------------------------------------------------------

--
-- Table structure for table `project_folder_44daf888dc925ba9d8fc8`
--

CREATE TABLE `project_folder_44daf888dc925ba9d8fc8` (
  `folder_id` int(11) NOT NULL,
  `project_id` varchar(200) NOT NULL DEFAULT '44daf888dc925ba9d8fc8',
  `folder_path` varchar(2000) NOT NULL,
  `name` varchar(200) NOT NULL,
  `create_date` datetime NOT NULL,
  `parent` int(11) DEFAULT NULL,
  `kind` varchar(50) DEFAULT 'folder'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `project_folder_44daf888dc925ba9d8fc8`
--

INSERT INTO `project_folder_44daf888dc925ba9d8fc8` (`folder_id`, `project_id`, `folder_path`, `name`, `create_date`, `parent`, `kind`) VALUES
(1, '44daf888dc925ba9d8fc8', 'uploads\\company\\4\\space\\44daf888dc9\\project\\44daf888dc925ba9d8fc8\\public', 'public', '2024-07-20 15:52:56', NULL, 'folder'),
(2, '44daf888dc925ba9d8fc8', 'uploads\\company\\4\\space\\44daf888dc9\\project\\44daf888dc925ba9d8fc8\\cgnfgn', 'cgnfgn', '2024-07-20 12:59:49', NULL, 'folder');

-- --------------------------------------------------------

--
-- Table structure for table `project_folder_48dcc4588bbbdbc2539a6`
--

CREATE TABLE `project_folder_48dcc4588bbbdbc2539a6` (
  `folder_id` int(11) NOT NULL,
  `project_id` varchar(200) NOT NULL DEFAULT '48dcc4588bbbdbc2539a6',
  `folder_path` varchar(2000) NOT NULL,
  `name` varchar(200) NOT NULL,
  `create_date` datetime NOT NULL,
  `parent` int(11) DEFAULT NULL,
  `kind` varchar(50) DEFAULT 'folder'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_folder_458d39140016c8786c2e5`
--

CREATE TABLE `project_folder_458d39140016c8786c2e5` (
  `folder_id` int(11) NOT NULL,
  `project_id` varchar(200) NOT NULL DEFAULT '458d39140016c8786c2e5',
  `folder_path` varchar(2000) NOT NULL,
  `name` varchar(200) NOT NULL,
  `create_date` datetime NOT NULL,
  `parent` int(11) DEFAULT NULL,
  `kind` varchar(50) DEFAULT 'folder'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `project_folder_458d39140016c8786c2e5`
--

INSERT INTO `project_folder_458d39140016c8786c2e5` (`folder_id`, `project_id`, `folder_path`, `name`, `create_date`, `parent`, `kind`) VALUES
(1, '458d39140016c8786c2e5', 'uploads\\company\\4\\space\\458d3914001\\project\\458d39140016c8786c2e5\\public', 'public', '2024-07-21 10:06:34', NULL, 'folder'),
(2, '458d39140016c8786c2e5', 'uploads\\company\\4\\space\\458d3914001\\project\\458d39140016c8786c2e5\\erverb', 'erverb', '2024-07-21 07:07:05', NULL, 'folder');

-- --------------------------------------------------------

--
-- Table structure for table `project_folder_489ca3503f7ec587261e9`
--

CREATE TABLE `project_folder_489ca3503f7ec587261e9` (
  `folder_id` int(11) NOT NULL,
  `project_id` varchar(200) NOT NULL DEFAULT '489ca3503f7ec587261e9',
  `folder_path` varchar(2000) NOT NULL,
  `name` varchar(200) NOT NULL,
  `create_date` datetime NOT NULL,
  `parent` int(11) DEFAULT NULL,
  `kind` varchar(50) DEFAULT 'folder'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_folder_4744b7e90b0fdae0c7e7e`
--

CREATE TABLE `project_folder_4744b7e90b0fdae0c7e7e` (
  `folder_id` int(11) NOT NULL,
  `project_id` varchar(200) NOT NULL DEFAULT '4744b7e90b0fdae0c7e7e',
  `folder_path` varchar(2000) NOT NULL,
  `name` varchar(200) NOT NULL,
  `create_date` datetime NOT NULL,
  `parent` int(11) DEFAULT NULL,
  `kind` varchar(50) DEFAULT 'folder'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `project_folder_4744b7e90b0fdae0c7e7e`
--

INSERT INTO `project_folder_4744b7e90b0fdae0c7e7e` (`folder_id`, `project_id`, `folder_path`, `name`, `create_date`, `parent`, `kind`) VALUES
(1, '4744b7e90b0fdae0c7e7e', 'uploads\\company\\4\\space\\4744b7e90b0\\project\\4744b7e90b0fdae0c7e7e\\public', 'public', '2024-07-18 17:41:32', NULL, 'folder'),
(2, '4744b7e90b0fdae0c7e7e', 'uploads\\company\\4\\space\\4744b7e90b0\\project\\4744b7e90b0fdae0c7e7e\\sxdfvbsfdb', 'sxdfvbsfdb', '2024-07-18 14:46:10', NULL, 'folder'),
(3, '4744b7e90b0fdae0c7e7e', 'uploads\\company\\4\\space\\4744b7e90b0\\project\\4744b7e90b0fdae0c7e7e\\public\\dfdrg', 'dfdrg', '2024-07-18 14:46:27', 1, 'folder');

-- --------------------------------------------------------

--
-- Table structure for table `project_pull_request_44daf888dc925ba9d8fc8`
--

CREATE TABLE `project_pull_request_44daf888dc925ba9d8fc8` (
  `pull_id` varchar(50) DEFAULT NULL,
  `file_path` varchar(2000) NOT NULL,
  `name` varchar(100) NOT NULL,
  `type` varchar(50) NOT NULL,
  `upload_date` datetime DEFAULT NULL,
  `size` varchar(30) NOT NULL,
  `kind` varchar(50) DEFAULT 'file'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_pull_request_48dcc4588bbbdbc2539a6`
--

CREATE TABLE `project_pull_request_48dcc4588bbbdbc2539a6` (
  `pull_id` varchar(50) DEFAULT NULL,
  `file_path` varchar(2000) NOT NULL,
  `name` varchar(100) NOT NULL,
  `type` varchar(50) NOT NULL,
  `upload_date` datetime DEFAULT NULL,
  `size` varchar(30) NOT NULL,
  `kind` varchar(50) DEFAULT 'file'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_pull_request_458d39140016c8786c2e5`
--

CREATE TABLE `project_pull_request_458d39140016c8786c2e5` (
  `pull_id` varchar(50) DEFAULT NULL,
  `file_path` varchar(2000) NOT NULL,
  `name` varchar(100) NOT NULL,
  `type` varchar(50) NOT NULL,
  `upload_date` datetime DEFAULT NULL,
  `size` varchar(30) NOT NULL,
  `kind` varchar(50) DEFAULT 'file'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_pull_request_489ca3503f7ec587261e9`
--

CREATE TABLE `project_pull_request_489ca3503f7ec587261e9` (
  `pull_id` varchar(50) DEFAULT NULL,
  `file_path` varchar(2000) NOT NULL,
  `name` varchar(100) NOT NULL,
  `type` varchar(50) NOT NULL,
  `upload_date` datetime DEFAULT NULL,
  `size` varchar(30) NOT NULL,
  `kind` varchar(50) DEFAULT 'file'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_pull_request_4744b7e90b0fdae0c7e7e`
--

CREATE TABLE `project_pull_request_4744b7e90b0fdae0c7e7e` (
  `pull_id` varchar(50) DEFAULT NULL,
  `file_path` varchar(2000) NOT NULL,
  `name` varchar(100) NOT NULL,
  `type` varchar(50) NOT NULL,
  `upload_date` datetime DEFAULT NULL,
  `size` varchar(30) NOT NULL,
  `kind` varchar(50) DEFAULT 'file'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_pull_request_46399776fb87c355e5b5b`
--

CREATE TABLE `project_pull_request_46399776fb87c355e5b5b` (
  `pull_id` varchar(50) DEFAULT NULL,
  `file_path` varchar(2000) NOT NULL,
  `name` varchar(100) NOT NULL,
  `type` varchar(50) NOT NULL,
  `upload_date` datetime DEFAULT NULL,
  `size` varchar(30) NOT NULL,
  `kind` varchar(50) DEFAULT 'file'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_setting_44daf888dc925ba9d8fc8`
--

CREATE TABLE `project_setting_44daf888dc925ba9d8fc8` (
  `employee_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_setting_48dcc4588bbbdbc2539a6`
--

CREATE TABLE `project_setting_48dcc4588bbbdbc2539a6` (
  `employee_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_setting_458d39140016c8786c2e5`
--

CREATE TABLE `project_setting_458d39140016c8786c2e5` (
  `employee_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_setting_489ca3503f7ec587261e9`
--

CREATE TABLE `project_setting_489ca3503f7ec587261e9` (
  `employee_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_setting_4744b7e90b0fdae0c7e7e`
--

CREATE TABLE `project_setting_4744b7e90b0fdae0c7e7e` (
  `employee_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_tag`
--

CREATE TABLE `project_tag` (
  `project_id` varchar(200) DEFAULT NULL,
  `tag_name` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `project_tag`
--

INSERT INTO `project_tag` (`project_id`, `tag_name`) VALUES
('4744b7e90b0fdae0c7e7e', 'fbdfb'),
('4744b7e90b0fdae0c7e7e', 'ko;\\'),
('44daf888dc925ba9d8fc8', 'dfgbg'),
('458d39140016c8786c2e5', 'tg5h');

-- --------------------------------------------------------

--
-- Table structure for table `pro_message_file`
--

CREATE TABLE `pro_message_file` (
  `ms_id` int(11) DEFAULT NULL,
  `path` varchar(300) NOT NULL,
  `type` varchar(50) NOT NULL,
  `size` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pro_room_member`
--

CREATE TABLE `pro_room_member` (
  `room_id` varchar(200) DEFAULT NULL,
  `employee_id` int(11) DEFAULT NULL,
  `state` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pro_room_message`
--

CREATE TABLE `pro_room_message` (
  `ms_id` int(11) NOT NULL,
  `room_id` varchar(200) DEFAULT NULL,
  `employee_id` int(11) DEFAULT NULL,
  `send_date` datetime NOT NULL,
  `ms_type` varchar(50) NOT NULL,
  `content` varchar(2000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pull_request`
--

CREATE TABLE `pull_request` (
  `pull_id` varchar(50) NOT NULL,
  `pull_date` date DEFAULT NULL,
  `description` varchar(5000) DEFAULT NULL,
  `task_id` int(11) DEFAULT NULL,
  `project_id` varchar(200) DEFAULT NULL,
  `employee_id` int(11) DEFAULT NULL,
  `is_accepted` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pull_request_44daf888dc9`
--

CREATE TABLE `pull_request_44daf888dc9` (
  `pull_id` varchar(50) NOT NULL,
  `pull_date` date DEFAULT NULL,
  `description` varchar(5000) DEFAULT NULL,
  `task_id` varchar(50) DEFAULT NULL,
  `project_id` varchar(200) NOT NULL,
  `employee_id` int(11) DEFAULT NULL,
  `is_accepted` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pull_request_48dcc4588bb`
--

CREATE TABLE `pull_request_48dcc4588bb` (
  `pull_id` varchar(50) NOT NULL,
  `pull_date` date DEFAULT NULL,
  `description` varchar(5000) DEFAULT NULL,
  `task_id` varchar(50) DEFAULT NULL,
  `project_id` varchar(200) NOT NULL,
  `employee_id` int(11) DEFAULT NULL,
  `is_accepted` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pull_request_458d3914001`
--

CREATE TABLE `pull_request_458d3914001` (
  `pull_id` varchar(50) NOT NULL,
  `pull_date` date DEFAULT NULL,
  `description` varchar(5000) DEFAULT NULL,
  `task_id` varchar(50) DEFAULT NULL,
  `project_id` varchar(200) NOT NULL,
  `employee_id` int(11) DEFAULT NULL,
  `is_accepted` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pull_request_489ca3503f7`
--

CREATE TABLE `pull_request_489ca3503f7` (
  `pull_id` varchar(50) NOT NULL,
  `pull_date` date DEFAULT NULL,
  `description` varchar(5000) DEFAULT NULL,
  `task_id` varchar(50) DEFAULT NULL,
  `project_id` varchar(200) NOT NULL,
  `employee_id` int(11) DEFAULT NULL,
  `is_accepted` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pull_request_4744b7e90b0`
--

CREATE TABLE `pull_request_4744b7e90b0` (
  `pull_id` varchar(50) NOT NULL,
  `pull_date` date DEFAULT NULL,
  `description` varchar(5000) DEFAULT NULL,
  `task_id` varchar(50) DEFAULT NULL,
  `project_id` varchar(200) NOT NULL,
  `employee_id` int(11) DEFAULT NULL,
  `is_accepted` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `room`
--

CREATE TABLE `room` (
  `room_id` varchar(200) NOT NULL,
  `space_id` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `secrect_key`
--

CREATE TABLE `secrect_key` (
  `company_name` varchar(100) DEFAULT NULL,
  `company_secret_key` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `secrect_key`
--

INSERT INTO `secrect_key` (`company_name`, `company_secret_key`) VALUES
('admin', NULL),
('admin', '12345'),
('admin', '34565'),
('admin', '45646'),
('admin123', 'admin12312'),
('alazy', 'alazy123'),
('alazy1', 'alazy1123'),
('adminaa', 'adminaa123'),
('asdsf', 'asdsf123'),
('admin1', 'admin1123'),
('admin2', 'admin2123');

-- --------------------------------------------------------

--
-- Table structure for table `space`
--

CREATE TABLE `space` (
  `space_id` varchar(100) NOT NULL,
  `company_id` int(11) DEFAULT NULL,
  `title` varchar(200) NOT NULL,
  `description` varchar(500) DEFAULT NULL,
  `icon` varchar(1000) DEFAULT NULL,
  `icon_text` char(1) DEFAULT NULL,
  `icon_path` varchar(500) DEFAULT NULL,
  `archived` tinyint(1) DEFAULT 0,
  `color` char(50) NOT NULL,
  `room_id` varchar(150) NOT NULL,
  `isLocked` tinyint(1) NOT NULL DEFAULT 0,
  `manager` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `space`
--

INSERT INTO `space` (`space_id`, `company_id`, `title`, `description`, `icon`, `icon_text`, `icon_path`, `archived`, `color`, `room_id`, `isLocked`, `manager`) VALUES
('44daf888dc9', 4, 'space1', 'rthrth', NULL, 's', NULL, 0, 'cu-project-avatar__space-bg-black', '44daf888dc94a1bd9ef69', 0, 8),
('458d3914001', 4, 'spce2', 'vervew', NULL, 's', NULL, 0, 'cu-project-avatar__space-bg-black', '458d39140018305875349', 0, NULL),
('4744b7e90b0', 4, 'rdgrgreg', 'erherh', '<div class=\"ng-fa-icon cu-avatar-picker__font-icon\"><svg role=\"img\" aria-hidden=\"true\" focusable=\"false\" data-prefix=\"fas\" data-icon=\"address-book\" class=\"svg-inline--fa fa-address-book fa-1x\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"currentColor\" d=\"M96 0C60.7 0 32 28.7 32 64V448c0 35.3 28.7 64 64 64H384c35.3 0 64-28.7 64-64V64c0-35.3-28.7-64-64-64H96zM208 288h64c44.2 0 80 35.8 80 80c0 8.8-7.2 16-16 16H144c-8.8 0-16-7.2-16-16c0-44.2 35.8-80 80-80zm-32-96a64 64 0 1 1 128 0 64 64 0 1 1 -128 0zM512 80c0-8.8-7.2-16-16-16s-16 7.2-16 16v64c0 8.8 7.2 16 16 16s16-7.2 16-16V80zM496 192c-8.8 0-16 7.2-16 16v64c0 8.8 7.2 16 16 16s16-7.2 16-16V208c0-8.8-7.2-16-16-16zm16 144c0-8.8-7.2-16-16-16s-16 7.2-16 16v64c0 8.8 7.2 16 16 16s16-7.2 16-16V336z\"></path></svg></div>', NULL, NULL, 0, 'cu-project-avatar__space-bg-neon-blue', '4744b7e90b0c9d4830f60', 0, 7);

-- --------------------------------------------------------

--
-- Table structure for table `space_manager_role`
--

CREATE TABLE `space_manager_role` (
  `space_id` varchar(100) DEFAULT NULL,
  `employee_id` int(11) DEFAULT NULL,
  `rename_space` tinyint(1) DEFAULT 1,
  `space_description` tinyint(1) DEFAULT 1,
  `space_icon` tinyint(1) DEFAULT 1,
  `add_member` tinyint(1) DEFAULT 1,
  `remove_member` tinyint(1) DEFAULT 1,
  `add_project` tinyint(1) DEFAULT 1,
  `remove_project` tinyint(1) DEFAULT 1,
  `edit_project` tinyint(1) DEFAULT 1,
  `setting_project` tinyint(1) DEFAULT 1,
  `block_user` tinyint(1) DEFAULT 1,
  `lock_user` tinyint(1) DEFAULT 1,
  `lock_chat` tinyint(1) DEFAULT 1,
  `remove_post` tinyint(1) DEFAULT 1,
  `prevent_post` tinyint(1) DEFAULT 1,
  `lock_post` tinyint(1) DEFAULT 1,
  `number_post` tinyint(1) DEFAULT 1,
  `remove_poll` tinyint(1) DEFAULT 1,
  `prevent_poll` tinyint(1) DEFAULT 1,
  `lock_poll` tinyint(1) DEFAULT 1,
  `number_poll` tinyint(1) DEFAULT 1,
  `assign_task` tinyint(1) DEFAULT 1,
  `remove_task` tinyint(1) DEFAULT 1,
  `edit_task` tinyint(1) DEFAULT 1,
  `setting_task` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `space_manager_role`
--

INSERT INTO `space_manager_role` (`space_id`, `employee_id`, `rename_space`, `space_description`, `space_icon`, `add_member`, `remove_member`, `add_project`, `remove_project`, `edit_project`, `setting_project`, `block_user`, `lock_user`, `lock_chat`, `remove_post`, `prevent_post`, `lock_post`, `number_post`, `remove_poll`, `prevent_poll`, `lock_poll`, `number_poll`, `assign_task`, `remove_task`, `edit_task`, `setting_task`) VALUES
('4744b7e90b0', 7, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1),
('44daf888dc9', 8, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1),
('458d3914001', NULL, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `space_members`
--

CREATE TABLE `space_members` (
  `space_id` varchar(100) DEFAULT NULL,
  `employee_id` int(11) DEFAULT NULL,
  `last_readed_msg` int(11) DEFAULT NULL,
  `is_blocked` tinyint(1) NOT NULL DEFAULT 0,
  `is_locked` tinyint(1) NOT NULL DEFAULT 0,
  `show_project_files` tinyint(1) NOT NULL DEFAULT 1,
  `pull_request` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `space_members`
--

INSERT INTO `space_members` (`space_id`, `employee_id`, `last_readed_msg`, `is_blocked`, `is_locked`, `show_project_files`, `pull_request`) VALUES
('4744b7e90b0', 4, NULL, 1, 0, 1, 1),
('4744b7e90b0', 5, NULL, 0, 0, 1, 1),
('4744b7e90b0', 7, NULL, 0, 0, 1, 1),
('44daf888dc9', 4, NULL, 0, 0, 1, 1),
('44daf888dc9', 5, NULL, 0, 0, 1, 1),
('44daf888dc9', 7, NULL, 0, 0, 1, 1),
('44daf888dc9', 8, NULL, 0, 0, 1, 1),
('458d3914001', 7, NULL, 0, 0, 1, 1),
('458d3914001', 5, NULL, 0, 0, 1, 1),
('458d3914001', 4, NULL, 0, 0, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `space_message_44daf888dc9`
--

CREATE TABLE `space_message_44daf888dc9` (
  `ms_id` int(11) NOT NULL,
  `room_id` varchar(150) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `company_id` int(11) DEFAULT NULL,
  `send_date` date NOT NULL,
  `send_time` varchar(50) NOT NULL,
  `ms_type` varchar(50) NOT NULL DEFAULT 'text',
  `conten` varchar(3000) NOT NULL,
  `size` varchar(30) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `space_message_44daf888dc9`
--

INSERT INTO `space_message_44daf888dc9` (`ms_id`, `room_id`, `user_id`, `company_id`, `send_date`, `send_time`, `ms_type`, `conten`, `size`, `name`) VALUES
(1, '44daf888dc94a1bd9ef69', NULL, 4, '2024-07-20', '3:54:12 PM', 'text', 'rthrthrth', NULL, NULL),
(2, '44daf888dc94a1bd9ef69', NULL, 4, '2024-07-20', '3:54:16 PM', 'text', 'uioyuo', NULL, NULL),
(3, '44daf888dc94a1bd9ef69', 113, NULL, '2024-07-20', '3:55:09 PM', 'text', 'fthrth', NULL, NULL),
(4, '44daf888dc94a1bd9ef69', 113, NULL, '2024-07-20', '3:55:31 PM', 'text', 'thth', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `space_message_48dcc4588bb`
--

CREATE TABLE `space_message_48dcc4588bb` (
  `ms_id` int(11) NOT NULL,
  `room_id` varchar(150) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `company_id` int(11) DEFAULT NULL,
  `send_date` date NOT NULL,
  `send_time` varchar(50) NOT NULL,
  `ms_type` varchar(50) NOT NULL DEFAULT 'text',
  `conten` varchar(3000) NOT NULL,
  `size` varchar(30) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `space_message_458d3914001`
--

CREATE TABLE `space_message_458d3914001` (
  `ms_id` int(11) NOT NULL,
  `room_id` varchar(150) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `company_id` int(11) DEFAULT NULL,
  `send_date` date NOT NULL,
  `send_time` varchar(50) NOT NULL,
  `ms_type` varchar(50) NOT NULL DEFAULT 'text',
  `conten` varchar(3000) NOT NULL,
  `size` varchar(30) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `space_message_4744b7e90b0`
--

CREATE TABLE `space_message_4744b7e90b0` (
  `ms_id` int(11) NOT NULL,
  `room_id` varchar(150) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `company_id` int(11) DEFAULT NULL,
  `send_date` date NOT NULL,
  `send_time` varchar(50) NOT NULL,
  `ms_type` varchar(50) NOT NULL DEFAULT 'text',
  `conten` varchar(3000) NOT NULL,
  `size` varchar(30) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `space_message_4744b7e90b0`
--

INSERT INTO `space_message_4744b7e90b0` (`ms_id`, `room_id`, `user_id`, `company_id`, `send_date`, `send_time`, `ms_type`, `conten`, `size`, `name`) VALUES
(1, '4744b7e90b0c9d4830f60', NULL, 4, '2024-07-18', '5:43:03 PM', 'text', 'reergerg', NULL, NULL),
(2, '4744b7e90b0c9d4830f60', 113, NULL, '2024-07-18', '5:43:27 PM', 'text', 'dgdg', NULL, NULL),
(3, '4744b7e90b0c9d4830f60', 113, NULL, '2024-07-18', '5:43:40 PM', 'text', 'dffd', NULL, NULL),
(4, '4744b7e90b0c9d4830f60', NULL, 4, '2024-07-18', '5:44:07 PM', 'image/png', 'uploads\\company\\4\\space\\4744b7e90b0\\chat\\agile1721313847211.png', '100658', 'agile.png');

-- --------------------------------------------------------

--
-- Table structure for table `suggestion`
--

CREATE TABLE `suggestion` (
  `Suggestion_id` int(11) NOT NULL,
  `phase_id` int(11) DEFAULT NULL,
  `project_id` varchar(200) DEFAULT NULL,
  `employee_id` int(11) DEFAULT NULL,
  `title` varchar(100) NOT NULL,
  `description` varchar(400) NOT NULL,
  `like_num` int(11) NOT NULL,
  `dislike` int(11) NOT NULL,
  `upload_date` datetime NOT NULL,
  `size` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `task`
--

CREATE TABLE `task` (
  `task_id` int(11) NOT NULL,
  `phase_id` int(11) DEFAULT NULL,
  `project_id` varchar(200) DEFAULT NULL,
  `employee_id` int(11) DEFAULT NULL,
  `title` varchar(100) NOT NULL,
  `description` varchar(3000) NOT NULL,
  `start_date` datetime NOT NULL,
  `end_date` datetime NOT NULL,
  `flag` varchar(40) NOT NULL,
  `link` varchar(300) DEFAULT NULL,
  `state` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `task_44daf888dc9`
--

CREATE TABLE `task_44daf888dc9` (
  `task_id` varchar(50) NOT NULL,
  `project_id` varchar(200) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `folder_path` varchar(2000) DEFAULT NULL,
  `download_folder_path` varchar(2000) DEFAULT NULL,
  `title` varchar(100) NOT NULL,
  `description` varchar(3000) NOT NULL,
  `start_date` datetime DEFAULT NULL,
  `end_date` datetime DEFAULT NULL,
  `state` varchar(20) NOT NULL DEFAULT 'todo',
  `priority` varchar(20) NOT NULL DEFAULT 'normal'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `task_44daf888dc9`
--

INSERT INTO `task_44daf888dc9` (`task_id`, `project_id`, `user_id`, `folder_path`, `download_folder_path`, `title`, `description`, `start_date`, `end_date`, `state`, `priority`) VALUES
('44daf888dc905e9b44420', '44daf888dc925ba9d8fc8', 116, 'uploads\\company\\4\\space\\44daf888dc9\\project\\44daf888dc925ba9d8fc8\\cgnfgn', NULL, 'dgnhmg', '<p>uktyktyk</p>', '2024-07-08 00:00:00', '2024-07-25 00:00:00', 'todo', 'normal');

-- --------------------------------------------------------

--
-- Table structure for table `task_48dcc4588bb`
--

CREATE TABLE `task_48dcc4588bb` (
  `task_id` varchar(50) NOT NULL,
  `project_id` varchar(200) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `folder_path` varchar(2000) DEFAULT NULL,
  `download_folder_path` varchar(2000) DEFAULT NULL,
  `title` varchar(100) NOT NULL,
  `description` varchar(3000) NOT NULL,
  `start_date` datetime DEFAULT NULL,
  `end_date` datetime DEFAULT NULL,
  `state` varchar(20) NOT NULL DEFAULT 'todo',
  `priority` varchar(20) NOT NULL DEFAULT 'normal'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `task_458d3914001`
--

CREATE TABLE `task_458d3914001` (
  `task_id` varchar(50) NOT NULL,
  `project_id` varchar(200) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `folder_path` varchar(2000) DEFAULT NULL,
  `download_folder_path` varchar(2000) DEFAULT NULL,
  `title` varchar(100) NOT NULL,
  `description` varchar(3000) NOT NULL,
  `start_date` datetime DEFAULT NULL,
  `end_date` datetime DEFAULT NULL,
  `state` varchar(20) NOT NULL DEFAULT 'todo',
  `priority` varchar(20) NOT NULL DEFAULT 'normal'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `task_458d3914001`
--

INSERT INTO `task_458d3914001` (`task_id`, `project_id`, `user_id`, `folder_path`, `download_folder_path`, `title`, `description`, `start_date`, `end_date`, `state`, `priority`) VALUES
('458d391400186a40c1689', '458d39140016c8786c2e5', 113, 'uploads\\company\\4\\space\\458d3914001\\project\\458d39140016c8786c2e5\\public', NULL, 'rtt', '<p>sdfvfe</p>', '2024-07-10 00:00:00', '2024-07-18 00:00:00', 'todo', 'normal');

-- --------------------------------------------------------

--
-- Table structure for table `task_489ca3503f7`
--

CREATE TABLE `task_489ca3503f7` (
  `task_id` varchar(50) NOT NULL,
  `project_id` varchar(200) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `folder_path` varchar(2000) DEFAULT NULL,
  `download_folder_path` varchar(2000) DEFAULT NULL,
  `title` varchar(100) NOT NULL,
  `description` varchar(3000) NOT NULL,
  `start_date` datetime DEFAULT NULL,
  `end_date` datetime DEFAULT NULL,
  `state` varchar(20) NOT NULL DEFAULT 'todo',
  `priority` varchar(20) NOT NULL DEFAULT 'normal'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `task_4744b7e90b0`
--

CREATE TABLE `task_4744b7e90b0` (
  `task_id` varchar(50) NOT NULL,
  `project_id` varchar(200) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `folder_path` varchar(2000) DEFAULT NULL,
  `download_folder_path` varchar(2000) DEFAULT NULL,
  `title` varchar(100) NOT NULL,
  `description` varchar(3000) NOT NULL,
  `start_date` datetime DEFAULT NULL,
  `end_date` datetime DEFAULT NULL,
  `state` varchar(20) NOT NULL DEFAULT 'todo',
  `priority` varchar(20) NOT NULL DEFAULT 'normal'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `task_4744b7e90b0`
--

INSERT INTO `task_4744b7e90b0` (`task_id`, `project_id`, `user_id`, `folder_path`, `download_folder_path`, `title`, `description`, `start_date`, `end_date`, `state`, `priority`) VALUES
('4744b7e90b01f91bea2e3', '4744b7e90b0fdae0c7e7e', 113, 'uploads\\company\\4\\space\\4744b7e90b0\\project\\4744b7e90b0fdae0c7e7e\\sxdfvbsfdb', 'uploads\\company\\4\\space\\4744b7e90b0\\project\\4744b7e90b0fdae0c7e7e\\public\\dfdrg', 'sdcsdv', '<p>etherthrt</p>', '2024-07-10 00:00:00', '2024-07-09 00:00:00', 'todo', 'high');

-- --------------------------------------------------------

--
-- Table structure for table `task_46399776fb8`
--

CREATE TABLE `task_46399776fb8` (
  `task_id` varchar(50) NOT NULL,
  `project_id` varchar(200) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `folder_path` varchar(2000) DEFAULT NULL,
  `download_folder_path` varchar(2000) DEFAULT NULL,
  `title` varchar(100) NOT NULL,
  `description` varchar(3000) NOT NULL,
  `start_date` datetime DEFAULT NULL,
  `end_date` datetime DEFAULT NULL,
  `state` varchar(20) NOT NULL DEFAULT 'todo',
  `priority` varchar(20) NOT NULL DEFAULT 'normal'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `task_setting_44daf888dc925ba9d8fc8`
--

CREATE TABLE `task_setting_44daf888dc925ba9d8fc8` (
  `employee_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `task_setting_48dcc4588bbbdbc2539a6`
--

CREATE TABLE `task_setting_48dcc4588bbbdbc2539a6` (
  `employee_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `task_setting_458d39140016c8786c2e5`
--

CREATE TABLE `task_setting_458d39140016c8786c2e5` (
  `employee_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `task_setting_489ca3503f7ec587261e9`
--

CREATE TABLE `task_setting_489ca3503f7ec587261e9` (
  `employee_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `task_setting_4744b7e90b0fdae0c7e7e`
--

CREATE TABLE `task_setting_4744b7e90b0fdae0c7e7e` (
  `employee_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `task_tag`
--

CREATE TABLE `task_tag` (
  `tag_name` varchar(50) NOT NULL,
  `task_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `task_tag_44daf888dc9`
--

CREATE TABLE `task_tag_44daf888dc9` (
  `task_id` varchar(50) NOT NULL,
  `tag_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `task_tag_44daf888dc9`
--

INSERT INTO `task_tag_44daf888dc9` (`task_id`, `tag_name`) VALUES
('44daf888dc905e9b44420', 'rgerg');

-- --------------------------------------------------------

--
-- Table structure for table `task_tag_48dcc4588bb`
--

CREATE TABLE `task_tag_48dcc4588bb` (
  `task_id` varchar(50) NOT NULL,
  `tag_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `task_tag_458d3914001`
--

CREATE TABLE `task_tag_458d3914001` (
  `task_id` varchar(50) NOT NULL,
  `tag_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `task_tag_4744b7e90b0`
--

CREATE TABLE `task_tag_4744b7e90b0` (
  `task_id` varchar(50) NOT NULL,
  `tag_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `task_tag_4744b7e90b0`
--

INSERT INTO `task_tag_4744b7e90b0` (`task_id`, `tag_name`) VALUES
('4744b7e90b01f91bea2e3', 'svs');

-- --------------------------------------------------------

--
-- Table structure for table `unread_pro_message`
--

CREATE TABLE `unread_pro_message` (
  `ms_id` int(11) DEFAULT NULL,
  `room_id` varchar(200) DEFAULT NULL,
  `employee_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `user_id` int(11) NOT NULL,
  `user_name` varchar(50) NOT NULL,
  `public_name` varchar(100) NOT NULL,
  `phone_number` varchar(30) NOT NULL,
  `email` varchar(100) NOT NULL,
  `profile_path` varchar(500) DEFAULT NULL,
  `job` varchar(100) NOT NULL,
  `about` varchar(200) DEFAULT ' ',
  `birth_date` date NOT NULL,
  `gender` varchar(10) NOT NULL,
  `country` varchar(40) NOT NULL,
  `city` varchar(100) DEFAULT NULL,
  `state` tinyint(1) DEFAULT 1,
  `admin` tinyint(1) DEFAULT 0,
  `user_password` varchar(200) NOT NULL,
  `room_ID` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`user_id`, `user_name`, `public_name`, `phone_number`, `email`, `profile_path`, `job`, `about`, `birth_date`, `gender`, `country`, `city`, `state`, `admin`, `user_password`, `room_ID`) VALUES
(113, 'alazy', 'alazy alhimeari', '34545765', 'alazy@gmail.com', NULL, 'software', ' ', '2024-05-15', 'male', 'Firefox', NULL, 1, 0, '$2b$10$BYtJxqOPQCl5lNvnBw4MEOrcdN1.HlfLLWQsimmiVzpyUZCzzdg/y', 'alazy5b1cda3002'),
(114, 'ali', 'ali khalid', '345346', 'ali@gmail.com', NULL, 'designer', ' ', '2024-05-16', 'male', 'Firefox', NULL, 1, 0, '$2b$10$wl922C8x3p.Z3cp/.7R30eh7GIwwUv7FFMwD2pryF/oWZKJu6S8k2', 'ali1a3e971ef3'),
(116, 'mohammed', 'mohammed khalid', '345346', 'mohammed@gmail.com', NULL, 'designer', ' ', '2024-05-23', 'male', 'Chrome', NULL, 1, 0, '$2b$10$cc7gvFHNlMpcZ3FJnh4dq.ccBX7xGADpKJFWmjQcZO/iXpWNfdLMe', 'mohammede6f53dfc51'),
(117, 'abdualaziz', 'abdualaziz bajeeb', '34545765', 'abdualaziz@gmail.com', NULL, 'manager', ' ', '2024-05-25', 'male', 'Opera', NULL, 1, 0, '$2b$10$oVprEQjTEm457OpwjPTEvugxWRzWGbLQPOglYXutBKgLo5XGkLlXO', 'abdualaziz37b66c1604'),
(118, 'alazy1', 'alazy alhimeari', '34545765', 'abdualaziz12@gmail.com', NULL, 'software', ' ', '2024-05-09', 'male', 'Firefox', NULL, 1, 0, '$2b$10$MG/kHL6nIwgVuCZYjSgiEu8XA6yU2o97lGlcGBXgrsnFyzK/xDK.W', 'alazy13cb8aa2f30');

-- --------------------------------------------------------

--
-- Table structure for table `user_clip`
--

CREATE TABLE `user_clip` (
  `clip_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `title` varchar(300) DEFAULT NULL,
  `path` varchar(3000) DEFAULT NULL,
  `create_date` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_clip`
--

INSERT INTO `user_clip` (`clip_id`, `user_id`, `title`, `path`, `create_date`) VALUES
(3, 113, 'screen-recording-2024-6-14-3-20-0.webm', 'uploads\\user\\113\\clip', '2024-07-14 00:20:00'),
(4, 113, 'screen-recording-2024-6-15-1-30-58.webm', 'uploads\\user\\113\\clip', '2024-07-14 22:30:58'),
(5, 113, 'screen-recording-2024-6-15-1-31-33.webm', 'uploads\\user\\113\\clip', '2024-07-14 22:31:33'),
(6, 113, 'screen-recording-2024-6-18-17-58-9.webm', 'uploads\\user\\113\\clip', '2024-07-18 14:58:10'),
(7, 113, 'screen-recording-2024-6-20-16-7-5.webm', 'uploads\\user\\113\\clip', '2024-07-20 13:07:05');

-- --------------------------------------------------------

--
-- Table structure for table `user_note`
--

CREATE TABLE `user_note` (
  `note_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `title` varchar(100) NOT NULL,
  `content` varchar(2000) NOT NULL,
  `upload_date` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_note`
--

INSERT INTO `user_note` (`note_id`, `user_id`, `title`, `content`, `upload_date`) VALUES
(1, 113, 'slkgn lksreg .re', '<p>dh eh erh </p>', '2024-07-13 02:12:32');

-- --------------------------------------------------------

--
-- Table structure for table `user_rooms`
--

CREATE TABLE `user_rooms` (
  `room_id` varchar(200) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `vote`
--

CREATE TABLE `vote` (
  `vote_id` int(11) NOT NULL,
  `phase_id` int(11) DEFAULT NULL,
  `project_id` varchar(200) DEFAULT NULL,
  `employee_id` int(11) DEFAULT NULL,
  `title` varchar(100) NOT NULL,
  `state` varchar(50) NOT NULL,
  `upload_date` datetime NOT NULL,
  `totale_voicer` smallint(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `vote_option`
--

CREATE TABLE `vote_option` (
  `vote_id` int(11) DEFAULT NULL,
  `option_order` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `voicer_count` smallint(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`admin_name`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `comment_s`
--
ALTER TABLE `comment_s`
  ADD PRIMARY KEY (`comment_id`),
  ADD KEY `Suggestion_id` (`Suggestion_id`),
  ADD KEY `employee_id` (`employee_id`);

--
-- Indexes for table `company`
--
ALTER TABLE `company`
  ADD PRIMARY KEY (`company_id`),
  ADD UNIQUE KEY `UN_COMPANY` (`company_name`,`phone_number`,`email`),
  ADD UNIQUE KEY `security_key` (`security_key`),
  ADD UNIQUE KEY `room_ID` (`room_ID`);

--
-- Indexes for table `company_clip`
--
ALTER TABLE `company_clip`
  ADD PRIMARY KEY (`clip_id`),
  ADD KEY `company_id` (`company_id`);

--
-- Indexes for table `company_note`
--
ALTER TABLE `company_note`
  ADD PRIMARY KEY (`note_id`),
  ADD KEY `company_id` (`company_id`);

--
-- Indexes for table `company_notification`
--
ALTER TABLE `company_notification`
  ADD PRIMARY KEY (`notification_id`),
  ADD KEY `company_id` (`company_id`);

--
-- Indexes for table `employee`
--
ALTER TABLE `employee`
  ADD PRIMARY KEY (`employee_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `company_id` (`company_id`);

--
-- Indexes for table `join_orders`
--
ALTER TABLE `join_orders`
  ADD KEY `user_id` (`user_id`),
  ADD KEY `company_id` (`company_id`);

--
-- Indexes for table `meeting`
--
ALTER TABLE `meeting`
  ADD PRIMARY KEY (`meet_id`),
  ADD KEY `space_id_meeting` (`space_id`);

--
-- Indexes for table `message_notification`
--
ALTER TABLE `message_notification`
  ADD PRIMARY KEY (`notification_id`),
  ADD KEY `reciever_id` (`reciever_id`),
  ADD KEY `pri_room_id` (`pri_room_id`),
  ADD KEY `ms_id` (`ms_id`),
  ADD KEY `pri_ms_id` (`pri_ms_id`),
  ADD KEY `message_notification_room_id` (`room_id`);

--
-- Indexes for table `phase_event`
--
ALTER TABLE `phase_event`
  ADD PRIMARY KEY (`event_id`),
  ADD KEY `phase_id` (`phase_id`);

--
-- Indexes for table `plan_phase`
--
ALTER TABLE `plan_phase`
  ADD PRIMARY KEY (`phase_id`),
  ADD KEY `plan_phase_project_id` (`project_id`);

--
-- Indexes for table `private_room`
--
ALTER TABLE `private_room`
  ADD PRIMARY KEY (`room_id`);

--
-- Indexes for table `pri_message_file`
--
ALTER TABLE `pri_message_file`
  ADD UNIQUE KEY `path` (`path`),
  ADD KEY `ms_id` (`ms_id`);

--
-- Indexes for table `pri_room_message`
--
ALTER TABLE `pri_room_message`
  ADD PRIMARY KEY (`ms_id`),
  ADD KEY `sender_id` (`sender_id`),
  ADD KEY `reciever_id` (`reciever_id`),
  ADD KEY `room_id` (`room_id`);

--
-- Indexes for table `project`
--
ALTER TABLE `project`
  ADD PRIMARY KEY (`project_id`),
  ADD KEY `company_id` (`company_id`),
  ADD KEY `project_space_id_foreign_key` (`space_id`),
  ADD KEY `project_project_manager` (`project_manager`);

--
-- Indexes for table `project_file_44daf888dc925ba9d8fc8`
--
ALTER TABLE `project_file_44daf888dc925ba9d8fc8`
  ADD PRIMARY KEY (`file_id`),
  ADD UNIQUE KEY `file_path` (`file_path`) USING HASH,
  ADD KEY `project_id` (`project_id`),
  ADD KEY `task_id` (`task_id`),
  ADD KEY `folder_id` (`folder_id`),
  ADD KEY `employee_id` (`employee_id`);

--
-- Indexes for table `project_file_48dcc4588bbbdbc2539a6`
--
ALTER TABLE `project_file_48dcc4588bbbdbc2539a6`
  ADD PRIMARY KEY (`file_id`),
  ADD UNIQUE KEY `file_path` (`file_path`) USING HASH,
  ADD KEY `project_id` (`project_id`),
  ADD KEY `task_id` (`task_id`),
  ADD KEY `folder_id` (`folder_id`),
  ADD KEY `employee_id` (`employee_id`);

--
-- Indexes for table `project_file_458d39140016c8786c2e5`
--
ALTER TABLE `project_file_458d39140016c8786c2e5`
  ADD PRIMARY KEY (`file_id`),
  ADD UNIQUE KEY `file_path` (`file_path`) USING HASH,
  ADD KEY `project_id` (`project_id`),
  ADD KEY `task_id` (`task_id`),
  ADD KEY `folder_id` (`folder_id`),
  ADD KEY `employee_id` (`employee_id`);

--
-- Indexes for table `project_file_489ca3503f7ec587261e9`
--
ALTER TABLE `project_file_489ca3503f7ec587261e9`
  ADD PRIMARY KEY (`file_id`),
  ADD UNIQUE KEY `file_path` (`file_path`) USING HASH,
  ADD KEY `project_id` (`project_id`),
  ADD KEY `task_id` (`task_id`),
  ADD KEY `folder_id` (`folder_id`),
  ADD KEY `employee_id` (`employee_id`);

--
-- Indexes for table `project_file_4744b7e90b0fdae0c7e7e`
--
ALTER TABLE `project_file_4744b7e90b0fdae0c7e7e`
  ADD PRIMARY KEY (`file_id`),
  ADD UNIQUE KEY `file_path` (`file_path`) USING HASH,
  ADD KEY `project_id` (`project_id`),
  ADD KEY `task_id` (`task_id`),
  ADD KEY `folder_id` (`folder_id`),
  ADD KEY `employee_id` (`employee_id`);

--
-- Indexes for table `project_folder_44daf888dc925ba9d8fc8`
--
ALTER TABLE `project_folder_44daf888dc925ba9d8fc8`
  ADD PRIMARY KEY (`folder_id`),
  ADD UNIQUE KEY `name` (`name`),
  ADD KEY `project_id` (`project_id`),
  ADD KEY `parent` (`parent`);

--
-- Indexes for table `project_folder_48dcc4588bbbdbc2539a6`
--
ALTER TABLE `project_folder_48dcc4588bbbdbc2539a6`
  ADD PRIMARY KEY (`folder_id`),
  ADD UNIQUE KEY `name` (`name`),
  ADD KEY `project_id` (`project_id`),
  ADD KEY `parent` (`parent`);

--
-- Indexes for table `project_folder_458d39140016c8786c2e5`
--
ALTER TABLE `project_folder_458d39140016c8786c2e5`
  ADD PRIMARY KEY (`folder_id`),
  ADD UNIQUE KEY `name` (`name`),
  ADD KEY `project_id` (`project_id`),
  ADD KEY `parent` (`parent`);

--
-- Indexes for table `project_folder_489ca3503f7ec587261e9`
--
ALTER TABLE `project_folder_489ca3503f7ec587261e9`
  ADD PRIMARY KEY (`folder_id`),
  ADD UNIQUE KEY `name` (`name`),
  ADD KEY `project_id` (`project_id`),
  ADD KEY `parent` (`parent`);

--
-- Indexes for table `project_folder_4744b7e90b0fdae0c7e7e`
--
ALTER TABLE `project_folder_4744b7e90b0fdae0c7e7e`
  ADD PRIMARY KEY (`folder_id`),
  ADD UNIQUE KEY `name` (`name`),
  ADD KEY `project_id` (`project_id`),
  ADD KEY `parent` (`parent`);

--
-- Indexes for table `project_pull_request_44daf888dc925ba9d8fc8`
--
ALTER TABLE `project_pull_request_44daf888dc925ba9d8fc8`
  ADD UNIQUE KEY `file_path` (`file_path`) USING HASH,
  ADD KEY `pull_id` (`pull_id`);

--
-- Indexes for table `project_pull_request_48dcc4588bbbdbc2539a6`
--
ALTER TABLE `project_pull_request_48dcc4588bbbdbc2539a6`
  ADD UNIQUE KEY `file_path` (`file_path`) USING HASH,
  ADD KEY `pull_id` (`pull_id`);

--
-- Indexes for table `project_pull_request_458d39140016c8786c2e5`
--
ALTER TABLE `project_pull_request_458d39140016c8786c2e5`
  ADD UNIQUE KEY `file_path` (`file_path`) USING HASH,
  ADD KEY `pull_id` (`pull_id`);

--
-- Indexes for table `project_pull_request_489ca3503f7ec587261e9`
--
ALTER TABLE `project_pull_request_489ca3503f7ec587261e9`
  ADD UNIQUE KEY `file_path` (`file_path`) USING HASH,
  ADD KEY `pull_id` (`pull_id`);

--
-- Indexes for table `project_pull_request_4744b7e90b0fdae0c7e7e`
--
ALTER TABLE `project_pull_request_4744b7e90b0fdae0c7e7e`
  ADD UNIQUE KEY `file_path` (`file_path`) USING HASH,
  ADD KEY `pull_id` (`pull_id`);

--
-- Indexes for table `project_pull_request_46399776fb87c355e5b5b`
--
ALTER TABLE `project_pull_request_46399776fb87c355e5b5b`
  ADD UNIQUE KEY `file_path` (`file_path`) USING HASH,
  ADD KEY `pull_id` (`pull_id`);

--
-- Indexes for table `project_setting_44daf888dc925ba9d8fc8`
--
ALTER TABLE `project_setting_44daf888dc925ba9d8fc8`
  ADD KEY `employee_id` (`employee_id`);

--
-- Indexes for table `project_setting_48dcc4588bbbdbc2539a6`
--
ALTER TABLE `project_setting_48dcc4588bbbdbc2539a6`
  ADD KEY `employee_id` (`employee_id`);

--
-- Indexes for table `project_setting_458d39140016c8786c2e5`
--
ALTER TABLE `project_setting_458d39140016c8786c2e5`
  ADD KEY `employee_id` (`employee_id`);

--
-- Indexes for table `project_setting_489ca3503f7ec587261e9`
--
ALTER TABLE `project_setting_489ca3503f7ec587261e9`
  ADD KEY `employee_id` (`employee_id`);

--
-- Indexes for table `project_setting_4744b7e90b0fdae0c7e7e`
--
ALTER TABLE `project_setting_4744b7e90b0fdae0c7e7e`
  ADD KEY `employee_id` (`employee_id`);

--
-- Indexes for table `project_tag`
--
ALTER TABLE `project_tag`
  ADD KEY `project_tag_project_id_foreign` (`project_id`);

--
-- Indexes for table `pro_message_file`
--
ALTER TABLE `pro_message_file`
  ADD UNIQUE KEY `path` (`path`),
  ADD KEY `ms_id` (`ms_id`);

--
-- Indexes for table `pro_room_member`
--
ALTER TABLE `pro_room_member`
  ADD KEY `employee_id` (`employee_id`),
  ADD KEY `pro_room_member_room_id` (`room_id`);

--
-- Indexes for table `pro_room_message`
--
ALTER TABLE `pro_room_message`
  ADD PRIMARY KEY (`ms_id`),
  ADD KEY `employee_id` (`employee_id`),
  ADD KEY `pro_room_message_room_id` (`room_id`);

--
-- Indexes for table `pull_request`
--
ALTER TABLE `pull_request`
  ADD PRIMARY KEY (`pull_id`),
  ADD KEY `project_id` (`project_id`),
  ADD KEY `task_id` (`task_id`),
  ADD KEY `employee_id` (`employee_id`);

--
-- Indexes for table `pull_request_44daf888dc9`
--
ALTER TABLE `pull_request_44daf888dc9`
  ADD PRIMARY KEY (`pull_id`),
  ADD KEY `project_id` (`project_id`),
  ADD KEY `task_id` (`task_id`);

--
-- Indexes for table `pull_request_48dcc4588bb`
--
ALTER TABLE `pull_request_48dcc4588bb`
  ADD PRIMARY KEY (`pull_id`),
  ADD KEY `project_id` (`project_id`),
  ADD KEY `task_id` (`task_id`);

--
-- Indexes for table `pull_request_458d3914001`
--
ALTER TABLE `pull_request_458d3914001`
  ADD PRIMARY KEY (`pull_id`),
  ADD KEY `project_id` (`project_id`),
  ADD KEY `task_id` (`task_id`);

--
-- Indexes for table `pull_request_489ca3503f7`
--
ALTER TABLE `pull_request_489ca3503f7`
  ADD PRIMARY KEY (`pull_id`),
  ADD KEY `project_id` (`project_id`),
  ADD KEY `task_id` (`task_id`);

--
-- Indexes for table `pull_request_4744b7e90b0`
--
ALTER TABLE `pull_request_4744b7e90b0`
  ADD PRIMARY KEY (`pull_id`),
  ADD KEY `project_id` (`project_id`),
  ADD KEY `task_id` (`task_id`);

--
-- Indexes for table `room`
--
ALTER TABLE `room`
  ADD PRIMARY KEY (`room_id`),
  ADD KEY `room_space_id_foreign` (`space_id`);

--
-- Indexes for table `secrect_key`
--
ALTER TABLE `secrect_key`
  ADD UNIQUE KEY `company_secret_key` (`company_secret_key`);

--
-- Indexes for table `space`
--
ALTER TABLE `space`
  ADD PRIMARY KEY (`space_id`),
  ADD UNIQUE KEY `uniq_space_room_id` (`room_id`),
  ADD KEY `company_id` (`company_id`),
  ADD KEY `space_manager` (`manager`);

--
-- Indexes for table `space_manager_role`
--
ALTER TABLE `space_manager_role`
  ADD KEY `space_id` (`space_id`),
  ADD KEY `employee_id` (`employee_id`);

--
-- Indexes for table `space_members`
--
ALTER TABLE `space_members`
  ADD KEY `space_id` (`space_id`),
  ADD KEY `employee_id` (`employee_id`);

--
-- Indexes for table `space_message_44daf888dc9`
--
ALTER TABLE `space_message_44daf888dc9`
  ADD PRIMARY KEY (`ms_id`),
  ADD KEY `room_id` (`room_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `company_id` (`company_id`);

--
-- Indexes for table `space_message_48dcc4588bb`
--
ALTER TABLE `space_message_48dcc4588bb`
  ADD PRIMARY KEY (`ms_id`),
  ADD KEY `room_id` (`room_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `company_id` (`company_id`);

--
-- Indexes for table `space_message_458d3914001`
--
ALTER TABLE `space_message_458d3914001`
  ADD PRIMARY KEY (`ms_id`),
  ADD KEY `room_id` (`room_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `company_id` (`company_id`);

--
-- Indexes for table `space_message_4744b7e90b0`
--
ALTER TABLE `space_message_4744b7e90b0`
  ADD PRIMARY KEY (`ms_id`),
  ADD KEY `room_id` (`room_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `company_id` (`company_id`);

--
-- Indexes for table `suggestion`
--
ALTER TABLE `suggestion`
  ADD PRIMARY KEY (`Suggestion_id`),
  ADD KEY `phase_id` (`phase_id`),
  ADD KEY `employee_id` (`employee_id`),
  ADD KEY `suggestion_project_id_foreign` (`project_id`);

--
-- Indexes for table `task`
--
ALTER TABLE `task`
  ADD PRIMARY KEY (`task_id`),
  ADD KEY `phase_id` (`phase_id`),
  ADD KEY `employee_id` (`employee_id`),
  ADD KEY `task_project_id_foreign` (`project_id`);

--
-- Indexes for table `task_44daf888dc9`
--
ALTER TABLE `task_44daf888dc9`
  ADD PRIMARY KEY (`task_id`),
  ADD KEY `project_id` (`project_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `task_48dcc4588bb`
--
ALTER TABLE `task_48dcc4588bb`
  ADD PRIMARY KEY (`task_id`),
  ADD KEY `project_id` (`project_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `task_458d3914001`
--
ALTER TABLE `task_458d3914001`
  ADD PRIMARY KEY (`task_id`),
  ADD KEY `project_id` (`project_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `task_489ca3503f7`
--
ALTER TABLE `task_489ca3503f7`
  ADD PRIMARY KEY (`task_id`),
  ADD KEY `project_id` (`project_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `task_4744b7e90b0`
--
ALTER TABLE `task_4744b7e90b0`
  ADD PRIMARY KEY (`task_id`),
  ADD KEY `project_id` (`project_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `task_46399776fb8`
--
ALTER TABLE `task_46399776fb8`
  ADD PRIMARY KEY (`task_id`),
  ADD KEY `project_id` (`project_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `task_setting_44daf888dc925ba9d8fc8`
--
ALTER TABLE `task_setting_44daf888dc925ba9d8fc8`
  ADD KEY `employee_id` (`employee_id`);

--
-- Indexes for table `task_setting_48dcc4588bbbdbc2539a6`
--
ALTER TABLE `task_setting_48dcc4588bbbdbc2539a6`
  ADD KEY `employee_id` (`employee_id`);

--
-- Indexes for table `task_setting_458d39140016c8786c2e5`
--
ALTER TABLE `task_setting_458d39140016c8786c2e5`
  ADD KEY `employee_id` (`employee_id`);

--
-- Indexes for table `task_setting_489ca3503f7ec587261e9`
--
ALTER TABLE `task_setting_489ca3503f7ec587261e9`
  ADD KEY `employee_id` (`employee_id`);

--
-- Indexes for table `task_setting_4744b7e90b0fdae0c7e7e`
--
ALTER TABLE `task_setting_4744b7e90b0fdae0c7e7e`
  ADD KEY `employee_id` (`employee_id`);

--
-- Indexes for table `task_tag`
--
ALTER TABLE `task_tag`
  ADD KEY `task_id` (`task_id`);

--
-- Indexes for table `task_tag_44daf888dc9`
--
ALTER TABLE `task_tag_44daf888dc9`
  ADD KEY `task_id` (`task_id`);

--
-- Indexes for table `task_tag_48dcc4588bb`
--
ALTER TABLE `task_tag_48dcc4588bb`
  ADD KEY `task_id` (`task_id`);

--
-- Indexes for table `task_tag_458d3914001`
--
ALTER TABLE `task_tag_458d3914001`
  ADD KEY `task_id` (`task_id`);

--
-- Indexes for table `task_tag_4744b7e90b0`
--
ALTER TABLE `task_tag_4744b7e90b0`
  ADD KEY `task_id` (`task_id`);

--
-- Indexes for table `unread_pro_message`
--
ALTER TABLE `unread_pro_message`
  ADD KEY `ms_id` (`ms_id`),
  ADD KEY `employee_id` (`employee_id`),
  ADD KEY `unread_pro_message_room_id` (`room_id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `UC_Person` (`user_name`,`phone_number`,`email`),
  ADD UNIQUE KEY `user_room_ID_unique` (`room_ID`);

--
-- Indexes for table `user_clip`
--
ALTER TABLE `user_clip`
  ADD PRIMARY KEY (`clip_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `user_note`
--
ALTER TABLE `user_note`
  ADD PRIMARY KEY (`note_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `user_rooms`
--
ALTER TABLE `user_rooms`
  ADD KEY `user_rooms_room_id` (`room_id`),
  ADD KEY `user_rooms_user_id` (`user_id`);

--
-- Indexes for table `vote`
--
ALTER TABLE `vote`
  ADD PRIMARY KEY (`vote_id`),
  ADD KEY `phase_id` (`phase_id`),
  ADD KEY `employee_id` (`employee_id`),
  ADD KEY `vote_project_id_foreign` (`project_id`);

--
-- Indexes for table `vote_option`
--
ALTER TABLE `vote_option`
  ADD KEY `vote_id` (`vote_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `comment_s`
--
ALTER TABLE `comment_s`
  MODIFY `comment_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `company`
--
ALTER TABLE `company`
  MODIFY `company_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `company_clip`
--
ALTER TABLE `company_clip`
  MODIFY `clip_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `company_note`
--
ALTER TABLE `company_note`
  MODIFY `note_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `company_notification`
--
ALTER TABLE `company_notification`
  MODIFY `notification_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `employee`
--
ALTER TABLE `employee`
  MODIFY `employee_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `message_notification`
--
ALTER TABLE `message_notification`
  MODIFY `notification_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `phase_event`
--
ALTER TABLE `phase_event`
  MODIFY `event_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `plan_phase`
--
ALTER TABLE `plan_phase`
  MODIFY `phase_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=60;

--
-- AUTO_INCREMENT for table `pri_room_message`
--
ALTER TABLE `pri_room_message`
  MODIFY `ms_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `project_file_44daf888dc925ba9d8fc8`
--
ALTER TABLE `project_file_44daf888dc925ba9d8fc8`
  MODIFY `file_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `project_file_48dcc4588bbbdbc2539a6`
--
ALTER TABLE `project_file_48dcc4588bbbdbc2539a6`
  MODIFY `file_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `project_file_458d39140016c8786c2e5`
--
ALTER TABLE `project_file_458d39140016c8786c2e5`
  MODIFY `file_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `project_file_489ca3503f7ec587261e9`
--
ALTER TABLE `project_file_489ca3503f7ec587261e9`
  MODIFY `file_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `project_file_4744b7e90b0fdae0c7e7e`
--
ALTER TABLE `project_file_4744b7e90b0fdae0c7e7e`
  MODIFY `file_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `project_folder_44daf888dc925ba9d8fc8`
--
ALTER TABLE `project_folder_44daf888dc925ba9d8fc8`
  MODIFY `folder_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `project_folder_48dcc4588bbbdbc2539a6`
--
ALTER TABLE `project_folder_48dcc4588bbbdbc2539a6`
  MODIFY `folder_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `project_folder_458d39140016c8786c2e5`
--
ALTER TABLE `project_folder_458d39140016c8786c2e5`
  MODIFY `folder_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `project_folder_489ca3503f7ec587261e9`
--
ALTER TABLE `project_folder_489ca3503f7ec587261e9`
  MODIFY `folder_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `project_folder_4744b7e90b0fdae0c7e7e`
--
ALTER TABLE `project_folder_4744b7e90b0fdae0c7e7e`
  MODIFY `folder_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `pro_room_message`
--
ALTER TABLE `pro_room_message`
  MODIFY `ms_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `space_message_44daf888dc9`
--
ALTER TABLE `space_message_44daf888dc9`
  MODIFY `ms_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `space_message_48dcc4588bb`
--
ALTER TABLE `space_message_48dcc4588bb`
  MODIFY `ms_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `space_message_458d3914001`
--
ALTER TABLE `space_message_458d3914001`
  MODIFY `ms_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `space_message_4744b7e90b0`
--
ALTER TABLE `space_message_4744b7e90b0`
  MODIFY `ms_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `suggestion`
--
ALTER TABLE `suggestion`
  MODIFY `Suggestion_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `task`
--
ALTER TABLE `task`
  MODIFY `task_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=119;

--
-- AUTO_INCREMENT for table `user_clip`
--
ALTER TABLE `user_clip`
  MODIFY `clip_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `user_note`
--
ALTER TABLE `user_note`
  MODIFY `note_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `vote`
--
ALTER TABLE `vote`
  MODIFY `vote_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `admin`
--
ALTER TABLE `admin`
  ADD CONSTRAINT `admin_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`);

--
-- Constraints for table `comment_s`
--
ALTER TABLE `comment_s`
  ADD CONSTRAINT `comment_s_ibfk_1` FOREIGN KEY (`Suggestion_id`) REFERENCES `suggestion` (`Suggestion_id`),
  ADD CONSTRAINT `comment_s_ibfk_2` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`);

--
-- Constraints for table `company_clip`
--
ALTER TABLE `company_clip`
  ADD CONSTRAINT `company_clip_ibfk_1` FOREIGN KEY (`company_id`) REFERENCES `company` (`company_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `company_note`
--
ALTER TABLE `company_note`
  ADD CONSTRAINT `company_note_ibfk_1` FOREIGN KEY (`company_id`) REFERENCES `company` (`company_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `company_notification`
--
ALTER TABLE `company_notification`
  ADD CONSTRAINT `company_notification_ibfk_1` FOREIGN KEY (`company_id`) REFERENCES `company` (`company_id`);

--
-- Constraints for table `employee`
--
ALTER TABLE `employee`
  ADD CONSTRAINT `employee_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`),
  ADD CONSTRAINT `employee_ibfk_2` FOREIGN KEY (`company_id`) REFERENCES `company` (`company_id`);

--
-- Constraints for table `join_orders`
--
ALTER TABLE `join_orders`
  ADD CONSTRAINT `join_orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `join_orders_ibfk_2` FOREIGN KEY (`company_id`) REFERENCES `company` (`company_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `meeting`
--
ALTER TABLE `meeting`
  ADD CONSTRAINT `space_id_meeting` FOREIGN KEY (`space_id`) REFERENCES `space` (`space_id`);

--
-- Constraints for table `message_notification`
--
ALTER TABLE `message_notification`
  ADD CONSTRAINT `message_notification_ibfk_1` FOREIGN KEY (`reciever_id`) REFERENCES `user` (`user_id`),
  ADD CONSTRAINT `message_notification_ibfk_2` FOREIGN KEY (`pri_room_id`) REFERENCES `private_room` (`room_id`),
  ADD CONSTRAINT `message_notification_ibfk_4` FOREIGN KEY (`ms_id`) REFERENCES `pro_room_message` (`ms_id`),
  ADD CONSTRAINT `message_notification_ibfk_5` FOREIGN KEY (`pri_ms_id`) REFERENCES `pri_room_message` (`ms_id`),
  ADD CONSTRAINT `message_notification_room_id` FOREIGN KEY (`room_id`) REFERENCES `room` (`room_id`);

--
-- Constraints for table `phase_event`
--
ALTER TABLE `phase_event`
  ADD CONSTRAINT `phase_event_ibfk_1` FOREIGN KEY (`phase_id`) REFERENCES `plan_phase` (`phase_id`);

--
-- Constraints for table `plan_phase`
--
ALTER TABLE `plan_phase`
  ADD CONSTRAINT `plan_phase_project_id` FOREIGN KEY (`project_id`) REFERENCES `project` (`project_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pri_message_file`
--
ALTER TABLE `pri_message_file`
  ADD CONSTRAINT `pri_message_file_ibfk_1` FOREIGN KEY (`ms_id`) REFERENCES `pri_room_message` (`ms_id`);

--
-- Constraints for table `pri_room_message`
--
ALTER TABLE `pri_room_message`
  ADD CONSTRAINT `pri_room_message_ibfk_1` FOREIGN KEY (`sender_id`) REFERENCES `user` (`user_id`),
  ADD CONSTRAINT `pri_room_message_ibfk_2` FOREIGN KEY (`reciever_id`) REFERENCES `user` (`user_id`),
  ADD CONSTRAINT `pri_room_message_ibfk_3` FOREIGN KEY (`room_id`) REFERENCES `private_room` (`room_id`);

--
-- Constraints for table `project`
--
ALTER TABLE `project`
  ADD CONSTRAINT `project_ibfk_1` FOREIGN KEY (`company_id`) REFERENCES `company` (`company_id`),
  ADD CONSTRAINT `project_project_manager` FOREIGN KEY (`project_manager`) REFERENCES `user` (`user_id`),
  ADD CONSTRAINT `project_space_id_foreign_key` FOREIGN KEY (`space_id`) REFERENCES `space` (`space_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_file_44daf888dc925ba9d8fc8`
--
ALTER TABLE `project_file_44daf888dc925ba9d8fc8`
  ADD CONSTRAINT `project_file_44daf888dc925ba9d8fc8_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `project` (`project_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_file_44daf888dc925ba9d8fc8_ibfk_2` FOREIGN KEY (`task_id`) REFERENCES `task` (`task_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_file_44daf888dc925ba9d8fc8_ibfk_3` FOREIGN KEY (`folder_id`) REFERENCES `project_folder_44daf888dc925ba9d8fc8` (`folder_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_file_44daf888dc925ba9d8fc8_ibfk_4` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`) ON UPDATE CASCADE;

--
-- Constraints for table `project_file_48dcc4588bbbdbc2539a6`
--
ALTER TABLE `project_file_48dcc4588bbbdbc2539a6`
  ADD CONSTRAINT `project_file_48dcc4588bbbdbc2539a6_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `project` (`project_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_file_48dcc4588bbbdbc2539a6_ibfk_2` FOREIGN KEY (`task_id`) REFERENCES `task` (`task_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_file_48dcc4588bbbdbc2539a6_ibfk_3` FOREIGN KEY (`folder_id`) REFERENCES `project_folder_48dcc4588bbbdbc2539a6` (`folder_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_file_48dcc4588bbbdbc2539a6_ibfk_4` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`) ON UPDATE CASCADE;

--
-- Constraints for table `project_file_458d39140016c8786c2e5`
--
ALTER TABLE `project_file_458d39140016c8786c2e5`
  ADD CONSTRAINT `project_file_458d39140016c8786c2e5_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `project` (`project_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_file_458d39140016c8786c2e5_ibfk_2` FOREIGN KEY (`task_id`) REFERENCES `task` (`task_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_file_458d39140016c8786c2e5_ibfk_3` FOREIGN KEY (`folder_id`) REFERENCES `project_folder_458d39140016c8786c2e5` (`folder_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_file_458d39140016c8786c2e5_ibfk_4` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`) ON UPDATE CASCADE;

--
-- Constraints for table `project_file_489ca3503f7ec587261e9`
--
ALTER TABLE `project_file_489ca3503f7ec587261e9`
  ADD CONSTRAINT `project_file_489ca3503f7ec587261e9_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `project` (`project_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_file_489ca3503f7ec587261e9_ibfk_2` FOREIGN KEY (`task_id`) REFERENCES `task` (`task_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_file_489ca3503f7ec587261e9_ibfk_3` FOREIGN KEY (`folder_id`) REFERENCES `project_folder_489ca3503f7ec587261e9` (`folder_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_file_489ca3503f7ec587261e9_ibfk_4` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`) ON UPDATE CASCADE;

--
-- Constraints for table `project_file_4744b7e90b0fdae0c7e7e`
--
ALTER TABLE `project_file_4744b7e90b0fdae0c7e7e`
  ADD CONSTRAINT `project_file_4744b7e90b0fdae0c7e7e_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `project` (`project_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_file_4744b7e90b0fdae0c7e7e_ibfk_2` FOREIGN KEY (`task_id`) REFERENCES `task` (`task_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_file_4744b7e90b0fdae0c7e7e_ibfk_3` FOREIGN KEY (`folder_id`) REFERENCES `project_folder_4744b7e90b0fdae0c7e7e` (`folder_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_file_4744b7e90b0fdae0c7e7e_ibfk_4` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`) ON UPDATE CASCADE;

--
-- Constraints for table `project_folder_44daf888dc925ba9d8fc8`
--
ALTER TABLE `project_folder_44daf888dc925ba9d8fc8`
  ADD CONSTRAINT `project_folder_44daf888dc925ba9d8fc8_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `project` (`project_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_folder_44daf888dc925ba9d8fc8_ibfk_2` FOREIGN KEY (`parent`) REFERENCES `project_folder_44daf888dc925ba9d8fc8` (`folder_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_folder_48dcc4588bbbdbc2539a6`
--
ALTER TABLE `project_folder_48dcc4588bbbdbc2539a6`
  ADD CONSTRAINT `project_folder_48dcc4588bbbdbc2539a6_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `project` (`project_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_folder_48dcc4588bbbdbc2539a6_ibfk_2` FOREIGN KEY (`parent`) REFERENCES `project_folder_48dcc4588bbbdbc2539a6` (`folder_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_folder_458d39140016c8786c2e5`
--
ALTER TABLE `project_folder_458d39140016c8786c2e5`
  ADD CONSTRAINT `project_folder_458d39140016c8786c2e5_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `project` (`project_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_folder_458d39140016c8786c2e5_ibfk_2` FOREIGN KEY (`parent`) REFERENCES `project_folder_458d39140016c8786c2e5` (`folder_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_folder_489ca3503f7ec587261e9`
--
ALTER TABLE `project_folder_489ca3503f7ec587261e9`
  ADD CONSTRAINT `project_folder_489ca3503f7ec587261e9_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `project` (`project_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_folder_489ca3503f7ec587261e9_ibfk_2` FOREIGN KEY (`parent`) REFERENCES `project_folder_489ca3503f7ec587261e9` (`folder_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_folder_4744b7e90b0fdae0c7e7e`
--
ALTER TABLE `project_folder_4744b7e90b0fdae0c7e7e`
  ADD CONSTRAINT `project_folder_4744b7e90b0fdae0c7e7e_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `project` (`project_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `project_folder_4744b7e90b0fdae0c7e7e_ibfk_2` FOREIGN KEY (`parent`) REFERENCES `project_folder_4744b7e90b0fdae0c7e7e` (`folder_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_pull_request_44daf888dc925ba9d8fc8`
--
ALTER TABLE `project_pull_request_44daf888dc925ba9d8fc8`
  ADD CONSTRAINT `project_pull_request_44daf888dc925ba9d8fc8_ibfk_1` FOREIGN KEY (`pull_id`) REFERENCES `pull_request_44daf888dc9` (`pull_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_pull_request_48dcc4588bbbdbc2539a6`
--
ALTER TABLE `project_pull_request_48dcc4588bbbdbc2539a6`
  ADD CONSTRAINT `project_pull_request_48dcc4588bbbdbc2539a6_ibfk_1` FOREIGN KEY (`pull_id`) REFERENCES `pull_request_48dcc4588bb` (`pull_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_pull_request_458d39140016c8786c2e5`
--
ALTER TABLE `project_pull_request_458d39140016c8786c2e5`
  ADD CONSTRAINT `project_pull_request_458d39140016c8786c2e5_ibfk_1` FOREIGN KEY (`pull_id`) REFERENCES `pull_request_458d3914001` (`pull_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_pull_request_489ca3503f7ec587261e9`
--
ALTER TABLE `project_pull_request_489ca3503f7ec587261e9`
  ADD CONSTRAINT `project_pull_request_489ca3503f7ec587261e9_ibfk_1` FOREIGN KEY (`pull_id`) REFERENCES `pull_request_489ca3503f7` (`pull_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_pull_request_4744b7e90b0fdae0c7e7e`
--
ALTER TABLE `project_pull_request_4744b7e90b0fdae0c7e7e`
  ADD CONSTRAINT `project_pull_request_4744b7e90b0fdae0c7e7e_ibfk_1` FOREIGN KEY (`pull_id`) REFERENCES `pull_request_4744b7e90b0` (`pull_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_pull_request_46399776fb87c355e5b5b`
--
ALTER TABLE `project_pull_request_46399776fb87c355e5b5b`
  ADD CONSTRAINT `project_pull_request_46399776fb87c355e5b5b_ibfk_1` FOREIGN KEY (`pull_id`) REFERENCES `pull_request` (`pull_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_setting_44daf888dc925ba9d8fc8`
--
ALTER TABLE `project_setting_44daf888dc925ba9d8fc8`
  ADD CONSTRAINT `project_setting_44daf888dc925ba9d8fc8_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_setting_48dcc4588bbbdbc2539a6`
--
ALTER TABLE `project_setting_48dcc4588bbbdbc2539a6`
  ADD CONSTRAINT `project_setting_48dcc4588bbbdbc2539a6_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_setting_458d39140016c8786c2e5`
--
ALTER TABLE `project_setting_458d39140016c8786c2e5`
  ADD CONSTRAINT `project_setting_458d39140016c8786c2e5_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_setting_489ca3503f7ec587261e9`
--
ALTER TABLE `project_setting_489ca3503f7ec587261e9`
  ADD CONSTRAINT `project_setting_489ca3503f7ec587261e9_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_setting_4744b7e90b0fdae0c7e7e`
--
ALTER TABLE `project_setting_4744b7e90b0fdae0c7e7e`
  ADD CONSTRAINT `project_setting_4744b7e90b0fdae0c7e7e_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `project_tag`
--
ALTER TABLE `project_tag`
  ADD CONSTRAINT `project_tag_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `project` (`project_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pro_message_file`
--
ALTER TABLE `pro_message_file`
  ADD CONSTRAINT `pro_message_file_ibfk_1` FOREIGN KEY (`ms_id`) REFERENCES `pro_room_message` (`ms_id`);

--
-- Constraints for table `pro_room_member`
--
ALTER TABLE `pro_room_member`
  ADD CONSTRAINT `pro_room_member_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`),
  ADD CONSTRAINT `pro_room_member_room_id` FOREIGN KEY (`room_id`) REFERENCES `room` (`room_id`);

--
-- Constraints for table `pro_room_message`
--
ALTER TABLE `pro_room_message`
  ADD CONSTRAINT `pro_room_message_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`),
  ADD CONSTRAINT `pro_room_message_room_id` FOREIGN KEY (`room_id`) REFERENCES `room` (`room_id`);

--
-- Constraints for table `pull_request`
--
ALTER TABLE `pull_request`
  ADD CONSTRAINT `pull_request_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `project` (`project_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pull_request_ibfk_2` FOREIGN KEY (`task_id`) REFERENCES `task` (`task_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pull_request_ibfk_3` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`) ON UPDATE CASCADE;

--
-- Constraints for table `pull_request_44daf888dc9`
--
ALTER TABLE `pull_request_44daf888dc9`
  ADD CONSTRAINT `pull_request_44daf888dc9_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `project` (`project_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pull_request_44daf888dc9_ibfk_2` FOREIGN KEY (`task_id`) REFERENCES `task_44daf888dc9` (`task_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pull_request_48dcc4588bb`
--
ALTER TABLE `pull_request_48dcc4588bb`
  ADD CONSTRAINT `pull_request_48dcc4588bb_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `project` (`project_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pull_request_48dcc4588bb_ibfk_2` FOREIGN KEY (`task_id`) REFERENCES `task_48dcc4588bb` (`task_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pull_request_458d3914001`
--
ALTER TABLE `pull_request_458d3914001`
  ADD CONSTRAINT `pull_request_458d3914001_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `project` (`project_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pull_request_458d3914001_ibfk_2` FOREIGN KEY (`task_id`) REFERENCES `task_458d3914001` (`task_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pull_request_489ca3503f7`
--
ALTER TABLE `pull_request_489ca3503f7`
  ADD CONSTRAINT `pull_request_489ca3503f7_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `project` (`project_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pull_request_489ca3503f7_ibfk_2` FOREIGN KEY (`task_id`) REFERENCES `task_489ca3503f7` (`task_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pull_request_4744b7e90b0`
--
ALTER TABLE `pull_request_4744b7e90b0`
  ADD CONSTRAINT `pull_request_4744b7e90b0_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `project` (`project_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pull_request_4744b7e90b0_ibfk_2` FOREIGN KEY (`task_id`) REFERENCES `task_4744b7e90b0` (`task_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `room`
--
ALTER TABLE `room`
  ADD CONSTRAINT `room_space_id_foreign` FOREIGN KEY (`space_id`) REFERENCES `space` (`space_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `space`
--
ALTER TABLE `space`
  ADD CONSTRAINT `space_ibfk_1` FOREIGN KEY (`company_id`) REFERENCES `company` (`company_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `space_manager` FOREIGN KEY (`manager`) REFERENCES `employee` (`employee_id`);

--
-- Constraints for table `space_manager_role`
--
ALTER TABLE `space_manager_role`
  ADD CONSTRAINT `space_manager_role_ibfk_1` FOREIGN KEY (`space_id`) REFERENCES `space` (`space_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `space_manager_role_ibfk_2` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `space_members`
--
ALTER TABLE `space_members`
  ADD CONSTRAINT `space_members_ibfk_1` FOREIGN KEY (`space_id`) REFERENCES `space` (`space_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `space_members_ibfk_2` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `space_message_44daf888dc9`
--
ALTER TABLE `space_message_44daf888dc9`
  ADD CONSTRAINT `space_message_44daf888dc9_ibfk_1` FOREIGN KEY (`room_id`) REFERENCES `space` (`room_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `space_message_44daf888dc9_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `space_message_44daf888dc9_ibfk_3` FOREIGN KEY (`company_id`) REFERENCES `company` (`company_id`) ON UPDATE CASCADE;

--
-- Constraints for table `space_message_48dcc4588bb`
--
ALTER TABLE `space_message_48dcc4588bb`
  ADD CONSTRAINT `space_message_48dcc4588bb_ibfk_1` FOREIGN KEY (`room_id`) REFERENCES `space` (`room_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `space_message_48dcc4588bb_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `space_message_48dcc4588bb_ibfk_3` FOREIGN KEY (`company_id`) REFERENCES `company` (`company_id`) ON UPDATE CASCADE;

--
-- Constraints for table `space_message_458d3914001`
--
ALTER TABLE `space_message_458d3914001`
  ADD CONSTRAINT `space_message_458d3914001_ibfk_1` FOREIGN KEY (`room_id`) REFERENCES `space` (`room_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `space_message_458d3914001_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `space_message_458d3914001_ibfk_3` FOREIGN KEY (`company_id`) REFERENCES `company` (`company_id`) ON UPDATE CASCADE;

--
-- Constraints for table `space_message_4744b7e90b0`
--
ALTER TABLE `space_message_4744b7e90b0`
  ADD CONSTRAINT `space_message_4744b7e90b0_ibfk_1` FOREIGN KEY (`room_id`) REFERENCES `space` (`room_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `space_message_4744b7e90b0_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `space_message_4744b7e90b0_ibfk_3` FOREIGN KEY (`company_id`) REFERENCES `company` (`company_id`) ON UPDATE CASCADE;

--
-- Constraints for table `suggestion`
--
ALTER TABLE `suggestion`
  ADD CONSTRAINT `suggestion_ibfk_1` FOREIGN KEY (`phase_id`) REFERENCES `plan_phase` (`phase_id`),
  ADD CONSTRAINT `suggestion_ibfk_3` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`),
  ADD CONSTRAINT `suggestion_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `project` (`project_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `task`
--
ALTER TABLE `task`
  ADD CONSTRAINT `task_ibfk_1` FOREIGN KEY (`phase_id`) REFERENCES `plan_phase` (`phase_id`),
  ADD CONSTRAINT `task_ibfk_3` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`),
  ADD CONSTRAINT `task_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `project` (`project_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `task_44daf888dc9`
--
ALTER TABLE `task_44daf888dc9`
  ADD CONSTRAINT `task_44daf888dc9_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `project` (`project_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `task_44daf888dc9_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON UPDATE CASCADE;

--
-- Constraints for table `task_48dcc4588bb`
--
ALTER TABLE `task_48dcc4588bb`
  ADD CONSTRAINT `task_48dcc4588bb_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `project` (`project_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `task_48dcc4588bb_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON UPDATE CASCADE;

--
-- Constraints for table `task_458d3914001`
--
ALTER TABLE `task_458d3914001`
  ADD CONSTRAINT `task_458d3914001_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `project` (`project_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `task_458d3914001_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON UPDATE CASCADE;

--
-- Constraints for table `task_489ca3503f7`
--
ALTER TABLE `task_489ca3503f7`
  ADD CONSTRAINT `task_489ca3503f7_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `project` (`project_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `task_489ca3503f7_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON UPDATE CASCADE;

--
-- Constraints for table `task_4744b7e90b0`
--
ALTER TABLE `task_4744b7e90b0`
  ADD CONSTRAINT `task_4744b7e90b0_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `project` (`project_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `task_4744b7e90b0_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON UPDATE CASCADE;

--
-- Constraints for table `task_46399776fb8`
--
ALTER TABLE `task_46399776fb8`
  ADD CONSTRAINT `task_46399776fb8_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `project` (`project_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `task_46399776fb8_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON UPDATE CASCADE;

--
-- Constraints for table `task_setting_44daf888dc925ba9d8fc8`
--
ALTER TABLE `task_setting_44daf888dc925ba9d8fc8`
  ADD CONSTRAINT `task_setting_44daf888dc925ba9d8fc8_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `task_setting_48dcc4588bbbdbc2539a6`
--
ALTER TABLE `task_setting_48dcc4588bbbdbc2539a6`
  ADD CONSTRAINT `task_setting_48dcc4588bbbdbc2539a6_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `task_setting_458d39140016c8786c2e5`
--
ALTER TABLE `task_setting_458d39140016c8786c2e5`
  ADD CONSTRAINT `task_setting_458d39140016c8786c2e5_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `task_setting_489ca3503f7ec587261e9`
--
ALTER TABLE `task_setting_489ca3503f7ec587261e9`
  ADD CONSTRAINT `task_setting_489ca3503f7ec587261e9_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `task_setting_4744b7e90b0fdae0c7e7e`
--
ALTER TABLE `task_setting_4744b7e90b0fdae0c7e7e`
  ADD CONSTRAINT `task_setting_4744b7e90b0fdae0c7e7e_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `task_tag`
--
ALTER TABLE `task_tag`
  ADD CONSTRAINT `task_tag_ibfk_1` FOREIGN KEY (`task_id`) REFERENCES `task` (`task_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `task_tag_44daf888dc9`
--
ALTER TABLE `task_tag_44daf888dc9`
  ADD CONSTRAINT `task_tag_44daf888dc9_ibfk_1` FOREIGN KEY (`task_id`) REFERENCES `task_44daf888dc9` (`task_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `task_tag_48dcc4588bb`
--
ALTER TABLE `task_tag_48dcc4588bb`
  ADD CONSTRAINT `task_tag_48dcc4588bb_ibfk_1` FOREIGN KEY (`task_id`) REFERENCES `task_48dcc4588bb` (`task_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `task_tag_458d3914001`
--
ALTER TABLE `task_tag_458d3914001`
  ADD CONSTRAINT `task_tag_458d3914001_ibfk_1` FOREIGN KEY (`task_id`) REFERENCES `task_458d3914001` (`task_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `task_tag_4744b7e90b0`
--
ALTER TABLE `task_tag_4744b7e90b0`
  ADD CONSTRAINT `task_tag_4744b7e90b0_ibfk_1` FOREIGN KEY (`task_id`) REFERENCES `task_4744b7e90b0` (`task_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `unread_pro_message`
--
ALTER TABLE `unread_pro_message`
  ADD CONSTRAINT `unread_pro_message_ibfk_1` FOREIGN KEY (`ms_id`) REFERENCES `pri_room_message` (`ms_id`),
  ADD CONSTRAINT `unread_pro_message_ibfk_2` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`),
  ADD CONSTRAINT `unread_pro_message_room_id` FOREIGN KEY (`room_id`) REFERENCES `room` (`room_id`);

--
-- Constraints for table `user_clip`
--
ALTER TABLE `user_clip`
  ADD CONSTRAINT `user_clip_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `user_note`
--
ALTER TABLE `user_note`
  ADD CONSTRAINT `user_note_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`);

--
-- Constraints for table `user_rooms`
--
ALTER TABLE `user_rooms`
  ADD CONSTRAINT `user_rooms_room_id` FOREIGN KEY (`room_id`) REFERENCES `room` (`room_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `user_rooms_user_id` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON UPDATE CASCADE;

--
-- Constraints for table `vote`
--
ALTER TABLE `vote`
  ADD CONSTRAINT `vote_ibfk_1` FOREIGN KEY (`phase_id`) REFERENCES `plan_phase` (`phase_id`),
  ADD CONSTRAINT `vote_ibfk_3` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`),
  ADD CONSTRAINT `vote_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `project` (`project_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `vote_option`
--
ALTER TABLE `vote_option`
  ADD CONSTRAINT `vote_option_ibfk_1` FOREIGN KEY (`vote_id`) REFERENCES `vote` (`vote_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
