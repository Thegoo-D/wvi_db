-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 16, 2026 at 04:56 AM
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
-- Database: `db_wvi`
--

-- --------------------------------------------------------
-- --------------------------------------------------------
-- MAIN QUERIES FOR WVI DATABSE
-- --------------------------------------------------------
--
-- Table structure for table `allocates`
--

CREATE TABLE `allocates` (
  `allocation_id` int(11) NOT NULL,
  `fund_id` int(11) NOT NULL,
  `ngo_id` int(11) NOT NULL,
  `program_id` int(11) NOT NULL,
  `beneficiary_id` int(11) NOT NULL,
  `allocation_amount` decimal(15,2) NOT NULL,
  `allocation_status` enum('Pending','Distributed','Received','Cancelled') NOT NULL DEFAULT 'Pending',
  `distributed_allocation_date` date DEFAULT NULL,
  `received_allocation_date` date DEFAULT NULL
) ;

--
-- Dumping data for table `allocates`
--

INSERT INTO `allocates` (`allocation_id`, `fund_id`, `ngo_id`, `program_id`, `beneficiary_id`, `allocation_amount`, `allocation_status`, `distributed_allocation_date`, `received_allocation_date`) VALUES
(1, 1, 1, 1, 1, 1500000.00, 'Received', '2026-10-05', '2026-10-07'),
(2, 2, 2, 2, 2, 1200000.00, 'Received', '2026-10-08', '2026-10-10'),
(3, 3, 3, 3, 3, 2000000.00, 'Distributed', '2026-10-12', NULL),
(4, 4, 4, 4, 4, 1800000.00, 'Received', '2026-10-15', '2026-10-17'),
(5, 5, 5, 5, 5, 900000.00, 'Pending', NULL, NULL),
(6, 6, 6, 6, 6, 1100000.00, 'Received', '2026-10-20', '2026-10-22'),
(7, 7, 7, 7, 7, 1300000.00, 'Cancelled', NULL, NULL),
(8, 8, 8, 8, 8, 2500000.00, 'Pending', NULL, NULL),
(9, 9, 9, 9, 9, 1000000.00, 'Received', '2026-10-28', '2026-10-30'),
(10, 1, 10, 10, 10, 800000.00, 'Received', '2026-11-02', '2026-11-04'),
(11, 2, 1, 1, 11, 1400000.00, 'Distributed', '2026-11-06', NULL),
(12, 3, 2, 2, 12, 1250000.00, 'Received', '2026-11-10', '2026-11-12'),
(13, 4, 3, 3, 1, 1750000.00, 'Received', '2026-11-14', '2026-11-16'),
(14, 5, 4, 4, 2, 950000.00, 'Cancelled', NULL, NULL),
(15, 6, 5, 5, 3, 1050000.00, 'Pending', NULL, NULL),
(16, 7, 6, 6, 4, 1350000.00, 'Received', '2026-11-21', '2026-11-23'),
(17, 8, 7, 7, 5, 2200000.00, 'Distributed', '2026-11-26', NULL),
(18, 9, 8, 8, 6, 1150000.00, 'Pending', NULL, NULL),
(19, 1, 9, 9, 7, 1600000.00, 'Received', '2026-12-01', '2026-12-03'),
(20, 2, 10, 10, 8, 850000.00, 'Received', '2026-12-04', '2026-12-06'),
(21, 3, 1, 1, 9, 1900000.00, 'Distributed', '2026-12-08', NULL),
(22, 4, 2, 2, 10, 1450000.00, 'Received', '2026-12-09', '2026-12-10');

-- --------------------------------------------------------

--
-- Table structure for table `benefactor`
--

