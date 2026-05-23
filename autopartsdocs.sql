-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Хост: localhost
-- Время создания: Май 22 2026 г., 22:09
-- Версия сервера: 10.4.28-MariaDB
-- Версия PHP: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `autopartsdocs`
--

-- --------------------------------------------------------

--
-- Структура таблицы `cars`
--

CREATE TABLE `cars` (
  `id` int(11) NOT NULL,
  `vin` varchar(17) DEFAULT NULL,
  `brand` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  `year` int(11) NOT NULL,
  `engine` varchar(50) DEFAULT NULL,
  `transmission` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Дамп данных таблицы `cars`
--

INSERT INTO `cars` (`id`, `vin`, `brand`, `model`, `year`, `engine`, `transmission`, `created_at`) VALUES
(1, 'VSSZZZ6JZFR000034', 'Seat', 'Ibiza', 2015, '1.0 TSI', '5-speed Manual', '2026-04-20 09:43:54'),
(2, NULL, 'Volkswagen', 'Golf', 2015, '1.4 TSI', 'DSG', '2026-04-25 07:49:55'),
(3, NULL, 'Volkswagen', 'Golf', 2016, '1.4 TSI', 'DSG', '2026-04-25 07:49:55'),
(4, NULL, 'Volkswagen', 'Golf', 2017, '1.4 TSI', 'DSG', '2026-04-25 07:49:55'),
(5, NULL, 'Volkswagen', 'Passat', 2015, '1.8 TSI', 'DSG', '2026-04-25 07:49:55'),
(6, NULL, 'Volkswagen', 'Passat', 2016, '2.0 TDI', 'DSG', '2026-04-25 07:49:55'),
(7, NULL, 'Volkswagen', 'Passat', 2017, '2.0 TDI', 'DSG', '2026-04-25 07:49:55'),
(8, NULL, 'Volkswagen', 'Tiguan', 2016, '2.0 TSI', 'DSG', '2026-04-25 07:49:55'),
(9, NULL, 'Volkswagen', 'Tiguan', 2017, '2.0 TDI', 'DSG', '2026-04-25 07:49:55'),
(10, NULL, 'Volkswagen', 'Polo', 2015, '1.0 TSI', 'Manual', '2026-04-25 07:49:55'),
(11, NULL, 'Volkswagen', 'Polo', 2016, '1.0 TSI', 'Manual', '2026-04-25 07:49:55'),
(12, NULL, 'Volkswagen', 'Jetta', 2015, '1.4 TSI', 'DSG', '2026-04-25 07:49:55'),
(13, NULL, 'Volkswagen', 'Touareg', 2016, '3.0 TDI', 'Automatic', '2026-04-25 07:49:55'),
(14, NULL, 'Audi', 'A3', 2015, '1.4 TFSI', 'S-tronic', '2026-04-25 07:49:55'),
(15, NULL, 'Audi', 'A3', 2016, '1.4 TFSI', 'S-tronic', '2026-04-25 07:49:55'),
(16, NULL, 'Audi', 'A4', 2015, '2.0 TDI', 'S-tronic', '2026-04-25 07:49:55'),
(17, NULL, 'Audi', 'A4', 2016, '2.0 TDI', 'S-tronic', '2026-04-25 07:49:55'),
(18, NULL, 'Audi', 'A4', 2017, '2.0 TFSI', 'S-tronic', '2026-04-25 07:49:55'),
(19, NULL, 'Audi', 'A6', 2015, '3.0 TDI', 'S-tronic', '2026-04-25 07:49:55'),
(20, NULL, 'Audi', 'A6', 2016, '3.0 TDI', 'S-tronic', '2026-04-25 07:49:55'),
(21, NULL, 'Audi', 'Q5', 2015, '2.0 TDI', 'S-tronic', '2026-04-25 07:49:55'),
(22, NULL, 'Audi', 'Q5', 2016, '2.0 TFSI', 'S-tronic', '2026-04-25 07:49:55'),
(23, NULL, 'Audi', 'Q7', 2016, '3.0 TDI', 'Tiptronic', '2026-04-25 07:49:55'),
(24, NULL, 'BMW', '3 Series', 2015, '320d', 'Automatic', '2026-04-25 07:49:55'),
(25, NULL, 'BMW', '3 Series', 2016, '320i', 'Automatic', '2026-04-25 07:49:55'),
(26, NULL, 'BMW', '3 Series', 2017, '330i', 'Automatic', '2026-04-25 07:49:55'),
(27, NULL, 'BMW', '5 Series', 2015, '520d', 'Automatic', '2026-04-25 07:49:55'),
(28, NULL, 'BMW', '5 Series', 2016, '530d', 'Automatic', '2026-04-25 07:49:55'),
(29, NULL, 'BMW', '5 Series', 2017, '540i', 'Automatic', '2026-04-25 07:49:55'),
(30, NULL, 'BMW', 'X3', 2015, 'xDrive20d', 'Automatic', '2026-04-25 07:49:55'),
(31, NULL, 'BMW', 'X3', 2016, 'xDrive30d', 'Automatic', '2026-04-25 07:49:55'),
(32, NULL, 'BMW', 'X5', 2015, 'xDrive40d', 'Automatic', '2026-04-25 07:49:55'),
(33, NULL, 'BMW', 'X5', 2016, 'xDrive50i', 'Automatic', '2026-04-25 07:49:55'),
(34, NULL, 'Mercedes-Benz', 'C-Class', 2015, 'C200', 'Automatic', '2026-04-25 07:49:55'),
(35, NULL, 'Mercedes-Benz', 'C-Class', 2016, 'C220d', 'Automatic', '2026-04-25 07:49:55'),
(36, NULL, 'Mercedes-Benz', 'C-Class', 2017, 'C300', 'Automatic', '2026-04-25 07:49:55'),
(37, NULL, 'Mercedes-Benz', 'E-Class', 2015, 'E220d', 'Automatic', '2026-04-25 07:49:55'),
(38, NULL, 'Mercedes-Benz', 'E-Class', 2016, 'E350d', 'Automatic', '2026-04-25 07:49:55'),
(39, NULL, 'Mercedes-Benz', 'E-Class', 2017, 'E400', 'Automatic', '2026-04-25 07:49:55'),
(40, NULL, 'Mercedes-Benz', 'GLC', 2016, 'GLC250', 'Automatic', '2026-04-25 07:49:55'),
(41, NULL, 'Mercedes-Benz', 'GLC', 2017, 'GLC350d', 'Automatic', '2026-04-25 07:49:55'),
(42, NULL, 'Mercedes-Benz', 'S-Class', 2015, 'S500', 'Automatic', '2026-04-25 07:49:55'),
(43, NULL, 'Mercedes-Benz', 'S-Class', 2016, 'S550', 'Automatic', '2026-04-25 07:49:55'),
(44, NULL, 'Skoda', 'Octavia', 2015, '1.6 TDI', 'DSG', '2026-04-25 07:49:55'),
(45, NULL, 'Skoda', 'Octavia', 2016, '1.4 TSI', 'DSG', '2026-04-25 07:49:55'),
(46, NULL, 'Skoda', 'Octavia', 2017, '2.0 TDI', 'DSG', '2026-04-25 07:49:55'),
(47, NULL, 'Skoda', 'Superb', 2016, '2.0 TDI', 'DSG', '2026-04-25 07:49:55'),
(48, NULL, 'Skoda', 'Superb', 2017, '2.0 TSI', 'DSG', '2026-04-25 07:49:55'),
(49, NULL, 'Skoda', 'Kodiaq', 2017, '2.0 TDI', 'DSG', '2026-04-25 07:49:55'),
(50, NULL, 'SEAT', 'Leon', 2015, '1.2 TSI', 'DSG', '2026-04-25 07:49:55'),
(51, NULL, 'SEAT', 'Leon', 2016, '1.4 TSI', 'DSG', '2026-04-25 07:49:55'),
(52, NULL, 'SEAT', 'Leon', 2017, '1.6 TDI', 'DSG', '2026-04-25 07:49:55'),
(53, NULL, 'SEAT', 'Ateca', 2016, '1.4 TSI', 'DSG', '2026-04-25 07:49:55'),
(54, NULL, 'SEAT', 'Ateca', 2017, '2.0 TDI', 'DSG', '2026-04-25 07:49:55'),
(55, NULL, 'SEAT', 'Arona', 2017, '1.0 TSI', 'Manual', '2026-04-25 07:49:55'),
(56, NULL, 'Renault', 'Megane', 2016, '1.5 dCi', 'Manual', '2026-04-25 07:49:55'),
(57, NULL, 'Renault', 'Megane', 2017, '1.6 TCe', 'Automatic', '2026-04-25 07:49:55'),
(58, NULL, 'Renault', 'Clio', 2015, '0.9 TCe', 'Manual', '2026-04-25 07:49:55'),
(59, NULL, 'Renault', 'Clio', 2016, '1.5 dCi', 'Manual', '2026-04-25 07:49:55'),
(60, NULL, 'Renault', 'Kadjar', 2016, '1.6 dCi', 'Automatic', '2026-04-25 07:49:55'),
(61, NULL, 'Renault', 'Koleos', 2017, '2.0 dCi', 'Automatic', '2026-04-25 07:49:55'),
(62, NULL, 'Peugeot', '308', 2015, '1.6 HDi', 'Manual', '2026-04-25 07:49:55'),
(63, NULL, 'Peugeot', '308', 2016, '1.2 PureTech', 'Automatic', '2026-04-25 07:49:55'),
(64, NULL, 'Peugeot', '3008', 2016, '1.6 HDi', 'Automatic', '2026-04-25 07:49:55'),
(65, NULL, 'Peugeot', '3008', 2017, '2.0 HDi', 'Automatic', '2026-04-25 07:49:55'),
(66, NULL, 'Peugeot', '5008', 2017, '1.6 THP', 'Automatic', '2026-04-25 07:49:55'),
(67, NULL, 'Volkswagen', 'Golf', 2005, '1.6 MPI', 'Manual', '2026-04-25 07:56:26'),
(68, NULL, 'Volkswagen', 'Golf', 2006, '1.6 MPI', 'Manual', '2026-04-25 07:56:26'),
(69, NULL, 'Volkswagen', 'Golf', 2007, '1.6 MPI', 'Manual', '2026-04-25 07:56:26'),
(70, NULL, 'Volkswagen', 'Golf', 2008, '1.4 TSI', 'Manual', '2026-04-25 07:56:26'),
(71, NULL, 'Volkswagen', 'Golf', 2009, '1.4 TSI', 'DSG', '2026-04-25 07:56:26'),
(72, NULL, 'Volkswagen', 'Golf', 2010, '1.4 TSI', 'DSG', '2026-04-25 07:56:26'),
(73, NULL, 'Volkswagen', 'Golf', 2011, '1.4 TSI', 'DSG', '2026-04-25 07:56:26'),
(74, NULL, 'Volkswagen', 'Golf', 2012, '1.4 TSI', 'DSG', '2026-04-25 07:56:26'),
(75, NULL, 'Volkswagen', 'Golf', 2013, '1.4 TSI', 'DSG', '2026-04-25 07:56:26'),
(76, NULL, 'Volkswagen', 'Golf', 2014, '1.4 TSI', 'DSG', '2026-04-25 07:56:26'),
(77, NULL, 'Volkswagen', 'Golf', 2015, '1.4 TSI', 'DSG', '2026-04-25 07:56:26'),
(78, NULL, 'Volkswagen', 'Golf', 2016, '1.4 TSI', 'DSG', '2026-04-25 07:56:26'),
(79, NULL, 'Volkswagen', 'Golf', 2017, '1.4 TSI', 'DSG', '2026-04-25 07:56:26'),
(80, NULL, 'Volkswagen', 'Golf', 2018, '1.5 TSI', 'DSG', '2026-04-25 07:56:26'),
(81, NULL, 'Volkswagen', 'Golf', 2019, '1.5 TSI', 'DSG', '2026-04-25 07:56:26'),
(82, NULL, 'Volkswagen', 'Golf', 2020, '1.5 TSI', 'DSG', '2026-04-25 07:56:26'),
(83, NULL, 'Volkswagen', 'Golf', 2021, '1.5 TSI', 'DSG', '2026-04-25 07:56:26'),
(84, NULL, 'Volkswagen', 'Golf', 2022, '1.5 TSI', 'DSG', '2026-04-25 07:56:26'),
(85, NULL, 'Volkswagen', 'Golf', 2023, '1.5 eTSI', 'DSG', '2026-04-25 07:56:26'),
(86, NULL, 'Volkswagen', 'Golf', 2024, '1.5 eTSI', 'DSG', '2026-04-25 07:56:26'),
(87, NULL, 'Volkswagen', 'Passat', 2005, '1.9 TDI', 'Manual', '2026-04-25 07:56:26'),
(88, NULL, 'Volkswagen', 'Passat', 2006, '2.0 TDI', 'Manual', '2026-04-25 07:56:26'),
(89, NULL, 'Volkswagen', 'Passat', 2007, '2.0 TDI', 'DSG', '2026-04-25 07:56:26'),
(90, NULL, 'Volkswagen', 'Passat', 2008, '2.0 TDI', 'DSG', '2026-04-25 07:56:26'),
(91, NULL, 'Volkswagen', 'Passat', 2009, '2.0 TDI', 'DSG', '2026-04-25 07:56:26'),
(92, NULL, 'Volkswagen', 'Passat', 2010, '2.0 TDI', 'DSG', '2026-04-25 07:56:26'),
(93, NULL, 'Volkswagen', 'Passat', 2011, '2.0 TDI', 'DSG', '2026-04-25 07:56:26'),
(94, NULL, 'Volkswagen', 'Passat', 2012, '2.0 TDI', 'DSG', '2026-04-25 07:56:26'),
(95, NULL, 'Volkswagen', 'Passat', 2013, '2.0 TDI', 'DSG', '2026-04-25 07:56:26'),
(96, NULL, 'Volkswagen', 'Passat', 2014, '2.0 TDI', 'DSG', '2026-04-25 07:56:26'),
(97, NULL, 'Volkswagen', 'Passat', 2015, '1.8 TSI', 'DSG', '2026-04-25 07:56:26'),
(98, NULL, 'Volkswagen', 'Passat', 2016, '2.0 TDI', 'DSG', '2026-04-25 07:56:26'),
(99, NULL, 'Volkswagen', 'Passat', 2017, '2.0 TDI', 'DSG', '2026-04-25 07:56:26'),
(100, NULL, 'Volkswagen', 'Passat', 2018, '2.0 TDI', 'DSG', '2026-04-25 07:56:26'),
(101, NULL, 'Volkswagen', 'Passat', 2019, '2.0 TDI', 'DSG', '2026-04-25 07:56:26'),
(102, NULL, 'Volkswagen', 'Passat', 2020, '2.0 TDI', 'DSG', '2026-04-25 07:56:26'),
(103, NULL, 'Volkswagen', 'Passat', 2021, '2.0 TDI', 'DSG', '2026-04-25 07:56:26'),
(104, NULL, 'Volkswagen', 'Passat', 2022, '1.5 TSI', 'DSG', '2026-04-25 07:56:26'),
(105, NULL, 'Volkswagen', 'Passat', 2023, '1.5 eTSI', 'DSG', '2026-04-25 07:56:26'),
(106, NULL, 'Volkswagen', 'Passat', 2024, '1.5 eTSI', 'DSG', '2026-04-25 07:56:26'),
(107, NULL, 'Volkswagen', 'Tiguan', 2007, '2.0 TDI', 'Manual', '2026-04-25 07:56:26'),
(108, NULL, 'Volkswagen', 'Tiguan', 2008, '2.0 TDI', 'Manual', '2026-04-25 07:56:26'),
(109, NULL, 'Volkswagen', 'Tiguan', 2009, '2.0 TDI', 'DSG', '2026-04-25 07:56:26'),
(110, NULL, 'Volkswagen', 'Tiguan', 2010, '2.0 TDI', 'DSG', '2026-04-25 07:56:26'),
(111, NULL, 'Volkswagen', 'Tiguan', 2011, '2.0 TSI', 'DSG', '2026-04-25 07:56:26'),
(112, NULL, 'Volkswagen', 'Tiguan', 2012, '2.0 TSI', 'DSG', '2026-04-25 07:56:26'),
(113, NULL, 'Volkswagen', 'Tiguan', 2013, '2.0 TSI', 'DSG', '2026-04-25 07:56:26'),
(114, NULL, 'Volkswagen', 'Tiguan', 2014, '2.0 TSI', 'DSG', '2026-04-25 07:56:26'),
(115, NULL, 'Volkswagen', 'Tiguan', 2015, '2.0 TDI', 'DSG', '2026-04-25 07:56:26'),
(116, NULL, 'Volkswagen', 'Tiguan', 2016, '2.0 TSI', 'DSG', '2026-04-25 07:56:26'),
(117, NULL, 'Volkswagen', 'Tiguan', 2017, '2.0 TDI', 'DSG', '2026-04-25 07:56:26'),
(118, NULL, 'Volkswagen', 'Tiguan', 2018, '2.0 TDI', 'DSG', '2026-04-25 07:56:26'),
(119, NULL, 'Volkswagen', 'Tiguan', 2019, '2.0 TDI', 'DSG', '2026-04-25 07:56:26'),
(120, NULL, 'Volkswagen', 'Tiguan', 2020, '2.0 TDI', 'DSG', '2026-04-25 07:56:26'),
(121, NULL, 'Volkswagen', 'Tiguan', 2021, '2.0 TDI', 'DSG', '2026-04-25 07:56:26'),
(122, NULL, 'Volkswagen', 'Tiguan', 2022, '2.0 TDI', 'DSG', '2026-04-25 07:56:26'),
(123, NULL, 'Volkswagen', 'Tiguan', 2023, '2.0 TDI', 'DSG', '2026-04-25 07:56:26'),
(124, NULL, 'Volkswagen', 'Tiguan', 2024, '2.0 TDI', 'DSG', '2026-04-25 07:56:26'),
(125, NULL, 'Volkswagen', 'Polo', 2005, '1.2', 'Manual', '2026-04-25 07:56:26'),
(126, NULL, 'Volkswagen', 'Polo', 2006, '1.2', 'Manual', '2026-04-25 07:56:26'),
(127, NULL, 'Volkswagen', 'Polo', 2007, '1.2', 'Manual', '2026-04-25 07:56:26'),
(128, NULL, 'Volkswagen', 'Polo', 2008, '1.2', 'Manual', '2026-04-25 07:56:26'),
(129, NULL, 'Volkswagen', 'Polo', 2009, '1.2 TSI', 'Manual', '2026-04-25 07:56:26'),
(130, NULL, 'Volkswagen', 'Polo', 2010, '1.2 TSI', 'DSG', '2026-04-25 07:56:26'),
(131, NULL, 'Volkswagen', 'Polo', 2011, '1.2 TSI', 'DSG', '2026-04-25 07:56:26'),
(132, NULL, 'Volkswagen', 'Polo', 2012, '1.2 TSI', 'DSG', '2026-04-25 07:56:26'),
(133, NULL, 'Volkswagen', 'Polo', 2013, '1.2 TSI', 'DSG', '2026-04-25 07:56:26'),
(134, NULL, 'Volkswagen', 'Polo', 2014, '1.2 TSI', 'DSG', '2026-04-25 07:56:26'),
(135, NULL, 'Volkswagen', 'Polo', 2015, '1.0 TSI', 'Manual', '2026-04-25 07:56:26'),
(136, NULL, 'Volkswagen', 'Polo', 2016, '1.0 TSI', 'Manual', '2026-04-25 07:56:26'),
(137, NULL, 'Volkswagen', 'Polo', 2017, '1.0 TSI', 'DSG', '2026-04-25 07:56:26'),
(138, NULL, 'Volkswagen', 'Polo', 2018, '1.0 TSI', 'DSG', '2026-04-25 07:56:26'),
(139, NULL, 'Volkswagen', 'Polo', 2019, '1.0 TSI', 'DSG', '2026-04-25 07:56:26'),
(140, NULL, 'Volkswagen', 'Polo', 2020, '1.0 TSI', 'DSG', '2026-04-25 07:56:26'),
(141, NULL, 'Volkswagen', 'Polo', 2021, '1.0 TSI', 'DSG', '2026-04-25 07:56:26'),
(142, NULL, 'Volkswagen', 'Polo', 2022, '1.0 TSI', 'DSG', '2026-04-25 07:56:26'),
(143, NULL, 'Volkswagen', 'Polo', 2023, '1.0 TSI', 'DSG', '2026-04-25 07:56:26'),
(144, NULL, 'Volkswagen', 'Polo', 2024, '1.0 TSI', 'DSG', '2026-04-25 07:56:26'),
(145, NULL, 'Audi', 'A3', 2005, '1.6 MPI', 'Manual', '2026-04-25 07:56:27'),
(146, NULL, 'Audi', 'A3', 2006, '1.6 MPI', 'Manual', '2026-04-25 07:56:27'),
(147, NULL, 'Audi', 'A3', 2007, '1.6 MPI', 'Manual', '2026-04-25 07:56:27'),
(148, NULL, 'Audi', 'A3', 2008, '1.4 TFSI', 'Manual', '2026-04-25 07:56:27'),
(149, NULL, 'Audi', 'A3', 2009, '1.4 TFSI', 'S-tronic', '2026-04-25 07:56:27'),
(150, NULL, 'Audi', 'A3', 2010, '1.4 TFSI', 'S-tronic', '2026-04-25 07:56:27'),
(151, NULL, 'Audi', 'A3', 2011, '1.4 TFSI', 'S-tronic', '2026-04-25 07:56:27'),
(152, NULL, 'Audi', 'A3', 2012, '1.4 TFSI', 'S-tronic', '2026-04-25 07:56:27'),
(153, NULL, 'Audi', 'A3', 2013, '1.4 TFSI', 'S-tronic', '2026-04-25 07:56:27'),
(154, NULL, 'Audi', 'A3', 2014, '1.4 TFSI', 'S-tronic', '2026-04-25 07:56:27'),
(155, NULL, 'Audi', 'A3', 2015, '1.4 TFSI', 'S-tronic', '2026-04-25 07:56:27'),
(156, NULL, 'Audi', 'A3', 2016, '1.4 TFSI', 'S-tronic', '2026-04-25 07:56:27'),
(157, NULL, 'Audi', 'A3', 2017, '1.4 TFSI', 'S-tronic', '2026-04-25 07:56:27'),
(158, NULL, 'Audi', 'A3', 2018, '1.5 TFSI', 'S-tronic', '2026-04-25 07:56:27'),
(159, NULL, 'Audi', 'A3', 2019, '1.5 TFSI', 'S-tronic', '2026-04-25 07:56:27'),
(160, NULL, 'Audi', 'A3', 2020, '1.5 TFSI', 'S-tronic', '2026-04-25 07:56:27'),
(161, NULL, 'Audi', 'A3', 2021, '1.5 TFSI', 'S-tronic', '2026-04-25 07:56:27'),
(162, NULL, 'Audi', 'A3', 2022, '1.5 TFSI', 'S-tronic', '2026-04-25 07:56:27'),
(163, NULL, 'Audi', 'A3', 2023, '1.5 TFSI', 'S-tronic', '2026-04-25 07:56:27'),
(164, NULL, 'Audi', 'A3', 2024, '1.5 TFSI', 'S-tronic', '2026-04-25 07:56:27'),
(165, NULL, 'Audi', 'A4', 2005, '2.0 TDI', 'Manual', '2026-04-25 07:56:27'),
(166, NULL, 'Audi', 'A4', 2006, '2.0 TDI', 'Manual', '2026-04-25 07:56:27'),
(167, NULL, 'Audi', 'A4', 2007, '2.0 TDI', 'Multitronic', '2026-04-25 07:56:27'),
(168, NULL, 'Audi', 'A4', 2008, '2.0 TDI', 'Multitronic', '2026-04-25 07:56:27'),
(169, NULL, 'Audi', 'A4', 2009, '2.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(170, NULL, 'Audi', 'A4', 2010, '2.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(171, NULL, 'Audi', 'A4', 2011, '2.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(172, NULL, 'Audi', 'A4', 2012, '2.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(173, NULL, 'Audi', 'A4', 2013, '2.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(174, NULL, 'Audi', 'A4', 2014, '2.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(175, NULL, 'Audi', 'A4', 2015, '2.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(176, NULL, 'Audi', 'A4', 2016, '2.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(177, NULL, 'Audi', 'A4', 2017, '2.0 TFSI', 'S-tronic', '2026-04-25 07:56:27'),
(178, NULL, 'Audi', 'A4', 2018, '2.0 TFSI', 'S-tronic', '2026-04-25 07:56:27'),
(179, NULL, 'Audi', 'A4', 2019, '2.0 TFSI', 'S-tronic', '2026-04-25 07:56:27'),
(180, NULL, 'Audi', 'A4', 2020, '2.0 TFSI', 'S-tronic', '2026-04-25 07:56:27'),
(181, NULL, 'Audi', 'A4', 2021, '2.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(182, NULL, 'Audi', 'A4', 2022, '2.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(183, NULL, 'Audi', 'A4', 2023, '2.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(184, NULL, 'Audi', 'A4', 2024, '2.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(185, NULL, 'Audi', 'A6', 2005, '2.7 TDI', 'Multitronic', '2026-04-25 07:56:27'),
(186, NULL, 'Audi', 'A6', 2006, '2.7 TDI', 'Multitronic', '2026-04-25 07:56:27'),
(187, NULL, 'Audi', 'A6', 2007, '2.7 TDI', 'Multitronic', '2026-04-25 07:56:27'),
(188, NULL, 'Audi', 'A6', 2008, '2.7 TDI', 'Multitronic', '2026-04-25 07:56:27'),
(189, NULL, 'Audi', 'A6', 2009, '3.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(190, NULL, 'Audi', 'A6', 2010, '3.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(191, NULL, 'Audi', 'A6', 2011, '3.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(192, NULL, 'Audi', 'A6', 2012, '3.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(193, NULL, 'Audi', 'A6', 2013, '3.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(194, NULL, 'Audi', 'A6', 2014, '3.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(195, NULL, 'Audi', 'A6', 2015, '3.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(196, NULL, 'Audi', 'A6', 2016, '3.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(197, NULL, 'Audi', 'A6', 2017, '3.0 TFSI', 'S-tronic', '2026-04-25 07:56:27'),
(198, NULL, 'Audi', 'A6', 2018, '3.0 TFSI', 'S-tronic', '2026-04-25 07:56:27'),
(199, NULL, 'Audi', 'A6', 2019, '3.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(200, NULL, 'Audi', 'A6', 2020, '3.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(201, NULL, 'Audi', 'A6', 2021, '3.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(202, NULL, 'Audi', 'A6', 2022, '3.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(203, NULL, 'Audi', 'A6', 2023, '3.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(204, NULL, 'Audi', 'A6', 2024, '3.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(205, NULL, 'Audi', 'Q5', 2008, '2.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(206, NULL, 'Audi', 'Q5', 2009, '2.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(207, NULL, 'Audi', 'Q5', 2010, '2.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(208, NULL, 'Audi', 'Q5', 2011, '2.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(209, NULL, 'Audi', 'Q5', 2012, '2.0 TFSI', 'S-tronic', '2026-04-25 07:56:27'),
(210, NULL, 'Audi', 'Q5', 2013, '2.0 TFSI', 'S-tronic', '2026-04-25 07:56:27'),
(211, NULL, 'Audi', 'Q5', 2014, '2.0 TFSI', 'S-tronic', '2026-04-25 07:56:27'),
(212, NULL, 'Audi', 'Q5', 2015, '2.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(213, NULL, 'Audi', 'Q5', 2016, '2.0 TFSI', 'S-tronic', '2026-04-25 07:56:27'),
(214, NULL, 'Audi', 'Q5', 2017, '2.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(215, NULL, 'Audi', 'Q5', 2018, '2.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(216, NULL, 'Audi', 'Q5', 2019, '2.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(217, NULL, 'Audi', 'Q5', 2020, '2.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(218, NULL, 'Audi', 'Q5', 2021, '2.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(219, NULL, 'Audi', 'Q5', 2022, '2.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(220, NULL, 'Audi', 'Q5', 2023, '2.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(221, NULL, 'Audi', 'Q5', 2024, '2.0 TDI', 'S-tronic', '2026-04-25 07:56:27'),
(222, NULL, 'BMW', '3 Series', 2005, '320d', 'Manual', '2026-04-25 07:56:27'),
(223, NULL, 'BMW', '3 Series', 2006, '320d', 'Manual', '2026-04-25 07:56:27'),
(224, NULL, 'BMW', '3 Series', 2007, '320d', 'Manual', '2026-04-25 07:56:27'),
(225, NULL, 'BMW', '3 Series', 2008, '320d', 'Automatic', '2026-04-25 07:56:27'),
(226, NULL, 'BMW', '3 Series', 2009, '320d', 'Automatic', '2026-04-25 07:56:27'),
(227, NULL, 'BMW', '3 Series', 2010, '320d', 'Automatic', '2026-04-25 07:56:27'),
(228, NULL, 'BMW', '3 Series', 2011, '320d', 'Automatic', '2026-04-25 07:56:27'),
(229, NULL, 'BMW', '3 Series', 2012, '320d', 'Automatic', '2026-04-25 07:56:27'),
(230, NULL, 'BMW', '3 Series', 2013, '320d', 'Automatic', '2026-04-25 07:56:27'),
(231, NULL, 'BMW', '3 Series', 2014, '320d', 'Automatic', '2026-04-25 07:56:27'),
(232, NULL, 'BMW', '3 Series', 2015, '320d', 'Automatic', '2026-04-25 07:56:27'),
(233, NULL, 'BMW', '3 Series', 2016, '320i', 'Automatic', '2026-04-25 07:56:27'),
(234, NULL, 'BMW', '3 Series', 2017, '330i', 'Automatic', '2026-04-25 07:56:27'),
(235, NULL, 'BMW', '3 Series', 2018, '330i', 'Automatic', '2026-04-25 07:56:27'),
(236, NULL, 'BMW', '3 Series', 2019, '330i', 'Automatic', '2026-04-25 07:56:27'),
(237, NULL, 'BMW', '3 Series', 2020, '330i', 'Automatic', '2026-04-25 07:56:27'),
(238, NULL, 'BMW', '3 Series', 2021, '330e', 'Automatic', '2026-04-25 07:56:27'),
(239, NULL, 'BMW', '3 Series', 2022, '330e', 'Automatic', '2026-04-25 07:56:27'),
(240, NULL, 'BMW', '3 Series', 2023, '330e', 'Automatic', '2026-04-25 07:56:27'),
(241, NULL, 'BMW', '3 Series', 2024, '330e', 'Automatic', '2026-04-25 07:56:27'),
(242, NULL, 'BMW', '5 Series', 2005, '520d', 'Manual', '2026-04-25 07:56:27'),
(243, NULL, 'BMW', '5 Series', 2006, '520d', 'Manual', '2026-04-25 07:56:27'),
(244, NULL, 'BMW', '5 Series', 2007, '520d', 'Automatic', '2026-04-25 07:56:27'),
(245, NULL, 'BMW', '5 Series', 2008, '520d', 'Automatic', '2026-04-25 07:56:27'),
(246, NULL, 'BMW', '5 Series', 2009, '520d', 'Automatic', '2026-04-25 07:56:27'),
(247, NULL, 'BMW', '5 Series', 2010, '520d', 'Automatic', '2026-04-25 07:56:27'),
(248, NULL, 'BMW', '5 Series', 2011, '520d', 'Automatic', '2026-04-25 07:56:27'),
(249, NULL, 'BMW', '5 Series', 2012, '520d', 'Automatic', '2026-04-25 07:56:27'),
(250, NULL, 'BMW', '5 Series', 2013, '520d', 'Automatic', '2026-04-25 07:56:27'),
(251, NULL, 'BMW', '5 Series', 2014, '520d', 'Automatic', '2026-04-25 07:56:27'),
(252, NULL, 'BMW', '5 Series', 2015, '520d', 'Automatic', '2026-04-25 07:56:27'),
(253, NULL, 'BMW', '5 Series', 2016, '530d', 'Automatic', '2026-04-25 07:56:27'),
(254, NULL, 'BMW', '5 Series', 2017, '540i', 'Automatic', '2026-04-25 07:56:27'),
(255, NULL, 'BMW', '5 Series', 2018, '540i', 'Automatic', '2026-04-25 07:56:27'),
(256, NULL, 'BMW', '5 Series', 2019, '540i', 'Automatic', '2026-04-25 07:56:27'),
(257, NULL, 'BMW', '5 Series', 2020, '530e', 'Automatic', '2026-04-25 07:56:27'),
(258, NULL, 'BMW', '5 Series', 2021, '530e', 'Automatic', '2026-04-25 07:56:27'),
(259, NULL, 'BMW', '5 Series', 2022, '530e', 'Automatic', '2026-04-25 07:56:27'),
(260, NULL, 'BMW', '5 Series', 2023, '530e', 'Automatic', '2026-04-25 07:56:27'),
(261, NULL, 'BMW', '5 Series', 2024, '530e', 'Automatic', '2026-04-25 07:56:27'),
(262, NULL, 'BMW', 'X3', 2005, 'xDrive20d', 'Automatic', '2026-04-25 07:56:27'),
(263, NULL, 'BMW', 'X3', 2006, 'xDrive20d', 'Automatic', '2026-04-25 07:56:27'),
(264, NULL, 'BMW', 'X3', 2007, 'xDrive20d', 'Automatic', '2026-04-25 07:56:27'),
(265, NULL, 'BMW', 'X3', 2008, 'xDrive20d', 'Automatic', '2026-04-25 07:56:27'),
(266, NULL, 'BMW', 'X3', 2009, 'xDrive20d', 'Automatic', '2026-04-25 07:56:27'),
(267, NULL, 'BMW', 'X3', 2010, 'xDrive20d', 'Automatic', '2026-04-25 07:56:27'),
(268, NULL, 'BMW', 'X3', 2011, 'xDrive20d', 'Automatic', '2026-04-25 07:56:27'),
(269, NULL, 'BMW', 'X3', 2012, 'xDrive20d', 'Automatic', '2026-04-25 07:56:27'),
(270, NULL, 'BMW', 'X3', 2013, 'xDrive20d', 'Automatic', '2026-04-25 07:56:27'),
(271, NULL, 'BMW', 'X3', 2014, 'xDrive20d', 'Automatic', '2026-04-25 07:56:27'),
(272, NULL, 'BMW', 'X3', 2015, 'xDrive20d', 'Automatic', '2026-04-25 07:56:27'),
(273, NULL, 'BMW', 'X3', 2016, 'xDrive30d', 'Automatic', '2026-04-25 07:56:27'),
(274, NULL, 'BMW', 'X3', 2017, 'xDrive30d', 'Automatic', '2026-04-25 07:56:27'),
(275, NULL, 'BMW', 'X3', 2018, 'xDrive30d', 'Automatic', '2026-04-25 07:56:27'),
(276, NULL, 'BMW', 'X3', 2019, 'xDrive30d', 'Automatic', '2026-04-25 07:56:27'),
(277, NULL, 'BMW', 'X3', 2020, 'xDrive30e', 'Automatic', '2026-04-25 07:56:27'),
(278, NULL, 'BMW', 'X3', 2021, 'xDrive30e', 'Automatic', '2026-04-25 07:56:27'),
(279, NULL, 'BMW', 'X3', 2022, 'xDrive30e', 'Automatic', '2026-04-25 07:56:27'),
(280, NULL, 'BMW', 'X3', 2023, 'xDrive30e', 'Automatic', '2026-04-25 07:56:27'),
(281, NULL, 'BMW', 'X3', 2024, 'xDrive30e', 'Automatic', '2026-04-25 07:56:27'),
(282, NULL, 'BMW', 'X5', 2005, '3.0d', 'Automatic', '2026-04-25 07:56:27'),
(283, NULL, 'BMW', 'X5', 2006, '3.0d', 'Automatic', '2026-04-25 07:56:27'),
(284, NULL, 'BMW', 'X5', 2007, '3.0d', 'Automatic', '2026-04-25 07:56:27'),
(285, NULL, 'BMW', 'X5', 2008, '3.0d', 'Automatic', '2026-04-25 07:56:27'),
(286, NULL, 'BMW', 'X5', 2009, 'xDrive40d', 'Automatic', '2026-04-25 07:56:27'),
(287, NULL, 'BMW', 'X5', 2010, 'xDrive40d', 'Automatic', '2026-04-25 07:56:27'),
(288, NULL, 'BMW', 'X5', 2011, 'xDrive40d', 'Automatic', '2026-04-25 07:56:27'),
(289, NULL, 'BMW', 'X5', 2012, 'xDrive40d', 'Automatic', '2026-04-25 07:56:27'),
(290, NULL, 'BMW', 'X5', 2013, 'xDrive40d', 'Automatic', '2026-04-25 07:56:27'),
(291, NULL, 'BMW', 'X5', 2014, 'xDrive40d', 'Automatic', '2026-04-25 07:56:27'),
(292, NULL, 'BMW', 'X5', 2015, 'xDrive40d', 'Automatic', '2026-04-25 07:56:27'),
(293, NULL, 'BMW', 'X5', 2016, 'xDrive50i', 'Automatic', '2026-04-25 07:56:27'),
(294, NULL, 'BMW', 'X5', 2017, 'xDrive50i', 'Automatic', '2026-04-25 07:56:27'),
(295, NULL, 'BMW', 'X5', 2018, 'xDrive50i', 'Automatic', '2026-04-25 07:56:27'),
(296, NULL, 'BMW', 'X5', 2019, 'xDrive45e', 'Automatic', '2026-04-25 07:56:27'),
(297, NULL, 'BMW', 'X5', 2020, 'xDrive45e', 'Automatic', '2026-04-25 07:56:27'),
(298, NULL, 'BMW', 'X5', 2021, 'xDrive45e', 'Automatic', '2026-04-25 07:56:27'),
(299, NULL, 'BMW', 'X5', 2022, 'xDrive45e', 'Automatic', '2026-04-25 07:56:27'),
(300, NULL, 'BMW', 'X5', 2023, 'xDrive50e', 'Automatic', '2026-04-25 07:56:27'),
(301, NULL, 'BMW', 'X5', 2024, 'xDrive50e', 'Automatic', '2026-04-25 07:56:27'),
(302, NULL, 'Mercedes-Benz', 'C-Class', 2005, 'C220 CDI', 'Automatic', '2026-04-25 07:56:27'),
(303, NULL, 'Mercedes-Benz', 'C-Class', 2006, 'C220 CDI', 'Automatic', '2026-04-25 07:56:27'),
(304, NULL, 'Mercedes-Benz', 'C-Class', 2007, 'C220 CDI', 'Automatic', '2026-04-25 07:56:27'),
(305, NULL, 'Mercedes-Benz', 'C-Class', 2008, 'C220 CDI', 'Automatic', '2026-04-25 07:56:27'),
(306, NULL, 'Mercedes-Benz', 'C-Class', 2009, 'C220 CDI', 'Automatic', '2026-04-25 07:56:27'),
(307, NULL, 'Mercedes-Benz', 'C-Class', 2010, 'C220 CDI', 'Automatic', '2026-04-25 07:56:27'),
(308, NULL, 'Mercedes-Benz', 'C-Class', 2011, 'C220 CDI', 'Automatic', '2026-04-25 07:56:27'),
(309, NULL, 'Mercedes-Benz', 'C-Class', 2012, 'C220 CDI', 'Automatic', '2026-04-25 07:56:27'),
(310, NULL, 'Mercedes-Benz', 'C-Class', 2013, 'C220 CDI', 'Automatic', '2026-04-25 07:56:27'),
(311, NULL, 'Mercedes-Benz', 'C-Class', 2014, 'C220 CDI', 'Automatic', '2026-04-25 07:56:27'),
(312, NULL, 'Mercedes-Benz', 'C-Class', 2015, 'C200', 'Automatic', '2026-04-25 07:56:27'),
(313, NULL, 'Mercedes-Benz', 'C-Class', 2016, 'C220d', 'Automatic', '2026-04-25 07:56:27'),
(314, NULL, 'Mercedes-Benz', 'C-Class', 2017, 'C300', 'Automatic', '2026-04-25 07:56:27'),
(315, NULL, 'Mercedes-Benz', 'C-Class', 2018, 'C300', 'Automatic', '2026-04-25 07:56:27'),
(316, NULL, 'Mercedes-Benz', 'C-Class', 2019, 'C300', 'Automatic', '2026-04-25 07:56:27'),
(317, NULL, 'Mercedes-Benz', 'C-Class', 2020, 'C300e', 'Automatic', '2026-04-25 07:56:27'),
(318, NULL, 'Mercedes-Benz', 'C-Class', 2021, 'C300e', 'Automatic', '2026-04-25 07:56:27'),
(319, NULL, 'Mercedes-Benz', 'C-Class', 2022, 'C300e', 'Automatic', '2026-04-25 07:56:27'),
(320, NULL, 'Mercedes-Benz', 'C-Class', 2023, 'C300e', 'Automatic', '2026-04-25 07:56:27'),
(321, NULL, 'Mercedes-Benz', 'C-Class', 2024, 'C300e', 'Automatic', '2026-04-25 07:56:27'),
(322, NULL, 'Mercedes-Benz', 'E-Class', 2005, 'E220 CDI', 'Automatic', '2026-04-25 07:56:27'),
(323, NULL, 'Mercedes-Benz', 'E-Class', 2006, 'E220 CDI', 'Automatic', '2026-04-25 07:56:27'),
(324, NULL, 'Mercedes-Benz', 'E-Class', 2007, 'E220 CDI', 'Automatic', '2026-04-25 07:56:27'),
(325, NULL, 'Mercedes-Benz', 'E-Class', 2008, 'E220 CDI', 'Automatic', '2026-04-25 07:56:27'),
(326, NULL, 'Mercedes-Benz', 'E-Class', 2009, 'E220 CDI', 'Automatic', '2026-04-25 07:56:27'),
(327, NULL, 'Mercedes-Benz', 'E-Class', 2010, 'E220 CDI', 'Automatic', '2026-04-25 07:56:27'),
(328, NULL, 'Mercedes-Benz', 'E-Class', 2011, 'E220 CDI', 'Automatic', '2026-04-25 07:56:27'),
(329, NULL, 'Mercedes-Benz', 'E-Class', 2012, 'E220 CDI', 'Automatic', '2026-04-25 07:56:27'),
(330, NULL, 'Mercedes-Benz', 'E-Class', 2013, 'E220 CDI', 'Automatic', '2026-04-25 07:56:27'),
(331, NULL, 'Mercedes-Benz', 'E-Class', 2014, 'E220 CDI', 'Automatic', '2026-04-25 07:56:27'),
(332, NULL, 'Mercedes-Benz', 'E-Class', 2015, 'E220d', 'Automatic', '2026-04-25 07:56:27'),
(333, NULL, 'Mercedes-Benz', 'E-Class', 2016, 'E350d', 'Automatic', '2026-04-25 07:56:27'),
(334, NULL, 'Mercedes-Benz', 'E-Class', 2017, 'E400', 'Automatic', '2026-04-25 07:56:27'),
(335, NULL, 'Mercedes-Benz', 'E-Class', 2018, 'E400', 'Automatic', '2026-04-25 07:56:27'),
(336, NULL, 'Mercedes-Benz', 'E-Class', 2019, 'E400', 'Automatic', '2026-04-25 07:56:27'),
(337, NULL, 'Mercedes-Benz', 'E-Class', 2020, 'E300de', 'Automatic', '2026-04-25 07:56:27'),
(338, NULL, 'Mercedes-Benz', 'E-Class', 2021, 'E300de', 'Automatic', '2026-04-25 07:56:27'),
(339, NULL, 'Mercedes-Benz', 'E-Class', 2022, 'E300de', 'Automatic', '2026-04-25 07:56:27'),
(340, NULL, 'Mercedes-Benz', 'E-Class', 2023, 'E300de', 'Automatic', '2026-04-25 07:56:27'),
(341, NULL, 'Mercedes-Benz', 'E-Class', 2024, 'E300de', 'Automatic', '2026-04-25 07:56:27'),
(342, NULL, 'Skoda', 'Octavia', 2005, '1.9 TDI', 'Manual', '2026-04-25 07:56:27'),
(343, NULL, 'Skoda', 'Octavia', 2006, '1.9 TDI', 'Manual', '2026-04-25 07:56:27'),
(344, NULL, 'Skoda', 'Octavia', 2007, '1.9 TDI', 'Manual', '2026-04-25 07:56:27'),
(345, NULL, 'Skoda', 'Octavia', 2008, '1.9 TDI', 'DSG', '2026-04-25 07:56:27'),
(346, NULL, 'Skoda', 'Octavia', 2009, '1.9 TDI', 'DSG', '2026-04-25 07:56:27'),
(347, NULL, 'Skoda', 'Octavia', 2010, '1.6 TDI', 'DSG', '2026-04-25 07:56:27'),
(348, NULL, 'Skoda', 'Octavia', 2011, '1.6 TDI', 'DSG', '2026-04-25 07:56:27'),
(349, NULL, 'Skoda', 'Octavia', 2012, '1.6 TDI', 'DSG', '2026-04-25 07:56:27'),
(350, NULL, 'Skoda', 'Octavia', 2013, '1.6 TDI', 'DSG', '2026-04-25 07:56:27'),
(351, NULL, 'Skoda', 'Octavia', 2014, '1.6 TDI', 'DSG', '2026-04-25 07:56:27'),
(352, NULL, 'Skoda', 'Octavia', 2015, '1.6 TDI', 'DSG', '2026-04-25 07:56:27'),
(353, NULL, 'Skoda', 'Octavia', 2016, '1.4 TSI', 'DSG', '2026-04-25 07:56:27'),
(354, NULL, 'Skoda', 'Octavia', 2017, '2.0 TDI', 'DSG', '2026-04-25 07:56:27'),
(355, NULL, 'Skoda', 'Octavia', 2018, '2.0 TDI', 'DSG', '2026-04-25 07:56:27'),
(356, NULL, 'Skoda', 'Octavia', 2019, '2.0 TDI', 'DSG', '2026-04-25 07:56:27'),
(357, NULL, 'Skoda', 'Octavia', 2020, '2.0 TDI', 'DSG', '2026-04-25 07:56:27'),
(358, NULL, 'Skoda', 'Octavia', 2021, '2.0 TDI', 'DSG', '2026-04-25 07:56:27'),
(359, NULL, 'Skoda', 'Octavia', 2022, '2.0 TDI', 'DSG', '2026-04-25 07:56:27'),
(360, NULL, 'Skoda', 'Octavia', 2023, '2.0 TDI', 'DSG', '2026-04-25 07:56:27'),
(361, NULL, 'Skoda', 'Octavia', 2024, '2.0 TDI', 'DSG', '2026-04-25 07:56:27'),
(362, NULL, 'Skoda', 'Superb', 2008, '2.0 TDI', 'DSG', '2026-04-25 07:56:27'),
(363, NULL, 'Skoda', 'Superb', 2009, '2.0 TDI', 'DSG', '2026-04-25 07:56:27'),
(364, NULL, 'Skoda', 'Superb', 2010, '2.0 TDI', 'DSG', '2026-04-25 07:56:27'),
(365, NULL, 'Skoda', 'Superb', 2011, '2.0 TDI', 'DSG', '2026-04-25 07:56:27'),
(366, NULL, 'Skoda', 'Superb', 2012, '2.0 TDI', 'DSG', '2026-04-25 07:56:27'),
(367, NULL, 'Skoda', 'Superb', 2013, '2.0 TDI', 'DSG', '2026-04-25 07:56:27'),
(368, NULL, 'Skoda', 'Superb', 2014, '2.0 TDI', 'DSG', '2026-04-25 07:56:27'),
(369, NULL, 'Skoda', 'Superb', 2015, '2.0 TDI', 'DSG', '2026-04-25 07:56:27'),
(370, NULL, 'Skoda', 'Superb', 2016, '2.0 TDI', 'DSG', '2026-04-25 07:56:27'),
(371, NULL, 'Skoda', 'Superb', 2017, '2.0 TSI', 'DSG', '2026-04-25 07:56:27'),
(372, NULL, 'Skoda', 'Superb', 2018, '2.0 TSI', 'DSG', '2026-04-25 07:56:27'),
(373, NULL, 'Skoda', 'Superb', 2019, '2.0 TSI', 'DSG', '2026-04-25 07:56:27'),
(374, NULL, 'Skoda', 'Superb', 2020, '2.0 TDI', 'DSG', '2026-04-25 07:56:27'),
(375, NULL, 'Skoda', 'Superb', 2021, '2.0 TDI', 'DSG', '2026-04-25 07:56:27'),
(376, NULL, 'Skoda', 'Superb', 2022, '2.0 TDI', 'DSG', '2026-04-25 07:56:27'),
(377, NULL, 'Skoda', 'Superb', 2023, '2.0 TDI', 'DSG', '2026-04-25 07:56:27'),
(378, NULL, 'Skoda', 'Superb', 2024, '2.0 TDI', 'DSG', '2026-04-25 07:56:27'),
(379, NULL, 'SEAT', 'Ibiza', 2005, '1.4', 'Manual', '2026-04-25 07:56:27'),
(380, NULL, 'SEAT', 'Ibiza', 2006, '1.4', 'Manual', '2026-04-25 07:56:27'),
(381, NULL, 'SEAT', 'Ibiza', 2007, '1.4', 'Manual', '2026-04-25 07:56:27'),
(382, NULL, 'SEAT', 'Ibiza', 2008, '1.4', 'Manual', '2026-04-25 07:56:27'),
(383, NULL, 'SEAT', 'Ibiza', 2009, '1.6', 'Manual', '2026-04-25 07:56:27'),
(384, NULL, 'SEAT', 'Ibiza', 2010, '1.6', 'DSG', '2026-04-25 07:56:27'),
(385, NULL, 'SEAT', 'Ibiza', 2011, '1.2 TSI', 'DSG', '2026-04-25 07:56:27'),
(386, NULL, 'SEAT', 'Ibiza', 2012, '1.2 TSI', 'DSG', '2026-04-25 07:56:27'),
(387, NULL, 'SEAT', 'Ibiza', 2013, '1.2 TSI', 'DSG', '2026-04-25 07:56:27'),
(388, NULL, 'SEAT', 'Ibiza', 2014, '1.2 TSI', 'DSG', '2026-04-25 07:56:27'),
(389, NULL, 'SEAT', 'Ibiza', 2015, '1.2 TSI', 'DSG', '2026-04-25 07:56:27'),
(390, NULL, 'SEAT', 'Ibiza', 2016, '1.0 TSI', 'DSG', '2026-04-25 07:56:27'),
(391, NULL, 'SEAT', 'Ibiza', 2017, '1.0 TSI', 'DSG', '2026-04-25 07:56:27'),
(392, NULL, 'SEAT', 'Ibiza', 2018, '1.0 TSI', 'DSG', '2026-04-25 07:56:27'),
(393, NULL, 'SEAT', 'Ibiza', 2019, '1.0 TSI', 'DSG', '2026-04-25 07:56:27'),
(394, NULL, 'SEAT', 'Ibiza', 2020, '1.0 TSI', 'DSG', '2026-04-25 07:56:27'),
(395, NULL, 'SEAT', 'Ibiza', 2021, '1.0 TSI', 'DSG', '2026-04-25 07:56:27'),
(396, NULL, 'SEAT', 'Ibiza', 2022, '1.0 TSI', 'DSG', '2026-04-25 07:56:27'),
(397, NULL, 'SEAT', 'Ibiza', 2023, '1.0 TSI', 'DSG', '2026-04-25 07:56:27'),
(398, NULL, 'SEAT', 'Ibiza', 2024, '1.0 TSI', 'DSG', '2026-04-25 07:56:27'),
(399, NULL, 'SEAT', 'Leon', 2005, '1.6', 'Manual', '2026-04-25 07:56:27'),
(400, NULL, 'SEAT', 'Leon', 2006, '1.6', 'Manual', '2026-04-25 07:56:27'),
(401, NULL, 'SEAT', 'Leon', 2007, '1.6', 'Manual', '2026-04-25 07:56:27'),
(402, NULL, 'SEAT', 'Leon', 2008, '1.4 TSI', 'Manual', '2026-04-25 07:56:27'),
(403, NULL, 'SEAT', 'Leon', 2009, '1.4 TSI', 'DSG', '2026-04-25 07:56:27'),
(404, NULL, 'SEAT', 'Leon', 2010, '1.4 TSI', 'DSG', '2026-04-25 07:56:27'),
(405, NULL, 'SEAT', 'Leon', 2011, '1.4 TSI', 'DSG', '2026-04-25 07:56:27'),
(406, NULL, 'SEAT', 'Leon', 2012, '1.4 TSI', 'DSG', '2026-04-25 07:56:27'),
(407, NULL, 'SEAT', 'Leon', 2013, '1.4 TSI', 'DSG', '2026-04-25 07:56:27'),
(408, NULL, 'SEAT', 'Leon', 2014, '1.4 TSI', 'DSG', '2026-04-25 07:56:27'),
(409, NULL, 'SEAT', 'Leon', 2015, '1.2 TSI', 'DSG', '2026-04-25 07:56:27'),
(410, NULL, 'SEAT', 'Leon', 2016, '1.4 TSI', 'DSG', '2026-04-25 07:56:27'),
(411, NULL, 'SEAT', 'Leon', 2017, '1.6 TDI', 'DSG', '2026-04-25 07:56:27'),
(412, NULL, 'SEAT', 'Leon', 2018, '1.6 TDI', 'DSG', '2026-04-25 07:56:27'),
(413, NULL, 'SEAT', 'Leon', 2019, '1.5 TSI', 'DSG', '2026-04-25 07:56:27'),
(414, NULL, 'SEAT', 'Leon', 2020, '1.5 TSI', 'DSG', '2026-04-25 07:56:27'),
(415, NULL, 'SEAT', 'Leon', 2021, '1.5 eTSI', 'DSG', '2026-04-25 07:56:27'),
(416, NULL, 'SEAT', 'Leon', 2022, '1.5 eTSI', 'DSG', '2026-04-25 07:56:27'),
(417, NULL, 'SEAT', 'Leon', 2023, '1.5 eTSI', 'DSG', '2026-04-25 07:56:27'),
(418, NULL, 'SEAT', 'Leon', 2024, '1.5 eTSI', 'DSG', '2026-04-25 07:56:27'),
(419, NULL, 'SEAT', 'Arona', 2017, '1.0 TSI', 'Manual', '2026-04-25 07:56:27'),
(420, NULL, 'SEAT', 'Arona', 2018, '1.0 TSI', 'DSG', '2026-04-25 07:56:27'),
(421, NULL, 'SEAT', 'Arona', 2019, '1.0 TSI', 'DSG', '2026-04-25 07:56:27'),
(422, NULL, 'SEAT', 'Arona', 2020, '1.0 TSI', 'DSG', '2026-04-25 07:56:27'),
(423, NULL, 'SEAT', 'Arona', 2021, '1.0 TSI', 'DSG', '2026-04-25 07:56:27'),
(424, NULL, 'SEAT', 'Arona', 2022, '1.0 TSI', 'DSG', '2026-04-25 07:56:27'),
(425, NULL, 'SEAT', 'Arona', 2023, '1.0 TSI', 'DSG', '2026-04-25 07:56:27'),
(426, NULL, 'SEAT', 'Arona', 2024, '1.0 TSI', 'DSG', '2026-04-25 07:56:27'),
(427, NULL, 'SEAT', 'Ateca', 2016, '1.4 TSI', 'DSG', '2026-04-25 07:56:27'),
(428, NULL, 'SEAT', 'Ateca', 2017, '2.0 TDI', 'DSG', '2026-04-25 07:56:27'),
(429, NULL, 'SEAT', 'Ateca', 2018, '2.0 TDI', 'DSG', '2026-04-25 07:56:27'),
(430, NULL, 'SEAT', 'Ateca', 2019, '2.0 TDI', 'DSG', '2026-04-25 07:56:27'),
(431, NULL, 'SEAT', 'Ateca', 2020, '2.0 TDI', 'DSG', '2026-04-25 07:56:27'),
(432, NULL, 'SEAT', 'Ateca', 2021, '2.0 TDI', 'DSG', '2026-04-25 07:56:27'),
(433, NULL, 'SEAT', 'Ateca', 2022, '1.5 TSI', 'DSG', '2026-04-25 07:56:27'),
(434, NULL, 'SEAT', 'Ateca', 2023, '1.5 TSI', 'DSG', '2026-04-25 07:56:27'),
(435, NULL, 'SEAT', 'Ateca', 2024, '1.5 TSI', 'DSG', '2026-04-25 07:56:27'),
(436, NULL, 'Renault', 'Megane', 2005, '1.5 dCi', 'Manual', '2026-04-25 07:56:27'),
(437, NULL, 'Renault', 'Megane', 2006, '1.5 dCi', 'Manual', '2026-04-25 07:56:27'),
(438, NULL, 'Renault', 'Megane', 2007, '1.5 dCi', 'Manual', '2026-04-25 07:56:27'),
(439, NULL, 'Renault', 'Megane', 2008, '1.5 dCi', 'Manual', '2026-04-25 07:56:27'),
(440, NULL, 'Renault', 'Megane', 2009, '1.5 dCi', 'Manual', '2026-04-25 07:56:27'),
(441, NULL, 'Renault', 'Megane', 2010, '1.5 dCi', 'Manual', '2026-04-25 07:56:27'),
(442, NULL, 'Renault', 'Megane', 2011, '1.5 dCi', 'Manual', '2026-04-25 07:56:27'),
(443, NULL, 'Renault', 'Megane', 2012, '1.5 dCi', 'Manual', '2026-04-25 07:56:27'),
(444, NULL, 'Renault', 'Megane', 2013, '1.5 dCi', 'Manual', '2026-04-25 07:56:27'),
(445, NULL, 'Renault', 'Megane', 2014, '1.5 dCi', 'Manual', '2026-04-25 07:56:27'),
(446, NULL, 'Renault', 'Megane', 2015, '1.5 dCi', 'Manual', '2026-04-25 07:56:27'),
(447, NULL, 'Renault', 'Megane', 2016, '1.5 dCi', 'Manual', '2026-04-25 07:56:27'),
(448, NULL, 'Renault', 'Megane', 2017, '1.6 TCe', 'Automatic', '2026-04-25 07:56:27'),
(449, NULL, 'Renault', 'Megane', 2018, '1.6 TCe', 'Automatic', '2026-04-25 07:56:27'),
(450, NULL, 'Renault', 'Megane', 2019, '1.3 TCe', 'Automatic', '2026-04-25 07:56:27'),
(451, NULL, 'Renault', 'Megane', 2020, '1.3 TCe', 'Automatic', '2026-04-25 07:56:27'),
(452, NULL, 'Renault', 'Megane', 2021, '1.3 TCe', 'Automatic', '2026-04-25 07:56:27'),
(453, NULL, 'Renault', 'Megane', 2022, '1.3 TCe', 'Automatic', '2026-04-25 07:56:27'),
(454, NULL, 'Renault', 'Megane', 2023, '1.3 TCe', 'Automatic', '2026-04-25 07:56:27'),
(455, NULL, 'Renault', 'Megane', 2024, 'E-Tech', 'Automatic', '2026-04-25 07:56:27'),
(456, NULL, 'Renault', 'Clio', 2005, '1.2', 'Manual', '2026-04-25 07:56:27'),
(457, NULL, 'Renault', 'Clio', 2006, '1.2', 'Manual', '2026-04-25 07:56:27'),
(458, NULL, 'Renault', 'Clio', 2007, '1.2', 'Manual', '2026-04-25 07:56:27'),
(459, NULL, 'Renault', 'Clio', 2008, '1.2', 'Manual', '2026-04-25 07:56:27'),
(460, NULL, 'Renault', 'Clio', 2009, '1.2', 'Manual', '2026-04-25 07:56:27'),
(461, NULL, 'Renault', 'Clio', 2010, '1.2', 'Manual', '2026-04-25 07:56:27'),
(462, NULL, 'Renault', 'Clio', 2011, '1.2', 'Manual', '2026-04-25 07:56:27'),
(463, NULL, 'Renault', 'Clio', 2012, '0.9 TCe', 'Manual', '2026-04-25 07:56:27'),
(464, NULL, 'Renault', 'Clio', 2013, '0.9 TCe', 'Manual', '2026-04-25 07:56:27'),
(465, NULL, 'Renault', 'Clio', 2014, '0.9 TCe', 'Manual', '2026-04-25 07:56:27'),
(466, NULL, 'Renault', 'Clio', 2015, '0.9 TCe', 'Manual', '2026-04-25 07:56:27'),
(467, NULL, 'Renault', 'Clio', 2016, '1.5 dCi', 'Manual', '2026-04-25 07:56:27'),
(468, NULL, 'Renault', 'Clio', 2017, '1.5 dCi', 'Manual', '2026-04-25 07:56:27'),
(469, NULL, 'Renault', 'Clio', 2018, '1.5 dCi', 'Manual', '2026-04-25 07:56:27'),
(470, NULL, 'Renault', 'Clio', 2019, '1.0 TCe', 'Manual', '2026-04-25 07:56:27'),
(471, NULL, 'Renault', 'Clio', 2020, '1.0 TCe', 'Manual', '2026-04-25 07:56:27'),
(472, NULL, 'Renault', 'Clio', 2021, '1.0 TCe', 'Automatic', '2026-04-25 07:56:27'),
(473, NULL, 'Renault', 'Clio', 2022, '1.0 TCe', 'Automatic', '2026-04-25 07:56:27'),
(474, NULL, 'Renault', 'Clio', 2023, 'E-Tech', 'Automatic', '2026-04-25 07:56:27'),
(475, NULL, 'Renault', 'Clio', 2024, 'E-Tech', 'Automatic', '2026-04-25 07:56:27'),
(476, NULL, 'Peugeot', '308', 2007, '1.6 HDi', 'Manual', '2026-04-25 07:56:27'),
(477, NULL, 'Peugeot', '308', 2008, '1.6 HDi', 'Manual', '2026-04-25 07:56:27'),
(478, NULL, 'Peugeot', '308', 2009, '1.6 HDi', 'Manual', '2026-04-25 07:56:27'),
(479, NULL, 'Peugeot', '308', 2010, '1.6 HDi', 'Manual', '2026-04-25 07:56:27'),
(480, NULL, 'Peugeot', '308', 2011, '1.6 HDi', 'Manual', '2026-04-25 07:56:27'),
(481, NULL, 'Peugeot', '308', 2012, '1.6 HDi', 'Manual', '2026-04-25 07:56:27'),
(482, NULL, 'Peugeot', '308', 2013, '1.6 HDi', 'Manual', '2026-04-25 07:56:27'),
(483, NULL, 'Peugeot', '308', 2014, '1.6 HDi', 'Manual', '2026-04-25 07:56:27'),
(484, NULL, 'Peugeot', '308', 2015, '1.6 HDi', 'Manual', '2026-04-25 07:56:27'),
(485, NULL, 'Peugeot', '308', 2016, '1.2 PureTech', 'Automatic', '2026-04-25 07:56:27'),
(486, NULL, 'Peugeot', '308', 2017, '1.2 PureTech', 'Automatic', '2026-04-25 07:56:27'),
(487, NULL, 'Peugeot', '308', 2018, '1.2 PureTech', 'Automatic', '2026-04-25 07:56:27'),
(488, NULL, 'Peugeot', '308', 2019, '1.2 PureTech', 'Automatic', '2026-04-25 07:56:27'),
(489, NULL, 'Peugeot', '308', 2020, '1.5 HDi', 'Automatic', '2026-04-25 07:56:27'),
(490, NULL, 'Peugeot', '308', 2021, '1.5 HDi', 'Automatic', '2026-04-25 07:56:27'),
(491, NULL, 'Peugeot', '308', 2022, '1.5 HDi', 'Automatic', '2026-04-25 07:56:27'),
(492, NULL, 'Peugeot', '308', 2023, '1.2 Hybrid', 'Automatic', '2026-04-25 07:56:27'),
(493, NULL, 'Peugeot', '308', 2024, '1.2 Hybrid', 'Automatic', '2026-04-25 07:56:27'),
(494, NULL, 'Peugeot', '3008', 2009, '1.6 HDi', 'Manual', '2026-04-25 07:56:27'),
(495, NULL, 'Peugeot', '3008', 2010, '1.6 HDi', 'Manual', '2026-04-25 07:56:27'),
(496, NULL, 'Peugeot', '3008', 2011, '1.6 HDi', 'Manual', '2026-04-25 07:56:27'),
(497, NULL, 'Peugeot', '3008', 2012, '1.6 HDi', 'Manual', '2026-04-25 07:56:27'),
(498, NULL, 'Peugeot', '3008', 2013, '1.6 HDi', 'Manual', '2026-04-25 07:56:27'),
(499, NULL, 'Peugeot', '3008', 2014, '1.6 HDi', 'Manual', '2026-04-25 07:56:27'),
(500, NULL, 'Peugeot', '3008', 2015, '1.6 HDi', 'Automatic', '2026-04-25 07:56:27'),
(501, NULL, 'Peugeot', '3008', 2016, '1.6 HDi', 'Automatic', '2026-04-25 07:56:27'),
(502, NULL, 'Peugeot', '3008', 2017, '2.0 HDi', 'Automatic', '2026-04-25 07:56:27'),
(503, NULL, 'Peugeot', '3008', 2018, '1.5 HDi', 'Automatic', '2026-04-25 07:56:27'),
(504, NULL, 'Peugeot', '3008', 2019, '1.5 HDi', 'Automatic', '2026-04-25 07:56:27'),
(505, NULL, 'Peugeot', '3008', 2020, '1.5 HDi', 'Automatic', '2026-04-25 07:56:27'),
(506, NULL, 'Peugeot', '3008', 2021, '1.5 HDi', 'Automatic', '2026-04-25 07:56:27'),
(507, NULL, 'Peugeot', '3008', 2022, '1.5 HDi', 'Automatic', '2026-04-25 07:56:27'),
(508, NULL, 'Peugeot', '3008', 2023, '1.2 Hybrid', 'Automatic', '2026-04-25 07:56:27'),
(509, NULL, 'Peugeot', '3008', 2024, 'E-3008', 'Automatic', '2026-04-25 07:56:27'),
(510, NULL, 'Ford', 'Focus', 2005, '1.6', 'Manual', '2026-04-25 07:56:27'),
(511, NULL, 'Ford', 'Focus', 2006, '1.6', 'Manual', '2026-04-25 07:56:27'),
(512, NULL, 'Ford', 'Focus', 2007, '1.6', 'Manual', '2026-04-25 07:56:27'),
(513, NULL, 'Ford', 'Focus', 2008, '1.6', 'Manual', '2026-04-25 07:56:27'),
(514, NULL, 'Ford', 'Focus', 2009, '1.6 TDCi', 'Manual', '2026-04-25 07:56:27'),
(515, NULL, 'Ford', 'Focus', 2010, '1.6 TDCi', 'Manual', '2026-04-25 07:56:27'),
(516, NULL, 'Ford', 'Focus', 2011, '1.6 TDCi', 'Manual', '2026-04-25 07:56:27'),
(517, NULL, 'Ford', 'Focus', 2012, '1.0 EcoBoost', 'Manual', '2026-04-25 07:56:27'),
(518, NULL, 'Ford', 'Focus', 2013, '1.0 EcoBoost', 'Manual', '2026-04-25 07:56:27'),
(519, NULL, 'Ford', 'Focus', 2014, '1.0 EcoBoost', 'Manual', '2026-04-25 07:56:27'),
(520, NULL, 'Ford', 'Focus', 2015, '1.5 TDCi', 'Manual', '2026-04-25 07:56:27'),
(521, NULL, 'Ford', 'Focus', 2016, '1.5 TDCi', 'Manual', '2026-04-25 07:56:27'),
(522, NULL, 'Ford', 'Focus', 2017, '1.5 EcoBoost', 'Automatic', '2026-04-25 07:56:27'),
(523, NULL, 'Ford', 'Focus', 2018, '1.5 EcoBoost', 'Automatic', '2026-04-25 07:56:27'),
(524, NULL, 'Ford', 'Focus', 2019, '1.5 EcoBlue', 'Automatic', '2026-04-25 07:56:27'),
(525, NULL, 'Ford', 'Focus', 2020, '1.5 EcoBlue', 'Automatic', '2026-04-25 07:56:27'),
(526, NULL, 'Ford', 'Focus', 2021, '1.0 EcoBoost', 'Automatic', '2026-04-25 07:56:27'),
(527, NULL, 'Ford', 'Focus', 2022, '1.0 EcoBoost', 'Automatic', '2026-04-25 07:56:27'),
(528, NULL, 'Ford', 'Focus', 2023, '1.0 EcoBoost', 'Automatic', '2026-04-25 07:56:27'),
(529, NULL, 'Ford', 'Focus', 2024, '1.0 EcoBoost', 'Automatic', '2026-04-25 07:56:27'),
(530, NULL, 'Ford', 'Kuga', 2008, '2.0 TDCi', 'Manual', '2026-04-25 07:56:27'),
(531, NULL, 'Ford', 'Kuga', 2009, '2.0 TDCi', 'Manual', '2026-04-25 07:56:27'),
(532, NULL, 'Ford', 'Kuga', 2010, '2.0 TDCi', 'Manual', '2026-04-25 07:56:27'),
(533, NULL, 'Ford', 'Kuga', 2011, '2.0 TDCi', 'Manual', '2026-04-25 07:56:27'),
(534, NULL, 'Ford', 'Kuga', 2012, '2.0 TDCi', 'PowerShift', '2026-04-25 07:56:27'),
(535, NULL, 'Ford', 'Kuga', 2013, '2.0 TDCi', 'PowerShift', '2026-04-25 07:56:27'),
(536, NULL, 'Ford', 'Kuga', 2014, '2.0 TDCi', 'PowerShift', '2026-04-25 07:56:27'),
(537, NULL, 'Ford', 'Kuga', 2015, '2.0 TDCi', 'PowerShift', '2026-04-25 07:56:27'),
(538, NULL, 'Ford', 'Kuga', 2016, '1.5 EcoBoost', 'Automatic', '2026-04-25 07:56:27'),
(539, NULL, 'Ford', 'Kuga', 2017, '1.5 EcoBoost', 'Automatic', '2026-04-25 07:56:27'),
(540, NULL, 'Ford', 'Kuga', 2018, '1.5 EcoBlue', 'Automatic', '2026-04-25 07:56:27'),
(541, NULL, 'Ford', 'Kuga', 2019, '1.5 EcoBlue', 'Automatic', '2026-04-25 07:56:27'),
(542, NULL, 'Ford', 'Kuga', 2020, '2.5 PHEV', 'Automatic', '2026-04-25 07:56:27'),
(543, NULL, 'Ford', 'Kuga', 2021, '2.5 PHEV', 'Automatic', '2026-04-25 07:56:27'),
(544, NULL, 'Ford', 'Kuga', 2022, '2.5 PHEV', 'Automatic', '2026-04-25 07:56:27'),
(545, NULL, 'Ford', 'Kuga', 2023, '2.5 PHEV', 'Automatic', '2026-04-25 07:56:27'),
(546, NULL, 'Ford', 'Kuga', 2024, '2.5 PHEV', 'Automatic', '2026-04-25 07:56:27');

-- --------------------------------------------------------

--
-- Структура таблицы `configurations`
--

CREATE TABLE `configurations` (
  `id` int(11) NOT NULL,
  `car_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `country` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Дамп данных таблицы `configurations`
--

INSERT INTO `configurations` (`id`, `car_id`, `name`, `country`) VALUES
(1, 1, 'Reference', 'Spain'),
(2, 1, 'Style', 'Spain'),
(3, 1, 'FR', 'Spain'),
(4, 1, 'Cupra', 'Spain'),
(5, 1, 'Xcellence', 'Spain'),
(6, 2, 'Standard', 'Германия'),
(7, 3, 'Standard', 'Германия'),
(8, 4, 'Standard', 'Германия'),
(9, 5, 'Standard', 'Германия'),
(10, 6, 'Standard', 'Германия'),
(11, 7, 'Standard', 'Германия'),
(12, 8, 'Standard', 'Германия'),
(13, 9, 'Standard', 'Германия'),
(14, 10, 'Standard', 'Германия'),
(15, 11, 'Standard', 'Германия'),
(16, 12, 'Standard', 'Германия'),
(17, 13, 'Standard', 'Германия'),
(18, 14, 'Standard', 'Германия'),
(19, 15, 'Standard', 'Германия'),
(20, 16, 'Standard', 'Германия'),
(21, 17, 'Standard', 'Германия'),
(22, 18, 'Standard', 'Германия'),
(23, 19, 'Standard', 'Германия'),
(24, 20, 'Standard', 'Германия'),
(25, 21, 'Standard', 'Германия'),
(26, 22, 'Standard', 'Германия'),
(27, 23, 'Standard', 'Германия'),
(28, 24, 'Standard', 'Германия'),
(29, 25, 'Standard', 'Германия'),
(30, 26, 'Standard', 'Германия'),
(31, 27, 'Standard', 'Германия'),
(32, 28, 'Standard', 'Германия'),
(33, 29, 'Standard', 'Германия'),
(34, 30, 'Standard', 'Германия'),
(35, 31, 'Standard', 'Германия'),
(36, 32, 'Standard', 'Германия'),
(37, 33, 'Standard', 'Германия'),
(38, 34, 'Standard', 'Германия'),
(39, 35, 'Standard', 'Германия'),
(40, 36, 'Standard', 'Германия'),
(41, 37, 'Standard', 'Германия'),
(42, 38, 'Standard', 'Германия'),
(43, 39, 'Standard', 'Германия'),
(44, 40, 'Standard', 'Германия'),
(45, 41, 'Standard', 'Германия'),
(46, 42, 'Standard', 'Германия'),
(47, 43, 'Standard', 'Германия'),
(48, 44, 'Standard', 'Чехия'),
(49, 45, 'Standard', 'Чехия'),
(50, 46, 'Standard', 'Чехия'),
(51, 47, 'Standard', 'Чехия'),
(52, 48, 'Standard', 'Чехия'),
(53, 49, 'Standard', 'Чехия'),
(54, 1, 'Standard', 'Испания'),
(55, 50, 'Standard', 'Испания'),
(56, 51, 'Standard', 'Испания'),
(57, 52, 'Standard', 'Испания'),
(58, 53, 'Standard', 'Испания'),
(59, 54, 'Standard', 'Испания'),
(60, 55, 'Standard', 'Испания'),
(61, 56, 'Standard', 'Франция'),
(62, 57, 'Standard', 'Франция'),
(63, 58, 'Standard', 'Франция'),
(64, 59, 'Standard', 'Франция'),
(65, 60, 'Standard', 'Франция'),
(66, 61, 'Standard', 'Франция'),
(67, 62, 'Standard', 'Франция'),
(68, 63, 'Standard', 'Франция'),
(69, 64, 'Standard', 'Франция'),
(70, 65, 'Standard', 'Франция'),
(71, 66, 'Standard', 'Франция'),
(133, 67, 'Standard', 'Германия'),
(134, 68, 'Standard', 'Германия'),
(135, 69, 'Standard', 'Германия'),
(136, 70, 'Standard', 'Германия'),
(137, 71, 'Standard', 'Германия'),
(138, 72, 'Standard', 'Германия'),
(139, 73, 'Standard', 'Германия'),
(140, 74, 'Standard', 'Германия'),
(141, 75, 'Standard', 'Германия'),
(142, 76, 'Standard', 'Германия'),
(143, 77, 'Standard', 'Германия'),
(144, 78, 'Standard', 'Германия'),
(145, 79, 'Standard', 'Германия'),
(146, 80, 'Standard', 'Германия'),
(147, 81, 'Standard', 'Германия'),
(148, 82, 'Standard', 'Германия'),
(149, 83, 'Standard', 'Германия'),
(150, 84, 'Standard', 'Германия'),
(151, 85, 'Standard', 'Германия'),
(152, 86, 'Standard', 'Германия'),
(153, 87, 'Standard', 'Германия'),
(154, 88, 'Standard', 'Германия'),
(155, 89, 'Standard', 'Германия'),
(156, 90, 'Standard', 'Германия'),
(157, 91, 'Standard', 'Германия'),
(158, 92, 'Standard', 'Германия'),
(159, 93, 'Standard', 'Германия'),
(160, 94, 'Standard', 'Германия'),
(161, 95, 'Standard', 'Германия'),
(162, 96, 'Standard', 'Германия'),
(163, 97, 'Standard', 'Германия'),
(164, 98, 'Standard', 'Германия'),
(165, 99, 'Standard', 'Германия'),
(166, 100, 'Standard', 'Германия'),
(167, 101, 'Standard', 'Германия'),
(168, 102, 'Standard', 'Германия'),
(169, 103, 'Standard', 'Германия'),
(170, 104, 'Standard', 'Германия'),
(171, 105, 'Standard', 'Германия'),
(172, 106, 'Standard', 'Германия'),
(173, 107, 'Standard', 'Германия'),
(174, 108, 'Standard', 'Германия'),
(175, 109, 'Standard', 'Германия'),
(176, 110, 'Standard', 'Германия'),
(177, 111, 'Standard', 'Германия'),
(178, 112, 'Standard', 'Германия'),
(179, 113, 'Standard', 'Германия'),
(180, 114, 'Standard', 'Германия'),
(181, 115, 'Standard', 'Германия'),
(182, 116, 'Standard', 'Германия'),
(183, 117, 'Standard', 'Германия'),
(184, 118, 'Standard', 'Германия'),
(185, 119, 'Standard', 'Германия'),
(186, 120, 'Standard', 'Германия'),
(187, 121, 'Standard', 'Германия'),
(188, 122, 'Standard', 'Германия'),
(189, 123, 'Standard', 'Германия'),
(190, 124, 'Standard', 'Германия'),
(191, 125, 'Standard', 'Германия'),
(192, 126, 'Standard', 'Германия'),
(193, 127, 'Standard', 'Германия'),
(194, 128, 'Standard', 'Германия'),
(195, 129, 'Standard', 'Германия'),
(196, 130, 'Standard', 'Германия'),
(197, 131, 'Standard', 'Германия'),
(198, 132, 'Standard', 'Германия'),
(199, 133, 'Standard', 'Германия'),
(200, 134, 'Standard', 'Германия'),
(201, 135, 'Standard', 'Германия'),
(202, 136, 'Standard', 'Германия'),
(203, 137, 'Standard', 'Германия'),
(204, 138, 'Standard', 'Германия'),
(205, 139, 'Standard', 'Германия'),
(206, 140, 'Standard', 'Германия'),
(207, 141, 'Standard', 'Германия'),
(208, 142, 'Standard', 'Германия'),
(209, 143, 'Standard', 'Германия'),
(210, 144, 'Standard', 'Германия'),
(211, 145, 'Standard', 'Германия'),
(212, 146, 'Standard', 'Германия'),
(213, 147, 'Standard', 'Германия'),
(214, 148, 'Standard', 'Германия'),
(215, 149, 'Standard', 'Германия'),
(216, 150, 'Standard', 'Германия'),
(217, 151, 'Standard', 'Германия'),
(218, 152, 'Standard', 'Германия'),
(219, 153, 'Standard', 'Германия'),
(220, 154, 'Standard', 'Германия'),
(221, 155, 'Standard', 'Германия'),
(222, 156, 'Standard', 'Германия'),
(223, 157, 'Standard', 'Германия'),
(224, 158, 'Standard', 'Германия'),
(225, 159, 'Standard', 'Германия'),
(226, 160, 'Standard', 'Германия'),
(227, 161, 'Standard', 'Германия'),
(228, 162, 'Standard', 'Германия'),
(229, 163, 'Standard', 'Германия'),
(230, 164, 'Standard', 'Германия'),
(231, 165, 'Standard', 'Германия'),
(232, 166, 'Standard', 'Германия'),
(233, 167, 'Standard', 'Германия'),
(234, 168, 'Standard', 'Германия'),
(235, 169, 'Standard', 'Германия'),
(236, 170, 'Standard', 'Германия'),
(237, 171, 'Standard', 'Германия'),
(238, 172, 'Standard', 'Германия'),
(239, 173, 'Standard', 'Германия'),
(240, 174, 'Standard', 'Германия'),
(241, 175, 'Standard', 'Германия'),
(242, 176, 'Standard', 'Германия'),
(243, 177, 'Standard', 'Германия'),
(244, 178, 'Standard', 'Германия'),
(245, 179, 'Standard', 'Германия'),
(246, 180, 'Standard', 'Германия'),
(247, 181, 'Standard', 'Германия'),
(248, 182, 'Standard', 'Германия'),
(249, 183, 'Standard', 'Германия'),
(250, 184, 'Standard', 'Германия'),
(251, 185, 'Standard', 'Германия'),
(252, 186, 'Standard', 'Германия'),
(253, 187, 'Standard', 'Германия'),
(254, 188, 'Standard', 'Германия'),
(255, 189, 'Standard', 'Германия'),
(256, 190, 'Standard', 'Германия'),
(257, 191, 'Standard', 'Германия'),
(258, 192, 'Standard', 'Германия'),
(259, 193, 'Standard', 'Германия'),
(260, 194, 'Standard', 'Германия'),
(261, 195, 'Standard', 'Германия'),
(262, 196, 'Standard', 'Германия'),
(263, 197, 'Standard', 'Германия'),
(264, 198, 'Standard', 'Германия'),
(265, 199, 'Standard', 'Германия'),
(266, 200, 'Standard', 'Германия'),
(267, 201, 'Standard', 'Германия'),
(268, 202, 'Standard', 'Германия'),
(269, 203, 'Standard', 'Германия'),
(270, 204, 'Standard', 'Германия'),
(271, 205, 'Standard', 'Германия'),
(272, 206, 'Standard', 'Германия'),
(273, 207, 'Standard', 'Германия'),
(274, 208, 'Standard', 'Германия'),
(275, 209, 'Standard', 'Германия'),
(276, 210, 'Standard', 'Германия'),
(277, 211, 'Standard', 'Германия'),
(278, 212, 'Standard', 'Германия'),
(279, 213, 'Standard', 'Германия'),
(280, 214, 'Standard', 'Германия'),
(281, 215, 'Standard', 'Германия'),
(282, 216, 'Standard', 'Германия'),
(283, 217, 'Standard', 'Германия'),
(284, 218, 'Standard', 'Германия'),
(285, 219, 'Standard', 'Германия'),
(286, 220, 'Standard', 'Германия'),
(287, 221, 'Standard', 'Германия'),
(288, 222, 'Standard', 'Германия'),
(289, 223, 'Standard', 'Германия'),
(290, 224, 'Standard', 'Германия'),
(291, 225, 'Standard', 'Германия'),
(292, 226, 'Standard', 'Германия'),
(293, 227, 'Standard', 'Германия'),
(294, 228, 'Standard', 'Германия'),
(295, 229, 'Standard', 'Германия'),
(296, 230, 'Standard', 'Германия'),
(297, 231, 'Standard', 'Германия'),
(298, 232, 'Standard', 'Германия'),
(299, 233, 'Standard', 'Германия'),
(300, 234, 'Standard', 'Германия'),
(301, 235, 'Standard', 'Германия'),
(302, 236, 'Standard', 'Германия'),
(303, 237, 'Standard', 'Германия'),
(304, 238, 'Standard', 'Германия'),
(305, 239, 'Standard', 'Германия'),
(306, 240, 'Standard', 'Германия'),
(307, 241, 'Standard', 'Германия'),
(308, 242, 'Standard', 'Германия'),
(309, 243, 'Standard', 'Германия'),
(310, 244, 'Standard', 'Германия'),
(311, 245, 'Standard', 'Германия'),
(312, 246, 'Standard', 'Германия'),
(313, 247, 'Standard', 'Германия'),
(314, 248, 'Standard', 'Германия'),
(315, 249, 'Standard', 'Германия'),
(316, 250, 'Standard', 'Германия'),
(317, 251, 'Standard', 'Германия'),
(318, 252, 'Standard', 'Германия'),
(319, 253, 'Standard', 'Германия'),
(320, 254, 'Standard', 'Германия'),
(321, 255, 'Standard', 'Германия'),
(322, 256, 'Standard', 'Германия'),
(323, 257, 'Standard', 'Германия'),
(324, 258, 'Standard', 'Германия'),
(325, 259, 'Standard', 'Германия'),
(326, 260, 'Standard', 'Германия'),
(327, 261, 'Standard', 'Германия'),
(328, 262, 'Standard', 'Германия'),
(329, 263, 'Standard', 'Германия'),
(330, 264, 'Standard', 'Германия'),
(331, 265, 'Standard', 'Германия'),
(332, 266, 'Standard', 'Германия'),
(333, 267, 'Standard', 'Германия'),
(334, 268, 'Standard', 'Германия'),
(335, 269, 'Standard', 'Германия'),
(336, 270, 'Standard', 'Германия'),
(337, 271, 'Standard', 'Германия'),
(338, 272, 'Standard', 'Германия'),
(339, 273, 'Standard', 'Германия'),
(340, 274, 'Standard', 'Германия'),
(341, 275, 'Standard', 'Германия'),
(342, 276, 'Standard', 'Германия'),
(343, 277, 'Standard', 'Германия'),
(344, 278, 'Standard', 'Германия'),
(345, 279, 'Standard', 'Германия'),
(346, 280, 'Standard', 'Германия'),
(347, 281, 'Standard', 'Германия'),
(348, 282, 'Standard', 'Германия'),
(349, 283, 'Standard', 'Германия'),
(350, 284, 'Standard', 'Германия'),
(351, 285, 'Standard', 'Германия'),
(352, 286, 'Standard', 'Германия'),
(353, 287, 'Standard', 'Германия'),
(354, 288, 'Standard', 'Германия'),
(355, 289, 'Standard', 'Германия'),
(356, 290, 'Standard', 'Германия'),
(357, 291, 'Standard', 'Германия'),
(358, 292, 'Standard', 'Германия'),
(359, 293, 'Standard', 'Германия'),
(360, 294, 'Standard', 'Германия'),
(361, 295, 'Standard', 'Германия'),
(362, 296, 'Standard', 'Германия'),
(363, 297, 'Standard', 'Германия'),
(364, 298, 'Standard', 'Германия'),
(365, 299, 'Standard', 'Германия'),
(366, 300, 'Standard', 'Германия'),
(367, 301, 'Standard', 'Германия'),
(368, 302, 'Standard', 'Германия'),
(369, 303, 'Standard', 'Германия'),
(370, 304, 'Standard', 'Германия'),
(371, 305, 'Standard', 'Германия'),
(372, 306, 'Standard', 'Германия'),
(373, 307, 'Standard', 'Германия'),
(374, 308, 'Standard', 'Германия'),
(375, 309, 'Standard', 'Германия'),
(376, 310, 'Standard', 'Германия'),
(377, 311, 'Standard', 'Германия'),
(378, 312, 'Standard', 'Германия'),
(379, 313, 'Standard', 'Германия'),
(380, 314, 'Standard', 'Германия'),
(381, 315, 'Standard', 'Германия'),
(382, 316, 'Standard', 'Германия'),
(383, 317, 'Standard', 'Германия'),
(384, 318, 'Standard', 'Германия'),
(385, 319, 'Standard', 'Германия'),
(386, 320, 'Standard', 'Германия'),
(387, 321, 'Standard', 'Германия'),
(388, 322, 'Standard', 'Германия'),
(389, 323, 'Standard', 'Германия'),
(390, 324, 'Standard', 'Германия'),
(391, 325, 'Standard', 'Германия'),
(392, 326, 'Standard', 'Германия'),
(393, 327, 'Standard', 'Германия'),
(394, 328, 'Standard', 'Германия'),
(395, 329, 'Standard', 'Германия'),
(396, 330, 'Standard', 'Германия'),
(397, 331, 'Standard', 'Германия'),
(398, 332, 'Standard', 'Германия'),
(399, 333, 'Standard', 'Германия'),
(400, 334, 'Standard', 'Германия'),
(401, 335, 'Standard', 'Германия'),
(402, 336, 'Standard', 'Германия'),
(403, 337, 'Standard', 'Германия'),
(404, 338, 'Standard', 'Германия'),
(405, 339, 'Standard', 'Германия'),
(406, 340, 'Standard', 'Германия'),
(407, 341, 'Standard', 'Германия'),
(408, 342, 'Standard', 'Чехия'),
(409, 343, 'Standard', 'Чехия'),
(410, 344, 'Standard', 'Чехия'),
(411, 345, 'Standard', 'Чехия'),
(412, 346, 'Standard', 'Чехия'),
(413, 347, 'Standard', 'Чехия'),
(414, 348, 'Standard', 'Чехия'),
(415, 349, 'Standard', 'Чехия'),
(416, 350, 'Standard', 'Чехия'),
(417, 351, 'Standard', 'Чехия'),
(418, 352, 'Standard', 'Чехия'),
(419, 353, 'Standard', 'Чехия'),
(420, 354, 'Standard', 'Чехия'),
(421, 355, 'Standard', 'Чехия'),
(422, 356, 'Standard', 'Чехия'),
(423, 357, 'Standard', 'Чехия'),
(424, 358, 'Standard', 'Чехия'),
(425, 359, 'Standard', 'Чехия'),
(426, 360, 'Standard', 'Чехия'),
(427, 361, 'Standard', 'Чехия'),
(428, 362, 'Standard', 'Чехия'),
(429, 363, 'Standard', 'Чехия'),
(430, 364, 'Standard', 'Чехия'),
(431, 365, 'Standard', 'Чехия'),
(432, 366, 'Standard', 'Чехия'),
(433, 367, 'Standard', 'Чехия'),
(434, 368, 'Standard', 'Чехия'),
(435, 369, 'Standard', 'Чехия'),
(436, 370, 'Standard', 'Чехия'),
(437, 371, 'Standard', 'Чехия'),
(438, 372, 'Standard', 'Чехия'),
(439, 373, 'Standard', 'Чехия'),
(440, 374, 'Standard', 'Чехия'),
(441, 375, 'Standard', 'Чехия'),
(442, 376, 'Standard', 'Чехия'),
(443, 377, 'Standard', 'Чехия'),
(444, 378, 'Standard', 'Чехия'),
(445, 379, 'Standard', 'Испания'),
(446, 380, 'Standard', 'Испания'),
(447, 381, 'Standard', 'Испания'),
(448, 382, 'Standard', 'Испания'),
(449, 383, 'Standard', 'Испания'),
(450, 384, 'Standard', 'Испания'),
(451, 385, 'Standard', 'Испания'),
(452, 386, 'Standard', 'Испания'),
(453, 387, 'Standard', 'Испания'),
(454, 388, 'Standard', 'Испания'),
(455, 389, 'Standard', 'Испания'),
(456, 390, 'Standard', 'Испания'),
(457, 391, 'Standard', 'Испания'),
(458, 392, 'Standard', 'Испания'),
(459, 393, 'Standard', 'Испания'),
(460, 394, 'Standard', 'Испания'),
(461, 395, 'Standard', 'Испания'),
(462, 396, 'Standard', 'Испания'),
(463, 397, 'Standard', 'Испания'),
(464, 398, 'Standard', 'Испания'),
(465, 399, 'Standard', 'Испания'),
(466, 400, 'Standard', 'Испания'),
(467, 401, 'Standard', 'Испания'),
(468, 402, 'Standard', 'Испания'),
(469, 403, 'Standard', 'Испания'),
(470, 404, 'Standard', 'Испания'),
(471, 405, 'Standard', 'Испания'),
(472, 406, 'Standard', 'Испания'),
(473, 407, 'Standard', 'Испания'),
(474, 408, 'Standard', 'Испания'),
(475, 409, 'Standard', 'Испания'),
(476, 410, 'Standard', 'Испания'),
(477, 411, 'Standard', 'Испания'),
(478, 412, 'Standard', 'Испания'),
(479, 413, 'Standard', 'Испания'),
(480, 414, 'Standard', 'Испания'),
(481, 415, 'Standard', 'Испания'),
(482, 416, 'Standard', 'Испания'),
(483, 417, 'Standard', 'Испания'),
(484, 418, 'Standard', 'Испания'),
(485, 419, 'Standard', 'Испания'),
(486, 420, 'Standard', 'Испания'),
(487, 421, 'Standard', 'Испания'),
(488, 422, 'Standard', 'Испания'),
(489, 423, 'Standard', 'Испания'),
(490, 424, 'Standard', 'Испания'),
(491, 425, 'Standard', 'Испания'),
(492, 426, 'Standard', 'Испания'),
(493, 427, 'Standard', 'Испания'),
(494, 428, 'Standard', 'Испания'),
(495, 429, 'Standard', 'Испания'),
(496, 430, 'Standard', 'Испания'),
(497, 431, 'Standard', 'Испания'),
(498, 432, 'Standard', 'Испания'),
(499, 433, 'Standard', 'Испания'),
(500, 434, 'Standard', 'Испания'),
(501, 435, 'Standard', 'Испания'),
(502, 436, 'Standard', 'Франция'),
(503, 437, 'Standard', 'Франция'),
(504, 438, 'Standard', 'Франция'),
(505, 439, 'Standard', 'Франция'),
(506, 440, 'Standard', 'Франция'),
(507, 441, 'Standard', 'Франция'),
(508, 442, 'Standard', 'Франция'),
(509, 443, 'Standard', 'Франция'),
(510, 444, 'Standard', 'Франция'),
(511, 445, 'Standard', 'Франция'),
(512, 446, 'Standard', 'Франция'),
(513, 447, 'Standard', 'Франция'),
(514, 448, 'Standard', 'Франция'),
(515, 449, 'Standard', 'Франция'),
(516, 450, 'Standard', 'Франция'),
(517, 451, 'Standard', 'Франция'),
(518, 452, 'Standard', 'Франция'),
(519, 453, 'Standard', 'Франция'),
(520, 454, 'Standard', 'Франция'),
(521, 455, 'Standard', 'Франция'),
(522, 456, 'Standard', 'Франция'),
(523, 457, 'Standard', 'Франция'),
(524, 458, 'Standard', 'Франция'),
(525, 459, 'Standard', 'Франция'),
(526, 460, 'Standard', 'Франция'),
(527, 461, 'Standard', 'Франция'),
(528, 462, 'Standard', 'Франция'),
(529, 463, 'Standard', 'Франция'),
(530, 464, 'Standard', 'Франция'),
(531, 465, 'Standard', 'Франция'),
(532, 466, 'Standard', 'Франция'),
(533, 467, 'Standard', 'Франция'),
(534, 468, 'Standard', 'Франция'),
(535, 469, 'Standard', 'Франция'),
(536, 470, 'Standard', 'Франция'),
(537, 471, 'Standard', 'Франция'),
(538, 472, 'Standard', 'Франция'),
(539, 473, 'Standard', 'Франция'),
(540, 474, 'Standard', 'Франция'),
(541, 475, 'Standard', 'Франция'),
(542, 476, 'Standard', 'Франция'),
(543, 477, 'Standard', 'Франция'),
(544, 478, 'Standard', 'Франция'),
(545, 479, 'Standard', 'Франция'),
(546, 480, 'Standard', 'Франция'),
(547, 481, 'Standard', 'Франция'),
(548, 482, 'Standard', 'Франция'),
(549, 483, 'Standard', 'Франция'),
(550, 484, 'Standard', 'Франция'),
(551, 485, 'Standard', 'Франция'),
(552, 486, 'Standard', 'Франция'),
(553, 487, 'Standard', 'Франция'),
(554, 488, 'Standard', 'Франция'),
(555, 489, 'Standard', 'Франция'),
(556, 490, 'Standard', 'Франция'),
(557, 491, 'Standard', 'Франция'),
(558, 492, 'Standard', 'Франция'),
(559, 493, 'Standard', 'Франция'),
(560, 494, 'Standard', 'Франция'),
(561, 495, 'Standard', 'Франция'),
(562, 496, 'Standard', 'Франция'),
(563, 497, 'Standard', 'Франция'),
(564, 498, 'Standard', 'Франция'),
(565, 499, 'Standard', 'Франция'),
(566, 500, 'Standard', 'Франция'),
(567, 501, 'Standard', 'Франция'),
(568, 502, 'Standard', 'Франция'),
(569, 503, 'Standard', 'Франция'),
(570, 504, 'Standard', 'Франция'),
(571, 505, 'Standard', 'Франция'),
(572, 506, 'Standard', 'Франция'),
(573, 507, 'Standard', 'Франция'),
(574, 508, 'Standard', 'Франция'),
(575, 509, 'Standard', 'Франция'),
(576, 510, 'Standard', 'Германия'),
(577, 511, 'Standard', 'Германия'),
(578, 512, 'Standard', 'Германия'),
(579, 513, 'Standard', 'Германия'),
(580, 514, 'Standard', 'Германия'),
(581, 515, 'Standard', 'Германия'),
(582, 516, 'Standard', 'Германия'),
(583, 517, 'Standard', 'Германия'),
(584, 518, 'Standard', 'Германия'),
(585, 519, 'Standard', 'Германия'),
(586, 520, 'Standard', 'Германия'),
(587, 521, 'Standard', 'Германия'),
(588, 522, 'Standard', 'Германия'),
(589, 523, 'Standard', 'Германия'),
(590, 524, 'Standard', 'Германия'),
(591, 525, 'Standard', 'Германия'),
(592, 526, 'Standard', 'Германия'),
(593, 527, 'Standard', 'Германия'),
(594, 528, 'Standard', 'Германия'),
(595, 529, 'Standard', 'Германия'),
(596, 530, 'Standard', 'Германия'),
(597, 531, 'Standard', 'Германия'),
(598, 532, 'Standard', 'Германия'),
(599, 533, 'Standard', 'Германия'),
(600, 534, 'Standard', 'Германия'),
(601, 535, 'Standard', 'Германия'),
(602, 536, 'Standard', 'Германия'),
(603, 537, 'Standard', 'Германия'),
(604, 538, 'Standard', 'Германия'),
(605, 539, 'Standard', 'Германия'),
(606, 540, 'Standard', 'Германия'),
(607, 541, 'Standard', 'Германия'),
(608, 542, 'Standard', 'Германия'),
(609, 543, 'Standard', 'Германия'),
(610, 544, 'Standard', 'Германия'),
(611, 545, 'Standard', 'Германия'),
(612, 546, 'Standard', 'Германия');

-- --------------------------------------------------------

--
-- Структура таблицы `favorites`
--

CREATE TABLE `favorites` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `offer_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Дамп данных таблицы `favorites`
--

INSERT INTO `favorites` (`id`, `user_id`, `offer_id`, `created_at`) VALUES
(1, 3, 5, '2026-04-27 09:30:35'),
(2, 4, 5, '2026-05-04 23:04:59'),
(3, 4, 6, '2026-05-04 23:11:20');

-- --------------------------------------------------------

--
-- Структура таблицы `messages`
--

CREATE TABLE `messages` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `sender_id` int(11) NOT NULL,
  `receiver_id` int(11) NOT NULL,
  `message` text NOT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Дамп данных таблицы `messages`
--

INSERT INTO `messages` (`id`, `order_id`, `sender_id`, `receiver_id`, `message`, `is_read`, `created_at`) VALUES
(1, 1, 3, 4, 'привет', 1, '2026-04-27 09:10:51'),
(2, 1, 4, 3, 'хуй', 1, '2026-04-27 09:11:05'),
(3, 3, 4, 3, 'ХУУУУУУУУЙ', 1, '2026-04-27 10:46:47'),
(4, 3, 3, 4, 'куйукщтпукшщтпкушщ', 1, '2026-04-27 10:47:06'),
(5, 4, 4, 3, 'Новый заказ', 1, '2026-05-04 23:07:08'),
(6, 4, 3, 4, 'Ок', 1, '2026-05-04 23:07:37'),
(7, 5, 4, 3, 'Заказ', 1, '2026-05-04 23:12:16'),
(8, 5, 3, 4, 'Ок', 1, '2026-05-04 23:12:32'),
(9, 2, 3, 3, 'о', 1, '2026-05-16 07:16:34');

-- --------------------------------------------------------

--
-- Структура таблицы `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `buyer_id` int(11) NOT NULL,
  `offer_id` int(11) NOT NULL,
  `quantity` int(11) DEFAULT 1,
  `total_price` decimal(10,2) NOT NULL,
  `status` enum('pending','confirmed','shipped','delivered','cancelled') DEFAULT 'pending',
  `delivery_address` text DEFAULT NULL,
  `buyer_phone` varchar(20) DEFAULT NULL,
  `buyer_comment` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Дамп данных таблицы `orders`
--

INSERT INTO `orders` (`id`, `buyer_id`, `offer_id`, `quantity`, `total_price`, `status`, `delivery_address`, `buyer_phone`, `buyer_comment`, `created_at`, `updated_at`) VALUES
(1, 4, 5, 1, 1500.00, 'delivered', 'Красногорск ', '89939287660', NULL, '2026-04-27 08:35:11', '2026-04-27 08:35:28'),
(2, 3, 5, 1, 1500.00, 'delivered', '422', '422', '4', '2026-04-27 09:30:45', '2026-04-27 09:36:37'),
(3, 4, 6, 1, 20000.00, 'delivered', 'fsfdasfda', '9939287660', 'sfdafdsa', '2026-04-27 10:46:29', '2026-04-27 10:49:10'),
(4, 4, 5, 1, 1500.00, 'pending', 'fsdfs', '89939287660', NULL, '2026-05-04 23:05:12', '2026-05-04 23:05:12'),
(5, 4, 6, 1, 20000.00, 'confirmed', 'fsafsd', '89939287660', NULL, '2026-05-04 23:11:31', '2026-05-04 23:12:25');

-- --------------------------------------------------------

--
-- Структура таблицы `parts`
--

CREATE TABLE `parts` (
  `id` int(11) NOT NULL,
  `oem_number` varchar(50) NOT NULL,
  `name` varchar(255) NOT NULL,
  `scheme_id` int(11) NOT NULL,
  `position_number` int(11) DEFAULT NULL,
  `position_x` int(11) DEFAULT NULL,
  `position_y` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT 1,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Дамп данных таблицы `parts`
--

INSERT INTO `parts` (`id`, `oem_number`, `name`, `scheme_id`, `position_number`, `position_x`, `position_y`, `quantity`, `description`) VALUES
(34, '6R32443242', 'Защита', 2, 26, 81, 25, 1, 'Защита'),
(35, '03F103101B', 'Блок цилиндров с поршнями и коленвалом', 2, 1, 32, 45, 1, NULL),
(36, 'N0119098', 'Крышка', 2, 2, 34, 42, 1, 'Крышка'),
(37, '03C103113', 'Заглушка блока цилиндров', 2, 3, 35, 44, 1, 'Заглушка блока цилиндров'),
(38, '036103113', 'Заглушка блока цилиндров', 2, 4, 35, 46, 1, 'Заглушка блока цилиндров'),
(39, 'N10218603', 'Крышка', 2, 5, 35, 48, 1, 'Крышка'),
(40, '03C103143', 'Центровочная втулка', 2, 6, 64, 38, 1, 'Центровочная втулка'),
(41, '03F103156A', 'Клапан обратный масляного поддона', 2, 7, 44, 30, 1, 'Клапан обратный масляного поддона'),
(42, 'N0432072', 'Цилиндрический штифт', 2, 8, 38, 33, 1, 'Цилиндрический штифт'),
(43, 'N90813202', 'Пробка слива масла', 2, 9, 55, 32, 1, 'Пробка слива масла'),
(44, '03C103157A', 'Форсунка подачи масла', 2, 10, 32, 53, 1, 'Форсунка подачи масла'),
(45, '036103171B', 'Крышка коленвала с упл.кольцом', 2, 11, 73, 69, 1, 'Крышка коленвала с упл.кольцом'),
(46, 'N90842402', 'Болт крепления', 2, 12, 79, 55, 1, 'Болт крепления'),
(47, '03F109210D', 'Корпус регуляторов фаз ГРМ', 2, 13, 21, 48, 1, 'Корпус регуляторов фаз ГРМ'),
(48, '038103085C', 'Сальник распредвала', 2, 14, 19, 45, 1, 'Сальник распредвала'),
(49, 'D176501A1', 'Герметик-прокладка', 2, 15, 37, 23, 1, 'Герметик-прокладка'),
(50, 'N10734501', 'Болт крепления', 2, 16, 24, 21, 1, 'Болт крепления'),
(51, 'N10734401', 'Болт крепления', 2, 17, 19, 22, 1, 'Болт крепления'),
(52, '03C103601BK', 'Масляный поддон', 2, 18, 60, 80, 1, 'Масляный поддон'),
(53, 'N90813202', 'Пробка слива масла', 2, 19, 62, 77, 1, 'Пробка слива масла'),
(54, '03C907660M', 'Датчик уровня масла', 2, 20, 49, 82, 1, 'Датчик уровня масла'),
(55, 'D176600A1', 'Герметик-прокладка', 2, 21, 33, 66, 1, 'Герметик-прокладка'),
(56, 'N10248003', 'Болт крепления', 2, 22, 42, 77, 1, 'Болт крепления'),
(57, '03F103464D', 'Маслоотделитель вентиляции картера', 2, 23, 67, 30, 1, 'Маслоотделитель вентиляции картера'),
(58, 'N10748001', 'Винт', 2, 24, 61, 24, 1, 'Винт'),
(59, 'N10470703', 'Болт крепления', 2, 25, 65, 26, 1, 'Болт крепления'),
(60, '03F906070GS', 'БУ бензинового двигателя', 40, 1, 37, 67, 1, 'БУ бензинового двигателя'),
(61, '6R0906507F', 'Кронштейн блока управления', 40, 2, 42, 15, 1, 'Кронштейн блока управления'),
(62, '6Q0906395A', 'Кронштейн', 40, 6, 25, 59, 1, 'Кронштейн'),
(63, 'WHT005336', 'Срывной винт', 40, 7, 57, 50, 1, 'Срывной винт'),
(64, '6R0907269', 'Защитная рама', 40, 9, 70, 33, 1, 'Защитная рама'),
(65, '6Q0907500C', 'Фиксатор', 40, 10, 76, 52, 1, 'Фиксатор'),
(66, '030907601E', 'Датчик положения распредвала (импульсов)', 44, 1, 24, 14, 1, 'Датчик положения распредвала (импульсов)'),
(67, '', 'не для этой модели', 44, 2, 35, 26, 1, 'не для этой модели'),
(68, '', 'не для этой модели', 44, 5, 36, 12, 1, 'не для этой модели'),
(69, '', 'не для этой модели', 44, 6, 80, 15, 1, 'не для этой модели'),
(70, '03C906433A', 'Датчик положения коленвала', 44, 7, 28, 38, 1, 'Датчик положения коленвала'),
(71, '030905377C', 'Датчик детонации', 44, 10, 44, 67, 1, 'Датчик детонации'),
(72, 'N01024426', 'Винт с шестигранной головкой', 44, 11, 42, 60, 1, 'Винт с шестигранной головкой'),
(73, '036919081D', 'Датчик давления масла', 45, 1, 51, 71, 1, 'Датчик давления масла'),
(74, 'N0160243', 'Пробка резьбовая (фланец системы охлаждения)', 45, 3, 37, 72, 1, 'Пробка резьбовая (фланец системы охлаждения)'),
(75, 'N0138115', 'Манжетное уплотнение', 45, 4, 37, 75, 1, 'Манжетное уплотнение'),
(76, '06A919501A', 'Датчик температуры ОЖ (корпус термостата)', 45, 7, 80, 73, 1, 'Датчик температуры ОЖ (корпус термостата)'),
(77, '03F919501B', 'Датчик температуры ОЖ (насос системы охлаждения)', 45, 8, 73, 73, 1, 'Датчик температуры ОЖ (насос системы охлаждения)'),
(78, '357121140', 'Заглушка', 45, 9, 62, 73, 1, 'Заглушка'),
(79, '032121142', 'Зажим патрубка системы охлаждения (пружинный фиксатор)', 45, 10, 61, 70, 1, 'Зажим патрубка системы охлаждения (пружинный фиксатор)'),
(80, 'N90316801', 'Уплотнительное кольцо', 45, 11, 73, 77, 1, 'Уплотнительное кольцо'),
(81, '03C907660M', 'Датчик уровня масла', 45, 16, 19, 46, 1, 'Датчик уровня масла'),
(82, 'N01508210', 'Шестигранная гайка с буртиком', 45, 17, 22, 52, 1, 'Шестигранная гайка с буртиком');

-- --------------------------------------------------------

--
-- Структура таблицы `reviews`
--

CREATE TABLE `reviews` (
  `id` int(11) NOT NULL,
  `seller_id` int(11) NOT NULL,
  `buyer_id` int(11) NOT NULL,
  `rating` int(11) NOT NULL CHECK (`rating` between 1 and 5),
  `comment` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `schemes`
--

CREATE TABLE `schemes` (
  `id` int(11) NOT NULL,
  `config_id` int(11) NOT NULL,
  `system_group_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `image_url` varchar(500) NOT NULL,
  `thumbnail_url` varchar(500) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `hotspot_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`hotspot_data`)),
  `sort_order` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Дамп данных таблицы `schemes`
--

INSERT INTO `schemes` (`id`, `config_id`, `system_group_id`, `title`, `image_url`, `thumbnail_url`, `description`, `hotspot_data`, `sort_order`) VALUES
(2, 3, 23, 'Блок цилиндров и картер', '/images/schemes/Seat/Ibiza/2015/FR/cylinder_block.png', NULL, 'Схема блока цилиндров и картера двигателя 1.2 TSI', NULL, 0),
(24, 3, 22, 'ДВС в сборе', '/images/schemes/Seat/Ibiza/2015/FR/engine_assembly.png', NULL, 'Двигатель 1.2 TSI в сборе', NULL, 0),
(25, 3, 24, 'Головка блока цилиндров', '/images/schemes/Seat/Ibiza/2015/FR/cylinder_head.png', NULL, 'ГБЦ с клапанами и распредвалом', NULL, 0),
(26, 3, 25, 'Крепление двигателя', '/images/schemes/Seat/Ibiza/2015/FR/engine_mount.png', NULL, 'Опоры и крепления силового агрегата', NULL, 0),
(27, 3, 49, 'Сцепление', '/images/schemes/Seat/Ibiza/2015/FR/clutch.png', NULL, 'Сцепление в сборе', NULL, 0),
(28, 3, 50, 'КПП механическая', '/images/schemes/Seat/Ibiza/2015/FR/gearbox.png', NULL, 'МКПП 5-ступенчатая в сборе', NULL, 0),
(29, 3, 52, 'Приводные валы', '/images/schemes/Seat/Ibiza/2015/FR/drive_shaft.png', NULL, 'Приводные валы с ШРУСами', NULL, 0),
(30, 3, 33, 'Насос помпа', '/images/schemes/Seat/Ibiza/2015/FR/water_pump.png', NULL, 'Водяной насос системы охлаждения', NULL, 0),
(31, 3, 27, 'Коллектор выпускной', '/images/schemes/Seat/Ibiza/2015/FR/exhaust_manifold.png', NULL, 'Выпускной коллектор с турбонагнетателем', NULL, 0),
(32, 3, 29, 'Катализатор', '/images/schemes/Seat/Ibiza/2015/FR/catalyst.png', NULL, 'Каталитический нейтрализатор', NULL, 0),
(33, 3, 53, 'Тормоза передние', '/images/schemes/Seat/Ibiza/2015/FR/front_brakes.png', NULL, 'Передние тормозные механизмы', NULL, 0),
(34, 3, 54, 'Тормоза задние', '/images/schemes/Seat/Ibiza/2015/FR/rear_brakes.png', NULL, 'Задние тормозные механизмы', NULL, 0),
(35, 3, 57, 'Подвеска передняя', '/images/schemes/Seat/Ibiza/2015/FR/front_suspension.png', NULL, 'Передняя подвеска в сборе', NULL, 0),
(36, 3, 58, 'Подвеска задняя', '/images/schemes/Seat/Ibiza/2015/FR/rear_suspension.png', NULL, 'Задняя подвеска в сборе', NULL, 0),
(37, 3, 61, 'Рулевая рейка', '/images/schemes/Seat/Ibiza/2015/FR/steering_rack.png', NULL, 'Рулевой механизм с тягами', NULL, 0),
(38, 3, 64, 'Стартер', '/images/schemes/Seat/Ibiza/2015/FR/starter.png', NULL, 'Стартер с втягивающим реле', NULL, 0),
(39, 3, 65, 'Генератор', '/images/schemes/Seat/Ibiza/2015/FR/alternator.png', NULL, 'Генератор с креплениями и ремнём', NULL, 0),
(40, 3, 21, 'Блок управления двигателя', '/images/schemes/Seat/Ibiza/2015/FR/engine_ecu.png', NULL, 'Блок управления двигателем и кронштейны', NULL, 0),
(42, 3, 110, 'Шатуны и коленвал', '/images/schemes/Seat/Ibiza/2015/FR/connecting_rod.png', NULL, 'Шатуны, коленвал, маховик, вкладыши', NULL, 0),
(43, 3, 21, 'Блок управления двигателя', '/images/schemes/Seat/Ibiza/2015/FR/engine_ecu.png', NULL, 'БУ двигателя с кронштейнами', NULL, 0),
(44, 3, 21, 'Датчик давления', '/images/schemes/Seat/Ibiza/2015/FR/pressure_sensor.png', NULL, 'Датчики давления масла и распредвала', NULL, 0),
(45, 3, 21, 'Датчик уровня масла', '/images/schemes/Seat/Ibiza/2015/FR/oil_level_sensor.png', NULL, 'Датчик уровня и давления масла', NULL, 0),
(46, 3, 109, 'Крышка блока ДВС', '/images/schemes/Seat/Ibiza/2015/FR/block_cover.png', NULL, 'Крышка блока цилиндров', NULL, 0),
(48, 3, 111, 'Поршни и кольца', '/images/schemes/Seat/Ibiza/2015/FR/piston.png', NULL, 'Поршни, кольца, пальцы', NULL, 0),
(49, 3, 112, 'Поддон масляный картер', '/images/schemes/Seat/Ibiza/2015/FR/oil_pan.png', NULL, 'Масляный поддон и пробка', NULL, 0),
(50, 3, 24, 'Крышка ГБЦ', '/images/schemes/Seat/Ibiza/2015/FR/cylinder_head_cover.png', NULL, 'Клапанная крышка', NULL, 0),
(51, 3, 24, 'Система коромысел рокеров ГРМ', '/images/schemes/Seat/Ibiza/2015/FR/rocker_system.png', NULL, 'Распредвал, клапаны, коромысла', NULL, 0),
(52, 3, 24, 'Накладка декоративная ДВС', '/images/schemes/Seat/Ibiza/2015/FR/engine_cover.png', NULL, 'Декоративная накладка двигателя', NULL, 0),
(53, 3, 25, 'Кронштейн подушки ДВС', '/images/schemes/Seat/Ibiza/2015/FR/engine_mount_bracket.png', NULL, 'Кронштейны опор двигателя', NULL, 0),
(54, 3, 25, 'Элементы крепления', '/images/schemes/Seat/Ibiza/2015/FR/mount_elements.png', NULL, 'Болты и детали крепления', NULL, 0),
(55, 3, 101, 'Прокладка крышки ГБЦ', '/images/schemes/Seat/Ibiza/2015/FR/head_cover_gasket.png', NULL, 'Уплотнитель клапанной крышки', NULL, 0),
(56, 3, 101, 'Прокладка впускного коллектора', '/images/schemes/Seat/Ibiza/2015/FR/intake_manifold_gasket.png', NULL, 'Прокладки впуска', NULL, 0),
(57, 3, 101, 'Прокладка выпускного коллектора', '/images/schemes/Seat/Ibiza/2015/FR/exhaust_manifold_gasket.png', NULL, 'Прокладки выпуска', NULL, 0),
(58, 3, 101, 'Прокладка ГБЦ', '/images/schemes/Seat/Ibiza/2015/FR/head_gasket.png', NULL, 'Прокладка головки блока', NULL, 0),
(59, 3, 101, 'Прокладка поддона', '/images/schemes/Seat/Ibiza/2015/FR/oil_pan_gasket.png', NULL, 'Уплотнитель масляного поддона', NULL, 0),
(60, 3, 102, 'Детали крепления генератора', '/images/schemes/Seat/Ibiza/2015/FR/alternator_mount.png', NULL, 'Кронштейны генератора и ремни', NULL, 0),
(61, 3, 102, 'Коленчатый вал', '/images/schemes/Seat/Ibiza/2015/FR/crankshaft.png', NULL, 'Шкив коленвала', NULL, 0),
(62, 3, 98, 'Механизм газораспределения', '/images/schemes/Seat/Ibiza/2015/FR/timing_mechanism.png', NULL, 'Распредвал и цепь ГРМ', NULL, 0),
(63, 3, 98, 'Цепь привода ГРМ', '/images/schemes/Seat/Ibiza/2015/FR/timing_chain.png', NULL, 'Цепь, звёздочки, натяжитель', NULL, 0),
(64, 3, 99, 'Патрубки вентиляции ДВС', '/images/schemes/Seat/Ibiza/2015/FR/ventilation_hoses.png', NULL, 'Шланги вентиляции картера', NULL, 0),
(65, 3, 99, 'Маслоотделитель', '/images/schemes/Seat/Ibiza/2015/FR/oil_separator.png', NULL, 'Маслоотделитель картерных газов', NULL, 0),
(66, 3, 100, 'Масляный насос', '/images/schemes/Seat/Ibiza/2015/FR/oil_pump.png', NULL, 'Масляный насос с маслозаборником', NULL, 0),
(67, 3, 100, 'Фильтр масляный', '/images/schemes/Seat/Ibiza/2015/FR/oil_filter.png', NULL, 'Масляный фильтр и радиатор', NULL, 0);

-- --------------------------------------------------------

--
-- Структура таблицы `seller_offers`
--

CREATE TABLE `seller_offers` (
  `id` int(11) NOT NULL,
  `seller_id` int(11) NOT NULL,
  `part_id` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `part_condition` enum('new','used','rebuilt') DEFAULT 'new',
  `stock` int(11) DEFAULT 0,
  `delivery_days` int(11) DEFAULT 7,
  `contact_phone` varchar(20) DEFAULT NULL,
  `contact_email` varchar(255) DEFAULT NULL,
  `photo_url` varchar(500) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `views_count` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Дамп данных таблицы `seller_offers`
--

INSERT INTO `seller_offers` (`id`, `seller_id`, `part_id`, `price`, `part_condition`, `stock`, `delivery_days`, `contact_phone`, `contact_email`, `photo_url`, `is_active`, `views_count`, `created_at`) VALUES
(5, 3, 81, 1500.00, 'new', 100, 0, '89939287660', 'raikov001@mail.ru', NULL, 1, 0, '2026-04-27 07:40:30'),
(6, 3, 60, 20000.00, 'new', 200, 7, '89939287660', 'raikov001@mail.ru', NULL, 1, 0, '2026-04-27 10:46:03');

-- --------------------------------------------------------

--
-- Структура таблицы `system_groups`
--

CREATE TABLE `system_groups` (
  `id` int(11) NOT NULL,
  `code` varchar(50) NOT NULL,
  `name` varchar(100) NOT NULL,
  `icon` varchar(50) DEFAULT NULL,
  `sort_order` int(11) DEFAULT 0,
  `parent_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Дамп данных таблицы `system_groups`
--

INSERT INTO `system_groups` (`id`, `code`, `name`, `icon`, `sort_order`, `parent_id`) VALUES
(1, 'engine', 'Двигатель', NULL, 1, NULL),
(2, 'transmission', 'Трансмиссия, КПП', NULL, 2, NULL),
(3, 'brakes', 'Тормозная система', NULL, 3, NULL),
(4, 'suspension', 'Подвеска, шасси', NULL, 4, NULL),
(5, 'steering', 'Рулевое управление', NULL, 5, NULL),
(6, 'electrical', 'Электрооборудование', NULL, 6, NULL),
(7, 'cooling', 'Охлаждение ДВС', NULL, 7, NULL),
(8, 'exhaust', 'Выпуск ОГ', NULL, 8, NULL),
(9, 'body', 'Кузов, остекление', NULL, 9, NULL),
(10, 'interior', 'Отопление, кондиционирование', NULL, 10, NULL),
(11, 'exterior', 'Диски, шины', NULL, 11, NULL),
(21, 'engine_sensors', 'Датчики, блоки, клапана, регуляторы ДВС', NULL, 1, 1),
(22, 'engine_assembly', 'ДВС в сборе', NULL, 2, 1),
(23, 'cylinder_block', 'Блок цилиндров, картер', NULL, 3, 1),
(24, 'cylinder_head', 'Головка блока цилиндров', NULL, 4, 1),
(25, 'engine_mount', 'Крепление, опора двигателя', NULL, 5, 1),
(26, 'exhaust_sensors', 'Датчики, блоки, клапана, регуляторы', NULL, 1, 8),
(27, 'exhaust_manifold', 'Коллектор выпускной', NULL, 2, 8),
(28, 'downpipe', 'Приемная труба', NULL, 3, 8),
(29, 'catalyst', 'Катализатор, пламегаситель', NULL, 4, 8),
(30, 'flex_joints', 'Соединения демпферные и фланцевые', NULL, 5, 8),
(31, 'coolant', 'Охлаждающая жидкость', NULL, 1, 7),
(32, 'cooling_fan', 'Вентилятор, электромотор радиатора', NULL, 2, 7),
(33, 'water_pump', 'Насос помпа системы охлаждения', NULL, 3, 7),
(34, 'cooling_hoses', 'Патрубки, фланцы, клапана', NULL, 4, 7),
(35, 'fuel_system', 'Топливная система', NULL, 12, NULL),
(36, 'air_system', 'Воздушная система', NULL, 13, NULL),
(37, 'ignition', 'Система зажигания', NULL, 14, NULL),
(38, 'filters', 'Фильтры', NULL, 15, NULL),
(39, 'to_parts', 'Детали ТО', NULL, 16, NULL),
(40, 'fluids', 'ГСМ, автохимия', NULL, 17, NULL),
(41, 'accessories', 'Аксессуары и прочие', NULL, 18, NULL),
(42, 'universal', 'Универсальные детали', NULL, 19, NULL),
(43, 'other', 'Другие', NULL, 20, NULL),
(44, 'timing_drive', 'Привод ГРМ', NULL, 4, 1),
(49, 'clutch', 'Сцепление', NULL, 1, 2),
(50, 'gearbox', 'КПП механическая', NULL, 2, 2),
(51, 'automatic_trans', 'АКПП, DSG, вариатор', NULL, 3, 2),
(52, 'drive_shaft', 'Приводные валы', NULL, 4, 2),
(53, 'front_brakes', 'Тормоза передние', NULL, 1, 3),
(54, 'rear_brakes', 'Тормоза задние', NULL, 2, 3),
(55, 'brake_hoses', 'Шланги и трубки тормозные', NULL, 3, 3),
(56, 'abs_esp', 'ABS/ESP блоки и датчики', NULL, 4, 3),
(57, 'front_suspension', 'Подвеска передняя', NULL, 1, 4),
(58, 'rear_suspension', 'Подвеска задняя', NULL, 2, 4),
(59, 'shock_absorbers', 'Амортизаторы', NULL, 3, 4),
(60, 'bearings_hubs', 'Ступицы и подшипники', NULL, 4, 4),
(61, 'steering_rack', 'Рулевая рейка', NULL, 1, 5),
(62, 'steering_pump', 'Насос ГУР', NULL, 2, 5),
(63, 'steering_rods', 'Тяги и наконечники рулевые', NULL, 3, 5),
(64, 'starter', 'Стартер', NULL, 1, 6),
(65, 'alternator', 'Генератор', NULL, 2, 6),
(66, 'battery', 'Аккумулятор', NULL, 3, 6),
(67, 'ecu', 'Блоки управления (ECU)', NULL, 4, 6),
(68, 'radiator', 'Радиатор', NULL, 1, 7),
(69, 'thermostat', 'Термостат', NULL, 3, 7),
(71, 'muffler', 'Глушитель, резонатор', NULL, 3, 8),
(74, 'doors', 'Двери', NULL, 1, 9),
(75, 'hood_trunk', 'Капот, багажник', NULL, 2, 9),
(76, 'bumpers', 'Бамперы', NULL, 3, 9),
(77, 'glass', 'Стёкла, зеркала', NULL, 4, 9),
(78, 'heater', 'Отопитель салона', NULL, 1, 10),
(79, 'ac_compressor', 'Компрессор кондиционера', NULL, 2, 10),
(80, 'ac_radiator', 'Радиатор кондиционера', NULL, 3, 10),
(98, 'timing_system', 'Система ГРМ, цепи, ролики', NULL, 7, 1),
(99, 'ventilation', 'Система вентиляции ДВС', NULL, 8, 1),
(100, 'lubrication', 'Система смазки ДВС', NULL, 9, 1),
(101, 'gaskets_seals', 'Прокладки, сальники', NULL, 10, 1),
(102, 'belt_drive', 'Привод ременный навесных агрегатов', NULL, 11, 1),
(109, 'block_cover', 'Крышка блока ДВС', NULL, 1, 23),
(110, 'connecting_rod_grp', 'Шатун', NULL, 2, 23),
(111, 'piston_grp', 'Поршень', NULL, 3, 23),
(112, 'oil_pan_grp', 'Поддон масляный картер', NULL, 4, 23);

-- --------------------------------------------------------

--
-- Структура таблицы `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `full_name` varchar(255) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('user','seller','admin') DEFAULT 'user',
  `phone` varchar(20) DEFAULT NULL,
  `company_name` varchar(255) DEFAULT NULL,
  `address` varchar(500) DEFAULT NULL,
  `delivery_address` text DEFAULT NULL,
  `inn` varchar(20) DEFAULT NULL,
  `rating` decimal(3,2) DEFAULT 0.00,
  `reviews_count` int(11) DEFAULT 0,
  `avatar_url` varchar(500) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Дамп данных таблицы `users`
--

INSERT INTO `users` (`id`, `email`, `full_name`, `password_hash`, `role`, `phone`, `company_name`, `address`, `delivery_address`, `inn`, `rating`, `reviews_count`, `avatar_url`, `description`, `created_at`) VALUES
(2, 'seller@test.com', NULL, '$2a$10$N9qo8uLOickgx2ZMRZoMy.Mr/.cZqQvF3XjZ5YqQZ5YqQZ5YqQZ5q', 'seller', '+7 (999) 123-45-67', 'АвтоЗапчасти Про', NULL, NULL, NULL, 0.00, 0, NULL, NULL, '2026-04-20 09:43:54'),
(3, 'raikov001@mail.ru', NULL, '$2b$10$8vqDBSH9vvY5VEXa6gayyOACysz4FqE9wnSHsw4yUdXn8KX8KRGlW', 'seller', '89939287660', 'zzap', 'куаауауц', NULL, '', 5.00, 1, '/avatars/avatar_3_1777285610624.jpeg', '', '2026-04-27 07:20:26'),
(4, 'igmgm@mail.ru', NULL, '$2b$10$8.4EiiEifsB1x153Fnw/9umWQC1b0ey2MVOIHLiiFZS6ATMRYW8Cy', 'user', '89939287660', 'Кирилл', NULL, NULL, NULL, 0.00, 0, '/avatars/avatar_4_1777285681210.JPG', NULL, '2026-04-27 08:27:44'),
(5, 'admin@mail.ru', 'Adminn', '$2b$10$eN5JjuKHvRb46i0jAd5nTOtNUfw.uRVDyXrImochxlTtQ2nAF.pn6', 'admin', '7777777', NULL, NULL, NULL, NULL, 0.00, 0, NULL, NULL, '2026-04-27 19:15:00');

-- --------------------------------------------------------

--
-- Структура таблицы `wiring_diagrams`
--

CREATE TABLE `wiring_diagrams` (
  `id` int(11) NOT NULL,
  `car_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `system_group` varchar(100) NOT NULL COMMENT 'Группа: ABS, Climatronic, Coming Home и т.д.',
  `description` text DEFAULT NULL,
  `pdf_url` varchar(500) NOT NULL,
  `date_from` varchar(100) DEFAULT NULL COMMENT 'с июня 2011 года',
  `options_codes` varchar(100) DEFAULT NULL COMMENT 'Коды опций: 4UD, 4UR, 7L6 и т.д.',
  `sort_order` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Дамп данных таблицы `wiring_diagrams`
--

INSERT INTO `wiring_diagrams` (`id`, `car_id`, `title`, `system_group`, `description`, `pdf_url`, `date_from`, `options_codes`, `sort_order`, `created_at`) VALUES
(1, 1, 'Climatronic', 'Climatronic', NULL, '/wiring/Seat/Ibiza/climatronic_cbzb_2011-06.pdf', 'с июня 2011 года', 'CBZB', 0, '2026-04-26 15:35:58'),
(2, 1, 'Climatronic', 'Climatronic', NULL, '/wiring/Seat/Ibiza/climatronic_cnka_2011-06.pdf', 'с июня 2011 года', 'CNKA', 0, '2026-04-26 15:35:58'),
(3, 1, 'Coming Home', 'Coming Home', NULL, '/wiring/Seat/Ibiza/coming_home_2010-06.pdf', 'с июня 2010 года', NULL, 0, '2026-04-26 15:35:58'),
(4, 1, 'Coming Home', 'Coming Home', NULL, '/wiring/Seat/Ibiza/coming_home_2011-06.pdf', 'с июня 2011 года', NULL, 0, '2026-04-26 15:35:58'),
(5, 1, 'Coming Home', 'Coming Home', NULL, '/wiring/Seat/Ibiza/coming_home_2012-06.pdf', 'с июня 2012 года', NULL, 0, '2026-04-26 15:35:58'),
(6, 1, 'Coming Home', 'Coming Home', NULL, '/wiring/Seat/Ibiza/coming_home_2014-06.pdf', 'с июня 2014 года', NULL, 0, '2026-04-26 15:35:58'),
(7, 1, 'Coming Home', 'Coming Home', NULL, '/wiring/Seat/Ibiza/coming_home_2009-05.pdf', 'с мая 2009 года', NULL, 0, '2026-04-26 15:35:58'),
(8, 1, 'Coming Home', 'Coming Home', NULL, '/wiring/Seat/Ibiza/coming_home_2008-09.pdf', 'с сентября 2008 года', NULL, 0, '2026-04-26 15:35:58'),
(9, 1, 'Coming Home', 'Coming Home', NULL, '/wiring/Seat/Ibiza/coming_home_2008-02.pdf', 'с февраля 2008 года', NULL, 0, '2026-04-26 15:35:58'),
(10, 1, 'Coming Home', 'Coming Home', NULL, '/wiring/Seat/Ibiza/coming_home_2009-01.pdf', 'с января 2009 года', NULL, 0, '2026-04-26 15:35:58'),
(11, 1, 'ABS+EDS+ASR+ESP', 'ABS', NULL, '/wiring/Seat/Ibiza/abs_eds_asr_esp_4ud_4ur_2013-06.pdf', 'с июня 2013 года', '4UD,4UR', 0, '2026-04-26 15:35:58'),
(12, 1, 'ABS+EDS+ASR+ESP', 'ABS', NULL, '/wiring/Seat/Ibiza/abs_eds_asr_esp_4ud_4ur_2012-11.pdf', 'с ноября 2012 года', '4UD,4UR', 0, '2026-04-26 15:35:58'),
(13, 1, 'ABS+EDS+ASR+ESP', 'ABS', NULL, '/wiring/Seat/Ibiza/abs_eds_asr_esp_7l3_2010-06.pdf', 'с июня 2010 года', '7L3', 0, '2026-04-26 15:35:58'),
(14, 1, 'ABS+EDS+ASR+ESP', 'ABS', NULL, '/wiring/Seat/Ibiza/abs_eds_asr_esp_7l6_2010-06.pdf', 'с июня 2010 года', '7L6', 0, '2026-04-26 15:35:58'),
(15, 1, 'ABS+EDS+ASR+ESP', 'ABS', NULL, '/wiring/Seat/Ibiza/abs_eds_asr_esp_7l6_2012-06.pdf', 'с июня 2012 года', '7L6', 0, '2026-04-26 15:35:58'),
(16, 1, 'ABS+EDS+ASR+ESP', 'ABS', NULL, '/wiring/Seat/Ibiza/abs_eds_asr_esp_7l6_2010-11.pdf', 'с ноября 2010 года', '7L6', 0, '2026-04-26 15:35:58'),
(17, 1, 'ABS+EDS+ASR+ESP', 'ABS', NULL, '/wiring/Seat/Ibiza/abs_eds_asr_esp_2013-06.pdf', 'с июня 2013 года', NULL, 0, '2026-04-26 15:35:58'),
(18, 1, 'ABS+EDS+ASR+ESP', 'ABS', NULL, '/wiring/Seat/Ibiza/abs_eds_asr_esp_2009-05.pdf', 'с мая 2009 года', NULL, 0, '2026-04-26 15:35:58'),
(19, 1, 'ABS+EDS+ASR+ESP', 'ABS', NULL, '/wiring/Seat/Ibiza/abs_eds_asr_esp_2009-11.pdf', 'с ноября 2009 года', NULL, 0, '2026-04-26 15:35:58'),
(20, 1, 'ABS+EDS+ASR+ESP', 'ABS', NULL, '/wiring/Seat/Ibiza/abs_eds_asr_esp_2012-11.pdf', 'с ноября 2012 года', NULL, 0, '2026-04-26 15:35:58'),
(21, 1, 'ABS+EDS+ASR+ESP', 'ABS', NULL, '/wiring/Seat/Ibiza/abs_eds_asr_esp_2008-02.pdf', 'с февраля 2008 года', NULL, 0, '2026-04-26 15:35:58'),
(22, 1, 'ABS', 'ABS', NULL, '/wiring/Seat/Ibiza/abs_2010-06.pdf', 'с июня 2010 года', NULL, 0, '2026-04-26 15:35:58'),
(23, 1, 'ABS', 'ABS', NULL, '/wiring/Seat/Ibiza/abs_2009-05.pdf', 'с мая 2009 года', NULL, 0, '2026-04-26 15:35:58'),
(24, 1, 'ABS', 'ABS', NULL, '/wiring/Seat/Ibiza/abs_2009-11.pdf', 'с ноября 2009 года', NULL, 0, '2026-04-26 15:35:58'),
(25, 1, 'ABS', 'ABS', NULL, '/wiring/Seat/Ibiza/abs_2012-11.pdf', 'с ноября 2012 года', NULL, 0, '2026-04-26 15:35:58'),
(26, 1, 'ABS', 'ABS', NULL, '/wiring/Seat/Ibiza/abs_2008-02.pdf', 'с февраля 2008 года', NULL, 0, '2026-04-26 15:35:58'),
(27, 1, 'Аудиосистема', 'Аудиосистема', NULL, '/wiring/Seat/Ibiza/audio_7ue_8re_8rl_8ua_2012-11.pdf', 'с ноября 2012 года', '7UE,8RE,8RL,8UA', 0, '2026-04-26 15:35:58'),
(28, 1, 'Базовая комплектация, 4 дв.', 'Базовая комплектация', NULL, '/wiring/Seat/Ibiza/base_4dr_7l3_2010-06.pdf', 'с июня 2010 года', '7L3', 0, '2026-04-26 15:35:58'),
(29, 1, 'Базовая комплектация, 4 дв.', 'Базовая комплектация', NULL, '/wiring/Seat/Ibiza/base_4dr_7l3_2012-06.pdf', 'с июня 2012 года', '7L3', 0, '2026-04-26 15:35:58'),
(30, 1, 'Базовая комплектация, 4 дв.', 'Базовая комплектация', NULL, '/wiring/Seat/Ibiza/base_4dr_7l3_2013-06.pdf', 'с июня 2013 года', '7L3', 0, '2026-04-26 15:35:58'),
(31, 1, 'Базовая комплектация, 4 дв.', 'Базовая комплектация', NULL, '/wiring/Seat/Ibiza/base_4dr_7l3_2014-06.pdf', 'с июня 2014 года', '7L3', 0, '2026-04-26 15:35:58'),
(32, 1, 'Базовая комплектация, 4 дв.', 'Базовая комплектация', NULL, '/wiring/Seat/Ibiza/base_4dr_7l3_2010-11.pdf', 'с ноября 2010 года', '7L3', 0, '2026-04-26 15:35:58'),
(33, 1, 'Базовая комплектация, 4 дв.', 'Базовая комплектация', NULL, '/wiring/Seat/Ibiza/base_4dr_7l3_2012-11.pdf', 'с ноября 2012 года', '7L3', 0, '2026-04-26 15:35:58'),
(34, 1, 'Базовая комплектация, 4 дв.', 'Базовая комплектация', NULL, '/wiring/Seat/Ibiza/base_4dr_7l3_2014-11.pdf', 'с ноября 2014 года', '7L3', 0, '2026-04-26 15:35:58'),
(35, 1, 'Базовая комплектация, 4 дв.', 'Базовая комплектация', NULL, '/wiring/Seat/Ibiza/base_4dr_7l3_2012-02.pdf', 'с февраля 2012 года', '7L3', 0, '2026-04-26 15:35:58'),
(36, 1, 'Базовая комплектация, 4 дв.', 'Базовая комплектация', NULL, '/wiring/Seat/Ibiza/base_4dr_7l6_2010-06.pdf', 'с июня 2010 года', '7L6', 0, '2026-04-26 15:35:58'),
(37, 1, 'Базовая комплектация, 4 дв.', 'Базовая комплектация', NULL, '/wiring/Seat/Ibiza/base_4dr_7l6_2012-06.pdf', 'с июня 2012 года', '7L6', 0, '2026-04-26 15:35:58'),
(38, 1, 'Базовая комплектация, 4 дв.', 'Базовая комплектация', NULL, '/wiring/Seat/Ibiza/base_4dr_7l6_2010-11.pdf', 'с ноября 2010 года', '7L6', 0, '2026-04-26 15:35:58'),
(39, 1, 'Базовая комплектация, 4 дв.', 'Базовая комплектация', NULL, '/wiring/Seat/Ibiza/base_4dr_7l6_2012-11.pdf', 'с ноября 2012 года', '7L6', 0, '2026-04-26 15:35:58'),
(40, 1, 'Базовая комплектация, 4 дв.', 'Базовая комплектация', NULL, '/wiring/Seat/Ibiza/base_4dr_7l6_2012-02.pdf', 'с февраля 2012 года', '7L6', 0, '2026-04-26 15:35:58'),
(41, 1, 'Базовая комплектация, 4 дв.', 'Базовая комплектация', NULL, '/wiring/Seat/Ibiza/base_4dr_7l6_7l8_2013-06.pdf', 'с июня 2013 года', '7L6,7L8', 0, '2026-04-26 15:35:58'),
(42, 1, 'Базовая комплектация, 4 дв.', 'Базовая комплектация', NULL, '/wiring/Seat/Ibiza/base_4dr_7l6_7l8_2014-06.pdf', 'с июня 2014 года', '7L6,7L8', 0, '2026-04-26 15:35:58'),
(43, 1, 'Базовая комплектация, 4 дв.', 'Базовая комплектация', NULL, '/wiring/Seat/Ibiza/base_4dr_7l6_7l8_2014-11.pdf', 'с ноября 2014 года', '7L6,7L8', 0, '2026-04-26 15:35:58'),
(44, 1, 'Базовая комплектация, 4 дв.', 'Базовая комплектация', NULL, '/wiring/Seat/Ibiza/base_4dr_2009-05.pdf', 'с мая 2009 года', NULL, 0, '2026-04-26 15:35:58'),
(45, 1, 'Базовая комплектация, 4 дв.', 'Базовая комплектация', NULL, '/wiring/Seat/Ibiza/base_4dr_2008-11.pdf', 'с ноября 2008 года', NULL, 0, '2026-04-26 15:35:58'),
(46, 1, 'Базовая комплектация, 4 дв.', 'Базовая комплектация', NULL, '/wiring/Seat/Ibiza/base_4dr_2009-11.pdf', 'с ноября 2009 года', NULL, 0, '2026-04-26 15:35:58'),
(47, 1, 'Базовая комплектация, 4 дв.', 'Базовая комплектация', NULL, '/wiring/Seat/Ibiza/base_4dr_2008-02.pdf', 'с февраля 2008 года', NULL, 0, '2026-04-26 15:35:58'),
(48, 1, 'Базовая комплектация, 4 дв.', 'Базовая комплектация', NULL, '/wiring/Seat/Ibiza/base_4dr_2010-02.pdf', 'с февраля 2010 года', NULL, 0, '2026-04-26 15:35:58'),
(49, 1, 'Базовая комплектация, 4 дв.', 'Базовая комплектация', NULL, '/wiring/Seat/Ibiza/base_4dr_2009-01.pdf', 'с января 2009 года', NULL, 0, '2026-04-26 15:35:58'),
(50, 1, 'Бензиновый двигатель 1,2 л с системой старт-стоп', 'Двигатель', NULL, '/wiring/Seat/Ibiza/engine_1.2_startstop_cbzb_2012-11.pdf', 'с ноября 2012 года', 'CBZB', 0, '2026-04-26 15:35:58'),
(51, 1, 'Бензиновый двигатель 1,2 л', 'Двигатель', NULL, '/wiring/Seat/Ibiza/engine_1.2_cbzb_2014-06.pdf', 'с июня 2014 года', 'CBZB', 0, '2026-04-26 15:35:58'),
(52, 1, 'Бензиновый двигатель 1,6 л (BiFuel)', 'Двигатель', NULL, '/wiring/Seat/Ibiza/engine_1.6_bifuel_cnka_2012-11.pdf', 'с ноября 2012 года', 'CNKA', 0, '2026-04-26 15:35:58'),
(53, 1, 'Вентилятор радиатора, без климатической установки', 'Вентилятор радиатора', NULL, '/wiring/Seat/Ibiza/radiator_fan_no_ac_cbzb_2010-06.pdf', 'с июня 2010 года', 'CBZB', 0, '2026-04-26 15:35:58'),
(54, 1, 'Вентилятор радиатора, без климатической установки', 'Вентилятор радиатора', NULL, '/wiring/Seat/Ibiza/radiator_fan_no_ac_cnka_2010-06.pdf', 'с июня 2010 года', 'CNKA', 0, '2026-04-26 15:35:58'),
(55, 1, 'Вентилятор радиатора, без климатической установки', 'Вентилятор радиатора', NULL, '/wiring/Seat/Ibiza/radiator_fan_no_ac_2008-02.pdf', 'с февраля 2008 года', NULL, 0, '2026-04-26 15:35:58'),
(56, 1, 'Вентилятор радиатора, с климатической установкой', 'Вентилятор радиатора', NULL, '/wiring/Seat/Ibiza/radiator_fan_ac_cbzb_2011-06.pdf', 'с июня 2011 года', 'CBZB', 0, '2026-04-26 15:35:58'),
(57, 1, 'Вентилятор радиатора, с климатической установкой', 'Вентилятор радиатора', NULL, '/wiring/Seat/Ibiza/radiator_fan_ac_cnka_2011-06.pdf', 'с июня 2011 года', 'CNKA', 0, '2026-04-26 15:35:58'),
(58, 1, 'Вентилятор радиатора, с климатической установкой', 'Вентилятор радиатора', NULL, '/wiring/Seat/Ibiza/radiator_fan_ac_2008-02.pdf', 'с февраля 2008 года', NULL, 0, '2026-04-26 15:35:58'),
(59, 1, 'Головное устройство с MEDIA-IN', 'Аудиосистема', NULL, '/wiring/Seat/Ibiza/media_in_8at_8ua_2010-06.pdf', 'с июня 2010 года', '8AT,8UA', 0, '2026-04-26 15:35:58'),
(60, 1, 'Головное устройство с MEDIA-IN', 'Аудиосистема', NULL, '/wiring/Seat/Ibiza/media_in_8at_8ua_2011-06.pdf', 'с июня 2011 года', '8AT,8UA', 0, '2026-04-26 15:35:58'),
(61, 1, 'Головное устройство с MEDIA-IN', 'Аудиосистема', NULL, '/wiring/Seat/Ibiza/media_in_8at_8ua_2009-05.pdf', 'с мая 2009 года', '8AT,8UA', 0, '2026-04-26 15:35:58'),
(62, 1, 'Головное устройство с MEDIA-IN', 'Аудиосистема', NULL, '/wiring/Seat/Ibiza/media_in_8at_8ua_2008-02.pdf', 'с февраля 2008 года', '8AT,8UA', 0, '2026-04-26 15:35:58'),
(63, 1, 'Головное устройство с MEDIA-IN', 'Аудиосистема', NULL, '/wiring/Seat/Ibiza/media_in_2012-06.pdf', 'с июня 2012 года', NULL, 0, '2026-04-26 15:35:58'),
(64, 1, 'Головное устройство с разъёмом AUX-IN', 'Аудиосистема', NULL, '/wiring/Seat/Ibiza/aux_in_8at_8ua_2010-06.pdf', 'с июня 2010 года', '8AT,8UA', 0, '2026-04-26 15:35:58'),
(65, 1, 'Головное устройство с разъёмом AUX-IN', 'Аудиосистема', NULL, '/wiring/Seat/Ibiza/aux_in_8at_8ua_2011-06.pdf', 'с июня 2011 года', '8AT,8UA', 0, '2026-04-26 15:35:58'),
(66, 1, 'Головное устройство с разъёмом AUX-IN', 'Аудиосистема', NULL, '/wiring/Seat/Ibiza/aux_in_8at_8ua_2009-05.pdf', 'с мая 2009 года', '8AT,8UA', 0, '2026-04-26 15:35:58'),
(67, 1, 'Головное устройство с разъёмом AUX-IN', 'Аудиосистема', NULL, '/wiring/Seat/Ibiza/aux_in_8at_8ua_2008-02.pdf', 'с февраля 2008 года', '8AT,8UA', 0, '2026-04-26 15:35:58'),
(68, 1, 'Головное устройство с разъёмом AUX-IN', 'Аудиосистема', NULL, '/wiring/Seat/Ibiza/aux_in_2012-06.pdf', 'с июня 2012 года', NULL, 0, '2026-04-26 15:35:58'),
(69, 1, 'Дополнительный воздушный отопитель (Diesel)', 'Отопитель', NULL, '/wiring/Seat/Ibiza/aux_heater_diesel_2012-06.pdf', 'с июня 2012 года', 'Diesel', 0, '2026-04-26 15:35:58'),
(70, 1, 'Дополнительный воздушный отопитель (Gasolina)', 'Отопитель', NULL, '/wiring/Seat/Ibiza/aux_heater_gasoline_2012-06.pdf', 'с июня 2012 года', 'Gasolina', 0, '2026-04-26 15:35:58'),
(71, 1, 'Дополнительный воздушный отопитель', 'Отопитель', NULL, '/wiring/Seat/Ibiza/aux_heater_2011-11.pdf', 'с ноября 2011 года', NULL, 0, '2026-04-26 15:35:58'),
(72, 1, 'Дополнительный воздушный отопитель', 'Отопитель', NULL, '/wiring/Seat/Ibiza/aux_heater_2008-02.pdf', 'с февраля 2008 года', NULL, 0, '2026-04-26 15:35:58'),
(73, 1, 'Исполнительный механизм симпозера', 'Двигатель', NULL, '/wiring/Seat/Ibiza/simp_actuator_2012-06.pdf', 'с июня 2012 года', NULL, 0, '2026-04-26 15:35:58'),
(74, 1, 'Исполнительный механизм системы подавления вибраций', 'Двигатель', NULL, '/wiring/Seat/Ibiza/vibration_damper_2009-05.pdf', 'с мая 2009 года', NULL, 0, '2026-04-26 15:35:58'),
(75, 1, 'Камера заднего вида', 'Системы помощи', NULL, '/wiring/Seat/Ibiza/rear_camera_ka1_2014-06.pdf', 'с июня 2014 года', 'KA1', 0, '2026-04-26 15:35:58'),
(76, 1, 'Климатическая установка с ручной регулировкой', 'Климат', NULL, '/wiring/Seat/Ibiza/manual_ac_cbzb_2011-06.pdf', 'с июня 2011 года', 'CBZB', 0, '2026-04-26 15:35:58'),
(77, 1, 'Климатическая установка с ручной регулировкой', 'Климат', NULL, '/wiring/Seat/Ibiza/manual_ac_cnka_2011-06.pdf', 'с июня 2011 года', 'CNKA', 0, '2026-04-26 15:35:58'),
(78, 1, 'КП DSG 0AM', 'Трансмиссия', NULL, '/wiring/Seat/Ibiza/dsg_0am_cbzb_2013-06.pdf', 'с июня 2013 года', 'CBZB', 0, '2026-04-26 15:35:58'),
(79, 1, 'КП DSG 0AM', 'Трансмиссия', NULL, '/wiring/Seat/Ibiza/dsg_0am_cbzb_7l6_2013-06.pdf', 'с июня 2013 года', 'CBZB,7L6', 0, '2026-04-26 15:35:58'),
(80, 1, 'Круиз-контроль', 'Системы помощи', NULL, '/wiring/Seat/Ibiza/cruise_control_7l3_2010-06.pdf', 'с июня 2010 года', '7L3', 0, '2026-04-26 15:35:58'),
(81, 1, 'Круиз-контроль', 'Системы помощи', NULL, '/wiring/Seat/Ibiza/cruise_control_7l6_2010-06.pdf', 'с июня 2010 года', '7L6', 0, '2026-04-26 15:35:58'),
(82, 1, 'Круиз-контроль', 'Системы помощи', NULL, '/wiring/Seat/Ibiza/cruise_control_2009-05.pdf', 'с мая 2009 года', NULL, 0, '2026-04-26 15:35:58'),
(83, 1, 'Круиз-контроль', 'Системы помощи', NULL, '/wiring/Seat/Ibiza/cruise_control_2012-11.pdf', 'с ноября 2012 года', NULL, 0, '2026-04-26 15:35:58'),
(84, 1, 'Круиз-контроль', 'Системы помощи', NULL, '/wiring/Seat/Ibiza/cruise_control_2008-02.pdf', 'с февраля 2008 года', NULL, 0, '2026-04-26 15:35:58'),
(85, 1, 'Ксеноновые фары (биксенон) с AFS', 'Освещение', NULL, '/wiring/Seat/Ibiza/bixenon_afs_7l6_2010-06.pdf', 'с июня 2010 года', '7L6', 0, '2026-04-26 15:35:58'),
(86, 1, 'Ксеноновые фары (биксенон) с AFS', 'Освещение', NULL, '/wiring/Seat/Ibiza/bixenon_afs_2010-06.pdf', 'с июня 2010 года', NULL, 0, '2026-04-26 15:35:58'),
(87, 1, 'Ксеноновые фары (биксенон) с AFS', 'Освещение', NULL, '/wiring/Seat/Ibiza/bixenon_afs_2009-05.pdf', 'с мая 2009 года', NULL, 0, '2026-04-26 15:35:58'),
(88, 1, 'Ксеноновые фары (биксенон) с AFS', 'Освещение', NULL, '/wiring/Seat/Ibiza/bixenon_afs_2008-02.pdf', 'с февраля 2008 года', NULL, 0, '2026-04-26 15:35:58'),
(89, 1, 'Ксеноновые фары (биксенон) с AFS и LED DRL', 'Освещение', NULL, '/wiring/Seat/Ibiza/bixenon_afs_led_drl_7l3_2012-06.pdf', 'с июня 2012 года', '7L3', 0, '2026-04-26 15:35:58'),
(90, 1, 'Ксеноновые фары (биксенон) с AFS и LED DRL', 'Освещение', NULL, '/wiring/Seat/Ibiza/bixenon_afs_led_drl_7l6_2012-06.pdf', 'с июня 2012 года', '7L6', 0, '2026-04-26 15:35:58'),
(91, 1, 'Ксеноновые фары (биксенон) с AFS и LED DRL', 'Освещение', NULL, '/wiring/Seat/Ibiza/bixenon_afs_led_drl_7l6_2012-02.pdf', 'с февраля 2012 года', '7L6', 0, '2026-04-26 15:35:58'),
(92, 1, 'Ксеноновые фары (биксенон) с AFS и LED DRL', 'Освещение', NULL, '/wiring/Seat/Ibiza/bixenon_afs_led_drl_2014-06.pdf', 'с июня 2014 года', NULL, 0, '2026-04-26 15:35:58'),
(93, 1, 'Ксеноновые фары (биксенон) с AFS и LED DRL', 'Освещение', NULL, '/wiring/Seat/Ibiza/bixenon_afs_led_drl_2012-02.pdf', 'с февраля 2012 года', NULL, 0, '2026-04-26 15:35:58'),
(94, 1, 'Ксеноновые фары (биксенон) с AFS и LED DRL', 'Освещение', NULL, '/wiring/Seat/Ibiza/bixenon_afs_led_drl_2012-11.pdf', 'с ноября 2012 года', NULL, 0, '2026-04-26 15:35:58'),
(95, 1, 'Многофункциональное рулевое колесо', 'Рулевое управление', NULL, '/wiring/Seat/Ibiza/multifunction_steering_2010-06.pdf', 'с июня 2010 года', NULL, 0, '2026-04-26 15:35:58'),
(96, 1, 'Многофункциональное рулевое колесо', 'Рулевое управление', NULL, '/wiring/Seat/Ibiza/multifunction_steering_2012-06.pdf', 'с июня 2012 года', NULL, 0, '2026-04-26 15:35:58'),
(97, 1, 'Многофункциональное рулевое колесо', 'Рулевое управление', NULL, '/wiring/Seat/Ibiza/multifunction_steering_2009-05.pdf', 'с мая 2009 года', NULL, 0, '2026-04-26 15:35:58'),
(98, 1, 'Многофункциональное рулевое колесо', 'Рулевое управление', NULL, '/wiring/Seat/Ibiza/multifunction_steering_2009-11.pdf', 'с ноября 2009 года', NULL, 0, '2026-04-26 15:35:58'),
(99, 1, 'Многофункциональное рулевое колесо', 'Рулевое управление', NULL, '/wiring/Seat/Ibiza/multifunction_steering_2011-11.pdf', 'с ноября 2011 года', NULL, 0, '2026-04-26 15:35:58'),
(100, 1, 'Многофункциональное рулевое колесо', 'Рулевое управление', NULL, '/wiring/Seat/Ibiza/multifunction_steering_2012-11.pdf', 'с ноября 2012 года', NULL, 0, '2026-04-26 15:35:58'),
(101, 1, 'Многофункциональное рулевое колесо', 'Рулевое управление', NULL, '/wiring/Seat/Ibiza/multifunction_steering_2009-01.pdf', 'с января 2009 года', NULL, 0, '2026-04-26 15:35:58'),
(102, 1, 'Многофункциональный дисплей', 'Приборы', NULL, '/wiring/Seat/Ibiza/multifunction_display_7l3_2010-06.pdf', 'с июня 2010 года', '7L3', 0, '2026-04-26 15:35:58'),
(103, 1, 'Многофункциональный дисплей', 'Приборы', NULL, '/wiring/Seat/Ibiza/multifunction_display_7l6_2010-06.pdf', 'с июня 2010 года', '7L6', 0, '2026-04-26 15:35:58'),
(104, 1, 'Многофункциональный дисплей', 'Приборы', NULL, '/wiring/Seat/Ibiza/multifunction_display_2012-11.pdf', 'с ноября 2012 года', NULL, 0, '2026-04-26 15:35:58'),
(105, 1, 'Многофункциональный дисплей', 'Приборы', NULL, '/wiring/Seat/Ibiza/multifunction_display_2008-02.pdf', 'с февраля 2008 года', NULL, 0, '2026-04-26 15:35:58'),
(106, 1, 'Мобильный телефон Bluetooth', 'Связь', NULL, '/wiring/Seat/Ibiza/bluetooth_2010-06.pdf', 'с июня 2010 года', NULL, 0, '2026-04-26 15:35:58'),
(107, 1, 'Мобильный телефон Bluetooth', 'Связь', NULL, '/wiring/Seat/Ibiza/bluetooth_2012-06.pdf', 'с июня 2012 года', NULL, 0, '2026-04-26 15:35:58'),
(108, 1, 'Мобильный телефон Bluetooth', 'Связь', NULL, '/wiring/Seat/Ibiza/bluetooth_2012-11.pdf', 'с ноября 2012 года', NULL, 0, '2026-04-26 15:35:58'),
(109, 1, 'Мобильный телефон Bluetooth', 'Связь', NULL, '/wiring/Seat/Ibiza/bluetooth_2012-02.pdf', 'с февраля 2012 года', NULL, 0, '2026-04-26 15:35:58'),
(110, 1, 'Обогреваемые жиклёры омывателя', 'Омыватель', NULL, '/wiring/Seat/Ibiza/heated_washer_jets_2012-06.pdf', 'с июня 2012 года', NULL, 0, '2026-04-26 15:35:58'),
(111, 1, 'Обогреваемые жиклёры омывателя', 'Омыватель', NULL, '/wiring/Seat/Ibiza/heated_washer_jets_2014-06.pdf', 'с июня 2014 года', NULL, 0, '2026-04-26 15:35:58'),
(112, 1, 'Обогреваемые жиклёры омывателя', 'Омыватель', NULL, '/wiring/Seat/Ibiza/heated_washer_jets_2009-05.pdf', 'с мая 2009 года', NULL, 0, '2026-04-26 15:35:58'),
(113, 1, 'Обогреваемые жиклёры омывателя', 'Омыватель', NULL, '/wiring/Seat/Ibiza/heated_washer_jets_2008-02.pdf', 'с февраля 2008 года', NULL, 0, '2026-04-26 15:35:58'),
(114, 1, 'Парковочный ассистент (PDC)', 'Системы помощи', NULL, '/wiring/Seat/Ibiza/pdc_2009-05.pdf', 'с мая 2009 года', NULL, 0, '2026-04-26 15:35:58'),
(115, 1, 'Парковочный ассистент (PDC)', 'Системы помощи', NULL, '/wiring/Seat/Ibiza/pdc_2008-02.pdf', 'с февраля 2008 года', NULL, 0, '2026-04-26 15:35:58'),
(116, 1, 'Парковочный ассистент сзади', 'Системы помощи', NULL, '/wiring/Seat/Ibiza/pdc_rear_2010-06.pdf', 'с июня 2010 года', NULL, 0, '2026-04-26 15:35:58'),
(117, 1, 'Парковочный ассистент спереди и сзади', 'Системы помощи', NULL, '/wiring/Seat/Ibiza/pdc_front_rear_2013-06.pdf', 'с июня 2013 года', NULL, 0, '2026-04-26 15:35:58'),
(118, 1, 'Подготовка для установки навигационной системы', 'Навигация', NULL, '/wiring/Seat/Ibiza/nav_prep_2009-05.pdf', 'с мая 2009 года', NULL, 0, '2026-04-26 15:35:58'),
(119, 1, 'Подготовка для установки навигационной системы', 'Навигация', NULL, '/wiring/Seat/Ibiza/nav_prep_2012-11.pdf', 'с ноября 2012 года', NULL, 0, '2026-04-26 15:35:58'),
(120, 1, 'Подготовка для установки навигационной системы', 'Навигация', NULL, '/wiring/Seat/Ibiza/nav_prep_2008-02.pdf', 'с февраля 2008 года', NULL, 0, '2026-04-26 15:35:58'),
(121, 1, 'Подогрев сидений', 'Сиденья', NULL, '/wiring/Seat/Ibiza/heated_seats_2010-06.pdf', 'с июня 2010 года', NULL, 0, '2026-04-26 15:35:58'),
(122, 1, 'Подогрев сидений', 'Сиденья', NULL, '/wiring/Seat/Ibiza/heated_seats_2009-05.pdf', 'с мая 2009 года', NULL, 0, '2026-04-26 15:35:58'),
(123, 1, 'Подогрев сидений', 'Сиденья', NULL, '/wiring/Seat/Ibiza/heated_seats_2008-11.pdf', 'с ноября 2008 года', NULL, 0, '2026-04-26 15:35:58'),
(124, 1, 'Подогрев сидений', 'Сиденья', NULL, '/wiring/Seat/Ibiza/heated_seats_2009-11.pdf', 'с ноября 2009 года', NULL, 0, '2026-04-26 15:35:58'),
(125, 1, 'Подогрев сидений', 'Сиденья', NULL, '/wiring/Seat/Ibiza/heated_seats_2008-02.pdf', 'с февраля 2008 года', NULL, 0, '2026-04-26 15:35:58'),
(126, 1, 'Подогрев сидений', 'Сиденья', NULL, '/wiring/Seat/Ibiza/heated_seats_2009-01.pdf', 'с января 2009 года', NULL, 0, '2026-04-26 15:35:58'),
(127, 1, 'Противотуманные фары', 'Освещение', NULL, '/wiring/Seat/Ibiza/fog_lights_2010-06.pdf', 'с июня 2010 года', NULL, 0, '2026-04-26 15:35:58'),
(128, 1, 'Противотуманные фары', 'Освещение', NULL, '/wiring/Seat/Ibiza/fog_lights_2009-05.pdf', 'с мая 2009 года', NULL, 0, '2026-04-26 15:35:58'),
(129, 1, 'Противотуманные фары', 'Освещение', NULL, '/wiring/Seat/Ibiza/fog_lights_2011-11.pdf', 'с ноября 2011 года', NULL, 0, '2026-04-26 15:35:58'),
(130, 1, 'Противотуманные фары', 'Освещение', NULL, '/wiring/Seat/Ibiza/fog_lights_2008-02.pdf', 'с февраля 2008 года', NULL, 0, '2026-04-26 15:35:58'),
(131, 1, 'Рулевое колесо с пультом управления аудиосистемой', 'Рулевое управление', NULL, '/wiring/Seat/Ibiza/steering_audio_2010-06.pdf', 'с июня 2010 года', NULL, 0, '2026-04-26 15:35:58'),
(132, 1, 'Рулевое колесо с пультом управления аудиосистемой', 'Рулевое управление', NULL, '/wiring/Seat/Ibiza/steering_audio_2012-06.pdf', 'с июня 2012 года', NULL, 0, '2026-04-26 15:35:58'),
(133, 1, 'Рулевое колесо с пультом управления аудиосистемой', 'Рулевое управление', NULL, '/wiring/Seat/Ibiza/steering_audio_2012-11.pdf', 'с ноября 2012 года', NULL, 0, '2026-04-26 15:35:58'),
(134, 1, 'Рулевое колесо с пультом управления аудиосистемой', 'Рулевое управление', NULL, '/wiring/Seat/Ibiza/steering_audio_2008-02.pdf', 'с февраля 2008 года', NULL, 0, '2026-04-26 15:35:58'),
(135, 1, 'Система очистки фар', 'Омыватель', NULL, '/wiring/Seat/Ibiza/headlight_washer_2012-06.pdf', 'с июня 2012 года', NULL, 0, '2026-04-26 15:35:58'),
(136, 1, 'Система очистки фар', 'Омыватель', NULL, '/wiring/Seat/Ibiza/headlight_washer_2013-06.pdf', 'с июня 2013 года', NULL, 0, '2026-04-26 15:35:58'),
(137, 1, 'Система очистки фар', 'Омыватель', NULL, '/wiring/Seat/Ibiza/headlight_washer_2009-05.pdf', 'с мая 2009 года', NULL, 0, '2026-04-26 15:35:58'),
(138, 1, 'Система очистки фар', 'Омыватель', NULL, '/wiring/Seat/Ibiza/headlight_washer_2008-02.pdf', 'с февраля 2008 года', NULL, 0, '2026-04-26 15:35:58'),
(139, 1, 'Система очистки фар', 'Омыватель', NULL, '/wiring/Seat/Ibiza/headlight_washer_2012-02.pdf', 'с февраля 2012 года', NULL, 0, '2026-04-26 15:35:58'),
(140, 1, 'Система подушек безопасности', 'Безопасность', NULL, '/wiring/Seat/Ibiza/airbag_7l3_2010-06.pdf', 'с июня 2010 года', '7L3', 0, '2026-04-26 15:35:58'),
(141, 1, 'Система подушек безопасности', 'Безопасность', NULL, '/wiring/Seat/Ibiza/airbag_7l6_2010-06.pdf', 'с июня 2010 года', '7L6', 0, '2026-04-26 15:35:58'),
(142, 1, 'Система подушек безопасности', 'Безопасность', NULL, '/wiring/Seat/Ibiza/airbag_2008-11.pdf', 'с ноября 2008 года', NULL, 0, '2026-04-26 15:35:58'),
(143, 1, 'Система подушек безопасности', 'Безопасность', NULL, '/wiring/Seat/Ibiza/airbag_2009-11.pdf', 'с ноября 2009 года', NULL, 0, '2026-04-26 15:35:58'),
(144, 1, 'Система подушек безопасности', 'Безопасность', NULL, '/wiring/Seat/Ibiza/airbag_2012-11.pdf', 'с ноября 2012 года', NULL, 0, '2026-04-26 15:35:58'),
(145, 1, 'Система подушек безопасности', 'Безопасность', NULL, '/wiring/Seat/Ibiza/airbag_2008-02.pdf', 'с февраля 2008 года', NULL, 0, '2026-04-26 15:35:58'),
(146, 1, 'Системы комфорта, 4 дв.', 'Комфорт', NULL, '/wiring/Seat/Ibiza/comfort_4dr_2010-06.pdf', 'с июня 2010 года', NULL, 0, '2026-04-26 15:35:58'),
(147, 1, 'Системы комфорта, 4 дв.', 'Комфорт', NULL, '/wiring/Seat/Ibiza/comfort_4dr_2011-06.pdf', 'с июня 2011 года', NULL, 0, '2026-04-26 15:35:58'),
(148, 1, 'Системы комфорта, 4 дв.', 'Комфорт', NULL, '/wiring/Seat/Ibiza/comfort_4dr_2012-06.pdf', 'с июня 2012 года', NULL, 0, '2026-04-26 15:35:58'),
(149, 1, 'Системы комфорта, 4 дв.', 'Комфорт', NULL, '/wiring/Seat/Ibiza/comfort_4dr_2013-06.pdf', 'с июня 2013 года', NULL, 0, '2026-04-26 15:35:58'),
(150, 1, 'Системы комфорта, 4 дв.', 'Комфорт', NULL, '/wiring/Seat/Ibiza/comfort_4dr_2014-06.pdf', 'с июня 2014 года', NULL, 0, '2026-04-26 15:35:58'),
(151, 1, 'Системы комфорта, 4 дв.', 'Комфорт', NULL, '/wiring/Seat/Ibiza/comfort_4dr_2009-05.pdf', 'с мая 2009 года', NULL, 0, '2026-04-26 15:35:58'),
(152, 1, 'Системы комфорта, 4 дв.', 'Комфорт', NULL, '/wiring/Seat/Ibiza/comfort_4dr_2009-11.pdf', 'с ноября 2009 года', NULL, 0, '2026-04-26 15:35:58'),
(153, 1, 'Системы комфорта, 4 дв.', 'Комфорт', NULL, '/wiring/Seat/Ibiza/comfort_4dr_2010-11.pdf', 'с ноября 2010 года', NULL, 0, '2026-04-26 15:35:58'),
(154, 1, 'Системы комфорта, 4 дв.', 'Комфорт', NULL, '/wiring/Seat/Ibiza/comfort_4dr_2012-11.pdf', 'с ноября 2012 года', NULL, 0, '2026-04-26 15:35:58'),
(155, 1, 'Системы комфорта, 4 дв.', 'Комфорт', NULL, '/wiring/Seat/Ibiza/comfort_4dr_2013-11.pdf', 'с ноября 2013 года', NULL, 0, '2026-04-26 15:35:58'),
(156, 1, 'Системы комфорта, 4 дв.', 'Комфорт', NULL, '/wiring/Seat/Ibiza/comfort_4dr_2008-09.pdf', 'с сентября 2008 года', NULL, 0, '2026-04-26 15:35:58'),
(157, 1, 'Системы комфорта, 4 дв.', 'Комфорт', NULL, '/wiring/Seat/Ibiza/comfort_4dr_2008-02.pdf', 'с февраля 2008 года', NULL, 0, '2026-04-26 15:35:58'),
(158, 1, 'Системы комфорта, 4 дв.', 'Комфорт', NULL, '/wiring/Seat/Ibiza/comfort_4dr_2010-02.pdf', 'с февраля 2010 года', NULL, 0, '2026-04-26 15:35:58'),
(159, 1, 'Системы комфорта, 4 дв.', 'Комфорт', NULL, '/wiring/Seat/Ibiza/comfort_4dr_2009-01.pdf', 'с января 2009 года', NULL, 0, '2026-04-26 15:35:58'),
(160, 1, 'Универсальный комплект UHV Premium Bluetooth', 'Связь', NULL, '/wiring/Seat/Ibiza/uhv_premium_bluetooth_2008-02.pdf', 'с февраля 2008 года', NULL, 0, '2026-04-26 15:35:58'),
(161, 1, 'Усилитель рулевого управления', 'Рулевое управление', NULL, '/wiring/Seat/Ibiza/power_steering_7l3_2010-01.pdf', 'с января 2010 года', '7L3', 0, '2026-04-26 15:35:58'),
(162, 1, 'Усилитель рулевого управления', 'Рулевое управление', NULL, '/wiring/Seat/Ibiza/power_steering_7l6_2010-06.pdf', 'с июня 2010 года', '7L6', 0, '2026-04-26 15:35:58'),
(163, 1, 'Усилитель рулевого управления', 'Рулевое управление', NULL, '/wiring/Seat/Ibiza/power_steering_2009-05.pdf', 'с мая 2009 года', NULL, 0, '2026-04-26 15:35:58'),
(164, 1, 'Усилитель рулевого управления', 'Рулевое управление', NULL, '/wiring/Seat/Ibiza/power_steering_2012-11.pdf', 'с ноября 2012 года', NULL, 0, '2026-04-26 15:35:58'),
(165, 1, 'Усилитель рулевого управления', 'Рулевое управление', NULL, '/wiring/Seat/Ibiza/power_steering_2008-02.pdf', 'с февраля 2008 года', NULL, 0, '2026-04-26 15:35:58'),
(166, 1, 'Шины CAN и LIN', 'CAN-шины', NULL, '/wiring/Seat/Ibiza/can_bus_7l3_2010-11.pdf', 'с ноября 2010 года', '7L3', 0, '2026-04-26 15:35:58'),
(167, 1, 'Шины CAN и LIN', 'CAN-шины', NULL, '/wiring/Seat/Ibiza/can_bus_7l3_2012-11.pdf', 'с ноября 2012 года', '7L3', 0, '2026-04-26 15:35:58'),
(168, 1, 'Шины CAN и LIN', 'CAN-шины', NULL, '/wiring/Seat/Ibiza/can_bus_7l6_2010-06.pdf', 'с июня 2010 года', '7L6', 0, '2026-04-26 15:35:58'),
(169, 1, 'Шины CAN и LIN', 'CAN-шины', NULL, '/wiring/Seat/Ibiza/can_bus_7l6_2010-11.pdf', 'с ноября 2010 года', '7L6', 0, '2026-04-26 15:35:58'),
(170, 1, 'Шины CAN и LIN', 'CAN-шины', NULL, '/wiring/Seat/Ibiza/can_bus_7l6_7l8_2012-11.pdf', 'с ноября 2012 года', '7L6,7L8', 0, '2026-04-26 15:35:58'),
(171, 1, 'Шины CAN и LIN', 'CAN-шины', NULL, '/wiring/Seat/Ibiza/can_bus_2010-06.pdf', 'с июня 2010 года', NULL, 0, '2026-04-26 15:35:58'),
(172, 1, 'Шины CAN и LIN', 'CAN-шины', NULL, '/wiring/Seat/Ibiza/can_bus_2009-05.pdf', 'с мая 2009 года', NULL, 0, '2026-04-26 15:35:58'),
(173, 1, 'Шины CAN и LIN', 'CAN-шины', NULL, '/wiring/Seat/Ibiza/can_bus_2009-11.pdf', 'с ноября 2009 года', NULL, 0, '2026-04-26 15:35:58'),
(174, 1, 'Шины CAN и LIN', 'CAN-шины', NULL, '/wiring/Seat/Ibiza/can_bus_2008-02.pdf', 'с февраля 2008 года', NULL, 0, '2026-04-26 15:35:58'),
(175, 1, 'Шины CAN и LIN', 'CAN-шины', NULL, '/wiring/Seat/Ibiza/can_bus_2010-02.pdf', 'с февраля 2010 года', NULL, 0, '2026-04-26 15:35:58');

-- --------------------------------------------------------

--
-- Структура таблицы `wmi_codes`
--

CREATE TABLE `wmi_codes` (
  `id` int(11) NOT NULL,
  `wmi` varchar(3) NOT NULL,
  `brand` varchar(100) NOT NULL,
  `country` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Дамп данных таблицы `wmi_codes`
--

INSERT INTO `wmi_codes` (`id`, `wmi`, `brand`, `country`) VALUES
(1, 'VSS', 'SEAT', 'Испания'),
(2, 'WUA', 'Audi', 'Германия'),
(3, 'WAU', 'Audi', 'Германия'),
(4, 'WVW', 'Volkswagen', 'Германия'),
(5, 'WVG', 'Volkswagen', 'Германия'),
(6, 'WV1', 'Volkswagen', 'Германия'),
(7, 'WV2', 'Volkswagen', 'Германия'),
(8, 'WBA', 'BMW', 'Германия'),
(9, 'WBS', 'BMW M', 'Германия'),
(10, 'WDB', 'Mercedes-Benz', 'Германия'),
(11, 'WDD', 'Mercedes-Benz', 'Германия'),
(12, 'WMW', 'MINI', 'Великобритания'),
(13, 'VF1', 'Renault', 'Франция'),
(14, 'VF3', 'Peugeot', 'Франция'),
(15, 'VF7', 'Citroen', 'Франция'),
(16, 'ZFA', 'Fiat', 'Италия'),
(17, 'ZFF', 'Ferrari', 'Италия'),
(18, 'SHS', 'Honda', 'Великобритания'),
(19, 'JHM', 'Honda', 'Япония'),
(20, 'JTD', 'Toyota', 'Япония'),
(21, 'JTK', 'Toyota', 'Япония'),
(22, 'SAL', 'Land Rover', 'Великобритания'),
(23, 'SAJ', 'Jaguar', 'Великобритания'),
(24, 'YS3', 'Saab', 'Швеция'),
(25, 'XTA', 'LADA', 'Россия'),
(26, 'XW8', 'Volkswagen', 'Россия'),
(27, 'TMB', 'Skoda', 'Чехия'),
(28, 'TMP', 'Skoda', 'Чехия'),
(29, 'U5Y', 'Kia', 'Южная Корея'),
(30, 'KNA', 'Kia', 'Южная Корея'),
(31, 'KMH', 'Hyundai', 'Южная Корея'),
(32, 'KMJ', 'Hyundai', 'Южная Корея'),
(33, 'NM0', 'Ford', 'Испания'),
(34, 'WF0', 'Ford', 'Германия'),
(35, 'X9F', 'Ford', 'Россия'),
(36, 'VLS', 'SEAT', 'Испания');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `cars`
--
ALTER TABLE `cars`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `vin` (`vin`);

--
-- Индексы таблицы `configurations`
--
ALTER TABLE `configurations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `car_id` (`car_id`);

--
-- Индексы таблицы `favorites`
--
ALTER TABLE `favorites`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_favorite` (`user_id`,`offer_id`),
  ADD KEY `offer_id` (`offer_id`);

--
-- Индексы таблицы `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `sender_id` (`sender_id`),
  ADD KEY `receiver_id` (`receiver_id`);

--
-- Индексы таблицы `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `buyer_id` (`buyer_id`),
  ADD KEY `offer_id` (`offer_id`);

--
-- Индексы таблицы `parts`
--
ALTER TABLE `parts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `scheme_id` (`scheme_id`),
  ADD KEY `idx_oem` (`oem_number`);

--
-- Индексы таблицы `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `seller_id` (`seller_id`),
  ADD KEY `buyer_id` (`buyer_id`);

--
-- Индексы таблицы `schemes`
--
ALTER TABLE `schemes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `config_id` (`config_id`),
  ADD KEY `system_group_id` (`system_group_id`);

--
-- Индексы таблицы `seller_offers`
--
ALTER TABLE `seller_offers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `seller_id` (`seller_id`),
  ADD KEY `part_id` (`part_id`);

--
-- Индексы таблицы `system_groups`
--
ALTER TABLE `system_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`),
  ADD KEY `parent_id` (`parent_id`);

--
-- Индексы таблицы `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Индексы таблицы `wiring_diagrams`
--
ALTER TABLE `wiring_diagrams`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_wiring_car` (`car_id`),
  ADD KEY `idx_wiring_group` (`system_group`);

--
-- Индексы таблицы `wmi_codes`
--
ALTER TABLE `wmi_codes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `wmi` (`wmi`),
  ADD KEY `idx_wmi` (`wmi`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `cars`
--
ALTER TABLE `cars`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=547;

--
-- AUTO_INCREMENT для таблицы `configurations`
--
ALTER TABLE `configurations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=613;

--
-- AUTO_INCREMENT для таблицы `favorites`
--
ALTER TABLE `favorites`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT для таблицы `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT для таблицы `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT для таблицы `parts`
--
ALTER TABLE `parts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=84;

--
-- AUTO_INCREMENT для таблицы `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT для таблицы `schemes`
--
ALTER TABLE `schemes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=68;

--
-- AUTO_INCREMENT для таблицы `seller_offers`
--
ALTER TABLE `seller_offers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT для таблицы `system_groups`
--
ALTER TABLE `system_groups`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=113;

--
-- AUTO_INCREMENT для таблицы `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT для таблицы `wiring_diagrams`
--
ALTER TABLE `wiring_diagrams`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=176;

--
-- AUTO_INCREMENT для таблицы `wmi_codes`
--
ALTER TABLE `wmi_codes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `configurations`
--
ALTER TABLE `configurations`
  ADD CONSTRAINT `configurations_ibfk_1` FOREIGN KEY (`car_id`) REFERENCES `cars` (`id`) ON DELETE CASCADE;

--
-- Ограничения внешнего ключа таблицы `favorites`
--
ALTER TABLE `favorites`
  ADD CONSTRAINT `favorites_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `favorites_ibfk_2` FOREIGN KEY (`offer_id`) REFERENCES `seller_offers` (`id`);

--
-- Ограничения внешнего ключа таблицы `messages`
--
ALTER TABLE `messages`
  ADD CONSTRAINT `messages_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `messages_ibfk_2` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `messages_ibfk_3` FOREIGN KEY (`receiver_id`) REFERENCES `users` (`id`);

--
-- Ограничения внешнего ключа таблицы `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`buyer_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`offer_id`) REFERENCES `seller_offers` (`id`);

--
-- Ограничения внешнего ключа таблицы `parts`
--
ALTER TABLE `parts`
  ADD CONSTRAINT `parts_ibfk_1` FOREIGN KEY (`scheme_id`) REFERENCES `schemes` (`id`) ON DELETE CASCADE;

--
-- Ограничения внешнего ключа таблицы `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`seller_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`buyer_id`) REFERENCES `users` (`id`);

--
-- Ограничения внешнего ключа таблицы `schemes`
--
ALTER TABLE `schemes`
  ADD CONSTRAINT `schemes_ibfk_1` FOREIGN KEY (`config_id`) REFERENCES `configurations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `schemes_ibfk_2` FOREIGN KEY (`system_group_id`) REFERENCES `system_groups` (`id`);

--
-- Ограничения внешнего ключа таблицы `seller_offers`
--
ALTER TABLE `seller_offers`
  ADD CONSTRAINT `seller_offers_ibfk_1` FOREIGN KEY (`seller_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `seller_offers_ibfk_2` FOREIGN KEY (`part_id`) REFERENCES `parts` (`id`) ON DELETE CASCADE;

--
-- Ограничения внешнего ключа таблицы `system_groups`
--
ALTER TABLE `system_groups`
  ADD CONSTRAINT `system_groups_ibfk_1` FOREIGN KEY (`parent_id`) REFERENCES `system_groups` (`id`) ON DELETE CASCADE;

--
-- Ограничения внешнего ключа таблицы `wiring_diagrams`
--
ALTER TABLE `wiring_diagrams`
  ADD CONSTRAINT `wiring_diagrams_ibfk_1` FOREIGN KEY (`car_id`) REFERENCES `cars` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
