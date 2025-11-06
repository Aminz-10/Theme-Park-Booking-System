CREATE DATABASE  IF NOT EXISTS `escape` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `escape`;
-- MySQL dump 10.13  Distrib 8.0.36, for Win64 (x86_64)
--
-- Host: localhost    Database: escape
-- ------------------------------------------------------
-- Server version	8.0.37

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `admin`
--

DROP TABLE IF EXISTS `admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin` (
  `id` int NOT NULL AUTO_INCREMENT,
  `email` varchar(250) NOT NULL,
  `password` varchar(150) NOT NULL,
  `profile_image` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin`
--

LOCK TABLES `admin` WRITE;
/*!40000 ALTER TABLE `admin` DISABLE KEYS */;
INSERT INTO `admin` VALUES (1,'amin@gmail.com','1234','1720453807038_shin1.jpeg');
/*!40000 ALTER TABLE `admin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bookingdetails`
--

DROP TABLE IF EXISTS `bookingdetails`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bookingdetails` (
  `booking_detail_id` int NOT NULL AUTO_INCREMENT,
  `booking_id` int NOT NULL,
  `age_group` varchar(255) NOT NULL,
  `quantity` int NOT NULL,
  `price_per_unit` decimal(10,2) NOT NULL,
  PRIMARY KEY (`booking_detail_id`),
  KEY `booking_id` (`booking_id`),
  CONSTRAINT `bookingdetails_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`booking_id`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bookingdetails`
--

LOCK TABLES `bookingdetails` WRITE;
/*!40000 ALTER TABLE `bookingdetails` DISABLE KEYS */;
INSERT INTO `bookingdetails` VALUES (1,1,'Future Kid (0 - 3)',1,0.00),(2,1,'Junior Kid (4 - 12)',2,122.00),(3,1,'Big Kid (13 - 60)',1,184.00),(4,7,'Future Kid (0 - 3)',1,0.00),(5,7,'Junior Kid (4 - 12)',2,122.00),(6,7,'Big Kid (13 - 60)',1,184.00),(7,8,'Future Kid (0 - 3)',1,0.00),(8,8,'Junior Kid (4 - 12)',2,122.00),(9,8,'Big Kid (13 - 60)',1,184.00),(10,9,'Future Kid (0 - 3)',1,0.00),(11,9,'Junior Kid (4 - 12)',2,122.00),(12,9,'Big Kid (13 - 60)',1,184.00),(13,10,'Future Kid (0 - 3)',1,0.00),(14,10,'Junior Kid (4 - 12)',2,122.00),(15,10,'Big Kid (13 - 60)',1,184.00),(16,11,'Future Kid (0 - 3)',1,0.00),(17,11,'Junior Kid (4 - 12)',2,122.00),(18,11,'Big Kid (13 - 60)',1,184.00),(19,12,'Future Kid (0 - 3)',1,0.00),(20,12,'Junior Kid (4 - 12)',2,122.00),(21,12,'Big Kid (13 - 60)',1,184.00),(22,13,'Future Kid (0 - 3)',1,0.00),(23,13,'Junior Kid (4 - 12)',2,122.00),(24,13,'Big Kid (13 - 60)',1,184.00),(25,14,'Future Kid (0 - 3)',1,0.00),(26,14,'Junior Kid (4 - 12)',2,122.00),(27,14,'Big Kid (13 - 60)',1,184.00),(28,15,'Future Kid (0 - 3)',1,0.00),(29,15,'Junior Kid (4 - 12)',2,122.00),(30,15,'Big Kid (13 - 60)',1,184.00),(31,16,'Future Kid (0 - 3)',1,0.00),(32,16,'Junior Kid (4 - 12)',2,122.00),(33,16,'Big Kid (13 - 60)',1,184.00),(34,17,'Junior Kid (4 - 12)',2,122.00),(35,17,'Big Kid (13 - 60)',1,184.00),(36,18,'Big Kid (13 - 60)',2,184.00),(37,19,'Future Kid (0 - 3)',2,0.00),(38,19,'Junior Kid (4 - 12)',1,122.00),(39,19,'Big Kid (13 - 60)',2,184.00),(40,20,'Big Kid (13 - 60)',2,184.00),(41,21,'Future Kid (0 - 3)',2,0.00),(42,21,'Junior Kid (4 - 12)',2,122.00),(43,21,'Big Kid (13 - 60)',2,184.00),(51,26,'Future Kid (0 - 3)',1,0.00),(52,26,'Big Kid (13 - 60)',2,184.00),(53,27,'Junior Kid (4 - 12)',1,122.00),(54,27,'Big Kid (13 - 60)',3,184.00),(55,28,'Big Kid (13 - 60)',2,184.00),(56,29,'Big Kid (13 - 60)',2,184.00);
/*!40000 ALTER TABLE `bookingdetails` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bookings`
--

DROP TABLE IF EXISTS `bookings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bookings` (
  `booking_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `ticket_type_id` int NOT NULL,
  `package_id` int NOT NULL,
  `booking_date` date NOT NULL,
  `total_price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`booking_id`),
  KEY `user_id` (`user_id`),
  KEY `ticket_type_id` (`ticket_type_id`),
  KEY `package_id` (`package_id`),
  CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `bookings_ibfk_2` FOREIGN KEY (`ticket_type_id`) REFERENCES `tickettypes` (`ticket_type_id`),
  CONSTRAINT `bookings_ibfk_3` FOREIGN KEY (`package_id`) REFERENCES `packages` (`package_id`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bookings`
--

LOCK TABLES `bookings` WRITE;
/*!40000 ALTER TABLE `bookings` DISABLE KEYS */;
INSERT INTO `bookings` VALUES (1,1,1,1,'2024-03-01',428.00),(7,14,4,2,'2024-03-02',428.00),(8,15,1,3,'2024-03-07',428.00),(9,16,2,6,'2024-03-10',428.00),(10,17,2,3,'2024-03-13',428.00),(11,18,2,4,'2024-03-17',428.00),(12,14,4,3,'2024-03-19',428.00),(13,15,4,4,'2024-03-21',428.00),(14,16,4,6,'2024-03-22',428.00),(15,17,3,4,'2024-03-25',428.00),(16,18,1,2,'2024-03-27',428.00),(17,19,3,3,'2024-04-01',428.00),(18,20,1,1,'2024-06-07',386.40),(19,21,1,1,'2024-07-19',514.50),(20,21,1,1,'2024-06-27',386.40),(21,21,1,1,'2024-06-07',642.60),(26,24,1,1,'2024-06-07',386.40),(27,21,1,1,'2024-06-29',707.70),(28,25,1,1,'2024-07-25',386.40),(29,26,1,1,'2024-07-26',386.40);
/*!40000 ALTER TABLE `bookings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `packages`
--

DROP TABLE IF EXISTS `packages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `packages` (
  `package_id` int NOT NULL AUTO_INCREMENT,
  `package_name` varchar(255) NOT NULL,
  `min_persons` int NOT NULL,
  PRIMARY KEY (`package_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `packages`
--

LOCK TABLES `packages` WRITE;
/*!40000 ALTER TABLE `packages` DISABLE KEYS */;
INSERT INTO `packages` VALUES (1,'Family & Friends',1),(2,'School Groups',20),(3,'Team Building',10),(4,'Base Camp',1),(6,'Bobbys & Di',4);
/*!40000 ALTER TABLE `packages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ticketprices`
--

DROP TABLE IF EXISTS `ticketprices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ticketprices` (
  `ticket_price_id` int NOT NULL AUTO_INCREMENT,
  `package_id` int NOT NULL,
  `age_group` varchar(255) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`ticket_price_id`),
  KEY `package_id` (`package_id`),
  CONSTRAINT `ticketprices_ibfk_1` FOREIGN KEY (`package_id`) REFERENCES `packages` (`package_id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ticketprices`
--

LOCK TABLES `ticketprices` WRITE;
/*!40000 ALTER TABLE `ticketprices` DISABLE KEYS */;
INSERT INTO `ticketprices` VALUES (1,1,'Future Kid (0 - 3)',0.00),(2,1,'Junior Kid (4 - 12)',122.00),(3,1,'Big Kid (13 - 60)',184.00),(4,2,'Junior Kid (4 - 12)',58.00),(5,2,'Big Kid (13 - 60)',184.00),(6,2,'Teacher',0.00),(7,3,'Junior Kid (4 - 12)',122.00),(8,3,'Big Kid (13 - 60)',184.00),(9,4,'Future Kid (0 - 3)',0.00),(10,4,'Junior Kid (4 - 12)',175.00),(11,4,'Big Kid (13 - 60)',258.00);
/*!40000 ALTER TABLE `ticketprices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tickettypes`
--

DROP TABLE IF EXISTS `tickettypes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tickettypes` (
  `ticket_type_id` int NOT NULL AUTO_INCREMENT,
  `ticket_type_name` varchar(255) NOT NULL,
  `description` text NOT NULL,
  PRIMARY KEY (`ticket_type_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tickettypes`
--

LOCK TABLES `tickettypes` WRITE;
/*!40000 ALTER TABLE `tickettypes` DISABLE KEYS */;
INSERT INTO `tickettypes` VALUES (1,'Family & Friends','For 1 - 19 persons'),(2,'School Groups','For kindergartens, primary and secondary schools. Min. 20 persons'),(3,'Team Building','Min. 10 persons'),(4,'Base Camp','Extend your playtime at ESCAPE Penang with 1 overnight stay at Base Camp.');
/*!40000 ALTER TABLE `tickettypes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Waiz','waiz@example.com'),(14,'Ahmad Ali','ahmad.ali@example.com'),(15,'Siti Zainab','siti.zainab@example.com'),(16,'Nurul Izzah','nurul.izzah@example.com'),(17,'Hafiz Rahman','hafiz.rahman@example.com'),(18,'Aminah Yusof','aminah.yusof@example.com'),(19,'Irwan','irwan@example.com'),(20,'Mohamad Amirul Amin','aamirul242@gmail.com'),(21,'amin','amirulamin353.aa.aa@gmail.com'),(24,'amirul','student@yahoo.com'),(25,'MOHAMAD AMIRUL AMIN BIN MOHD NAZLI','2022800956@student.uitm.edu.my'),(26,'waiz','waiz@gmail.com');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wristbands`
--

DROP TABLE IF EXISTS `wristbands`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wristbands` (
  `wristband_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `balance_amount` decimal(10,2) NOT NULL,
  PRIMARY KEY (`wristband_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `wristbands_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wristbands`
--

LOCK TABLES `wristbands` WRITE;
/*!40000 ALTER TABLE `wristbands` DISABLE KEYS */;
INSERT INTO `wristbands` VALUES (1,20,0.00),(2,21,0.00),(3,21,0.00),(4,21,0.00),(9,24,0.00),(10,21,0.00),(11,25,0.00),(12,26,0.00);
/*!40000 ALTER TABLE `wristbands` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-07-18 16:07:43
