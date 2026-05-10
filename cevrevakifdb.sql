CREATE DATABASE  IF NOT EXISTS `cevrevakifdb` /*!40100 DEFAULT CHARACTER SET latin1 */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `cevrevakifdb`;
-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: cevrevakifdb
-- ------------------------------------------------------
-- Server version	8.4.6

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
-- Table structure for table `bagislar`
--

DROP TABLE IF EXISTS `bagislar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bagislar` (
  `bagisID` int NOT NULL AUTO_INCREMENT,
  `bagisMiktari` decimal(10,2) DEFAULT NULL,
  `bagisTarihi` date DEFAULT NULL,
  `uyeID` int DEFAULT NULL,
  PRIMARY KEY (`bagisID`),
  KEY `fk_uyeID_bagislar` (`uyeID`),
  CONSTRAINT `fk_uyeID_bagislar` FOREIGN KEY (`uyeID`) REFERENCES `uyeler` (`uyeID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bagislar`
--

LOCK TABLES `bagislar` WRITE;
/*!40000 ALTER TABLE `bagislar` DISABLE KEYS */;
INSERT INTO `bagislar` VALUES (1,1000.00,'2023-02-01',1),(2,25000.50,'2023-04-05',2),(3,5000.00,'2023-06-10',3),(4,50000.00,'2023-09-20',4),(5,7500.25,'2024-01-30',5),(6,1500.00,'2024-03-15',6),(7,3000.00,'2024-05-25',7),(8,1000.00,'2023-06-10',3),(9,500.00,'2025-12-14',11),(10,900.00,'2025-12-14',12),(11,900.00,'2025-12-15',11),(12,10000.00,'2025-12-15',11),(14,5.00,'2025-12-17',15),(15,300.00,'2025-12-18',11),(16,10000.00,'2025-12-18',11),(17,100.00,'2025-12-21',17);
/*!40000 ALTER TABLE `bagislar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `etkinlik_konum`
--

DROP TABLE IF EXISTS `etkinlik_konum`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `etkinlik_konum` (
  `etkinlikID` int NOT NULL,
  `konumID` int NOT NULL,
  PRIMARY KEY (`etkinlikID`,`konumID`),
  KEY `fk_konumID_etkinlik_konum` (`konumID`),
  CONSTRAINT `fk_etkinlikID_etkinlik_konum` FOREIGN KEY (`etkinlikID`) REFERENCES `etkinlikler` (`etkinlikID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_konumID_etkinlik_konum` FOREIGN KEY (`konumID`) REFERENCES `konum` (`konumID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `etkinlik_konum`
--

LOCK TABLES `etkinlik_konum` WRITE;
/*!40000 ALTER TABLE `etkinlik_konum` DISABLE KEYS */;
INSERT INTO `etkinlik_konum` VALUES (6,1),(3,2),(4,3),(2,4),(1,5),(5,5),(7,5),(8,6);
/*!40000 ALTER TABLE `etkinlik_konum` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `etkinlikler`
--

DROP TABLE IF EXISTS `etkinlikler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `etkinlikler` (
  `etkinlikID` int NOT NULL AUTO_INCREMENT,
  `etkinlikAdi` varchar(150) NOT NULL,
  `basTarih` date NOT NULL,
  `bitTarih` date NOT NULL,
  PRIMARY KEY (`etkinlikID`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `etkinlikler`
--

LOCK TABLES `etkinlikler` WRITE;
/*!40000 ALTER TABLE `etkinlikler` DISABLE KEYS */;
INSERT INTO `etkinlikler` VALUES (1,'Surdurulebilir Yasam Semineri','2024-11-15','2024-11-15'),(2,'Besiktas Fidan Dikimi','2024-12-05','2024-12-05'),(3,'Kizilay Atik Toplama','2025-01-10','2025-01-20'),(4,'Deniz Kirliligi Farkindalik Yuruyusu','2025-03-22','2025-03-22'),(5,'Su Yonetimi Calistayi','2025-05-01','2025-05-02'),(6,'Besiktas Sahil Temizligi','2025-06-15','2025-06-15'),(7,'Gonullu Oryantasyon Egitimi','2025-07-20','2025-07-20'),(8,'Belgrad Ormani Doga Yuruyusu','2025-08-03','2025-08-03');
/*!40000 ALTER TABLE `etkinlikler` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `etkinliktur`
--

DROP TABLE IF EXISTS `etkinliktur`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `etkinliktur` (
  `etkinlikID` int NOT NULL,
  `turID` int NOT NULL,
  PRIMARY KEY (`etkinlikID`,`turID`),
  KEY `fk_turID_etkinlikTur` (`turID`),
  CONSTRAINT `fk_etkinlikID_etkinlikTur` FOREIGN KEY (`etkinlikID`) REFERENCES `etkinlikler` (`etkinlikID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_turID_etkinlikTur` FOREIGN KEY (`turID`) REFERENCES `tur` (`turID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `etkinliktur`
--

LOCK TABLES `etkinliktur` WRITE;
/*!40000 ALTER TABLE `etkinliktur` DISABLE KEYS */;
INSERT INTO `etkinliktur` VALUES (1,1),(2,2),(3,3),(6,3),(4,4);
/*!40000 ALTER TABLE `etkinliktur` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `katilim`
--

DROP TABLE IF EXISTS `katilim`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `katilim` (
  `uyeID` int NOT NULL,
  `etkinlikID` int NOT NULL,
  PRIMARY KEY (`uyeID`,`etkinlikID`),
  KEY `fk_etkinlikID_etkinlik` (`etkinlikID`),
  CONSTRAINT `fk_etkinlikID_etkinlik` FOREIGN KEY (`etkinlikID`) REFERENCES `etkinlikler` (`etkinlikID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_uyeID_uyeler` FOREIGN KEY (`uyeID`) REFERENCES `uyeler` (`uyeID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `katilim`
--

LOCK TABLES `katilim` WRITE;
/*!40000 ALTER TABLE `katilim` DISABLE KEYS */;
INSERT INTO `katilim` VALUES (1,1),(5,1),(3,2),(15,2),(2,3),(11,3),(4,4),(17,4),(7,5),(11,5),(12,5),(17,5),(6,6),(8,7),(11,7),(11,8);
/*!40000 ALTER TABLE `katilim` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `konum`
--

DROP TABLE IF EXISTS `konum`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `konum` (
  `konumID` int NOT NULL AUTO_INCREMENT,
  `konumAd` varchar(100) NOT NULL,
  `KonumAdres` varchar(255) NOT NULL,
  PRIMARY KEY (`konumID`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `konum`
--

LOCK TABLES `konum` WRITE;
/*!40000 ALTER TABLE `konum` DISABLE KEYS */;
INSERT INTO `konum` VALUES (1,'Istanbul Besiktas Merkez','Barbaros Bulvari No:100, Besiktas, Istanbul'),(2,'Ankara Kizilay Konferans Salonu','Ataturk Bulvari No:50, Kizilay, Ankara'),(3,'Izmir Goztepe Sahil','Mithatpasa Caddesi No:250, Goztepe, Izmir'),(4,'Agaclandirma Alani - Polonezkoy','Polonezkoy Yolu, Istanbul'),(5,'Seminer Salonu - Vakif Merkezi','Vakif Caddesi No:1, Merkez, Istanbul'),(6,'Doga Yuruyus Parkuru - Belgrad Ormani','Neset Suyu Mevkii, Istanbul');
/*!40000 ALTER TABLE `konum` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `proje_konum`
--

DROP TABLE IF EXISTS `proje_konum`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `proje_konum` (
  `konumID` int NOT NULL,
  `projeID` int NOT NULL,
  PRIMARY KEY (`konumID`,`projeID`),
  KEY `fk_projeID_proje_konum` (`projeID`),
  CONSTRAINT `fk_konumID_proje_konum` FOREIGN KEY (`konumID`) REFERENCES `konum` (`konumID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_projeID_proje_konum` FOREIGN KEY (`projeID`) REFERENCES `projeler` (`projeID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proje_konum`
--

LOCK TABLES `proje_konum` WRITE;
/*!40000 ALTER TABLE `proje_konum` DISABLE KEYS */;
INSERT INTO `proje_konum` VALUES (4,1),(2,2),(1,3),(5,4),(3,5);
/*!40000 ALTER TABLE `proje_konum` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `proje_yetkili`
--

DROP TABLE IF EXISTS `proje_yetkili`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `proje_yetkili` (
  `projeID` int NOT NULL,
  `yetkiliID` int NOT NULL,
  PRIMARY KEY (`projeID`,`yetkiliID`),
  KEY `fk_yetkili_ID` (`yetkiliID`),
  CONSTRAINT `fk_projeID` FOREIGN KEY (`projeID`) REFERENCES `projeler` (`projeID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_yetkili_ID` FOREIGN KEY (`yetkiliID`) REFERENCES `yetkililer` (`yetkiliID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proje_yetkili`
--

LOCK TABLES `proje_yetkili` WRITE;
/*!40000 ALTER TABLE `proje_yetkili` DISABLE KEYS */;
INSERT INTO `proje_yetkili` VALUES (1,1),(2,1),(4,5),(5,5),(3,6),(4,6);
/*!40000 ALTER TABLE `proje_yetkili` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `projeler`
--

DROP TABLE IF EXISTS `projeler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `projeler` (
  `projeID` int NOT NULL AUTO_INCREMENT,
  `projeAd` varchar(100) NOT NULL,
  `projeAciklama` varchar(250) NOT NULL,
  `basTarih` date NOT NULL,
  `bitTarih` date NOT NULL,
  PRIMARY KEY (`projeID`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `projeler`
--

LOCK TABLES `projeler` WRITE;
/*!40000 ALTER TABLE `projeler` DISABLE KEYS */;
INSERT INTO `projeler` VALUES (1,'Yesil Gelecek Projesi','Sehirlerdeki yesil alanlari artirmaya yonelik uzun soluklu bir proje.','2023-01-01','2025-12-31'),(2,'Su Kaynaklarini Koruma','Yerel su kaynaklarinin temizligini ve surdurulebilirligini saglamayi amaclar.','2023-05-15','2024-11-30'),(3,'Atik Yonetimi Bilinclendirme','Hane halki ve isletmelerde dogru atik ayristirma bilincini olusturma.','2024-03-01','2024-10-30'),(4,'Gunes Enerjisi Cozumleri','Yerel topluluklara yenilenebilir enerji cozumleri sunma pilot projesi.','2024-06-01','2025-06-01'),(5,'Deniz Temizligi Hareketi','Kiyi ve deniz yuzeyi temizligini iceren acil mudhale projesi.','2024-09-01','2024-12-31');
/*!40000 ALTER TABLE `projeler` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tur`
--

DROP TABLE IF EXISTS `tur`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tur` (
  `turID` int NOT NULL AUTO_INCREMENT,
  `turAd` varchar(150) NOT NULL,
  PRIMARY KEY (`turID`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tur`
--

LOCK TABLES `tur` WRITE;
/*!40000 ALTER TABLE `tur` DISABLE KEYS */;
INSERT INTO `tur` VALUES (1,'Seminer'),(2,'Fidan Dikimi'),(3,'Temizlik Kampanyasi'),(4,'Farkindalik Yuruyusu');
/*!40000 ALTER TABLE `tur` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `uyeler`
--

DROP TABLE IF EXISTS `uyeler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `uyeler` (
  `uyeID` int NOT NULL AUTO_INCREMENT,
  `uyeAd` varchar(100) NOT NULL,
  `uyeSoyad` varchar(100) NOT NULL,
  `uyeDogumTarih` date NOT NULL,
  `uyeTC` char(11) NOT NULL,
  `uyeTel` varchar(50) NOT NULL,
  `uyeEmail` varchar(100) NOT NULL,
  `kullaniciSifre` varchar(100) NOT NULL DEFAULT '12345',
  `uyelikTarihi` date NOT NULL,
  PRIMARY KEY (`uyeID`),
  UNIQUE KEY `uyeTC` (`uyeTC`),
  UNIQUE KEY `uyeTel` (`uyeTel`),
  UNIQUE KEY `uyeEmail` (`uyeEmail`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `uyeler`
--

LOCK TABLES `uyeler` WRITE;
/*!40000 ALTER TABLE `uyeler` DISABLE KEYS */;
INSERT INTO `uyeler` VALUES (1,'Elif','Yilmaz','1995-05-15','11111111111','5051111111','elif.yilmaz@mail.com','12345','2023-01-10'),(2,'Ahmet','Kaya','1988-11-23','22222222222','5322222222','ahmet.kaya@mail.com','12345','2023-03-20'),(3,'Zeynep','Demir','2001-07-01','33333333333','5443333333','zeynep.demir@mail.com','12345','2023-05-01'),(4,'Mehmet','Sahin','1976-02-10','44444444444','5554444444','mehmet.sahin@mail.com','12345','2023-08-15'),(5,'Aysee','Ozturk','1990-09-28','55555555555','5075555555','ayse.ozturk@mail.com','12345','2023-10-05'),(6,'Burak','Aslan','1985-04-12','66666666666','5426666666','burak.aslan@mail.com','12345','2024-01-25'),(7,'Cansu','Guler','1993-01-05','77777777777','5337777777','cansu.guler@mail.com','12345','2024-02-14'),(8,'Deniz','Celik','1998-12-30','88888888888','5548888888','deniz.celik@mail.com','12345','2024-03-10'),(9,'Emre','Acar','1980-06-18','99999999999','541999999','emre.acar@mail.com','12345','2024-04-01'),(10,'Fatma','Yildirim','1996-03-22','10000000000','5060000000','fatma.yildirim@mail.com','12345','2024-05-12'),(11,'Eren','Yakut','2006-02-09','12345678902','05362726241','example@mail.com','12345','2025-12-14'),(12,'Kerem','Yakut','2001-06-07','33366699911','1234567866','example2@gmail.com','12345','2025-12-14'),(13,'gogo','yilmaz','2005-02-03','12345678906','9294194149','gogo@mail.com','12345','2025-12-15'),(15,'babu','BAB','2000-02-02','1231486858','2414141414','bab@mail.com','bab','2025-12-17'),(16,'Serdar','Yakut','1980-02-03','124256234','12345','037287346','serdar@mail.com','2025-12-21'),(17,'Yakut','Yilmaz','1990-02-03','12345678904','13142555214','a@mail.com','12345','2025-12-21');
/*!40000 ALTER TABLE `uyeler` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yetkili_etkinlik`
--

DROP TABLE IF EXISTS `yetkili_etkinlik`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `yetkili_etkinlik` (
  `etkinlikID` int NOT NULL,
  `yetkiliID` int NOT NULL,
  PRIMARY KEY (`etkinlikID`,`yetkiliID`),
  KEY `fk_yetkiliID` (`yetkiliID`),
  CONSTRAINT `fk_etkinlikID` FOREIGN KEY (`etkinlikID`) REFERENCES `etkinlikler` (`etkinlikID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_yetkiliID` FOREIGN KEY (`yetkiliID`) REFERENCES `yetkililer` (`yetkiliID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yetkili_etkinlik`
--

LOCK TABLES `yetkili_etkinlik` WRITE;
/*!40000 ALTER TABLE `yetkili_etkinlik` DISABLE KEYS */;
INSERT INTO `yetkili_etkinlik` VALUES (1,2),(3,2),(5,2),(2,5),(4,7);
/*!40000 ALTER TABLE `yetkili_etkinlik` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yetkililer`
--

DROP TABLE IF EXISTS `yetkililer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `yetkililer` (
  `yetkiliID` int NOT NULL AUTO_INCREMENT,
  `yetkiliAd` varchar(50) NOT NULL,
  `yetkiliSoyad` varchar(50) NOT NULL,
  `pozisyon` varchar(50) NOT NULL,
  `yetkiliTC` char(11) NOT NULL,
  `maas` decimal(10,2) NOT NULL,
  `yetkiliTel` varchar(15) NOT NULL,
  `yetkiliEmail` varchar(100) NOT NULL,
  `kullaniciSifre` varchar(100) NOT NULL DEFAULT '12345',
  `yetkiliDogumT` date NOT NULL,
  `girisTarihi` date NOT NULL,
  PRIMARY KEY (`yetkiliID`),
  UNIQUE KEY `yetkiliTC` (`yetkiliTC`),
  UNIQUE KEY `yetkiliTel` (`yetkiliTel`),
  UNIQUE KEY `yetkiliEmail` (`yetkiliEmail`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yetkililer`
--

LOCK TABLES `yetkililer` WRITE;
/*!40000 ALTER TABLE `yetkililer` DISABLE KEYS */;
INSERT INTO `yetkililer` VALUES (1,'Ali','Korkmaz','Proje Koordinatoru','12345678901',15000.00,'5301112233','ali.korkmaz@vakif.org','12345','1985-07-20','2020-09-01'),(2,'Selin','Ozdemir','Etkinlik Yoneticisi','23456789012',12000.00,'5402223344','selin.ozdemir@vakif.org','12345','1992-04-10','2021-03-15'),(3,'Can','Aksoy','Finans Sorumlusu','34567890123',13500.00,'5503334455','can.aksoy@vakif.org','12345','1980-01-01','2022-01-20'),(4,'Melis','Tunc','Iletisim Uzmani','45678901234',11000.00,'5384445566','melis.tunc@vakif.org','12345','1995-10-25','2022-08-01'),(5,'Okan','Gunes','Gonullu Koordinatoru','56789012345',10500.00,'5455556677','okan.gunes@vakif.org','12345','1991-03-03','2023-02-10'),(6,'Pinar','Kara','Proje Asistani','67890123456',9000.00,'5396667788','pinar.kara@vakif.org','12345','1995-04-03','2023-06-05'),(7,'Eren','Dogan','Etkinlik Asistani','78901234567',9500.00,'5527778899','eren.dogan@vakif.org','12345','2000-08-08','2024-01-01'),(8,'Gizem','Bulut','Muhasebe Uzmani','89012345678',14000.00,'5318889900','gizem.bulut@vakif.org','12345','1987-05-19','2021-11-11'),(9,'Hakan','Erdem','IT Destek','90123456789',12500.00,'5439990011','hakan.erdem@vakif.org','12345','1994-02-23','2023-09-01'),(10,'Ipek','Kurt','Hukuk Danismani','01234567890',16000.00,'5000001122','ipek.kurt@vakif.org','12345','1983-12-12','2020-05-01');
/*!40000 ALTER TABLE `yetkililer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'cevrevakifdb'
--

--
-- Dumping routines for database 'cevrevakifdb'
--
/*!50003 DROP PROCEDURE IF EXISTS `sp_basHarfUyeBagisBul` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_basHarfUyeBagisBul`(IN `p_basHarf` CHAR(1))
SELECT u.uyeAd, u.uyeSoyad, SUM(b.bagisMiktari) AS
ToplamBagis
FROM uyeler u
JOIN bagislar b ON u.uyeID = b.uyeID
WHERE u.uyeAd LIKE CONCAT(p_basHarf, '%')
GROUP BY u.uyeID, u.uyeAd, u.uyeSoyad
ORDER BY ToplamBagis DESC ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_etkinlikTurleri` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_etkinlikTurleri`()
SELECT t.turAd, COUNT(et.etkinlikID) AS EtkinlikSayisi
FROM tur t
LEFT JOIN etkinlikTur et ON t.turID = et.turID
GROUP BY t.turAd
ORDER BY EtkinlikSayisi DESC ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_girilenMaastanBuyukYetkililerinProjeleri` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_girilenMaastanBuyukYetkililerinProjeleri`(IN `p_minMaas` DECIMAL(10,2))
SELECT y.yetkiliAd, y.yetkiliSoyad, y.maas, p.projeAd
FROM yetkililer y
JOIN proje_yetkili py ON y.yetkiliID = py.yetkiliID
JOIN projeler p ON py.projeID = p.projeID
WHERE y.maas > p_minMaas
ORDER BY y.maas DESC ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_katilimciSayilari` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_katilimciSayilari`()
SELECT e.etkinlikAdi, COUNT(k.uyeID) AS KatilimciSayisi
FROM etkinlikler e
LEFT JOIN katilim k ON e.etkinlikID = k.etkinlikID
GROUP BY e.etkinlikAdi
ORDER BY KatilimciSayisi DESC, e.etkinlikAdi ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ortUstuMaaslar` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ortUstuMaaslar`()
SELECT yetkiliAd, yetkiliSoyad, pozisyon, maas
FROM yetkililer y
WHERE maas > (SELECT AVG(maas) FROM yetkililer)
ORDER BY maas DESC ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_pozisyondakiYetkililerVeMaaslari` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_pozisyondakiYetkililerVeMaaslari`(IN `p_pozisyon` VARCHAR(50))
SELECT y.pozisyon, COUNT(y.yetkiliID) AS YetkiliSayisi, AVG(y.maas) AS OrtMaas
FROM yetkililer y
WHERE y.pozisyon = p_pozisyon
GROUP BY y.pozisyon ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_projeAdiAra` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_projeAdiAra`(IN `p_yazi` VARCHAR(100))
SELECT p.projeAd, y.yetkiliAd, y.yetkiliSoyad, y.pozisyon
FROM projeler p
JOIN proje_yetkili py ON p.projeID = py.projeID
JOIN yetkililer y ON py.yetkiliID = y.yetkiliID
WHERE p.projeAd LIKE CONCAT('%', p_yazi, '%')
ORDER BY p.projeAd ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_projeKonumlariBasTarihleriDesc` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_projeKonumlariBasTarihleriDesc`()
SELECT p.projeAd AS ProjeAdi, 
p.basTarih AS BaslangicTarihi, 
p.bitTarih AS BitisTarihi, 
k.konumAd AS KonumAdi, 
k.KonumAdres AS KonumAdresi
FROM projeler p
JOIN proje_konum pk ON p.projeID = pk.projeID
JOIN konum k ON pk.konumID = k.konumID
ORDER BY p.basTarih DESC ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_projeKonumVeMaasaGoreYetkiliBul` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_projeKonumVeMaasaGoreYetkiliBul`(IN `p_konumID` INT(11), IN `p_minMaas` DECIMAL(10,2))
SELECT y.yetkiliAd, y.yetkiliSoyad, y.pozisyon, y.maas,
p.projeAd, k.konumAd
FROM yetkililer y
JOIN proje_yetkili py ON y.yetkiliID = py.yetkiliID
JOIN projeler p ON py.projeID = p.projeID
JOIN proje_konum pk ON p.projeID = pk.projeID
JOIN konum k ON pk.konumID = k.konumID
WHERE k.konumID = p_konumID AND y.maas > p_minMaas
ORDER BY y.maas DESC ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_projelerVeYetkilileri` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_projelerVeYetkilileri`()
SELECT p.projeAd, y.yetkiliAd, y.yetkiliSoyad, y.pozisyon
FROM projeler p
JOIN proje_yetkili py ON p.projeID = py.projeID
JOIN yetkililer y ON py.yetkiliID = y.yetkiliID
ORDER BY p.projeAd ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_projeYetkililerininOrtMaasi` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_projeYetkililerininOrtMaasi`(IN `p_projeID` INT(11))
SELECT p.projeAd AS ProjeAdi, ROUND(AVG(y.maas), 2) AS ProjeYetkilileriOrtalamaMaas
FROM projeler p
JOIN proje_yetkili py ON p.projeID = py.projeID
JOIN yetkililer y ON py.yetkiliID = y.yetkiliID
WHERE p.projeID = p_projeID
GROUP BY p.projeAd ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_turuneGoreKacKatilimci` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_turuneGoreKacKatilimci`(IN `p_turAdi` VARCHAR(150))
SELECT t.turAd, COUNT(DISTINCT k.uyeID) AS ToplamKatilimci
FROM tur t
JOIN etkinlikTur et ON t.turID = et.turID
JOIN katilim k ON et.etkinlikID = k.etkinlikID
WHERE t.turAd = p_turAdi
GROUP BY t.turAd ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_uyeBagislariCoktanAza` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_uyeBagislariCoktanAza`()
SELECT u.uyeAd, u.uyeSoyad, SUM(b.bagisMiktari) AS ToplamBagis
FROM uyeler u
JOIN bagislar b ON u.uyeID = b.uyeID
GROUP BY u.uyeID, u.uyeAd, u.uyeSoyad
ORDER BY ToplamBagis DESC ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_verilenMiktarUstuBagiscilar` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_verilenMiktarUstuBagiscilar`(IN `p_minBagisMiktari` DECIMAL(10,2))
SELECT u.uyeAd, u.uyeSoyad, SUM(b.bagisMiktari) AS ToplamBagis
FROM uyeler u
JOIN bagislar b ON u.uyeID = b.uyeID
GROUP BY u.uyeID, u.uyeAd, u.uyeSoyad
HAVING ToplamBagis >= p_minBagisMiktari
ORDER BY ToplamBagis DESC ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_yetkiliKacEtkinlikte` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_yetkiliKacEtkinlikte`(IN `p_yetkiliID` INT(11))
SELECT y.yetkiliAd, y.yetkiliSoyad, COUNT(ye.etkinlikID) AS YonetilenEtkinlikSayisi
FROM yetkililer y
LEFT JOIN yetkili_etkinlik ye ON y.yetkiliID = ye.yetkiliID
WHERE y.yetkiliID = p_yetkiliID
GROUP BY y.yetkiliAd, y.yetkiliSoyad ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-21 20:59:20
