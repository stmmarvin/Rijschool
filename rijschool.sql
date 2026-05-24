-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Gegenereerd op: 24 mei 2026 om 19:51
-- Serverversie: 8.4.7
-- PHP-versie: 8.3.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `rijschool`
--
CREATE DATABASE IF NOT EXISTS `rijschool` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `rijschool`;

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `cache`
--

DROP TABLE IF EXISTS `cache`;
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `instructeur`
--

DROP TABLE IF EXISTS `instructeur`;
CREATE TABLE IF NOT EXISTS `instructeur` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Voornaam` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Tussenvoegsel` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Achternaam` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Mobiel` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `DatumInDienst` date NOT NULL,
  `AantalSterren` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `IsActief` tinyint(1) NOT NULL DEFAULT '1',
  `Opmerking` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DatumAangemaakt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `DatumGewijzigd` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Gegevens worden geëxporteerd voor tabel `instructeur`
--

INSERT INTO `instructeur` (`Id`, `Voornaam`, `Tussenvoegsel`, `Achternaam`, `Mobiel`, `DatumInDienst`, `AantalSterren`, `IsActief`, `Opmerking`, `DatumAangemaakt`, `DatumGewijzigd`) VALUES
(1, 'Li', NULL, 'Zhan', '06-28493827', '2015-04-17', '***', 1, 'Actief', '2026-05-21 09:51:26', '2026-05-21 09:51:26'),
(2, 'Leroy', NULL, 'Boerhaven', '06-39398734', '2018-06-25', '*', 1, 'Actief', '2026-05-21 09:51:26', '2026-05-21 09:51:26'),
(3, 'Yoeri', 'Van', 'Veen', '06-24383291', '2010-05-12', '***', 1, 'Actief', '2026-05-21 09:51:26', '2026-05-21 09:51:26'),
(4, 'Bert', 'Van', 'Sali', '06-48293823', '2023-01-10', '****', 1, 'Actief', '2026-05-21 09:51:26', '2026-05-21 09:51:26'),
(5, 'Mohammed', 'El', 'Yassidi', '06-34291234', '2010-06-14', '*****', 1, 'Actief', '2026-05-21 09:51:26', '2026-05-21 09:51:26');

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `jobs`
--

