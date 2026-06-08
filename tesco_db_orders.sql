-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: tesco_db
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `order_id` int NOT NULL AUTO_INCREMENT,
  `cust_id` int NOT NULL,
  `store_id` int NOT NULL,
  `order_date` datetime NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'Completed',
  PRIMARY KEY (`order_id`),
  KEY `fk_cust_orders` (`cust_id`),
  KEY `idx_store_order_date` (`store_id`,`order_date`),
  CONSTRAINT `fk_cust_orders` FOREIGN KEY (`cust_id`) REFERENCES `customers` (`cust_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_store_orders` FOREIGN KEY (`store_id`) REFERENCES `stores` (`store_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `check_total_amount_positive` CHECK ((`total_amount` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,1,1,'2025-01-05 10:12:00',12.40,'Completed'),(2,2,2,'2025-01-05 11:45:00',18.90,'Completed'),(3,3,3,'2025-01-05 09:20:00',25.30,'Completed'),(4,4,4,'2025-01-06 14:22:00',9.80,'Completed'),(5,5,1,'2025-01-06 16:40:00',32.10,'Completed'),(6,6,2,'2025-01-07 12:05:00',14.60,'Completed'),(7,7,3,'2025-01-07 18:15:00',21.75,'Completed'),(8,8,4,'2025-01-08 08:55:00',7.40,'Completed'),(9,9,1,'2025-01-08 19:10:00',16.30,'Completed'),(10,10,2,'2025-01-09 09:33:00',22.50,'Completed'),(11,11,3,'2025-01-09 15:42:00',11.70,'Completed'),(12,12,4,'2025-01-10 11:21:00',17.80,'Completed'),(13,13,1,'2025-01-10 17:05:00',26.40,'Completed'),(14,14,2,'2025-01-11 13:30:00',19.60,'Completed'),(15,15,3,'2025-01-11 18:12:00',29.20,'Completed'),(16,16,4,'2025-01-12 10:25:00',8.90,'Completed'),(17,17,1,'2025-01-12 14:18:00',34.50,'Completed'),(18,18,2,'2025-01-13 09:58:00',12.80,'Completed'),(19,19,3,'2025-01-13 17:27:00',16.40,'Completed'),(20,20,4,'2025-01-14 11:45:00',23.90,'Completed'),(21,21,1,'2025-01-14 19:02:00',28.10,'Completed'),(22,22,2,'2025-01-15 08:42:00',15.70,'Completed'),(23,23,3,'2025-01-15 16:22:00',20.20,'Completed'),(24,24,4,'2025-01-16 12:33:00',7.90,'Completed'),(25,25,1,'2025-01-16 18:20:00',31.40,'Completed'),(26,26,2,'2025-01-17 10:13:00',13.60,'Completed'),(27,27,3,'2025-01-17 15:55:00',17.10,'Completed'),(28,28,4,'2025-01-18 09:30:00',28.40,'Completed'),(29,29,1,'2025-01-18 20:15:00',10.20,'Completed'),(30,30,2,'2025-01-19 11:05:00',22.90,'Completed'),(31,31,3,'2025-01-19 14:50:00',18.70,'Completed'),(32,32,4,'2025-01-20 08:35:00',12.20,'Completed'),(33,33,1,'2025-01-20 13:27:00',19.50,'Completed'),(34,34,2,'2025-01-21 17:40:00',16.80,'Completed'),(35,35,3,'2025-01-21 09:12:00',30.40,'Completed'),(36,36,4,'2025-01-22 11:18:00',9.60,'Completed'),(37,37,1,'2025-01-22 18:45:00',24.60,'Completed'),(38,38,2,'2025-01-23 10:00:00',21.90,'Completed'),(39,39,3,'2025-01-23 16:05:00',14.10,'Completed'),(40,40,4,'2025-01-24 12:22:00',33.50,'Completed'),(41,41,1,'2025-01-24 19:10:00',11.30,'Completed'),(42,42,2,'2025-01-25 08:55:00',26.70,'Completed'),(43,43,3,'2025-01-25 15:10:00',17.80,'Completed'),(44,44,4,'2025-01-26 09:45:00',13.60,'Completed'),(45,45,1,'2025-01-26 18:33:00',27.90,'Completed'),(46,46,2,'2025-01-27 11:40:00',29.10,'Completed'),(47,47,3,'2025-01-27 17:52:00',10.90,'Completed'),(48,48,4,'2025-01-28 13:18:00',22.40,'Completed'),(49,49,1,'2025-01-28 19:50:00',15.20,'Completed'),(50,50,2,'2025-01-29 09:30:00',30.80,'Completed'),(51,51,3,'2025-01-29 16:12:00',19.60,'Completed'),(52,52,4,'2025-01-30 12:10:00',14.20,'Completed'),(53,53,1,'2025-01-30 20:17:00',21.30,'Completed'),(54,54,2,'2025-01-31 10:50:00',32.60,'Completed'),(55,55,3,'2025-01-31 15:40:00',16.80,'Completed'),(56,56,4,'2025-02-01 11:22:00',9.40,'Completed'),(57,57,1,'2025-02-01 17:55:00',33.80,'Completed'),(58,58,2,'2025-02-02 09:44:00',12.90,'Completed'),(59,59,3,'2025-02-02 14:28:00',20.40,'Completed'),(60,60,4,'2025-02-03 10:18:00',18.10,'Completed');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-08 17:05:04