CREATE TABLE `benefactor` (
  `benefactor_id` int(11) NOT NULL,
  `registration_date` date NOT NULL,
  `benefactor_name` varchar(100) NOT NULL,
  `phone_number` varchar(20) NOT NULL,
  `address` varchar(255) NOT NULL,
  `email` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `benefactor`
--

INSERT INTO `benefactor` (`benefactor_id`, `registration_date`, `benefactor_name`, `phone_number`, `address`, `email`) VALUES
(1, '2026-09-01', 'Andi Pratama', '0812-3456-0001', 'Jl. Ahmad Yani No. 12, Surabaya', 'andi.pratama@example.org'),
(2, '2026-09-03', 'Budi Santoso', '0812-3456-0002', 'Jl. Darmo No. 45, Surabaya', 'budi.santoso@example.org'),
(3, '2026-09-05', 'Citra Lestari', '0812-3456-0003', 'Jl. Diponegoro No. 8, Sidoarjo', 'citra.lestari@example.org'),
(4, '2026-09-08', 'Dewi Anggraini', '0812-3456-0004', 'Jl. Basuki Rahmat No. 19, Surabaya', 'dewi.anggraini@example.org'),
(5, '2026-09-10', 'Eko Wijaya', '0812-3456-0005', 'Jl. Gubeng Kertajaya No. 33, Surabaya', 'eko.wijaya@example.org'),
(6, '2026-09-12', 'Fitri Handayani', '0812-3456-0006', 'Jl. Raya Waru No. 21, Sidoarjo', 'fitri.handayani@example.org'),
(7, '2026-09-15', 'Gilang Ramadhan', '0812-3456-0007', 'Jl. Manyar Kertoarjo No. 5, Surabaya', 'gilang.ramadhan@example.org'),
(8, '2026-09-18', 'Hana Permata', '0812-3456-0008', 'Jl. Merr Kalijudan No. 14, Surabaya', 'hana.permata@example.org'),
(9, '2026-09-20', 'Indra Kusuma', '0812-3456-0009', 'Jl. Pahlawan No. 77, Mojokerto', 'indra.kusuma@example.org'),
(10, '2026-09-22', 'Joko Susilo', '0812-3456-0010', 'Jl. Veteran No. 3, Gresik', 'joko.susilo@example.org'),
(11, '2026-09-25', 'Kartika Sari', '0812-3456-0011', 'Jl. Pemuda No. 50, Surabaya', 'kartika.sari@example.org'),
(12, '2026-09-28', 'Lukman Hakim', '0812-3456-0012', 'Jl. Tunjungan No. 9, Surabaya', 'lukman.hakim@example.org');

-- --------------------------------------------------------

--
-- Table structure for table `beneficiary`
--

CREATE TABLE `beneficiary` (
  `beneficiary_id` int(11) NOT NULL,
  `beneficiary_name` varchar(100) NOT NULL,
  `age` int(11) NOT NULL,
  `gender` enum('Male','Female') NOT NULL,
  `beneficiary_type` varchar(60) NOT NULL,
  `sponsorship_status` enum('Available','Sponsored') NOT NULL DEFAULT 'Available'
) ;

--
-- Dumping data for table `beneficiary`
--

INSERT INTO `beneficiary` (`beneficiary_id`, `beneficiary_name`, `age`, `gender`, `beneficiary_type`, `sponsorship_status`) VALUES
(1, 'Anak Asuh 01', 7, 'Male', 'Pelajar SD', 'Sponsored'),
(2, 'Anak Asuh 02', 9, 'Female', 'Pelajar SD', 'Sponsored'),
(3, 'Anak Asuh 03', 12, 'Male', 'Pelajar SMP', 'Available'),
(4, 'Anak Asuh 04', 14, 'Female', 'Pelajar SMP', 'Sponsored'),
(5, 'Anak Asuh 05', 6, 'Male', 'Anak Pra-Sekolah', 'Available'),
(6, 'Anak Asuh 06', 15, 'Female', 'Pelajar SMA', 'Sponsored'),
(7, 'Anak Asuh 07', 10, 'Male', 'Pelajar SD', 'Available'),
(8, 'Anak Asuh 08', 8, 'Female', 'Pelajar SD', 'Sponsored'),
(9, 'Anak Asuh 09', 13, 'Male', 'Pelajar SMP', 'Available'),
(10, 'Anak Asuh 10', 16, 'Female', 'Pelajar SMA', 'Sponsored'),
(11, 'Anak Asuh 11', 5, 'Male', 'Balita Gizi', 'Available'),
(12, 'Anak Asuh 12', 11, 'Female', 'Pelajar SD', 'Sponsored');

-- --------------------------------------------------------

--
-- Table structure for table `donates`
--

CREATE TABLE `donates` (
  `donation_id` int(11) NOT NULL,
  `benefactor_id` int(11) NOT NULL,
  `fund_id` int(11) NOT NULL,
  `donation_amount` decimal(15,2) NOT NULL,
  `donation_date` date NOT NULL,
  `payment_status` enum('Pending','Success','Failed') NOT NULL DEFAULT 'Pending',
  `payment_method` enum('QRIS','Transfer','Virtual Account','E-Wallet') NOT NULL,
  `transaction_reference` varchar(50) NOT NULL
) ;

--
-- Dumping data for table `donates`
--

INSERT INTO `donates` (`donation_id`, `benefactor_id`, `fund_id`, `donation_amount`, `donation_date`, `payment_status`, `payment_method`, `transaction_reference`) VALUES
(1, 1, 1, 500000.00, '2026-10-02', 'Success', 'QRIS', 'TRX-DON-001'),
(2, 2, 2, 750000.00, '2026-10-05', 'Success', 'Transfer', 'TRX-DON-002'),
(3, 3, 3, 300000.00, '2026-10-08', 'Pending', 'Virtual Account', 'TRX-DON-003'),
(4, 4, 4, 1000000.00, '2026-10-12', 'Success', 'E-Wallet', 'TRX-DON-004'),
(5, 5, 5, 250000.00, '2026-10-15', 'Failed', 'QRIS', 'TRX-DON-005'),
(6, 6, 6, 400000.00, '2026-10-18', 'Success', 'Transfer', 'TRX-DON-006'),
(7, 7, 7, 600000.00, '2026-10-21', 'Success', 'Virtual Account', 'TRX-DON-007'),
(8, 8, 8, 1200000.00, '2026-10-25', 'Success', 'Transfer', 'TRX-DON-008'),
(9, 9, 9, 350000.00, '2026-10-29', 'Pending', 'E-Wallet', 'TRX-DON-009'),
(10, 10, 1, 450000.00, '2026-11-01', 'Success', 'QRIS', 'TRX-DON-010'),
(11, 1, 2, 500000.00, '2026-11-04', 'Success', 'QRIS', 'TRX-DON-011'),
(12, 2, 3, 800000.00, '2026-11-07', 'Success', 'Transfer', 'TRX-DON-012'),
(13, 3, 4, 200000.00, '2026-11-10', 'Failed', 'E-Wallet', 'TRX-DON-013'),
(14, 4, 5, 650000.00, '2026-11-14', 'Success', 'Virtual Account', 'TRX-DON-014'),
(15, 5, 6, 300000.00, '2026-11-18', 'Success', 'QRIS', 'TRX-DON-015'),
(16, 6, 7, 900000.00, '2026-11-22', 'Pending', 'Transfer', 'TRX-DON-016'),
(17, 7, 8, 1500000.00, '2026-11-25', 'Success', 'Transfer', 'TRX-DON-017'),
(18, 8, 9, 400000.00, '2026-11-28', 'Success', 'E-Wallet', 'TRX-DON-018'),
(19, 9, 1, 550000.00, '2026-12-01', 'Success', 'QRIS', 'TRX-DON-019'),
(20, 10, 2, 700000.00, '2026-12-03', 'Success', 'Virtual Account', 'TRX-DON-020'),
(21, 1, 3, 250000.00, '2026-12-05', 'Success', 'QRIS', 'TRX-DON-021'),
(22, 2, 4, 1100000.00, '2026-12-07', 'Success', 'Transfer', 'TRX-DON-022'),
(23, 3, 5, 350000.00, '2026-12-08', 'Pending', 'E-Wallet', 'TRX-DON-023'),
(24, 4, 6, 600000.00, '2026-12-09', 'Success', 'QRIS', 'TRX-DON-024'),
(25, 5, 7, 450000.00, '2026-12-10', 'Success', 'Virtual Account', 'TRX-DON-025');

-- --------------------------------------------------------

--
-- Table structure for table `fund`
--

CREATE TABLE `fund` (
  `fund_id` int(11) NOT NULL,
  `fund_type` varchar(80) NOT NULL,
  `transaction_reference` varchar(50) NOT NULL,
  `fund_amount` decimal(15,2) NOT NULL DEFAULT 0.00
) ;

--
-- Dumping data for table `fund`
--

INSERT INTO `fund` (`fund_id`, `fund_type`, `transaction_reference`, `fund_amount`) VALUES
(1, 'Dana Pendidikan Anak', 'FND-REF-001', 15000000.00),
(2, 'Dana Kesehatan & Gizi', 'FND-REF-002', 12000000.00),
(3, 'Dana Air Bersih & Sanitasi', 'FND-REF-003', 10000000.00),
(4, 'Dana Tanggap Bencana', 'FND-REF-004', 18000000.00),
(5, 'Dana Perlindungan Anak', 'FND-REF-005', 8500000.00),
(6, 'Dana Pemberdayaan Ekonomi', 'FND-REF-006', 9000000.00),
(7, 'Dana Beasiswa Prestasi', 'FND-REF-007', 11000000.00),
(8, 'Dana Infrastruktur Sekolah', 'FND-REF-008', 20000000.00),
(9, 'Dana Operasional Lapangan', 'FND-REF-009', 7500000.00),
(10, 'Dana Cadangan Darurat', 'FND-REF-010', 5000000.00);

-- --------------------------------------------------------

--
-- Table structure for table `ngo`
--

CREATE TABLE `ngo` (
  `ngo_id` int(11) NOT NULL,
  `ngo_name` varchar(100) NOT NULL,
  `ngo_type` varchar(60) NOT NULL,
  `registration_no` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ngo`
--

INSERT INTO `ngo` (`ngo_id`, `ngo_name`, `ngo_type`, `registration_no`) VALUES
(1, 'Yayasan Harapan Bangsa', 'Pendidikan', 'NGO-REG-2026-01'),
(2, 'Lembaga Sehat Nusantara', 'Kesehatan', 'NGO-REG-2026-02'),
(3, 'Mitra Air Bersih Indonesia', 'Sanitasi', 'NGO-REG-2026-03'),
(4, 'Tim Relawan Peduli', 'Kemanusiaan', 'NGO-REG-2026-04'),
(5, 'Sahabat Anak Negeri', 'Perlindungan Anak', 'NGO-REG-2026-05'),
(6, 'Karya Mandiri Sejahtera', 'Ekonomi', 'NGO-REG-2026-06'),
(7, 'Forum Guru Daerah', 'Pendidikan', 'NGO-REG-2026-07'),
(8, 'Klinik Keliling Rakyat', 'Kesehatan', 'NGO-REG-2026-08'),
(9, 'Bina Lingkungan Hijau', 'Lingkungan', 'NGO-REG-2026-09'),
(10, 'Pusat Advokasi Remaja', 'Sosial', 'NGO-REG-2026-10');

-- --------------------------------------------------------

--
-- Table structure for table `program`
--

CREATE TABLE `program` (
  `program_id` int(11) NOT NULL,
  `program_name` varchar(120) NOT NULL,
  `program_description` text DEFAULT NULL,
  `program_location` varchar(100) NOT NULL,
  `start_date` date NOT NULL,
  `end_target` date NOT NULL,
  `program_status` enum('Planned','In Progress','Finished') NOT NULL DEFAULT 'Planned',
  `target_fund` decimal(15,2) NOT NULL,
  `current_fund` decimal(15,2) NOT NULL DEFAULT 0.00,
  `beneficiary_target` int(11) NOT NULL,
  `beneficiaries_reached` int(11) NOT NULL DEFAULT 0,
  `program_output` text DEFAULT NULL,
  `program_category` varchar(60) NOT NULL
) ;

--
-- Dumping data for table `program`
--

INSERT INTO `program` (`program_id`, `program_name`, `program_description`, `program_location`, `start_date`, `end_target`, `program_status`, `target_fund`, `current_fund`, `beneficiary_target`, `beneficiaries_reached`, `program_output`, `program_category`) VALUES
(1, 'Kelas Cerdas Pelosok', 'Penyediaan buku dan alat tulis sekolah', 'Surabaya', '2026-10-01', '2026-12-30', 'In Progress', 20000000.00, 15000000.00, 100, 75, '100 paket alat tulis', 'Pendidikan'),
(2, 'Gizi Seimbang Anak', 'Pemberian makanan tambahan bergizi', 'Sidoarjo', '2026-09-15', '2026-11-30', 'Finished', 15000000.00, 15000000.00, 80, 80, '80 anak terpenuhi gizinya', 'Kesehatan'),
(3, 'Sumur Bor Desa', 'Pembangunan fasilitas air bersih', 'Gresik', '2026-10-10', '2026-12-25', 'In Progress', 25000000.00, 10000000.00, 200, 110, '2 unit sumur bor', 'Sanitasi'),
(4, 'Siaga Bencana Lokal', 'Pelatihan dan logistik darurat', 'Mojokerto', '2026-10-05', '2026-12-20', 'In Progress', 18000000.00, 12000000.00, 150, 90, 'Posko siaga desa', 'Kemanusiaan'),
(5, 'Rumah Aman Anak', 'Pendampingan psikososial anak', 'Surabaya', '2026-12-20', '2027-03-30', 'Planned', 12000000.00, 2000000.00, 50, 0, '1 pusat konseling', 'Perlindungan'),
(6, 'Pelatihan UMKM Ibu', 'Modal usaha mikro keluarga', 'Sidoarjo', '2026-09-01', '2026-11-15', 'Finished', 10000000.00, 10000000.00, 40, 40, '40 usaha rintisan', 'Ekonomi'),
(7, 'Beasiswa Tunas Harapan', 'Bantuan SPP siswa berprestasi', 'Surabaya', '2026-10-15', '2026-12-31', 'In Progress', 16000000.00, 11000000.00, 60, 45, '60 siswa terbantu', 'Pendidikan'),
(8, 'Renovasi Atap SDN 02', 'Perbaikan ruang kelas rusak', 'Lamongan', '2026-12-28', '2027-02-28', 'Planned', 30000000.00, 5000000.00, 120, 0, '3 ruang kelas baru', 'Infrastruktur'),
(9, 'Posyandu Keliling', 'Pemeriksaan rutin balita', 'Gresik', '2026-10-01', '2026-12-15', 'Finished', 9000000.00, 9000000.00, 90, 90, '12 kali layanan keliling', 'Kesehatan'),
(10, 'Taman Baca Masyarakat', 'Pengadaan rak dan buku cerita', 'Mojokerto', '2026-11-01', '2026-12-31', 'In Progress', 8000000.00, 6000000.00, 70, 50, '500 judul buku bacaan', 'Pendidikan');

-- --------------------------------------------------------

--
-- Table structure for table `program_review`
--

CREATE TABLE `program_review` (
  `review_id` int(11) NOT NULL,
  `benefactor_id` int(11) NOT NULL,
  `program_id` int(11) NOT NULL,
  `rating` decimal(3,1) NOT NULL,
  `review` text DEFAULT NULL,
  `review_date` date NOT NULL
) ;

--
-- Dumping data for table `program_review`
--

INSERT INTO `program_review` (`review_id`, `benefactor_id`, `program_id`, `rating`, `review`, `review_date`) VALUES
(1, 1, 1, 4.8, 'Program sangat transparan dan bermanfaat.', '2026-10-20'),
(2, 2, 1, 4.5, 'Laporan penyaluran jelas.', '2026-10-22'),
(3, 3, 1, 4.0, 'Pelaksanaan baik, perlu percepatan pengiriman.', '2026-10-25'),
(4, 4, 1, 5.0, 'Sangat memuaskan dan tepat sasaran.', '2026-10-28'),
(5, 5, 1, 3.5, 'Cukup baik, dokumentasi bisa ditingkatkan.', '2026-11-01'),
(6, 6, 2, 4.9, 'Anak-anak terlihat sangat terbantu.', '2026-11-03'),
(7, 7, 2, 4.6, 'Tim lapangan ramah dan profesional.', '2026-11-05'),
(8, 8, 2, 4.2, 'Menu gizi bervariasi dan terjaga.', '2026-11-08'),
(9, 9, 2, 5.0, 'Selesai tepat waktu sesuai target.', '2026-11-12'),
(10, 10, 2, 4.4, 'Informasi perkembangan rutin diterima.', '2026-11-15'),
(11, 1, 3, 4.7, 'Pembangunan sumur sangat membantu warga.', '2026-11-18'),
(12, 2, 3, 3.8, 'Progres agak lambat karena hujan, tapi tetap jalan.', '2026-11-20'),
(13, 3, 3, 4.5, 'Kualitas air bersih sangat baik.', '2026-11-22'),
(14, 4, 4, 4.9, 'Respons tim sangat cepat.', '2026-11-25'),
(15, 5, 4, 4.1, 'Pelatihan warga berjalan lancar.', '2026-11-28'),
(16, 6, 6, 5.0, 'Ibu-ibu UMKM jadi lebih mandiri.', '2026-12-01'),
(17, 7, 6, 4.7, 'Pendampingan usaha sangat efektif.', '2026-12-03'),
(18, 8, 7, 4.6, 'Sangat membantu biaya sekolah siswa.', '2026-12-05'),
(19, 9, 9, 4.8, 'Posyandu keliling menjangkau desa terpencil.', '2026-12-07'),
(20, 10, 10, 4.3, 'Koleksi buku taman baca cukup lengkap.', '2026-12-09');

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_beneficiary_funding`
-- (See below for the actual view)
--
CREATE TABLE `v_beneficiary_funding` (
`beneficiary_id` int(11)
,`beneficiary_name` varchar(100)
,`beneficiary_type` varchar(60)
,`sponsorship_status` enum('Available','Sponsored')
,`allocation_count` bigint(21)
,`total_received` decimal(37,2)
);

-- --------------------------------------------------------
-- --------------------------------------------------------
-- QUERIES TO ANSWER BUSINESS QUESTIONS
-- --------------------------------------------------------
--
-- Stand-in structure for view `v_fund_donation_summary`
-- (See below for the actual view)
--
CREATE TABLE `v_fund_donation_summary` (
`fund_id` int(11)
,`fund_type` varchar(80)
,`donation_count` bigint(21)
,`total_fund_received` decimal(37,2)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_monthly_donations`
-- (See below for the actual view)
--
CREATE TABLE `v_monthly_donations` (
`donation_month` varchar(7)
,`total_transactions` bigint(21)
,`total_amount` decimal(37,2)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_payment_method_usage`
-- (See below for the actual view)
--
CREATE TABLE `v_payment_method_usage` (
`payment_method` enum('QRIS','Transfer','Virtual Account','E-Wallet')
,`transaction_count` bigint(21)
,`total_collected` decimal(37,2)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_program_allocations`
-- (See below for the actual view)
--
CREATE TABLE `v_program_allocations` (
`program_id` int(11)
,`program_name` varchar(120)
,`allocation_count` bigint(21)
,`total_allocated` decimal(37,2)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_program_ratings`
-- (See below for the actual view)
--
CREATE TABLE `v_program_ratings` (
`program_id` int(11)
,`program_name` varchar(120)
,`average_rating` decimal(5,2)
,`total_reviews` bigint(21)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_program_target_achievement`
-- (See below for the actual view)
--
CREATE TABLE `v_program_target_achievement` (
`program_id` int(11)
,`program_name` varchar(120)
,`target_fund` decimal(15,2)
,`current_fund` decimal(15,2)
,`percentage_achieved` decimal(21,2)
,`target_status` varchar(15)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_top_benefactors`
-- (See below for the actual view)
--
CREATE TABLE `v_top_benefactors` (
`benefactor_id` int(11)
,`benefactor_name` varchar(100)
,`total_donations` bigint(21)
,`total_contributed` decimal(37,2)
);

-- --------------------------------------------------------

--
-- Structure for view `v_beneficiary_funding`
--
DROP TABLE IF EXISTS `v_beneficiary_funding`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_beneficiary_funding`  AS SELECT `b`.`beneficiary_id` AS `beneficiary_id`, `b`.`beneficiary_name` AS `beneficiary_name`, `b`.`beneficiary_type` AS `beneficiary_type`, `b`.`sponsorship_status` AS `sponsorship_status`, count(`a`.`allocation_id`) AS `allocation_count`, sum(`a`.`allocation_amount`) AS `total_received` FROM (`beneficiary` `b` join `allocates` `a` on(`b`.`beneficiary_id` = `a`.`beneficiary_id`)) WHERE `a`.`allocation_status` <> 'Cancelled' GROUP BY `b`.`beneficiary_id`, `b`.`beneficiary_name`, `b`.`beneficiary_type`, `b`.`sponsorship_status` ORDER BY sum(`a`.`allocation_amount`) DESC ;

-- --------------------------------------------------------

--
-- Structure for view `v_fund_donation_summary`
--
DROP TABLE IF EXISTS `v_fund_donation_summary`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_fund_donation_summary`  AS SELECT `f`.`fund_id` AS `fund_id`, `f`.`fund_type` AS `fund_type`, count(`d`.`donation_id`) AS `donation_count`, sum(`d`.`donation_amount`) AS `total_fund_received` FROM (`fund` `f` left join `donates` `d` on(`f`.`fund_id` = `d`.`fund_id` and `d`.`payment_status` = 'Success')) GROUP BY `f`.`fund_id`, `f`.`fund_type` ORDER BY sum(`d`.`donation_amount`) DESC ;

-- --------------------------------------------------------

--
-- Structure for view `v_monthly_donations`
--
DROP TABLE IF EXISTS `v_monthly_donations`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_monthly_donations`  AS SELECT date_format(`donates`.`donation_date`,'%Y-%m') AS `donation_month`, count(0) AS `total_transactions`, sum(`donates`.`donation_amount`) AS `total_amount` FROM `donates` WHERE `donates`.`payment_status` = 'Success' GROUP BY date_format(`donates`.`donation_date`,'%Y-%m') ORDER BY date_format(`donates`.`donation_date`,'%Y-%m') ASC ;

-- --------------------------------------------------------

--
-- Structure for view `v_payment_method_usage`
--
DROP TABLE IF EXISTS `v_payment_method_usage`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_payment_method_usage`  AS SELECT `donates`.`payment_method` AS `payment_method`, count(0) AS `transaction_count`, sum(`donates`.`donation_amount`) AS `total_collected` FROM `donates` WHERE `donates`.`payment_status` = 'Success' GROUP BY `donates`.`payment_method` ORDER BY count(0) DESC ;

-- --------------------------------------------------------

--
-- Structure for view `v_program_allocations`
--
DROP TABLE IF EXISTS `v_program_allocations`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_program_allocations`  AS SELECT `p`.`program_id` AS `program_id`, `p`.`program_name` AS `program_name`, count(`a`.`allocation_id`) AS `allocation_count`, sum(`a`.`allocation_amount`) AS `total_allocated` FROM (`program` `p` join `allocates` `a` on(`p`.`program_id` = `a`.`program_id`)) WHERE `a`.`allocation_status` <> 'Cancelled' GROUP BY `p`.`program_id`, `p`.`program_name` ORDER BY sum(`a`.`allocation_amount`) DESC ;

-- --------------------------------------------------------

--
-- Structure for view `v_program_ratings`
--
DROP TABLE IF EXISTS `v_program_ratings`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_program_ratings`  AS SELECT `p`.`program_id` AS `program_id`, `p`.`program_name` AS `program_name`, round(avg(`r`.`rating`),2) AS `average_rating`, count(`r`.`review_id`) AS `total_reviews` FROM (`program` `p` join `program_review` `r` on(`p`.`program_id` = `r`.`program_id`)) GROUP BY `p`.`program_id`, `p`.`program_name` ORDER BY round(avg(`r`.`rating`),2) DESC, count(`r`.`review_id`) DESC ;

-- --------------------------------------------------------

--
-- Structure for view `v_program_target_achievement`
--
DROP TABLE IF EXISTS `v_program_target_achievement`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_program_target_achievement`  AS SELECT `program`.`program_id` AS `program_id`, `program`.`program_name` AS `program_name`, `program`.`target_fund` AS `target_fund`, `program`.`current_fund` AS `current_fund`, round(`program`.`current_fund` / `program`.`target_fund` * 100,2) AS `percentage_achieved`, CASE WHEN `program`.`current_fund` >= `program`.`target_fund` THEN 'Target Achieved' ELSE 'In Progress' END AS `target_status` FROM `program` ORDER BY round(`program`.`current_fund` / `program`.`target_fund` * 100,2) DESC ;

-- --------------------------------------------------------

--
-- Structure for view `v_top_benefactors`
--
DROP TABLE IF EXISTS `v_top_benefactors`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_top_benefactors`  AS SELECT `b`.`benefactor_id` AS `benefactor_id`, `b`.`benefactor_name` AS `benefactor_name`, count(`d`.`donation_id`) AS `total_donations`, sum(`d`.`donation_amount`) AS `total_contributed` FROM (`benefactor` `b` join `donates` `d` on(`b`.`benefactor_id` = `d`.`benefactor_id`)) WHERE `d`.`payment_status` = 'Success' GROUP BY `b`.`benefactor_id`, `b`.`benefactor_name` ORDER BY count(`d`.`donation_id`) DESC, sum(`d`.`donation_amount`) DESC ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `allocates`
--
ALTER TABLE `allocates`
  ADD PRIMARY KEY (`allocation_id`),
  ADD KEY `fk_allocates_fund` (`fund_id`),
  ADD KEY `fk_allocates_ngo` (`ngo_id`),
  ADD KEY `fk_allocates_program` (`program_id`),
  ADD KEY `fk_allocates_beneficiary` (`beneficiary_id`);

--
-- Indexes for table `benefactor`
--
ALTER TABLE `benefactor`
  ADD PRIMARY KEY (`benefactor_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `beneficiary`
--
ALTER TABLE `beneficiary`
  ADD PRIMARY KEY (`beneficiary_id`);

--
-- Indexes for table `donates`
--
ALTER TABLE `donates`
  ADD PRIMARY KEY (`donation_id`),
  ADD UNIQUE KEY `transaction_reference` (`transaction_reference`),
  ADD KEY `fk_donates_benefactor` (`benefactor_id`),
  ADD KEY `fk_donates_fund` (`fund_id`);

--
-- Indexes for table `fund`
--
ALTER TABLE `fund`
  ADD PRIMARY KEY (`fund_id`),
  ADD UNIQUE KEY `fund_type` (`fund_type`),
  ADD UNIQUE KEY `transaction_reference` (`transaction_reference`);

--
-- Indexes for table `ngo`
--
ALTER TABLE `ngo`
  ADD PRIMARY KEY (`ngo_id`),
  ADD UNIQUE KEY `registration_no` (`registration_no`);

--
-- Indexes for table `program`
--
ALTER TABLE `program`
  ADD PRIMARY KEY (`program_id`);

--
-- Indexes for table `program_review`
--
ALTER TABLE `program_review`
  ADD PRIMARY KEY (`review_id`),
  ADD UNIQUE KEY `uq_review_benefactor_program` (`benefactor_id`,`program_id`),
  ADD KEY `fk_review_program` (`program_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `allocates`
--
ALTER TABLE `allocates`
  MODIFY `allocation_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `benefactor`
--
ALTER TABLE `benefactor`
  MODIFY `benefactor_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `beneficiary`
--
ALTER TABLE `beneficiary`
  MODIFY `beneficiary_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `donates`
--
ALTER TABLE `donates`
  MODIFY `donation_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `fund`
--
ALTER TABLE `fund`
  MODIFY `fund_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ngo`
--
ALTER TABLE `ngo`
  MODIFY `ngo_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `program`
--
ALTER TABLE `program`
  MODIFY `program_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `program_review`
--
ALTER TABLE `program_review`
  MODIFY `review_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `allocates`
--
ALTER TABLE `allocates`
  ADD CONSTRAINT `fk_allocates_beneficiary` FOREIGN KEY (`beneficiary_id`) REFERENCES `beneficiary` (`beneficiary_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_allocates_fund` FOREIGN KEY (`fund_id`) REFERENCES `fund` (`fund_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_allocates_ngo` FOREIGN KEY (`ngo_id`) REFERENCES `ngo` (`ngo_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_allocates_program` FOREIGN KEY (`program_id`) REFERENCES `program` (`program_id`) ON UPDATE CASCADE;

--
-- Constraints for table `donates`
--
ALTER TABLE `donates`
  ADD CONSTRAINT `fk_donates_benefactor` FOREIGN KEY (`benefactor_id`) REFERENCES `benefactor` (`benefactor_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_donates_fund` FOREIGN KEY (`fund_id`) REFERENCES `fund` (`fund_id`) ON UPDATE CASCADE;

--
-- Constraints for table `program_review`
--
ALTER TABLE `program_review`
  ADD CONSTRAINT `fk_review_benefactor` FOREIGN KEY (`benefactor_id`) REFERENCES `benefactor` (`benefactor_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_review_program` FOREIGN KEY (`program_id`) REFERENCES `program` (`program_id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
