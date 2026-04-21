-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 06, 2024 at 10:27 AM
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
-- Database: `society_management`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_emails`
--

CREATE TABLE `admin_emails` (
  `email` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin_emails`
--

INSERT INTO `admin_emails` (`email`) VALUES
('admin1@example.com'),
('admin2@example.com'),
('admin3@example.com');

-- --------------------------------------------------------

--
-- Table structure for table `competition`
--

CREATE TABLE `competition` (
  `competition_id` varchar(7) NOT NULL,
  `competition_date` date NOT NULL,
  `competition_name` varchar(25) NOT NULL,
  `competition_fee` int(11) NOT NULL,
  `competition_time` time NOT NULL,
  `competition_description` varchar(100) NOT NULL,
  `event_event_id` varchar(7) NOT NULL
) ;

--
-- Dumping data for table `competition`
--

INSERT INTO `competition` (`competition_id`, `competition_date`, `competition_name`, `competition_fee`, `competition_time`, `competition_description`, `event_event_id`) VALUES
('c001', '2024-12-21', 'shayari competition', 0, '20:46:02', 'there will random shayari asked', 'tlc003'),
('comp003', '2024-12-20', 'codinh hackathon', 100, '12:00:00', 'coding competition', 'tlc003');

--
-- Triggers `competition`
--
DELIMITER $$
CREATE TRIGGER `check_competition_fee` BEFORE INSERT ON `competition` FOR EACH ROW BEGIN
    IF NEW.competition_fee < 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Competition fee cannot be negative';
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `comp_part`
--

CREATE TABLE `comp_part` (
  `participant_id` varchar(7) NOT NULL,
  `participant_name` varchar(20) NOT NULL,
  `participant_phone` bigint(13) NOT NULL,
  `participant_email` varchar(40) NOT NULL,
  `competition_id` varchar(11) DEFAULT NULL
) ;

--
-- Dumping data for table `comp_part`
--

INSERT INTO `comp_part` (`participant_id`, `participant_name`, `participant_phone`, `participant_email`, `competition_id`) VALUES
('p001', 'Anand kumar', 3140001289, 'ali11@gmail.com', 'c001'),
('p002', 'tushar', 3140001281, 'ali@gmail.com', 'c001');

--
-- Triggers `comp_part`
--
DELIMITER $$
CREATE TRIGGER `check_participant_phone` BEFORE INSERT ON `comp_part` FOR EACH ROW BEGIN
    IF NEW.participant_phone <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Phone number must be positive';
    END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `participant_insert` AFTER INSERT ON `comp_part` FOR EACH ROW BEGIN
   
    INSERT INTO cp_c(comp_part_pid, comp_comp_id)
    VALUES (NEW.participant_id, NEW.competition_id);
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `participant_update` AFTER UPDATE ON `comp_part` FOR EACH ROW BEGIN
   
    UPDATE cp_c
    SET comp_part_pid = NEW.competition_id
    WHERE comp_comp_id = NEW.participant_id;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `cp_c`
--

