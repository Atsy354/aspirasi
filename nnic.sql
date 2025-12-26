-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 14, 2025 at 10:03 AM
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
-- Database: `nnic`
--

-- --------------------------------------------------------

--
-- Table structure for table `article`
--

CREATE TABLE `article` (
  `id` int(11) NOT NULL,
  `judul` text NOT NULL,
  `isi` text NOT NULL,
  `gambar` text NOT NULL,
  `tanggal` datetime NOT NULL,
  `username` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `aspirasi`
--

CREATE TABLE `aspirasi` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `nim` varchar(15) NOT NULL,
  `jurusan` varchar(50) DEFAULT NULL,
  `kategori` enum('Ruang Kelas','Sarana & Prasarana Penunjang KBM','Area Parkir','Lainnya','Toilet') DEFAULT NULL,
  `isi_aspirasi` text NOT NULL,
  `status` enum('Menunggu','Diproses','Selesai') DEFAULT 'Menunggu',
  `tanggal` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `aspirasi`
--

INSERT INTO `aspirasi` (`id`, `nama`, `nim`, `jurusan`, `kategori`, `isi_aspirasi`, `status`, `tanggal`) VALUES
(2, 'rienshigoat', 'A11.2023.15021', 'Teknik Informatika', 'Area Parkir', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Vel eveniet nemo et in asperiores ullam. Totam veniam sint, commodi sed optio illo nesciunt laudantium eum sapiente, quos laboriosam magnam perferendis. Lorem ipsum dolor sit amet consectetur adipisicing elit. Vel eveniet nemo et in asperiores ullam. Totam veniam sint, commodi sed optio illo nesciunt laudantium eum sapiente, quos laboriosam magnam perferendis.Lorem ipsum dolor sit amet consectetur adipisicing elit. Vel eveniet nemo et in asperiores ullam. Totam veniam sint, commodi sed optio illo nesciunt laudantium eum sapiente, quos laboriosam magnam perferendis.', 'Selesai', '2025-10-06 12:45:16'),
(4, 'ammar', 'A11.2023.15021', 'Manajemen', 'Ruang Kelas', 'sadsadasd', 'Diproses', '2025-10-07 04:52:27'),
(5, 'rienn', '12312', 'asdas', 'Ruang Kelas', 'hyduph jokoweee', 'Selesai', '2025-10-14 06:12:49'),
(6, 'rienn', '12321', 'kasdkas', 'Sarana & Prasarana Penunjang KBM', 'hgh', 'Selesai', '2025-10-14 06:58:51'),
(7, 'rienn', 'A11.2023.15021', 'Manajemen', 'Ruang Kelas', 'KUMIS TERLALU TEBALL', 'Menunggu', '2025-10-14 07:32:27'),
(8, 'niko', '21312', 'ti', 'Area Parkir', 'doyan beep', 'Menunggu', '2025-10-14 07:46:16'),
(9, 'niko', '12312', 'adsa', 'Sarana & Prasarana Penunjang KBM', 'bau rokok', 'Menunggu', '2025-10-14 07:47:24'),
(10, 'niko', '21312', 'Manajemen', 'Area Parkir', '21313', 'Menunggu', '2025-10-14 07:49:49'),
(12, 'niko', 'A11.2023.15021', 'ti', 'Toilet', '32423', 'Menunggu', '2025-10-14 07:52:34'),
(13, 'niko', 'A11.2023.15021', 'asdas', 'Ruang Kelas', 'asdas', 'Menunggu', '2025-10-14 08:01:16');

-- --------------------------------------------------------

--
-- Table structure for table `gallery`
--

CREATE TABLE `gallery` (
  `id` int(11) NOT NULL,
  `judul` text NOT NULL,
  `gambar` text NOT NULL,
  `tanggal` date NOT NULL,
  `username` varchar(50) NOT NULL,
  `nama` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','mahasiswa') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `username`, `password`, `role`) VALUES
(1, 'admin', '0192023a7bbd73250516f069df18b500', 'admin'),
(2, 'rienn', 'ab654285884385bffbdf510b24fa38ae', 'mahasiswa'),
(3, 'Heru', '$2y$10$MT8fO3yMpJ9Dkg1jaZFRyOkwN2Y20usFoaPClWBzujgR5BFM2B8we', ''),
(4, 'niko', '$2y$10$R1RMUyvRyc6iI0XFSiL/SuaF350uo.ltBsD7IHCwzFS7W2LkqSmEi', 'mahasiswa');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `article`
--
ALTER TABLE `article`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `aspirasi`
--
ALTER TABLE `aspirasi`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `gallery`
--
ALTER TABLE `gallery`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `article`
--
ALTER TABLE `article`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `aspirasi`
--
ALTER TABLE `aspirasi`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `gallery`
--
ALTER TABLE `gallery`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
