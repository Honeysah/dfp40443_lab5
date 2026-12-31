-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 31, 2026 at 07:15 AM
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
-- Database: `lab_loan`
--

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`) VALUES
(2, 'Elektronik'),
(3, 'Multimedia'),
(4, 'Perabot'),
(1, 'Rangkaian');

--
-- Dumping data for table `equipment`
--

INSERT INTO `equipment` (`id`, `category_id`, `code`, `name`, `quantity`) VALUES
(1, 1, 'NET-01', 'Penguji kabel RJ45', 6),
(2, 1, 'NET-02', 'Suis 8 port', 4),
(3, 1, 'NET-03', 'Penghala tanpa wayar', 3),
(4, 2, 'ELE-01', 'Arduino Uno', 12),
(5, 2, 'ELE-02', 'Multimeter digital', 8),
(6, 2, 'ELE-03', 'Raspberry Pi 4', 2),
(7, 3, 'MUL-01', 'Kamera DSLR', 2),
(8, 3, 'MUL-02', 'Mikrofon USB', 5);

--
-- Dumping data for table `loans`
--

INSERT INTO `loans` (`id`, `borrower_name`, `loan_date`, `returned_at`) VALUES
(1, 'Aina', '2026-12-01', '2026-12-03 10:00:00'),
(2, 'Badrul', '2026-12-08', NULL),
(3, 'Chong', '2026-12-10', NULL);

--
-- Dumping data for table `loan_items`
--

INSERT INTO `loan_items` (`loan_id`, `equipment_id`, `quantity`) VALUES
(1, 4, 2),
(1, 5, 1),
(2, 1, 1),
(2, 2, 1),
(3, 4, 3);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
