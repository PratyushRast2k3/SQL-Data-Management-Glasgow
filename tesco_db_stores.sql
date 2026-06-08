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
-- Table structure for table `stores`
--

DROP TABLE IF EXISTS `stores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stores` (
  `store_id` int NOT NULL AUTO_INCREMENT,
  `store_name` varchar(100) NOT NULL,
  `region` varchar(50) NOT NULL,
  `address` varchar(100) NOT NULL,
  `postcode` varchar(15) NOT NULL,
  `opening_date` date DEFAULT NULL,
  PRIMARY KEY (`store_id`)
) ENGINE=InnoDB AUTO_INCREMENT=60 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stores`
--

LOCK TABLES `stores` WRITE;
/*!40000 ALTER TABLE `stores` DISABLE KEYS */;
INSERT INTO `stores` VALUES (1,'Tesco Extra Glasgow Central','Scotland','101 Sauchiehall Street','G2 3AB','2014-05-12'),(2,'Tesco Superstore London West','London','200 Baker Street','NW1 6XE','2012-07-10'),(3,'Tesco Express Manchester Market','North West','15 Market Street','M1 1PW','2018-11-01'),(4,'Tesco Superstore Birmingham North','West Midlands','250 Broad Street','B1 1XY','2016-09-20'),(5,'Tesco Express Leeds City','Yorkshire','78 Albion Street','LS1 6AD','2019-03-14'),(6,'Tesco Extra Edinburgh East','Scotland','44 Princes Street','EH1 1BQ','2015-02-22'),(7,'Tesco Superstore Cardiff Bay','Wales','32 Bay Street','CF10 5AL','2013-08-17'),(8,'Tesco Express Liverpool Central','North West','9 Lime Street','L1 1JD','2020-01-20'),(9,'Tesco Extra Bristol South','South West','61 Temple Way','BS1 6HG','2014-12-05'),(10,'Tesco Express Sheffield Town','Yorkshire','17 Fargate','S1 2HD','2017-06-10'),(11,'Tesco Superstore Nottingham West','East Midlands','22 Derby Road','NG1 5AA','2015-11-15'),(12,'Tesco Extra London East','London','80 Stratford Road','E15 4QS','2013-04-03'),(13,'Tesco Express Glasgow South','Scotland','33 Govanhill Street','G42 1AB','2021-02-22'),(14,'Tesco Superstore Manchester East','North West','122 Ashton Old Road','M11 1BG','2015-05-11'),(15,'Tesco Extra Birmingham Central','West Midlands','8 Corporation Street','B3 3FS','2012-09-01'),(16,'Tesco Express Leeds West','Yorkshire','55 Kirkstall Road','LS4 2QA','2019-04-10'),(17,'Tesco Superstore Edinburgh West','Scotland','19 Haymarket Terrace','EH12 5JZ','2016-10-22'),(18,'Tesco Express Cardiff North','Wales','28 Whitchurch Road','CF14 3LN','2020-05-15'),(19,'Tesco Superstore Liverpool South','North West','66 Smithdown Road','L15 5AH','2017-03-07'),(20,'Tesco Extra Bristol North','South West','11 Muller Road','BS7 0AB','2014-07-17'),(21,'Tesco Express Sheffield South','Yorkshire','40 London Road','S2 4ND','2018-08-21'),(22,'Tesco Superstore Nottingham East','East Midlands','27 Mansfield Road','NG1 3FN','2015-12-19'),(23,'Tesco Extra London Central','London','88 Oxford Street','W1D 1BS','2012-11-12'),(24,'Tesco Express Glasgow East','Scotland','9 Duke Street','G31 1QA','2021-06-14'),(25,'Tesco Superstore Manchester South','North West','45 Stockport Road','M12 6AL','2016-04-08'),(26,'Tesco Extra Birmingham East','West Midlands','14 Coventry Road','B10 0SA','2013-01-25'),(27,'Tesco Express Leeds East','Yorkshire','7 York Road','LS9 8AA','2020-07-19'),(28,'Tesco Superstore Edinburgh Central','Scotland','77 Lothian Road','EH3 9BJ','2014-10-27'),(29,'Tesco Express Cardiff South','Wales','5 Newport Road','CF24 0BA','2019-10-05'),(30,'Tesco Superstore Liverpool North','North West','70 County Road','L4 5PW','2015-09-11'),(31,'Tesco Extra Bristol West','South West','12 Gloucester Road','BS7 8AE','2016-01-30'),(32,'Tesco Express Sheffield East','Yorkshire','19 Attercliffe Road','S4 7WW','2017-11-03'),(33,'Tesco Superstore Nottingham North','East Midlands','29 Hucknall Road','NG5 1PB','2018-09-29'),(34,'Tesco Extra London North','London','122 Archway Road','N19 3TX','2014-02-11'),(35,'Tesco Express Glasgow North','Scotland','60 Great Western Road','G4 9EJ','2021-01-05'),(36,'Tesco Superstore Manchester West','North West','120 Eccles Road','M30 0BP','2017-07-14'),(37,'Tesco Extra Birmingham South','West Midlands','32 Pershore Road','B29 7LS','2013-06-16'),(38,'Tesco Express Leeds South','Yorkshire','44 Dewsbury Road','LS11 5LQ','2020-03-21'),(39,'Tesco Superstore Edinburgh South','Scotland','25 Morningside Road','EH10 4BQ','2016-08-23'),(40,'Tesco Express Cardiff West','Wales','6 Penarth Road','CF11 6AA','2021-02-01'),(41,'Tesco Superstore Liverpool East','North West','88 Edge Lane','L7 4DL','2018-12-17'),(42,'Tesco Extra Bristol East','South West','31 Fishponds Road','BS5 6RJ','2014-09-09'),(43,'Tesco Express Sheffield West','Yorkshire','72 Brook Hill','S3 7HG','2019-05-01'),(44,'Tesco Superstore Nottingham South','East Midlands','10 Clifton Lane','NG11 8NA','2017-10-13'),(45,'Tesco Extra London South','London','205 Clapham Road','SW9 9BE','2013-03-18'),(46,'Tesco Express Glasgow West','Scotland','14 Dumbarton Road','G11 6PL','2020-09-28'),(47,'Tesco Superstore Manchester Central','North West','97 Oxford Road','M1 7ED','2016-11-24'),(48,'Tesco Extra Birmingham West','West Midlands','5 Dudley Road','B18 4HJ','2014-04-30'),(49,'Tesco Express Leeds Central','Yorkshire','10 Briggate','LS1 6HF','2021-04-15'),(50,'Tesco Superstore Edinburgh North','Scotland','48 Ferry Road','EH4 2TF','2015-01-19'),(51,'Tesco Express Cardiff Central','Wales','27 Queen Street','CF10 2AZ','2019-12-20'),(52,'Tesco Superstore Liverpool West','North West','60 West Derby Road','L6 5HJ','2018-04-11'),(53,'Tesco Extra Bristol Central','South West','39 Baldwin Street','BS1 1RU','2014-06-22'),(54,'Tesco Express Sheffield Central','Yorkshire','21 Division Street','S1 4GE','2017-01-10'),(55,'Tesco Superstore Nottingham Central','East Midlands','13 Angel Row','NG1 6HL','2016-02-27'),(56,'Tesco Extra London East Central','London','99 Whitechapel Road','E1 1DT','2013-08-04'),(57,'Tesco Express Glasgow Central','Scotland','8 Buchanan Street','G1 3LB','2020-10-18'),(58,'Tesco Superstore Manchester North','North West','52 Cheetham Hill Road','M8 8BB','2017-08-19'),(59,'Tesco Extra Birmingham North Central','West Midlands','66 Soho Road','B21 9DP','2014-03-21');
/*!40000 ALTER TABLE `stores` ENABLE KEYS */;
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