DROP TABLE IF EXISTS `jobs`;
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
CREATE TABLE IF NOT EXISTS `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `migrations`
--

DROP TABLE IF EXISTS `migrations`;
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Gegevens worden geëxporteerd voor tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1);

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `sessions`
--

DROP TABLE IF EXISTS `sessions`;
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Gegevens worden geëxporteerd voor tabel `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('cIvREuyGNOZDhaxyiIgIKqZBn5n93FWFPDwdVnUF', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJDQjR6M2xXRlFSUWFQNmFxcHZEamUxRDkxV1Yxdm1VWkNNaW9rUWlVIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvbG9jYWxob3N0OjgwMDBcL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI6Mn0=', 1779277870),
('qECG7UHz9MNhCtidO0yIUY3ebJxROvLoIljFr1sY', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.121.0 Chrome/142.0.7444.265 Electron/39.8.8 Safari/537.36', 'eyJfdG9rZW4iOiJRdldTM1ZZazM3UmxSeEY1eW40c1phV2ZmVENPWlAyZGhMZURPeEVEIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2xvY2FsaG9zdDo4MDAwIiwicm91dGUiOm51bGx9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1779275853),
('saNgCXSR7l21DZzprfysMH45LsDG6AKFKYncsU9S', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.121.0 Chrome/142.0.7444.265 Electron/39.8.8 Safari/537.36', 'eyJfdG9rZW4iOiJBUk1ZY1E3RFNudzMza2pTSUlJYk9QWVF3VnBWMGpCdlU2bHhMRTlXIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo3NzhcL2ZvcmdvdC1wYXNzd29yZCIsInJvdXRlIjoicGFzc3dvcmQucmVxdWVzdCJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1779349949);

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `typevoertuig`
--

DROP TABLE IF EXISTS `typevoertuig`;
CREATE TABLE IF NOT EXISTS `typevoertuig` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `TypeVoertuig` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Rijbewijscategorie` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `IsActief` tinyint(1) NOT NULL DEFAULT '1',
  `Opmerking` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DatumAangemaakt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `DatumGewijzigd` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Gegevens worden geëxporteerd voor tabel `typevoertuig`
--

INSERT INTO `typevoertuig` (`Id`, `TypeVoertuig`, `Rijbewijscategorie`, `IsActief`, `Opmerking`, `DatumAangemaakt`, `DatumGewijzigd`) VALUES
(1, 'Personenauto', 'B', 1, 'Standaard voertuig', '2026-05-21 09:51:26', '2026-05-21 09:51:26'),
(2, 'Vrachtwagen', 'C', 1, 'Zwaar transport', '2026-05-21 09:51:26', '2026-05-21 09:51:26'),
(3, 'Bus', 'D', 1, 'Personenvervoer', '2026-05-21 09:51:26', '2026-05-21 09:51:26'),
(4, 'Bromfiets', 'AM', 1, 'Licht voertuig', '2026-05-21 09:51:26', '2026-05-21 09:51:26');

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rolename` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Gegevens worden geëxporteerd voor tabel `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `rolename`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Kim', 'kim@rijschool.nl', NULL, '$2y$12$tExIdBAhlmmWRhGq2iM/PedhcHX7B4BJ48xFHcWF.bYW7dAbOU9Au', 'Auto Verkoper', NULL, '2026-05-20 08:50:56', '2026-05-20 08:50:56'),
(2, 'Jeroen van der Boom', 'jeroen@rijschool.nl', NULL, '$2y$12$WuoZUEWqil8.tyIld9Jwd.5Nkl3Ca0uK7.JiaIDfxwtn/VDTwTqXy', 'Auto Monteur', 'Rtdz1wiAEcN6HZ7gcup4R1nzVdOil6zaSY2cADnLjqxQ3xZD6RLSP1WsiRl3', '2026-05-20 09:40:24', '2026-05-20 09:40:24');

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `voertuig`
--

DROP TABLE IF EXISTS `voertuig`;
CREATE TABLE IF NOT EXISTS `voertuig` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Kenteken` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Bouwjaar` date NOT NULL,
  `Brandstof` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `TypeVoertuigId` int NOT NULL,
  `IsActief` tinyint(1) NOT NULL DEFAULT '1',
  `Opmerking` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DatumAangemaakt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `DatumGewijzigd` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`Id`),
  KEY `TypeVoertuigId` (`TypeVoertuigId`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Gegevens worden geëxporteerd voor tabel `voertuig`
--

INSERT INTO `voertuig` (`Id`, `Kenteken`, `Type`, `Bouwjaar`, `Brandstof`, `TypeVoertuigId`, `IsActief`, `Opmerking`, `DatumAangemaakt`, `DatumGewijzigd`) VALUES
(1, 'AU-67-IO', 'Golf', '2017-06-12', 'Diesel', 1, 1, 'Gegevens geïmporteerd', '2026-05-21 09:51:26', '2026-05-21 09:51:26'),
(2, 'TR-24-OP', 'DAF', '2019-05-23', 'Diesel', 2, 1, 'Gegevens geïmporteerd', '2026-05-21 09:51:26', '2026-05-21 09:51:26'),
(3, 'TH-78-KL', 'Mercedes', '2023-01-01', 'Benzine', 1, 1, 'Gegevens geïmporteerd', '2026-05-21 09:51:26', '2026-05-21 09:51:26'),
(4, '90-KL-TR', 'Fiat 500', '2021-09-12', 'Benzine', 1, 1, 'Gegevens geïmporteerd', '2026-05-21 09:51:26', '2026-05-21 09:51:26'),
(5, '34-TK-LP', 'Scania', '2015-03-13', 'Diesel', 2, 1, 'Gegevens geïmporteerd', '2026-05-21 09:51:26', '2026-05-21 09:51:26'),
(6, 'YY-OP-78', 'BMW M5', '2022-05-13', 'Diesel', 1, 1, 'Gegevens geïmporteerd', '2026-05-21 09:51:26', '2026-05-21 09:51:26'),
(7, 'UU-HH-JK', 'M.A.N', '2017-12-03', 'Diesel', 2, 1, 'Gegevens geïmporteerd', '2026-05-21 09:51:26', '2026-05-21 09:51:26'),
(8, 'ST-FZ-28', 'Citroën', '2018-01-20', 'Elektrisch', 1, 1, 'Gegevens geïmporteerd', '2026-05-21 09:51:26', '2026-05-21 09:51:26'),
(9, '123-FR-T', 'Piaggio ZIP', '2021-02-01', 'Benzine', 4, 1, 'Gegevens geïmporteerd', '2026-05-21 09:51:26', '2026-05-21 09:51:26'),
(10, 'DRS-52-P', 'Vespa', '2022-03-21', 'Benzine', 4, 1, 'Gegevens geïmporteerd', '2026-05-21 09:51:26', '2026-05-21 09:51:26'),
(11, 'STP-12-U', 'Kymco', '2022-07-02', 'Benzine', 4, 1, 'Gegevens geïmporteerd', '2026-05-21 09:51:26', '2026-05-21 09:51:26'),
(12, '45-SD-23', 'Renault', '2023-01-01', 'Diesel', 3, 1, 'Gegevens geïmporteerd', '2026-05-21 09:51:26', '2026-05-21 09:51:26');

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `voertuiginstructeur`
--

DROP TABLE IF EXISTS `voertuiginstructeur`;
CREATE TABLE IF NOT EXISTS `voertuiginstructeur` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `VoertuigId` int NOT NULL,
  `InstructeurId` int NOT NULL,
  `DatumToekenning` date NOT NULL,
  `IsActief` tinyint(1) NOT NULL DEFAULT '1',
  `Opmerking` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DatumAangemaakt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `DatumGewijzigd` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`Id`),
  KEY `VoertuigId` (`VoertuigId`),
  KEY `InstructeurId` (`InstructeurId`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Gegevens worden geëxporteerd voor tabel `voertuiginstructeur`
--

INSERT INTO `voertuiginstructeur` (`Id`, `VoertuigId`, `InstructeurId`, `DatumToekenning`, `IsActief`, `Opmerking`, `DatumAangemaakt`, `DatumGewijzigd`) VALUES
(1, 1, 5, '2017-06-18', 1, 'Koppeling actief', '2026-05-21 09:51:26', '2026-05-21 09:51:26'),
(2, 3, 1, '2021-09-26', 1, 'Koppeling actief', '2026-05-21 09:51:26', '2026-05-21 09:51:26'),
(3, 9, 1, '2021-09-27', 1, 'Koppeling actief', '2026-05-21 09:51:26', '2026-05-21 09:51:26'),
(4, 4, 4, '2022-08-01', 1, 'Koppeling actief', '2026-05-21 09:51:26', '2026-05-21 09:51:26'),
(5, 5, 1, '2019-08-30', 1, 'Koppeling actief', '2026-05-21 09:51:26', '2026-05-21 09:51:26'),
(6, 10, 5, '2020-02-02', 1, 'Koppeling actief', '2026-05-21 09:51:26', '2026-05-21 09:51:26');

--
-- Beperkingen voor geëxporteerde tabellen
--

--
-- Beperkingen voor tabel `voertuig`
--
ALTER TABLE `voertuig`
  ADD CONSTRAINT `voertuig_ibfk_1` FOREIGN KEY (`TypeVoertuigId`) REFERENCES `typevoertuig` (`Id`);

--
-- Beperkingen voor tabel `voertuiginstructeur`
--
ALTER TABLE `voertuiginstructeur`
  ADD CONSTRAINT `voertuiginstructeur_ibfk_1` FOREIGN KEY (`VoertuigId`) REFERENCES `voertuig` (`Id`),
  ADD CONSTRAINT `voertuiginstructeur_ibfk_2` FOREIGN KEY (`InstructeurId`) REFERENCES `instructeur` (`Id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
