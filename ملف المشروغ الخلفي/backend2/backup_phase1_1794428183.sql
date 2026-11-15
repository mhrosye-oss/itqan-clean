/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.20-11.8.9-MariaDB, for Linux (x86_64)
--
-- Host: localhost    Database: u581192920_Itqan1
-- ------------------------------------------------------
-- Server version	11.8.9-MariaDB-log

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `admin_users`
--

DROP TABLE IF EXISTS `admin_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin_users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `admin_users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin_users`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `admin_users` WRITE;
/*!40000 ALTER TABLE `admin_users` DISABLE KEYS */;
INSERT INTO `admin_users` VALUES
(1,'admin','m.lutf.m@gmail.com','$2y$12$VRiphsQKgiJp1W6NTLau/eifvItdZWvhlrB/gP8jzdWLKdQjYSloq',1,'YRhyxc4uZlw90j7kEzX6B6p4WBwBAuoYIBGqc8OC0lPcKPTFoz3CbHVTRejs','2026-11-05 23:17:01','2026-11-05 23:17:01');
/*!40000 ALTER TABLE `admin_users` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `app_user_push_installations`
--

DROP TABLE IF EXISTS `app_user_push_installations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `app_user_push_installations` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `app_user_id` int(11) NOT NULL,
  `installation_id` varchar(191) NOT NULL,
  `platform` varchar(20) NOT NULL DEFAULT 'android',
  `app_version` varchar(50) DEFAULT NULL,
  `last_seen_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `app_user_push_installations_installation_id_unique` (`installation_id`),
  KEY `app_user_push_installations_app_user_id_index` (`app_user_id`),
  CONSTRAINT `app_user_push_installations_app_user_id_foreign` FOREIGN KEY (`app_user_id`) REFERENCES `app_users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_user_push_installations`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `app_user_push_installations` WRITE;
/*!40000 ALTER TABLE `app_user_push_installations` DISABLE KEYS */;
INSERT INTO `app_user_push_installations` VALUES
(1,11,'TEST_DEVICE_1794426146','android',NULL,'2026-11-11 19:42:26','2026-11-11 19:42:26','2026-11-11 19:42:26');
/*!40000 ALTER TABLE `app_user_push_installations` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `app_user_tokens`
--

DROP TABLE IF EXISTS `app_user_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `app_user_tokens` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `app_user_id` int(11) NOT NULL,
  `token_hash` char(64) NOT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `app_user_tokens_token_hash_unique` (`token_hash`),
  KEY `app_user_tokens_app_user_id_expires_at_index` (`app_user_id`,`expires_at`),
  CONSTRAINT `app_user_tokens_app_user_id_foreign` FOREIGN KEY (`app_user_id`) REFERENCES `app_users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_user_tokens`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `app_user_tokens` WRITE;
