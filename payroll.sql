-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Sep 19, 2025 at 08:28 AM
-- Server version: 9.1.0
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `payroll`
--

-- --------------------------------------------------------

--
-- Table structure for table `attendance`
--

DROP TABLE IF EXISTS `attendance`;
CREATE TABLE IF NOT EXISTS `attendance` (
  `employeeID` int NOT NULL,
  `date` date NOT NULL,
  `timeIn` int NOT NULL,
  `timeOut` int NOT NULL,
  `late` int NOT NULL,
  `overtime` int NOT NULL,
  PRIMARY KEY (`employeeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `attendance`
--

INSERT INTO `attendance` (`employeeID`, `date`, `timeIn`, `timeOut`, `late`, `overtime`) VALUES
(55281, '2025-09-09', 7, 6, 5, 3),
(82651, '2025-09-27', 6, 5, 3, 4);

-- --------------------------------------------------------

--
-- Table structure for table `department`
--

DROP TABLE IF EXISTS `department`;
CREATE TABLE IF NOT EXISTS `department` (
  `departmentID` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `dept head` varchar(255) NOT NULL,
  `office location` varchar(255) NOT NULL,
  PRIMARY KEY (`departmentID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `department`
--

INSERT INTO `department` (`departmentID`, `name`, `dept head`, `office location`) VALUES
(11, '[nicole]', '', '[CE building]'),
(22, '[keila]', '', '[IT building]');

-- --------------------------------------------------------

--
-- Table structure for table `employee`
--

DROP TABLE IF EXISTS `employee`;
CREATE TABLE IF NOT EXISTS `employee` (
  `employeeID` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `lastname` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` int NOT NULL,
  `department` varchar(255) NOT NULL,
  `position` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  PRIMARY KEY (`employeeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `employee`
--

INSERT INTO `employee` (`employeeID`, `name`, `lastname`, `username`, `password`, `department`, `position`, `email`) VALUES
(55281, 'keila', 'benliro', 'kekemwapss\r\n', 123456, '', 'janitor', 'kekemwa@gmail.com'),
(82651, 'angel', 'gaquit', 'angelyyy', 78910, '', 'student', 'angel@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `payroll`
--

DROP TABLE IF EXISTS `payroll`;
CREATE TABLE IF NOT EXISTS `payroll` (
  `payrollID` int NOT NULL,
  `employeeID` int NOT NULL,
  `salaryID` int NOT NULL,
  `payPeriodStart` int NOT NULL,
  `payPeriodEnd` int NOT NULL,
  `netPay` int NOT NULL,
  PRIMARY KEY (`salaryID`),
  KEY `payrollID` (`payrollID`),
  KEY `employeeID` (`employeeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `payroll`
--

INSERT INTO `payroll` (`payrollID`, `employeeID`, `salaryID`, `payPeriodStart`, `payPeriodEnd`, `netPay`) VALUES
(101, 55281, 201, 7, 12, 50000),
(102, 82651, 202, 6, 11, 70000);

-- --------------------------------------------------------

--
-- Table structure for table `salaries`
--

DROP TABLE IF EXISTS `salaries`;
CREATE TABLE IF NOT EXISTS `salaries` (
  `salaryID` int NOT NULL,
  `salary` int NOT NULL,
  `amount incentives` int NOT NULL,
  PRIMARY KEY (`salaryID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `salaries`
--

INSERT INTO `salaries` (`salaryID`, `salary`, `amount incentives`) VALUES
(201, 30000, 1500),
(202, 35000, 25000);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `employee`
--
ALTER TABLE `employee`
  ADD CONSTRAINT `employee_ibfk_1` FOREIGN KEY (`employeeID`) REFERENCES `attendance` (`employeeID`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `payroll`
--
ALTER TABLE `payroll`
  ADD CONSTRAINT `payroll_ibfk_1` FOREIGN KEY (`salaryID`) REFERENCES `salaries` (`salaryID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `payroll_ibfk_2` FOREIGN KEY (`employeeID`) REFERENCES `attendance` (`employeeID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `payroll_ibfk_3` FOREIGN KEY (`employeeID`) REFERENCES `employee` (`employeeID`) ON DELETE RESTRICT ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
