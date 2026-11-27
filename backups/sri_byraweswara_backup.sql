-- MySQL dump 10.13  Distrib 8.4.0, for macos13.2 (arm64)
--
-- Host: 127.0.0.1    Database: Sri_byraweswara_db
-- ------------------------------------------------------
-- Server version	26.10.0

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '8a04bb8a-df7b-11f1-810f-2996768d613f:1-49';

--
-- Table structure for table `admins`
--

DROP TABLE IF EXISTS `admins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admins` (
  `admin_id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(150) DEFAULT NULL,
  `mobile_number` varchar(15) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`admin_id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `mobile_number` (`mobile_number`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admins`
--

LOCK TABLES `admins` WRITE;
/*!40000 ALTER TABLE `admins` DISABLE KEYS */;
INSERT INTO `admins` VALUES (1,'Sivareddy','reddysivareddy269@gmail.com','8008108755','$2b$12$ryIAMSuwCSjZUpE.Z5sGY.jPUC6i0UX58Vq5rd/e96siSRAJvWXUS',1,'2026-11-14 13:47:56','2026-11-14 13:47:56');
/*!40000 ALTER TABLE `admins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `app_settings`
--

DROP TABLE IF EXISTS `app_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `app_settings` (
  `setting_id` tinyint NOT NULL DEFAULT '1',
  `settings_json` json NOT NULL,
  `updated_by` int DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`setting_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_settings`
--

LOCK TABLES `app_settings` WRITE;
/*!40000 ALTER TABLE `app_settings` DISABLE KEYS */;
INSERT INTO `app_settings` VALUES (1,'{\"invoice\": {\"footer\": \"Thank you for your business!\", \"prefix\": \"SBT\", \"showLogo\": true, \"nextNumber\": \"1001\", \"showFarmerPhone\": true, \"showBusinessAddress\": true}, \"business\": {\"gst\": \"37CWRPS0480F1Z2\", \"city\": \"B.Kothakota\", \"name\": \"Sri Byraweswara Traders\", \"email\": \"reddysivareddy269@gmail.com\", \"owner\": \"Sivareddy\", \"phone\": \"8008108755\", \"state\": \"Andhra Pradesh\", \"address\": \"Sri Dwarakanatha Complex\", \"pincode\": \"517370\"}, \"security\": {\"confirmDelete\": true, \"sessionTimeout\": \"30\", \"requireConfirmation\": true}, \"preferences\": {\"currency\": \"INR\", \"language\": \"English\", \"dateFormat\": \"DD/MM/YYYY\", \"notifications\": true, \"lowStockAlerts\": true}}',1,'2026-11-16 14:26:08');
/*!40000 ALTER TABLE `app_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `audit_logs`
--

DROP TABLE IF EXISTS `audit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `audit_logs` (
  `audit_id` bigint NOT NULL AUTO_INCREMENT,
  `admin_id` int DEFAULT NULL,
  `action_type` varchar(100) NOT NULL,
  `entity_type` varchar(100) NOT NULL,
  `entity_id` int DEFAULT NULL,
  `old_values` json DEFAULT NULL,
  `new_values` json DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `description` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`audit_id`),
  KEY `fk_audit_admin` (`admin_id`),
  CONSTRAINT `fk_audit_admin` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`admin_id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audit_logs`
--

LOCK TABLES `audit_logs` WRITE;
/*!40000 ALTER TABLE `audit_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `audit_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `business_settings`
--

DROP TABLE IF EXISTS `business_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `business_settings` (
  `setting_id` int NOT NULL AUTO_INCREMENT,
  `business_name` varchar(200) NOT NULL,
  `owner_name` varchar(150) DEFAULT NULL,
  `mobile_number` varchar(15) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `address` text,
  `gst_number` varchar(20) DEFAULT NULL,
  `state` varchar(100) DEFAULT NULL,
  `invoice_prefix` varchar(20) DEFAULT 'SBT',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`setting_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `business_settings`
--

LOCK TABLES `business_settings` WRITE;
/*!40000 ALTER TABLE `business_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `business_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `farmers`
--

DROP TABLE IF EXISTS `farmers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `farmers` (
  `farmer_id` int NOT NULL AUTO_INCREMENT,
  `farmer_name` varchar(150) NOT NULL,
  `mobile_number` varchar(15) NOT NULL,
  `village` varchar(100) DEFAULT NULL,
  `address` text,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`farmer_id`),
  UNIQUE KEY `mobile_number` (`mobile_number`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `farmers`
--

LOCK TABLES `farmers` WRITE;
/*!40000 ALTER TABLE `farmers` DISABLE KEYS */;
INSERT INTO `farmers` VALUES (1,'Mounish','9347683581','B.Kothakota',NULL,1,'2026-11-15 15:46:53','2026-11-15 15:46:53');
/*!40000 ALTER TABLE `farmers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fertilizers`
--

DROP TABLE IF EXISTS `fertilizers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fertilizers` (
  `fertilizer_id` int NOT NULL AUTO_INCREMENT,
  `fertilizer_name` varchar(150) NOT NULL,
  `brand_name` varchar(100) NOT NULL,
  `fertilizer_type` varchar(100) DEFAULT NULL,
  `bag_size_kg` decimal(10,2) NOT NULL,
  `purchase_price` decimal(10,2) NOT NULL,
  `selling_price` decimal(10,2) NOT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`fertilizer_id`),
  UNIQUE KEY `unique_fertilizer` (`fertilizer_name`,`brand_name`,`bag_size_kg`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fertilizers`
--

LOCK TABLES `fertilizers` WRITE;
/*!40000 ALTER TABLE `fertilizers` DISABLE KEYS */;
INSERT INTO `fertilizers` VALUES (1,'Urea','Generic','Nitrogen',45.00,250.00,285.00,1,'2026-11-14 14:14:49','2026-11-14 14:16:39'),(2,'24:24:0','Mahadhan','Complex',50.00,2500.00,2600.00,1,'2026-11-15 14:28:05','2026-11-15 14:28:05'),(3,'10:26:26','Mahadhan','Complex',50.00,2400.00,2500.00,1,'2026-11-15 14:52:14','2026-11-15 14:52:14');
/*!40000 ALTER TABLE `fertilizers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventory`
--

DROP TABLE IF EXISTS `inventory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventory` (
  `inventory_id` int NOT NULL AUTO_INCREMENT,
  `fertilizer_id` int NOT NULL,
  `available_quantity` int NOT NULL DEFAULT '0',
  `reorder_level` int DEFAULT '10',
  `last_updated` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`inventory_id`),
  UNIQUE KEY `fertilizer_id` (`fertilizer_id`),
  CONSTRAINT `fk_inventory_fertilizer` FOREIGN KEY (`fertilizer_id`) REFERENCES `fertilizers` (`fertilizer_id`),
  CONSTRAINT `chk_available_quantity` CHECK ((`available_quantity` >= 0)),
  CONSTRAINT `chk_reorder_level` CHECK ((`reorder_level` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventory`
--

LOCK TABLES `inventory` WRITE;
/*!40000 ALTER TABLE `inventory` DISABLE KEYS */;
INSERT INTO `inventory` VALUES (1,1,1226,10,'2026-11-15 15:04:41'),(2,2,95,10,'2026-11-15 16:26:17'),(3,3,194,10,'2026-11-15 15:48:38');
/*!40000 ALTER TABLE `inventory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invoice_access_tokens`
--

DROP TABLE IF EXISTS `invoice_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `invoice_access_tokens` (
  `access_token_id` bigint NOT NULL AUTO_INCREMENT,
  `invoice_id` int NOT NULL,
  `token_hash` char(64) NOT NULL,
  `token_status` enum('ACTIVE','REVOKED') NOT NULL DEFAULT 'ACTIVE',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `revoked_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`access_token_id`),
  UNIQUE KEY `token_hash` (`token_hash`),
  KEY `idx_invoice_access_tokens_invoice` (`invoice_id`),
  KEY `idx_invoice_access_tokens_status` (`token_status`),
  CONSTRAINT `fk_access_token_invoice` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`invoice_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invoice_access_tokens`
--

LOCK TABLES `invoice_access_tokens` WRITE;
/*!40000 ALTER TABLE `invoice_access_tokens` DISABLE KEYS */;
INSERT INTO `invoice_access_tokens` VALUES (1,1,'6406d934c4b2f5fdf21de4e0f83e9242121a012046b74af7f66e3cf614c54bdd','REVOKED','2026-11-16 03:05:14','2026-11-16 03:11:57'),(2,2,'d8ada1e2e2c9287d187c526c3cec90a4a924b54e5e9cf90a1db2f474748aab7c','ACTIVE','2026-11-16 03:16:49',NULL);
/*!40000 ALTER TABLE `invoice_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invoices`
--

DROP TABLE IF EXISTS `invoices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `invoices` (
  `invoice_id` int NOT NULL AUTO_INCREMENT,
  `sale_id` int NOT NULL,
  `invoice_number` varchar(50) NOT NULL,
  `token_hash` char(64) NOT NULL,
  `pdf_storage_path` varchar(500) DEFAULT NULL,
  `invoice_status` enum('ACTIVE','REVOKED') DEFAULT 'ACTIVE',
  `generated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `revoked_at` timestamp NULL DEFAULT NULL,
  `revoked_by` int DEFAULT NULL,
  PRIMARY KEY (`invoice_id`),
  UNIQUE KEY `sale_id` (`sale_id`),
  UNIQUE KEY `invoice_number` (`invoice_number`),
  UNIQUE KEY `token_hash` (`token_hash`),
  KEY `fk_invoice_admin` (`revoked_by`),
  CONSTRAINT `fk_invoice_admin` FOREIGN KEY (`revoked_by`) REFERENCES `admins` (`admin_id`),
  CONSTRAINT `fk_invoice_sale` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`sale_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invoices`
--

LOCK TABLES `invoices` WRITE;
/*!40000 ALTER TABLE `invoices` DISABLE KEYS */;
INSERT INTO `invoices` VALUES (1,3,'SBT-1794759977881','6406d934c4b2f5fdf21de4e0f83e9242121a012046b74af7f66e3cf614c54bdd','uploads/invoices/SBT-1794759977881.pdf','REVOKED','2026-11-16 03:05:14','2026-11-16 03:11:57',1),(2,2,'SBT-1794759017031','d8ada1e2e2c9287d187c526c3cec90a4a924b54e5e9cf90a1db2f474748aab7c','uploads/invoices/SBT-1794759017031.pdf','ACTIVE','2026-11-16 03:16:49',NULL,NULL);
/*!40000 ALTER TABLE `invoices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `payment_id` int NOT NULL AUTO_INCREMENT,
  `sale_id` int NOT NULL,
  `admin_id` int NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `payment_method` enum('CASH','UPI','BANK_TRANSFER','CARD','OTHER') NOT NULL,
  `payment_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `transaction_reference` varchar(150) DEFAULT NULL,
  `notes` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`payment_id`),
  KEY `fk_payment_sale` (`sale_id`),
  KEY `fk_payment_admin` (`admin_id`),
  CONSTRAINT `fk_payment_admin` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`admin_id`),
  CONSTRAINT `fk_payment_sale` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`sale_id`),
  CONSTRAINT `chk_payment_amount` CHECK ((`amount` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (1,1,1,25000.00,'CASH','2026-11-15 21:18:38',NULL,NULL,'2026-11-15 15:48:38'),(2,2,1,20000.00,'CASH','2026-11-15 21:40:17',NULL,NULL,'2026-11-15 16:10:17'),(3,2,1,8600.00,'CASH','2026-11-15 21:47:36',NULL,NULL,'2026-11-15 16:17:36'),(4,3,1,25000.00,'CASH','2026-11-15 21:56:17',NULL,NULL,'2026-11-15 16:26:17');
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sale_items`
--

DROP TABLE IF EXISTS `sale_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sale_items` (
  `sale_item_id` int NOT NULL AUTO_INCREMENT,
  `sale_id` int NOT NULL,
  `fertilizer_id` int NOT NULL,
  `quantity` int NOT NULL,
  `selling_price` decimal(10,2) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`sale_item_id`),
  KEY `fk_sale_item_sale` (`sale_id`),
  KEY `fk_sale_item_fertilizer` (`fertilizer_id`),
  CONSTRAINT `fk_sale_item_fertilizer` FOREIGN KEY (`fertilizer_id`) REFERENCES `fertilizers` (`fertilizer_id`),
  CONSTRAINT `fk_sale_item_sale` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`sale_id`),
  CONSTRAINT `chk_sale_price` CHECK ((`selling_price` >= 0)),
  CONSTRAINT `chk_sale_quantity` CHECK ((`quantity` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sale_items`
--

LOCK TABLES `sale_items` WRITE;
/*!40000 ALTER TABLE `sale_items` DISABLE KEYS */;
INSERT INTO `sale_items` VALUES (1,1,3,10,2500.00,25000.00,'2026-11-15 15:48:38'),(2,2,2,11,2600.00,28600.00,'2026-11-15 16:10:17'),(3,3,2,14,2600.00,36400.00,'2026-11-15 16:26:17');
/*!40000 ALTER TABLE `sale_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales`
--

DROP TABLE IF EXISTS `sales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales` (
  `sale_id` int NOT NULL AUTO_INCREMENT,
  `invoice_number` varchar(50) NOT NULL,
  `farmer_id` int NOT NULL,
  `admin_id` int NOT NULL,
  `sale_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `subtotal` decimal(12,2) NOT NULL,
  `discount` decimal(12,2) DEFAULT '0.00',
  `tax_amount` decimal(12,2) DEFAULT '0.00',
  `total_amount` decimal(12,2) NOT NULL,
  `sale_status` enum('COMPLETED','CANCELLED') DEFAULT 'COMPLETED',
  `notes` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`sale_id`),
  UNIQUE KEY `invoice_number` (`invoice_number`),
  KEY `fk_sale_farmer` (`farmer_id`),
  KEY `fk_sale_admin` (`admin_id`),
  CONSTRAINT `fk_sale_admin` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`admin_id`),
  CONSTRAINT `fk_sale_farmer` FOREIGN KEY (`farmer_id`) REFERENCES `farmers` (`farmer_id`),
  CONSTRAINT `chk_sale_discount` CHECK ((`discount` >= 0)),
  CONSTRAINT `chk_sale_subtotal` CHECK ((`subtotal` >= 0)),
  CONSTRAINT `chk_sale_total` CHECK ((`total_amount` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales`
--

LOCK TABLES `sales` WRITE;
/*!40000 ALTER TABLE `sales` DISABLE KEYS */;
INSERT INTO `sales` VALUES (1,'SBT-1794757718937',1,1,'2026-11-15 21:18:38',25000.00,0.00,0.00,25000.00,'COMPLETED',NULL,'2026-11-15 15:48:38','2026-11-15 15:48:38'),(2,'SBT-1794759017031',1,1,'2026-11-15 21:40:17',28600.00,0.00,0.00,28600.00,'COMPLETED',NULL,'2026-11-15 16:10:17','2026-11-15 16:10:17'),(3,'SBT-1794759977881',1,1,'2026-11-15 21:56:17',36400.00,0.00,0.00,36400.00,'COMPLETED',NULL,'2026-11-15 16:26:17','2026-11-15 16:26:17');
/*!40000 ALTER TABLE `sales` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sms_logs`
--

DROP TABLE IF EXISTS `sms_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sms_logs` (
  `sms_id` int NOT NULL AUTO_INCREMENT,
  `invoice_id` int NOT NULL,
  `farmer_mobile` varchar(15) NOT NULL,
  `message_content` text NOT NULL,
  `provider_message_id` varchar(150) DEFAULT NULL,
  `delivery_status` enum('PENDING','SENT','DELIVERED','FAILED') DEFAULT 'PENDING',
  `attempt_count` int DEFAULT '0',
  `error_message` text,
  `sent_at` datetime DEFAULT NULL,
  `delivered_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`sms_id`),
  KEY `fk_sms_invoice` (`invoice_id`),
  CONSTRAINT `fk_sms_invoice` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`invoice_id`),
  CONSTRAINT `chk_sms_attempts` CHECK ((`attempt_count` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sms_logs`
--

LOCK TABLES `sms_logs` WRITE;
/*!40000 ALTER TABLE `sms_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `sms_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock_movements`
--

DROP TABLE IF EXISTS `stock_movements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stock_movements` (
  `movement_id` int NOT NULL AUTO_INCREMENT,
  `fertilizer_id` int NOT NULL,
  `movement_type` enum('PURCHASE','SALE','RETURN','DAMAGE','ADJUSTMENT') NOT NULL,
  `reference_id` int DEFAULT NULL,
  `quantity` int NOT NULL,
  `previous_quantity` int NOT NULL,
  `new_quantity` int NOT NULL,
  `notes` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`movement_id`),
  KEY `fk_movement_fertilizer` (`fertilizer_id`),
  CONSTRAINT `fk_movement_fertilizer` FOREIGN KEY (`fertilizer_id`) REFERENCES `fertilizers` (`fertilizer_id`),
  CONSTRAINT `chk_movement_quantity` CHECK ((`quantity` > 0)),
  CONSTRAINT `chk_new_quantity` CHECK ((`new_quantity` >= 0)),
  CONSTRAINT `chk_previous_quantity` CHECK ((`previous_quantity` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock_movements`
--

LOCK TABLES `stock_movements` WRITE;
/*!40000 ALTER TABLE `stock_movements` DISABLE KEYS */;
INSERT INTO `stock_movements` VALUES (1,1,'PURCHASE',1,50,20,70,'Stock purchase #1','2026-11-14 14:28:22'),(2,3,'ADJUSTMENT',NULL,4,100,104,'Purchased By Farmer','2026-11-15 15:02:59'),(3,3,'ADJUSTMENT',NULL,20,104,84,'Purchase','2026-11-15 15:03:33'),(4,1,'ADJUSTMENT',NULL,30,70,40,'Sale','2026-11-15 15:03:51'),(5,1,'ADJUSTMENT',NULL,586,40,626,'Purchase','2026-11-15 15:04:07'),(6,1,'ADJUSTMENT',NULL,600,626,1226,'Purchase','2026-11-15 15:04:41'),(7,3,'PURCHASE',2,120,84,204,'Purchase #2 | Invoice 37262001115990','2026-11-15 15:30:07'),(8,3,'SALE',1,10,204,194,'Sale invoice SBT-1794757718937','2026-11-15 15:48:38'),(9,2,'SALE',2,11,120,109,'Sale invoice SBT-1794759017031','2026-11-15 16:10:17'),(10,2,'SALE',3,14,109,95,'Sale invoice SBT-1794759977881','2026-11-15 16:26:17');
/*!40000 ALTER TABLE `stock_movements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock_purchase_items`
--

DROP TABLE IF EXISTS `stock_purchase_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stock_purchase_items` (
  `purchase_item_id` int NOT NULL AUTO_INCREMENT,
  `purchase_id` int NOT NULL,
  `fertilizer_id` int NOT NULL,
  `quantity` int NOT NULL,
  `purchase_price` decimal(10,2) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`purchase_item_id`),
  KEY `fk_purchase_item_purchase` (`purchase_id`),
  KEY `fk_purchase_item_fertilizer` (`fertilizer_id`),
  CONSTRAINT `fk_purchase_item_fertilizer` FOREIGN KEY (`fertilizer_id`) REFERENCES `fertilizers` (`fertilizer_id`),
  CONSTRAINT `fk_purchase_item_purchase` FOREIGN KEY (`purchase_id`) REFERENCES `stock_purchases` (`purchase_id`),
  CONSTRAINT `chk_purchase_price` CHECK ((`purchase_price` >= 0)),
  CONSTRAINT `chk_purchase_quantity` CHECK ((`quantity` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock_purchase_items`
--

LOCK TABLES `stock_purchase_items` WRITE;
/*!40000 ALTER TABLE `stock_purchase_items` DISABLE KEYS */;
INSERT INTO `stock_purchase_items` VALUES (1,1,1,50,250.00,12500.00,'2026-11-14 14:28:22'),(2,2,3,120,2400.00,288000.00,'2026-11-15 15:30:07');
/*!40000 ALTER TABLE `stock_purchase_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock_purchases`
--

DROP TABLE IF EXISTS `stock_purchases`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stock_purchases` (
  `purchase_id` int NOT NULL AUTO_INCREMENT,
  `supplier_id` int NOT NULL,
  `supplier_invoice_number` varchar(100) DEFAULT NULL,
  `purchase_date` date NOT NULL,
  `total_amount` decimal(12,2) DEFAULT '0.00',
  `notes` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`purchase_id`),
  KEY `fk_stock_purchase_supplier` (`supplier_id`),
  CONSTRAINT `fk_stock_purchase_supplier` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock_purchases`
--

LOCK TABLES `stock_purchases` WRITE;
/*!40000 ALTER TABLE `stock_purchases` DISABLE KEYS */;
INSERT INTO `stock_purchases` VALUES (1,1,NULL,'2026-11-14',12500.00,'Initial stock purchase','2026-11-14 14:28:22'),(2,2,'37262001115990','2026-11-15',288000.00,'Purchase','2026-11-15 15:30:07');
/*!40000 ALTER TABLE `stock_purchases` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `suppliers`
--

DROP TABLE IF EXISTS `suppliers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `suppliers` (
  `supplier_id` int NOT NULL AUTO_INCREMENT,
  `supplier_name` varchar(150) NOT NULL,
  `company_name` varchar(150) DEFAULT NULL,
  `contact_person` varchar(100) DEFAULT NULL,
  `mobile_number` varchar(15) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `address` text,
  `gst_number` varchar(20) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`supplier_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `suppliers`
--

LOCK TABLES `suppliers` WRITE;
/*!40000 ALTER TABLE `suppliers` DISABLE KEYS */;
INSERT INTO `suppliers` VALUES (1,'ABC Fertilizer Distributors','ABC Agro Products','Ramesh','9876543210','abc@example.com','Madanapalle, Andhra Pradesh',NULL,1,'2026-11-14 14:26:13','2026-11-14 14:26:13'),(2,'Coromandel International Limited','Coromandel International Limited','MounishReddy','9347683581','mounishreddysapparam@gmail.com','Madanapalle',NULL,1,'2026-11-15 14:58:42','2026-11-15 14:58:42');
/*!40000 ALTER TABLE `suppliers` ENABLE KEYS */;
UNLOCK TABLES;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-16 21:37:38