CREATE TABLE `cp_c` (
  `comp_part_pid` varchar(7) NOT NULL,
  `comp_comp_id` varchar(7) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cp_c`
--

INSERT INTO `cp_c` (`comp_part_pid`, `comp_comp_id`) VALUES
('p002', 'c001');

-- --------------------------------------------------------

--
-- Table structure for table `event`
--

CREATE TABLE `event` (
  `event_id` varchar(7) NOT NULL,
  `event_name` varchar(20) NOT NULL,
  `event_date` date NOT NULL,
  `event_fee` int(11) NOT NULL,
  `event_description` varchar(100) NOT NULL,
  `society_sid` varchar(7) NOT NULL
) ;

--
-- Dumping data for table `event`
--

INSERT INTO `event` (`event_id`, `event_name`, `event_date`, `event_fee`, `event_description`, `society_sid`) VALUES
('tlc003', 'bonfire', '2024-12-19', 800, 'sham e sangin', 'S002'),
('tlc005', 'Culture Day', '2024-12-04', 0, 'Sindhi culture day', 'S007');

--
-- Triggers `event`
--
DELIMITER $$
CREATE TRIGGER `check_event_fee` BEFORE INSERT ON `event` FOR EACH ROW BEGIN
    IF NEW.event_fee < 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Event fee cannot be negative';
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `eventattendee`
--

CREATE TABLE `eventattendee` (
  `attendee_id` varchar(7) NOT NULL,
  `event_id` varchar(7) NOT NULL,
  `attendee_name` varchar(25) NOT NULL,
  `attendee_phone` bigint(12) NOT NULL,
  `attendee_email` varchar(30) NOT NULL
) ;

--
-- Dumping data for table `eventattendee`
--

INSERT INTO `eventattendee` (`attendee_id`, `event_id`, `attendee_name`, `attendee_phone`, `attendee_email`) VALUES
('0009', 'tlc003', 'tushar', 3142221281, 'qasim111@gmail.com'),
('005', 'tlc003', 'tushar', 3463777661, 'qasim@gmail.com');

--
-- Triggers `eventattendee`
--
DELIMITER $$
CREATE TRIGGER `check_attendee_phone` BEFORE INSERT ON `eventattendee` FOR EACH ROW BEGIN
    IF NEW.attendee_phone <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Phone number must be positive';
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `event_eventattendee`
--

CREATE TABLE `event_eventattendee` (
  `event_event_id` varchar(7) NOT NULL,
  `eventattendee_aid` varchar(7) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `Id` int(11) NOT NULL,
  `sid` varchar(36) NOT NULL,
  `createdAt` datetime DEFAULT NULL,
  `updatedAt` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`Id`, `sid`, `createdAt`, `updatedAt`) VALUES
(101, 'S007', '2024-12-06 01:14:32', NULL),
(102, 'S007', NULL, '2024-12-06 01:15:57'),
(103, 'S002', NULL, '2024-12-06 10:52:38');

-- --------------------------------------------------------

--
-- Table structure for table `society`
--

CREATE TABLE `society` (
  `society_id` varchar(7) NOT NULL,
  `society_name` varchar(25) NOT NULL,
  `society_description` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `society`
--

INSERT INTO `society` (`society_id`, `society_name`, `society_description`) VALUES
('S002', 'tlc', 'Knowledge gaining society'),
('S007', 'FCC', 'creating society');

--
-- Triggers `society`
--
DELIMITER $$
CREATE TRIGGER `society_insert` AFTER INSERT ON `society` FOR EACH ROW BEGIN
    INSERT INTO sessions (sid, createdAt, updatedAt)
    VALUES (NEW.society_id, CURRENT_TIMESTAMP,Null );
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `society_update` AFTER UPDATE ON `society` FOR EACH ROW BEGIN
    INSERT INTO sessions (sid, createdAt, updatedAt)
    VALUES (NEW.society_id, NULL, CURRENT_TIMESTAMP);
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `team_member`
--

CREATE TABLE `team_member` (
  `member_id` varchar(9) NOT NULL,
  `roll_no` varchar(9) NOT NULL,
  `society_id` varchar(10) NOT NULL,
  `name` varchar(20) NOT NULL,
  `phone` int(11) NOT NULL,
  `position` varchar(20) NOT NULL,
  `Department` varchar(40) NOT NULL
) ;

--
-- Dumping data for table `team_member`
--

INSERT INTO `team_member` (`member_id`, `roll_no`, `society_id`, `name`, `phone`, `position`, `Department`) VALUES
('002', '22k-4400', 'S007', 'Anand kumar', 2147483647, 'President', 'Excom'),
('003', '21k-6666', 'S002', 'naresh', 2147483647, 'President', 'Excom');

--
-- Triggers `team_member`
--
DELIMITER $$
CREATE TRIGGER `check_team_member_phone` BEFORE INSERT ON `team_member` FOR EACH ROW BEGIN
    IF NEW.phone <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Phone number must be positive';
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('student','admin','society_manager') NOT NULL DEFAULT 'student',
  `email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `username`, `password`, `role`, `email`) VALUES
