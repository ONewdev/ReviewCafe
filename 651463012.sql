-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 29, 2024 at 11:11 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.0.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `651463012`
--

-- --------------------------------------------------------

--
-- Table structure for table `cafes`
--

CREATE TABLE `cafes` (
  `cafeID` int(11) NOT NULL AUTO_INCREMENT,
  `cafeName` varchar(255) NOT NULL,
  `detailsCafe` text NOT NULL,
  `openingHours` varchar(255) NOT NULL,
  `img` varchar(255) NOT NULL,
  `likes` int(11) NOT NULL DEFAULT 0,
  `countyID` int(11) NOT NULL,
  `userID` int(11) NOT NULL,
  PRIMARY KEY (`cafeID`),
  KEY `countyID` (`countyID`),
  KEY `userID` (`userID`),
  CONSTRAINT `cafes_ibfk_1` FOREIGN KEY (`countyID`) REFERENCES `county` (`countyID`),
  CONSTRAINT `cafes_ibfk_2` FOREIGN KEY (`userID`) REFERENCES `user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `county`
--

CREATE TABLE `county` (
  `countyID` int(3) NOT NULL AUTO_INCREMENT,
  `countyName` varchar(255) NOT NULL,
  PRIMARY KEY (`countyID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `likes`
--

CREATE TABLE `likes` (
  `userID` int(11) NOT NULL,
  `cafeID` int(11) NOT NULL,
  PRIMARY KEY (`userID`, `cafeID`),
  FOREIGN KEY (`userID`) REFERENCES `user`(`id`),
  FOREIGN KEY (`cafeID`) REFERENCES `cafes`(`cafeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `profilePicture` text DEFAULT NULL,
  `role` varchar(255) NOT NULL,
  `createdAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `favorites`
--

CREATE TABLE `favorites` (
  `favoriteID` int(11) NOT NULL AUTO_INCREMENT,
  `userID` int(11) NOT NULL,
  `cafeID` int(11) NOT NULL,
  `createdAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`favoriteID`),
  UNIQUE KEY `user_cafe_unique` (`userID`, `cafeID`),
  FOREIGN KEY (`userID`) REFERENCES `user` (`id`),
  FOREIGN KEY (`cafeID`) REFERENCES `cafes` (`cafeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `commentID` int(11) NOT NULL AUTO_INCREMENT,
  `userID` int(11) NOT NULL,
  `cafeID` int(11) NOT NULL,
  `comment` text NOT NULL,
  `createdAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `parentID` int(11) DEFAULT NULL,
  PRIMARY KEY (`commentID`),
  FOREIGN KEY (`userID`) REFERENCES `user` (`id`),
  FOREIGN KEY (`cafeID`) REFERENCES `cafes` (`cafeID`),
  FOREIGN KEY (`parentID`) REFERENCES `comments`(`commentID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
