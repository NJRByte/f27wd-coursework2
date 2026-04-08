-- phpMyAdmin SQL Dump
-- version 5.2.1deb3
-- https://www.phpmyadmin.net/
--
-- Host: mariadb-cloud-1.macs.hw.ac.uk:3306
-- Generation Time: Apr 08, 2026 at 07:31 PM
-- Server version: 10.3.39-MariaDB
-- PHP Version: 8.3.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `nr4018`
--

-- --------------------------------------------------------

--
-- Table structure for table `Category`
--

CREATE TABLE `Category` (
  `CategoryID` varchar(8) NOT NULL,
  `Name` varchar(255) NOT NULL,
  `Description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `Course`
--

CREATE TABLE `Course` (
  `CourseID` varchar(6) NOT NULL,
  `Title` varchar(255) NOT NULL,
  `Duration` int(11) DEFAULT NULL,
  `Level` int(11) DEFAULT NULL CHECK (`Level` between 1 and 10),
  `Price` decimal(10,2) DEFAULT NULL CHECK (`Price` <= 127000),
  `AverageRating` decimal(2,1) DEFAULT NULL CHECK (`AverageRating` between 1 and 5)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `Described_By`
--

CREATE TABLE `Described_By` (
  `CourseID` varchar(6) NOT NULL,
  `CategoryID` varchar(8) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `Enrolment`
--

CREATE TABLE `Enrolment` (
  `UserID` varchar(11) NOT NULL,
  `CourseID` varchar(6) NOT NULL,
  `CompletionStatus` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `Instructor`
--

CREATE TABLE `Instructor` (
  `InstructorID` varchar(8) NOT NULL,
  `Name` varchar(255) NOT NULL,
  `Bio` text DEFAULT NULL,
  `Experience` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `Provider`
--

CREATE TABLE `Provider` (
  `ProviderID` varchar(8) NOT NULL,
  `Name` varchar(255) NOT NULL,
  `Campus` varchar(255) DEFAULT NULL,
  `Organisation` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `Provides`
--

CREATE TABLE `Provides` (
  `ProviderID` varchar(8) NOT NULL,
  `CourseID` varchar(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `Review`
--

CREATE TABLE `Review` (
  `ReviewID` varchar(8) NOT NULL,
  `Rating` decimal(2,1) NOT NULL CHECK (`Rating` between 1 and 5),
  `Feedback` text DEFAULT NULL,
  `CompletionStatus` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `Teaches`
--

CREATE TABLE `Teaches` (
  `InstructorID` varchar(8) NOT NULL,
  `CourseID` varchar(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `User`
--

CREATE TABLE `User` (
  `UserID` varchar(11) NOT NULL,
  `Name` varchar(255) NOT NULL,
  `Email` varchar(255) NOT NULL,
  `TopicPreference` varchar(255) DEFAULT NULL,
  `LevelPreference` int(11) DEFAULT NULL CHECK (`LevelPreference` between 1 and 10)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `Written_About`
--

CREATE TABLE `Written_About` (
  `ReviewID` varchar(8) NOT NULL,
  `CourseID` varchar(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `Written_By`
--

CREATE TABLE `Written_By` (
  `ReviewID` varchar(8) NOT NULL,
  `UserID` varchar(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `Category`
--
ALTER TABLE `Category`
  ADD PRIMARY KEY (`CategoryID`);

--
-- Indexes for table `Course`
--
ALTER TABLE `Course`
  ADD PRIMARY KEY (`CourseID`);

--
-- Indexes for table `Described_By`
--
ALTER TABLE `Described_By`
  ADD PRIMARY KEY (`CourseID`,`CategoryID`),
  ADD KEY `CategoryID` (`CategoryID`);

--
-- Indexes for table `Enrolment`
--
ALTER TABLE `Enrolment`
  ADD PRIMARY KEY (`UserID`,`CourseID`),
  ADD KEY `CourseID` (`CourseID`);

--
-- Indexes for table `Instructor`
--
ALTER TABLE `Instructor`
  ADD PRIMARY KEY (`InstructorID`);

--
-- Indexes for table `Provider`
--
ALTER TABLE `Provider`
  ADD PRIMARY KEY (`ProviderID`);

--
-- Indexes for table `Provides`
--
ALTER TABLE `Provides`
  ADD PRIMARY KEY (`ProviderID`,`CourseID`),
  ADD KEY `CourseID` (`CourseID`);

--
-- Indexes for table `Review`
--
ALTER TABLE `Review`
  ADD PRIMARY KEY (`ReviewID`);

--
-- Indexes for table `Teaches`
--
ALTER TABLE `Teaches`
  ADD PRIMARY KEY (`InstructorID`,`CourseID`),
  ADD KEY `CourseID` (`CourseID`);

--
-- Indexes for table `User`
--
ALTER TABLE `User`
  ADD PRIMARY KEY (`UserID`),
  ADD UNIQUE KEY `Email` (`Email`);

--
-- Indexes for table `Written_About`
--
ALTER TABLE `Written_About`
  ADD PRIMARY KEY (`ReviewID`,`CourseID`),
  ADD KEY `CourseID` (`CourseID`);

--
-- Indexes for table `Written_By`
--
ALTER TABLE `Written_By`
  ADD PRIMARY KEY (`ReviewID`,`UserID`),
  ADD KEY `UserID` (`UserID`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `Described_By`
--
ALTER TABLE `Described_By`
  ADD CONSTRAINT `Described_By_ibfk_1` FOREIGN KEY (`CourseID`) REFERENCES `Course` (`CourseID`),
  ADD CONSTRAINT `Described_By_ibfk_2` FOREIGN KEY (`CategoryID`) REFERENCES `Category` (`CategoryID`);

--
-- Constraints for table `Enrolment`
--
ALTER TABLE `Enrolment`
  ADD CONSTRAINT `Enrolment_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `User` (`UserID`),
  ADD CONSTRAINT `Enrolment_ibfk_2` FOREIGN KEY (`CourseID`) REFERENCES `Course` (`CourseID`);

--
-- Constraints for table `Provides`
--
ALTER TABLE `Provides`
  ADD CONSTRAINT `Provides_ibfk_1` FOREIGN KEY (`ProviderID`) REFERENCES `Provider` (`ProviderID`),
  ADD CONSTRAINT `Provides_ibfk_2` FOREIGN KEY (`CourseID`) REFERENCES `Course` (`CourseID`);

--
-- Constraints for table `Teaches`
--
ALTER TABLE `Teaches`
  ADD CONSTRAINT `Teaches_ibfk_1` FOREIGN KEY (`InstructorID`) REFERENCES `Instructor` (`InstructorID`),
  ADD CONSTRAINT `Teaches_ibfk_2` FOREIGN KEY (`CourseID`) REFERENCES `Course` (`CourseID`);

--
-- Constraints for table `Written_About`
--
ALTER TABLE `Written_About`
  ADD CONSTRAINT `Written_About_ibfk_1` FOREIGN KEY (`ReviewID`) REFERENCES `Review` (`ReviewID`),
  ADD CONSTRAINT `Written_About_ibfk_2` FOREIGN KEY (`CourseID`) REFERENCES `Course` (`CourseID`);

--
-- Constraints for table `Written_By`
--
ALTER TABLE `Written_By`
  ADD CONSTRAINT `Written_By_ibfk_1` FOREIGN KEY (`ReviewID`) REFERENCES `Review` (`ReviewID`),
  ADD CONSTRAINT `Written_By_ibfk_2` FOREIGN KEY (`UserID`) REFERENCES `User` (`UserID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