/*!40000 ALTER TABLE `app_user_tokens` DISABLE KEYS */;
INSERT INTO `app_user_tokens` VALUES
(8,5,'047cddb0146e7fe2f2298471e9476501fc682c26e01c4271680ee82f4fb42507','2026-11-07 18:29:14','2026-12-07 17:57:31','2026-11-07 17:57:31',NULL),
(11,5,'a184a381f33517fb47ebc0d72962698d8054c70738d8fcc33357527ec6b36e60','2026-11-08 03:23:56','2026-12-07 21:24:28','2026-11-07 21:24:28',NULL),
(12,5,'68b9e2a546b5ef859b79a3dca526558d66c6ce5ddc9480082ffa3f5767f5d73f','2026-11-08 04:52:26','2026-12-08 04:30:27','2026-11-08 04:30:27',NULL),
(13,5,'de6e5ac900caa6c74d291cabd9698030d3504f6423abed28d5426e238bdbbd05','2026-11-08 13:35:53','2026-12-08 11:38:05','2026-11-08 11:38:05',NULL),
(14,5,'c9ca4aac8bd55b7862703159ba77e13daff7ed1907cf15bc5ba4c82facee9b5e','2026-11-10 12:09:55','2026-12-08 16:56:17','2026-11-08 16:56:17',NULL),
(15,8,'c761c1c94d97f0653239d619127656814bcba67b643f537dc584efda9e531e39','2026-11-10 16:21:04','2026-12-08 21:54:51','2026-11-08 21:54:51',NULL),
(25,1,'1cf4100b57d9fb8121f1f5080df58b0f5d40fa0340d425830269e54925a3483f','2026-11-10 19:10:13','2026-12-10 19:10:13','2026-11-10 19:10:13','2026-11-10 19:10:13'),
(26,1,'6c326f0fd76c913166edd727f5a4b1543f682d1195d772cde195f6374c580525','2026-11-10 19:13:15','2026-11-11 19:13:15','2026-11-10 19:13:15','2026-11-10 19:13:15'),
(27,1,'351461dd39a23bf911208fe2303db5ef7ce1ef372379eba4dc02bf2c34c4ba61',NULL,'2026-11-11 19:22:23','2026-11-10 19:22:23','2026-11-10 19:22:23'),
(28,1,'16415acfbba473777804c24fd23fdceddd8468f4e3a4fe22a752bcb208630907',NULL,'2026-11-11 19:23:42','2026-11-10 19:23:42','2026-11-10 19:23:42'),
(29,1,'868fd2270b4c485c4d69b3ea65ab251ee6a9f0038ce30c8e952baea289d16f2e',NULL,'2026-11-11 19:24:19','2026-11-10 19:24:19','2026-11-10 19:24:19'),
(30,1,'c87d8bd925556d368018eba0b69693078f599e4e616f46b21d5b42814063c655',NULL,'2026-11-11 19:24:45','2026-11-10 19:24:45','2026-11-10 19:24:45'),
(31,1,'57946df894fd405ecd0fa5d3312c87f7f2f50b6cc432011f4c099343acf9af9f','2026-11-10 19:25:13','2026-11-11 19:25:13','2026-11-10 19:25:13','2026-11-10 19:25:13'),
(32,1,'21c4b8996538eb641caabb52ccff699f8da22aa28f735c53a0c534bf16c1077c','2026-11-10 20:56:38','2026-11-11 20:56:37','2026-11-10 20:56:37','2026-11-10 20:56:37'),
(33,5,'f22ba9e5cafa9575e5afd43faf54cc19b0c5aa46ae73247fbc66c3fa1465cdc5','2026-11-11 18:02:34','2026-12-10 21:36:08','2026-11-10 21:36:08',NULL),
(34,1,'bffe88b7a2a64a1f39359cd1ea75f5c986ce6d70b20c9a975e9caf2cbe55a0e8','2026-11-10 21:50:48','2026-11-11 21:50:48','2026-11-10 21:50:48','2026-11-10 21:50:48'),
(35,5,'59701fe44ee0d4e8001a35d640d53fe40587debbc407559ec7be2b147f62b603','2026-11-11 18:12:00','2026-12-11 18:02:58','2026-11-11 18:02:58',NULL),
(36,5,'ae16348758be95d7910fb6fd896a21b2677b5fab58411911ece00202726f4468','2026-11-11 18:12:15','2026-12-11 18:12:15','2026-11-11 18:12:15',NULL),
(37,5,'af8a440f2fa567b4d4fd5c0eb6f566c3c961127c9eb596a51b71f8a699f25bdd','2026-11-11 18:15:21','2026-12-11 18:12:34','2026-11-11 18:12:34',NULL),
(38,5,'91d8398484b921691ed655e398e30e56ba31d167479eb3d68de12c73786cea6c','2026-11-11 18:30:21','2026-12-11 18:21:35','2026-11-11 18:21:35',NULL),
(39,10,'caceb3b889fcb650c5460ed39c2a0eee361a583bfa7bd214f1008f6e4b5f332d','2026-11-11 19:18:59','2026-12-11 18:34:02','2026-11-11 18:34:02',NULL),
(40,11,'153546f315ae1d7cf2ee250e3808b02ef67195b1b13072d83f3d352ee40fd170','2026-11-11 20:10:27','2026-12-11 18:55:06','2026-11-11 18:55:06',NULL),
(41,11,'c5a2ce08de0b96fd672eef3f62722a6ef5b0fbfec494a4c8c77f2403b4b3565c','2026-11-11 19:42:32','2026-11-12 19:42:24','2026-11-11 19:42:24','2026-11-11 19:42:24'),
(42,11,'f358a9de9271fcedbd0a7045f4e879082fca0369c7c71d8129eb3531475f453d','2026-11-11 19:43:06','2026-11-12 19:43:05','2026-11-11 19:43:05','2026-11-11 19:43:05'),
(43,1,'98bca1302471cb03f9615f9e63d4e393fe7d83e83705474226b0b8c49f4d4cb4','2026-11-11 19:48:12','2026-11-12 19:48:11','2026-11-11 19:48:11','2026-11-11 19:48:11'),
(44,11,'70f71bf5288312ec26384b2a159f27f2a7fdaf110e65ba8024eca4f61599619c','2026-11-11 19:48:12','2026-11-12 19:48:11','2026-11-11 19:48:11','2026-11-11 19:48:11'),
(45,1,'757b2126998358156631baeda241b8e31d160243ab84b3d7f24914426ce9292a','2026-11-11 19:48:55','2026-11-12 19:48:54','2026-11-11 19:48:54','2026-11-11 19:48:54'),
(46,11,'d3b1d521d80851a1fa1906a4e23319db4e712b4824bfa2e893db01039e369bef','2026-11-11 19:48:56','2026-11-12 19:48:54','2026-11-11 19:48:54','2026-11-11 19:48:54');
/*!40000 ALTER TABLE `app_user_tokens` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `app_users`
--

DROP TABLE IF EXISTS `app_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `app_users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `locale` varchar(5) NOT NULL DEFAULT 'ar',
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `phone` varchar(20) DEFAULT NULL,
  `referral_code` varchar(20) DEFAULT NULL,
  `referred_by_code` varchar(20) DEFAULT NULL,
  `points` int(11) DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `referral_code` (`referral_code`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_users`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `app_users` WRITE;
/*!40000 ALTER TABLE `app_users` DISABLE KEYS */;
INSERT INTO `app_users` VALUES
(1,'محؤوس','m@n..com','ar','$2y$10$/o4VYsO5wK5pO7Cv8RrGrOClEhtLH6gYg/pAdLpmS69fGU/EQi5Y2','2026-11-05 20:59:55',NULL,NULL,NULL,0),
(2,'تجربة','test123@test.com','ar','$2y$10$KObnGWbA3ojnUhDgpfkcPerfN48hIGsLR.Xbj4D0xFz4p9lY/O.mi','2026-11-05 21:03:19','777255617',NULL,NULL,0),
(3,'Itqan API Test','itqan-test-1793926540@example.invalid','ar','$2y$12$e7Y/nmFfrvv0UVuTFPbZJuZi1adFAfy4txR1wy4Cv.3pdCHZ43vvy','2026-11-06 00:55:41',NULL,NULL,NULL,0),
(4,'محروس','m@g.com','ar','$2y$10$FrjBaoRzWj0pCnxtEemICupb4s7Renb8IT0KZBDmuUh6H/2TbyFxe','2026-11-07 11:17:41','777255617',NULL,NULL,0),
(5,'محروس','m@m.com','ar','$2y$12$ePPI2HpE.9tH2lmBeM9yE.fMuULqWnvmGUBWF1SPZBfI3d/kTdeh2','2026-11-07 17:57:31',NULL,NULL,NULL,0),
(8,'محرزس','s@a.com','ar','$2y$12$Ct/aLZcokfYh3SCTWerHReIW3rE7P2NQBft5M1UvMVpgWkx.bLMSe','2026-11-08 21:54:51',NULL,NULL,NULL,0),
(10,'SALAH SSQ','ssqsalah@gmail.com','ar','$2y$12$y5XXDD2P8G.bpVeZD/b1p.nhFtMMzsviIwJ6qpMo9ctsJx1JxbCVS','2026-11-11 18:34:02',NULL,NULL,NULL,0),
(11,'محروس الانسي','comedy.gray@gmail.com','ar','$2y$12$g2Fn9hzaHurc/N8EX6y.oeNS/xCy4.ZlzS9VL6UuunmMQ3G5xEhEm','2026-11-11 18:55:06',NULL,NULL,NULL,0);
/*!40000 ALTER TABLE `app_users` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
INSERT INTO `cache` VALUES
('itqan-cache-cd34dcdd6e3c7502e36799720aa32fc21c9fd8f1','i:4;',1794426552),
('itqan-cache-cd34dcdd6e3c7502e36799720aa32fc21c9fd8f1:timer','i:1794426552;',1794426552);
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `circle_audit_logs`
--

DROP TABLE IF EXISTS `circle_audit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `circle_audit_logs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `circle_id` bigint(20) unsigned DEFAULT NULL,
  `actor_id` int(11) DEFAULT NULL,
  `event_type` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `circle_audit_logs_actor_id_foreign` (`actor_id`),
  KEY `circle_audit_logs_circle_id_created_at_index` (`circle_id`,`created_at`),
  KEY `circle_audit_logs_event_type_created_at_index` (`event_type`,`created_at`),
  CONSTRAINT `circle_audit_logs_actor_id_foreign` FOREIGN KEY (`actor_id`) REFERENCES `app_users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `circle_audit_logs_circle_id_foreign` FOREIGN KEY (`circle_id`) REFERENCES `circles` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `circle_audit_logs`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `circle_audit_logs` WRITE;
/*!40000 ALTER TABLE `circle_audit_logs` DISABLE KEYS */;
INSERT INTO `circle_audit_logs` VALUES
(1,1,1,'invitation_created','تم إنشاء دعوة بدور: member',NULL,'2026-11-10 15:42:44'),
(2,1,NULL,'member_joined','عضو جديد انضم للدائرة',NULL,'2026-11-10 15:43:56'),
(3,1,11,'member_joined','عضو جديد انضم للدائرة',NULL,'2026-11-11 18:59:28');
/*!40000 ALTER TABLE `circle_audit_logs` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `circle_direct_invitations`
--

DROP TABLE IF EXISTS `circle_direct_invitations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `circle_direct_invitations` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` char(36) NOT NULL,
  `circle_id` bigint(20) unsigned NOT NULL,
  `invited_user_id` int(10) unsigned NOT NULL,
  `invited_by` int(10) unsigned NOT NULL,
  `status` enum('pending','accepted','declined','expired','cancelled') NOT NULL DEFAULT 'pending',
  `message` text DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `accepted_at` timestamp NULL DEFAULT NULL,
  `declined_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `cdi_circle_user_status_idx` (`circle_id`,`invited_user_id`,`status`),
  KEY `cdi_invited_user_idx` (`invited_user_id`),
  CONSTRAINT `circle_direct_invitations_circle_id_foreign` FOREIGN KEY (`circle_id`) REFERENCES `circles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `circle_direct_invitations`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `circle_direct_invitations` WRITE;
/*!40000 ALTER TABLE `circle_direct_invitations` DISABLE KEYS */;
INSERT INTO `circle_direct_invitations` VALUES
(1,'460836cf-fe11-4786-adec-03026c0472ac',1,11,1,'accepted','دعوة عبر الإيميل - اختبار','2026-11-18 19:48:55','2026-11-11 19:48:56',NULL,'2026-11-11 19:48:55','2026-11-11 19:48:56');
/*!40000 ALTER TABLE `circle_direct_invitations` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `circle_invitations`
--

DROP TABLE IF EXISTS `circle_invitations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `circle_invitations` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` char(36) NOT NULL,
  `circle_id` bigint(20) unsigned NOT NULL,
  `created_by` int(11) NOT NULL,
  `code_hash` varchar(64) NOT NULL,
  `suggested_role` varchar(30) NOT NULL DEFAULT 'member',
  `max_uses` int(10) unsigned NOT NULL DEFAULT 1,
  `uses_count` int(10) unsigned NOT NULL DEFAULT 0,
  `expires_at` timestamp NULL DEFAULT NULL,
  `revoked_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `circle_invitations_uuid_unique` (`uuid`),
  KEY `circle_invitations_created_by_foreign` (`created_by`),
  KEY `circle_invitations_circle_id_revoked_at_index` (`circle_id`,`revoked_at`),
  KEY `circle_invitations_code_hash_index` (`code_hash`),
  CONSTRAINT `circle_invitations_circle_id_foreign` FOREIGN KEY (`circle_id`) REFERENCES `circles` (`id`) ON DELETE CASCADE,
  CONSTRAINT `circle_invitations_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `app_users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `circle_invitations`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `circle_invitations` WRITE;
/*!40000 ALTER TABLE `circle_invitations` DISABLE KEYS */;
INSERT INTO `circle_invitations` VALUES
(1,'2a1d9e2c-d450-4b68-a8f3-e16e470b82d7',1,1,'1f5eed57305a50e256b246d2addcee824b90775a7f1b41e9007cd1d4ea4769e6','member',1,1,'2026-11-17 15:42:44',NULL,'2026-11-10 15:42:44','2026-11-10 15:43:56'),
(2,'5dd74c9f-605d-43d0-ac3d-500095b33c6d',1,1,'a6879acf9330711b2544004c6be358ebd2a9f68bbaa5feadb05610bb6a346f03','member',5,0,'2026-11-17 15:59:13',NULL,'2026-11-10 15:59:13','2026-11-10 15:59:13'),
(3,'6ab6b992-013e-4d31-b804-0237d7410c66',1,1,'ef797c8118f02dfb649607dd5d3f8c7623048c9c063d532cc95c5ed7a898a64f','member',10,1,'2026-11-18 18:59:16',NULL,'2026-11-11 18:59:16','2026-11-11 18:59:28'),
(4,'4b33be3d-e4ad-4827-9deb-d7773bc99335',3,8,'94ebd9a8666dd63d0ccf4b3b0886d952d437042c268e029e26aa49273b8cb3db','member',10,0,'2026-11-18 19:07:34',NULL,'2026-11-11 19:07:34','2026-11-11 19:07:34'),
(5,'50a683ea-f8e0-4c60-a982-6bd0acc0665c',4,8,'87f54e4d3e10a00dd17261c0747c5b64817190e6b6dc3f1aaf263334bc24aa29','member',5,1,'2026-11-18 19:25:53',NULL,'2026-11-11 19:25:53','2026-11-11 19:25:53');
/*!40000 ALTER TABLE `circle_invitations` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `circle_members`
--

DROP TABLE IF EXISTS `circle_members`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `circle_members` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` char(36) NOT NULL,
  `circle_id` bigint(20) unsigned NOT NULL,
  `user_id` int(11) NOT NULL,
  `role` varchar(30) NOT NULL DEFAULT 'member',
  `relationship` varchar(50) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `joined_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `left_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `circle_members_circle_id_user_id_unique` (`circle_id`,`user_id`),
  UNIQUE KEY `circle_members_uuid_unique` (`uuid`),
  KEY `circle_members_user_id_status_index` (`user_id`,`status`),
  KEY `circle_members_circle_id_status_index` (`circle_id`,`status`),
  CONSTRAINT `circle_members_circle_id_foreign` FOREIGN KEY (`circle_id`) REFERENCES `circles` (`id`) ON DELETE CASCADE,
  CONSTRAINT `circle_members_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `app_users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `circle_members`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `circle_members` WRITE;
/*!40000 ALTER TABLE `circle_members` DISABLE KEYS */;
INSERT INTO `circle_members` VALUES
(1,'118334c1-3816-4635-86ab-21797b9b3e8a',1,1,'owner',NULL,'active','2026-11-10 15:41:05',NULL,'2026-11-10 15:41:05','2026-11-10 15:41:05'),
(4,'2fe766fc-4799-414d-a2ee-fef1730f5e89',3,8,'owner',NULL,'active','2026-11-10 15:50:11',NULL,'2026-11-10 15:50:11','2026-11-10 15:50:11'),
(5,'b52c2604-262e-4e24-88b7-0c4c8bb83cc8',4,8,'owner',NULL,'active','2026-11-10 15:54:24',NULL,'2026-11-10 15:54:24','2026-11-10 15:54:24'),
(6,'dcdcaaf5-b66c-4521-9818-843a9ce89249',5,8,'owner',NULL,'active','2026-11-10 15:56:29',NULL,'2026-11-10 15:56:29','2026-11-10 15:56:29'),
(7,'5a3fcabe-d5b4-49d9-b83c-faf2cf469c9a',6,5,'owner',NULL,'active','2026-11-11 18:03:25',NULL,'2026-11-11 18:03:25','2026-11-11 18:03:25'),
(8,'34d94cee-8473-4464-bd94-569fe1b97811',7,10,'owner',NULL,'active','2026-11-11 18:57:36',NULL,'2026-11-11 18:57:36','2026-11-11 18:57:36'),
(10,'80f6c7af-b2f7-4a78-8cb8-880f4c9175b0',4,1,'member',NULL,'active','2026-11-11 19:26:00',NULL,'2026-11-11 19:26:00','2026-11-11 19:26:00'),
(11,'6365a7bd-9975-431a-bb8b-1cda3835358b',1,8,'member',NULL,'active','2026-11-11 19:27:49',NULL,'2026-11-11 19:27:49','2026-11-11 19:27:49'),
(12,'5c0e38cc-342d-4d0b-99ff-48c64484609f',1,11,'member',NULL,'active','2026-11-11 19:48:56',NULL,'2026-11-11 19:48:56','2026-11-11 19:48:56');
/*!40000 ALTER TABLE `circle_members` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `circle_task_assignments`
--

DROP TABLE IF EXISTS `circle_task_assignments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `circle_task_assignments` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `task_id` bigint(20) unsigned NOT NULL,
  `user_id` int(11) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'pending',
  `progress_value` int(10) unsigned NOT NULL DEFAULT 0,
  `completed_at` timestamp NULL DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `circle_task_assignments_task_id_user_id_unique` (`task_id`,`user_id`),
  KEY `circle_task_assignments_user_id_status_index` (`user_id`,`status`),
  CONSTRAINT `circle_task_assignments_task_id_foreign` FOREIGN KEY (`task_id`) REFERENCES `circle_tasks` (`id`) ON DELETE CASCADE,
  CONSTRAINT `circle_task_assignments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `app_users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `circle_task_assignments`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `circle_task_assignments` WRITE;
/*!40000 ALTER TABLE `circle_task_assignments` DISABLE KEYS */;
INSERT INTO `circle_task_assignments` VALUES
(1,1,1,'pending',0,NULL,NULL,'2026-11-10 17:27:54','2026-11-10 17:27:54'),
(2,2,11,'completed',0,'2026-11-11 19:15:21',NULL,'2026-11-11 19:15:21','2026-11-11 19:15:21'),
(3,3,11,'completed',1,'2026-11-11 19:21:13',NULL,'2026-11-11 19:21:02','2026-11-11 19:21:13'),
(4,4,11,'completed',1,'2026-11-11 19:23:19',NULL,'2026-11-11 19:22:52','2026-11-11 19:23:19'),
(5,5,11,'pending',0,NULL,NULL,'2026-11-11 19:27:49','2026-11-11 19:27:49');
/*!40000 ALTER TABLE `circle_task_assignments` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `circle_tasks`
--

DROP TABLE IF EXISTS `circle_tasks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `circle_tasks` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` char(36) NOT NULL,
  `circle_id` bigint(20) unsigned NOT NULL,
  `created_by` int(11) NOT NULL,
  `title` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `task_type` varchar(30) NOT NULL DEFAULT 'custom',
  `target_value` int(10) unsigned NOT NULL DEFAULT 1,
  `target_unit` varchar(20) NOT NULL DEFAULT 'times',
  `xp_reward` int(10) unsigned NOT NULL DEFAULT 0,
  `due_at` timestamp NULL DEFAULT NULL,
  `priority` varchar(20) NOT NULL DEFAULT 'normal',
  `is_recurring` tinyint(1) NOT NULL DEFAULT 0,
  `recurring_pattern` varchar(30) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `circle_tasks_uuid_unique` (`uuid`),
  KEY `circle_tasks_created_by_foreign` (`created_by`),
  KEY `circle_tasks_circle_id_due_at_index` (`circle_id`,`due_at`),
  CONSTRAINT `circle_tasks_circle_id_foreign` FOREIGN KEY (`circle_id`) REFERENCES `circles` (`id`) ON DELETE CASCADE,
  CONSTRAINT `circle_tasks_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `app_users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `circle_tasks`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `circle_tasks` WRITE;
/*!40000 ALTER TABLE `circle_tasks` DISABLE KEYS */;
INSERT INTO `circle_tasks` VALUES
(1,'630a8d5c-2773-42c4-892e-9806865947c0',1,1,'اقرأ صفحة من القرآن',NULL,'quran',1,'pages',0,NULL,'normal',0,NULL,'2026-11-10 17:27:54','2026-11-10 17:27:54'),
(2,'3f77a040-739d-423a-9813-bf8d2128ceb1',1,1,'اختبار شامل - 19:15:21','تم إنشاؤها آلياً لاختبار النظام','custom',1,'times',0,NULL,'high',0,NULL,'2026-11-11 19:15:21','2026-11-11 19:15:21'),
(3,'5dd41192-a64a-4272-9085-c235e38b74c1',1,1,'مهمة نشطة للاختبار','هذه المهمة قيد الانتظار ويجب أن تظهر في تطبيق محروس','custom',1,'times',0,NULL,'high',0,NULL,'2026-11-11 19:21:02','2026-11-11 19:21:02'),
(4,'80196655-17b2-48eb-9c1e-6ef7a59a16bb',1,1,'التسبيح الجماعي (100 مرة)','مهمة إيمانية جماعية','custom',1,'times',0,NULL,'normal',0,NULL,'2026-11-11 19:22:52','2026-11-11 19:22:52'),
(5,'bba9f328-31f0-47e5-9338-1b8a0f517829',1,1,'مهمة متأخرة للاختبار',NULL,'custom',1,'times',0,'2026-11-09 19:27:49','high',0,NULL,'2026-11-11 19:27:49','2026-11-11 19:27:49');
/*!40000 ALTER TABLE `circle_tasks` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `circle_types`
--

DROP TABLE IF EXISTS `circle_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `circle_types` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(50) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `default_settings` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`default_settings`)),
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `circle_types_key_unique` (`key`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `circle_types`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `circle_types` WRITE;
/*!40000 ALTER TABLE `circle_types` DISABLE KEYS */;
INSERT INTO `circle_types` VALUES
(1,'family','العائلة','دائرة عائلية بأدوار وعلاقات',NULL,1,'2026-11-10 15:39:49','2026-11-10 15:39:49'),
(2,'classroom','الفصل التعليمي','معلمون وطلاب',NULL,1,'2026-11-10 15:39:49','2026-11-10 15:39:49'),
(3,'study_circle','حلقة علم','حلقات تحفيظ ودراسة',NULL,1,'2026-11-10 15:39:49','2026-11-10 15:39:49'),
(4,'goodness','مجموعة خير','مبادرات ومشاركات خيرية',NULL,1,'2026-11-10 15:39:49','2026-11-10 15:39:49'),
(5,'companions','دائرة الرفقة','أصدقاء ورفقة صالحة',NULL,1,'2026-11-10 15:39:49','2026-11-10 15:39:49');
/*!40000 ALTER TABLE `circle_types` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `circle_whisper_templates`
--

DROP TABLE IF EXISTS `circle_whisper_templates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `circle_whisper_templates` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(50) NOT NULL,
  `text_ar` varchar(300) NOT NULL,
  `category` varchar(30) NOT NULL DEFAULT 'encouragement',
  `icon` varchar(60) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(10) unsigned NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `circle_whisper_templates_key_unique` (`key`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `circle_whisper_templates`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `circle_whisper_templates` WRITE;
/*!40000 ALTER TABLE `circle_whisper_templates` DISABLE KEYS */;
INSERT INTO `circle_whisper_templates` VALUES
(1,'well_done','أحسنت، بارك الله فيك','encouragement','star',1,0,'2026-11-10 16:04:48','2026-11-10 16:04:48'),
(2,'keep_going','واصل، أنت قادر بإذن الله','encouragement','fire',1,1,'2026-11-10 16:04:48','2026-11-10 16:04:48'),
(3,'reminder_prayer','لا تنسَ صلاتك اليوم','reminder','bell',1,2,'2026-11-10 16:04:48','2026-11-10 16:04:48'),
(4,'reminder_quran','اقرأ وردك اليوم يا بني','reminder','book',1,3,'2026-11-10 16:04:48','2026-11-10 16:04:48'),
(5,'dua_for_you','أسأل الله أن يوفقك ويسدد خطاك','dua','hands',1,4,'2026-11-10 16:04:48','2026-11-10 16:04:48'),
(6,'proud_of_you','أنا فخور بك، استمر','encouragement','heart',1,5,'2026-11-10 16:04:48','2026-11-10 16:04:48'),
(7,'morning_greeting','صباح الخير، يومك مبارك','greeting','sun',1,6,'2026-11-10 16:04:48','2026-11-10 16:04:48');
/*!40000 ALTER TABLE `circle_whisper_templates` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `circle_whispers`
--

DROP TABLE IF EXISTS `circle_whispers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `circle_whispers` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` char(36) NOT NULL,
  `circle_id` bigint(20) unsigned NOT NULL,
  `sender_id` int(11) NOT NULL,
  `recipient_user_id` int(11) DEFAULT NULL,
  `template_key` varchar(50) NOT NULL,
  `message_text` text DEFAULT NULL,
  `is_anonymous` tinyint(1) NOT NULL DEFAULT 0,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `circle_whispers_uuid_unique` (`uuid`),
  KEY `circle_whispers_sender_id_foreign` (`sender_id`),
  KEY `circle_whispers_circle_id_created_at_index` (`circle_id`,`created_at`),
  KEY `circle_whispers_recipient_user_id_index` (`recipient_user_id`),
  CONSTRAINT `circle_whispers_circle_id_foreign` FOREIGN KEY (`circle_id`) REFERENCES `circles` (`id`) ON DELETE CASCADE,
  CONSTRAINT `circle_whispers_sender_id_foreign` FOREIGN KEY (`sender_id`) REFERENCES `app_users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `circle_whispers`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `circle_whispers` WRITE;
/*!40000 ALTER TABLE `circle_whispers` DISABLE KEYS */;
INSERT INTO `circle_whispers` VALUES
(1,'306d445a-eebf-4c9e-a15f-ff6bd1a3b120',1,1,11,'general','أهلاً بك يا محروس، هذه همسة تجريبية من السيرفر لتأكيد أن النظام يعمل!',0,NULL,'2026-11-11 19:02:21','2026-11-11 19:02:21'),
(2,'153c0b1e-2c2a-407a-b540-1e949c9822fa',1,1,11,'general','همسة اختبارية شاملة - 19:15:21',0,'2026-11-11 19:27:49','2026-11-11 19:15:21','2026-11-11 19:15:21'),
(3,'b1308d3e-f77a-4ea5-a2f9-67a7a2f646ac',1,1,NULL,'general','همسة تجريبية لاختبار الـ Observer',0,NULL,'2026-11-11 19:30:11','2026-11-11 19:30:11'),
(4,'46827766-2ca0-4a54-933a-fec5c70a3950',1,1,NULL,'general','اختبار نهائي - يجب أن يُطلق إشعار',0,NULL,'2026-11-11 19:32:32','2026-11-11 19:32:32'),
(5,'e3cdf731-02cf-4053-b2dd-0780cf0681b1',1,1,NULL,'general','اختبار الإصلاح النهائي',0,NULL,'2026-11-11 19:33:23','2026-11-11 19:33:23'),
(6,'6560b1fa-21a8-4c0f-9827-c0a7769753a2',1,1,11,'general','اختبار بعد الإصلاح',0,NULL,'2026-11-11 19:34:19','2026-11-11 19:34:19'),
(7,'14017962-a590-4e2b-881d-8f21e74365b1',1,1,11,'general','Test EN',0,NULL,'2026-11-11 19:40:22','2026-11-11 19:40:22'),
(8,'97b129b1-aa61-4d61-ad67-1e3d4b08ad4f',1,1,11,'general','اختبار شامل - Observer',0,NULL,'2026-11-11 19:42:28','2026-11-11 19:42:28'),
(9,'e5a227f0-6575-4a91-be02-f664afa76e8a',1,1,11,'general','AR test',0,NULL,'2026-11-11 19:42:30','2026-11-11 19:42:30'),
(10,'710ff9bb-a356-4f5e-a202-f39900020629',1,1,11,'general','EN test',0,NULL,'2026-11-11 19:42:31','2026-11-11 19:42:31');
/*!40000 ALTER TABLE `circle_whispers` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `circles`
--

DROP TABLE IF EXISTS `circles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `circles` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` char(36) NOT NULL,
  `type_id` bigint(20) unsigned NOT NULL,
  `owner_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `privacy_mode` varchar(20) NOT NULL DEFAULT 'private',
  `settings` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`settings`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `circles_uuid_unique` (`uuid`),
  KEY `circles_type_id_foreign` (`type_id`),
  KEY `circles_status_type_id_index` (`status`,`type_id`),
  KEY `circles_owner_id_index` (`owner_id`),
  CONSTRAINT `circles_owner_id_foreign` FOREIGN KEY (`owner_id`) REFERENCES `app_users` (`id`),
  CONSTRAINT `circles_type_id_foreign` FOREIGN KEY (`type_id`) REFERENCES `circle_types` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `circles`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `circles` WRITE;
/*!40000 ALTER TABLE `circles` DISABLE KEYS */;
INSERT INTO `circles` VALUES
(1,'7a3183c9-d9c3-467d-ba9f-3574a0ea9b7a',1,1,'دائرة اختبار - عائلة','دائرة اختبار من Phase 2','active','private','[]','2026-11-10 15:41:05','2026-11-10 15:41:05',NULL),
(3,'dde28504-5c16-42fb-b713-cdecad28d554',1,8,'محروس','لكي','active','private','[]','2026-11-10 15:50:11','2026-11-10 15:50:11',NULL),
(4,'974b7280-7122-4f23-9a8c-1a9e9577aa26',1,8,'k','ff','active','private','[]','2026-11-10 15:54:24','2026-11-10 15:54:24',NULL),
(5,'1d1bd350-780a-4ddf-8449-546de7e6ccff',1,8,'yy','u7','active','private','[]','2026-11-10 15:56:29','2026-11-10 15:56:29',NULL),
(6,'a79a4b95-30b4-4616-9bc8-b6269e9d5a87',3,5,'العائلة','خاصة','active','public','[]','2026-11-11 18:03:25','2026-11-11 18:03:25',NULL),
(7,'70717619-5bf3-4409-8fb6-a19ce3ecb020',2,10,'العالم',NULL,'active','public','[]','2026-11-11 18:57:36','2026-11-11 18:57:36',NULL);
/*!40000 ALTER TABLE `circles` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `contributor_tiers`
--

DROP TABLE IF EXISTS `contributor_tiers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `contributor_tiers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `min_amount` decimal(15,2) DEFAULT 0.00,
  `color_hex` varchar(10) DEFAULT '#9E9E9E',
  `icon_name` varchar(50) DEFAULT 'star',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contributor_tiers`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `contributor_tiers` WRITE;
/*!40000 ALTER TABLE `contributor_tiers` DISABLE KEYS */;
INSERT INTO `contributor_tiers` VALUES
(1,'شريك التأسيس',1000000.00,'#FFD700','diamond'),
(2,'داعم ذهبي',500000.00,'#FFA000','workspace_premium'),
(3,'داعم فضي',100000.00,'#B0BEC5','military_tech'),
(4,'صديق التطبيق',0.00,'#8D6E63','stars');
/*!40000 ALTER TABLE `contributor_tiers` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `contributors`
--

DROP TABLE IF EXISTS `contributors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `contributors` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `country` varchar(50) DEFAULT NULL,
  `amount` decimal(15,2) DEFAULT 0.00,
  `currency` varchar(20) DEFAULT 'ر.ي',
  `tier_id` int(11) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `is_anonymous` tinyint(1) DEFAULT 0,
  `show_amount` tinyint(1) DEFAULT 1,
  `status` varchar(20) DEFAULT 'approved',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contributors`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `contributors` WRITE;
/*!40000 ALTER TABLE `contributors` DISABLE KEYS */;
/*!40000 ALTER TABLE `contributors` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `gamification_achievements`
--

DROP TABLE IF EXISTS `gamification_achievements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `gamification_achievements` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `achievement_key` varchar(100) NOT NULL,
  `title` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `pillar` varchar(30) NOT NULL DEFAULT 'general',
  `rarity` varchar(20) NOT NULL DEFAULT 'common',
  `icon` varchar(80) DEFAULT NULL,
  `requirements` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`requirements`)),
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(10) unsigned NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `gamification_achievements_achievement_key_unique` (`achievement_key`),
  KEY `gamification_achievements_pillar_is_active_index` (`pillar`,`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gamification_achievements`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `gamification_achievements` WRITE;
/*!40000 ALTER TABLE `gamification_achievements` DISABLE KEYS */;
INSERT INTO `gamification_achievements` VALUES
(1,'first_quran','أول قراءة','أول قراءة','quran','common',NULL,'{\"quran.reading\":1}',1,1,'2026-11-07 13:34:57','2026-11-07 13:34:57'),
(2,'first_adhkar','أول ذكر','أول ذكر','adhkar','common',NULL,'{\"adhkar\":1}',1,2,'2026-11-07 13:34:57','2026-11-07 13:34:57'),
(3,'first_dua','أول دعاء','أول دعاء','dua','common',NULL,'{\"dua\":1}',1,3,'2026-11-07 13:34:57','2026-11-07 13:34:57'),
(4,'quran_30','قارئ منتظم','قارئ منتظم','quran','rare',NULL,'{\"quran.reading\":30}',1,10,'2026-11-07 13:34:57','2026-11-07 13:34:57'),
(5,'adhkar_100','حافظ الأذكار','حافظ الأذكار','adhkar','rare',NULL,'{\"adhkar\":100}',1,11,'2026-11-07 13:34:57','2026-11-07 13:34:57'),
(6,'dua_50','داعي الخير','داعي الخير','dua','rare',NULL,'{\"dua\":50}',1,12,'2026-11-07 13:34:57','2026-11-07 13:34:57'),
(7,'share_5','مشارك','مشارك','share','common',NULL,'{\"share\":5}',1,13,'2026-11-07 13:34:57','2026-11-07 13:34:57'),
(8,'total_100','النشيط','النشيط','general','epic',NULL,'{\"_total\":100}',1,20,'2026-11-07 13:34:57','2026-11-07 13:34:57'),
(9,'total_500','المثابر','المثابر','general','legendary',NULL,'{\"_total\":500}',1,21,'2026-11-07 13:34:57','2026-11-07 13:34:57');
/*!40000 ALTER TABLE `gamification_achievements` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `gamification_activities`
--

DROP TABLE IF EXISTS `gamification_activities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `gamification_activities` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `app_user_id` int(11) NOT NULL,
  `activity_type` varchar(60) NOT NULL,
  `source_type` varchar(60) DEFAULT NULL,
  `source_id` bigint(20) unsigned DEFAULT NULL,
  `idempotency_key` varchar(100) NOT NULL,
  `verification_status` varchar(20) NOT NULL DEFAULT 'pending',
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `recorded_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `gamification_activity_user_key_unique` (`app_user_id`,`idempotency_key`),
  KEY `gamification_activity_user_type_index` (`app_user_id`,`activity_type`,`recorded_at`),
  KEY `gamification_activity_status_index` (`verification_status`,`recorded_at`),
  CONSTRAINT `gamification_activities_app_user_id_foreign` FOREIGN KEY (`app_user_id`) REFERENCES `app_users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=99 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gamification_activities`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `gamification_activities` WRITE;
/*!40000 ALTER TABLE `gamification_activities` DISABLE KEYS */;
INSERT INTO `gamification_activities` VALUES
(50,5,'quran.reading','quran',1,'ffdfa99c-46fc-4d79-958d-cc894b830b38','approved','{\"pages\":1,\"claim_method\":\"user_self_report\"}','2026-11-07 21:24:49','2026-11-07 21:24:49','2026-11-07 21:24:49'),
(51,5,'quran.reading','quran',2,'323fba9c-3526-4cea-ab27-4be9c84bbb1b','approved','{\"pages\":1,\"claim_method\":\"user_self_report\"}','2026-11-07 21:24:56','2026-11-07 21:24:56','2026-11-07 21:24:56'),
(52,5,'adhkar','adhkar',NULL,'aea7d019-a181-44cc-a790-e724587b4f41','approved','{\"count\":1,\"claim_method\":\"user_self_report\"}','2026-11-07 21:25:08','2026-11-07 21:25:08','2026-11-07 21:25:08'),
(53,5,'adhkar','adhkar',NULL,'07ae0556-701a-413a-a8c1-95ca4cb2f94e','approved','{\"count\":1,\"claim_method\":\"user_self_report\"}','2026-11-07 21:25:13','2026-11-07 21:25:13','2026-11-07 21:25:13'),
(54,5,'adhkar','adhkar',NULL,'e8f8c488-e0ef-4974-b41d-66b32f528a4c','approved','{\"count\":1,\"claim_method\":\"user_self_report\"}','2026-11-07 21:25:15','2026-11-07 21:25:15','2026-11-07 21:25:15'),
(55,5,'adhkar','adhkar',NULL,'1ade0a03-78b1-41ff-aebd-6189a03d0d89','approved','{\"count\":1,\"claim_method\":\"user_self_report\"}','2026-11-07 21:25:17','2026-11-07 21:25:17','2026-11-07 21:25:17'),
(56,5,'dua','dua',NULL,'0308c5d6-c3f9-4b67-908c-28ab0f3a3bce','approved','{\"claim_method\":\"user_self_report\"}','2026-11-07 21:25:31','2026-11-07 21:25:31','2026-11-07 21:25:31'),
(57,5,'dua','dua',NULL,'ce35e392-41cf-40b0-ae05-0f10a76c3455','approved','{\"claim_method\":\"user_self_report\"}','2026-11-07 21:25:34','2026-11-07 21:25:34','2026-11-07 21:25:34'),
(58,5,'dua','dua',NULL,'0b95a58f-49d6-40ee-a45a-40657220ef7e','approved','{\"claim_method\":\"user_self_report\"}','2026-11-07 21:25:36','2026-11-07 21:25:36','2026-11-07 21:25:36'),
(59,5,'dua','dua',NULL,'3f4906bd-b8ab-4173-b27a-067b907e66d0','approved','{\"claim_method\":\"user_self_report\"}','2026-11-07 21:25:39','2026-11-07 21:25:39','2026-11-07 21:25:39'),
(60,5,'dua','dua',NULL,'4fa905bc-e78d-4f38-9378-a40a5cb2d450','approved','{\"claim_method\":\"user_self_report\"}','2026-11-07 21:25:42','2026-11-07 21:25:42','2026-11-07 21:25:42'),
(61,5,'dua','dua',NULL,'5d5cc23a-3563-436e-aa4a-41ff046bec83','approved','{\"claim_method\":\"user_self_report\"}','2026-11-07 21:25:42','2026-11-07 21:25:42','2026-11-07 21:25:42'),
(63,5,'dua','dua',NULL,'6161349e-424e-4209-adc7-aa3251bf9028','approved','{\"claim_method\":\"user_self_report\"}','2026-11-07 21:25:44','2026-11-07 21:25:44','2026-11-07 21:25:44'),
(64,5,'dua','dua',NULL,'d63a0ca0-787e-417a-b1b9-f6f9a635d276','approved','{\"claim_method\":\"user_self_report\"}','2026-11-07 21:25:46','2026-11-07 21:25:46','2026-11-07 21:25:46'),
(65,5,'dua','dua',NULL,'933e5df9-7a4a-42f6-a1e3-d1505378f926','approved','{\"claim_method\":\"user_self_report\"}','2026-11-07 21:25:46','2026-11-07 21:25:46','2026-11-07 21:25:46'),
(67,5,'dua','dua',NULL,'8f5914ba-966b-4022-9b4e-d46c4c4c3e43','approved','{\"claim_method\":\"user_self_report\"}','2026-11-07 21:25:48','2026-11-07 21:25:48','2026-11-07 21:25:48'),
(68,5,'dua','dua',NULL,'3b928a79-3242-43bd-b68a-428755dbf50f','approved','{\"claim_method\":\"user_self_report\"}','2026-11-07 21:25:50','2026-11-07 21:25:50','2026-11-07 21:25:50'),
(69,5,'dua','dua',NULL,'17229c6b-2d9a-4d3f-8525-3fd88eac726b','approved','{\"claim_method\":\"user_self_report\"}','2026-11-07 21:25:52','2026-11-07 21:25:52','2026-11-07 21:25:52'),
(70,5,'dua','dua',NULL,'6b7e3e76-da8c-40c0-94bf-cf81e10d5802','approved','{\"claim_method\":\"user_self_report\"}','2026-11-07 21:25:53','2026-11-07 21:25:53','2026-11-07 21:25:53'),
(71,5,'dua','dua',NULL,'af2104f3-7007-4df5-a6d1-1f1f859d0d92','approved','{\"claim_method\":\"user_self_report\"}','2026-11-07 21:25:54','2026-11-07 21:25:54','2026-11-07 21:25:54'),
(72,5,'dua','dua',NULL,'80f1afac-a974-4ed0-8157-6d05d29d34cb','approved','{\"claim_method\":\"user_self_report\"}','2026-11-07 21:25:56','2026-11-07 21:25:56','2026-11-07 21:25:56'),
(73,5,'quran.reading','quran',3,'a1b631e1-6d2e-40dc-bc99-1552adb085db','approved','{\"pages\":1,\"claim_method\":\"user_self_report\"}','2026-11-08 03:19:32','2026-11-08 03:19:32','2026-11-08 03:19:32'),
(74,5,'quran.reading','quran',4,'e71004f6-46bb-45e8-ad92-7c68f7032d29','approved','{\"pages\":1,\"claim_method\":\"user_self_report\"}','2026-11-08 03:19:40','2026-11-08 03:19:40','2026-11-08 03:19:40'),
(75,5,'quran.reading','quran',1,'5d67f67d-995d-4872-9b8b-0610738c8ca5','approved','{\"pages\":1,\"claim_method\":\"user_self_report\"}','2026-11-08 11:38:46','2026-11-08 11:38:46','2026-11-08 11:38:46'),
(76,5,'quran.reading','quran',2,'d74e69c3-0bfa-42f6-acf0-42e755cd0b45','approved','{\"pages\":1,\"claim_method\":\"user_self_report\"}','2026-11-08 11:39:27','2026-11-08 11:39:27','2026-11-08 11:39:27'),
(77,5,'quran.reading','quran',3,'9fd5148e-c90b-4187-b028-589adc091a26','approved','{\"pages\":1,\"claim_method\":\"user_self_report\"}','2026-11-08 11:39:31','2026-11-08 11:39:31','2026-11-08 11:39:31'),
(78,5,'adhkar','adhkar',NULL,'816bf08a-ed38-4108-b5be-966c3cd43b9a','approved','{\"count\":1,\"claim_method\":\"user_self_report\"}','2026-11-08 11:40:25','2026-11-08 11:40:25','2026-11-08 11:40:25'),
(79,5,'adhkar','adhkar',NULL,'e3b45d70-1ebd-447a-9248-028b758c0fe9','approved','{\"count\":3,\"claim_method\":\"user_self_report\"}','2026-11-08 11:40:37','2026-11-08 11:40:37','2026-11-08 11:40:37'),
(80,5,'adhkar','adhkar',NULL,'07d99e15-3f8a-401f-9090-0537075e8cc8','approved','{\"count\":1,\"claim_method\":\"user_self_report\"}','2026-11-08 11:40:42','2026-11-08 11:40:42','2026-11-08 11:40:42'),
(81,5,'adhkar','adhkar',NULL,'982ca0a5-39cf-4e6f-9a53-e795b6ec0119','approved','{\"count\":1,\"claim_method\":\"user_self_report\"}','2026-11-08 11:40:47','2026-11-08 11:40:47','2026-11-08 11:40:47'),
(82,5,'adhkar','adhkar',NULL,'6092b7c5-996d-4265-8022-5e86fd6aa24f','approved','{\"count\":1,\"claim_method\":\"user_self_report\"}','2026-11-08 11:40:53','2026-11-08 11:40:53','2026-11-08 11:40:53'),
(83,5,'quran.reading','quran',1,'4c9539f9-b310-42c5-b3d5-db47acf68c94','approved','{\"pages\":1,\"claim_method\":\"user_self_report\"}','2026-11-08 16:56:25','2026-11-08 16:56:25','2026-11-08 16:56:25'),
(84,5,'quran.reading','quran',2,'80dda93e-e81d-46cc-b328-753d03c30847','approved','{\"pages\":1,\"claim_method\":\"user_self_report\"}','2026-11-08 16:57:31','2026-11-08 16:57:31','2026-11-08 16:57:31'),
(85,5,'quran.reading','quran',3,'197591de-58a6-46ad-ba68-9bd2f669ecf9','approved','{\"pages\":1,\"claim_method\":\"user_self_report\"}','2026-11-08 16:57:33','2026-11-08 16:57:33','2026-11-08 16:57:33'),
(86,5,'quran.reading','quran',4,'0563a582-0343-4de7-9861-979de847542f','approved','{\"pages\":1,\"claim_method\":\"user_self_report\"}','2026-11-08 16:57:38','2026-11-08 16:57:38','2026-11-08 16:57:38'),
(87,5,'quran.reading','quran',5,'49b48da9-bdc4-4785-9862-93825abbd31f','approved','{\"pages\":1,\"claim_method\":\"user_self_report\"}','2026-11-08 16:57:53','2026-11-08 16:57:53','2026-11-08 16:57:53'),
(88,5,'quran.reading','quran',6,'cbdba6e8-3b8a-4ea8-a490-79b20b8abbf0','approved','{\"pages\":1,\"claim_method\":\"user_self_report\"}','2026-11-08 16:57:56','2026-11-08 16:57:56','2026-11-08 16:57:56'),
(89,5,'adhkar','adhkar',NULL,'7af533a9-602e-4993-85dc-47405afb3012','approved','{\"count\":1,\"claim_method\":\"user_self_report\"}','2026-11-08 16:58:05','2026-11-08 16:58:05','2026-11-08 16:58:05'),
(90,5,'adhkar','adhkar',NULL,'8918741e-1d6f-4985-a52b-fa1ce641299e','approved','{\"count\":3,\"claim_method\":\"user_self_report\"}','2026-11-08 16:58:11','2026-11-08 16:58:11','2026-11-08 16:58:11'),
(91,5,'adhkar','adhkar',NULL,'dc09e548-1d9f-4643-be77-a4cf5b372d99','approved','{\"count\":1,\"claim_method\":\"user_self_report\"}','2026-11-08 16:58:13','2026-11-08 16:58:13','2026-11-08 16:58:13'),
(92,5,'adhkar','adhkar',NULL,'e55557e1-1edc-42c9-a1b0-c4a18fe08602','approved','{\"count\":1,\"claim_method\":\"user_self_report\"}','2026-11-08 16:58:18','2026-11-08 16:58:18','2026-11-08 16:58:18'),
(93,5,'adhkar','adhkar',NULL,'ec14cddd-efc5-4317-b0ff-f6081fe45bc3','approved','{\"count\":1,\"claim_method\":\"user_self_report\"}','2026-11-08 16:58:21','2026-11-08 16:58:21','2026-11-08 16:58:21'),
(94,5,'adhkar','adhkar',NULL,'07ee1bfe-e70e-418d-9a67-42a8a6b1ba0b','approved','{\"count\":3,\"claim_method\":\"user_self_report\"}','2026-11-08 16:58:26','2026-11-08 16:58:26','2026-11-08 16:58:26'),
(95,5,'adhkar','adhkar',NULL,'f01c677d-9581-4ee8-a00d-924e57f139ec','approved','{\"count\":1,\"claim_method\":\"user_self_report\"}','2026-11-08 16:58:36','2026-11-08 16:58:36','2026-11-08 16:58:36'),
(96,5,'dua','dua',NULL,'9a6f4e69-98bb-4d38-a35b-7117c413fb8c','approved','{\"claim_method\":\"user_self_report\"}','2026-11-08 22:03:05','2026-11-08 22:03:05','2026-11-08 22:03:05'),
(97,8,'quran.reading','quran',187,'7e726d9e-7b41-454a-b2c1-a1ea5172df81','approved','{\"pages\":1,\"claim_method\":\"user_self_report\"}','2026-11-10 16:21:03','2026-11-10 16:21:03','2026-11-10 16:21:03'),
(98,5,'quran.reading','quran',1,'1c2737ee-5477-4a90-ba03-17df83068c7f','approved','{\"pages\":1,\"claim_method\":\"user_self_report\"}','2026-11-11 16:59:03','2026-11-11 16:59:03','2026-11-11 16:59:03');
/*!40000 ALTER TABLE `gamification_activities` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `gamification_activity_days`
--

DROP TABLE IF EXISTS `gamification_activity_days`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `gamification_activity_days` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `app_user_id` int(11) NOT NULL,
  `activity_date` date NOT NULL,
  `activity_count` int(10) unsigned NOT NULL DEFAULT 0,
  `pillars` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`pillars`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `gam_activity_day_unique` (`app_user_id`,`activity_date`),
  KEY `gamification_activity_days_app_user_id_activity_date_index` (`app_user_id`,`activity_date`),
  CONSTRAINT `gamification_activity_days_app_user_id_foreign` FOREIGN KEY (`app_user_id`) REFERENCES `app_users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=84 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gamification_activity_days`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `gamification_activity_days` WRITE;
/*!40000 ALTER TABLE `gamification_activity_days` DISABLE KEYS */;
INSERT INTO `gamification_activity_days` VALUES
(37,5,'2026-11-07',21,'{\"quran\":2,\"adhkar\":4,\"dua\":15}','2026-11-07 21:24:49','2026-11-07 21:25:56'),
(58,5,'2026-11-08',24,'{\"quran\":11,\"adhkar\":12,\"dua\":1}','2026-11-08 03:19:32','2026-11-08 22:03:05'),
(82,8,'2026-11-10',1,'{\"quran\":1}','2026-11-10 16:21:03','2026-11-10 16:21:03'),
(83,5,'2026-11-11',1,'{\"quran\":1}','2026-11-11 16:59:03','2026-11-11 16:59:03');
/*!40000 ALTER TABLE `gamification_activity_days` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `gamification_coin_transactions`
--

DROP TABLE IF EXISTS `gamification_coin_transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `gamification_coin_transactions` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `app_user_id` int(11) NOT NULL,
  `activity_id` bigint(20) unsigned DEFAULT NULL,
  `amount` bigint(20) NOT NULL,
  `balance_after` bigint(20) NOT NULL,
  `reason` varchar(100) NOT NULL,
  `idempotency_key` varchar(100) DEFAULT NULL,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `gamification_coin_user_key_unique` (`app_user_id`,`idempotency_key`),
  UNIQUE KEY `gamification_coin_transactions_activity_id_unique` (`activity_id`),
  KEY `gamification_coin_transactions_app_user_id_created_at_index` (`app_user_id`,`created_at`),
  CONSTRAINT `gamification_coin_transactions_activity_id_foreign` FOREIGN KEY (`activity_id`) REFERENCES `gamification_activities` (`id`),
  CONSTRAINT `gamification_coin_transactions_app_user_id_foreign` FOREIGN KEY (`app_user_id`) REFERENCES `app_users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=102 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gamification_coin_transactions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `gamification_coin_transactions` WRITE;
/*!40000 ALTER TABLE `gamification_coin_transactions` DISABLE KEYS */;
INSERT INTO `gamification_coin_transactions` VALUES
(48,5,NULL,2,2,'task_completion','task:86:coins','{\"origin\":\"task_reward\"}','2026-11-07 21:24:49','2026-11-07 21:24:49'),
(49,5,50,1,3,'quran.reading','ffdfa99c-46fc-4d79-958d-cc894b830b38','{\"origin\":\"gamification_engine\"}','2026-11-07 21:24:49','2026-11-07 21:24:49'),
(50,5,51,1,4,'quran.reading','323fba9c-3526-4cea-ab27-4be9c84bbb1b','{\"origin\":\"gamification_engine\"}','2026-11-07 21:24:56','2026-11-07 21:24:56'),
(51,5,NULL,2,6,'task_completion','task:92:coins','{\"origin\":\"task_reward\"}','2026-11-07 21:25:08','2026-11-07 21:25:08'),
(52,5,52,1,7,'adhkar','aea7d019-a181-44cc-a790-e724587b4f41','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:08','2026-11-07 21:25:08'),
(53,5,53,1,8,'adhkar','07ae0556-701a-413a-a8c1-95ca4cb2f94e','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:13','2026-11-07 21:25:13'),
(54,5,54,1,9,'adhkar','e8f8c488-e0ef-4974-b41d-66b32f528a4c','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:15','2026-11-07 21:25:15'),
(55,5,55,1,10,'adhkar','1ade0a03-78b1-41ff-aebd-6189a03d0d89','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:17','2026-11-07 21:25:17'),
(56,5,NULL,2,12,'task_completion','task:104:coins','{\"origin\":\"task_reward\"}','2026-11-07 21:25:31','2026-11-07 21:25:31'),
(57,5,56,1,13,'dua','0308c5d6-c3f9-4b67-908c-28ab0f3a3bce','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:31','2026-11-07 21:25:31'),
(58,5,57,1,14,'dua','ce35e392-41cf-40b0-ae05-0f10a76c3455','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:34','2026-11-07 21:25:34'),
(59,5,58,1,15,'dua','0b95a58f-49d6-40ee-a45a-40657220ef7e','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:36','2026-11-07 21:25:36'),
(60,5,59,1,16,'dua','3f4906bd-b8ab-4173-b27a-067b907e66d0','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:39','2026-11-07 21:25:39'),
(61,5,NULL,2,18,'task_completion','task:105:coins','{\"origin\":\"task_reward\"}','2026-11-07 21:25:42','2026-11-07 21:25:42'),
(62,5,60,1,19,'dua','4fa905bc-e78d-4f38-9378-a40a5cb2d450','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:42','2026-11-07 21:25:42'),
(63,5,61,1,20,'dua','5d5cc23a-3563-436e-aa4a-41ff046bec83','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:42','2026-11-07 21:25:42'),
(64,5,63,1,21,'dua','6161349e-424e-4209-adc7-aa3251bf9028','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:44','2026-11-07 21:25:44'),
(65,5,64,1,22,'dua','d63a0ca0-787e-417a-b1b9-f6f9a635d276','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:46','2026-11-07 21:25:46'),
(66,5,65,1,23,'dua','933e5df9-7a4a-42f6-a1e3-d1505378f926','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:46','2026-11-07 21:25:46'),
(67,5,67,1,24,'dua','8f5914ba-966b-4022-9b4e-d46c4c4c3e43','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:48','2026-11-07 21:25:48'),
(68,5,68,1,25,'dua','3b928a79-3242-43bd-b68a-428755dbf50f','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:50','2026-11-07 21:25:50'),
(69,5,69,1,26,'dua','17229c6b-2d9a-4d3f-8525-3fd88eac726b','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:52','2026-11-07 21:25:52'),
(70,5,70,1,27,'dua','6b7e3e76-da8c-40c0-94bf-cf81e10d5802','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:53','2026-11-07 21:25:53'),
(71,5,71,1,28,'dua','af2104f3-7007-4df5-a6d1-1f1f859d0d92','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:54','2026-11-07 21:25:54'),
(72,5,72,1,29,'dua','80f1afac-a974-4ed0-8157-6d05d29d34cb','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:56','2026-11-07 21:25:56'),
(73,5,73,1,30,'quran.reading','a1b631e1-6d2e-40dc-bc99-1552adb085db','{\"origin\":\"gamification_engine\"}','2026-11-08 03:19:32','2026-11-08 03:19:32'),
(74,5,74,1,31,'quran.reading','e71004f6-46bb-45e8-ad92-7c68f7032d29','{\"origin\":\"gamification_engine\"}','2026-11-08 03:19:40','2026-11-08 03:19:40'),
(75,5,75,1,32,'quran.reading','5d67f67d-995d-4872-9b8b-0610738c8ca5','{\"origin\":\"gamification_engine\"}','2026-11-08 11:38:46','2026-11-08 11:38:46'),
(76,5,76,1,33,'quran.reading','d74e69c3-0bfa-42f6-acf0-42e755cd0b45','{\"origin\":\"gamification_engine\"}','2026-11-08 11:39:27','2026-11-08 11:39:27'),
(77,5,NULL,3,36,'task_completion','task:135:coins','{\"origin\":\"task_reward\"}','2026-11-08 11:39:31','2026-11-08 11:39:31'),
(78,5,77,1,37,'quran.reading','9fd5148e-c90b-4187-b028-589adc091a26','{\"origin\":\"gamification_engine\"}','2026-11-08 11:39:31','2026-11-08 11:39:31'),
(79,5,78,1,38,'adhkar','816bf08a-ed38-4108-b5be-966c3cd43b9a','{\"origin\":\"gamification_engine\"}','2026-11-08 11:40:25','2026-11-08 11:40:25'),
(80,5,79,1,39,'adhkar','e3b45d70-1ebd-447a-9248-028b758c0fe9','{\"origin\":\"gamification_engine\"}','2026-11-08 11:40:37','2026-11-08 11:40:37'),
(81,5,80,1,40,'adhkar','07d99e15-3f8a-401f-9090-0537075e8cc8','{\"origin\":\"gamification_engine\"}','2026-11-08 11:40:42','2026-11-08 11:40:42'),
(82,5,81,1,41,'adhkar','982ca0a5-39cf-4e6f-9a53-e795b6ec0119','{\"origin\":\"gamification_engine\"}','2026-11-08 11:40:47','2026-11-08 11:40:47'),
(83,5,82,1,42,'adhkar','6092b7c5-996d-4265-8022-5e86fd6aa24f','{\"origin\":\"gamification_engine\"}','2026-11-08 11:40:53','2026-11-08 11:40:53'),
(84,5,83,1,43,'quran.reading','4c9539f9-b310-42c5-b3d5-db47acf68c94','{\"origin\":\"gamification_engine\"}','2026-11-08 16:56:25','2026-11-08 16:56:25'),
(85,5,84,1,44,'quran.reading','80dda93e-e81d-46cc-b328-753d03c30847','{\"origin\":\"gamification_engine\"}','2026-11-08 16:57:31','2026-11-08 16:57:31'),
(86,5,85,1,45,'quran.reading','197591de-58a6-46ad-ba68-9bd2f669ecf9','{\"origin\":\"gamification_engine\"}','2026-11-08 16:57:33','2026-11-08 16:57:33'),
(87,5,86,1,46,'quran.reading','0563a582-0343-4de7-9861-979de847542f','{\"origin\":\"gamification_engine\"}','2026-11-08 16:57:39','2026-11-08 16:57:39'),
(88,5,87,1,47,'quran.reading','49b48da9-bdc4-4785-9862-93825abbd31f','{\"origin\":\"gamification_engine\"}','2026-11-08 16:57:53','2026-11-08 16:57:53'),
(89,5,88,1,48,'quran.reading','cbdba6e8-3b8a-4ea8-a490-79b20b8abbf0','{\"origin\":\"gamification_engine\"}','2026-11-08 16:57:56','2026-11-08 16:57:56'),
(90,5,89,1,49,'adhkar','7af533a9-602e-4993-85dc-47405afb3012','{\"origin\":\"gamification_engine\"}','2026-11-08 16:58:05','2026-11-08 16:58:05'),
(91,5,90,1,50,'adhkar','8918741e-1d6f-4985-a52b-fa1ce641299e','{\"origin\":\"gamification_engine\"}','2026-11-08 16:58:11','2026-11-08 16:58:11'),
(92,5,91,1,51,'adhkar','dc09e548-1d9f-4643-be77-a4cf5b372d99','{\"origin\":\"gamification_engine\"}','2026-11-08 16:58:13','2026-11-08 16:58:13'),
(93,5,92,1,52,'adhkar','e55557e1-1edc-42c9-a1b0-c4a18fe08602','{\"origin\":\"gamification_engine\"}','2026-11-08 16:58:18','2026-11-08 16:58:18'),
(94,5,NULL,2,54,'task_completion','task:150:coins','{\"origin\":\"task_reward\"}','2026-11-08 16:58:21','2026-11-08 16:58:21'),
(95,5,93,1,55,'adhkar','ec14cddd-efc5-4317-b0ff-f6081fe45bc3','{\"origin\":\"gamification_engine\"}','2026-11-08 16:58:21','2026-11-08 16:58:21'),
(96,5,94,1,56,'adhkar','07ee1bfe-e70e-418d-9a67-42a8a6b1ba0b','{\"origin\":\"gamification_engine\"}','2026-11-08 16:58:26','2026-11-08 16:58:26'),
(97,5,95,1,57,'adhkar','f01c677d-9581-4ee8-a00d-924e57f139ec','{\"origin\":\"gamification_engine\"}','2026-11-08 16:58:36','2026-11-08 16:58:36'),
(98,5,96,1,58,'dua','9a6f4e69-98bb-4d38-a35b-7117c413fb8c','{\"origin\":\"gamification_engine\"}','2026-11-08 22:03:05','2026-11-08 22:03:05'),
(99,8,NULL,2,2,'task_completion','task:205:coins','{\"origin\":\"task_reward\"}','2026-11-10 16:21:03','2026-11-10 16:21:03'),
(100,8,97,1,3,'quran.reading','7e726d9e-7b41-454a-b2c1-a1ea5172df81','{\"origin\":\"gamification_engine\"}','2026-11-10 16:21:03','2026-11-10 16:21:03'),
(101,5,98,1,59,'quran.reading','1c2737ee-5477-4a90-ba03-17df83068c7f','{\"origin\":\"gamification_engine\"}','2026-11-11 16:59:03','2026-11-11 16:59:03');
/*!40000 ALTER TABLE `gamification_coin_transactions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `gamification_coin_wallets`
--

DROP TABLE IF EXISTS `gamification_coin_wallets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `gamification_coin_wallets` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `app_user_id` int(11) NOT NULL,
  `balance` bigint(20) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `gamification_coin_wallets_app_user_id_unique` (`app_user_id`),
  CONSTRAINT `gamification_coin_wallets_app_user_id_foreign` FOREIGN KEY (`app_user_id`) REFERENCES `app_users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gamification_coin_wallets`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `gamification_coin_wallets` WRITE;
/*!40000 ALTER TABLE `gamification_coin_wallets` DISABLE KEYS */;
INSERT INTO `gamification_coin_wallets` VALUES
(18,5,59,'2026-11-07 21:24:49','2026-11-11 16:59:03'),
(24,8,3,'2026-11-10 16:21:03','2026-11-10 16:21:03');
/*!40000 ALTER TABLE `gamification_coin_wallets` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `gamification_referral_clicks`
--

DROP TABLE IF EXISTS `gamification_referral_clicks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `gamification_referral_clicks` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `referral_code_id` bigint(20) unsigned NOT NULL,
  `visited_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `source` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `gamification_referral_clicks_referral_code_id_visited_at_index` (`referral_code_id`,`visited_at`),
  CONSTRAINT `gamification_referral_clicks_referral_code_id_foreign` FOREIGN KEY (`referral_code_id`) REFERENCES `gamification_referral_codes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gamification_referral_clicks`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `gamification_referral_clicks` WRITE;
/*!40000 ALTER TABLE `gamification_referral_clicks` DISABLE KEYS */;
/*!40000 ALTER TABLE `gamification_referral_clicks` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `gamification_referral_codes`
--

DROP TABLE IF EXISTS `gamification_referral_codes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `gamification_referral_codes` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `app_user_id` int(11) NOT NULL,
  `code` varchar(32) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `gamification_referral_codes_app_user_id_unique` (`app_user_id`),
  UNIQUE KEY `gamification_referral_codes_code_unique` (`code`),
  CONSTRAINT `gamification_referral_codes_app_user_id_foreign` FOREIGN KEY (`app_user_id`) REFERENCES `app_users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gamification_referral_codes`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `gamification_referral_codes` WRITE;
/*!40000 ALTER TABLE `gamification_referral_codes` DISABLE KEYS */;
INSERT INTO `gamification_referral_codes` VALUES
(1,1,'1YMXE0GHVU',1,'2026-11-07 13:51:17','2026-11-07 13:51:17');
/*!40000 ALTER TABLE `gamification_referral_codes` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `gamification_referrals`
--

DROP TABLE IF EXISTS `gamification_referrals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `gamification_referrals` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `referrer_app_user_id` int(11) NOT NULL,
  `referred_app_user_id` int(11) NOT NULL,
  `referral_code_id` bigint(20) unsigned NOT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'registered',
  `registered_at` timestamp NULL DEFAULT NULL,
  `first_activity_reported_at` timestamp NULL DEFAULT NULL,
  `qualified_at` timestamp NULL DEFAULT NULL,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `gamification_referrals_referred_app_user_id_unique` (`referred_app_user_id`),
  KEY `gamification_referrals_referral_code_id_foreign` (`referral_code_id`),
  KEY `gamification_referrals_referrer_app_user_id_status_index` (`referrer_app_user_id`,`status`),
  KEY `gamification_referrals_status_registered_at_index` (`status`,`registered_at`),
  CONSTRAINT `gamification_referrals_referral_code_id_foreign` FOREIGN KEY (`referral_code_id`) REFERENCES `gamification_referral_codes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `gamification_referrals_referred_app_user_id_foreign` FOREIGN KEY (`referred_app_user_id`) REFERENCES `app_users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `gamification_referrals_referrer_app_user_id_foreign` FOREIGN KEY (`referrer_app_user_id`) REFERENCES `app_users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gamification_referrals`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `gamification_referrals` WRITE;
/*!40000 ALTER TABLE `gamification_referrals` DISABLE KEYS */;
/*!40000 ALTER TABLE `gamification_referrals` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `gamification_reward_audits`
--

DROP TABLE IF EXISTS `gamification_reward_audits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `gamification_reward_audits` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `app_user_id` int(11) NOT NULL,
  `reward_type` varchar(20) NOT NULL,
  `ledger_transaction_id` bigint(20) unsigned NOT NULL,
  `source_type` varchar(50) DEFAULT NULL,
  `source_id` bigint(20) unsigned DEFAULT NULL,
  `amount` decimal(18,4) NOT NULL,
  `balance_after` decimal(18,4) NOT NULL,
  `idempotency_key` varchar(191) DEFAULT NULL,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `gamification_reward_audit_transaction_unique` (`reward_type`,`ledger_transaction_id`),
  KEY `gamification_reward_audits_app_user_id_created_at_index` (`app_user_id`,`created_at`),
  KEY `gamification_reward_audits_source_type_source_id_index` (`source_type`,`source_id`),
  CONSTRAINT `gamification_reward_audits_app_user_id_foreign` FOREIGN KEY (`app_user_id`) REFERENCES `app_users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=208 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gamification_reward_audits`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `gamification_reward_audits` WRITE;
/*!40000 ALTER TABLE `gamification_reward_audits` DISABLE KEYS */;
INSERT INTO `gamification_reward_audits` VALUES
(100,5,'xp',53,'task',NULL,20.0000,20.0000,'task:86:xp','{\"origin\":\"task_reward\"}','2026-11-07 21:24:49'),
(101,5,'coin',48,'task',NULL,2.0000,2.0000,'task:86:coins','{\"origin\":\"task_reward\"}','2026-11-07 21:24:49'),
(102,5,'xp',54,'activity',50,10.0000,30.0000,'ffdfa99c-46fc-4d79-958d-cc894b830b38','{\"origin\":\"gamification_engine\"}','2026-11-07 21:24:49'),
(103,5,'coin',49,'activity',50,1.0000,3.0000,'ffdfa99c-46fc-4d79-958d-cc894b830b38','{\"origin\":\"gamification_engine\"}','2026-11-07 21:24:49'),
(104,5,'xp',55,'activity',51,10.0000,40.0000,'323fba9c-3526-4cea-ab27-4be9c84bbb1b','{\"origin\":\"gamification_engine\"}','2026-11-07 21:24:56'),
(105,5,'coin',50,'activity',51,1.0000,4.0000,'323fba9c-3526-4cea-ab27-4be9c84bbb1b','{\"origin\":\"gamification_engine\"}','2026-11-07 21:24:56'),
(106,5,'xp',56,'task',NULL,15.0000,55.0000,'task:92:xp','{\"origin\":\"task_reward\"}','2026-11-07 21:25:08'),
(107,5,'coin',51,'task',NULL,2.0000,6.0000,'task:92:coins','{\"origin\":\"task_reward\"}','2026-11-07 21:25:08'),
(108,5,'xp',57,'activity',52,5.0000,60.0000,'aea7d019-a181-44cc-a790-e724587b4f41','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:08'),
(109,5,'coin',52,'activity',52,1.0000,7.0000,'aea7d019-a181-44cc-a790-e724587b4f41','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:08'),
(110,5,'xp',58,'activity',53,5.0000,65.0000,'07ae0556-701a-413a-a8c1-95ca4cb2f94e','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:13'),
(111,5,'coin',53,'activity',53,1.0000,8.0000,'07ae0556-701a-413a-a8c1-95ca4cb2f94e','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:13'),
(112,5,'xp',59,'activity',54,5.0000,70.0000,'e8f8c488-e0ef-4974-b41d-66b32f528a4c','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:15'),
(113,5,'coin',54,'activity',54,1.0000,9.0000,'e8f8c488-e0ef-4974-b41d-66b32f528a4c','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:15'),
(114,5,'xp',60,'activity',55,5.0000,75.0000,'1ade0a03-78b1-41ff-aebd-6189a03d0d89','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:17'),
(115,5,'coin',55,'activity',55,1.0000,10.0000,'1ade0a03-78b1-41ff-aebd-6189a03d0d89','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:17'),
(116,5,'xp',61,'task',NULL,15.0000,90.0000,'task:104:xp','{\"origin\":\"task_reward\"}','2026-11-07 21:25:31'),
(117,5,'coin',56,'task',NULL,2.0000,12.0000,'task:104:coins','{\"origin\":\"task_reward\"}','2026-11-07 21:25:31'),
(118,5,'xp',62,'activity',56,5.0000,95.0000,'0308c5d6-c3f9-4b67-908c-28ab0f3a3bce','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:31'),
(119,5,'coin',57,'activity',56,1.0000,13.0000,'0308c5d6-c3f9-4b67-908c-28ab0f3a3bce','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:31'),
(120,5,'xp',63,'activity',57,5.0000,100.0000,'ce35e392-41cf-40b0-ae05-0f10a76c3455','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:34'),
(121,5,'coin',58,'activity',57,1.0000,14.0000,'ce35e392-41cf-40b0-ae05-0f10a76c3455','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:34'),
(122,5,'xp',64,'activity',58,5.0000,105.0000,'0b95a58f-49d6-40ee-a45a-40657220ef7e','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:36'),
(123,5,'coin',59,'activity',58,1.0000,15.0000,'0b95a58f-49d6-40ee-a45a-40657220ef7e','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:36'),
(124,5,'xp',65,'activity',59,5.0000,110.0000,'3f4906bd-b8ab-4173-b27a-067b907e66d0','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:39'),
(125,5,'coin',60,'activity',59,1.0000,16.0000,'3f4906bd-b8ab-4173-b27a-067b907e66d0','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:39'),
(126,5,'xp',66,'task',NULL,20.0000,130.0000,'task:105:xp','{\"origin\":\"task_reward\"}','2026-11-07 21:25:42'),
(127,5,'coin',61,'task',NULL,2.0000,18.0000,'task:105:coins','{\"origin\":\"task_reward\"}','2026-11-07 21:25:42'),
(128,5,'xp',67,'activity',60,5.0000,135.0000,'4fa905bc-e78d-4f38-9378-a40a5cb2d450','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:42'),
(129,5,'coin',62,'activity',60,1.0000,19.0000,'4fa905bc-e78d-4f38-9378-a40a5cb2d450','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:42'),
(130,5,'xp',68,'activity',61,5.0000,140.0000,'5d5cc23a-3563-436e-aa4a-41ff046bec83','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:42'),
(131,5,'coin',63,'activity',61,1.0000,20.0000,'5d5cc23a-3563-436e-aa4a-41ff046bec83','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:42'),
(132,5,'xp',69,'activity',63,5.0000,145.0000,'6161349e-424e-4209-adc7-aa3251bf9028','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:44'),
(133,5,'coin',64,'activity',63,1.0000,21.0000,'6161349e-424e-4209-adc7-aa3251bf9028','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:44'),
(134,5,'xp',70,'activity',64,5.0000,150.0000,'d63a0ca0-787e-417a-b1b9-f6f9a635d276','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:46'),
(135,5,'coin',65,'activity',64,1.0000,22.0000,'d63a0ca0-787e-417a-b1b9-f6f9a635d276','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:46'),
(136,5,'xp',71,'activity',65,5.0000,155.0000,'933e5df9-7a4a-42f6-a1e3-d1505378f926','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:46'),
(137,5,'coin',66,'activity',65,1.0000,23.0000,'933e5df9-7a4a-42f6-a1e3-d1505378f926','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:46'),
(138,5,'xp',72,'activity',67,5.0000,160.0000,'8f5914ba-966b-4022-9b4e-d46c4c4c3e43','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:48'),
(139,5,'coin',67,'activity',67,1.0000,24.0000,'8f5914ba-966b-4022-9b4e-d46c4c4c3e43','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:48'),
(140,5,'xp',73,'activity',68,5.0000,165.0000,'3b928a79-3242-43bd-b68a-428755dbf50f','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:50'),
(141,5,'coin',68,'activity',68,1.0000,25.0000,'3b928a79-3242-43bd-b68a-428755dbf50f','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:50'),
(142,5,'xp',74,'activity',69,5.0000,170.0000,'17229c6b-2d9a-4d3f-8525-3fd88eac726b','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:52'),
(143,5,'coin',69,'activity',69,1.0000,26.0000,'17229c6b-2d9a-4d3f-8525-3fd88eac726b','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:52'),
(144,5,'xp',75,'activity',70,5.0000,175.0000,'6b7e3e76-da8c-40c0-94bf-cf81e10d5802','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:53'),
(145,5,'coin',70,'activity',70,1.0000,27.0000,'6b7e3e76-da8c-40c0-94bf-cf81e10d5802','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:53'),
(146,5,'xp',76,'activity',71,5.0000,180.0000,'af2104f3-7007-4df5-a6d1-1f1f859d0d92','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:54'),
(147,5,'coin',71,'activity',71,1.0000,28.0000,'af2104f3-7007-4df5-a6d1-1f1f859d0d92','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:54'),
(148,5,'xp',77,'activity',72,5.0000,185.0000,'80f1afac-a974-4ed0-8157-6d05d29d34cb','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:56'),
(149,5,'coin',72,'activity',72,1.0000,29.0000,'80f1afac-a974-4ed0-8157-6d05d29d34cb','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:56'),
(150,5,'xp',78,'activity',73,10.0000,195.0000,'a1b631e1-6d2e-40dc-bc99-1552adb085db','{\"origin\":\"gamification_engine\"}','2026-11-08 03:19:32'),
(151,5,'coin',73,'activity',73,1.0000,30.0000,'a1b631e1-6d2e-40dc-bc99-1552adb085db','{\"origin\":\"gamification_engine\"}','2026-11-08 03:19:32'),
(152,5,'xp',79,'activity',74,10.0000,205.0000,'e71004f6-46bb-45e8-ad92-7c68f7032d29','{\"origin\":\"gamification_engine\"}','2026-11-08 03:19:40'),
(153,5,'coin',74,'activity',74,1.0000,31.0000,'e71004f6-46bb-45e8-ad92-7c68f7032d29','{\"origin\":\"gamification_engine\"}','2026-11-08 03:19:40'),
(154,5,'xp',80,'activity',75,10.0000,215.0000,'5d67f67d-995d-4872-9b8b-0610738c8ca5','{\"origin\":\"gamification_engine\"}','2026-11-08 11:38:46'),
(155,5,'coin',75,'activity',75,1.0000,32.0000,'5d67f67d-995d-4872-9b8b-0610738c8ca5','{\"origin\":\"gamification_engine\"}','2026-11-08 11:38:46'),
(156,5,'xp',81,'activity',76,10.0000,225.0000,'d74e69c3-0bfa-42f6-acf0-42e755cd0b45','{\"origin\":\"gamification_engine\"}','2026-11-08 11:39:27'),
(157,5,'coin',76,'activity',76,1.0000,33.0000,'d74e69c3-0bfa-42f6-acf0-42e755cd0b45','{\"origin\":\"gamification_engine\"}','2026-11-08 11:39:27'),
(158,5,'xp',82,'task',NULL,25.0000,250.0000,'task:135:xp','{\"origin\":\"task_reward\"}','2026-11-08 11:39:31'),
(159,5,'coin',77,'task',NULL,3.0000,36.0000,'task:135:coins','{\"origin\":\"task_reward\"}','2026-11-08 11:39:31'),
(160,5,'xp',83,'activity',77,10.0000,260.0000,'9fd5148e-c90b-4187-b028-589adc091a26','{\"origin\":\"gamification_engine\"}','2026-11-08 11:39:31'),
(161,5,'coin',78,'activity',77,1.0000,37.0000,'9fd5148e-c90b-4187-b028-589adc091a26','{\"origin\":\"gamification_engine\"}','2026-11-08 11:39:31'),
(162,5,'xp',84,'activity',78,5.0000,265.0000,'816bf08a-ed38-4108-b5be-966c3cd43b9a','{\"origin\":\"gamification_engine\"}','2026-11-08 11:40:25'),
(163,5,'coin',79,'activity',78,1.0000,38.0000,'816bf08a-ed38-4108-b5be-966c3cd43b9a','{\"origin\":\"gamification_engine\"}','2026-11-08 11:40:25'),
(164,5,'xp',85,'activity',79,5.0000,270.0000,'e3b45d70-1ebd-447a-9248-028b758c0fe9','{\"origin\":\"gamification_engine\"}','2026-11-08 11:40:37'),
(165,5,'coin',80,'activity',79,1.0000,39.0000,'e3b45d70-1ebd-447a-9248-028b758c0fe9','{\"origin\":\"gamification_engine\"}','2026-11-08 11:40:37'),
(166,5,'xp',86,'activity',80,5.0000,275.0000,'07d99e15-3f8a-401f-9090-0537075e8cc8','{\"origin\":\"gamification_engine\"}','2026-11-08 11:40:42'),
(167,5,'coin',81,'activity',80,1.0000,40.0000,'07d99e15-3f8a-401f-9090-0537075e8cc8','{\"origin\":\"gamification_engine\"}','2026-11-08 11:40:42'),
(168,5,'xp',87,'activity',81,5.0000,280.0000,'982ca0a5-39cf-4e6f-9a53-e795b6ec0119','{\"origin\":\"gamification_engine\"}','2026-11-08 11:40:47'),
(169,5,'coin',82,'activity',81,1.0000,41.0000,'982ca0a5-39cf-4e6f-9a53-e795b6ec0119','{\"origin\":\"gamification_engine\"}','2026-11-08 11:40:47'),
(170,5,'xp',88,'activity',82,5.0000,285.0000,'6092b7c5-996d-4265-8022-5e86fd6aa24f','{\"origin\":\"gamification_engine\"}','2026-11-08 11:40:53'),
(171,5,'coin',83,'activity',82,1.0000,42.0000,'6092b7c5-996d-4265-8022-5e86fd6aa24f','{\"origin\":\"gamification_engine\"}','2026-11-08 11:40:53'),
(172,5,'xp',89,'activity',83,10.0000,295.0000,'4c9539f9-b310-42c5-b3d5-db47acf68c94','{\"origin\":\"gamification_engine\"}','2026-11-08 16:56:25'),
(173,5,'coin',84,'activity',83,1.0000,43.0000,'4c9539f9-b310-42c5-b3d5-db47acf68c94','{\"origin\":\"gamification_engine\"}','2026-11-08 16:56:25'),
(174,5,'xp',90,'activity',84,10.0000,305.0000,'80dda93e-e81d-46cc-b328-753d03c30847','{\"origin\":\"gamification_engine\"}','2026-11-08 16:57:31'),
(175,5,'coin',85,'activity',84,1.0000,44.0000,'80dda93e-e81d-46cc-b328-753d03c30847','{\"origin\":\"gamification_engine\"}','2026-11-08 16:57:31'),
(176,5,'xp',91,'activity',85,10.0000,315.0000,'197591de-58a6-46ad-ba68-9bd2f669ecf9','{\"origin\":\"gamification_engine\"}','2026-11-08 16:57:33'),
(177,5,'coin',86,'activity',85,1.0000,45.0000,'197591de-58a6-46ad-ba68-9bd2f669ecf9','{\"origin\":\"gamification_engine\"}','2026-11-08 16:57:33'),
(178,5,'xp',92,'activity',86,10.0000,325.0000,'0563a582-0343-4de7-9861-979de847542f','{\"origin\":\"gamification_engine\"}','2026-11-08 16:57:39'),
(179,5,'coin',87,'activity',86,1.0000,46.0000,'0563a582-0343-4de7-9861-979de847542f','{\"origin\":\"gamification_engine\"}','2026-11-08 16:57:39'),
(180,5,'xp',93,'activity',87,10.0000,335.0000,'49b48da9-bdc4-4785-9862-93825abbd31f','{\"origin\":\"gamification_engine\"}','2026-11-08 16:57:53'),
(181,5,'coin',88,'activity',87,1.0000,47.0000,'49b48da9-bdc4-4785-9862-93825abbd31f','{\"origin\":\"gamification_engine\"}','2026-11-08 16:57:53'),
(182,5,'xp',94,'activity',88,10.0000,345.0000,'cbdba6e8-3b8a-4ea8-a490-79b20b8abbf0','{\"origin\":\"gamification_engine\"}','2026-11-08 16:57:56'),
(183,5,'coin',89,'activity',88,1.0000,48.0000,'cbdba6e8-3b8a-4ea8-a490-79b20b8abbf0','{\"origin\":\"gamification_engine\"}','2026-11-08 16:57:56'),
(184,5,'xp',95,'activity',89,5.0000,350.0000,'7af533a9-602e-4993-85dc-47405afb3012','{\"origin\":\"gamification_engine\"}','2026-11-08 16:58:05'),
(185,5,'coin',90,'activity',89,1.0000,49.0000,'7af533a9-602e-4993-85dc-47405afb3012','{\"origin\":\"gamification_engine\"}','2026-11-08 16:58:05'),
(186,5,'xp',96,'activity',90,5.0000,355.0000,'8918741e-1d6f-4985-a52b-fa1ce641299e','{\"origin\":\"gamification_engine\"}','2026-11-08 16:58:11'),
(187,5,'coin',91,'activity',90,1.0000,50.0000,'8918741e-1d6f-4985-a52b-fa1ce641299e','{\"origin\":\"gamification_engine\"}','2026-11-08 16:58:11'),
(188,5,'xp',97,'activity',91,5.0000,360.0000,'dc09e548-1d9f-4643-be77-a4cf5b372d99','{\"origin\":\"gamification_engine\"}','2026-11-08 16:58:13'),
(189,5,'coin',92,'activity',91,1.0000,51.0000,'dc09e548-1d9f-4643-be77-a4cf5b372d99','{\"origin\":\"gamification_engine\"}','2026-11-08 16:58:13'),
(190,5,'xp',98,'activity',92,5.0000,365.0000,'e55557e1-1edc-42c9-a1b0-c4a18fe08602','{\"origin\":\"gamification_engine\"}','2026-11-08 16:58:18'),
(191,5,'coin',93,'activity',92,1.0000,52.0000,'e55557e1-1edc-42c9-a1b0-c4a18fe08602','{\"origin\":\"gamification_engine\"}','2026-11-08 16:58:18'),
(192,5,'xp',99,'task',NULL,20.0000,385.0000,'task:150:xp','{\"origin\":\"task_reward\"}','2026-11-08 16:58:21'),
(193,5,'coin',94,'task',NULL,2.0000,54.0000,'task:150:coins','{\"origin\":\"task_reward\"}','2026-11-08 16:58:21'),
(194,5,'xp',100,'activity',93,5.0000,390.0000,'ec14cddd-efc5-4317-b0ff-f6081fe45bc3','{\"origin\":\"gamification_engine\"}','2026-11-08 16:58:21'),
(195,5,'coin',95,'activity',93,1.0000,55.0000,'ec14cddd-efc5-4317-b0ff-f6081fe45bc3','{\"origin\":\"gamification_engine\"}','2026-11-08 16:58:21'),
(196,5,'xp',101,'activity',94,5.0000,395.0000,'07ee1bfe-e70e-418d-9a67-42a8a6b1ba0b','{\"origin\":\"gamification_engine\"}','2026-11-08 16:58:26'),
(197,5,'coin',96,'activity',94,1.0000,56.0000,'07ee1bfe-e70e-418d-9a67-42a8a6b1ba0b','{\"origin\":\"gamification_engine\"}','2026-11-08 16:58:26'),
(198,5,'xp',102,'activity',95,5.0000,400.0000,'f01c677d-9581-4ee8-a00d-924e57f139ec','{\"origin\":\"gamification_engine\"}','2026-11-08 16:58:36'),
(199,5,'coin',97,'activity',95,1.0000,57.0000,'f01c677d-9581-4ee8-a00d-924e57f139ec','{\"origin\":\"gamification_engine\"}','2026-11-08 16:58:36'),
(200,5,'xp',103,'activity',96,5.0000,405.0000,'9a6f4e69-98bb-4d38-a35b-7117c413fb8c','{\"origin\":\"gamification_engine\"}','2026-11-08 22:03:05'),
(201,5,'coin',98,'activity',96,1.0000,58.0000,'9a6f4e69-98bb-4d38-a35b-7117c413fb8c','{\"origin\":\"gamification_engine\"}','2026-11-08 22:03:05'),
(202,8,'xp',104,'task',NULL,20.0000,20.0000,'task:205:xp','{\"origin\":\"task_reward\"}','2026-11-10 16:21:03'),
(203,8,'coin',99,'task',NULL,2.0000,2.0000,'task:205:coins','{\"origin\":\"task_reward\"}','2026-11-10 16:21:03'),
(204,8,'xp',105,'activity',97,10.0000,30.0000,'7e726d9e-7b41-454a-b2c1-a1ea5172df81','{\"origin\":\"gamification_engine\"}','2026-11-10 16:21:03'),
(205,8,'coin',100,'activity',97,1.0000,3.0000,'7e726d9e-7b41-454a-b2c1-a1ea5172df81','{\"origin\":\"gamification_engine\"}','2026-11-10 16:21:03'),
(206,5,'xp',106,'activity',98,10.0000,415.0000,'1c2737ee-5477-4a90-ba03-17df83068c7f','{\"origin\":\"gamification_engine\"}','2026-11-11 16:59:03'),
(207,5,'coin',101,'activity',98,1.0000,59.0000,'1c2737ee-5477-4a90-ba03-17df83068c7f','{\"origin\":\"gamification_engine\"}','2026-11-11 16:59:03');
/*!40000 ALTER TABLE `gamification_reward_audits` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `gamification_security_events`
--

DROP TABLE IF EXISTS `gamification_security_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `gamification_security_events` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `app_user_id` int(11) NOT NULL,
  `activity_type` varchar(100) DEFAULT NULL,
  `event_key` varchar(100) NOT NULL,
  `severity` varchar(20) NOT NULL DEFAULT 'warning',
  `details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`details`)),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `gamification_security_events_app_user_id_created_at_index` (`app_user_id`,`created_at`),
  KEY `gamification_security_events_event_key_created_at_index` (`event_key`,`created_at`),
  CONSTRAINT `gamification_security_events_app_user_id_foreign` FOREIGN KEY (`app_user_id`) REFERENCES `app_users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gamification_security_events`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `gamification_security_events` WRITE;
/*!40000 ALTER TABLE `gamification_security_events` DISABLE KEYS */;
/*!40000 ALTER TABLE `gamification_security_events` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `gamification_stage_progress`
--

DROP TABLE IF EXISTS `gamification_stage_progress`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `gamification_stage_progress` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `app_user_id` int(11) NOT NULL,
  `stage_id` bigint(20) unsigned NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'locked',
  `unlocked_at` timestamp NULL DEFAULT NULL,
  `completed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `gam_stage_user_unique` (`app_user_id`,`stage_id`),
  KEY `gamification_stage_progress_app_user_id_status_index` (`app_user_id`,`status`),
  KEY `gamification_stage_progress_stage_id_foreign` (`stage_id`),
  CONSTRAINT `gamification_stage_progress_app_user_id_foreign` FOREIGN KEY (`app_user_id`) REFERENCES `app_users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `gamification_stage_progress_stage_id_foreign` FOREIGN KEY (`stage_id`) REFERENCES `gamification_stages` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=117 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gamification_stage_progress`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `gamification_stage_progress` WRITE;
/*!40000 ALTER TABLE `gamification_stage_progress` DISABLE KEYS */;
INSERT INTO `gamification_stage_progress` VALUES
(41,5,1,'completed','2026-11-07 21:24:49','2026-11-08 11:40:25','2026-11-07 21:24:49','2026-11-08 11:40:25'),
(68,5,2,'completed','2026-11-08 11:40:25','2026-11-08 16:58:05','2026-11-08 11:40:25','2026-11-08 16:58:05'),
(91,5,3,'unlocked','2026-11-08 16:58:05',NULL,'2026-11-08 16:58:05','2026-11-08 16:58:05'),
(113,8,1,'unlocked','2026-11-10 16:21:03',NULL,'2026-11-10 16:21:03','2026-11-10 16:21:03');
/*!40000 ALTER TABLE `gamification_stage_progress` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `gamification_stages`
--

DROP TABLE IF EXISTS `gamification_stages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `gamification_stages` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `world_id` bigint(20) unsigned NOT NULL,
  `stage_number` int(10) unsigned NOT NULL,
  `stage_key` varchar(80) NOT NULL,
  `name` varchar(120) NOT NULL,
  `description` text DEFAULT NULL,
  `requirements` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`requirements`)),
  `sort_order` int(10) unsigned NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `gamification_stages_stage_number_unique` (`stage_number`),
  UNIQUE KEY `gamification_stages_stage_key_unique` (`stage_key`),
  KEY `gamification_stages_world_id_sort_order_index` (`world_id`,`sort_order`),
  CONSTRAINT `gamification_stages_world_id_foreign` FOREIGN KEY (`world_id`) REFERENCES `gamification_worlds` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gamification_stages`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `gamification_stages` WRITE;
/*!40000 ALTER TABLE `gamification_stages` DISABLE KEYS */;
INSERT INTO `gamification_stages` VALUES
(1,1,1,'stage_1','المرحلة 1','أهداف المرحلة 1','{\"quran.reading\":5,\"adhkar\":5,\"dua\":3}',1,1,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(2,1,2,'stage_2','المرحلة 2','أهداف المرحلة 2','{\"quran.reading\":10,\"adhkar\":10,\"dua\":6}',2,1,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(3,1,3,'stage_3','المرحلة 3','أهداف المرحلة 3','{\"quran.reading\":15,\"adhkar\":15,\"dua\":9}',3,1,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(4,1,4,'stage_4','المرحلة 4','أهداف المرحلة 4','{\"quran.reading\":20,\"adhkar\":20,\"dua\":12}',4,1,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(5,1,5,'stage_5','المرحلة 5','أهداف المرحلة 5','{\"quran.reading\":25,\"adhkar\":25,\"dua\":15,\"share\":1}',5,1,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(6,1,6,'stage_6','المرحلة 6','أهداف المرحلة 6','{\"quran.reading\":30,\"adhkar\":30,\"dua\":18}',6,1,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(7,1,7,'stage_7','المرحلة 7','أهداف المرحلة 7','{\"quran.reading\":35,\"adhkar\":35,\"dua\":21}',7,1,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(8,1,8,'stage_8','المرحلة 8','أهداف المرحلة 8','{\"quran.reading\":40,\"adhkar\":40,\"dua\":24}',8,1,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(9,1,9,'stage_9','المرحلة 9','أهداف المرحلة 9','{\"quran.reading\":45,\"adhkar\":45,\"dua\":27}',9,1,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(10,1,10,'stage_10','المرحلة 10','أهداف المرحلة 10','{\"quran.reading\":50,\"adhkar\":50,\"dua\":30,\"share\":2}',10,1,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(11,2,11,'stage_11','المرحلة 11','أهداف المرحلة 11','{\"quran.reading\":55,\"adhkar\":55,\"dua\":33}',11,1,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(12,2,12,'stage_12','المرحلة 12','أهداف المرحلة 12','{\"quran.reading\":60,\"adhkar\":60,\"dua\":36}',12,1,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(13,2,13,'stage_13','المرحلة 13','أهداف المرحلة 13','{\"quran.reading\":65,\"adhkar\":65,\"dua\":39}',13,1,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(14,2,14,'stage_14','المرحلة 14','أهداف المرحلة 14','{\"quran.reading\":70,\"adhkar\":70,\"dua\":42}',14,1,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(15,2,15,'stage_15','المرحلة 15','أهداف المرحلة 15','{\"quran.reading\":75,\"adhkar\":75,\"dua\":45,\"share\":3}',15,1,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(16,2,16,'stage_16','المرحلة 16','أهداف المرحلة 16','{\"quran.reading\":80,\"adhkar\":80,\"dua\":48}',16,1,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(17,2,17,'stage_17','المرحلة 17','أهداف المرحلة 17','{\"quran.reading\":85,\"adhkar\":85,\"dua\":51}',17,1,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(18,2,18,'stage_18','المرحلة 18','أهداف المرحلة 18','{\"quran.reading\":90,\"adhkar\":90,\"dua\":54}',18,1,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(19,2,19,'stage_19','المرحلة 19','أهداف المرحلة 19','{\"quran.reading\":95,\"adhkar\":95,\"dua\":57}',19,1,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(20,2,20,'stage_20','المرحلة 20','أهداف المرحلة 20','{\"quran.reading\":100,\"adhkar\":100,\"dua\":60,\"share\":4}',20,1,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(21,3,21,'stage_21','المرحلة 21','أهداف المرحلة 21','{\"quran.reading\":105,\"adhkar\":105,\"dua\":63}',21,1,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(22,3,22,'stage_22','المرحلة 22','أهداف المرحلة 22','{\"quran.reading\":110,\"adhkar\":110,\"dua\":66}',22,1,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(23,3,23,'stage_23','المرحلة 23','أهداف المرحلة 23','{\"quran.reading\":115,\"adhkar\":115,\"dua\":69}',23,1,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(24,3,24,'stage_24','المرحلة 24','أهداف المرحلة 24','{\"quran.reading\":120,\"adhkar\":120,\"dua\":72}',24,1,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(25,3,25,'stage_25','المرحلة 25','أهداف المرحلة 25','{\"quran.reading\":125,\"adhkar\":125,\"dua\":75,\"share\":5}',25,1,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(26,3,26,'stage_26','المرحلة 26','أهداف المرحلة 26','{\"quran.reading\":130,\"adhkar\":130,\"dua\":78}',26,1,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(27,3,27,'stage_27','المرحلة 27','أهداف المرحلة 27','{\"quran.reading\":135,\"adhkar\":135,\"dua\":81}',27,1,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(28,3,28,'stage_28','المرحلة 28','أهداف المرحلة 28','{\"quran.reading\":140,\"adhkar\":140,\"dua\":84}',28,1,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(29,3,29,'stage_29','المرحلة 29','أهداف المرحلة 29','{\"quran.reading\":145,\"adhkar\":145,\"dua\":87}',29,1,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(30,3,30,'stage_30','المرحلة 30','أهداف المرحلة 30','{\"quran.reading\":150,\"adhkar\":150,\"dua\":90,\"share\":6}',30,1,'2026-11-07 13:34:56','2026-11-07 13:34:56');
/*!40000 ALTER TABLE `gamification_stages` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `gamification_task_progress`
--

DROP TABLE IF EXISTS `gamification_task_progress`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `gamification_task_progress` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `app_user_id` int(11) NOT NULL,
  `task_id` bigint(20) unsigned NOT NULL,
  `period_key` varchar(20) NOT NULL DEFAULT 'all',
  `progress_value` int(10) unsigned NOT NULL DEFAULT 0,
  `status` varchar(20) NOT NULL DEFAULT 'in_progress',
  `started_at` timestamp NULL DEFAULT NULL,
  `completed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `gam_task_progress_unique` (`app_user_id`,`task_id`,`period_key`),
  KEY `gamification_task_progress_app_user_id_status_index` (`app_user_id`,`status`),
  KEY `gamification_task_progress_task_id_status_index` (`task_id`,`status`),
  CONSTRAINT `gamification_task_progress_app_user_id_foreign` FOREIGN KEY (`app_user_id`) REFERENCES `app_users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `gamification_task_progress_task_id_foreign` FOREIGN KEY (`task_id`) REFERENCES `gamification_tasks` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=211 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gamification_task_progress`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `gamification_task_progress` WRITE;
/*!40000 ALTER TABLE `gamification_task_progress` DISABLE KEYS */;
INSERT INTO `gamification_task_progress` VALUES
(86,5,1,'all',1,'completed','2026-11-07 21:24:49','2026-11-07 21:24:49','2026-11-07 21:24:49','2026-11-07 21:24:49'),
(87,5,4,'2026-11-07',2,'in_progress','2026-11-07 21:24:49',NULL,'2026-11-07 21:24:49','2026-11-07 21:24:56'),
(88,5,7,'2026-W45',13,'in_progress','2026-11-07 21:24:49',NULL,'2026-11-07 21:24:49','2026-11-08 16:57:56'),
(92,5,2,'all',1,'completed','2026-11-07 21:25:08','2026-11-07 21:25:08','2026-11-07 21:25:08','2026-11-07 21:25:08'),
(93,5,5,'2026-11-07',4,'in_progress','2026-11-07 21:25:08',NULL,'2026-11-07 21:25:08','2026-11-07 21:25:17'),
(94,5,8,'2026-W45',16,'in_progress','2026-11-07 21:25:08',NULL,'2026-11-07 21:25:08','2026-11-08 16:58:36'),
(104,5,3,'all',1,'completed','2026-11-07 21:25:31','2026-11-07 21:25:31','2026-11-07 21:25:31','2026-11-07 21:25:31'),
(105,5,6,'2026-11-07',5,'completed','2026-11-07 21:25:31','2026-11-07 21:25:42','2026-11-07 21:25:31','2026-11-07 21:25:42'),
(135,5,4,'2026-11-08',5,'completed','2026-11-08 03:19:32','2026-11-08 11:39:31','2026-11-08 03:19:32','2026-11-08 11:39:31'),
(150,5,5,'2026-11-08',10,'completed','2026-11-08 11:40:25','2026-11-08 16:58:21','2026-11-08 11:40:25','2026-11-08 16:58:21'),
(204,5,6,'2026-11-08',1,'in_progress','2026-11-08 22:03:05',NULL,'2026-11-08 22:03:05','2026-11-08 22:03:05'),
(205,8,1,'all',1,'completed','2026-11-10 16:21:03','2026-11-10 16:21:03','2026-11-10 16:21:03','2026-11-10 16:21:03'),
(206,8,4,'2026-11-10',1,'in_progress','2026-11-10 16:21:03',NULL,'2026-11-10 16:21:03','2026-11-10 16:21:03'),
(207,8,7,'2026-W46',1,'in_progress','2026-11-10 16:21:03',NULL,'2026-11-10 16:21:03','2026-11-10 16:21:03'),
(209,5,4,'2026-11-11',1,'in_progress','2026-11-11 16:59:03',NULL,'2026-11-11 16:59:03','2026-11-11 16:59:03'),
(210,5,7,'2026-W46',1,'in_progress','2026-11-11 16:59:03',NULL,'2026-11-11 16:59:03','2026-11-11 16:59:03');
/*!40000 ALTER TABLE `gamification_task_progress` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `gamification_tasks`
--

DROP TABLE IF EXISTS `gamification_tasks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `gamification_tasks` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `task_key` varchar(100) NOT NULL,
  `title` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `pillar` varchar(30) NOT NULL,
  `cadence` varchar(20) NOT NULL,
  `metric_key` varchar(60) NOT NULL,
  `target_value` int(10) unsigned NOT NULL DEFAULT 1,
  `xp_reward` int(10) unsigned NOT NULL DEFAULT 0,
  `coin_reward` int(10) unsigned NOT NULL DEFAULT 0,
  `is_repeatable` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(10) unsigned NOT NULL DEFAULT 0,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `gamification_tasks_task_key_unique` (`task_key`),
  KEY `gamification_tasks_pillar_cadence_is_active_index` (`pillar`,`cadence`,`is_active`),
  KEY `gamification_tasks_cadence_sort_order_index` (`cadence`,`sort_order`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gamification_tasks`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `gamification_tasks` WRITE;
/*!40000 ALTER TABLE `gamification_tasks` DISABLE KEYS */;
INSERT INTO `gamification_tasks` VALUES
(1,'core_first_quran','أول صفحة قرآن','اقرأ أول صفحة','quran','core','quran.reading',1,20,2,0,1,1,NULL,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(2,'core_first_adhkar','أول ذكر','اذكر الله مرة','adhkar','core','adhkar',1,15,2,0,1,2,NULL,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(3,'core_first_dua','أول دعاء','ادعُ الله مرة','dua','core','dua',1,15,2,0,1,3,NULL,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(4,'daily_quran_5','5 صفحات قرآن','5 صفحات يومياً','quran','daily','quran.reading',5,25,3,1,1,10,NULL,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(5,'daily_adhkar_10','10 أذكار','10 أذكار يومياً','adhkar','daily','adhkar',10,20,2,1,1,11,NULL,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(6,'daily_dua_5','5 أدعية','5 أدعية يومياً','dua','daily','dua',5,20,2,1,1,12,NULL,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(7,'weekly_quran_35','35 صفحة قرآن','35 صفحة أسبوعياً','quran','weekly','quran.reading',35,100,10,1,1,20,NULL,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(8,'weekly_adhkar_50','50 ذكراً','50 ذكراً أسبوعياً','adhkar','weekly','adhkar',50,80,8,1,1,21,NULL,'2026-11-07 13:34:56','2026-11-07 13:34:56'),
(9,'weekly_share_3','3 مشاركات خير','3 مشاركات أسبوعياً','share','weekly','share',3,40,5,1,1,22,NULL,'2026-11-07 13:34:56','2026-11-07 13:34:56');
/*!40000 ALTER TABLE `gamification_tasks` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `gamification_user_achievements`
--

DROP TABLE IF EXISTS `gamification_user_achievements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `gamification_user_achievements` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `app_user_id` int(11) NOT NULL,
  `achievement_id` bigint(20) unsigned NOT NULL,
  `earned_at` timestamp NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `gam_user_achievement_unique` (`app_user_id`,`achievement_id`),
  KEY `gamification_user_achievements_achievement_id_foreign` (`achievement_id`),
  KEY `gamification_user_achievements_app_user_id_earned_at_index` (`app_user_id`,`earned_at`),
  CONSTRAINT `gamification_user_achievements_achievement_id_foreign` FOREIGN KEY (`achievement_id`) REFERENCES `gamification_achievements` (`id`),
  CONSTRAINT `gamification_user_achievements_app_user_id_foreign` FOREIGN KEY (`app_user_id`) REFERENCES `app_users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=202 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gamification_user_achievements`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `gamification_user_achievements` WRITE;
/*!40000 ALTER TABLE `gamification_user_achievements` DISABLE KEYS */;
INSERT INTO `gamification_user_achievements` VALUES
(71,5,1,'2026-11-07 21:24:49','2026-11-07 21:24:49','2026-11-07 21:24:49'),
(74,5,2,'2026-11-07 21:25:08','2026-11-07 21:25:08','2026-11-07 21:25:08'),
(83,5,3,'2026-11-07 21:25:31','2026-11-07 21:25:31','2026-11-07 21:25:31'),
(198,8,1,'2026-11-10 16:21:03','2026-11-10 16:21:03','2026-11-10 16:21:03');
/*!40000 ALTER TABLE `gamification_user_achievements` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `gamification_user_streaks`
--

DROP TABLE IF EXISTS `gamification_user_streaks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `gamification_user_streaks` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `app_user_id` int(11) NOT NULL,
  `current_streak` int(10) unsigned NOT NULL DEFAULT 0,
  `longest_streak` int(10) unsigned NOT NULL DEFAULT 0,
  `last_active_date` date DEFAULT NULL,
  `longest_streak_achieved_at` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `gamification_user_streaks_app_user_id_unique` (`app_user_id`),
  CONSTRAINT `gamification_user_streaks_app_user_id_foreign` FOREIGN KEY (`app_user_id`) REFERENCES `app_users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=84 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gamification_user_streaks`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `gamification_user_streaks` WRITE;
/*!40000 ALTER TABLE `gamification_user_streaks` DISABLE KEYS */;
INSERT INTO `gamification_user_streaks` VALUES
(37,5,1,2,'2026-11-11','2026-11-08','2026-11-07 21:24:49','2026-11-11 16:59:03'),
(82,8,1,1,'2026-11-10','2026-11-10','2026-11-10 16:21:03','2026-11-10 16:21:03');
/*!40000 ALTER TABLE `gamification_user_streaks` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `gamification_worlds`
--

DROP TABLE IF EXISTS `gamification_worlds`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `gamification_worlds` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `world_key` varchar(60) NOT NULL,
  `name` varchar(120) NOT NULL,
  `description` text DEFAULT NULL,
  `sort_order` int(10) unsigned NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `gamification_worlds_world_key_unique` (`world_key`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gamification_worlds`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `gamification_worlds` WRITE;
/*!40000 ALTER TABLE `gamification_worlds` DISABLE KEYS */;
INSERT INTO `gamification_worlds` VALUES
(1,'beginning','عالم البدايات','المراحل 1-10: تعلم الأساسيات',1,1,'2026-11-07 13:34:55','2026-11-07 13:34:55'),
(2,'growth','عالم النمو والثبات','المراحل 11-20: بناء العادة',2,1,'2026-11-07 13:34:55','2026-11-07 13:34:55'),
(3,'empowerment','عالم التمكين','المراحل 21-30: الإتقان',3,1,'2026-11-07 13:34:55','2026-11-07 13:34:55');
/*!40000 ALTER TABLE `gamification_worlds` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `gamification_xp_transactions`
--

DROP TABLE IF EXISTS `gamification_xp_transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `gamification_xp_transactions` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `app_user_id` int(11) NOT NULL,
  `activity_id` bigint(20) unsigned DEFAULT NULL,
  `amount` bigint(20) NOT NULL,
  `balance_after` bigint(20) NOT NULL,
  `reason` varchar(100) NOT NULL,
  `idempotency_key` varchar(100) DEFAULT NULL,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `gamification_xp_user_key_unique` (`app_user_id`,`idempotency_key`),
  UNIQUE KEY `gamification_xp_transactions_activity_id_unique` (`activity_id`),
  KEY `gamification_xp_transactions_app_user_id_created_at_index` (`app_user_id`,`created_at`),
  CONSTRAINT `gamification_xp_transactions_activity_id_foreign` FOREIGN KEY (`activity_id`) REFERENCES `gamification_activities` (`id`),
  CONSTRAINT `gamification_xp_transactions_app_user_id_foreign` FOREIGN KEY (`app_user_id`) REFERENCES `app_users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=107 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gamification_xp_transactions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `gamification_xp_transactions` WRITE;
/*!40000 ALTER TABLE `gamification_xp_transactions` DISABLE KEYS */;
INSERT INTO `gamification_xp_transactions` VALUES
(53,5,NULL,20,20,'task_completion','task:86:xp','{\"origin\":\"task_reward\"}','2026-11-07 21:24:49','2026-11-07 21:24:49'),
(54,5,50,10,30,'quran.reading','ffdfa99c-46fc-4d79-958d-cc894b830b38','{\"origin\":\"gamification_engine\"}','2026-11-07 21:24:49','2026-11-07 21:24:49'),
(55,5,51,10,40,'quran.reading','323fba9c-3526-4cea-ab27-4be9c84bbb1b','{\"origin\":\"gamification_engine\"}','2026-11-07 21:24:56','2026-11-07 21:24:56'),
(56,5,NULL,15,55,'task_completion','task:92:xp','{\"origin\":\"task_reward\"}','2026-11-07 21:25:08','2026-11-07 21:25:08'),
(57,5,52,5,60,'adhkar','aea7d019-a181-44cc-a790-e724587b4f41','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:08','2026-11-07 21:25:08'),
(58,5,53,5,65,'adhkar','07ae0556-701a-413a-a8c1-95ca4cb2f94e','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:13','2026-11-07 21:25:13'),
(59,5,54,5,70,'adhkar','e8f8c488-e0ef-4974-b41d-66b32f528a4c','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:15','2026-11-07 21:25:15'),
(60,5,55,5,75,'adhkar','1ade0a03-78b1-41ff-aebd-6189a03d0d89','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:17','2026-11-07 21:25:17'),
(61,5,NULL,15,90,'task_completion','task:104:xp','{\"origin\":\"task_reward\"}','2026-11-07 21:25:31','2026-11-07 21:25:31'),
(62,5,56,5,95,'dua','0308c5d6-c3f9-4b67-908c-28ab0f3a3bce','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:31','2026-11-07 21:25:31'),
(63,5,57,5,100,'dua','ce35e392-41cf-40b0-ae05-0f10a76c3455','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:34','2026-11-07 21:25:34'),
(64,5,58,5,105,'dua','0b95a58f-49d6-40ee-a45a-40657220ef7e','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:36','2026-11-07 21:25:36'),
(65,5,59,5,110,'dua','3f4906bd-b8ab-4173-b27a-067b907e66d0','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:39','2026-11-07 21:25:39'),
(66,5,NULL,20,130,'task_completion','task:105:xp','{\"origin\":\"task_reward\"}','2026-11-07 21:25:42','2026-11-07 21:25:42'),
(67,5,60,5,135,'dua','4fa905bc-e78d-4f38-9378-a40a5cb2d450','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:42','2026-11-07 21:25:42'),
(68,5,61,5,140,'dua','5d5cc23a-3563-436e-aa4a-41ff046bec83','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:42','2026-11-07 21:25:42'),
(69,5,63,5,145,'dua','6161349e-424e-4209-adc7-aa3251bf9028','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:44','2026-11-07 21:25:44'),
(70,5,64,5,150,'dua','d63a0ca0-787e-417a-b1b9-f6f9a635d276','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:46','2026-11-07 21:25:46'),
(71,5,65,5,155,'dua','933e5df9-7a4a-42f6-a1e3-d1505378f926','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:46','2026-11-07 21:25:46'),
(72,5,67,5,160,'dua','8f5914ba-966b-4022-9b4e-d46c4c4c3e43','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:48','2026-11-07 21:25:48'),
(73,5,68,5,165,'dua','3b928a79-3242-43bd-b68a-428755dbf50f','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:50','2026-11-07 21:25:50'),
(74,5,69,5,170,'dua','17229c6b-2d9a-4d3f-8525-3fd88eac726b','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:52','2026-11-07 21:25:52'),
(75,5,70,5,175,'dua','6b7e3e76-da8c-40c0-94bf-cf81e10d5802','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:53','2026-11-07 21:25:53'),
(76,5,71,5,180,'dua','af2104f3-7007-4df5-a6d1-1f1f859d0d92','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:54','2026-11-07 21:25:54'),
(77,5,72,5,185,'dua','80f1afac-a974-4ed0-8157-6d05d29d34cb','{\"origin\":\"gamification_engine\"}','2026-11-07 21:25:56','2026-11-07 21:25:56'),
(78,5,73,10,195,'quran.reading','a1b631e1-6d2e-40dc-bc99-1552adb085db','{\"origin\":\"gamification_engine\"}','2026-11-08 03:19:32','2026-11-08 03:19:32'),
(79,5,74,10,205,'quran.reading','e71004f6-46bb-45e8-ad92-7c68f7032d29','{\"origin\":\"gamification_engine\"}','2026-11-08 03:19:40','2026-11-08 03:19:40'),
(80,5,75,10,215,'quran.reading','5d67f67d-995d-4872-9b8b-0610738c8ca5','{\"origin\":\"gamification_engine\"}','2026-11-08 11:38:46','2026-11-08 11:38:46'),
(81,5,76,10,225,'quran.reading','d74e69c3-0bfa-42f6-acf0-42e755cd0b45','{\"origin\":\"gamification_engine\"}','2026-11-08 11:39:27','2026-11-08 11:39:27'),
(82,5,NULL,25,250,'task_completion','task:135:xp','{\"origin\":\"task_reward\"}','2026-11-08 11:39:31','2026-11-08 11:39:31'),
(83,5,77,10,260,'quran.reading','9fd5148e-c90b-4187-b028-589adc091a26','{\"origin\":\"gamification_engine\"}','2026-11-08 11:39:31','2026-11-08 11:39:31'),
(84,5,78,5,265,'adhkar','816bf08a-ed38-4108-b5be-966c3cd43b9a','{\"origin\":\"gamification_engine\"}','2026-11-08 11:40:25','2026-11-08 11:40:25'),
(85,5,79,5,270,'adhkar','e3b45d70-1ebd-447a-9248-028b758c0fe9','{\"origin\":\"gamification_engine\"}','2026-11-08 11:40:37','2026-11-08 11:40:37'),
(86,5,80,5,275,'adhkar','07d99e15-3f8a-401f-9090-0537075e8cc8','{\"origin\":\"gamification_engine\"}','2026-11-08 11:40:42','2026-11-08 11:40:42'),
(87,5,81,5,280,'adhkar','982ca0a5-39cf-4e6f-9a53-e795b6ec0119','{\"origin\":\"gamification_engine\"}','2026-11-08 11:40:47','2026-11-08 11:40:47'),
(88,5,82,5,285,'adhkar','6092b7c5-996d-4265-8022-5e86fd6aa24f','{\"origin\":\"gamification_engine\"}','2026-11-08 11:40:53','2026-11-08 11:40:53'),
(89,5,83,10,295,'quran.reading','4c9539f9-b310-42c5-b3d5-db47acf68c94','{\"origin\":\"gamification_engine\"}','2026-11-08 16:56:25','2026-11-08 16:56:25'),
(90,5,84,10,305,'quran.reading','80dda93e-e81d-46cc-b328-753d03c30847','{\"origin\":\"gamification_engine\"}','2026-11-08 16:57:31','2026-11-08 16:57:31'),
(91,5,85,10,315,'quran.reading','197591de-58a6-46ad-ba68-9bd2f669ecf9','{\"origin\":\"gamification_engine\"}','2026-11-08 16:57:33','2026-11-08 16:57:33'),
(92,5,86,10,325,'quran.reading','0563a582-0343-4de7-9861-979de847542f','{\"origin\":\"gamification_engine\"}','2026-11-08 16:57:39','2026-11-08 16:57:39'),
(93,5,87,10,335,'quran.reading','49b48da9-bdc4-4785-9862-93825abbd31f','{\"origin\":\"gamification_engine\"}','2026-11-08 16:57:53','2026-11-08 16:57:53'),
(94,5,88,10,345,'quran.reading','cbdba6e8-3b8a-4ea8-a490-79b20b8abbf0','{\"origin\":\"gamification_engine\"}','2026-11-08 16:57:56','2026-11-08 16:57:56'),
(95,5,89,5,350,'adhkar','7af533a9-602e-4993-85dc-47405afb3012','{\"origin\":\"gamification_engine\"}','2026-11-08 16:58:05','2026-11-08 16:58:05'),
(96,5,90,5,355,'adhkar','8918741e-1d6f-4985-a52b-fa1ce641299e','{\"origin\":\"gamification_engine\"}','2026-11-08 16:58:11','2026-11-08 16:58:11'),
(97,5,91,5,360,'adhkar','dc09e548-1d9f-4643-be77-a4cf5b372d99','{\"origin\":\"gamification_engine\"}','2026-11-08 16:58:13','2026-11-08 16:58:13'),
(98,5,92,5,365,'adhkar','e55557e1-1edc-42c9-a1b0-c4a18fe08602','{\"origin\":\"gamification_engine\"}','2026-11-08 16:58:18','2026-11-08 16:58:18'),
(99,5,NULL,20,385,'task_completion','task:150:xp','{\"origin\":\"task_reward\"}','2026-11-08 16:58:21','2026-11-08 16:58:21'),
(100,5,93,5,390,'adhkar','ec14cddd-efc5-4317-b0ff-f6081fe45bc3','{\"origin\":\"gamification_engine\"}','2026-11-08 16:58:21','2026-11-08 16:58:21'),
(101,5,94,5,395,'adhkar','07ee1bfe-e70e-418d-9a67-42a8a6b1ba0b','{\"origin\":\"gamification_engine\"}','2026-11-08 16:58:26','2026-11-08 16:58:26'),
(102,5,95,5,400,'adhkar','f01c677d-9581-4ee8-a00d-924e57f139ec','{\"origin\":\"gamification_engine\"}','2026-11-08 16:58:36','2026-11-08 16:58:36'),
(103,5,96,5,405,'dua','9a6f4e69-98bb-4d38-a35b-7117c413fb8c','{\"origin\":\"gamification_engine\"}','2026-11-08 22:03:05','2026-11-08 22:03:05'),
(104,8,NULL,20,20,'task_completion','task:205:xp','{\"origin\":\"task_reward\"}','2026-11-10 16:21:03','2026-11-10 16:21:03'),
(105,8,97,10,30,'quran.reading','7e726d9e-7b41-454a-b2c1-a1ea5172df81','{\"origin\":\"gamification_engine\"}','2026-11-10 16:21:03','2026-11-10 16:21:03'),
(106,5,98,10,415,'quran.reading','1c2737ee-5477-4a90-ba03-17df83068c7f','{\"origin\":\"gamification_engine\"}','2026-11-11 16:59:03','2026-11-11 16:59:03');
/*!40000 ALTER TABLE `gamification_xp_transactions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `gamification_xp_wallets`
--

DROP TABLE IF EXISTS `gamification_xp_wallets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `gamification_xp_wallets` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `app_user_id` int(11) NOT NULL,
  `balance` bigint(20) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `gamification_xp_wallets_app_user_id_unique` (`app_user_id`),
  CONSTRAINT `gamification_xp_wallets_app_user_id_foreign` FOREIGN KEY (`app_user_id`) REFERENCES `app_users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gamification_xp_wallets`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `gamification_xp_wallets` WRITE;
/*!40000 ALTER TABLE `gamification_xp_wallets` DISABLE KEYS */;
INSERT INTO `gamification_xp_wallets` VALUES
(18,5,415,'2026-11-07 21:24:49','2026-11-11 16:59:03'),
(24,8,30,'2026-11-10 16:21:03','2026-11-10 16:21:03');
/*!40000 ALTER TABLE `gamification_xp_wallets` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `hifz_challenges`
--

DROP TABLE IF EXISTS `hifz_challenges`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `hifz_challenges` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `creator_name` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hifz_challenges`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `hifz_challenges` WRITE;
/*!40000 ALTER TABLE `hifz_challenges` DISABLE KEYS */;
/*!40000 ALTER TABLE `hifz_challenges` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `hifz_members`
--

DROP TABLE IF EXISTS `hifz_members`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `hifz_members` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `challenge_id` int(11) NOT NULL,
  `member_name` varchar(50) NOT NULL,
  `member_code` varchar(20) DEFAULT NULL,
  `assigned_surah` varchar(100) DEFAULT NULL,
  `is_completed` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `member_code` (`member_code`),
  KEY `challenge_id` (`challenge_id`),
  CONSTRAINT `hifz_members_ibfk_1` FOREIGN KEY (`challenge_id`) REFERENCES `hifz_challenges` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hifz_members`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `hifz_members` WRITE;
/*!40000 ALTER TABLE `hifz_members` DISABLE KEYS */;
/*!40000 ALTER TABLE `hifz_members` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) unsigned NOT NULL,
  `reserved_at` int(10) unsigned DEFAULT NULL,
  `available_at` int(10) unsigned NOT NULL,
  `created_at` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `khatmah_members`
--

DROP TABLE IF EXISTS `khatmah_members`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `khatmah_members` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `khatmah_id` int(11) NOT NULL,
  `member_name` varchar(50) NOT NULL,
  `start_page` int(11) NOT NULL,
  `end_page` int(11) NOT NULL,
  `is_completed` tinyint(1) DEFAULT 0,
  `member_code` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `member_code` (`member_code`),
  KEY `khatmah_id` (`khatmah_id`),
  CONSTRAINT `khatmah_members_ibfk_1` FOREIGN KEY (`khatmah_id`) REFERENCES `khatmahs` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `khatmah_members`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `khatmah_members` WRITE;
/*!40000 ALTER TABLE `khatmah_members` DISABLE KEYS */;
INSERT INTO `khatmah_members` VALUES
(1,1,'أحمد',1,202,0,NULL),
(2,1,'محمد',203,404,0,NULL),
(3,1,'خالد',405,604,0,NULL),
(4,2,'محمد',1,202,0,NULL),
(5,2,'حسين',203,404,0,NULL),
(6,2,'خالد',405,604,0,NULL),
(7,3,'h',1,202,0,'M-3E745'),
(8,3,'a',203,404,0,'M-71E70'),
(9,3,'b',405,604,0,'M-92BD7');
/*!40000 ALTER TABLE `khatmah_members` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `khatmahs`
--

DROP TABLE IF EXISTS `khatmahs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `khatmahs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `access_code` varchar(10) NOT NULL,
  `creator_name` varchar(50) DEFAULT NULL,
  `total_pages` int(11) DEFAULT 604,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `access_code` (`access_code`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `khatmahs`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `khatmahs` WRITE;
/*!40000 ALTER TABLE `khatmahs` DISABLE KEYS */;
INSERT INTO `khatmahs` VALUES
(1,'ختمة العائلة','0A7E97','أنا',604,'2026-11-05 05:02:43'),
(2,'أصدقاء المسجد','A45160','أنا',604,'2026-11-05 18:31:05'),
(3,'أصدقاء المسجد','BD3614','أنا',604,'2026-11-05 19:49:39');
/*!40000 ALTER TABLE `khatmahs` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES
(1,'0001_01_01_000000_create_users_table',1),
(2,'0001_01_01_000001_create_cache_table',1),
(3,'0001_01_01_000002_create_jobs_table',1),
(4,'2026_11_05_231218_create_admin_users_table',2),
(5,'2026_11_06_000001_create_app_user_tokens_table',3),
(6,'2026_11_07_120000_create_gamification_core_tables',4),
(7,'2026_11_07_130000_create_gamification_tasks_tables',5),
(8,'2026_11_07_140000_create_gamification_stages_tables',6),
(9,'2026_11_07_150000_create_gamification_achievements_tables',7),
(10,'2026_11_07_160000_create_gamification_streak_tables',8),
(11,'2026_11_07_170000_create_gamification_security_events_table',9),
(12,'2026_11_07_180000_create_gamification_referral_tables',10),
(13,'2026_11_07_190000_create_gamification_reward_audits_table',11),
(14,'2026_11_06_000000_ensure_app_users_table',12),
(16,'2026_11_11_100000_create_circle_types_table',13),
(17,'2026_11_11_100100_create_circles_table',13),
(18,'2026_11_11_100200_create_circle_members_table',13),
(19,'2026_11_11_100300_create_circle_invitations_table',13),
(20,'2026_11_11_100400_create_circle_audit_logs_table',13),
(21,'2026_11_11_100500_create_circle_whispers_table',13),
(22,'2026_11_11_110000_create_circle_whisper_templates_table',14),
(23,'2026_11_11_110100_extend_circle_whispers_recipients',14),
(24,'2026_11_11_120000_create_circle_tasks_table',15),
(25,'2026_11_11_120100_create_circle_task_assignments_table',15),
(26,'2026_11_11_150000_create_app_user_push_installations_table',16),
(27,'2026_11_11_160000_create_settings_table',17),
(28,'2026_11_12_100000_create_notification_templates_table',18),
(29,'2026_11_12_100001_create_notification_log_table',18),
(30,'2026_11_12_200000_add_locale_to_app_users',19),
(31,'2026_11_12_200001_add_translations_to_notification_templates',19);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `notification_log`
--

DROP TABLE IF EXISTS `notification_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `notification_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `template_key` varchar(100) DEFAULT NULL,
  `title` varchar(500) NOT NULL,
  `body` text NOT NULL,
  `target_type` varchar(30) NOT NULL,
  `target_id` varchar(100) DEFAULT NULL,
  `target_count` int(10) unsigned NOT NULL DEFAULT 0,
  `success_count` int(10) unsigned NOT NULL DEFAULT 0,
  `failure_count` int(10) unsigned NOT NULL DEFAULT 0,
  `status` varchar(20) NOT NULL DEFAULT 'queued',
  `sent_by` bigint(20) unsigned DEFAULT NULL,
  `error_message` text DEFAULT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`payload`)),
  `sent_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `notification_log_template_key_sent_at_index` (`template_key`,`sent_at`),
  KEY `notification_log_status_index` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notification_log`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `notification_log` WRITE;
/*!40000 ALTER TABLE `notification_log` DISABLE KEYS */;
INSERT INTO `notification_log` VALUES
(1,'welcome','مرحباً مستخدم!','أهلاً بك في إتقان. ابدأ رحلتك الآن واكتشف الدوائر!','user','99999',0,0,0,'sent',NULL,NULL,'{\"template\":\"welcome\",\"action_type\":\"open_home\",\"name\":\"\\u0645\\u0633\\u062a\\u062e\\u062f\\u0645\"}','2026-11-10 18:26:06','2026-11-10 18:26:06','2026-11-10 18:26:06'),
(2,'announcement','إعلان جماعي تجريبي','هذا إعلان مرسل لكل الأجهزة في نفس الوقت.','all',NULL,1,0,1,'failed',NULL,NULL,'{\"template\":\"announcement\",\"action_type\":\"open_home\",\"title\":\"\\u0625\\u0639\\u0644\\u0627\\u0646 \\u062c\\u0645\\u0627\\u0639\\u064a \\u062a\\u062c\\u0631\\u064a\\u0628\\u064a\",\"body\":\"\\u0647\\u0630\\u0627 \\u0625\\u0639\\u0644\\u0627\\u0646 \\u0645\\u0631\\u0633\\u0644 \\u0644\\u0643\\u0644 \\u0627\\u0644\\u0623\\u062c\\u0647\\u0632\\u0629 \\u0641\\u064a \\u0646\\u0641\\u0633 \\u0627\\u0644\\u0648\\u0642\\u062a.\"}','2026-11-10 20:53:02','2026-11-10 20:53:02','2026-11-10 20:53:02'),
(3,'announcement','TEST-BULK-C','body C','all',NULL,1,0,1,'failed',NULL,NULL,'{\"template\":\"announcement\",\"action_type\":\"open_home\",\"title\":\"TEST-BULK-C\",\"body\":\"body C\"}','2026-11-10 20:55:03','2026-11-10 20:55:03','2026-11-10 20:55:03'),
(4,'announcement','اختبار جماعي جديد','هذا الاختبار سينشئ سجل في notification_log','all',NULL,0,0,0,'sent',NULL,NULL,'{\"template\":\"announcement\",\"action_type\":\"open_home\",\"title\":\"\\u0627\\u062e\\u062a\\u0628\\u0627\\u0631 \\u062c\\u0645\\u0627\\u0639\\u064a \\u062c\\u062f\\u064a\\u062f\",\"body\":\"\\u0647\\u0630\\u0627 \\u0627\\u0644\\u0627\\u062e\\u062a\\u0628\\u0627\\u0631 \\u0633\\u064a\\u0646\\u0634\\u0626 \\u0633\\u062c\\u0644 \\u0641\\u064a notification_log\"}','2026-11-11 18:14:25','2026-11-11 18:14:25','2026-11-11 18:14:25'),
(5,'circle_member_joined','عضو جديد في دائرة اختبار - عائلة','انضم محروس الانسي إلى دائرتك دائرة اختبار - عائلة.','user','1',0,0,0,'sent',NULL,NULL,'{\"template\":\"circle_member_joined\",\"action_type\":\"open_circle\",\"member_name\":\"\\u0645\\u062d\\u0631\\u0648\\u0633 \\u0627\\u0644\\u0627\\u0646\\u0633\\u064a\",\"circle_name\":\"\\u062f\\u0627\\u0626\\u0631\\u0629 \\u0627\\u062e\\u062a\\u0628\\u0627\\u0631 - \\u0639\\u0627\\u0626\\u0644\\u0629\",\"circle_uuid\":\"7a3183c9-d9c3-467d-ba9f-3574a0ea9b7a\"}','2026-11-11 18:59:28','2026-11-11 18:59:28','2026-11-11 18:59:28'),
(6,'announcement','اختبار لوحة','محتوى','all',NULL,0,0,0,'sent',NULL,NULL,'{\"template\":\"announcement\",\"action_type\":\"open_home\",\"title\":\"\\u0627\\u062e\\u062a\\u0628\\u0627\\u0631 \\u0644\\u0648\\u062d\\u0629\",\"body\":\"\\u0645\\u062d\\u062a\\u0648\\u0649\"}','2026-11-11 19:27:49','2026-11-11 19:27:49','2026-11-11 19:27:49'),
(7,'whisper_received','همسة من محؤوس','وصلتك همسة جديدة في دائرة دائرة اختبار.','user','11',0,0,0,'sent',NULL,NULL,'{\"template\":\"whisper_received\",\"action_type\":\"open_whisper\",\"sender_name\":\"\\u0645\\u062d\\u0624\\u0648\\u0633\",\"circle_name\":\"\\u062f\\u0627\\u0626\\u0631\\u0629 \\u0627\\u062e\\u062a\\u0628\\u0627\\u0631\",\"whisper_uuid\":\"TEST-UUID\"}','2026-11-11 19:31:09','2026-11-11 19:31:09','2026-11-11 19:31:09'),
(8,'whisper_received','همسة من محؤوس','وصلتك همسة جديدة في دائرة دائرة اختبار - عائلة.','user','11',0,0,0,'sent',NULL,NULL,'{\"template\":\"whisper_received\",\"action_type\":\"open_whisper\",\"sender_name\":\"\\u0645\\u062d\\u0624\\u0648\\u0633\",\"circle_name\":\"\\u062f\\u0627\\u0626\\u0631\\u0629 \\u0627\\u062e\\u062a\\u0628\\u0627\\u0631 - \\u0639\\u0627\\u0626\\u0644\\u0629\",\"whisper_uuid\":\"6560b1fa-21a8-4c0f-9827-c0a7769753a2\"}','2026-11-11 19:34:19','2026-11-11 19:34:19','2026-11-11 19:34:19'),
(9,'whisper_received','Whisper from محؤوس','You have a new whisper in دائرة اختبار - عائلة.','user','11',0,0,0,'sent',NULL,NULL,'{\"template\":\"whisper_received\",\"action_type\":\"open_whisper\",\"sender_name\":\"\\u0645\\u062d\\u0624\\u0648\\u0633\",\"circle_name\":\"\\u062f\\u0627\\u0626\\u0631\\u0629 \\u0627\\u062e\\u062a\\u0628\\u0627\\u0631 - \\u0639\\u0627\\u0626\\u0644\\u0629\",\"whisper_uuid\":\"14017962-a590-4e2b-881d-8f21e74365b1\"}','2026-11-11 19:40:22','2026-11-11 19:40:22','2026-11-11 19:40:22'),
(10,'whisper_received','همسة من محؤوس','وصلتك همسة جديدة في دائرة دائرة اختبار - عائلة.','user','11',1,0,1,'failed',NULL,NULL,'{\"template\":\"whisper_received\",\"action_type\":\"open_whisper\",\"sender_name\":\"\\u0645\\u062d\\u0624\\u0648\\u0633\",\"circle_name\":\"\\u062f\\u0627\\u0626\\u0631\\u0629 \\u0627\\u062e\\u062a\\u0628\\u0627\\u0631 - \\u0639\\u0627\\u0626\\u0644\\u0629\",\"whisper_uuid\":\"97b129b1-aa61-4d61-ad67-1e3d4b08ad4f\"}','2026-11-11 19:42:28','2026-11-11 19:42:28','2026-11-11 19:42:28'),
(11,'announcement','اختبار','محتوى','all',NULL,1,0,1,'failed',NULL,NULL,'{\"template\":\"announcement\",\"action_type\":\"open_home\",\"title\":\"\\u0627\\u062e\\u062a\\u0628\\u0627\\u0631\",\"body\":\"\\u0645\\u062d\\u062a\\u0648\\u0649\"}','2026-11-11 19:42:29','2026-11-11 19:42:29','2026-11-11 19:42:29'),
(12,'whisper_received','همسة من محؤوس','وصلتك همسة جديدة في دائرة دائرة اختبار - عائلة.','user','11',1,0,1,'failed',NULL,NULL,'{\"template\":\"whisper_received\",\"action_type\":\"open_whisper\",\"sender_name\":\"\\u0645\\u062d\\u0624\\u0648\\u0633\",\"circle_name\":\"\\u062f\\u0627\\u0626\\u0631\\u0629 \\u0627\\u062e\\u062a\\u0628\\u0627\\u0631 - \\u0639\\u0627\\u0626\\u0644\\u0629\",\"whisper_uuid\":\"e5a227f0-6575-4a91-be02-f664afa76e8a\"}','2026-11-11 19:42:30','2026-11-11 19:42:30','2026-11-11 19:42:30'),
(13,'whisper_received','Whisper from محؤوس','You have a new whisper in دائرة اختبار - عائلة.','user','11',1,0,1,'failed',NULL,NULL,'{\"template\":\"whisper_received\",\"action_type\":\"open_whisper\",\"sender_name\":\"\\u0645\\u062d\\u0624\\u0648\\u0633\",\"circle_name\":\"\\u062f\\u0627\\u0626\\u0631\\u0629 \\u0627\\u062e\\u062a\\u0628\\u0627\\u0631 - \\u0639\\u0627\\u0626\\u0644\\u0629\",\"whisper_uuid\":\"710ff9bb-a356-4f5e-a202-f39900020629\"}','2026-11-11 19:42:31','2026-11-11 19:42:31','2026-11-11 19:42:31'),
(14,'direct_invitation_received','دعوة للانضمام إلى دائرة اختبار - عائلة','دعاك محؤوس للانضمام إلى دائرة دائرة اختبار - عائلة.','user','11',1,0,1,'failed',NULL,'Firebase credentials file not found','{\"template\":\"direct_invitation_received\",\"action_type\":\"open_invitations\",\"inviter_name\":\"\\u0645\\u062d\\u0624\\u0648\\u0633\",\"circle_name\":\"\\u062f\\u0627\\u0626\\u0631\\u0629 \\u0627\\u062e\\u062a\\u0628\\u0627\\u0631 - \\u0639\\u0627\\u0626\\u0644\\u0629\"}','2026-11-11 19:48:55','2026-11-11 19:48:55','2026-11-11 19:48:55'),
(15,'circle_member_joined','عضو جديد في دائرة اختبار - عائلة','انضم محروس الانسي إلى دائرتك دائرة اختبار - عائلة.','user','1',0,0,0,'sent',NULL,NULL,'{\"template\":\"circle_member_joined\",\"action_type\":\"open_circle\",\"member_name\":\"\\u0645\\u062d\\u0631\\u0648\\u0633 \\u0627\\u0644\\u0627\\u0646\\u0633\\u064a\",\"circle_name\":\"\\u062f\\u0627\\u0626\\u0631\\u0629 \\u0627\\u062e\\u062a\\u0628\\u0627\\u0631 - \\u0639\\u0627\\u0626\\u0644\\u0629\",\"circle_uuid\":\"7a3183c9-d9c3-467d-ba9f-3574a0ea9b7a\"}','2026-11-11 19:48:56','2026-11-11 19:48:56','2026-11-11 19:48:56');
/*!40000 ALTER TABLE `notification_log` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `notification_templates`
--

DROP TABLE IF EXISTS `notification_templates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `notification_templates` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(100) NOT NULL,
  `name` varchar(150) NOT NULL,
  `category` varchar(50) NOT NULL DEFAULT 'system',
  `title_template` text NOT NULL,
  `body_template` text NOT NULL,
  `icon` varchar(100) DEFAULT NULL,
  `image_url` varchar(500) DEFAULT NULL,
  `action_type` varchar(50) DEFAULT NULL,
  `action_id_template` varchar(150) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `title_translations` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`title_translations`)),
  `body_translations` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`body_translations`)),
  PRIMARY KEY (`id`),
  UNIQUE KEY `notification_templates_key_unique` (`key`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notification_templates`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `notification_templates` WRITE;
/*!40000 ALTER TABLE `notification_templates` DISABLE KEYS */;
INSERT INTO `notification_templates` VALUES
(1,'welcome','ترحيب بمستخدم جديد','system','مرحباً {name}!','أهلاً بك في إتقان. ابدأ رحلتك الآن واكتشف الدوائر!','waving_hand',NULL,'open_home',NULL,1,'2026-11-10 18:13:58','2026-11-10 18:13:58','{\"ar\":\"مرحباً {name}!\",\"en\":\"Welcome, {name}!\"}','{\"ar\":\"أهلاً بك في إتقان. ابدأ رحلتك الآن واكتشف الدوائر!\",\"en\":\"Welcome to Itqan. Start your journey and discover circles!\"}'),
(2,'task_assigned','إسناد مهمة جديدة','task','مهمة جديدة: {task_title}','أسند إليك {assigner_name} مهمة في دائرة {circle_name}.','clipboard',NULL,'open_task','{task_uuid}',1,'2026-11-10 18:13:58','2026-11-10 18:13:58','{\"ar\":\"مهمة جديدة: {task_title}\",\"en\":\"New task: {task_title}\"}','{\"ar\":\"أسند إليك {assigner_name} مهمة في دائرة {circle_name}.\",\"en\":\"{assigner_name} assigned you a task in {circle_name}.\"}'),
(3,'task_completed','إكمال مهمة','task','تم إنجاز المهمة: {task_title}','أنجز {user_name} المهمة في دائرة {circle_name}.','check_circle',NULL,'open_task','{task_uuid}',1,'2026-11-10 18:13:58','2026-11-10 18:13:58','{\"ar\":\"تم إنجاز المهمة: {task_title}\",\"en\":\"Task completed: {task_title}\"}','{\"ar\":\"أنجز {user_name} المهمة في دائرة {circle_name}.\",\"en\":\"{user_name} completed a task in {circle_name}.\"}'),
(4,'task_overdue','مهمة متأخرة','task','مهمة متأخرة: {task_title}','تجاوزت المهمة في دائرة {circle_name} موعدها. بادر بإنجازها.','clock_alert',NULL,'open_task','{task_uuid}',1,'2026-11-10 18:13:58','2026-11-10 18:13:58','{\"ar\":\"مهمة متأخرة: {task_title}\",\"en\":\"Overdue: {task_title}\"}','{\"ar\":\"تجاوزت المهمة في دائرة {circle_name} موعدها.\",\"en\":\"A task in {circle_name} is overdue.\"}'),
(5,'whisper_received','همسة جديدة','whisper','همسة من {sender_name}','وصلتك همسة جديدة في دائرة {circle_name}.','chat_bubble',NULL,'open_whisper','{whisper_uuid}',1,'2026-11-10 18:13:58','2026-11-10 18:13:58','{\"ar\":\"همسة من {sender_name}\",\"en\":\"Whisper from {sender_name}\"}','{\"ar\":\"وصلتك همسة جديدة في دائرة {circle_name}.\",\"en\":\"You have a new whisper in {circle_name}.\"}'),
(6,'circle_invitation','دعوة لدائرة','circle','دعوة للانضمام إلى {circle_name}','دعاك {inviter_name} للانضمام إلى دائرة {circle_name}.','user_plus',NULL,'open_invitation','{invitation_uuid}',1,'2026-11-10 18:13:58','2026-11-10 18:13:58','{\"ar\":\"دعوة للانضمام إلى {circle_name}\",\"en\":\"Invitation to {circle_name}\"}','{\"ar\":\"دعاك {inviter_name} للانضمام إلى دائرة {circle_name}.\",\"en\":\"{inviter_name} invited you to join {circle_name}.\"}'),
(7,'circle_member_joined','عضو انضم للدائرة','circle','عضو جديد في {circle_name}','انضم {member_name} إلى دائرتك {circle_name}.','user_add',NULL,'open_circle','{circle_uuid}',1,'2026-11-10 18:13:58','2026-11-10 18:13:58','{\"ar\":\"عضو جديد في {circle_name}\",\"en\":\"New member in {circle_name}\"}','{\"ar\":\"انضم {member_name} إلى دائرتك {circle_name}.\",\"en\":\"{member_name} joined your circle {circle_name}.\"}'),
(8,'circle_member_left','عضو غادر الدائرة','circle','مغادرة من {circle_name}','غادر {member_name} دائرة {circle_name}.','user_minus',NULL,'open_circle','{circle_uuid}',1,'2026-11-10 18:13:58','2026-11-10 18:13:58','{\"ar\":\"مغادرة من {circle_name}\",\"en\":\"Left {circle_name}\"}','{\"ar\":\"غادر {member_name} دائرة {circle_name}.\",\"en\":\"{member_name} left circle {circle_name}.\"}'),
(9,'announcement','إعلان عام','system','{title}','{body}','megaphone',NULL,'open_home',NULL,1,'2026-11-10 18:13:58','2026-11-10 18:13:58','{\"ar\":\"{title}\",\"en\":\"{title}\"}','{\"ar\":\"{body}\",\"en\":\"{body}\"}'),
(10,'direct_invitation_received','دعوة مباشرة (وارد)','circle','دعوة للانضمام إلى {circle_name}','دعاك {inviter_name} للانضمام إلى دائرة {circle_name}.','envelope',NULL,'open_invitations',NULL,1,'2026-11-11 19:48:09','2026-11-11 19:48:09','{\"ar\":\"دعوة للانضمام إلى {circle_name}\",\"en\":\"Invitation to {circle_name}\"}','{\"ar\":\"دعاك {inviter_name} للانضمام إلى دائرة {circle_name}.\",\"en\":\"{inviter_name} invited you to join {circle_name}.\"}'),
(11,'direct_invitation_accepted','قبول دعوة مباشرة','circle','قَبِل {user_name} دعوتك','قبل {user_name} دعوتك للانضمام إلى دائرة {circle_name}.','user_add',NULL,'open_circle',NULL,1,'2026-11-11 19:48:09','2026-11-11 19:48:09','{\"ar\":\"قَبِل {user_name} دعوتك\",\"en\":\"{user_name} accepted your invitation\"}','{\"ar\":\"قبل {user_name} دعوتك للانضمام إلى دائرة {circle_name}.\",\"en\":\"{user_name} accepted your invitation to join {circle_name}.\"}'),
(12,'direct_invitation_declined','رفض دعوة مباشرة','circle','رفض {user_name} دعوتك','رفض {user_name} دعوتك للانضمام إلى دائرة {circle_name}.','user_minus',NULL,'open_circle',NULL,1,'2026-11-11 19:48:09','2026-11-11 19:48:09','{\"ar\":\"رفض {user_name} دعوتك\",\"en\":\"{user_name} declined your invitation\"}','{\"ar\":\"رفض {user_name} دعوتك للانضمام إلى دائرة {circle_name}.\",\"en\":\"{user_name} declined your invitation to {circle_name}.\"}');
/*!40000 ALTER TABLE `notification_templates` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES
('6ixZ3VgEEMsB70mJiVG7kj0VYEV779i72nadal0U',NULL,'2a02:4780:27:1418:0:22a4:4cd8:1','curl/7.61.1','YTo1OntzOjY6Il90b2tlbiI7czo0MDoiNlZGNng3TFVPSlYza21jM3NLVjFUZkh6ejFtS1hwMzJ4M05KYmN4YSI7czo4OiJmaWxhbWVudCI7YToxOntzOjEzOiJub3RpZmljYXRpb25zIjthOjE6e3M6NzoibWFpbGJveCI7czo2NDoiMWIxMjFkNmExNDMzNTFmZDQ3NzE1OGM0ZDIzMWIwNTZlMWQ0MWZjODYyY2QxNWM2MDZkZGM4NTNmN2YxNTk3MiI7fX1zOjM6InVybCI7YToxOntzOjg6ImludGVuZGVkIjtzOjcwOiJodHRwczovL2JsdWV2aW9sZXQtdmlwZXItNDM5OTM1Lmhvc3RpbmdlcnNpdGUuY29tL2FkbWluL2NpcmNsZS1tZW1iZXJzIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NzA6Imh0dHBzOi8vYmx1ZXZpb2xldC12aXBlci00Mzk5MzUuaG9zdGluZ2Vyc2l0ZS5jb20vYWRtaW4vY2lyY2xlLW1lbWJlcnMiO3M6NToicm91dGUiO3M6NDU6ImZpbGFtZW50LmFkbWluLnJlc291cmNlcy5jaXJjbGUtbWVtYmVycy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1794325331),
('7pZUhuuvKLfcrQFPJolCfwMjjRve02H5cg4pMDFl',NULL,'2a02:4780:27:1418:0:22a4:4cd8:1','curl/7.61.1','YTo1OntzOjY6Il90b2tlbiI7czo0MDoiRE9hUkZhQU02UXNDOWQ1clJoUmR4NG9CcDhGQ25UbGd4YWJiY05LVyI7czo4OiJmaWxhbWVudCI7YToxOntzOjEzOiJub3RpZmljYXRpb25zIjthOjE6e3M6NzoibWFpbGJveCI7czo2NDoiNmYyODBiYzY0ZDgxMmQxOTgyZTk3MDgyMDZlOTJhMGRhMGNjNjA1ODQwNjcxMDU4YTliNjY2NWQxNDc2NWNlNyI7fX1zOjM6InVybCI7YToxOntzOjg6ImludGVuZGVkIjtzOjYzOiJodHRwczovL2JsdWV2aW9sZXQtdmlwZXItNDM5OTM1Lmhvc3RpbmdlcnNpdGUuY29tL2FkbWluL2NpcmNsZXMiO31zOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czo2MzoiaHR0cHM6Ly9ibHVldmlvbGV0LXZpcGVyLTQzOTkzNS5ob3N0aW5nZXJzaXRlLmNvbS9hZG1pbi9jaXJjbGVzIjtzOjU6InJvdXRlIjtzOjM4OiJmaWxhbWVudC5hZG1pbi5yZXNvdXJjZXMuY2lyY2xlcy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1794325331),
('B3I1LzBgIPhEmCNgvD6ATQlRRpbnIj4FTv1kVb6V',NULL,'2a02:4780:27:1418:0:22a4:4cd8:1','curl/7.61.1','YTo1OntzOjY6Il90b2tlbiI7czo0MDoiREN6bzR6dlpwMXJrdXB3SWZvb0VhT2t0YWFiTlBHRnZvTDlsRmpQaiI7czo4OiJmaWxhbWVudCI7YToxOntzOjEzOiJub3RpZmljYXRpb25zIjthOjE6e3M6NzoibWFpbGJveCI7czo2NDoiMjI5ZTA1MWZiNzE0NjM1ZTM3M2Q3NjljNjVkMTMwNTNiMTVkODFjNjRmZTJlZDhiZWU3NTQyMWYxODg0NjQxNCI7fX1zOjM6InVybCI7YToxOntzOjg6ImludGVuZGVkIjtzOjc3OiJodHRwczovL2JsdWV2aW9sZXQtdmlwZXItNDM5OTM1Lmhvc3RpbmdlcnNpdGUuY29tL2FkbWluL25vdGlmaWNhdGlvbi1zZXR0aW5ncyI7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjc3OiJodHRwczovL2JsdWV2aW9sZXQtdmlwZXItNDM5OTM1Lmhvc3RpbmdlcnNpdGUuY29tL2FkbWluL25vdGlmaWNhdGlvbi1zZXR0aW5ncyI7czo1OiJyb3V0ZSI7czo0MjoiZmlsYW1lbnQuYWRtaW4ucGFnZXMubm90aWZpY2F0aW9uLXNldHRpbmdzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1794333994),
('bwodjmlgaVfbbOwShDo42hSliaXg5Lk53gVeHa8s',NULL,'2a02:4780:27:1418:0:22a4:4cd8:1','curl/7.61.1','YTo0OntzOjY6Il90b2tlbiI7czo0MDoib2N3dGhtcHBuNXk0ckJPNG5wV2xZdjNERWl3YVJtazlQZVdIZERoZCI7czo4OiJmaWxhbWVudCI7YToxOntzOjEzOiJub3RpZmljYXRpb25zIjthOjE6e3M6NzoibWFpbGJveCI7czo2NDoiMDU1ZDI2ODVkMDkwOTgyOGQxMDcxYzJiY2VkMTBjNmY2YTliOWRhOGE1OTg1YzliY2QzYjcwY2NmMjViMTExOCI7fX1zOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czo2MToiaHR0cHM6Ly9ibHVldmlvbGV0LXZpcGVyLTQzOTkzNS5ob3N0aW5nZXJzaXRlLmNvbS9hZG1pbi9sb2dpbiI7czo1OiJyb3V0ZSI7czoyNToiZmlsYW1lbnQuYWRtaW4uYXV0aC5sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1794324089),
('dfX8xp9EYLlraIVKVm37L5IUlqq3ac61JcJxBAjC',NULL,'2a02:4780:27:1418:0:22a4:4cd8:1','curl/7.61.1','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiV3RrZFEwVXlQdUxyZ3BzOEdDVm03VW1Eb0hVYkFTYkY3S3EyaXU2OCI7czo4OiJmaWxhbWVudCI7YToxOntzOjEzOiJub3RpZmljYXRpb25zIjthOjE6e3M6NzoibWFpbGJveCI7czo2NDoiZThmNzU1ZmFkZDQyNTIwNjFlNGM3ZjMwNTk4OGY4ZjQ0YTFlMjE4NjRlMGUxZWNkNDQ1MGY1NTk1MDBiZGM1ZSI7fX1zOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czo2MToiaHR0cHM6Ly9ibHVldmlvbGV0LXZpcGVyLTQzOTkzNS5ob3N0aW5nZXJzaXRlLmNvbS9hZG1pbi9sb2dpbiI7czo1OiJyb3V0ZSI7czoyNToiZmlsYW1lbnQuYWRtaW4uYXV0aC5sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1794324811),
('Ff8ImHIE0VEZABjb0gIQBHdSFt27EcKcEyRpPAWv',NULL,'2a02:4780:27:1418:0:22a4:4cd8:1','curl/7.61.1','YTo1OntzOjY6Il90b2tlbiI7czo0MDoiSW5TTlZkYkozdnU0Sk9hMXlqY2lLdVhDY1U0RU03M1VGd3lBbVFVMSI7czo4OiJmaWxhbWVudCI7YToxOntzOjEzOiJub3RpZmljYXRpb25zIjthOjE6e3M6NzoibWFpbGJveCI7czo2NDoiYzc1NmYyY2IwMzEzMjU2YjkxMWEzMzEwMTJlMTFhZDA4NTFkYTdjZmUwZGI5YzYxMDc5N2NiYTc0NDViYjliMyI7fX1zOjM6InVybCI7YToxOntzOjg6ImludGVuZGVkIjtzOjc0OiJodHRwczovL2JsdWV2aW9sZXQtdmlwZXItNDM5OTM1Lmhvc3RpbmdlcnNpdGUuY29tL2FkbWluL2dhbWlmaWNhdGlvbi10YXNrcyI7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjc0OiJodHRwczovL2JsdWV2aW9sZXQtdmlwZXItNDM5OTM1Lmhvc3RpbmdlcnNpdGUuY29tL2FkbWluL2dhbWlmaWNhdGlvbi10YXNrcyI7czo1OiJyb3V0ZSI7czo0OToiZmlsYW1lbnQuYWRtaW4ucmVzb3VyY2VzLmdhbWlmaWNhdGlvbi10YXNrcy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1794324089),
('GUy8TGWD1q9RL2emTC0ImHdeqlsmdobajfWiYeru',NULL,'2a02:4780:27:1418:0:22a4:4cd8:1','curl/7.61.1','YTo1OntzOjY6Il90b2tlbiI7czo0MDoiamVJbzZTcEJTOWxtR21majdvbm9vQXlyYnl2TUdxbjN0empONFd3ZyI7czo4OiJmaWxhbWVudCI7YToxOntzOjEzOiJub3RpZmljYXRpb25zIjthOjE6e3M6NzoibWFpbGJveCI7czo2NDoiZjUyY2I3YTNkY2Q4ZDgxYTQxYjY1YTk2MDk0ZTlkNzVkOWI0MjZhZWEzMDJmNTBmY2Y1NDA5YzRiYTliZjViNCI7fX1zOjM6InVybCI7YToxOntzOjg6ImludGVuZGVkIjtzOjc4OiJodHRwczovL2JsdWV2aW9sZXQtdmlwZXItNDM5OTM1Lmhvc3RpbmdlcnNpdGUuY29tL2FkbWluL2dhbWlmaWNhdGlvbi1hbmFseXRpY3MiO31zOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czo3ODoiaHR0cHM6Ly9ibHVldmlvbGV0LXZpcGVyLTQzOTkzNS5ob3N0aW5nZXJzaXRlLmNvbS9hZG1pbi9nYW1pZmljYXRpb24tYW5hbHl0aWNzIjtzOjU6InJvdXRlIjtzOjQzOiJmaWxhbWVudC5hZG1pbi5wYWdlcy5nYW1pZmljYXRpb24tYW5hbHl0aWNzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1794324089),
('j13dTvfnzf3I2ioyYWDadnuD9nEnVUHn0aQX8xfD',NULL,'2a02:4780:27:1418:0:22a4:4cd8:1','curl/7.61.1','YTo1OntzOjY6Il90b2tlbiI7czo0MDoiNkdQUlRrQ2g0ZzF3N3RrT2kzS3B6cTQ1aGM2aEkzdXJKcW1pWWZiSiI7czo4OiJmaWxhbWVudCI7YToxOntzOjEzOiJub3RpZmljYXRpb25zIjthOjE6e3M6NzoibWFpbGJveCI7czo2NDoiN2Y5YmE1N2JmMGVhNmQzMDAzZGYxMTcwZmM4MTAyOTQ5ZmMyYTg2NjBjODUzMWM2ZjA2YzQzNmNhOGExZTNjNiI7fX1zOjM6InVybCI7YToxOntzOjg6ImludGVuZGVkIjtzOjc4OiJodHRwczovL2JsdWV2aW9sZXQtdmlwZXItNDM5OTM1Lmhvc3RpbmdlcnNpdGUuY29tL2FkbWluL25vdGlmaWNhdGlvbi10ZW1wbGF0ZXMiO31zOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czo3ODoiaHR0cHM6Ly9ibHVldmlvbGV0LXZpcGVyLTQzOTkzNS5ob3N0aW5nZXJzaXRlLmNvbS9hZG1pbi9ub3RpZmljYXRpb24tdGVtcGxhdGVzIjtzOjU6InJvdXRlIjtzOjUzOiJmaWxhbWVudC5hZG1pbi5yZXNvdXJjZXMubm90aWZpY2F0aW9uLXRlbXBsYXRlcy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1794334759),
('JWAWoX32x8EYk9wgmueawdlm6Xno2gcLzct3OFWl',NULL,'2a02:4780:27:1418:0:22a4:4cd8:1','curl/7.61.1','YTo1OntzOjY6Il90b2tlbiI7czo0MDoiMnJKWDJVWEswRzVjQ01OWEFCV0ZvdnBib1BrWmxwQVU4dHdPMWdrNSI7czo4OiJmaWxhbWVudCI7YToxOntzOjEzOiJub3RpZmljYXRpb25zIjthOjE6e3M6NzoibWFpbGJveCI7czo2NDoiNzA4NDQzYjk2MjA1ZGYxNWUzOGFiMWE4MTdmNzM4MTU1YTcyMmI1NjUyYTg0YWIzZjYzODMxOGQwZmQzMjU0MyI7fX1zOjM6InVybCI7YToxOntzOjg6ImludGVuZGVkIjtzOjc3OiJodHRwczovL2JsdWV2aW9sZXQtdmlwZXItNDM5OTM1Lmhvc3RpbmdlcnNpdGUuY29tL2FkbWluL25vdGlmaWNhdGlvbi1zZXR0aW5ncyI7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjc3OiJodHRwczovL2JsdWV2aW9sZXQtdmlwZXItNDM5OTM1Lmhvc3RpbmdlcnNpdGUuY29tL2FkbWluL25vdGlmaWNhdGlvbi1zZXR0aW5ncyI7czo1OiJyb3V0ZSI7czo0MjoiZmlsYW1lbnQuYWRtaW4ucGFnZXMubm90aWZpY2F0aW9uLXNldHRpbmdzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1794334567),
('lucCm9hYUZX060uZcW1I5XWx4ePUOfj49CKaV3yF',NULL,'2a02:4780:27:1418:0:22a4:4cd8:1','curl/7.61.1','YTo1OntzOjY6Il90b2tlbiI7czo0MDoieEd0ZzM3MFY2aHhtdEhwZGlhOWhwRndCWEFTSDk1OUNXVzY1NmVkRyI7czo4OiJmaWxhbWVudCI7YToxOntzOjEzOiJub3RpZmljYXRpb25zIjthOjE6e3M6NzoibWFpbGJveCI7czo2NDoiMmU1NzA5ZDc2ZmZlZWFjY2RjZjFiMjM2NjQyYjgzNmY2OTI4NjFiMWMyMzJiZjJmYTY0YTVjNTNmZWNjMWM0MCI7fX1zOjM6InVybCI7YToxOntzOjg6ImludGVuZGVkIjtzOjc3OiJodHRwczovL2JsdWV2aW9sZXQtdmlwZXItNDM5OTM1Lmhvc3RpbmdlcnNpdGUuY29tL2FkbWluL25vdGlmaWNhdGlvbi1zZXR0aW5ncyI7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjc3OiJodHRwczovL2JsdWV2aW9sZXQtdmlwZXItNDM5OTM1Lmhvc3RpbmdlcnNpdGUuY29tL2FkbWluL25vdGlmaWNhdGlvbi1zZXR0aW5ncyI7czo1OiJyb3V0ZSI7czo0MjoiZmlsYW1lbnQuYWRtaW4ucGFnZXMubm90aWZpY2F0aW9uLXNldHRpbmdzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1794334759),
('m0fRE8Yn72GVT5uuHPXOIiWxTZCnYEwIuAmfdjEG',NULL,'2a02:4780:27:1418:0:22a4:4cd8:1','curl/7.61.1','YTo1OntzOjY6Il90b2tlbiI7czo0MDoiRGs2aU8zRm5CWEliUGVkUHNOak1UQlgzaVBTQWRHM2JPWFY1U0hpcyI7czo4OiJmaWxhbWVudCI7YToxOntzOjEzOiJub3RpZmljYXRpb25zIjthOjE6e3M6NzoibWFpbGJveCI7czo2NDoiN2Q1NDQxMTIwYmNjZmFmZjRiYzlhMTdiNzllNmQ5NWI1NjYyNmQyNjU3ZTU4MDM4OGJiMDMxMWY0NGEwMzc5OCI7fX1zOjM6InVybCI7YToxOntzOjg6ImludGVuZGVkIjtzOjU1OiJodHRwczovL2JsdWV2aW9sZXQtdmlwZXItNDM5OTM1Lmhvc3RpbmdlcnNpdGUuY29tL2FkbWluIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTU6Imh0dHBzOi8vYmx1ZXZpb2xldC12aXBlci00Mzk5MzUuaG9zdGluZ2Vyc2l0ZS5jb20vYWRtaW4iO3M6NToicm91dGUiO3M6MzA6ImZpbGFtZW50LmFkbWluLnBhZ2VzLmRhc2hib2FyZCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1794337773),
('N5bnZzAHHSdAie70kO3Ulr2MfYWgcglnqYidxtrj',NULL,'2a02:4780:27:1418:0:22a4:4cd8:1','curl/7.61.1','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiQU5DVEtIR2ZsNGZmS21qVnB1QlJ2N0lOYlM0MlZzTjc1aGJjVldVTyI7czo4OiJmaWxhbWVudCI7YToxOntzOjEzOiJub3RpZmljYXRpb25zIjthOjE6e3M6NzoibWFpbGJveCI7czo2NDoiZDc3ZWE0ZjE2MzRmMGMwZWY3ZWQxYTc3ZDNkOTQ1Zjk1ODg5NjVhM2JjMmY4NDBjMzRmYjcwNjhkNTk1NDIyMSI7fX1zOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czo2MToiaHR0cHM6Ly9ibHVldmlvbGV0LXZpcGVyLTQzOTkzNS5ob3N0aW5nZXJzaXRlLmNvbS9hZG1pbi9sb2dpbiI7czo1OiJyb3V0ZSI7czoyNToiZmlsYW1lbnQuYWRtaW4uYXV0aC5sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1794324847),
('NBG3RIfvtgUNrZ4aznNfClPSXdy6OZLrNE7V12t8',1,'134.35.200.100','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','YTo3OntzOjM6InVybCI7YTowOnt9czo2OiJfdG9rZW4iO3M6NDA6Ik5oRXJOVmI0WElzcmRUY2dtckRPaXM2Vko3QUMzVHNsd2k1Y3Q1VzQiO3M6ODoiZmlsYW1lbnQiO2E6Mjp7czoxMzoibm90aWZpY2F0aW9ucyI7YToxOntzOjc6Im1haWxib3giO3M6NDA6ImFkZHkzVnI5WXJhOXdHV012T2xXTDE1NXFYemRYQ0pER2dZOE1IVmgiO31zOjY6InRhYmxlcyI7YToxOntzOjY0OiJmNGUzOWZlZGYyYTY4NWJlYzQ3MWFhNTBkZDY5MTU5MDRmYzZkNmM3ZWNkOWY1ODUwMTZjOWE0MWVjNzUzMzZjIjthOjE6e3M6NzoiY29sdW1ucyI7YTo2OntpOjA7YTo3OntzOjQ6InR5cGUiO3M6NjoiY29sdW1uIjtzOjQ6Im5hbWUiO3M6MjoiaWQiO3M6NToibGFiZWwiO3M6MTA6Itin2YTYsdmC2YUiO3M6ODoiaXNIaWRkZW4iO2I6MDtzOjk6ImlzVG9nZ2xlZCI7YjoxO3M6MTI6ImlzVG9nZ2xlYWJsZSI7YjowO3M6MjQ6ImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI7Tjt9aToxO2E6Nzp7czo0OiJ0eXBlIjtzOjY6ImNvbHVtbiI7czo0OiJuYW1lIjtzOjE0OiJjaGFsbGVuZ2UubmFtZSI7czo1OiJsYWJlbCI7czoxMjoi2KfZhNiq2K3Yr9mKIjtzOjg6ImlzSGlkZGVuIjtiOjA7czo5OiJpc1RvZ2dsZWQiO2I6MTtzOjEyOiJpc1RvZ2dsZWFibGUiO2I6MDtzOjI0OiJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiO047fWk6MjthOjc6e3M6NDoidHlwZSI7czo2OiJjb2x1bW4iO3M6NDoibmFtZSI7czoxMToibWVtYmVyX25hbWUiO3M6NToibGFiZWwiO3M6MTQ6Itin2YTZhdi02KfYsdmDIjtzOjg6ImlzSGlkZGVuIjtiOjA7czo5OiJpc1RvZ2dsZWQiO2I6MTtzOjEyOiJpc1RvZ2dsZWFibGUiO2I6MDtzOjI0OiJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiO047fWk6MzthOjc6e3M6NDoidHlwZSI7czo2OiJjb2x1bW4iO3M6NDoibmFtZSI7czoxNDoiYXNzaWduZWRfc3VyYWgiO3M6NToibGFiZWwiO3M6MTI6Itin2YTYs9mI2LHYqSI7czo4OiJpc0hpZGRlbiI7YjowO3M6OToiaXNUb2dnbGVkIjtiOjE7czoxMjoiaXNUb2dnbGVhYmxlIjtiOjA7czoyNDoiaXNUb2dnbGVkSGlkZGVuQnlEZWZhdWx0IjtOO31pOjQ7YTo3OntzOjQ6InR5cGUiO3M6NjoiY29sdW1uIjtzOjQ6Im5hbWUiO3M6MTE6Im1lbWJlcl9jb2RlIjtzOjU6ImxhYmVsIjtzOjEwOiLYp9mE2YPZiNivIjtzOjg6ImlzSGlkZGVuIjtiOjA7czo5OiJpc1RvZ2dsZWQiO2I6MTtzOjEyOiJpc1RvZ2dsZWFibGUiO2I6MDtzOjI0OiJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiO047fWk6NTthOjc6e3M6NDoidHlwZSI7czo2OiJjb2x1bW4iO3M6NDoibmFtZSI7czoxMjoiaXNfY29tcGxldGVkIjtzOjU6ImxhYmVsIjtzOjEyOiLYp9mE2K3Yp9mE2KkiO3M6ODoiaXNIaWRkZW4iO2I6MDtzOjk6ImlzVG9nZ2xlZCI7YjoxO3M6MTI6ImlzVG9nZ2xlYWJsZSI7YjowO3M6MjQ6ImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI7Tjt9fX19fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjY4OiJodHRwczovL2JsdWV2aW9sZXQtdmlwZXItNDM5OTM1Lmhvc3RpbmdlcnNpdGUuY29tL2FkbWluL2hpZnotbWVtYmVycyI7czo1OiJyb3V0ZSI7czo0MzoiZmlsYW1lbnQuYWRtaW4ucmVzb3VyY2VzLmhpZnotbWVtYmVycy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTI6ImxvZ2luX2FkbWluXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjE5OiJwYXNzd29yZF9oYXNoX2FkbWluIjtzOjY0OiJjMzkzZmVmYjc5MWM3ODExMWRkNDBmZjc5ZmI4MDk0NDY3YTg1MmRkMWMxNDg5NjcyYzdhMjJkNzExNmNlNzE5Ijt9',1794325363),
('ovkrm7BmtFOxbAVlU9bT8uWpbMH47FZKSbZHyqvy',NULL,'2a02:4780:27:1418:0:22a4:4cd8:1','curl/7.61.1','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiUDJVakxjdHRNMWd4ZlJFVk9WYk5TZVRJWG9RNzU2MVdOUGZ3VGNQRSI7czo4OiJmaWxhbWVudCI7YToxOntzOjEzOiJub3RpZmljYXRpb25zIjthOjE6e3M6NzoibWFpbGJveCI7czo2NDoiMmQ1ZjFhNjM4OGUxZmIzZDRhZTU0NTg3MmU5MGM3NDY4N2YwZTI2Y2ZmZDFlMzRmNTljZGRhNjcwYjliZjM3ZCI7fX1zOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czo2MToiaHR0cHM6Ly9ibHVldmlvbGV0LXZpcGVyLTQzOTkzNS5ob3N0aW5nZXJzaXRlLmNvbS9hZG1pbi9sb2dpbiI7czo1OiJyb3V0ZSI7czoyNToiZmlsYW1lbnQuYWRtaW4uYXV0aC5sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1794324848),
('OwASB8kt83Tfkn6SSkzbyz4mq02yFHK7yZ3Lwezy',NULL,'2a02:4780:27:1418:0:22a4:4cd8:1','curl/7.61.1','YTo1OntzOjY6Il90b2tlbiI7czo0MDoicmtnczM3d3lzNW93Q2hvV1diMENFcU9FWW1BTldqZlFqTWZwRWl3ZiI7czo4OiJmaWxhbWVudCI7YToxOntzOjEzOiJub3RpZmljYXRpb25zIjthOjE6e3M6NzoibWFpbGJveCI7czo2NDoiNDBmMmJjMTNkYWFhMDJlYTcxMTE3MzU1NDAyMGMzM2JlNjdhYzhlOWRkOGI4YWQ1ODIyODM4YzhjMTE4NjhmNSI7fX1zOjM6InVybCI7YToxOntzOjg6ImludGVuZGVkIjtzOjczOiJodHRwczovL2JsdWV2aW9sZXQtdmlwZXItNDM5OTM1Lmhvc3RpbmdlcnNpdGUuY29tL2FkbWluL3NlbmQtbm90aWZpY2F0aW9uIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NzM6Imh0dHBzOi8vYmx1ZXZpb2xldC12aXBlci00Mzk5MzUuaG9zdGluZ2Vyc2l0ZS5jb20vYWRtaW4vc2VuZC1ub3RpZmljYXRpb24iO3M6NToicm91dGUiO3M6Mzg6ImZpbGFtZW50LmFkbWluLnBhZ2VzLnNlbmQtbm90aWZpY2F0aW9uIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1794334759),
('OWBpHPNcJivqnEzxCOyXGurKT8i27SSmmDqTYNl6',1,'175.110.51.92','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','YTo2OntzOjY6Il90b2tlbiI7czo0MDoiaDJtbFh6N3RYVlpQaDRTaXU0cVZOdXRnZlJLU0pINFdqMjN0bEt5aCI7czo4OiJmaWxhbWVudCI7YToyOntzOjEzOiJub3RpZmljYXRpb25zIjthOjE6e3M6NzoibWFpbGJveCI7czo0MDoid2NyY0pzV1FmOU1RYkRyd2hNTXF1cWtvcW1heTVZUU5WMDdWTW56USI7fXM6NjoidGFibGVzIjthOjE6e3M6NjQ6IjNjMGZkNzQ3ZTQ4Yjk2NjY3MjllYWIwZjhiN2JiZTBkOWNhM2EyOTk5MDg2NTUyMzZiOTVkNDc0NTE1NDk4ZDIiO2E6MTp7czo3OiJjb2x1bW5zIjthOjc6e2k6MDthOjc6e3M6NDoidHlwZSI7czo2OiJjb2x1bW4iO3M6NDoibmFtZSI7czoyOiJpZCI7czo1OiJsYWJlbCI7czoxMDoi2KfZhNix2YLZhSI7czo4OiJpc0hpZGRlbiI7YjowO3M6OToiaXNUb2dnbGVkIjtiOjE7czoxMjoiaXNUb2dnbGVhYmxlIjtiOjA7czoyNDoiaXNUb2dnbGVkSGlkZGVuQnlEZWZhdWx0IjtOO31pOjE7YTo3OntzOjQ6InR5cGUiO3M6NjoiY29sdW1uIjtzOjQ6Im5hbWUiO3M6MTI6ImtoYXRtYWgubmFtZSI7czo1OiJsYWJlbCI7czoxMjoi2KfZhNiu2KrZhdipIjtzOjg6ImlzSGlkZGVuIjtiOjA7czo5OiJpc1RvZ2dsZWQiO2I6MTtzOjEyOiJpc1RvZ2dsZWFibGUiO2I6MDtzOjI0OiJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiO047fWk6MjthOjc6e3M6NDoidHlwZSI7czo2OiJjb2x1bW4iO3M6NDoibmFtZSI7czoxMToibWVtYmVyX25hbWUiO3M6NToibGFiZWwiO3M6MTQ6Itin2YTZhdi02KfYsdmDIjtzOjg6ImlzSGlkZGVuIjtiOjA7czo5OiJpc1RvZ2dsZWQiO2I6MTtzOjEyOiJpc1RvZ2dsZWFibGUiO2I6MDtzOjI0OiJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiO047fWk6MzthOjc6e3M6NDoidHlwZSI7czo2OiJjb2x1bW4iO3M6NDoibmFtZSI7czoxMDoic3RhcnRfcGFnZSI7czo1OiJsYWJlbCI7czo0OiLZhdmGIjtzOjg6ImlzSGlkZGVuIjtiOjA7czo5OiJpc1RvZ2dsZWQiO2I6MTtzOjEyOiJpc1RvZ2dsZWFibGUiO2I6MDtzOjI0OiJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiO047fWk6NDthOjc6e3M6NDoidHlwZSI7czo2OiJjb2x1bW4iO3M6NDoibmFtZSI7czo4OiJlbmRfcGFnZSI7czo1OiJsYWJlbCI7czo2OiLYpdmE2YkiO3M6ODoiaXNIaWRkZW4iO2I6MDtzOjk6ImlzVG9nZ2xlZCI7YjoxO3M6MTI6ImlzVG9nZ2xlYWJsZSI7YjowO3M6MjQ6ImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI7Tjt9aTo1O2E6Nzp7czo0OiJ0eXBlIjtzOjY6ImNvbHVtbiI7czo0OiJuYW1lIjtzOjExOiJtZW1iZXJfY29kZSI7czo1OiJsYWJlbCI7czoxMDoi2KfZhNmD2YjYryI7czo4OiJpc0hpZGRlbiI7YjowO3M6OToiaXNUb2dnbGVkIjtiOjE7czoxMjoiaXNUb2dnbGVhYmxlIjtiOjA7czoyNDoiaXNUb2dnbGVkSGlkZGVuQnlEZWZhdWx0IjtOO31pOjY7YTo3OntzOjQ6InR5cGUiO3M6NjoiY29sdW1uIjtzOjQ6Im5hbWUiO3M6MTI6ImlzX2NvbXBsZXRlZCI7czo1OiJsYWJlbCI7czoxMjoi2KfZhNit2KfZhNipIjtzOjg6ImlzSGlkZGVuIjtiOjA7czo5OiJpc1RvZ2dsZWQiO2I6MTtzOjEyOiJpc1RvZ2dsZWFibGUiO2I6MDtzOjI0OiJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiO047fX19fX1zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czo3MzoiaHR0cHM6Ly9ibHVldmlvbGV0LXZpcGVyLTQzOTkzNS5ob3N0aW5nZXJzaXRlLmNvbS9hZG1pbi9zZW5kLW5vdGlmaWNhdGlvbiI7czo1OiJyb3V0ZSI7czozODoiZmlsYW1lbnQuYWRtaW4ucGFnZXMuc2VuZC1ub3RpZmljYXRpb24iO31zOjUyOiJsb2dpbl9hZG1pbl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE7czoxOToicGFzc3dvcmRfaGFzaF9hZG1pbiI7czo2NDoiYzM5M2ZlZmI3OTFjNzgxMTFkZDQwZmY3OWZiODA5NDQ2N2E4NTJkZDFjMTQ4OTY3MmM3YTIyZDcxMTZjZTcxOSI7fQ==',1794339957),
('p2dBDqGXWlkLM1Mxqhmu9WuvsGK0Cxyap5SzM5TB',NULL,'2a02:4780:27:1418:0:22a4:4cd8:1','curl/7.61.1','YTo1OntzOjY6Il90b2tlbiI7czo0MDoiVXpiRWZHWWNZV2xkaXFkcmJScnV2Sm5GV01jdkVoTk9PNnFzYkh5cCI7czo4OiJmaWxhbWVudCI7YToxOntzOjEzOiJub3RpZmljYXRpb25zIjthOjE6e3M6NzoibWFpbGJveCI7czo2NDoiYzA3N2U5ZTlmYWFkZTBjMjdlMDA5YWZiNDc0NzY0YjZmYjc3ODA2Mzk3M2ZmMTE2OTczNzFiNzFkMmIxOGJiMyI7fX1zOjM6InVybCI7YToxOntzOjg6ImludGVuZGVkIjtzOjU1OiJodHRwczovL2JsdWV2aW9sZXQtdmlwZXItNDM5OTM1Lmhvc3RpbmdlcnNpdGUuY29tL2FkbWluIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTU6Imh0dHBzOi8vYmx1ZXZpb2xldC12aXBlci00Mzk5MzUuaG9zdGluZ2Vyc2l0ZS5jb20vYWRtaW4iO3M6NToicm91dGUiO3M6MzA6ImZpbGFtZW50LmFkbWluLnBhZ2VzLmRhc2hib2FyZCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1794324848),
('r5cbaxVej6IC0GK2sAt71HjMS1kBBUJ62zUHFOHa',NULL,'2a02:4780:27:1418:0:22a4:4cd8:1','curl/7.61.1','YTo1OntzOjY6Il90b2tlbiI7czo0MDoiZ3k3WHo2QjZrbkhReFZXajFra0JsYUpDbFhucDNRZlR5TnFTT0tqSiI7czo4OiJmaWxhbWVudCI7YToxOntzOjEzOiJub3RpZmljYXRpb25zIjthOjE6e3M6NzoibWFpbGJveCI7czo2NDoiNTUyMmEyNDYyNmUyOGM3YjA0MWE3MjA0MDIzYTQ1ZThlYTAyOGFlY2VkZGU4ZDcyMmVhZGE3YjgyYzQ4NjZlMyI7fX1zOjM6InVybCI7YToxOntzOjg6ImludGVuZGVkIjtzOjY4OiJodHRwczovL2JsdWV2aW9sZXQtdmlwZXItNDM5OTM1Lmhvc3RpbmdlcnNpdGUuY29tL2FkbWluL2NpcmNsZS10eXBlcyI7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjY4OiJodHRwczovL2JsdWV2aW9sZXQtdmlwZXItNDM5OTM1Lmhvc3RpbmdlcnNpdGUuY29tL2FkbWluL2NpcmNsZS10eXBlcyI7czo1OiJyb3V0ZSI7czo0MzoiZmlsYW1lbnQuYWRtaW4ucmVzb3VyY2VzLmNpcmNsZS10eXBlcy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1794325331),
('RNYUQwXLlhwbrBT2guWqXCWuyI3B7tMNY0HIwBiD',NULL,'2a02:4780:27:1418:0:22a4:4cd8:1','curl/7.61.1','YTo1OntzOjY6Il90b2tlbiI7czo0MDoiYUhJVzFPRG53ZTR2RVRhenl1ME1aYWkwTDFpaUVvVHVBaDRBVXFYNyI7czo4OiJmaWxhbWVudCI7YToxOntzOjEzOiJub3RpZmljYXRpb25zIjthOjE6e3M6NzoibWFpbGJveCI7czo2NDoiY2VhZWRkYWQ2OTQwNTYyN2FhOTE0ZjQ1Y2VlYjk4ODkyMzRhNzMwOGVhNjFjMDI3MGZkMzFhMmMxYWI2MzY1NyI7fX1zOjM6InVybCI7YToxOntzOjg6ImludGVuZGVkIjtzOjczOiJodHRwczovL2JsdWV2aW9sZXQtdmlwZXItNDM5OTM1Lmhvc3RpbmdlcnNpdGUuY29tL2FkbWluL2NpcmNsZS1hdWRpdC1sb2dzIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NzM6Imh0dHBzOi8vYmx1ZXZpb2xldC12aXBlci00Mzk5MzUuaG9zdGluZ2Vyc2l0ZS5jb20vYWRtaW4vY2lyY2xlLWF1ZGl0LWxvZ3MiO3M6NToicm91dGUiO3M6NDg6ImZpbGFtZW50LmFkbWluLnJlc291cmNlcy5jaXJjbGUtYXVkaXQtbG9ncy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1794325331),
('rpWJaswHP1KD1sU8JQMy3H7wHk04C1MPxWHsTshe',NULL,'2a02:4780:27:1418:0:22a4:4cd8:1','curl/7.61.1','YTo1OntzOjY6Il90b2tlbiI7czo0MDoiWWthZk5VcWNHV3huMDc1cjBSU1Zmc1dQVmxmMmRNZmtVZFN6eHc2byI7czo4OiJmaWxhbWVudCI7YToxOntzOjEzOiJub3RpZmljYXRpb25zIjthOjE6e3M6NzoibWFpbGJveCI7czo2NDoiNjlhMTRkMDk2MmJkYjFmYTdiOTIwZmZkMDgzZGJhOGYzMGM3MDNiMjAwOTgzNjYwNmNiNTZhMDM0MGQyODI1NyI7fX1zOjM6InVybCI7YToxOntzOjg6ImludGVuZGVkIjtzOjc0OiJodHRwczovL2JsdWV2aW9sZXQtdmlwZXItNDM5OTM1Lmhvc3RpbmdlcnNpdGUuY29tL2FkbWluL2NpcmNsZS1pbnZpdGF0aW9ucyI7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjc0OiJodHRwczovL2JsdWV2aW9sZXQtdmlwZXItNDM5OTM1Lmhvc3RpbmdlcnNpdGUuY29tL2FkbWluL2NpcmNsZS1pbnZpdGF0aW9ucyI7czo1OiJyb3V0ZSI7czo0OToiZmlsYW1lbnQuYWRtaW4ucmVzb3VyY2VzLmNpcmNsZS1pbnZpdGF0aW9ucy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1794325331),
('RZMQzN7WJpyq3i6NNHUfesQmEE3fQjJdNUWtA3Gl',NULL,'2a02:4780:27:1418:0:22a4:4cd8:1','curl/7.61.1','YTo1OntzOjY6Il90b2tlbiI7czo0MDoicmVUb3d0b1JYVEdiY1NJUjd0RFg4b3loenJndEtNaklLWk1FcWFydCI7czo4OiJmaWxhbWVudCI7YToxOntzOjEzOiJub3RpZmljYXRpb25zIjthOjE6e3M6NzoibWFpbGJveCI7czo2NDoiMTI1NzkzN2I2ODI3YTA4ZjE4ZTMwMTRjN2Y2NjZlNzUyNzliZTIwY2I3YzhiZjVkMmJiZDY3NDE3ZjI0NjY5OCI7fX1zOjM6InVybCI7YToxOntzOjg6ImludGVuZGVkIjtzOjczOiJodHRwczovL2JsdWV2aW9sZXQtdmlwZXItNDM5OTM1Lmhvc3RpbmdlcnNpdGUuY29tL2FkbWluL25vdGlmaWNhdGlvbi1sb2dzIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NzM6Imh0dHBzOi8vYmx1ZXZpb2xldC12aXBlci00Mzk5MzUuaG9zdGluZ2Vyc2l0ZS5jb20vYWRtaW4vbm90aWZpY2F0aW9uLWxvZ3MiO3M6NToicm91dGUiO3M6NDg6ImZpbGFtZW50LmFkbWluLnJlc291cmNlcy5ub3RpZmljYXRpb24tbG9ncy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1794334759),
('U3B0XQq69vUKiyr0sJc9tcJ0qTSkwebZ1Z9WPgfW',NULL,'134.35.200.100','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','YTo1OntzOjY6Il90b2tlbiI7czo0MDoiVWd4SlNiU3FuaFJUajZmbUJoYWNZZEY1aGRtQnBwUG5YakhkVUxuUCI7czo4OiJmaWxhbWVudCI7YToxOntzOjEzOiJub3RpZmljYXRpb25zIjthOjE6e3M6NzoibWFpbGJveCI7czo2NDoiNTI3NGIzZTg0MmIxODdmOTAzODVkMGMzMzgyZjhlODllM2I4NThkMjk2MTFiOWZiNDQ5NjA4MTFhNjQ0ZDM3ZiI7fX1zOjM6InVybCI7YToxOntzOjg6ImludGVuZGVkIjtzOjU1OiJodHRwczovL2JsdWV2aW9sZXQtdmlwZXItNDM5OTM1Lmhvc3RpbmdlcnNpdGUuY29tL2FkbWluIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjE6Imh0dHBzOi8vYmx1ZXZpb2xldC12aXBlci00Mzk5MzUuaG9zdGluZ2Vyc2l0ZS5jb20vYWRtaW4vbG9naW4iO3M6NToicm91dGUiO3M6MjU6ImZpbGFtZW50LmFkbWluLmF1dGgubG9naW4iO319',1794324955),
('VrMZL0cvDDK8xocF4cCnkO8w5LvDfLrPLH64JeZu',NULL,'2a02:4780:27:1418:0:22a4:4cd8:1','curl/7.61.1','YTo1OntzOjY6Il90b2tlbiI7czo0MDoiSmR0ajlRZ2NDeUVJUmxpc3lRcGFVNXhvRERXcWFzY1dtN2lLZDFLQiI7czo4OiJmaWxhbWVudCI7YToxOntzOjEzOiJub3RpZmljYXRpb25zIjthOjE6e3M6NzoibWFpbGJveCI7czo2NDoiYTYwZmJlN2U2MTQ1MzFjYjFhZmQyOTI5MzdkNDE4Yjg3ZjM5ZGJhYTI3MzUxMWMxNzQ5NWFmYzhiNWMwMjU5NiI7fX1zOjM6InVybCI7YToxOntzOjg6ImludGVuZGVkIjtzOjczOiJodHRwczovL2JsdWV2aW9sZXQtdmlwZXItNDM5OTM1Lmhvc3RpbmdlcnNpdGUuY29tL2FkbWluL3NlbmQtbm90aWZpY2F0aW9uIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NzM6Imh0dHBzOi8vYmx1ZXZpb2xldC12aXBlci00Mzk5MzUuaG9zdGluZ2Vyc2l0ZS5jb20vYWRtaW4vc2VuZC1ub3RpZmljYXRpb24iO3M6NToicm91dGUiO3M6Mzg6ImZpbGFtZW50LmFkbWluLnBhZ2VzLnNlbmQtbm90aWZpY2F0aW9uIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1794334567),
('vYhNoUWoLUegggiTV6Oxq7c1pfdEsY6LOozE1Ine',NULL,'2a02:4780:27:1418:0:22a4:4cd8:1','curl/7.61.1','YTo1OntzOjY6Il90b2tlbiI7czo0MDoieUdrV2lURnJIWm1pVDc5a2ExcU1rVHlEQVFOYnZOZDBNc0xROXpGTCI7czo4OiJmaWxhbWVudCI7YToxOntzOjEzOiJub3RpZmljYXRpb25zIjthOjE6e3M6NzoibWFpbGJveCI7czo2NDoiNWQ5OTk3NTI0MTI3NzA2NjA4ZjEwZGIwYjQ0ZTBjOTM0ZWEwYzk4NzNlNjU2ZDViYjcwMzZjY2RlNTc1N2M0NiI7fX1zOjM6InVybCI7YToxOntzOjg6ImludGVuZGVkIjtzOjU1OiJodHRwczovL2JsdWV2aW9sZXQtdmlwZXItNDM5OTM1Lmhvc3RpbmdlcnNpdGUuY29tL2FkbWluIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTU6Imh0dHBzOi8vYmx1ZXZpb2xldC12aXBlci00Mzk5MzUuaG9zdGluZ2Vyc2l0ZS5jb20vYWRtaW4iO3M6NToicm91dGUiO3M6MzA6ImZpbGFtZW50LmFkbWluLnBhZ2VzLmRhc2hib2FyZCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1794324811),
('XccqTwnoR6F8Nw7YiVy3zHRcflb4erPBkAtIVkYS',NULL,'142.250.32.164','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36 (compatible; Google-Read-Aloud; +https://support.google.com/webmasters/answer/1061943)','YTo1OntzOjY6Il90b2tlbiI7czo0MDoicjU4UnR1ZkZUOVVqcDJadVl6RmZDaHlESUdNcnlqM2Q5emJXU3hZNCI7czo4OiJmaWxhbWVudCI7YToxOntzOjEzOiJub3RpZmljYXRpb25zIjthOjE6e3M6NzoibWFpbGJveCI7czo2NDoiNWQ0M2YyZTliNDI0M2Y0ZmY5NzRjNDliOTZhYWEwMTJlZWIyYTNhNjgwNWZlN2VkMTJjZWY0NmNkM2NkNTY4ZiI7fX1zOjM6InVybCI7YToxOntzOjg6ImludGVuZGVkIjtzOjczOiJodHRwczovL2JsdWV2aW9sZXQtdmlwZXItNDM5OTM1Lmhvc3RpbmdlcnNpdGUuY29tL2FkbWluL3NlbmQtbm90aWZpY2F0aW9uIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NzM6Imh0dHBzOi8vYmx1ZXZpb2xldC12aXBlci00Mzk5MzUuaG9zdGluZ2Vyc2l0ZS5jb20vYWRtaW4vc2VuZC1ub3RpZmljYXRpb24iO3M6NToicm91dGUiO3M6Mzg6ImZpbGFtZW50LmFkbWluLnBhZ2VzLnNlbmQtbm90aWZpY2F0aW9uIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1794335818),
('xtfzn8fhQvWU5jG1E9HeGVlMCqz32Q1xcgPG78rM',NULL,'142.250.32.162','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36 (compatible; Google-Read-Aloud; +https://support.google.com/webmasters/answer/1061943)','YTo0OntzOjY6Il90b2tlbiI7czo0MDoia25DSFpqSkdkZlUydk1XdkRUTVVsa2daZ0lDWUpaZFFtcGZCQXhNRSI7czo4OiJmaWxhbWVudCI7YToxOntzOjEzOiJub3RpZmljYXRpb25zIjthOjE6e3M6NzoibWFpbGJveCI7czo2NDoiMzJkMWZkNzU2OWQzMzQ1ZGViYTZjNTRiMTdkZjU5OWMwZDQ0NzVhNDQwYWQwM2Y0NmVkZjE2MmI4ZjMwZDRiMyI7fX1zOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czo2MToiaHR0cHM6Ly9ibHVldmlvbGV0LXZpcGVyLTQzOTkzNS5ob3N0aW5nZXJzaXRlLmNvbS9hZG1pbi9sb2dpbiI7czo1OiJyb3V0ZSI7czoyNToiZmlsYW1lbnQuYWRtaW4uYXV0aC5sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1794335819),
('Z5kwaaNj7lYTNvAs6Jw4qJC7vxGGN6rLC6hSxCYP',NULL,'2a02:4780:27:1418:0:22a4:4cd8:1','curl/7.61.1','YTo1OntzOjY6Il90b2tlbiI7czo0MDoiSkFwc21xbjZXMDd4SW9KajRRUGpVV3ZQQWhiSEl0blRRTW1FVGRHYSI7czo4OiJmaWxhbWVudCI7YToxOntzOjEzOiJub3RpZmljYXRpb25zIjthOjE6e3M6NzoibWFpbGJveCI7czo2NDoiZDM4MTlmMTRhNjhhMDc1ODZhMTc1MmE1NjYwY2MzYmQ4OTA1MzA4OGZiYjRjOGE4ZmFiMTU2MGU1ZDM1NGExYSI7fX1zOjM6InVybCI7YToxOntzOjg6ImludGVuZGVkIjtzOjU1OiJodHRwczovL2JsdWV2aW9sZXQtdmlwZXItNDM5OTM1Lmhvc3RpbmdlcnNpdGUuY29tL2FkbWluIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTU6Imh0dHBzOi8vYmx1ZXZpb2xldC12aXBlci00Mzk5MzUuaG9zdGluZ2Vyc2l0ZS5jb20vYWRtaW4iO3M6NToicm91dGUiO3M6MzA6ImZpbGFtZW50LmFkbWluLnBhZ2VzLmRhc2hib2FyZCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1794324088);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `settings`
--

DROP TABLE IF EXISTS `settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `settings` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(100) NOT NULL,
  `value` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `settings_key_unique` (`key`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `settings` WRITE;
/*!40000 ALTER TABLE `settings` DISABLE KEYS */;
INSERT INTO `settings` VALUES
(1,'push_notifications_enabled','1','2026-11-10 18:08:09','2026-11-10 18:19:00'),
(2,'push_task_alerts_enabled','1','2026-11-10 18:08:09','2026-11-10 18:08:09'),
(3,'push_whisper_alerts_enabled','1','2026-11-10 18:08:09','2026-11-10 18:08:09'),
(4,'push_circle_alerts_enabled','1','2026-11-10 18:08:09','2026-11-10 18:08:09'),
(5,'push_announcement_alerts_enabled','1','2026-11-10 18:19:00','2026-11-10 18:19:00'),
(6,'push_welcome_alerts_enabled','1','2026-11-10 18:19:00','2026-11-10 18:19:00'),
(7,'push_platform_android_enabled','1','2026-11-10 18:19:00','2026-11-10 18:19:00'),
(8,'push_platform_ios_enabled','1','2026-11-10 18:19:00','2026-11-10 18:19:00');
/*!40000 ALTER TABLE `settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `user_referrals`
--

DROP TABLE IF EXISTS `user_referrals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_referrals` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `referrer_user_id` int(11) NOT NULL,
  `referred_user_id` int(11) NOT NULL,
  `referral_code` varchar(20) NOT NULL,
  `reward_points` int(11) DEFAULT 100,
  `status` varchar(20) DEFAULT 'completed',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_referred_user` (`referred_user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_referrals`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `user_referrals` WRITE;
/*!40000 ALTER TABLE `user_referrals` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_referrals` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES
(1,'محمد أحمد','mohammed@example.com',NULL,'$2y$10$pG00cqM6MB1xBm6PXwvpUesgeG0AxeCcWzPXbsVY9mgpqlDOrEx2y',NULL,'2026-11-05 04:57:12','2026-11-05 04:57:12');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `waqf_stats`
--

DROP TABLE IF EXISTS `waqf_stats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `waqf_stats` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` varchar(50) DEFAULT 'user_1',
  `ayahs_read` int(11) DEFAULT 0,
  `khatmahs_completed` int(11) DEFAULT 0,
  `tasbih_count` int(11) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `waqf_stats`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `waqf_stats` WRITE;
/*!40000 ALTER TABLE `waqf_stats` DISABLE KEYS */;
INSERT INTO `waqf_stats` VALUES
(1,'user_1',121,3,502);
/*!40000 ALTER TABLE `waqf_stats` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-11-11 20:16:23