(2, 'bhavish', '$2a$10$8t1ZgA/5FqLSR2ll6UMZxOqRKJYQszjGl1RpCjR2vQn/anXGxT4Cm', 'student', 'ali@gmail.com'),
(3, 'anand', '$2a$10$c.xmRjS9sw/0jOV5C8TxbeDwCnMJNy8I6UjHboH5hYFQMdlH8Sbvy', 'admin', 'admin3@example.com'),
(4, 'ali_ansari', '$2a$10$JfLWAFGJ9rfJpEDYgwJNseD4SnYTriXzwdlr3LxAn68tMjgAH616y', 'student', 'ansari@gmail.com'),
(5, 'tushar12', '6e9996da426bc63317318d16be98515ca226e8be68a89857a1662b1e472179e84d84a8b869b81324a3c0ad832c2f4fa2de7aecd6142d69ee5847900290a10741', 'student', 'tushar@gmail.com'),
(7, 'sunny', '9582160d9393afcada235cab9b45b4ef21b83f6ae14f88b0e690fe736a343883e92a085747386393f3c577a7ade20dd441d296a0b0a7edb4719195bfeffa1ae2', 'student', 'sunny@gmail.com'),
(8, 'qasim', 'da9ae7e27baeee23d79302a957dc7f689065857df6135594b26042a10f064476af6feffea895b8ecb81511c063b90c5c1af194ef577aab7c7e367dc3b0e14722', 'admin', 'admin2@example.com'),
(9, 'suhail12', 'addb6231ed85fd68e483ad029cdd9f644cc796cc64115fc8817cdb069e62b47c4c80e5452c16bd6f9448b48d9b84aeb2cc4b9742aea162123beabc9dd024a9cc', 'student', 'suhail@gmail.com'),
(10, 'fatima', '4af54628d15de1a85b4a0fd54eadefa6c17cf5ac65b51885676aee2ed92abb7efa5d7921e8f72d8986c73f19054880aa80157a34eebf4151f20c8d9725f1e837', 'student', 'fatima@gmail.com');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_emails`
--
ALTER TABLE `admin_emails`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `competition`
--
ALTER TABLE `competition`
  ADD PRIMARY KEY (`competition_id`),
  ADD KEY `event_event_id` (`event_event_id`);

--
-- Indexes for table `comp_part`
--
ALTER TABLE `comp_part`
  ADD PRIMARY KEY (`participant_id`),
  ADD KEY `fk_competition_id` (`competition_id`);

--
-- Indexes for table `cp_c`
--
ALTER TABLE `cp_c`
  ADD PRIMARY KEY (`comp_part_pid`,`comp_comp_id`),
  ADD KEY `comp_comp_id` (`comp_comp_id`);

--
-- Indexes for table `event`
--
ALTER TABLE `event`
  ADD PRIMARY KEY (`event_id`),
  ADD KEY `society_sid` (`society_sid`);

--
-- Indexes for table `eventattendee`
--
ALTER TABLE `eventattendee`
  ADD PRIMARY KEY (`attendee_id`),
  ADD KEY `event_id` (`event_id`);

--
-- Indexes for table `event_eventattendee`
--
ALTER TABLE `event_eventattendee`
  ADD PRIMARY KEY (`event_event_id`,`eventattendee_aid`),
  ADD KEY `eventattendee_aid` (`eventattendee_aid`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `society`
--
ALTER TABLE `society`
  ADD PRIMARY KEY (`society_id`),
  ADD UNIQUE KEY `society_name_unique` (`society_name`);

--
-- Indexes for table `team_member`
--
ALTER TABLE `team_member`
  ADD PRIMARY KEY (`member_id`),
  ADD KEY `societyID` (`society_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `sessions`
--
ALTER TABLE `sessions`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=104;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `competition`
--
ALTER TABLE `competition`
  ADD CONSTRAINT `competition_ibfk_1` FOREIGN KEY (`event_event_id`) REFERENCES `event` (`event_id`) ON DELETE CASCADE;

--
-- Constraints for table `comp_part`
--
ALTER TABLE `comp_part`
  ADD CONSTRAINT `fk_competition_id` FOREIGN KEY (`competition_id`) REFERENCES `competition` (`competition_id`);

--
-- Constraints for table `cp_c`
--
ALTER TABLE `cp_c`
  ADD CONSTRAINT `cp_c_ibfk_1` FOREIGN KEY (`comp_part_pid`) REFERENCES `comp_part` (`participant_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cp_c_ibfk_2` FOREIGN KEY (`comp_comp_id`) REFERENCES `competition` (`competition_id`) ON DELETE CASCADE;

--
-- Constraints for table `event`
--
ALTER TABLE `event`
  ADD CONSTRAINT `event_ibfk_1` FOREIGN KEY (`society_sid`) REFERENCES `society` (`society_id`) ON DELETE CASCADE;

--
-- Constraints for table `eventattendee`
--
ALTER TABLE `eventattendee`
  ADD CONSTRAINT `eventattendee_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `event` (`event_id`) ON DELETE CASCADE;

--
-- Constraints for table `event_eventattendee`
--
ALTER TABLE `event_eventattendee`
  ADD CONSTRAINT `event_eventattendee_ibfk_1` FOREIGN KEY (`event_event_id`) REFERENCES `event` (`event_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `event_eventattendee_ibfk_2` FOREIGN KEY (`eventattendee_aid`) REFERENCES `eventattendee` (`attendee_id`) ON DELETE CASCADE;

--
-- Constraints for table `team_member`
--
ALTER TABLE `team_member`
  ADD CONSTRAINT `societyID` FOREIGN KEY (`society_id`) REFERENCES `society` (`society_id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
