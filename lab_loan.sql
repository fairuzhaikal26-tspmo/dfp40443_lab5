-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.4.3 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.8.0.6908
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for lab_loan
CREATE DATABASE IF NOT EXISTS `lab_loan` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `lab_loan`;

-- Dumping structure for table lab_loan.categories
CREATE TABLE IF NOT EXISTS `categories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table lab_loan.categories: ~4 rows (approximately)
INSERT INTO `categories` (`id`, `name`) VALUES
	(2, 'Elektronik'),
	(3, 'Multimedia'),
	(4, 'Perabot'),
	(1, 'Rangkaian');

-- Dumping structure for table lab_loan.equipment
CREATE TABLE IF NOT EXISTS `equipment` (
  `id` int NOT NULL AUTO_INCREMENT,
  `category_id` int NOT NULL,
  `code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `equipment_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `equipment_chk_1` CHECK ((`quantity` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table lab_loan.equipment: ~8 rows (approximately)
INSERT INTO `equipment` (`id`, `category_id`, `code`, `name`, `quantity`) VALUES
	(1, 1, 'NET-01', 'Penguji kabel RJ45', 6),
	(2, 1, 'NET-02', 'Suis 8 port', 4),
	(3, 1, 'NET-03', 'Penghala tanpa wayar', 3),
	(4, 2, 'ELE-01', 'Arduino Uno', 12),
	(5, 2, 'ELE-02', 'Multimeter digital', 8),
	(6, 2, 'ELE-03', 'Raspberry Pi 4', 2),
	(7, 3, 'MUL-01', 'Kamera DSLR', 2),
	(8, 3, 'MUL-02', 'Mikrofon USB', 5);

-- Dumping structure for table lab_loan.loans
CREATE TABLE IF NOT EXISTS `loans` (
  `id` int NOT NULL AUTO_INCREMENT,
  `borrower_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `loan_date` date NOT NULL,
  `returned_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table lab_loan.loans: ~3 rows (approximately)
INSERT INTO `loans` (`id`, `borrower_name`, `loan_date`, `returned_at`) VALUES
	(1, 'Aina', '2026-12-01', '2026-12-03 10:00:00'),
	(2, 'Badrul', '2026-12-08', NULL),
	(3, 'Chong', '2026-12-10', NULL);

-- Dumping structure for table lab_loan.loan_items
CREATE TABLE IF NOT EXISTS `loan_items` (
  `loan_id` int NOT NULL,
  `equipment_id` int NOT NULL,
  `quantity` int NOT NULL,
  PRIMARY KEY (`loan_id`,`equipment_id`),
  KEY `equipment_id` (`equipment_id`),
  CONSTRAINT `loan_items_ibfk_1` FOREIGN KEY (`loan_id`) REFERENCES `loans` (`id`) ON DELETE CASCADE,
  CONSTRAINT `loan_items_ibfk_2` FOREIGN KEY (`equipment_id`) REFERENCES `equipment` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `loan_items_chk_1` CHECK ((`quantity` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table lab_loan.loan_items: ~5 rows (approximately)
INSERT INTO `loan_items` (`loan_id`, `equipment_id`, `quantity`) VALUES
	(1, 4, 2),
	(1, 5, 1),
	(2, 1, 1),
	(2, 2, 1),
	(3, 4, 3);

-- Dumping structure for table lab_loan.maintenance
CREATE TABLE IF NOT EXISTS `maintenance` (
  `id` int NOT NULL,
  `equipment` int DEFAULT NULL,
  `date` date DEFAULT NULL,
  `notes` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cost` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK_maintenance_equipment` (`equipment`),
  CONSTRAINT `FK_maintenance_equipment` FOREIGN KEY (`equipment`) REFERENCES `equipment` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table lab_loan.maintenance: ~2 rows (approximately)
INSERT INTO `maintenance` (`id`, `equipment`, `date`, `notes`, `cost`) VALUES
	(1, 1, '2026-12-15', 'Recalibration', 45.00),
	(2, 2, '2026-12-18', 'Fix port', 120.50);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
