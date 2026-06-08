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
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `cust_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` varchar(100) NOT NULL,
  `city` varchar(50) NOT NULL,
  `postcode` varchar(15) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`cust_id`),
  UNIQUE KEY `email` (`email`),
  KEY `idx_email_cust` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (1,'Alice','Johnson','alice.johnson1@example.com','07111111111','12 High Street','Glasgow','G1 1AA','2025-12-02 20:28:11'),(2,'Michael','Smith','michael.smith2@example.com','07111111112','45 Queen Road','London','SW1A 1AB','2025-12-02 20:28:11'),(3,'Priya','Patel','priya.patel3@example.com','07111111113','89 River Lane','Manchester','M1 2BC','2025-12-02 20:28:11'),(4,'David','Brown','david.brown4@example.com','07111111114','7 Hilltop Close','Birmingham','B1 3CD','2025-12-02 20:28:11'),(5,'Sarah','Williams','sarah.williams5@example.com','07111111115','23 Church Avenue','Leeds','LS1 4DE','2025-12-02 20:28:11'),(6,'Emma','Taylor','emma.taylor6@example.com','07111111116','56 Park Crescent','Edinburgh','EH1 5EF','2025-12-02 20:28:11'),(7,'James','Wilson','james.wilson7@example.com','07111111117','3 Station Road','Glasgow','G2 4BB','2025-12-02 20:28:11'),(8,'Olivia','Clark','olivia.clark8@example.com','07111111118','99 Riverside Gardens','London','E1 6XY','2025-12-02 20:28:11'),(9,'Liam','Walker','liam.walker9@example.com','07111111119','14 Green Street','Liverpool','L1 2AB','2025-12-02 20:28:11'),(10,'Ava','Hall','ava.hall10@example.com','07111111120','22 Market Lane','Sheffield','S1 3GH','2025-12-02 20:28:11'),(11,'Noah','Young','noah.young11@example.com','07111111121','33 Oak Avenue','Cardiff','CF1 2WW','2025-12-02 20:28:11'),(12,'Mia','King','mia.king12@example.com','07111111122','77 Rose Street','Glasgow','G3 5NN','2025-12-02 20:28:11'),(13,'Ethan','Wright','ethan.wright13@example.com','07111111123','11 Maple Road','London','N1 7RR','2025-12-02 20:28:11'),(14,'Isabella','Lopez','isabella.lopez14@example.com','07111111124','92 Pine Crescent','Bristol','BS1 4AA','2025-12-02 20:28:11'),(15,'Lucas','Hill','lucas.hill15@example.com','07111111125','55 Riverbank','Manchester','M2 3WD','2025-12-02 20:28:11'),(16,'Sophia','Scott','sophia.scott16@example.com','07111111126','88 Park Drive','Leeds','LS2 5QQ','2025-12-02 20:28:11'),(17,'Mason','Green','mason.green17@example.com','07111111127','5 Queens Walk','Edinburgh','EH2 4BL','2025-12-02 20:28:11'),(18,'Charlotte','Adams','charlotte.adams18@example.com','07111111128','29 Castle Road','Glasgow','G4 7RJ','2025-12-02 20:28:11'),(19,'Logan','Baker','logan.baker19@example.com','07111111129','66 Victoria Street','London','WC2N 5DU','2025-12-02 20:28:11'),(20,'Amelia','Nelson','amelia.nelson20@example.com','07111111130','44 Elm Grove','Liverpool','L2 0RE','2025-12-02 20:28:11'),(21,'Jacob','Carter','jacob.carter21@example.com','07111111131','7 Fern Close','Sheffield','S2 8DF','2025-12-02 20:28:11'),(22,'Harper','Mitchell','harper.mitchell22@example.com','07111111132','101 Cherry Lane','Cardiff','CF2 8WW','2025-12-02 20:28:11'),(23,'Benjamin','Perez','benjamin.perez23@example.com','07111111133','34 Meadow Road','Birmingham','B2 4HJ','2025-12-02 20:28:11'),(24,'Evelyn','Roberts','evelyn.roberts24@example.com','07111111134','14 Westwood Way','Leeds','LS3 9DJ','2025-12-02 20:28:11'),(25,'Elijah','Turner','elijah.turner25@example.com','07111111135','88 Shore Road','London','SW3 4LP','2025-12-02 20:28:11'),(26,'Abigail','Phillips','abigail.phillips26@example.com','07111111136','16 Mill Street','Manchester','M3 5JM','2025-12-02 20:28:11'),(27,'Henry','Campbell','henry.campbell27@example.com','07111111137','78 Lakeside','Bristol','BS2 4QT','2025-12-02 20:28:11'),(28,'Ella','Parker','ella.parker28@example.com','07111111138','23 East Street','Edinburgh','EH3 8UP','2025-12-02 20:28:11'),(29,'William','Evans','william.evans29@example.com','07111111139','12 Birch Avenue','Liverpool','L3 1MN','2025-12-02 20:28:11'),(30,'Avery','Stewart','avery.stewart30@example.com','07111111140','49 Oak Road','Glasgow','G5 0LL','2025-12-02 20:28:11'),(31,'Jack','Morris','jack.morris31@example.com','07111111141','33 Clyde Street','Glasgow','G8 0NA','2025-12-02 20:28:11'),(32,'Scarlett','Rogers','scarlett.rogers32@example.com','07111111142','21 River Walk','London','EC1A 1BB','2025-12-02 20:28:11'),(33,'Daniel','Reed','daniel.reed33@example.com','07111111143','50 Beacon Street','London','N4 8PX','2025-12-02 20:28:11'),(34,'Grace','Cook','grace.cook34@example.com','07111111144','62 St Paul Road','Manchester','M4 7HJ','2025-12-02 20:28:11'),(35,'Matthew','Morgan','matthew.morgan35@example.com','07111111145','27 Roseberry Ave','Sheffield','S6 5RT','2025-12-02 20:28:11'),(36,'Chloe','Bell','chloe.bell36@example.com','07111111146','80 Harrow Road','Cardiff','CF3 9DD','2025-12-02 20:28:11'),(37,'Joseph','Murphy','joseph.murphy37@example.com','07111111147','91 Fairfield Road','Bristol','BS3 5LS','2025-12-02 20:28:11'),(38,'Aria','Bailey','aria.bailey38@example.com','07111111148','8 Crosshill Lane','Glasgow','G7 3FL','2025-12-02 20:28:11'),(39,'Samuel','Rivera','samuel.rivera39@example.com','07111111149','34 London Road','London','NW2 1WW','2025-12-02 20:28:11'),(40,'Lily','Cooper','lily.cooper40@example.com','07111111150','2 Abbey Road','Leeds','LS5 6RF','2025-12-02 20:28:11'),(41,'Owen','Richardson','owen.richardson41@example.com','07111111151','6 Rosewood Close','Birmingham','B4 7SP','2025-12-02 20:28:11'),(42,'Nora','Cox','nora.cox42@example.com','07111111152','13 West Lane','Sheffield','S7 9QQ','2025-12-02 20:28:11'),(43,'Wyatt','Howard','wyatt.howard43@example.com','07111111153','47 Berry Street','Edinburgh','EH4 3HJ','2025-12-02 20:28:11'),(44,'Zoe','Ward','zoe.ward44@example.com','07111111154','100 Main Street','Manchester','M5 1AB','2025-12-02 20:28:11'),(45,'Jayden','Torres','jayden.torres45@example.com','07111111155','33 Oak Circle','London','N5 9JW','2025-12-02 20:28:11'),(46,'Hannah','Peterson','hannah.peterson46@example.com','07111111156','6 Garden Row','Bristol','BS4 1RT','2025-12-02 20:28:11'),(47,'Gabriel','Gray','gabriel.gray47@example.com','07111111157','11 Cross Street','Liverpool','L4 8JJ','2025-12-02 20:28:11'),(48,'Luna','Ramirez','luna.ramirez48@example.com','07111111158','55 Cathedral Way','Cardiff','CF4 2TY','2025-12-02 20:28:11'),(49,'Anthony','James','anthony.james49@example.com','07111111159','89 Crown Road','Edinburgh','EH5 4TL','2025-12-02 20:28:11'),(50,'Victoria','Watson','victoria.watson50@example.com','07111111160','7 Willow Drive','Glasgow','G9 5WX','2025-12-02 20:28:11'),(51,'Dylan','Brooks','dylan.brooks51@example.com','07111111161','42 Marine Parade','London','SE1 9AB','2025-12-02 20:28:11'),(52,'Layla','Kelly','layla.kelly52@example.com','07111111162','91 Parkside Road','Manchester','M6 1TT','2025-12-02 20:28:11'),(53,'Andrew','Sanders','andrew.sanders53@example.com','07111111163','27 Clyde Crescent','Glasgow','G11 3FA','2025-12-02 20:28:11'),(54,'Riley','Price','riley.price54@example.com','07111111164','82 Meadow Lane','Sheffield','S8 2PL','2025-12-02 20:28:11'),(55,'Nathan','Bennett','nathan.bennett55@example.com','07111111165','47 Avon Road','Birmingham','B5 2BP','2025-12-02 20:28:11'),(56,'Zoey','Wood','zoey.wood56@example.com','07111111166','10 Hawthorn Street','Edinburgh','EH6 0YT','2025-12-02 20:28:11'),(57,'Christian','Barnes','christian.barnes57@example.com','07111111167','70 Orchard Close','Liverpool','L5 3RR','2025-12-02 20:28:11'),(58,'Penelope','Ross','penelope.ross58@example.com','07111111168','36 Royal Avenue','Leeds','LS7 8SQ','2025-12-02 20:28:11'),(59,'Jonathan','Henderson','jonathan.henderson59@example.com','07111111169','99 King Street','London','WC1A 5FF','2025-12-02 20:28:11'),(60,'Hazel','Cole','hazel.cole60@example.com','07111111170','18 Clyde Road','Glasgow','G12 4LT','2025-12-02 20:28:11');
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-08 17:05:03
