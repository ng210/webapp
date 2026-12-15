-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Gép: 127.0.0.1
-- Létrehozás ideje: 2026. Dec 12. 12:42
-- Kiszolgáló verziója: 10.4.32-MariaDB
-- PHP verzió: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Adatbázis: `advent`
--
DROP DATABASE IF EXISTS advent;
CREATE DATABASE advent;
USE advent;
-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `answers`
--

CREATE TABLE `answers` (
  `id` int(11) NOT NULL,
  `registration_id` int(11) NOT NULL,
  `question_id` int(11) NOT NULL,
  `answer` text NOT NULL,
  `submitted_at` datetime NOT NULL DEFAULT current_timestamp(),
  `admin_evaluation` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- A tábla adatainak kiíratása `answers`
--

INSERT INTO `answers` (`id`, `registration_id`, `question_id`, `answer`, `submitted_at`, `admin_evaluation`) VALUES
(8, 8, 52, 'A golden button', '2026-11-30 09:32:54', 0),
(9, 10, 52, 'A silver coin', '2026-11-30 09:34:00', 0),
(10, 9, 52, 'A small silver bell', '2026-11-30 09:34:45', 0),
(11, 15, 52, 'A silver coin', '2026-11-30 12:37:31', 0),
(12, 16, 52, 'A silver coin', '2026-11-30 12:38:46', 0),
(13, 17, 52, 'A silver coin', '2026-11-30 12:39:16', 0),
(14, 18, 13, 'Im Elsass (eine Region zwischen Deutschland und Frankreich)', '2026-11-30 12:40:26', 0),
(15, 19, 13, 'Im Elsass (eine Region zwischen Deutschland und Frankreich)', '2026-11-30 12:40:33', 0),
(16, 21, 52, 'A small silver bell', '2026-11-30 13:29:30', 0),
(17, 24, 52, 'A silver coin', '2026-11-30 13:32:48', 0),
(18, 20, 52, 'A silver coin', '2026-11-30 13:33:04', 0),
(19, 25, 52, 'A golden button', '2026-11-30 13:33:18', 0),
(20, 22, 52, 'A silver coin', '2026-11-30 13:33:40', 0),
(21, 26, 13, 'Im Elsass (eine Region zwischen Deutschland und Frankreich)', '2026-11-30 13:33:54', 0),
(22, 23, 52, 'A silver coin', '2026-11-30 13:35:02', 0),
(23, 27, 13, 'In England', '2026-11-30 13:36:56', 0),
(24, 28, 52, 'A silver coin', '2026-11-30 13:38:42', 0),
(25, 29, 52, 'A silver coin', '2026-11-30 13:38:42', 0),
(26, 30, 13, 'Im Elsass (eine Region zwischen Deutschland und Frankreich)', '2026-11-30 13:40:22', 0),
(27, 31, 52, 'A silver coin', '2026-11-30 16:38:16', 0),
(28, 32, 13, 'Im Elsass (eine Region zwischen Deutschland und Frankreich)', '2026-11-30 17:07:32', 0),
(29, 3, 13, 'Im Elsass (eine Region zwischen Deutschland und Frankreich)', '2026-11-30 17:25:14', 0),
(30, 33, 52, 'A silver coin', '2026-11-30 17:25:58', 0),
(31, 34, 13, 'Im Elsass (eine Region zwischen Deutschland und Frankreich)', '2026-11-30 19:02:04', 0),
(32, 35, 14, 'Kerzen', '2026-12-01 06:37:46', 0),
(33, 31, 53, 'To enjoy a small surprise, a paper crown, a joke and a bang', '2026-12-01 06:42:17', 0),
(34, 34, 14, 'Eiszapfen', '2026-12-01 07:04:21', 0),
(35, 26, 14, 'Eiszapfen', '2026-12-01 07:24:00', 0),
(36, 24, 53, 'To enjoy a small surprise, a paper crown, a joke and a bang', '2026-12-01 07:24:49', 0),
(37, 15, 53, 'To enjoy a small surprise, a paper crown, a joke and a bang', '2026-12-01 07:25:35', 0),
(38, 18, 14, 'Eiszapfen', '2026-12-01 07:27:10', 0),
(39, 20, 53, 'To enjoy a small surprise, a paper crown, a joke and a bang', '2026-12-01 07:34:48', 0),
(40, 16, 53, 'To enjoy a small surprise, a paper crown, a joke and a bang', '2026-12-01 08:37:20', 0),
(41, 21, 53, 'To enjoy a small surprise, a paper crown, a joke and a bang', '2026-12-01 08:37:59', 0),
(42, 19, 14, 'Eiszapfen', '2026-12-01 08:38:09', 0),
(43, 22, 53, 'To enjoy a small surprise, a paper crown, a joke and a bang', '2026-12-01 08:38:37', 0),
(44, 25, 53, 'To announce the beginning of Christmas dinner', '2026-12-01 08:40:05', 0),
(45, 27, 14, 'Sterne', '2026-12-01 08:41:49', 0),
(46, 36, 53, 'To announce the beginning of Christmas dinner', '2026-12-01 08:42:38', 0),
(47, 37, 53, 'To announce the beginning of Christmas dinner', '2026-12-01 08:43:56', 0),
(48, 5, 14, 'Eiszapfen', '2026-12-01 08:47:13', 0),
(49, 38, 14, 'Eiszapfen', '2026-12-01 08:47:15', 0),
(50, 41, 53, 'To make a wish for the New Year', '2026-12-01 09:16:14', 0),
(51, 39, 53, 'To announce the beginning of Christmas dinner', '2026-12-01 09:16:31', 0),
(52, 40, 53, 'To enjoy a small surprise, a paper crown, a joke and a bang', '2026-12-01 09:16:52', 0),
(53, 42, 14, 'Eiszapfen', '2026-12-01 09:17:02', 0),
(54, 44, 14, 'Kerzen', '2026-12-01 09:17:12', 0),
(55, 43, 14, 'Eiszapfen', '2026-12-01 09:17:15', 0),
(56, 45, 14, 'Eiszapfen', '2026-12-01 09:18:03', 0),
(57, 46, 14, 'Eiszapfen', '2026-12-01 09:18:26', 0),
(58, 49, 14, 'Eiszapfen', '2026-12-01 09:18:50', 0),
(59, 50, 53, 'To enjoy a small surprise, a paper crown, a joke and a bang', '2026-12-01 09:19:56', 0),
(60, 48, 53, 'To enjoy a small surprise, a paper crown, a joke and a bang', '2026-12-01 09:19:57', 0),
(61, 47, 53, 'To enjoy a small surprise, a paper crown, a joke and a bang', '2026-12-01 09:19:58', 0),
(62, 52, 53, 'To enjoy a small surprise, a paper crown, a joke and a bang', '2026-12-01 09:23:55', 0),
(63, 51, 14, 'Eiszapfen', '2026-12-01 09:24:59', 0),
(64, 53, 14, 'Eiszapfen', '2026-12-01 09:25:17', 0),
(65, 55, 53, 'To enjoy a small surprise, a paper crown, a joke and a bang', '2026-12-01 09:32:29', 0),
(66, 10, 53, 'To enjoy a small surprise, a paper crown, a joke and a bang', '2026-12-01 09:32:43', 0),
(67, 54, 14, 'Eiszapfen', '2026-12-01 09:32:49', 0),
(68, 58, 14, 'Eiszapfen', '2026-12-01 09:34:06', 0),
(69, 59, 53, 'To enjoy a small surprise, a paper crown, a joke and a bang', '2026-12-01 09:34:17', 0),
(70, 60, 14, 'Eiszapfen', '2026-12-01 09:34:17', 0),
(71, 57, 14, 'Kerzen', '2026-12-01 09:34:40', 0),
(72, 3, 14, 'Eiszapfen', '2026-12-01 09:48:28', 0),
(73, 61, 53, 'To enjoy a small surprise, a paper crown, a joke and a bang', '2026-12-01 09:57:07', 0),
(74, 62, 14, 'Eiszapfen', '2026-12-01 10:14:36', 0),
(75, 63, 14, 'Kerzen', '2026-12-01 11:10:13', 0),
(76, 64, 14, 'Eiszapfen', '2026-12-01 21:35:37', 0),
(77, 2, 15, 'Am 6. Dezember, der Krampus', '2026-12-02 06:09:45', 0),
(78, 39, 54, 'It gradually replaced goose as a popular festive dish.', '2026-12-02 06:25:30', 0),
(79, 52, 54, 'It gradually replaced goose as a popular festive dish.', '2026-12-02 06:34:37', 0),
(80, 31, 54, 'It gradually replaced goose as a popular festive dish.', '2026-12-02 06:34:46', 0),
(81, 53, 15, 'Am 6. Dezember, der Krampus', '2026-12-02 06:37:23', 0),
(82, 35, 15, 'Am 6. Dezember, der Krampus', '2026-12-02 06:56:55', 0),
(83, 64, 15, 'Am 6. Dezember, der Krampus', '2026-12-02 07:03:38', 0),
(84, 40, 54, 'It gradually replaced goose as a popular festive dish.', '2026-12-02 07:26:57', 0),
(85, 45, 15, 'Am 6. Dezember, der Krampus', '2026-12-02 07:28:23', 0),
(86, 3, 15, 'Am 6. Dezember, der Krampus', '2026-12-02 07:28:53', 0),
(87, 65, 54, 'It was introduced as a Christmas tradition by Queen Victoria.', '2026-12-02 07:44:28', 0),
(88, 48, 54, 'It gradually replaced goose as a popular festive dish.', '2026-12-02 07:45:11', 0),
(89, 42, 15, 'Am 6. Dezember, der Krampus', '2026-12-02 08:16:51', 0),
(90, 49, 15, 'Am 6. Dezember, der Krampus', '2026-12-02 08:16:56', 0),
(91, 47, 54, 'It gradually replaced goose as a popular festive dish.', '2026-12-02 08:17:38', 0),
(92, 50, 54, 'It gradually replaced goose as a popular festive dish.', '2026-12-02 08:17:44', 0),
(93, 18, 15, 'Am 6. Dezember, der Krampus', '2026-12-02 08:27:07', 0),
(94, 15, 54, 'It gradually replaced goose as a popular festive dish.', '2026-12-02 08:28:41', 0),
(95, 62, 15, 'Am 6. Dezember, der Krampus', '2026-12-02 09:16:32', 0),
(96, 20, 54, 'It was introduced as a Christmas tradition by Queen Victoria.', '2026-12-02 10:25:56', 0),
(97, 33, 54, 'It was originally brought to Britain by the Romans.', '2026-12-02 10:34:54', 0),
(98, 22, 54, 'It gradually replaced goose as a popular festive dish.', '2026-12-02 10:41:49', 0),
(99, 66, 54, 'It was introduced as a Christmas tradition by Queen Victoria.', '2026-12-02 10:43:02', 0),
(100, 71, 15, 'Am 6. Dezember, der Krampus', '2026-12-02 10:43:42', 0),
(101, 67, 54, 'It was introduced as a Christmas tradition by Queen Victoria.', '2026-12-02 10:43:49', 0),
(102, 68, 15, 'Am 6. Dezember, der Krampus', '2026-12-02 10:43:58', 0),
(103, 73, 15, 'Am 6. Dezember, der Krampus', '2026-12-02 10:44:40', 0),
(104, 34, 15, 'Am 6. Dezember, der Krampus', '2026-12-02 10:44:54', 0),
(105, 72, 15, 'Am 6. Dezember, der Krampus', '2026-12-02 10:45:25', 0),
(106, 69, 15, 'Am 6. Dezember, der Krampus', '2026-12-02 10:45:40', 0),
(107, 74, 15, 'Am 6. Dezember, der Krampus', '2026-12-02 10:46:20', 0),
(108, 75, 54, 'It gradually replaced goose as a popular festive dish.', '2026-12-02 10:46:23', 0),
(109, 76, 54, 'It gradually replaced goose as a popular festive dish.', '2026-12-02 10:46:50', 0),
(110, 77, 54, 'It gradually replaced goose as a popular festive dish.', '2026-12-02 10:46:56', 0),
(111, 78, 15, 'Am 6. Dezember, der Krampus', '2026-12-02 10:50:52', 0),
(112, 83, 15, 'Am 6. Dezember, der Krampus', '2026-12-02 11:26:48', 0),
(113, 80, 15, 'Am 6. Dezember, der Krampus', '2026-12-02 11:27:08', 0),
(114, 81, 15, 'Am 6. Dezember, der Krampus', '2026-12-02 11:27:14', 0),
(115, 85, 15, 'Am 6. Dezember, der Krampus', '2026-12-02 11:27:22', 0),
(116, 86, 15, 'Am 6. Januar, der Weihnachtsmann', '2026-12-02 11:27:26', 0),
(117, 84, 15, 'Am 6. Dezember, der Krampus', '2026-12-02 11:27:39', 0),
(118, 88, 15, 'Am 6. Dezember, der Krampus', '2026-12-02 11:27:47', 0),
(119, 89, 54, 'It gradually replaced goose as a popular festive dish.', '2026-12-02 11:28:02', 0),
(120, 87, 15, 'Am 6. Dezember, der Krampus', '2026-12-02 11:28:19', 0),
(121, 90, 54, 'It became popular as a more affordable alternative to beef.', '2026-12-02 11:28:40', 0),
(122, 91, 54, 'It became popular as a more affordable alternative to beef.', '2026-12-02 11:29:22', 0),
(123, 82, 54, 'It was introduced as a Christmas tradition by Queen Victoria.', '2026-12-02 11:29:38', 0),
(124, 92, 54, 'It was introduced as a Christmas tradition by Queen Victoria.', '2026-12-02 11:30:02', 0),
(125, 46, 15, 'Am 6. Dezember, der Krampus', '2026-12-02 14:56:23', 0),
(126, 43, 15, 'Am 6. Dezember, der Krampus', '2026-12-02 17:59:26', 0),
(127, 21, 54, 'It gradually replaced goose as a popular festive dish.', '2026-12-02 18:19:48', 0),
(128, 25, 54, 'It gradually replaced goose as a popular festive dish.', '2026-12-02 20:04:09', 0),
(129, 27, 15, 'Am 6. Dezember, der Krampus', '2026-12-02 20:04:39', 0),
(130, 96, 54, 'It gradually replaced goose as a popular festive dish.', '2026-12-02 21:06:50', 0),
(131, 97, 15, 'Am 6. Dezember, der Krampus', '2026-12-02 21:09:25', 0),
(132, 75, 55, 'Giving gifts or money to servants, workers and people in need', '2026-12-03 06:02:58', 0),
(133, 68, 16, 'Wenn die Zweige an Weihnachten blühen, bringen sie Glück.', '2026-12-03 06:04:00', 0),
(134, 31, 55, 'Giving gifts or money to servants, workers and people in need', '2026-12-03 06:15:04', 0),
(135, 49, 16, 'Wenn die Zweige an Weihnachten blühen, bringen sie Glück.', '2026-12-03 07:17:21', 0),
(136, 42, 16, 'Wenn die Zweige an Weihnachten blühen, bringen sie Glück.', '2026-12-03 07:17:45', 0),
(137, 47, 55, 'Giving gifts or money to servants, workers and people in need', '2026-12-03 07:18:09', 0),
(138, 50, 55, 'Giving gifts or money to servants, workers and people in need', '2026-12-03 07:18:10', 0),
(139, 41, 55, 'Giving gifts or money to servants, workers and people in need', '2026-12-03 07:26:26', 0),
(140, 44, 16, 'Man macht daraus einen Tee.', '2026-12-03 07:27:01', 0),
(141, 78, 16, 'Wenn die Zweige an Weihnachten blühen, bringen sie Glück.', '2026-12-03 07:29:39', 0),
(142, 69, 16, 'Wenn die Zweige an Weihnachten blühen, bringen sie Glück.', '2026-12-03 07:31:29', 0),
(143, 48, 55, 'Giving gifts or money to servants, workers and people in need', '2026-12-03 08:17:49', 0),
(144, 96, 55, 'Giving gifts or money to servants, workers and people in need', '2026-12-03 08:18:08', 0),
(145, 43, 16, 'Wenn die Zweige an Weihnachten blühen, bringen sie Glück.', '2026-12-03 08:18:21', 0),
(146, 97, 16, 'Wenn die Zweige an Weihnachten blühen, bringen sie Glück.', '2026-12-03 08:18:33', 0),
(147, 3, 16, 'Wenn die Zweige an Weihnachten blühen, bringen sie Glück.', '2026-12-03 08:35:40', 0),
(148, 33, 55, 'Giving gifts or money to servants, workers and people in need', '2026-12-03 08:38:00', 0),
(149, 35, 16, 'Wenn die Zweige an Weihnachten blühen, bringen sie Glück.', '2026-12-03 09:19:26', 0),
(150, 15, 55, 'Giving gifts or money to servants, workers and people in need', '2026-12-03 09:20:20', 0),
(151, 18, 16, 'Wenn die Zweige an Weihnachten blühen, bringen sie Glück.', '2026-12-03 09:22:57', 0),
(152, 37, 55, 'Giving gifts or money to servants, workers and people in need', '2026-12-03 09:24:22', 0),
(153, 34, 16, 'Wenn die Zweige an Weihnachten blühen, bringen sie Glück.', '2026-12-03 09:59:38', 0),
(154, 62, 16, 'Wenn die Zweige an Weihnachten blühen, bringen sie Glück.', '2026-12-03 11:09:17', 0),
(155, 40, 55, 'Giving gifts or money to servants, workers and people in need', '2026-12-03 11:09:18', 0),
(156, 52, 55, 'Giving gifts or money to servants, workers and people in need', '2026-12-03 11:09:31', 0),
(157, 45, 16, 'Wenn die Zweige an Weihnachten blühen, bringen sie Glück.', '2026-12-03 11:10:03', 0),
(158, 53, 16, 'Wenn die Zweige an Weihnachten blühen, bringen sie Glück.', '2026-12-03 11:10:39', 0),
(159, 46, 16, 'Wenn die Zweige an Weihnachten blühen, bringen sie Glück.', '2026-12-03 11:12:48', 0),
(160, 98, 55, 'Giving gifts or money to servants, workers and people in need', '2026-12-03 11:28:27', 0),
(161, 99, 16, 'Wenn die Zweige an Weihnachten blühen, bringen sie Glück.', '2026-12-03 12:03:33', 0),
(162, 5, 16, 'Wenn die Zweige an Weihnachten blühen, bringen sie Glück.', '2026-12-03 12:12:56', 0),
(163, 81, 16, 'Sie sind ein Geschenk für den Nikolaus.', '2026-12-03 15:43:33', 0),
(164, 100, 16, 'Wenn die Zweige an Weihnachten blühen, bringen sie Glück.', '2026-12-03 16:42:54', 0),
(165, 101, 16, 'Wenn die Zweige an Weihnachten blühen, bringen sie Glück.', '2026-12-03 17:59:58', 0),
(166, 72, 16, 'Wenn die Zweige an Weihnachten blühen, bringen sie Glück.', '2026-12-03 18:19:33', 0),
(167, 76, 55, 'Giving gifts or money to servants, workers and people in need', '2026-12-03 18:21:25', 0),
(168, 63, 16, 'Wenn die Zweige an Weihnachten blühen, bringen sie Glück.', '2026-12-03 18:55:06', 0),
(169, 20, 55, 'Giving gifts or money to servants, workers and people in need', '2026-12-03 19:14:55', 0),
(170, 62, 17, 'Aus Dresden – wie das Jesuskind in weißen Tüchern', '2026-12-04 06:06:57', 0),
(171, 81, 17, 'Aus Dresden – wie das Jesuskind in weißen Tüchern', '2026-12-04 06:25:36', 0),
(172, 43, 17, 'Aus Dresden – wie das Jesuskind in weißen Tüchern', '2026-12-04 07:26:05', 0),
(173, 42, 17, 'Aus Dresden – wie das Jesuskind in weißen Tüchern', '2026-12-04 07:26:05', 0),
(174, 49, 17, 'Aus Dresden – wie das Jesuskind in weißen Tüchern', '2026-12-04 07:26:06', 0),
(175, 41, 56, 'Apple crumble', '2026-12-04 07:26:21', 0),
(176, 48, 56, 'Christmas pudding', '2026-12-04 07:26:42', 0),
(177, 50, 56, 'Christmas pudding', '2026-12-04 07:26:44', 0),
(178, 47, 56, 'Christmas pudding', '2026-12-04 07:26:45', 0),
(179, 44, 17, 'Aus Dresden – wie das Jesuskind in weißen Tüchern', '2026-12-04 07:27:32', 0),
(180, 40, 56, 'Christmas pudding', '2026-12-04 07:29:07', 0),
(181, 45, 17, 'Aus Dresden – wie das Jesuskind in weißen Tüchern', '2026-12-04 07:30:24', 0),
(182, 69, 17, 'Aus Dresden – wie das Jesuskind in weißen Tüchern', '2026-12-04 07:32:32', 0),
(183, 102, 56, 'Sticky toffee pudding', '2026-12-04 07:32:45', 0),
(184, 18, 17, 'Aus Dresden – wie das Jesuskind in weißen Tüchern', '2026-12-04 07:42:04', 0),
(185, 15, 56, 'Christmas pudding', '2026-12-04 07:42:45', 0),
(186, 3, 17, 'Aus Dresden – wie das Jesuskind in weißen Tüchern', '2026-12-04 07:45:41', 0),
(187, 75, 56, 'Christmas pudding', '2026-12-04 07:50:21', 0),
(188, 68, 17, 'Aus Dresden – wie das Jesuskind in weißen Tüchern', '2026-12-04 07:51:11', 0),
(189, 78, 17, 'Aus Dresden – wie das Jesuskind in weißen Tüchern', '2026-12-04 08:15:21', 0),
(190, 53, 17, 'Aus Dresden – wie das Jesuskind in weißen Tüchern', '2026-12-04 09:13:49', 0),
(191, 52, 56, 'Christmas pudding', '2026-12-04 09:14:52', 0),
(192, 88, 17, 'Aus Dresden – wie das Jesuskind in weißen Tüchern', '2026-12-04 09:18:54', 0),
(193, 35, 17, 'Aus Berlin – wie ein Stern', '2026-12-04 09:21:22', 0),
(194, 31, 56, 'Christmas pudding', '2026-12-04 09:25:40', 0),
(195, 99, 17, 'Aus Dresden – wie das Jesuskind in weißen Tüchern', '2026-12-04 09:28:06', 0),
(196, 20, 56, 'Christmas pudding', '2026-12-04 09:35:34', 0),
(197, 103, 17, 'Aus Dresden – wie das Jesuskind in weißen Tüchern', '2026-12-04 09:39:36', 0),
(198, 76, 56, 'Christmas pudding', '2026-12-04 10:09:36', 0),
(199, 72, 17, 'Aus München – wie ein hoher Berg', '2026-12-04 10:10:51', 0),
(200, 101, 17, 'Aus Dresden – wie das Jesuskind in weißen Tüchern', '2026-12-04 10:19:51', 0),
(201, 21, 56, 'Christmas pudding', '2026-12-04 10:26:54', 0),
(202, 46, 17, 'Aus Dresden – wie das Jesuskind in weißen Tüchern', '2026-12-04 11:27:08', 0),
(203, 63, 17, 'Aus Hamburg – wie ein Schiff', '2026-12-04 11:27:59', 0),
(204, 105, 56, 'Apple crumble', '2026-12-04 11:28:59', 0),
(205, 104, 56, 'Christmas pudding', '2026-12-04 11:29:00', 0),
(206, 106, 17, 'Aus Dresden – wie das Jesuskind in weißen Tüchern', '2026-12-04 11:29:40', 0),
(207, 107, 17, 'Aus Hamburg – wie ein Schiff', '2026-12-04 11:30:03', 0),
(208, 34, 17, 'Aus Dresden – wie das Jesuskind in weißen Tüchern', '2026-12-04 12:50:45', 0),
(209, 5, 17, 'Aus Dresden – wie das Jesuskind in weißen Tüchern', '2026-12-04 20:03:21', 0),
(210, 64, 17, 'Aus Dresden – wie das Jesuskind in weißen Tüchern', '2026-12-04 21:54:35', 0),
(211, 31, 57, 'To deliver a Christmas message to the nation and the Commonwealth', '2026-12-07 06:16:02', 0),
(212, 99, 18, 'Aus dem Erzgebirge – den Eingang zu einem Bergwerk', '2026-12-07 06:18:01', 0),
(213, 64, 18, 'Aus dem Erzgebirge – den Eingang zu einem Bergwerk', '2026-12-07 06:26:48', 0),
(214, 51, 18, 'Aus dem Erzgebirge – den Eingang zu einem Bergwerk', '2026-12-07 09:11:26', 0),
(215, 62, 18, 'Aus dem Erzgebirge – den Eingang zu einem Bergwerk', '2026-12-07 09:23:33', 0),
(216, 102, 57, 'To deliver a Christmas message to the nation and the Commonwealth', '2026-12-07 09:24:18', 0),
(217, 78, 18, 'Aus dem Erzgebirge – den Eingang zu einem Bergwerk', '2026-12-07 09:26:48', 0),
(218, 53, 18, 'Aus dem Erzgebirge – den Eingang zu einem Bergwerk', '2026-12-07 10:14:55', 0),
(219, 52, 57, 'To deliver a Christmas message to the nation and the Commonwealth', '2026-12-07 10:15:24', 0),
(220, 81, 18, 'Aus dem Erzgebirge – den Eingang zu einem Bergwerk', '2026-12-07 11:24:49', 0),
(221, 82, 57, 'To deliver a Christmas message to the nation and the Commonwealth', '2026-12-07 11:51:46', 0),
(222, 43, 18, 'Aus dem Erzgebirge – den Eingang zu einem Bergwerk', '2026-12-07 12:06:03', 0),
(223, 49, 18, 'Aus dem Erzgebirge – den Eingang zu einem Bergwerk', '2026-12-07 12:06:04', 0),
(224, 48, 57, 'To deliver a Christmas message to the nation and the Commonwealth', '2026-12-07 12:06:46', 0),
(225, 50, 57, 'To deliver a Christmas message to the nation and the Commonwealth', '2026-12-07 12:06:51', 0),
(226, 35, 18, 'Aus Bayern – ein großes Stadttor', '2026-12-07 12:19:34', 0),
(227, 3, 18, 'Aus dem Erzgebirge – den Eingang zu einem Bergwerk', '2026-12-07 14:22:01', 0),
(228, 97, 18, 'Aus dem Erzgebirge – den Eingang zu einem Bergwerk', '2026-12-07 16:30:00', 0),
(229, 42, 18, 'Aus dem Erzgebirge – den Eingang zu einem Bergwerk', '2026-12-07 16:30:04', 0),
(230, 96, 57, 'To deliver a Christmas message to the nation and the Commonwealth', '2026-12-07 16:30:47', 0),
(231, 47, 57, 'To deliver a Christmas message to the nation and the Commonwealth', '2026-12-07 16:30:48', 0),
(232, 46, 18, 'Aus dem Erzgebirge – den Eingang zu einem Bergwerk', '2026-12-07 18:12:29', 0),
(233, 101, 18, 'Aus dem Erzgebirge – den Eingang zu einem Bergwerk', '2026-12-07 20:53:28', 0),
(234, 31, 58, 'Comic family shows involving audience participation, music and exaggerated characters', '2026-12-08 06:30:14', 0),
(235, 99, 19, 'Könige, Soldaten und Polizisten', '2026-12-08 06:35:01', 0),
(236, 76, 58, 'Comic family shows involving audience participation, music and exaggerated characters', '2026-12-08 06:58:27', 0),
(237, 72, 19, 'Bäcker und Köche', '2026-12-08 06:59:47', 0),
(238, 5, 19, 'Könige, Soldaten und Polizisten', '2026-12-08 07:35:41', 0),
(239, 102, 58, 'Comic family shows involving audience participation, music and exaggerated characters', '2026-12-08 09:28:38', 0),
(240, 62, 19, 'Könige, Soldaten und Polizisten', '2026-12-08 09:29:14', 0),
(241, 48, 58, 'Comic family shows involving audience participation, music and exaggerated characters', '2026-12-08 10:02:15', 0),
(242, 43, 19, 'Könige, Soldaten und Polizisten', '2026-12-08 10:03:08', 0),
(243, 42, 19, 'Könige, Soldaten und Polizisten', '2026-12-08 10:03:43', 0),
(244, 47, 58, 'Comic family shows involving audience participation, music and exaggerated characters', '2026-12-08 10:04:08', 0),
(245, 110, 58, 'Comic family shows involving audience participation, music and exaggerated characters', '2026-12-08 10:05:04', 0),
(246, 111, 19, 'Könige, Soldaten und Polizisten', '2026-12-08 10:05:30', 0),
(247, 3, 19, 'Könige, Soldaten und Polizisten', '2026-12-08 10:14:26', 0),
(248, 33, 58, 'Silent performances in which actors never speak', '2026-12-08 10:21:51', 0),
(249, 18, 19, 'Könige, Soldaten und Polizisten', '2026-12-08 11:09:29', 0),
(250, 15, 58, 'Comic family shows involving audience participation, music and exaggerated characters', '2026-12-08 11:12:04', 0),
(251, 78, 19, 'Könige, Soldaten und Polizisten', '2026-12-08 15:48:46', 0),
(252, 34, 19, 'Könige, Soldaten und Polizisten', '2026-12-08 16:20:04', 0),
(253, 35, 19, 'Könige, Soldaten und Polizisten', '2026-12-08 16:37:28', 0),
(254, 31, 59, 'An angel or a star', '2026-12-09 06:20:51', 0),
(255, 99, 20, 'In den USA', '2026-12-09 06:23:14', 0),
(256, 62, 20, 'In den USA', '2026-12-09 08:50:54', 0),
(257, 49, 20, 'In den USA', '2026-12-09 08:50:56', 0),
(258, 42, 20, 'In den USA', '2026-12-09 08:51:10', 0),
(259, 102, 59, 'An angel or a star', '2026-12-09 08:51:33', 0),
(260, 50, 59, 'An angel or a star', '2026-12-09 08:51:45', 0),
(261, 97, 20, 'In den USA', '2026-12-09 08:51:56', 0),
(262, 47, 59, 'An angel or a star', '2026-12-09 08:51:59', 0),
(263, 96, 59, 'An angel or a star', '2026-12-09 08:52:36', 0),
(264, 43, 20, 'In den USA', '2026-12-09 08:52:38', 0),
(265, 48, 59, 'An angel or a star', '2026-12-09 08:53:00', 0),
(266, 35, 20, 'In den USA', '2026-12-09 09:13:18', 0),
(267, 18, 20, 'In den USA', '2026-12-09 09:13:29', 0),
(268, 15, 59, 'An angel or a star', '2026-12-09 09:14:40', 0),
(269, 112, 20, 'In den USA', '2026-12-09 09:17:50', 0),
(270, 78, 20, 'In den USA', '2026-12-09 09:27:18', 0),
(271, 3, 20, 'In den USA', '2026-12-09 09:38:07', 0),
(272, 33, 59, 'An angel or a star', '2026-12-09 09:42:38', 0),
(273, 5, 20, 'In den USA', '2026-12-09 09:51:03', 0),
(274, 34, 20, 'In den USA', '2026-12-09 09:51:19', 0),
(275, 51, 20, 'In den USA', '2026-12-09 10:15:48', 0),
(276, 20, 59, 'An angel or a star', '2026-12-09 10:34:08', 0),
(277, 76, 59, 'An angel or a star', '2026-12-09 18:21:21', 0),
(278, 72, 20, 'In den USA', '2026-12-09 18:25:16', 0),
(279, 101, 20, 'In den USA', '2026-12-09 20:04:00', 0),
(280, 31, 60, 'A mixture of dried fruits, spices and sometimes alcohol', '2026-12-10 07:14:58', 0),
(281, 99, 21, 'Aus Indien', '2026-12-10 07:27:14', 1),
(282, 50, 60, 'A mixture of dried fruits, spices and sometimes alcohol', '2026-12-10 08:29:05', 0),
(283, 49, 21, 'Feuerzangenbowle', '2026-12-10 08:30:22', 1),
(284, 110, 60, 'A mixture of dried fruits, spices and sometimes alcohol', '2026-12-10 08:34:54', 0),
(285, 111, 21, 'Feuerzangenbowle', '2026-12-10 08:37:22', 1),
(286, 34, 21, 'Feuerzangenbowle', '2026-12-10 08:41:54', 1),
(287, 113, 60, 'Minced beef and vegetables', '2026-12-10 09:25:24', 0),
(288, 5, 21, 'Aus Indien', '2026-12-10 10:21:03', 1),
(289, 51, 21, 'Aus Indien', '2026-12-10 10:29:37', 1),
(290, 46, 21, 'Feuerzangenbowle', '2026-12-10 11:33:04', 1),
(291, 76, 60, 'A mixture of dried fruits, spices and sometimes alcohol', '2026-12-10 12:10:29', 0),
(292, 72, 21, 'Aus Italien', '2026-12-10 12:12:44', 0),
(293, 20, 60, 'A mixture of dried fruits, spices and sometimes alcohol', '2026-12-10 12:40:39', 0),
(294, 43, 21, 'Aus Indien', '2026-12-10 14:01:45', 1),
(295, 48, 60, 'A mixture of dried fruits, spices and sometimes alcohol', '2026-12-10 14:02:30', 0),
(296, 3, 21, 'Aus Indien', '2026-12-10 14:53:32', 1),
(297, 62, 21, 'Aus Indien', '2026-12-10 18:28:44', 1),
(298, 102, 60, 'A mixture of dried fruits, spices and sometimes alcohol', '2026-12-10 18:29:18', 0),
(299, 35, 21, 'Aus Schweden', '2026-12-10 20:08:53', 0),
(300, 78, 21, 'Aus Indien', '2026-12-10 20:24:46', 1),
(301, 62, 22, 'In Birmingham („Frankfurt Christmas Market“)', '2026-12-11 06:24:34', 0),
(302, 102, 61, 'It is a romantic tradition in which people exchange a kiss.', '2026-12-11 06:25:11', 0),
(303, 31, 61, 'It is a romantic tradition in which people exchange a kiss.', '2026-12-11 06:34:59', 0),
(304, 99, 22, 'In Birmingham („Frankfurt Christmas Market“)', '2026-12-11 06:37:28', 0),
(305, 49, 22, 'In Birmingham („Frankfurt Christmas Market“)', '2026-12-11 06:59:51', 0),
(306, 50, 61, 'It is a romantic tradition in which people exchange a kiss.', '2026-12-11 07:00:51', 0),
(307, 18, 22, 'In Birmingham („Frankfurt Christmas Market“)', '2026-12-11 07:40:10', 0),
(308, 15, 61, 'It is a romantic tradition in which people exchange a kiss.', '2026-12-11 07:40:56', 0),
(309, 42, 22, 'In Birmingham („Frankfurt Christmas Market“)', '2026-12-11 08:27:00', 0),
(310, 47, 61, 'It is a romantic tradition in which people exchange a kiss.', '2026-12-11 08:27:30', 0),
(311, 96, 61, 'It is a romantic tradition in which people exchange a kiss.', '2026-12-11 08:27:33', 0),
(312, 43, 22, 'In Birmingham („Frankfurt Christmas Market“)', '2026-12-11 08:27:38', 0),
(313, 48, 61, 'It is a romantic tradition in which people exchange a kiss.', '2026-12-11 08:29:17', 0),
(314, 78, 22, 'In Birmingham („Frankfurt Christmas Market“)', '2026-12-11 08:36:36', 0),
(315, 34, 22, 'In Birmingham („Frankfurt Christmas Market“)', '2026-12-11 08:41:48', 0),
(316, 20, 61, 'It symbolises good luck in business.', '2026-12-11 09:36:08', 0),
(317, 51, 22, 'In Birmingham („Frankfurt Christmas Market“)', '2026-12-11 10:02:09', 0),
(318, 76, 61, 'It is believed to bring good health.', '2026-12-11 10:28:47', 0),
(319, 72, 22, 'In Birmingham („Frankfurt Christmas Market“)', '2026-12-11 10:30:21', 0),
(320, 35, 22, 'In Birmingham („Frankfurt Christmas Market“)', '2026-12-11 11:01:56', 0);

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `games`
--

CREATE TABLE `games` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `asset_path` varchar(100) DEFAULT NULL,
  `publish_question` int(11) NOT NULL DEFAULT 6,
  `deadline_delay` int(11) NOT NULL DEFAULT 16,
  `publish_correct_answers` tinyint(1) NOT NULL DEFAULT 1,
  `publish_answer_delay` int(11) NOT NULL DEFAULT 0,
  `registration_mode` varchar(30) NOT NULL DEFAULT 'on_login',
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- A tábla adatainak kiíratása `games`
--

INSERT INTO `games` (`id`, `name`, `description`, `asset_path`, `publish_question`, `deadline_delay`, `publish_correct_answers`, `publish_answer_delay`, `registration_mode`, `is_active`) VALUES
(1, 'Großes Weihnachts-Quiz', 'Großes Weihnachts-Quiz\r\nSprachniveau A1+/A2-\r\n2026.11.30-2026.12.15', '/images', 6, 16, 1, 8, 'on_login', 0),
(2, 'HBSZ Advent Calendar', 'HBSZ Advent Calendar\r\nUK Christmas Traditions', NULL, 6, 16, 1, 8, 'on_login', 1);

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `questions`
--

CREATE TABLE `questions` (
  `id` int(11) NOT NULL,
  `game_id` int(11) NOT NULL,
  `question_date` date NOT NULL,
  `title` varchar(255) NOT NULL DEFAULT 'Új kérdés',
  `image_path` varchar(255) DEFAULT NULL,
  `question_text` text NOT NULL DEFAULT 'A kérdés még nincs megadva.',
  `question_type` varchar(30) NOT NULL DEFAULT 'multiple_choice',
  `options` text DEFAULT '1. válasz\r\n2. válasz\r\n3. válasz\r\n4. válasz',
  `correct_answer` text NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- A tábla adatainak kiíratása `questions`
--

INSERT INTO `questions` (`id`, `game_id`, `question_date`, `title`, `image_path`, `question_text`, `question_type`, `options`, `correct_answer`) VALUES
(13, 1, '2026-11-30', '', '01wbaum.png', 'Wo gab es vor über 400 Jahren die ersten geschmückten Weihnachtsbäume?', 'multiple_choice', 'Im Elsass (eine Region zwischen Deutschland und Frankreich);In England;In Italien;In Schweden', 'A'),
(14, 1, '2026-12-01', '', '02zuckerl.png', 'Früher hängte man Äpfel, Nüsse und Süßigkeiten (wie das ungarische Szaloncukor / Salonzuckerl) an den Baum. Heute benutzt man oft glänzende Silberstreifen (Lametta). Was bedeuten diese Streifen?', 'multiple_choice', 'Sterne;Eiszapfen;Kerzen;Schnee', 'B'),
(15, 1, '2026-12-02', '', '03nikolaus.png', 'Wann kommt in Deutschland und Österreich der Nikolaus? Und wie heißt sein gruseliger Begleiter in den Alpen?', 'multiple_choice', 'Am 6. Dezember, der Krampus;Am 24. Dezember, das Christkind;Am 1. Dezember, der Nussknacker;Am 6. Januar, der Weihnachtsmann', 'A'),
(16, 1, '2026-12-03', '', '04zwige.png', 'Am 4. Dezember stellt man Zweige von einem Kirschbaum oder Apfelbaum in eine Vase mit Wasser. Warum macht man das?', 'multiple_choice', 'Man macht daraus einen Tee.;Man verbrennt sie an Heiligabend.;Wenn die Zweige an Weihnachten blühen, bringen sie Glück.;Sie sind ein Geschenk für den Nikolaus.', 'C'),
(17, 1, '2026-12-04', '', '05kuchen.png', 'Aus welcher Stadt kommt der bekannte Weihnachtskuchen „Christstollen“? Und wie sieht er aus?', 'multiple_choice', 'Aus München – wie ein hoher Berg;Aus Dresden – wie das Jesuskind in weißen Tüchern;Aus Hamburg – wie ein Schiff;Aus Berlin – wie ein Stern', 'B'),
(18, 1, '2026-12-07', '', '06pyramide.png', 'Aus welcher Region in Deutschland kommen die „Weihnachtspyramide“ und der Lichterbogen („Schwibbogen“)? Und was zeigt der Bogen?', 'multiple_choice', 'Aus dem Erzgebirge – den Eingang zu einem Bergwerk;Aus dem Schwarzwald – eine große Uhr;Vom Meer – einen Regenbogen;Aus Bayern – ein großes Stadttor', 'A'),
(19, 1, '2026-12-08', '', '07nussknacker.png', 'Die Nussknacker aus Holz schauen oft sehr streng. Wen zeigen diese Figuren?', 'multiple_choice', 'Kinder aus Märchen;Piraten und Seeleute;Könige, Soldaten und Polizisten;Bäcker und Köche', 'C'),
(20, 1, '2026-12-09', '', '08lebkuchen.png', 'In welchem Land steht das größte Lebkuchenhaus der Welt (ein Nachbau aus dem Film Kevin – Allein zu Haus)?', 'multiple_choice', 'In Deutschland;In Schweden;In Österreich;In den USA', 'D'),
(21, 1, '2026-12-10', '', '09punsch.png', 'Woher kommt das Wort „Punsch“ (für die Zahl 5, weil das Getränk fünf Zutaten hat)?', 'multiple_choice', 'Aus Indien; Aus Schweden; Aus Frankreich; Aus Italien;', 'A'),
(22, 1, '2026-12-11', '', '10wmarkt.png', 'In welcher Stadt in England gibt es den größten deutschen Weihnachtsmarkt außerhalb von Deutschland und Österreich?', 'multiple_choice', 'In Birmingham („Frankfurt Christmas Market“);In London;In Manchester;In Liverpool', 'A'),
(23, 1, '2026-12-14', '', '11rodeln.png', 'Wann und wo wurde das Schlittenfahren (Rodeln) zum offiziellen Sport mit einem großen Rennen?', 'multiple_choice', '1924 in Frankreich;1896 in Griechenland;1883 in der Schweiz (in Davos);1905 in Österreich', 'C'),
(24, 1, '2026-12-15', '', '12glück.png', 'Auf dem Weihnachtsmarkt in Nürnberg kauft man kleine, lustige Figuren (zum Beispiel Schornsteinfeger) als Glücksbringer. Woraus sind diese Figuren gemacht?', 'multiple_choice', 'Aus getrockneten Pflaumen (Zwetschgen);Aus frischen Äpfeln;Aus Orangen;Aus Bananen', 'A'),
(52, 2, '2026-11-30', '', '01pudding.jpg', 'What is traditionally hidden inside a British Christmas pudding?', 'multiple_choice', 'A small silver bell;A silver coin;A golden button;A tiny wooden star', 'B'),
(53, 2, '2026-12-01', '', '02cracker.jpg', 'What is the traditional meaning of pulling Christmas crackers at the dinner table?', 'multiple_choice', 'To decide who serves the next course;To make a wish for the New Year;To enjoy a small surprise, a paper crown, a joke and a bang;To announce the beginning of Christmas dinner', 'C'),
(54, 2, '2026-12-02', '', '03turkey.jpg', 'Why do British people traditionally eat turkey on Christmas Day?', 'multiple_choice', 'It was introduced as a Christmas tradition by Queen Victoria.;It became popular as a more affordable alternative to beef.;It gradually replaced goose as a popular festive dish.;It was originally brought to Britain by the Romans.', 'C'),
(55, 2, '2026-12-03', '', '04boxing.jpg', 'What is Boxing Day, celebrated on 26 December, traditionally associated with?', 'multiple_choice', 'Returning unwanted Christmas presents;Giving gifts or money to servants, workers and people in need;Taking part in boxing competitions;Decorating Christmas trees for the first time', 'B'),
(56, 2, '2026-12-04', '', '05dessert.png', 'Which of these is a traditional British Christmas dessert?', 'multiple_choice', 'Banoffee pie;Sticky toffee pudding;Christmas pudding;Apple crumble', 'C'),
(57, 2, '2026-12-07', '', '06King.png', 'What is the main purpose of the King\'s Christmas Broadcast?', 'multiple_choice', 'To announce new laws and political decisions;To deliver a Christmas message to the nation and the Commonwealth;To present the year\'s most successful British celebrities;To announce the date of the next general election', 'B'),
(58, 2, '2026-12-08', '', '07pantomime.jpg', 'What are pantomimes, which are especially popular in British theatres at Christmas?', 'multiple_choice', 'Traditional religious performances based on the Nativity story;Silent performances in which actors never speak;Comic family shows involving audience participation, music and exaggerated characters;Historical dramas about British kings and queens', 'C'),
(59, 2, '2026-12-09', '', '08treetop.png', 'What is traditionally placed on top of a British Christmas tree?', 'multiple_choice', 'A Union Jack;A snowman;An angel or a star;A Christmas cracker', 'C'),
(60, 2, '2026-12-10', '', '09mince.jpg', 'What are mince pies traditionally filled with?', 'multiple_choice', 'Minced beef and vegetables;A mixture of dried fruits, spices and sometimes alcohol;Fresh apples and custard;Chocolate and chopped nuts', 'B'),
(61, 2, '2026-12-11', '', '10kiss.png', 'What is the meaning of the Christmas tradition of kissing under the mistletoe?', 'multiple_choice', 'It symbolises good luck in business.;It is believed to bring good health.;It is a romantic tradition in which people exchange a kiss.;It represents forgiveness between family members.', 'C'),
(62, 2, '2026-12-14', '', '11credit.png', 'Which country is traditionally credited with introducing the Christmas tree to Britain?', 'multiple_choice', 'France;Germany;Italy;Norway', 'B'),
(63, 2, '2026-12-15', '', '12stirup.png', 'What is the British Christmas tradition of “Stir-up Sunday”?', 'multiple_choice', 'The day when families decorate their Christmas tree;The Sunday when people traditionally prepare their Christmas pudding;The day when children write letters to Father Christmas;The Sunday when Christmas presents are exchanged', 'B');

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `registrations`
--

CREATE TABLE `registrations` (
  `id` int(11) NOT NULL,
  `game_id` int(11) NOT NULL,
  `auth_id` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `display_name` varchar(255) NOT NULL,
  `role` varchar(30) NOT NULL DEFAULT 'player',
  `registered_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- A tábla adatainak kiíratása `registrations`
--

INSERT INTO `registrations` (`id`, `game_id`, `auth_id`, `email`, `display_name`, `role`, `registered_at`) VALUES
(2, 1, '102894393577793921252', 'nemeth.gabor@hbsz.edu.hu', 'Németh Gábor', 'user', '2026-11-26 04:35:26'),
(3, 1, '113790537198847706700', 'horvath.agnes@hbsz.edu.hu', 'Horváth Ágnes', 'user', '2026-11-28 20:56:27'),
(4, 1, '111399220167445005672', 'hollosi.andras@hbsz.edu.hu', 'Hollósi András', 'user', '2026-11-28 21:17:28'),
(5, 1, '100253740186968967306', 'kovi.richard@hbsz.edu.hu', 'Kövi Richárd', 'user', '2026-11-29 11:13:30'),
(7, 2, '102894393577793921252', 'nemeth.gabor@hbsz.edu.hu', 'Németh Gábor', 'user', '2026-11-29 21:17:57'),
(8, 2, '114606435738454722540', 'molnar.noam.daniel@hbsz.edu.hu', 'Molnár Noam Dániel', 'user', '2026-11-30 08:32:37'),
(9, 2, '107971253114267016066', 'vlasits.detre.ferenc@hbsz.edu.hu', 'Vlasits Detre Ferenc', 'user', '2026-11-30 08:32:48'),
(10, 2, '115216632602893411979', 'herman.balint@hbsz.edu.hu', 'Hermán Bálint', 'user', '2026-11-30 08:32:59'),
(11, 2, '115101972459845534008', 'simon.solyom.axel@hbsz.edu.hu', 'Simon Sólyom Axel', 'user', '2026-11-30 08:33:59'),
(12, 1, '104384072139141519069', 'riffel.katalin@hbsz.edu.hu', 'Riffel Katalin', 'user', '2026-11-30 09:14:59'),
(13, 2, '104384072139141519069', 'riffel.katalin@hbsz.edu.hu', 'Riffel Katalin', 'user', '2026-11-30 09:15:39'),
(14, 1, '109496024758072953313', 'szilvagyi.anita@hbsz.edu.hu', 'Szilvágyiné Lőrincz Anita', 'user', '2026-11-30 09:39:56'),
(15, 2, '103421775493018814538', 'viszked.aron@hbsz.edu.hu', 'Viszked Áron', 'user', '2026-11-30 11:36:44'),
(16, 2, '109567650028480610552', 'iszak.bence@hbsz.edu.hu', 'Iszak Bence', 'user', '2026-11-30 11:38:24'),
(17, 2, '101871677538262572130', 'horvath.attila@hbsz.edu.hu', 'Horváth Attila', 'user', '2026-11-30 11:38:54'),
(18, 1, '103421775493018814538', 'viszked.aron@hbsz.edu.hu', 'Viszked Áron', 'user', '2026-11-30 11:39:17'),
(19, 1, '109567650028480610552', 'iszak.bence@hbsz.edu.hu', 'Iszak Bence', 'user', '2026-11-30 11:40:11'),
(20, 2, '102224479768402728398', 'viktoria.horvath.reka@hbsz.edu.hu', 'Horváth Réka Viktória', 'user', '2026-11-30 12:28:18'),
(21, 2, '113163312617317525997', 'bondicz.botond@hbsz.edu.hu', 'Böndicz Botond', 'user', '2026-11-30 12:28:19'),
(22, 2, '109545217956431444061', 'anna.kovacs@hbsz.edu.hu', 'Kovács Anna', 'user', '2026-11-30 12:29:21'),
(23, 2, '112528759774628244183', 'balint.kovacs@hbsz.edu.hu', 'Kovács Bálint', 'user', '2026-11-30 12:29:52'),
(24, 2, '116834252645182318893', 'boncz.barbara.hanna@hbsz.edu.hu', 'Boncz Barbara Hanna', 'user', '2026-11-30 12:29:57'),
(25, 2, '101489738282631503927', 'csidei.bulcsu@hbsz.edu.hu', 'Csidei Bulcsú', 'user', '2026-11-30 12:30:10'),
(26, 1, '116834252645182318893', 'boncz.barbara.hanna@hbsz.edu.hu', 'Boncz Barbara Hanna', 'user', '2026-11-30 12:33:13'),
(27, 1, '101489738282631503927', 'csidei.bulcsu@hbsz.edu.hu', 'Csidei Bulcsú', 'user', '2026-11-30 12:34:34'),
(28, 2, '108079180878018225324', 'gango.noemi@hbsz.edu.hu', 'Gángó Noémi', 'user', '2026-11-30 12:37:27'),
(29, 2, '111875749010544243835', 'bognar.virag@hbsz.edu.hu', 'Bognár Virág', 'user', '2026-11-30 12:37:55'),
(30, 1, '108079180878018225324', 'gango.noemi@hbsz.edu.hu', 'Gángó Noémi', 'user', '2026-11-30 12:39:07'),
(31, 2, '104017630592308686148', 'gyorvari.lili.anna@hbsz.edu.hu', 'Győrvári Lili Anna', 'user', '2026-11-30 15:36:48'),
(32, 1, '117134386180332914785', 'sebok.szebasztian@hbsz.edu.hu', 'Sebők Szebasztián', 'user', '2026-11-30 16:04:21'),
(33, 2, '113790537198847706700', 'horvath.agnes@hbsz.edu.hu', 'Horváth Ágnes', 'user', '2026-11-30 16:25:34'),
(34, 1, '102196132577381095937', 'bolla.annabell@hbsz.edu.hu', 'Bolla Annabell', 'user', '2026-11-30 18:00:30'),
(35, 1, '103261510023065621140', 'sikler.emma@hbsz.edu.hu', 'Siklér Emma', 'user', '2026-12-01 05:34:51'),
(36, 2, '100253740186968967306', 'kovi.richard@hbsz.edu.hu', 'Kövi Richárd', 'user', '2026-12-01 07:37:12'),
(37, 2, '104990784166064424730', 'horvath.kevin@hbsz.edu.hu', 'Horváth Kevin', 'user', '2026-12-01 07:43:30'),
(38, 1, '104990784166064424730', 'horvath.kevin@hbsz.edu.hu', 'Horváth Kevin', 'user', '2026-12-01 07:44:31'),
(39, 2, '104904398804702143108', 'koranyi.balint@hbsz.edu.hu', 'Korányi Bálint', 'user', '2026-12-01 08:14:39'),
(40, 2, '107477550198644589305', 'kolbe.krisztian@hbsz.edu.hu', 'Kolbe Krisztián', 'user', '2026-12-01 08:15:17'),
(41, 2, '113265605986443933844', 'szalko.aron@hbsz.edu.hu', 'Szalkó Áron', 'user', '2026-12-01 08:15:42'),
(42, 1, '114250184564088109623', 'kajcsos.daniel@hbsz.edu.hu', 'Kajcsos Dániel', 'user', '2026-12-01 08:15:58'),
(43, 1, '104226976810955317894', 'kiss-pal.oliver@hbsz.edu.hu', 'Kiss-Pál Olivér', 'user', '2026-12-01 08:16:19'),
(44, 1, '113265605986443933844', 'szalko.aron@hbsz.edu.hu', 'Szalkó Áron', 'user', '2026-12-01 08:16:54'),
(45, 1, '107477550198644589305', 'kolbe.krisztian@hbsz.edu.hu', 'Kolbe Krisztián', 'user', '2026-12-01 08:17:20'),
(46, 1, '110964237681173038161', 'rosta.gabor@hbsz.edu.hu', 'Rosta Gábor', 'user', '2026-12-01 08:17:27'),
(47, 2, '114250184564088109623', 'kajcsos.daniel@hbsz.edu.hu', 'Kajcsos Dániel', 'user', '2026-12-01 08:17:40'),
(48, 2, '104226976810955317894', 'kiss-pal.oliver@hbsz.edu.hu', 'Kiss-Pál Olivér', 'user', '2026-12-01 08:18:37'),
(49, 1, '116462475135545264831', 'patonai.adam@hbsz.edu.hu', 'Patonai Ádám', 'user', '2026-12-01 08:18:38'),
(50, 2, '116462475135545264831', 'patonai.adam@hbsz.edu.hu', 'Patonai Ádám', 'user', '2026-12-01 08:19:03'),
(51, 1, '102490486409660060880', 'harmath.bence@hbsz.edu.hu', 'Harmath Bence', 'user', '2026-12-01 08:21:46'),
(52, 2, '111080814025278841334', 'vicertes.barnabas.tamas@hbsz.edu.hu', 'Vicértes Barnabás Tamás', 'user', '2026-12-01 08:22:50'),
(53, 1, '111080814025278841334', 'vicertes.barnabas.tamas@hbsz.edu.hu', 'Vicértes Barnabás Tamás', 'user', '2026-12-01 08:24:34'),
(54, 1, '109527958044016619828', 'nagy.bendeguz.adam@hbsz.edu.hu', 'Nagy Bendegúz Ádám', 'user', '2026-12-01 08:31:41'),
(55, 2, '103903685572317304294', 'lajko.barnabas@hbsz.edu.hu', 'Lajkó Barnabás', 'user', '2026-12-01 08:31:54'),
(56, 1, '114606435738454722540', 'molnar.noam.daniel@hbsz.edu.hu', 'Molnár Noam Dániel', 'user', '2026-12-01 08:32:04'),
(57, 1, '103903685572317304294', 'lajko.barnabas@hbsz.edu.hu', 'Lajkó Barnabás', 'user', '2026-12-01 08:32:40'),
(58, 1, '115216632602893411979', 'herman.balint@hbsz.edu.hu', 'Hermán Bálint', 'user', '2026-12-01 08:33:16'),
(59, 2, '109527958044016619828', 'nagy.bendeguz.adam@hbsz.edu.hu', 'Nagy Bendegúz Ádám', 'user', '2026-12-01 08:33:18'),
(60, 1, '112128994701164131840', 'balint.rajmund@hbsz.edu.hu', 'Bálint Rajmund', 'user', '2026-12-01 08:33:41'),
(61, 2, '104837618886929834236', 'glacz.balint.ervin@hbsz.edu.hu', 'Glacz Bálint Ervin', 'user', '2026-12-01 08:56:15'),
(62, 1, '103429459278516969475', 'toth.tamas.atilla@hbsz.edu.hu', 'Tóth Tamás Atilla', 'user', '2026-12-01 09:11:51'),
(63, 1, '110355842406863732428', 'barabas.marton@hbsz.edu.hu', 'Barabás Márton', 'user', '2026-12-01 10:09:07'),
(64, 1, '101242418422088114819', 'lehoczki.ferenc@hbsz.edu.hu', 'Lehoczki Ferenc', 'user', '2026-12-01 20:33:00'),
(65, 2, '114611454259421395771', 'nemeth.oliver@hbsz.edu.hu', 'Németh Olivér', 'user', '2026-12-02 06:40:53'),
(66, 2, '112608164243733066806', 'konczol.erik@hbsz.edu.hu', 'Könczöl Erik', 'user', '2026-12-02 09:42:21'),
(67, 2, '107809111162156989207', 'szele.regina@hbsz.edu.hu', 'Szele Regina', 'user', '2026-12-02 09:42:30'),
(68, 1, '114790288235600871436', 'szabo.szintia@hbsz.edu.hu', 'Szabó Szintia', 'user', '2026-12-02 09:42:49'),
(69, 1, '112356090412440641113', 'kecskes.anna.eszter@hbsz.edu.hu', 'Kecskés Anna Eszter', 'user', '2026-12-02 09:43:18'),
(70, 2, '101601690898474756689', 'horvath.dora@hbsz.edu.hu', 'Horváth Dóra', 'user', '2026-12-02 09:43:21'),
(71, 1, '112608164243733066806', 'konczol.erik@hbsz.edu.hu', 'Könczöl Erik', 'user', '2026-12-02 09:43:21'),
(72, 1, '111442606245157113283', 'nemeth.kristof.istvan@hbsz.edu.hu', 'Németh Kristóf István', 'user', '2026-12-02 09:43:27'),
(73, 1, '107809111162156989207', 'szele.regina@hbsz.edu.hu', 'Szele Regina', 'user', '2026-12-02 09:44:11'),
(74, 1, '104987820102341163650', 'bonyi.vivien@hbsz.edu.hu', 'Bőnyi Vivien', 'user', '2026-12-02 09:44:57'),
(75, 2, '114790288235600871436', 'szabo.szintia@hbsz.edu.hu', 'Szabó Szintia', 'user', '2026-12-02 09:45:01'),
(76, 2, '111442606245157113283', 'nemeth.kristof.istvan@hbsz.edu.hu', 'Németh Kristóf István', 'user', '2026-12-02 09:46:06'),
(77, 2, '112356090412440641113', 'kecskes.anna.eszter@hbsz.edu.hu', 'Kecskés Anna Eszter', 'user', '2026-12-02 09:46:17'),
(78, 1, '110446432219533351539', 'standi.bence.mate@hbsz.edu.hu', 'Standi Bence Máté', 'user', '2026-12-02 09:46:28'),
(79, 1, '101601690898474756689', 'horvath.dora@hbsz.edu.hu', 'Horváth Dóra', 'user', '2026-12-02 09:46:47'),
(80, 1, '112001617114803270426', 'horvath.aron@hbsz.edu.hu', 'Horváth Áron', 'user', '2026-12-02 10:25:59'),
(81, 1, '116164795228218152908', 'riczko.gergely@hbsz.edu.hu', 'Riczkó Gergely', 'user', '2026-12-02 10:26:00'),
(82, 2, '113138430616450920948', 'varga.emili@hbsz.edu.hu', 'Varga Emili', 'user', '2026-12-02 10:26:00'),
(83, 1, '117054813327453434650', 'kulcsar.bianka@hbsz.edu.hu', 'Kulcsár Bianka', 'user', '2026-12-02 10:26:00'),
(84, 1, '102226396563110223873', 'domotor.jozsef.daniel@hbsz.edu.hu', 'Dömötör József Dániel', 'user', '2026-12-02 10:26:24'),
(85, 1, '111967883701133233193', 'gazdag.tamara@hbsz.edu.hu', 'Gazdag Tamara', 'user', '2026-12-02 10:26:29'),
(86, 1, '111616801567061514674', 'molnar.zoe.zsanett@hbsz.edu.hu', 'Molnár Zoé Zsanett', 'user', '2026-12-02 10:26:37'),
(87, 1, '110102934912383582124', 'finna.zsombor@hbsz.edu.hu', 'Finna Zsombor', 'user', '2026-12-02 10:26:54'),
(88, 1, '108675226519031981066', 'benczik.mark@hbsz.edu.hu', 'Benczik Márk', 'user', '2026-12-02 10:27:20'),
(89, 2, '112001617114803270426', 'horvath.aron@hbsz.edu.hu', 'Horváth Áron', 'user', '2026-12-02 10:27:32'),
(90, 2, '111967883701133233193', 'gazdag.tamara@hbsz.edu.hu', 'Gazdag Tamara', 'user', '2026-12-02 10:27:44'),
(91, 2, '117054813327453434650', 'kulcsar.bianka@hbsz.edu.hu', 'Kulcsár Bianka', 'user', '2026-12-02 10:28:24'),
(92, 2, '102226396563110223873', 'domotor.jozsef.daniel@hbsz.edu.hu', 'Dömötör József Dániel', 'user', '2026-12-02 10:28:33'),
(93, 2, '116164795228218152908', 'riczko.gergely@hbsz.edu.hu', 'Riczkó Gergely', 'user', '2026-12-02 10:29:51'),
(94, 2, '106069084812253140577', 'lendli.zsofia@hbsz.edu.hu', 'Lendli Zsófia', 'user', '2026-12-02 15:31:11'),
(95, 1, '106069084812253140577', 'lendli.zsofia@hbsz.edu.hu', 'Lendli Zsófia', 'user', '2026-12-02 15:33:56'),
(96, 2, '115992970661368758348', 'varga.samu@hbsz.edu.hu', 'Varga Samu', 'user', '2026-12-02 20:01:36'),
(97, 1, '115992970661368758348', 'varga.samu@hbsz.edu.hu', 'Varga Samu', 'user', '2026-12-02 20:07:52'),
(98, 2, '114926349743019793735', 'szaka.mate@hbsz.edu.hu', 'Száka Máté', 'user', '2026-12-03 10:27:26'),
(99, 1, '104017630592308686148', 'gyorvari.lili.anna@hbsz.edu.hu', 'Győrvári Lili Anna', 'user', '2026-12-03 11:02:10'),
(100, 1, '110121109545561311988', 'teklits.armin@hbsz.edu.hu', 'Teklits Ármin', 'user', '2026-12-03 15:41:46'),
(101, 1, '115754783181059434432', 'papp.boglarka@hbsz.edu.hu', 'Papp Boglárka', 'user', '2026-12-03 16:57:38'),
(102, 2, '103429459278516969475', 'toth.tamas.atilla@hbsz.edu.hu', 'Tóth Tamás Atilla', 'user', '2026-12-04 06:31:55'),
(103, 1, '100826520586399497637', 'kiss.nora.anna@hbsz.edu.hu', 'Kiss Nóra Anna', 'user', '2026-12-04 08:39:12'),
(104, 2, '114797683353805714269', 'horvath.oliver@hbsz.edu.hu', 'Horváth Olivér', 'user', '2026-12-04 10:27:39'),
(105, 2, '109702519503290595756', 'karvalits.papp.zoltan@hbsz.edu.hu', 'Karvalits-Papp Zoltán', 'user', '2026-12-04 10:28:02'),
(106, 1, '114797683353805714269', 'horvath.oliver@hbsz.edu.hu', 'Horváth Olivér', 'user', '2026-12-04 10:29:11'),
(107, 1, '109702519503290595756', 'karvalits.papp.zoltan@hbsz.edu.hu', 'Karvalits-Papp Zoltán', 'user', '2026-12-04 10:29:12'),
(108, 1, '113937577236798038375', 'rovid.zalan@hbsz.edu.hu', 'Rövid Zalán', 'user', '2026-12-04 11:25:42'),
(109, 1, '101744963862645344425', 'bazso.patrik@hbsz.edu.hu', 'Bazsó Patrik', 'user', '2026-12-04 21:41:14'),
(110, 2, '111842637215760200478', 'nemeth.tamas@hbsz.edu.hu', 'Németh Tamás', 'user', '2026-12-08 09:01:43'),
(111, 1, '111842637215760200478', 'nemeth.tamas@hbsz.edu.hu', 'Németh Tamás', 'user', '2026-12-08 09:02:32'),
(112, 1, '118083159407997856077', 'kiss.levente@hbsz.edu.hu', 'Kiss Levente', 'user', '2026-12-09 08:16:55'),
(113, 2, '111563223034388867293', 'gombkoto.lili@hbsz.edu.hu', 'Gombkötő Lili', 'user', '2026-12-10 08:24:34'),
(114, 1, '102224479768402728398', 'viktoria.horvath.reka@hbsz.edu.hu', 'Horváth Réka Viktória', 'user', '2026-12-10 23:04:03');

-- --------------------------------------------------------

--
-- A nézet helyettes szerkezete `results_view`
-- (Lásd alább az aktuális nézetet)
--
CREATE TABLE `results_view` (
`display_name` varchar(255)
,`email` varchar(255)
,`answer` text
,`submitted_at` datetime
,`question_date` date
,`options` text
,`correct_answer` text
);

-- --------------------------------------------------------

--
-- Nézet szerkezete `results_view`
--
DROP TABLE IF EXISTS `results_view`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `results_view`  AS SELECT `r`.`display_name` AS `display_name`, `r`.`email` AS `email`, `a`.`answer` AS `answer`, `a`.`submitted_at` AS `submitted_at`, `q`.`question_date` AS `question_date`, `q`.`options` AS `options`, `q`.`correct_answer` AS `correct_answer` FROM ((`answers` `a` join `registrations` `r` on(`a`.`registration_id` = `r`.`id`)) join `questions` `q` on(`a`.`question_id` = `q`.`id`)) ;

--
-- Indexek a kiírt táblákhoz
--

--
-- A tábla indexei `answers`
--
ALTER TABLE `answers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_answers_registration_card` (`registration_id`,`question_id`),
  ADD KEY `fk_answers_card` (`question_id`);

--
-- A tábla indexei `games`
--
ALTER TABLE `games`
  ADD PRIMARY KEY (`id`);

--
-- A tábla indexei `questions`
--
ALTER TABLE `questions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_questions_game_date` (`game_id`,`question_date`);

--
-- A tábla indexei `registrations`
--
ALTER TABLE `registrations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_registrations_game_auth` (`game_id`,`auth_id`) USING BTREE;

--
-- A kiírt táblák AUTO_INCREMENT értéke
--

--
-- AUTO_INCREMENT a táblához `answers`
--
ALTER TABLE `answers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=321;

--
-- AUTO_INCREMENT a táblához `games`
--
ALTER TABLE `games`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT a táblához `questions`
--
ALTER TABLE `questions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT a táblához `registrations`
--
ALTER TABLE `registrations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=115;

--
-- Megkötések a kiírt táblákhoz
--

--
-- Megkötések a táblához `answers`
--
ALTER TABLE `answers`
  ADD CONSTRAINT `fk_answers_card` FOREIGN KEY (`question_id`) REFERENCES `questions` (`id`),
  ADD CONSTRAINT `fk_answers_registration` FOREIGN KEY (`registration_id`) REFERENCES `registrations` (`id`);

--
-- Megkötések a táblához `questions`
--
ALTER TABLE `questions`
  ADD CONSTRAINT `fk_questions_game` FOREIGN KEY (`game_id`) REFERENCES `games` (`id`) ON DELETE CASCADE;

--
-- Megkötések a táblához `registrations`
--
ALTER TABLE `registrations`
  ADD CONSTRAINT `fk_registrations_game` FOREIGN KEY (`game_id`) REFERENCES `games` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
