-- MySQL dump 10.13  Distrib 8.0.45, for Linux (x86_64)
--
-- Host: localhost    Database: turkey_cities_districts_neighborhoods
-- ------------------------------------------------------
-- Server version	8.0.45-0ubuntu0.24.04.1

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

--
-- Table structure for table `cities`
--

DROP TABLE IF EXISTS `cities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cities` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `city_name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=82 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ayhan baris 2021';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cities`
--

LOCK TABLES `cities` WRITE;
/*!40000 ALTER TABLE `cities` DISABLE KEYS */;
INSERT INTO `cities` VALUES (1,'Adana'),(2,'Adıyaman'),(3,'Afyonkarahisar'),(4,'Ağrı'),(5,'Aksaray'),(6,'Amasya'),(7,'Ankara'),(8,'Antalya'),(9,'Ardahan'),(10,'Artvin'),(11,'Aydın'),(12,'Balıkesir'),(13,'Bartın'),(14,'Batman'),(15,'Bayburt'),(16,'Bilecik'),(17,'Bingöl'),(18,'Bitlis'),(19,'Bolu'),(20,'Burdur'),(21,'Bursa'),(22,'Çanakkale'),(23,'Çankırı'),(24,'Çorum'),(25,'Denizli'),(26,'Diyarbakır'),(27,'Düzce'),(28,'Edirne'),(29,'Elazığ'),(30,'Erzincan'),(31,'Erzurum'),(32,'Eskişehir'),(33,'Gaziantep'),(34,'Giresun'),(35,'Gümüşhane'),(36,'Hakkari'),(37,'Hatay'),(38,'Iğdır'),(39,'Isparta'),(40,'İstanbul'),(41,'İzmir'),(42,'Kahramanmaraş'),(43,'Karabük'),(44,'Karaman'),(45,'Kars'),(46,'Kastamonu'),(47,'Kayseri'),(48,'Kırıkkale'),(49,'Kırklareli'),(50,'Kırşehir'),(51,'Kilis'),(52,'Kocaeli'),(53,'Konya'),(54,'Kütahya'),(55,'Malatya'),(56,'Manisa'),(57,'Mardin'),(58,'Mersin'),(59,'Muğla'),(60,'Muş'),(61,'Nevşehir'),(62,'Niğde'),(63,'Ordu'),(64,'Osmaniye'),(65,'Rize'),(66,'Sakarya'),(67,'Samsun'),(68,'Siirt'),(69,'Sinop'),(70,'Sivas'),(71,'Şanlıurfa'),(72,'Şırnak'),(73,'Tekirdağ'),(74,'Tokat'),(75,'Trabzon'),(76,'Tunceli'),(77,'Uşak'),(78,'Van'),(79,'Yalova'),(80,'Yozgat'),(81,'Zonguldak');
/*!40000 ALTER TABLE `cities` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-08  6:51:17
