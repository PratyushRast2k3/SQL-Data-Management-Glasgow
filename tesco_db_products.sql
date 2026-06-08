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
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `prod_id` int NOT NULL AUTO_INCREMENT,
  `prod_name` varchar(100) NOT NULL,
  `category` varchar(50) NOT NULL,
  `brand` varchar(50) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `is_active` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`prod_id`),
  KEY `idx_category_products` (`category`),
  CONSTRAINT `check_unit_price_positive` CHECK ((`unit_price` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=66 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'Semi-Skimmed Milk 2L','Dairy','Tesco',1.20,1),(2,'Wholemeal Bread 800g','Bakery','Tesco',1.00,1),(3,'Free Range Eggs 12pk','Dairy','Tesco Finest',2.50,1),(4,'Bananas 1kg','Produce','Tesco',0.90,1),(5,'Chicken Breast 500g','Meat','Tesco',3.75,1),(6,'Orange Juice 1L','Drinks','Tesco',1.50,1),(7,'Strawberry Yogurt 4pk','Dairy','Tesco',2.00,1),(8,'Cheddar Cheese 400g','Dairy','Tesco',3.00,1),(9,'Frozen Pizza Margherita','Frozen','Tesco',2.80,1),(10,'Salted Crisps 150g','Snacks','Tesco',1.20,1),(11,'Beef Mince 500g','Meat','Tesco',4.20,1),(12,'Green Apples 1kg','Produce','Tesco',1.40,1),(13,'Tomatoes 1kg','Produce','Tesco',1.30,1),(14,'Pasta Fusilli 1kg','Pantry','Tesco',1.10,1),(15,'Basmati Rice 5kg','Pantry','Tesco',6.50,1),(16,'Olive Oil 1L','Pantry','Tesco Finest',4.00,1),(17,'Tuna Chunks 4pk','Canned','Tesco',3.20,1),(18,'Sweet Corn 2pk','Canned','Tesco',1.10,1),(19,'Baked Beans 415g','Canned','Tesco',0.55,1),(20,'Whole Chicken 1.2kg','Meat','Tesco',4.80,1),(21,'Ham Slices 300g','Deli','Tesco',2.40,1),(22,'Salmon Fillets 300g','Seafood','Tesco Finest',5.20,1),(23,'Fish Fingers 20pk','Frozen','Tesco',2.10,1),(24,'Vanilla Ice Cream 1L','Frozen','Tesco',2.50,1),(25,'Margarine 500g','Dairy','Tesco',1.20,1),(26,'Brown Bread 800g','Bakery','Tesco',1.10,1),(27,'Croissants 6pk','Bakery','Tesco',1.80,1),(28,'Chocolate Cookies 200g','Snacks','Tesco',1.50,1),(29,'Salted Peanuts 300g','Snacks','Tesco',1.10,1),(30,'Tortilla Wraps 8pk','Bakery','Tesco',1.50,1),(31,'Shampoo 400ml','Beauty','Tesco',2.30,1),(32,'Conditioner 400ml','Beauty','Tesco',2.30,1),(33,'Toilet Roll 9pk','Household','Tesco',3.20,1),(34,'Kitchen Towels 4pk','Household','Tesco',2.80,1),(35,'Laundry Detergent 2L','Household','Tesco',5.60,1),(36,'Toothpaste 100ml','Health','Tesco',1.10,1),(37,'Hand Wash 500ml','Health','Tesco',1.20,1),(38,'Shower Gel 500ml','Beauty','Tesco',1.50,1),(39,'Baby Wipes 72pk','Baby','Tesco',0.95,1),(40,'Baby Diapers Size 3','Baby','Tesco',4.50,1),(41,'Mineral Water 1.5L','Drinks','Tesco',0.60,1),(42,'Cola Drink 2L','Drinks','Tesco',1.00,1),(43,'Energy Drink 500ml','Drinks','Tesco',1.20,1),(44,'Coffee Powder 200g','Pantry','Tesco Finest',3.80,1),(45,'Tea Bags 80pk','Pantry','Tesco',2.30,1),(46,'Sugar 1kg','Pantry','Tesco',1.00,1),(47,'Salt 1kg','Pantry','Tesco',0.70,1),(48,'Pepper Powder 100g','Pantry','Tesco',1.40,1),(49,'Ketchup 500g','Pantry','Tesco',1.10,1),(50,'Mayonnaise 500g','Pantry','Tesco',1.60,1),(51,'Frozen Peas 1kg','Frozen','Tesco',1.20,1),(52,'Frozen Chips 1.5kg','Frozen','Tesco',2.00,1),(53,'Cereal Cornflakes 500g','Breakfast','Tesco',1.30,1),(54,'Oats 1kg','Breakfast','Tesco',1.10,1),(55,'Honey 340g','Pantry','Tesco Finest',3.00,1),(56,'Jam Strawberry 300g','Pantry','Tesco',1.30,1),(57,'Chewing Gum 10pk','Snacks','Tesco',0.90,1),(58,'Dark Chocolate 100g','Snacks','Tesco Finest',1.80,1),(59,'Sparkling Water 1.5L','Drinks','Tesco',0.55,1),(60,'Granola Bars 6pk','Snacks','Tesco',1.50,1),(61,'Porridge sachets 10pk','Breakfast','Tesco',2.00,1),(62,'Gluten-Free Bread 400g','Bakery','Tesco',2.40,1),(63,'Raspberry Yogurt 4pk','Dairy','Tesco',2.00,1),(64,'BBQ Sauce 500g','Pantry','Tesco',1.70,1),(65,'Frozen Mixed Vegetables 1kg','Frozen','Tesco',1.40,1);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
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
