-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: 25 ديسمبر 2024 الساعة 11:22
-- إصدار الخادم: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `patientmanagementsystem`
--

-- --------------------------------------------------------

--
-- بنية الجدول `drugs`
--

CREATE TABLE `drugs` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `drugs`
--

INSERT INTO `drugs` (`id`, `name`, `description`, `created_at`) VALUES
(6, 'Amoxicillin', 'Amoxicillin is an antibiotic used to treat bacterial infections such as ear, throat, respiratory, and urinary tract infections by inhibiting bacterial cell wall synthesis.', '2024-12-25 10:06:34'),
(7, 'Paracetamol', 'Paracetamol is a pain reliever and fever reducer commonly used to treat headaches, muscle aches, and mild to moderate pain.', '2024-12-25 10:08:26'),
(8, 'Ibuprofen', 'Ibuprofen is a nonsteroidal anti-inflammatory drug (NSAID) used to reduce fever, pain, and inflammation. It is commonly used for headaches, toothaches, muscle pain, and arthritis.', '2024-12-25 10:08:43'),
(9, 'Cetirizine', 'Cetirizine is an antihistamine used to relieve allergy symptoms such as runny nose, sneezing, itching, and hives. It works by blocking the effects of histamine, a substance in the body that causes allergic reactions.', '2024-12-25 10:08:57');

-- --------------------------------------------------------

--
-- بنية الجدول `patientdoctor`
--

