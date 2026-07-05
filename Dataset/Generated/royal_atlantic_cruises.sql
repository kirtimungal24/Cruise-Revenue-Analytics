-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: royal_atlantic_cruises
-- ------------------------------------------------------
-- Server version	8.0.44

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
-- Table structure for table `bookings`
--

DROP TABLE IF EXISTS `bookings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bookings` (
  `booking_id` int NOT NULL AUTO_INCREMENT,
  `passenger_id` int NOT NULL,
  `voyage_id` int NOT NULL,
  `cabin_id` int NOT NULL,
  `booking_date` date NOT NULL,
  `fare_amount` decimal(10,2) NOT NULL,
  `booking_status` enum('Confirmed','Cancelled','Completed') NOT NULL,
  PRIMARY KEY (`booking_id`),
  KEY `passenger_id` (`passenger_id`),
  KEY `voyage_id` (`voyage_id`),
  KEY `cabin_id` (`cabin_id`),
  CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`passenger_id`) REFERENCES `passengers` (`passenger_id`),
  CONSTRAINT `bookings_ibfk_2` FOREIGN KEY (`voyage_id`) REFERENCES `voyages` (`voyage_id`),
  CONSTRAINT `bookings_ibfk_3` FOREIGN KEY (`cabin_id`) REFERENCES `cabins` (`cabin_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bookings`
--

LOCK TABLES `bookings` WRITE;
/*!40000 ALTER TABLE `bookings` DISABLE KEYS */;
INSERT INTO `bookings` VALUES (1,1,1,3,'2024-11-10',1800.00,'Confirmed'),(2,2,2,6,'2024-12-05',1200.00,'Confirmed'),(3,3,3,12,'2025-01-01',3500.00,'Confirmed'),(4,4,4,13,'2025-02-01',800.00,'Cancelled'),(5,5,5,15,'2025-03-01',1800.00,'Confirmed'),(6,6,1,2,'2024-11-15',1200.00,'Completed'),(7,7,2,7,'2024-12-18',1800.00,'Confirmed'),(8,8,3,11,'2025-01-08',1800.00,'Confirmed'),(9,9,4,16,'2025-02-20',3500.00,'Completed'),(10,10,5,14,'2025-03-18',1200.00,'Confirmed');
/*!40000 ALTER TABLE `bookings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cabin_categories`
--

DROP TABLE IF EXISTS `cabin_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cabin_categories` (
  `cabin_category_id` int NOT NULL AUTO_INCREMENT,
  `category_name` varchar(50) NOT NULL,
  `max_occupancy` int NOT NULL,
  PRIMARY KEY (`cabin_category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cabin_categories`
--

LOCK TABLES `cabin_categories` WRITE;
/*!40000 ALTER TABLE `cabin_categories` DISABLE KEYS */;
INSERT INTO `cabin_categories` VALUES (1,'Interior',2),(2,'Ocean View',2),(3,'Balcony',3),(4,'Suite',4);
/*!40000 ALTER TABLE `cabin_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cabins`
--

DROP TABLE IF EXISTS `cabins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cabins` (
  `cabin_id` int NOT NULL AUTO_INCREMENT,
  `ship_id` int NOT NULL,
  `cabin_category_id` int NOT NULL,
  `cabin_number` varchar(10) NOT NULL,
  `deck_number` int NOT NULL,
  PRIMARY KEY (`cabin_id`),
  KEY `ship_id` (`ship_id`),
  KEY `cabin_category_id` (`cabin_category_id`),
  CONSTRAINT `cabins_ibfk_1` FOREIGN KEY (`ship_id`) REFERENCES `ships` (`ship_id`),
  CONSTRAINT `cabins_ibfk_2` FOREIGN KEY (`cabin_category_id`) REFERENCES `cabin_categories` (`cabin_category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cabins`
--

LOCK TABLES `cabins` WRITE;
/*!40000 ALTER TABLE `cabins` DISABLE KEYS */;
INSERT INTO `cabins` VALUES (1,1,1,'101',1),(2,1,2,'201',2),(3,1,3,'301',3),(4,1,4,'401',4),(5,2,1,'102',1),(6,2,2,'202',2),(7,2,3,'302',3),(8,2,4,'402',4),(9,3,1,'103',1),(10,3,2,'203',2),(11,3,3,'303',3),(12,3,4,'403',4),(13,4,1,'104',1),(14,4,2,'204',2),(15,4,3,'304',3),(16,4,4,'404',4);
/*!40000 ALTER TABLE `cabins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `excursion_bookings`
--

DROP TABLE IF EXISTS `excursion_bookings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `excursion_bookings` (
  `excursion_booking_id` int NOT NULL AUTO_INCREMENT,
  `passenger_id` int NOT NULL,
  `excursion_id` int NOT NULL,
  `booking_date` date NOT NULL,
  PRIMARY KEY (`excursion_booking_id`),
  KEY `passenger_id` (`passenger_id`),
  KEY `excursion_id` (`excursion_id`),
  CONSTRAINT `excursion_bookings_ibfk_1` FOREIGN KEY (`passenger_id`) REFERENCES `passengers` (`passenger_id`),
  CONSTRAINT `excursion_bookings_ibfk_2` FOREIGN KEY (`excursion_id`) REFERENCES `excursions` (`excursion_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `excursion_bookings`
--

LOCK TABLES `excursion_bookings` WRITE;
/*!40000 ALTER TABLE `excursion_bookings` DISABLE KEYS */;
INSERT INTO `excursion_bookings` VALUES (1,1,1,'2025-01-06'),(2,2,2,'2025-02-12'),(3,3,3,'2025-03-10'),(4,4,4,'2025-04-15'),(5,5,5,'2025-05-13'),(6,6,1,'2025-01-07'),(7,7,2,'2025-02-13'),(8,8,3,'2025-03-11'),(9,9,4,'2025-04-16'),(10,10,5,'2025-05-14');
/*!40000 ALTER TABLE `excursion_bookings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `excursions`
--

DROP TABLE IF EXISTS `excursions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `excursions` (
  `excursion_id` int NOT NULL AUTO_INCREMENT,
  `port_id` int NOT NULL,
  `excursion_name` varchar(150) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`excursion_id`),
  KEY `port_id` (`port_id`),
  CONSTRAINT `excursions_ibfk_1` FOREIGN KEY (`port_id`) REFERENCES `ports` (`port_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `excursions`
--

LOCK TABLES `excursions` WRITE;
/*!40000 ALTER TABLE `excursions` DISABLE KEYS */;
INSERT INTO `excursions` VALUES (1,4,'Norwegian Fjord Tour',150.00),(2,5,'Lisbon City Experience',120.00),(3,3,'Rome Historical Tour',180.00),(4,8,'Iceland Volcano Adventure',250.00),(5,7,'Bahamas Beach Escape',140.00);
/*!40000 ALTER TABLE `excursions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loyalty_tiers`
--

DROP TABLE IF EXISTS `loyalty_tiers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `loyalty_tiers` (
  `loyalty_tier_id` int NOT NULL AUTO_INCREMENT,
  `tier_name` varchar(50) NOT NULL,
  `minimum_points` int NOT NULL,
  PRIMARY KEY (`loyalty_tier_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loyalty_tiers`
--

LOCK TABLES `loyalty_tiers` WRITE;
/*!40000 ALTER TABLE `loyalty_tiers` DISABLE KEYS */;
INSERT INTO `loyalty_tiers` VALUES (1,'Bronze',0),(2,'Silver',1000),(3,'Gold',5000),(4,'Platinum',10000);
/*!40000 ALTER TABLE `loyalty_tiers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `onboard_spending`
--

DROP TABLE IF EXISTS `onboard_spending`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `onboard_spending` (
  `spending_id` int NOT NULL AUTO_INCREMENT,
  `passenger_id` int NOT NULL,
  `voyage_id` int NOT NULL,
  `spending_category` varchar(50) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `spending_date` date NOT NULL,
  PRIMARY KEY (`spending_id`),
  KEY `passenger_id` (`passenger_id`),
  KEY `voyage_id` (`voyage_id`),
  CONSTRAINT `onboard_spending_ibfk_1` FOREIGN KEY (`passenger_id`) REFERENCES `passengers` (`passenger_id`),
  CONSTRAINT `onboard_spending_ibfk_2` FOREIGN KEY (`voyage_id`) REFERENCES `voyages` (`voyage_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `onboard_spending`
--

LOCK TABLES `onboard_spending` WRITE;
/*!40000 ALTER TABLE `onboard_spending` DISABLE KEYS */;
INSERT INTO `onboard_spending` VALUES (1,1,1,'Dining',250.00,'2025-01-06'),(2,1,1,'Spa',180.00,'2025-01-07'),(3,2,2,'Dining',300.00,'2025-02-12'),(4,3,3,'Casino',650.00,'2025-03-10'),(5,4,4,'Shopping',120.00,'2025-04-15'),(6,5,5,'Bar',220.00,'2025-05-13'),(7,6,1,'Wi-Fi',80.00,'2025-01-08'),(8,7,2,'Dining',275.00,'2025-02-13'),(9,8,3,'Shopping',450.00,'2025-03-11'),(10,9,4,'Casino',700.00,'2025-04-16'),(11,10,5,'Spa',190.00,'2025-05-14');
/*!40000 ALTER TABLE `onboard_spending` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `passengers`
--

DROP TABLE IF EXISTS `passengers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `passengers` (
  `passenger_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `gender` enum('Male','Female','Other') NOT NULL,
  `date_of_birth` date NOT NULL,
  `nationality` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `loyalty_tier_id` int DEFAULT NULL,
  PRIMARY KEY (`passenger_id`),
  UNIQUE KEY `email` (`email`),
  KEY `loyalty_tier_id` (`loyalty_tier_id`),
  CONSTRAINT `passengers_ibfk_1` FOREIGN KEY (`loyalty_tier_id`) REFERENCES `loyalty_tiers` (`loyalty_tier_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `passengers`
--

LOCK TABLES `passengers` WRITE;
/*!40000 ALTER TABLE `passengers` DISABLE KEYS */;
INSERT INTO `passengers` VALUES (1,'John','Smith','Male','1982-05-12','United Kingdom','john.smith@email.com','7000000001',3),(2,'Emma','Johnson','Female','1991-09-18','United Kingdom','emma.johnson@email.com','7000000002',2),(3,'Michael','Brown','Male','1978-03-08','USA','michael.brown@email.com','7000000003',4),(4,'Sophia','Taylor','Female','1996-11-25','Canada','sophia.taylor@email.com','7000000004',1),(5,'Liam','Wilson','Male','1987-01-15','Australia','liam.wilson@email.com','7000000005',3),(6,'Olivia','Davis','Female','1992-07-30','Ireland','olivia.davis@email.com','7000000006',2),(7,'Noah','Martinez','Male','1985-04-19','Spain','noah.martinez@email.com','7000000007',1),(8,'Ava','Thomas','Female','1998-12-03','Germany','ava.thomas@email.com','7000000008',3),(9,'James','Anderson','Male','1976-06-21','Norway','james.anderson@email.com','7000000009',4),(10,'Isabella','Moore','Female','1994-10-10','Portugal','isabella.moore@email.com','7000000010',2);
/*!40000 ALTER TABLE `passengers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `payment_id` int NOT NULL AUTO_INCREMENT,
  `booking_id` int NOT NULL,
  `payment_date` date NOT NULL,
  `payment_amount` decimal(10,2) NOT NULL,
  `payment_method` varchar(50) NOT NULL,
  `payment_status` varchar(30) NOT NULL,
  PRIMARY KEY (`payment_id`),
  KEY `booking_id` (`booking_id`),
  CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`booking_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (1,1,'2024-11-10',1800.00,'Credit Card','Paid'),(2,2,'2024-12-05',1200.00,'Debit Card','Paid'),(3,3,'2025-01-01',3500.00,'Bank Transfer','Paid'),(4,4,'2025-02-01',800.00,'Credit Card','Refunded'),(5,5,'2025-03-01',1800.00,'Credit Card','Paid'),(6,6,'2024-11-15',1200.00,'PayPal','Paid'),(7,7,'2024-12-18',1800.00,'Debit Card','Paid'),(8,8,'2025-01-08',1800.00,'Credit Card','Paid'),(9,9,'2025-02-20',3500.00,'Bank Transfer','Paid'),(10,10,'2025-03-18',1200.00,'Credit Card','Paid');
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ports`
--

DROP TABLE IF EXISTS `ports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ports` (
  `port_id` int NOT NULL AUTO_INCREMENT,
  `port_name` varchar(100) NOT NULL,
  `country` varchar(100) NOT NULL,
  `region` varchar(100) NOT NULL,
  PRIMARY KEY (`port_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ports`
--

LOCK TABLES `ports` WRITE;
/*!40000 ALTER TABLE `ports` DISABLE KEYS */;
INSERT INTO `ports` VALUES (1,'Southampton','United Kingdom','Europe'),(2,'Barcelona','Spain','Europe'),(3,'Rome','Italy','Europe'),(4,'Bergen','Norway','Europe'),(5,'Lisbon','Portugal','Europe'),(6,'Miami','USA','North America'),(7,'Nassau','Bahamas','Caribbean'),(8,'Reykjavik','Iceland','Europe');
/*!40000 ALTER TABLE `ports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reviews` (
  `review_id` int NOT NULL AUTO_INCREMENT,
  `passenger_id` int NOT NULL,
  `voyage_id` int NOT NULL,
  `rating` int NOT NULL,
  `review_text` varchar(500) DEFAULT NULL,
  `review_date` date NOT NULL,
  PRIMARY KEY (`review_id`),
  KEY `passenger_id` (`passenger_id`),
  KEY `voyage_id` (`voyage_id`),
  CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`passenger_id`) REFERENCES `passengers` (`passenger_id`),
  CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`voyage_id`) REFERENCES `voyages` (`voyage_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
INSERT INTO `reviews` VALUES (1,1,1,5,'Amazing cruise experience!','2025-01-13'),(2,2,2,4,'Very good service.','2025-02-18'),(3,3,3,5,'Loved every moment.','2025-03-16'),(4,4,4,2,'Trip was cancelled.','2025-04-21'),(5,5,5,5,'Excellent staff and food.','2025-05-18'),(6,6,1,4,'Very enjoyable voyage.','2025-01-14'),(7,7,2,4,'Great dining options.','2025-02-19'),(8,8,3,5,'Luxury at its best.','2025-03-17'),(9,9,4,5,'Fantastic excursions.','2025-04-22'),(10,10,5,4,'Would definitely return.','2025-05-19');
/*!40000 ALTER TABLE `reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ship_classes`
--

DROP TABLE IF EXISTS `ship_classes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ship_classes` (
  `ship_class_id` int NOT NULL AUTO_INCREMENT,
  `class_name` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ship_class_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ship_classes`
--

LOCK TABLES `ship_classes` WRITE;
/*!40000 ALTER TABLE `ship_classes` DISABLE KEYS */;
INSERT INTO `ship_classes` VALUES (1,'Ocean Class','Large ocean-going cruise ships'),(2,'Explorer Class','Expedition cruise ships'),(3,'Luxury Class','Premium luxury cruise ships');
/*!40000 ALTER TABLE `ship_classes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ships`
--

DROP TABLE IF EXISTS `ships`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ships` (
  `ship_id` int NOT NULL AUTO_INCREMENT,
  `ship_name` varchar(100) NOT NULL,
  `ship_class_id` int NOT NULL,
  `capacity` int NOT NULL,
  `crew_capacity` int NOT NULL,
  `launch_year` year NOT NULL,
  `gross_tonnage` int NOT NULL,
  PRIMARY KEY (`ship_id`),
  KEY `ship_class_id` (`ship_class_id`),
  CONSTRAINT `ships_ibfk_1` FOREIGN KEY (`ship_class_id`) REFERENCES `ship_classes` (`ship_class_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ships`
--

LOCK TABLES `ships` WRITE;
/*!40000 ALTER TABLE `ships` DISABLE KEYS */;
INSERT INTO `ships` VALUES (1,'Atlantic Majesty',1,3200,1200,2019,145000),(2,'Ocean Serenity',1,2800,1050,2018,132000),(3,'Northern Explorer',2,1800,750,2021,98000),(4,'Royal Horizon',3,2200,900,2022,118000);
/*!40000 ALTER TABLE `ships` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `voyages`
--

DROP TABLE IF EXISTS `voyages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `voyages` (
  `voyage_id` int NOT NULL AUTO_INCREMENT,
  `ship_id` int NOT NULL,
  `departure_port_id` int NOT NULL,
  `arrival_port_id` int NOT NULL,
  `departure_date` date NOT NULL,
  `arrival_date` date NOT NULL,
  PRIMARY KEY (`voyage_id`),
  KEY `ship_id` (`ship_id`),
  KEY `departure_port_id` (`departure_port_id`),
  KEY `arrival_port_id` (`arrival_port_id`),
  CONSTRAINT `voyages_ibfk_1` FOREIGN KEY (`ship_id`) REFERENCES `ships` (`ship_id`),
  CONSTRAINT `voyages_ibfk_2` FOREIGN KEY (`departure_port_id`) REFERENCES `ports` (`port_id`),
  CONSTRAINT `voyages_ibfk_3` FOREIGN KEY (`arrival_port_id`) REFERENCES `ports` (`port_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `voyages`
--

LOCK TABLES `voyages` WRITE;
/*!40000 ALTER TABLE `voyages` DISABLE KEYS */;
INSERT INTO `voyages` VALUES (1,1,1,4,'2025-01-05','2025-01-12'),(2,1,1,5,'2025-02-10','2025-02-17'),(3,2,2,3,'2025-03-08','2025-03-15'),(4,3,1,8,'2025-04-12','2025-04-20'),(5,4,6,7,'2025-05-10','2025-05-17');
/*!40000 ALTER TABLE `voyages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `vw_passenger_spending`
--

DROP TABLE IF EXISTS `vw_passenger_spending`;
/*!50001 DROP VIEW IF EXISTS `vw_passenger_spending`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_passenger_spending` AS SELECT 
 1 AS `passenger_id`,
 1 AS `passenger_name`,
 1 AS `onboard_spending`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_payment_summary`
--

DROP TABLE IF EXISTS `vw_payment_summary`;
/*!50001 DROP VIEW IF EXISTS `vw_payment_summary`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_payment_summary` AS SELECT 
 1 AS `payment_method`,
 1 AS `total_transactions`,
 1 AS `total_revenue`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_revenue_summary`
--

DROP TABLE IF EXISTS `vw_revenue_summary`;
/*!50001 DROP VIEW IF EXISTS `vw_revenue_summary`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_revenue_summary` AS SELECT 
 1 AS `booking_id`,
 1 AS `ship_name`,
 1 AS `voyage_id`,
 1 AS `passenger_name`,
 1 AS `category_name`,
 1 AS `fare_amount`,
 1 AS `booking_status`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_voyage_ratings`
--

DROP TABLE IF EXISTS `vw_voyage_ratings`;
/*!50001 DROP VIEW IF EXISTS `vw_voyage_ratings`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_voyage_ratings` AS SELECT 
 1 AS `voyage_id`,
 1 AS `ship_name`,
 1 AS `average_rating`,
 1 AS `total_reviews`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping routines for database 'royal_atlantic_cruises'
--
/*!50003 DROP PROCEDURE IF EXISTS `sp_passenger_booking_history` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_passenger_booking_history`(
IN p_passenger_id INT
)
BEGIN
SELECT
b.booking_id,
CONCAT(p.first_name,' ',p.last_name) AS passenger_name,
s.ship_name,
v.departure_date,
v.arrival_date,
b.fare_amount,
b.booking_status
FROM bookings b
JOIN passengers p
ON b.passenger_id=p.passenger_id
JOIN voyages v
ON b.voyage_id=v.voyage_id
JOIN ships s
ON v.ship_id=s.ship_id
WHERE p.passenger_id=p_passenger_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_revenue_by_ship` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_revenue_by_ship`()
BEGIN
SELECT
s.ship_name,
ROUND(SUM(b.fare_amount),2) AS total_revenue
FROM bookings b
JOIN voyages v
ON b.voyage_id=v.voyage_id
JOIN ships s
ON v.ship_id=s.ship_id
WHERE b.booking_status<>'Cancelled'
GROUP BY s.ship_name
ORDER BY total_revenue DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_voyage_summary` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_voyage_summary`()
BEGIN
SELECT
v.voyage_id,
s.ship_name,
COUNT(b.booking_id) AS total_bookings,
ROUND(SUM(b.fare_amount),2) AS total_revenue
FROM voyages v
LEFT JOIN bookings b
ON v.voyage_id=b.voyage_id
AND b.booking_status<>'Cancelled'
JOIN ships s
ON v.ship_id=s.ship_id
GROUP BY
v.voyage_id,
s.ship_name
ORDER BY total_revenue DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `vw_passenger_spending`
--

/*!50001 DROP VIEW IF EXISTS `vw_passenger_spending`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_passenger_spending` AS select `p`.`passenger_id` AS `passenger_id`,concat(`p`.`first_name`,' ',`p`.`last_name`) AS `passenger_name`,coalesce(sum(`o`.`amount`),0) AS `onboard_spending` from (`passengers` `p` left join `onboard_spending` `o` on((`p`.`passenger_id` = `o`.`passenger_id`))) group by `p`.`passenger_id`,`passenger_name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_payment_summary`
--

/*!50001 DROP VIEW IF EXISTS `vw_payment_summary`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_payment_summary` AS select `payments`.`payment_method` AS `payment_method`,count(0) AS `total_transactions`,sum(`payments`.`payment_amount`) AS `total_revenue` from `payments` where (`payments`.`payment_status` = 'Paid') group by `payments`.`payment_method` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_revenue_summary`
--

/*!50001 DROP VIEW IF EXISTS `vw_revenue_summary`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_revenue_summary` AS select `b`.`booking_id` AS `booking_id`,`s`.`ship_name` AS `ship_name`,`v`.`voyage_id` AS `voyage_id`,concat(`p`.`first_name`,' ',`p`.`last_name`) AS `passenger_name`,`cc`.`category_name` AS `category_name`,`b`.`fare_amount` AS `fare_amount`,`b`.`booking_status` AS `booking_status` from (((((`bookings` `b` join `passengers` `p` on((`b`.`passenger_id` = `p`.`passenger_id`))) join `voyages` `v` on((`b`.`voyage_id` = `v`.`voyage_id`))) join `ships` `s` on((`v`.`ship_id` = `s`.`ship_id`))) join `cabins` `c` on((`b`.`cabin_id` = `c`.`cabin_id`))) join `cabin_categories` `cc` on((`c`.`cabin_category_id` = `cc`.`cabin_category_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_voyage_ratings`
--

/*!50001 DROP VIEW IF EXISTS `vw_voyage_ratings`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_voyage_ratings` AS select `v`.`voyage_id` AS `voyage_id`,`s`.`ship_name` AS `ship_name`,round(avg(`r`.`rating`),2) AS `average_rating`,count(`r`.`review_id`) AS `total_reviews` from ((`voyages` `v` join `ships` `s` on((`v`.`ship_id` = `s`.`ship_id`))) left join `reviews` `r` on((`v`.`voyage_id` = `r`.`voyage_id`))) group by `v`.`voyage_id`,`s`.`ship_name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-07-04 12:13:08
