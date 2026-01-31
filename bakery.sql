-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 21, 2025 at 10:49 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.1.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `bakery`
--

-- --------------------------------------------------------

--
-- Table structure for table `account`
--

CREATE TABLE `account` (
  `accountid` int(11) NOT NULL,
  `username` varchar(25) NOT NULL,
  `password` varchar(25) NOT NULL,
  `confirmpassword` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `account`
--

INSERT INTO `account` (`accountid`, `username`, `password`, `confirmpassword`) VALUES
(1, 'bakeryadmin', 'admin', 'admin2');

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `messageid` int(11) NOT NULL,
  `fullname` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `phone` varchar(25) NOT NULL,
  `address` varchar(50) NOT NULL,
  `bread` varchar(25) NOT NULL,
  `quantity` varchar(25) NOT NULL,
  `dateneed` varchar(25) NOT NULL,
  `deliveryorpickup` varchar(25) NOT NULL,
  `message` varchar(250) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`messageid`, `fullname`, `email`, `phone`, `address`, `bread`, `quantity`, `dateneed`, `deliveryorpickup`, `message`) VALUES
(3, 'awe', 'awe@gmail.com', 'awe', 'awe', 'awea', '232', '2025-05-21', 'awd', 'aweawe'),
(4, 'aweawe', 'awe', 'awe', 'awe', 'awe', '', '2025-05-08', 'awe', 'aweawe');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `orderid` int(11) NOT NULL,
  `fullname` varchar(50) NOT NULL,
  `address` varchar(50) NOT NULL,
  `phone` varchar(25) NOT NULL,
  `email` varchar(50) NOT NULL,
  `item_name` varchar(50) NOT NULL,
  `price` varchar(25) NOT NULL,
  `quantity` varchar(25) NOT NULL,
  `sub_total` varchar(25) NOT NULL,
  `created_at` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`orderid`, `fullname`, `address`, `phone`, `email`, `item_name`, `price`, `quantity`, `sub_total`, `created_at`) VALUES
(3, 'awe', 'qawwea', 'a2321', 'awe', 'Hopia', '10.00', '1', '10.00', '2025-05-21 14:47:02'),
(5, 'keian', '1231', '231', 'keian@gmail.com', 'Pandesal', '5.00', '1', '5.00', '2025-05-21 14:47:36'),
(6, 'awe', '21313', '23', 'awe@gmail.com', 'Spanish', '10.00', '1', '10.00', '2025-05-21 15:22:11'),
(7, 'awe', '21313', '23', 'awe@gmail.com', 'Pan De Coco', '10.00', '1', '10.00', '2025-05-21 15:22:11'),
(8, 'awe', '21313', '23', 'awe@gmail.com', 'Pandesal', '5.00', '1', '5.00', '2025-05-21 15:22:11'),
(9, 'awe', '21313', '23', 'awe@gmail.com', 'Ensaymada', '10.00', '1', '10.00', '2025-05-21 15:22:11'),
(10, 'pandesalsal', '123', '231', '21312', 'Pandesal', '5.00', '1', '5.00', '2025-05-21 15:22:38');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `account`
--
ALTER TABLE `account`
  ADD PRIMARY KEY (`accountid`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`messageid`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`orderid`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `account`
--
ALTER TABLE `account`
  MODIFY `accountid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `messageid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `orderid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