CREATE TABLE `patientdoctor` (
  `id` int(11) NOT NULL,
  `pat_id` int(11) NOT NULL,
  `doc_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `patientdrug`
--

CREATE TABLE `patientdrug` (
  `id` int(11) NOT NULL,
  `pat_id` int(11) NOT NULL,
  `drug_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `patientdrug`
--

INSERT INTO `patientdrug` (`id`, `pat_id`, `drug_id`) VALUES
(5, 8, 6);

-- --------------------------------------------------------

--
-- بنية الجدول `patients`
--

CREATE TABLE `patients` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `age` int(11) NOT NULL,
  `email` varchar(100) NOT NULL,
  `doctor_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `gender` enum('male','female') NOT NULL,
  `problem` text NOT NULL,
  `phoneNumber` varchar(15) NOT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `patients`
--

INSERT INTO `patients` (`id`, `name`, `age`, `email`, `doctor_id`, `created_at`, `gender`, `problem`, `phoneNumber`, `user_id`) VALUES
(1, 'ahmed', 20, 'aa@gmail.com', 1, '2024-12-17 08:48:19', 'male', '', '', 0),
(2, 'mohammed1', 21, 'aasss1@gmail.com', 3, '2024-12-24 11:04:44', 'male', ' no', '05999999', 0),
(3, 'alii', 17, 'ali@gmail.com', 3, '2024-12-24 11:05:44', 'male', '', '', 0),
(5, 'sara', 30, 'sara@gmail.com', 3, '2024-12-24 13:08:40', 'female', '.............', '05888888', 0),
(6, 'new', 50, 'new2@gmail.com', 3, '2024-12-24 13:19:48', 'male', '....', '02525', 8),
(7, 'nor', 19, 'nor@gmail.com', 3, '2024-12-24 13:34:46', 'female', '...', '052544', 9),
(8, 'Sara', 20, 'patient@gmail.com', 10, '2024-12-25 09:59:46', 'female', 'The patient has the flu', '05999999', 11);

-- --------------------------------------------------------

--
-- بنية الجدول `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('doctor','patient','pharmacist') NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `phone_number` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `created_at`, `phone_number`) VALUES
(1, 'ahmed', 'ahmed@gmail.com', '$2y$10$2wHUEgHyMvcB/b.IdPIvd.02VCTe.nlefo4wwqxlHuK2zsf6GyLeq', 'doctor', '2024-12-17 08:47:15', ''),
(2, 'ali', 'ali@gmail.com', '$2y$10$5kyu0pS/zKQMp5B5Y4ZenOfZlKEo7GduE14.732pZNcsW79q3OuSG', 'pharmacist', '2024-12-17 09:10:49', ''),
(3, '‪Ahmed Qortom‬‏', 'test@gmail.com', '$2y$10$oqUM9ngkpvymfYoC6IHSKeQqC3TSzcI6CaACWZcWneb6HZ7GiC/Re', 'doctor', '2024-12-24 07:47:19', ''),
(4, 'Ahmed Qurtom', 'test1@gmail.com', '$2y$10$6SlpRSj5ctYdawvAWZ9GW.m6ie2rB/O5VfMQ.LD2MT786n6qoi952', 'pharmacist', '2024-12-24 07:52:52', ''),
(5, 'pat', 'pat1@gmail.com', '123456', 'patient', '2024-12-24 12:37:26', '0599999'),
(6, 'new', 'new1@gmail.com', '$2y$10$XTVtKzrpjJUYbmfgQs3Y0OTHZ1smXLytiqPxNZtkBQ.6/.7G6xFb2', 'patient', '2024-12-24 13:17:54', ''),
(8, 'new', 'new2@gmail.com', '$2y$10$nJNuNZoze44WYe0Dq94dOe6ZyrCKJlZKA2ipgESZ3Akavw5yvi7Yq', 'patient', '2024-12-24 13:19:48', ''),
(9, 'nor', 'nor@gmail.com', '$2y$10$Bi0RHM/RHS.u28r2IzfFp.OssRy7OXLQQIOSJcnwGOVencTh64gYW', 'patient', '2024-12-24 13:34:45', ''),
(10, 'Ahmed', 'doctor@gmail.com', '$2y$10$KrQae6EdhKNj/Iz82AmIfuXb0mp6dvHzrBhIU1Kn1UaU5cADliDLG', 'doctor', '2024-12-25 09:54:42', ''),
(11, 'Sara', 'patient@gmail.com', '$2y$10$JL4xwmkneaya6evSwRE4WuLybyllGAxnbI1fMFQk9XHGJrHv3C8bG', 'patient', '2024-12-25 09:59:46', ''),
(12, 'mohammed', 'pharm@gmail.com', '$2y$10$UY94BL7JkANXCy323BISVuSUYDsQ3magj3pMyPN9.SeBYkgg2DnZO', 'pharmacist', '2024-12-25 10:03:04', '');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `drugs`
--
ALTER TABLE `drugs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `patientdoctor`
--
ALTER TABLE `patientdoctor`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pat_id` (`pat_id`),
  ADD KEY `doc_id` (`doc_id`);

--
-- Indexes for table `patientdrug`
--
ALTER TABLE `patientdrug`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pat_id` (`pat_id`),
  ADD KEY `drug_id` (`drug_id`);

--
-- Indexes for table `patients`
--
ALTER TABLE `patients`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `doctor_id` (`doctor_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `drugs`
--
ALTER TABLE `drugs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `patientdoctor`
--
ALTER TABLE `patientdoctor`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `patientdrug`
--
ALTER TABLE `patientdrug`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `patients`
--
ALTER TABLE `patients`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- قيود الجداول المُلقاة.
--

--
-- قيود الجداول `patientdoctor`
--
ALTER TABLE `patientdoctor`
  ADD CONSTRAINT `patientdoctor_ibfk_1` FOREIGN KEY (`pat_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `patientdoctor_ibfk_2` FOREIGN KEY (`doc_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- قيود الجداول `patientdrug`
--
ALTER TABLE `patientdrug`
  ADD CONSTRAINT `patientdrug_ibfk_1` FOREIGN KEY (`pat_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `patientdrug_ibfk_2` FOREIGN KEY (`drug_id`) REFERENCES `drugs` (`id`) ON DELETE CASCADE;

--
-- قيود الجداول `patients`
--
ALTER TABLE `patients`
  ADD CONSTRAINT `patients_ibfk_1` FOREIGN KEY (`doctor_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
