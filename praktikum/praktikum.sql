-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.0.30 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.1.0.6537
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for praktikum_baru
CREATE DATABASE IF NOT EXISTS `praktikum_baru` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `praktikum_baru`;

-- Dumping structure for table praktikum_baru.mahasiswa
CREATE TABLE IF NOT EXISTS `mahasiswa` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nama` varchar(100) DEFAULT NULL,
  `nim` varchar(20) DEFAULT NULL,
  `jurusan` varchar(50) DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `jenis_kelamin` enum('Laki-laki','Perempuan') DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table praktikum_baru.mahasiswa: ~40 rows (approximately)
INSERT INTO `mahasiswa` (`id`, `nama`, `nim`, `jurusan`, `tanggal_lahir`, `jenis_kelamin`) VALUES
	(1, 'Ahmad Fauzan', '221001', 'Teknik Informatika', '2003-01-12', 'Laki-laki'),
	(2, 'Bella Maharani', '221002', 'Sistem Informasi', '2002-03-24', 'Perempuan'),
	(3, 'Candra Wijaya', '221003', 'Manajemen', '2001-07-19', 'Laki-laki'),
	(4, 'Dewi Lestari', '221004', 'Akuntansi', '2002-09-14', 'Perempuan'),
	(5, 'Erlangga Putra', '221005', 'Teknik Informatika', '2003-02-28', 'Laki-laki'),
	(6, 'Farah Nabila', '221006', 'Sistem Informasi', '2001-11-05', 'Perempuan'),
	(7, 'Gilang Ramadhan', '221007', 'Manajemen', '2002-06-18', 'Laki-laki'),
	(8, 'Husna Safira', '221008', 'Akuntansi', '2003-05-07', 'Perempuan'),
	(9, 'Iqbal Prasetyo', '221009', 'Teknik Informatika', '2001-12-01', 'Laki-laki'),
	(10, 'Jihan Aulia', '221010', 'Sistem Informasi', '2002-08-21', 'Perempuan'),
	(11, 'Kevin Saputra', '221011', 'Manajemen', '2003-04-10', 'Laki-laki'),
	(12, 'Laila Khairunnisa', '221012', 'Akuntansi', '2001-10-15', 'Perempuan'),
	(13, 'Muhammad Rizky', '221013', 'Teknik Informatika', '2002-01-17', 'Laki-laki'),
	(14, 'Nadia Putri', '221014', 'Sistem Informasi', '2003-03-30', 'Perempuan'),
	(15, 'Ozan Maulana', '221015', 'Manajemen', '2001-09-09', 'Laki-laki'),
	(16, 'Putri Amelia', '221016', 'Akuntansi', '2002-07-12', 'Perempuan'),
	(17, 'Qomaruddin', '221017', 'Teknik Informatika', '2003-06-25', 'Laki-laki'),
	(18, 'Rahmawati', '221018', 'Sistem Informasi', '2001-04-04', 'Perempuan'),
	(19, 'Syahrul Anam', '221019', 'Manajemen', '2002-02-22', 'Laki-laki'),
	(20, 'Tasya Kirana', '221020', 'Akuntansi', '2003-08-11', 'Perempuan'),
	(21, 'Umar Faruq', '221021', 'Teknik Informatika', '2001-05-13', 'Laki-laki'),
	(22, 'Vina Marlina', '221022', 'Sistem Informasi', '2002-12-27', 'Perempuan'),
	(23, 'Wahyu Setiawan', '221023', 'Manajemen', '2003-09-16', 'Laki-laki'),
	(24, 'Xavier Aldino', '221024', 'Akuntansi', '2001-06-06', 'Laki-laki'),
	(25, 'Yolanda Sari', '221025', 'Teknik Informatika', '2002-11-29', 'Perempuan'),
	(26, 'Zaki Mubarak', '221026', 'Sistem Informasi', '2003-07-08', 'Laki-laki'),
	(27, 'Aisyah Ramadhani', '221027', 'Manajemen', '2001-01-26', 'Perempuan'),
	(28, 'Bagus Permana', '221028', 'Akuntansi', '2002-10-03', 'Laki-laki'),
	(29, 'Celine Octavia', '221029', 'Teknik Informatika', '2003-02-14', 'Perempuan'),
	(30, 'Daffa Alfarizi', '221030', 'Sistem Informasi', '2001-08-18', 'Laki-laki'),
	(31, 'Elsa Maharani', '221031', 'Manajemen', '2002-05-22', 'Perempuan'),
	(32, 'Fikri Hidayat', '221032', 'Akuntansi', '2003-11-01', 'Laki-laki'),
	(33, 'Gina Aprilia', '221033', 'Teknik Informatika', '2001-03-09', 'Perempuan'),
	(34, 'Haikal Akbar', '221034', 'Sistem Informasi', '2002-04-28', 'Laki-laki'),
	(35, 'Indah Permatasari', '221035', 'Manajemen', '2003-12-20', 'Perempuan'),
	(36, 'Jefri Kurniawan', '221036', 'Akuntansi', '2001-07-17', 'Laki-laki'),
	(37, 'Kirana Putri', '221037', 'Teknik Informatika', '2002-09-02', 'Perempuan'),
	(38, 'Lutfi Hakim', '221038', 'Sistem Informasi', '2003-01-31', 'Laki-laki'),
	(39, 'Meylani Safitri', '221039', 'Manajemen', '2001-11-23', 'Perempuan'),
	(40, 'Naufal Fadillah', '221040', 'Akuntansi', '2002-06-15', 'Laki-laki');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
