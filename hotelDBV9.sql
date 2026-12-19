CREATE DATABASE  IF NOT EXISTS `hoteldb` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `hoteldb`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: hoteldb
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `ek_hizmet`
--

DROP TABLE IF EXISTS `ek_hizmet`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ek_hizmet` (
  `Ek_hizmet_ID` int NOT NULL AUTO_INCREMENT,
  `Ek_hizmet_ad` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Ek_hizmet_birim_fiyat` decimal(10,2) NOT NULL,
  PRIMARY KEY (`Ek_hizmet_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ek_hizmet`
--

LOCK TABLES `ek_hizmet` WRITE;
/*!40000 ALTER TABLE `ek_hizmet` DISABLE KEYS */;
INSERT INTO `ek_hizmet` VALUES (1,'Kahvalti Tabagi',350.00),(2,'Aksam Yemegi',750.00),(3,'Oda Servisi',250.00),(4,'Havalimani Transferi',1200.00),(5,'Otopark',200.00),(6,'Spa & Masaj',1500.00),(7,'Hamam & Sauna',850.00),(8,'Camasir Yikama',400.00),(9,'Kuru Temizleme',550.00),(10,'Minibar Paketi',450.00);
/*!40000 ALTER TABLE `ek_hizmet` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `islem_log`
--

DROP TABLE IF EXISTS `islem_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `islem_log` (
  `Islem_log_ID` int NOT NULL AUTO_INCREMENT,
  `Islem_log_tablo_adi` varchar(50) NOT NULL,
  `Islem_log_kayit_ID` int NOT NULL,
  `Islem_log_islem_turu` varchar(20) NOT NULL,
  `Islem_log_islem_zamani` datetime NOT NULL,
  `Islem_log_eski_veri` text,
  `Islem_log_yeni_veri` text,
  PRIMARY KEY (`Islem_log_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `islem_log`
--

LOCK TABLES `islem_log` WRITE;
/*!40000 ALTER TABLE `islem_log` DISABLE KEYS */;
INSERT INTO `islem_log` VALUES (1,'rezervasyon',200,'UPDATE','2026-12-05 15:13:12','{\"Oda_ID\": 200, \"Misafir_ID\": 35, \"Rezervasyon_ID\": 200, \"Rezervasyon_durum\": \"Onaylandi\", \"Rezervasyon_kisi_sayisi\": 3, \"Rezervasyon_olusturma_tarihi\": \"2026-11-30\", \"Rezervasyon_planlanan_cikis_tarihi\": \"2026-12-24\", \"Rezervasyon_planlanan_giris_tarihi\": \"2026-12-21\"}','{\"Oda_ID\": 200, \"Misafir_ID\": 35, \"Rezervasyon_ID\": 200, \"Rezervasyon_durum\": \"Iptal\", \"Rezervasyon_kisi_sayisi\": 3, \"Rezervasyon_olusturma_tarihi\": \"2026-11-30\", \"Rezervasyon_planlanan_cikis_tarihi\": \"2026-12-24\", \"Rezervasyon_planlanan_giris_tarihi\": \"2026-12-21\"}'),(6,'rezervasyon',200,'UPDATE','2026-12-05 15:47:39','{\"Oda_ID\": 200, \"Misafir_ID\": 35, \"Rezervasyon_ID\": 200, \"Rezervasyon_durum\": \"Iptal\", \"Rezervasyon_kisi_sayisi\": 3, \"Rezervasyon_olusturma_tarihi\": \"2026-11-30\", \"Rezervasyon_planlanan_cikis_tarihi\": \"2026-12-24\", \"Rezervasyon_planlanan_giris_tarihi\": \"2026-12-21\"}','{\"Oda_ID\": 200, \"Misafir_ID\": 35, \"Rezervasyon_ID\": 200, \"Rezervasyon_durum\": \"Iptal\", \"Rezervasyon_kisi_sayisi\": 3, \"Rezervasyon_olusturma_tarihi\": \"2026-11-30\", \"Rezervasyon_planlanan_cikis_tarihi\": \"2026-12-24\", \"Rezervasyon_planlanan_giris_tarihi\": \"2026-12-21\"}'),(7,'rezervasyon',191,'UPDATE','2026-12-05 16:03:51','{\"Oda_ID\": 191, \"Misafir_ID\": 26, \"Rezervasyon_ID\": 191, \"Rezervasyon_durum\": \"tamamlandi\", \"Rezervasyon_kisi_sayisi\": 1, \"Rezervasyon_olusturma_tarihi\": \"2026-08-21\", \"Rezervasyon_planlanan_cikis_tarihi\": \"2026-09-03\", \"Rezervasyon_planlanan_giris_tarihi\": \"2026-08-31\"}','{\"Oda_ID\": 191, \"Misafir_ID\": 26, \"Rezervasyon_ID\": 191, \"Rezervasyon_durum\": \"tamamlandi\", \"Rezervasyon_kisi_sayisi\": 1, \"Rezervasyon_olusturma_tarihi\": \"2026-08-21\", \"Rezervasyon_planlanan_cikis_tarihi\": \"2026-09-03\", \"Rezervasyon_planlanan_giris_tarihi\": \"2026-08-31\"}'),(8,'odeme',117,'INSERT','2026-12-05 16:03:51',NULL,'{\"Odeme_ID\": 117, \"Odeme_tutar\": 2800.00, \"Konaklama_ID\": 146, \"Odeme_tarihi\": \"2026-12-05\", \"Odeme_odeme_turu\": \"kart\"}'),(9,'rezervasyon',201,'INSERT','2026-12-12 12:40:37',NULL,'{\"Oda_ID\": 2, \"Misafir_ID\": 1, \"Rezervasyon_ID\": 201, \"Rezervasyon_durum\": \"Beklemede\", \"Rezervasyon_kisi_sayisi\": 2, \"Rezervasyon_olusturma_tarihi\": \"2026-12-12\", \"Rezervasyon_planlanan_cikis_tarihi\": \"2027-01-13\", \"Rezervasyon_planlanan_giris_tarihi\": \"2027-01-10\"}'),(10,'rezervasyon',201,'UPDATE','2026-12-12 20:08:15','{\"Oda_ID\": 2, \"Misafir_ID\": 1, \"Rezervasyon_ID\": 201, \"Rezervasyon_durum\": \"Beklemede\", \"Rezervasyon_kisi_sayisi\": 2, \"Rezervasyon_olusturma_tarihi\": \"2026-12-12\", \"Rezervasyon_planlanan_cikis_tarihi\": \"2027-01-13\", \"Rezervasyon_planlanan_giris_tarihi\": \"2027-01-10\"}','{\"Oda_ID\": 2, \"Misafir_ID\": 1, \"Rezervasyon_ID\": 201, \"Rezervasyon_durum\": \"Iptal\", \"Rezervasyon_kisi_sayisi\": 2, \"Rezervasyon_olusturma_tarihi\": \"2026-12-12\", \"Rezervasyon_planlanan_cikis_tarihi\": \"2027-01-13\", \"Rezervasyon_planlanan_giris_tarihi\": \"2027-01-10\"}'),(11,'rezervasyon',197,'UPDATE','2026-12-13 06:22:02','{\"Oda_ID\": 197, \"Misafir_ID\": 32, \"Rezervasyon_ID\": 197, \"Rezervasyon_durum\": \"Beklemede\", \"Rezervasyon_kisi_sayisi\": 4, \"Rezervasyon_olusturma_tarihi\": \"2026-11-27\", \"Rezervasyon_planlanan_cikis_tarihi\": \"2026-12-18\", \"Rezervasyon_planlanan_giris_tarihi\": \"2026-12-15\"}','{\"Oda_ID\": 197, \"Misafir_ID\": 32, \"Rezervasyon_ID\": 197, \"Rezervasyon_durum\": \"Beklemede\", \"Rezervasyon_kisi_sayisi\": 2, \"Rezervasyon_olusturma_tarihi\": \"2026-11-27\", \"Rezervasyon_planlanan_cikis_tarihi\": \"2026-12-18\", \"Rezervasyon_planlanan_giris_tarihi\": \"2026-12-15\"}'),(12,'rezervasyon',202,'INSERT','2026-12-13 06:55:55',NULL,'{\"Oda_ID\": 197, \"Misafir_ID\": 32, \"Rezervasyon_ID\": 202, \"Rezervasyon_durum\": \"Beklemede\", \"Rezervasyon_kisi_sayisi\": 2, \"Rezervasyon_olusturma_tarihi\": \"2026-12-13\", \"Rezervasyon_planlanan_cikis_tarihi\": \"2026-12-20\", \"Rezervasyon_planlanan_giris_tarihi\": \"2026-12-18\"}'),(13,'rezervasyon',202,'UPDATE','2026-12-13 07:02:33','{\"Oda_ID\": 197, \"Misafir_ID\": 32, \"Rezervasyon_ID\": 202, \"Rezervasyon_durum\": \"Beklemede\", \"Rezervasyon_kisi_sayisi\": 2, \"Rezervasyon_olusturma_tarihi\": \"2026-12-13\", \"Rezervasyon_planlanan_cikis_tarihi\": \"2026-12-20\", \"Rezervasyon_planlanan_giris_tarihi\": \"2026-12-18\"}','{\"Oda_ID\": 197, \"Misafir_ID\": 32, \"Rezervasyon_ID\": 202, \"Rezervasyon_durum\": \"Iptal\", \"Rezervasyon_kisi_sayisi\": 2, \"Rezervasyon_olusturma_tarihi\": \"2026-12-13\", \"Rezervasyon_planlanan_cikis_tarihi\": \"2026-12-20\", \"Rezervasyon_planlanan_giris_tarihi\": \"2026-12-18\"}'),(14,'rezervasyon',197,'UPDATE','2026-12-13 07:52:31','{\"Oda_ID\": 197, \"Misafir_ID\": 32, \"Rezervasyon_ID\": 197, \"Rezervasyon_durum\": \"Beklemede\", \"Rezervasyon_kisi_sayisi\": 2, \"Rezervasyon_olusturma_tarihi\": \"2026-11-27\", \"Rezervasyon_planlanan_cikis_tarihi\": \"2026-12-18\", \"Rezervasyon_planlanan_giris_tarihi\": \"2026-12-15\"}','{\"Oda_ID\": 197, \"Misafir_ID\": 32, \"Rezervasyon_ID\": 197, \"Rezervasyon_durum\": \"Onaylandi\", \"Rezervasyon_kisi_sayisi\": 2, \"Rezervasyon_olusturma_tarihi\": \"2026-11-27\", \"Rezervasyon_planlanan_cikis_tarihi\": \"2026-12-18\", \"Rezervasyon_planlanan_giris_tarihi\": \"2026-12-15\"}'),(15,'rezervasyon',197,'UPDATE','2026-12-13 15:21:35','{\"Oda_ID\": 197, \"Misafir_ID\": 32, \"Rezervasyon_ID\": 197, \"Rezervasyon_durum\": \"Onaylandi\", \"Rezervasyon_kisi_sayisi\": 2, \"Rezervasyon_olusturma_tarihi\": \"2026-11-27\", \"Rezervasyon_planlanan_cikis_tarihi\": \"2026-12-18\", \"Rezervasyon_planlanan_giris_tarihi\": \"2026-12-15\"}','{\"Oda_ID\": 197, \"Misafir_ID\": 32, \"Rezervasyon_ID\": 197, \"Rezervasyon_durum\": \"tamamlandi\", \"Rezervasyon_kisi_sayisi\": 2, \"Rezervasyon_olusturma_tarihi\": \"2026-11-27\", \"Rezervasyon_planlanan_cikis_tarihi\": \"2026-12-18\", \"Rezervasyon_planlanan_giris_tarihi\": \"2026-12-15\"}'),(16,'rezervasyon',203,'INSERT','2026-12-13 19:34:31',NULL,'{\"Oda_ID\": 1, \"Misafir_ID\": 31, \"Rezervasyon_ID\": 203, \"Rezervasyon_durum\": \"Beklemede\", \"Rezervasyon_kisi_sayisi\": 1, \"Rezervasyon_olusturma_tarihi\": \"2026-12-13\", \"Rezervasyon_planlanan_cikis_tarihi\": \"2026-12-14\", \"Rezervasyon_planlanan_giris_tarihi\": \"2026-12-13\"}'),(17,'rezervasyon',203,'UPDATE','2026-12-13 19:36:16','{\"Oda_ID\": 1, \"Misafir_ID\": 31, \"Rezervasyon_ID\": 203, \"Rezervasyon_durum\": \"Beklemede\", \"Rezervasyon_kisi_sayisi\": 1, \"Rezervasyon_olusturma_tarihi\": \"2026-12-13\", \"Rezervasyon_planlanan_cikis_tarihi\": \"2026-12-14\", \"Rezervasyon_planlanan_giris_tarihi\": \"2026-12-13\"}','{\"Oda_ID\": 1, \"Misafir_ID\": 31, \"Rezervasyon_ID\": 203, \"Rezervasyon_durum\": \"Onaylandi\", \"Rezervasyon_kisi_sayisi\": 1, \"Rezervasyon_olusturma_tarihi\": \"2026-12-13\", \"Rezervasyon_planlanan_cikis_tarihi\": \"2026-12-14\", \"Rezervasyon_planlanan_giris_tarihi\": \"2026-12-13\"}'),(18,'rezervasyon',203,'UPDATE','2026-12-13 19:48:37','{\"Oda_ID\": 1, \"Misafir_ID\": 31, \"Rezervasyon_ID\": 203, \"Rezervasyon_durum\": \"Onaylandi\", \"Rezervasyon_kisi_sayisi\": 1, \"Rezervasyon_olusturma_tarihi\": \"2026-12-13\", \"Rezervasyon_planlanan_cikis_tarihi\": \"2026-12-14\", \"Rezervasyon_planlanan_giris_tarihi\": \"2026-12-13\"}','{\"Oda_ID\": 1, \"Misafir_ID\": 31, \"Rezervasyon_ID\": 203, \"Rezervasyon_durum\": \"tamamlandi\", \"Rezervasyon_kisi_sayisi\": 1, \"Rezervasyon_olusturma_tarihi\": \"2026-12-13\", \"Rezervasyon_planlanan_cikis_tarihi\": \"2026-12-14\", \"Rezervasyon_planlanan_giris_tarihi\": \"2026-12-13\"}'),(19,'odeme',118,'INSERT','2026-12-14 20:46:56',NULL,'{\"Odeme_ID\": 118, \"Odeme_tutar\": 2230.00, \"Konaklama_ID\": 148, \"Odeme_tarihi\": \"2026-12-14\", \"Odeme_odeme_turu\": \"Nakit\"}'),(20,'rezervasyon',204,'INSERT','2026-12-17 22:11:45',NULL,'{\"Oda_ID\": 187, \"Misafir_ID\": 59, \"Rezervasyon_ID\": 204, \"Rezervasyon_durum\": \"Beklemede\", \"Rezervasyon_kisi_sayisi\": 1, \"Rezervasyon_olusturma_tarihi\": \"2026-12-17\", \"Rezervasyon_planlanan_cikis_tarihi\": \"2027-01-03\", \"Rezervasyon_planlanan_giris_tarihi\": \"2027-01-01\"}'),(21,'rezervasyon',204,'UPDATE','2026-12-18 06:10:53','{\"Oda_ID\": 187, \"Misafir_ID\": 59, \"Rezervasyon_ID\": 204, \"Rezervasyon_durum\": \"Beklemede\", \"Rezervasyon_kisi_sayisi\": 1, \"Rezervasyon_olusturma_tarihi\": \"2026-12-17\", \"Rezervasyon_planlanan_cikis_tarihi\": \"2027-01-03\", \"Rezervasyon_planlanan_giris_tarihi\": \"2027-01-01\"}','{\"Oda_ID\": 187, \"Misafir_ID\": 59, \"Rezervasyon_ID\": 204, \"Rezervasyon_durum\": \"Iptal\", \"Rezervasyon_kisi_sayisi\": 1, \"Rezervasyon_olusturma_tarihi\": \"2026-12-17\", \"Rezervasyon_planlanan_cikis_tarihi\": \"2027-01-03\", \"Rezervasyon_planlanan_giris_tarihi\": \"2027-01-01\"}'),(22,'rezervasyon',205,'INSERT','2026-12-18 16:22:15',NULL,'{\"Oda_ID\": 1, \"Misafir_ID\": 59, \"Rezervasyon_ID\": 205, \"Rezervasyon_durum\": \"Beklemede\", \"Rezervasyon_kisi_sayisi\": 1, \"Rezervasyon_olusturma_tarihi\": \"2026-12-18\", \"Rezervasyon_planlanan_cikis_tarihi\": \"2027-02-03\", \"Rezervasyon_planlanan_giris_tarihi\": \"2027-02-01\"}'),(23,'rezervasyon',205,'UPDATE','2026-12-18 16:24:46','{\"Oda_ID\": 1, \"Misafir_ID\": 59, \"Rezervasyon_ID\": 205, \"Rezervasyon_durum\": \"Beklemede\", \"Rezervasyon_kisi_sayisi\": 1, \"Rezervasyon_olusturma_tarihi\": \"2026-12-18\", \"Rezervasyon_planlanan_cikis_tarihi\": \"2027-02-03\", \"Rezervasyon_planlanan_giris_tarihi\": \"2027-02-01\"}','{\"Oda_ID\": 1, \"Misafir_ID\": 59, \"Rezervasyon_ID\": 205, \"Rezervasyon_durum\": \"Beklemede\", \"Rezervasyon_kisi_sayisi\": 1, \"Rezervasyon_olusturma_tarihi\": \"2026-12-18\", \"Rezervasyon_planlanan_cikis_tarihi\": \"2027-02-06\", \"Rezervasyon_planlanan_giris_tarihi\": \"2027-02-04\"}');
/*!40000 ALTER TABLE `islem_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `konaklama`
--

DROP TABLE IF EXISTS `konaklama`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `konaklama` (
  `Konaklama_ID` int NOT NULL AUTO_INCREMENT,
  `Konaklama_gercek_giris_zamani` datetime NOT NULL,
  `Konaklama_gercek_cikis_zamani` datetime DEFAULT NULL,
  `Rezervasyon_ID` int NOT NULL,
  `checkin_Personel_ID` int NOT NULL,
  `checkout_Personel_ID` int DEFAULT NULL,
  PRIMARY KEY (`Konaklama_ID`),
  UNIQUE KEY `Rezervasyon_ID` (`Rezervasyon_ID`),
  KEY `FK_Konaklama_Checkin_Personel` (`checkin_Personel_ID`),
  KEY `FK_Konaklama_Checkout_Personel` (`checkout_Personel_ID`),
  CONSTRAINT `FK_Konaklama_Checkin_Personel` FOREIGN KEY (`checkin_Personel_ID`) REFERENCES `personel` (`Personel_ID`),
  CONSTRAINT `FK_Konaklama_Checkout_Personel` FOREIGN KEY (`checkout_Personel_ID`) REFERENCES `personel` (`Personel_ID`),
  CONSTRAINT `FK_Konaklama_Rezervasyon` FOREIGN KEY (`Rezervasyon_ID`) REFERENCES `rezervasyon` (`Rezervasyon_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=149 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `konaklama`
--

LOCK TABLES `konaklama` WRITE;
/*!40000 ALTER TABLE `konaklama` DISABLE KEYS */;
INSERT INTO `konaklama` VALUES (1,'2026-01-10 14:05:00','2026-01-13 10:40:00',1,4,5),(2,'2026-01-12 14:20:00','2026-01-14 11:10:00',2,5,7),(3,'2026-01-15 15:00:00','2026-01-18 10:15:00',3,7,11),(4,'2026-01-18 13:50:00','2026-01-20 11:30:00',4,11,13),(5,'2026-01-20 14:15:00','2026-01-23 09:55:00',5,13,15),(6,'2026-01-22 14:40:00','2026-01-24 11:05:00',6,15,17),(7,'2026-01-25 15:10:00','2026-01-28 10:50:00',7,17,19),(8,'2026-02-01 14:00:00','2026-02-04 11:20:00',9,19,22),(9,'2026-02-03 14:30:00','2026-02-06 10:35:00',10,22,25),(10,'2026-02-05 13:45:00','2026-02-07 11:15:00',11,25,4),(11,'2026-02-08 14:25:00','2026-02-11 10:45:00',12,4,5),(12,'2026-02-12 14:10:00','2026-02-15 11:00:00',14,5,7),(13,'2026-02-14 15:05:00','2026-02-17 10:20:00',15,7,11),(14,'2026-02-16 14:00:00','2026-02-18 11:25:00',16,11,13),(15,'2026-02-18 14:35:00','2026-02-21 10:10:00',17,13,15),(16,'2026-02-20 13:55:00','2026-02-23 11:40:00',18,15,17),(17,'2026-02-22 14:15:00','2026-02-25 10:50:00',19,17,19),(18,'2026-02-24 14:45:00','2026-02-27 11:10:00',20,19,22),(19,'2026-03-01 14:05:00','2026-03-03 10:30:00',21,22,25),(20,'2026-03-03 14:20:00','2026-03-06 11:15:00',22,25,4),(21,'2026-03-07 15:00:00','2026-03-10 10:25:00',24,4,5),(22,'2026-03-09 14:10:00','2026-03-12 11:05:00',25,5,7),(23,'2026-03-11 13:50:00','2026-03-13 11:30:00',26,7,11),(24,'2026-03-14 14:30:00','2026-03-17 10:40:00',27,11,13),(25,'2026-03-16 14:00:00','2026-03-19 11:20:00',28,13,15),(26,'2026-03-18 14:25:00','2026-03-20 10:55:00',29,15,17),(27,'2026-03-20 15:10:00','2026-03-23 11:00:00',30,17,19),(28,'2026-03-22 14:15:00','2026-03-25 10:15:00',31,19,22),(29,'2026-03-26 14:05:00','2026-03-29 11:35:00',33,22,25),(30,'2026-03-28 14:40:00','2026-03-31 10:45:00',34,25,4),(31,'2026-04-01 14:00:00','2026-04-04 11:10:00',35,4,5),(32,'2026-04-03 13:55:00','2026-04-05 10:30:00',36,5,7),(33,'2026-04-05 14:30:00','2026-04-08 11:25:00',37,7,11),(34,'2026-04-07 14:10:00','2026-04-10 10:50:00',38,11,13),(35,'2026-04-09 14:20:00','2026-04-12 11:05:00',39,13,15),(36,'2026-04-11 15:00:00','2026-04-14 10:20:00',40,15,17),(37,'2026-04-13 14:05:00','2026-04-15 11:15:00',41,17,19),(38,'2026-04-17 14:25:00','2026-04-20 10:40:00',43,19,22),(39,'2026-04-19 14:15:00','2026-04-22 11:30:00',44,22,25),(40,'2026-04-21 13:50:00','2026-04-24 10:10:00',45,25,4),(41,'2026-04-23 14:35:00','2026-04-26 11:20:00',46,4,5),(42,'2026-04-25 14:00:00','2026-04-28 10:55:00',47,5,7),(43,'2026-04-27 14:45:00','2026-04-30 11:00:00',48,7,11),(44,'2026-05-01 14:10:00','2026-05-04 10:35:00',49,11,13),(45,'2026-05-03 15:05:00','2026-05-06 11:40:00',50,13,15),(46,'2026-05-05 14:00:00','2026-05-07 10:15:00',51,15,17),(47,'2026-05-07 14:20:00','2026-05-10 11:10:00',52,17,19),(48,'2026-05-11 14:30:00','2026-05-14 10:45:00',54,19,22),(49,'2026-05-13 14:15:00','2026-05-16 11:25:00',55,22,25),(50,'2026-05-15 13:55:00','2026-05-17 10:30:00',56,25,4),(51,'2026-05-17 14:40:00','2026-05-20 11:05:00',57,4,5),(52,'2026-05-19 14:05:00','2026-05-22 10:50:00',58,5,7),(53,'2026-05-21 14:25:00','2026-05-24 11:15:00',59,7,11),(54,'2026-05-23 15:00:00','2026-05-26 10:20:00',60,11,13),(55,'2026-05-25 14:10:00','2026-05-27 11:30:00',61,13,15),(56,'2026-05-29 14:20:00','2026-06-01 10:40:00',63,15,17),(57,'2026-06-01 14:00:00','2026-06-04 11:10:00',64,17,19),(58,'2026-06-03 14:35:00','2026-06-06 10:25:00',65,19,22),(59,'2026-06-05 14:15:00','2026-06-08 11:05:00',66,22,25),(60,'2026-06-07 13:50:00','2026-06-10 11:35:00',67,25,4),(61,'2026-06-09 14:30:00','2026-06-12 10:45:00',68,4,5),(62,'2026-06-11 14:05:00','2026-06-14 11:15:00',69,5,7),(63,'2026-06-13 15:10:00','2026-06-16 10:30:00',70,7,11),(64,'2026-06-15 14:25:00','2026-06-18 11:20:00',71,11,13),(65,'2026-06-19 14:00:00','2026-06-22 10:50:00',73,13,15),(66,'2026-06-21 14:40:00','2026-06-24 11:00:00',74,15,17),(67,'2026-06-23 14:10:00','2026-06-26 10:15:00',75,17,19),(68,'2026-06-25 13:55:00','2026-06-28 11:25:00',76,19,22),(69,'2026-06-27 14:30:00','2026-06-30 10:35:00',77,22,25),(70,'2026-06-29 14:20:00','2026-07-02 11:10:00',78,25,4),(71,'2026-07-01 14:05:00','2026-07-04 10:45:00',79,4,5),(72,'2026-07-03 15:00:00','2026-07-06 11:30:00',80,5,7),(73,'2026-07-05 14:15:00','2026-07-08 10:20:00',81,7,11),(74,'2026-07-09 14:25:00','2026-07-12 11:05:00',83,11,13),(75,'2026-07-11 14:00:00','2026-07-14 10:55:00',84,13,15),(76,'2026-07-13 14:35:00','2026-07-16 11:15:00',85,15,17),(77,'2026-07-15 13:50:00','2026-07-18 10:40:00',86,17,19),(78,'2026-07-17 14:10:00','2026-07-20 11:20:00',87,19,22),(79,'2026-07-19 14:45:00','2026-07-22 10:30:00',88,22,25),(80,'2026-07-21 14:05:00','2026-07-24 11:00:00',89,25,4),(81,'2026-07-23 15:05:00','2026-07-26 10:50:00',90,4,5),(82,'2026-07-25 14:20:00','2026-07-28 11:10:00',91,5,7),(83,'2026-07-29 14:00:00','2026-08-01 10:25:00',93,7,11),(84,'2026-07-31 14:30:00','2026-08-03 11:35:00',94,11,13),(85,'2026-08-02 14:15:00','2026-08-05 10:15:00',95,13,15),(86,'2026-08-04 13:55:00','2026-08-07 11:20:00',96,15,17),(87,'2026-08-06 14:25:00','2026-08-09 10:45:00',97,17,19),(88,'2026-08-08 14:40:00','2026-08-11 11:05:00',98,19,22),(89,'2026-08-10 14:05:00','2026-08-13 10:30:00',99,22,25),(90,'2026-08-12 15:00:00','2026-08-15 11:15:00',100,25,4),(91,'2026-08-14 14:10:00','2026-08-17 10:55:00',101,4,5),(92,'2026-08-18 14:20:00','2026-08-21 11:25:00',103,5,7),(93,'2026-08-20 14:00:00','2026-08-23 10:20:00',104,7,11),(94,'2026-08-22 14:35:00','2026-08-25 11:10:00',105,11,13),(95,'2026-08-24 13:50:00','2026-08-27 10:40:00',106,13,15),(96,'2026-08-26 14:15:00','2026-08-29 11:30:00',107,15,17),(97,'2026-08-28 14:45:00','2026-08-31 10:15:00',108,17,19),(98,'2026-08-30 14:05:00','2026-09-02 11:05:00',109,19,22),(99,'2026-09-01 15:10:00','2026-09-04 10:50:00',110,22,25),(100,'2026-09-03 14:25:00','2026-09-06 11:20:00',111,25,4),(101,'2026-09-07 14:00:00','2026-09-10 10:35:00',113,4,5),(102,'2026-09-09 14:30:00','2026-09-12 11:15:00',114,5,7),(103,'2026-09-11 14:10:00','2026-09-14 10:25:00',115,7,11),(104,'2026-09-13 13:55:00','2026-09-16 11:30:00',116,11,13),(105,'2026-09-15 14:20:00','2026-09-18 10:45:00',117,13,15),(106,'2026-09-17 14:40:00','2026-09-20 11:00:00',118,15,17),(107,'2026-09-19 14:05:00','2026-09-22 10:20:00',119,17,19),(108,'2026-09-21 15:00:00','2026-09-24 11:10:00',120,19,22),(109,'2026-09-23 14:15:00','2026-09-26 10:55:00',121,22,25),(110,'2026-09-27 14:35:00','2026-09-30 11:25:00',123,25,4),(111,'2026-09-29 14:00:00','2026-10-02 10:30:00',124,4,5),(112,'2026-10-01 14:25:00','2026-10-04 11:15:00',125,5,7),(113,'2026-10-03 13:50:00','2026-10-06 10:40:00',126,7,11),(114,'2026-10-05 14:10:00','2026-10-08 11:35:00',127,11,13),(115,'2026-10-07 14:45:00','2026-10-10 10:15:00',128,13,15),(116,'2026-10-09 14:05:00','2026-10-12 11:05:00',129,15,17),(117,'2026-10-11 15:05:00','2026-10-14 10:50:00',130,17,19),(118,'2026-10-13 14:20:00','2026-10-16 11:20:00',131,19,22),(119,'2026-10-17 14:00:00','2026-10-20 10:25:00',133,22,25),(120,'2026-10-19 14:30:00','2026-10-22 11:10:00',134,25,4),(121,'2026-10-21 14:15:00','2026-10-24 10:45:00',135,4,5),(122,'2026-10-23 13:55:00','2026-10-26 11:30:00',136,5,7),(123,'2026-10-25 14:25:00','2026-10-28 10:30:00',137,7,11),(124,'2026-10-27 14:40:00','2026-10-30 11:15:00',138,11,13),(125,'2026-10-29 14:05:00','2026-11-01 10:20:00',139,13,15),(126,'2026-10-31 15:00:00','2026-11-03 11:05:00',140,15,17),(127,'2026-11-02 14:10:00','2026-11-05 10:50:00',141,17,19),(128,'2026-11-06 14:20:00','2026-11-09 11:25:00',143,19,22),(129,'2026-11-08 14:00:00','2026-11-11 10:35:00',144,22,25),(130,'2026-11-10 14:35:00','2026-11-13 11:10:00',145,25,4),(131,'2026-11-12 13:50:00','2026-11-15 10:15:00',146,4,5),(132,'2026-11-14 14:15:00','2026-11-17 11:30:00',147,5,7),(133,'2026-11-16 14:45:00','2026-11-19 10:40:00',148,7,11),(134,'2026-11-18 14:05:00','2026-11-21 11:00:00',149,11,13),(135,'2026-11-20 15:10:00','2026-11-23 10:25:00',150,13,15),(136,'2026-11-22 14:25:00','2026-11-25 11:15:00',151,15,17),(137,'2026-11-26 14:00:00','2026-11-29 10:50:00',153,17,19),(138,'2026-11-28 14:30:00','2026-12-01 11:20:00',154,19,22),(139,'2026-08-17 14:10:00','2026-08-20 10:30:00',184,22,25),(140,'2026-08-19 14:20:00','2026-08-22 11:05:00',185,25,4),(141,'2026-08-21 14:05:00','2026-08-24 10:45:00',186,4,5),(142,'2026-08-23 15:00:00','2026-08-26 11:15:00',187,5,7),(143,'2026-08-25 14:15:00','2026-08-28 10:20:00',188,7,11),(144,'2026-08-27 13:55:00','2026-08-30 11:30:00',189,11,13),(145,'2026-08-29 14:30:00','2026-09-01 10:40:00',190,13,15),(146,'2026-08-31 14:25:00','2026-12-05 16:03:51',191,15,1),(147,'2026-12-13 15:19:36','2026-12-13 15:21:35',197,4,5),(148,'2026-12-13 19:37:33','2026-12-13 19:48:38',203,4,5);
/*!40000 ALTER TABLE `konaklama` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `TRG_Konaklama_Oda_Dolu` AFTER INSERT ON `konaklama` FOR EACH ROW BEGIN
	UPDATE oda AS o
	INNER JOIN rezervasyon AS r
		ON r.Oda_ID = o.Oda_ID
        SET o.Oda_durum = 'Dolu'
        WHERE r.Rezervasyon_ID = NEW.Rezervasyon_ID;
        
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `TRG_Konaklama_Oda_Temizlikte` AFTER UPDATE ON `konaklama` FOR EACH ROW BEGIN
	IF OLD.Konaklama_gercek_cikis_zamani IS NULL
	AND NEW.Konaklama_gercek_cikis_zamani IS NOT NULL THEN

	UPDATE oda AS o
    INNER JOIN rezervasyon AS r
		ON r.Oda_ID = o.Oda_ID
        SET o.Oda_durum = 'Temizlikte'
        WHERE r.Rezervasyon_ID = NEW.Rezervasyon_ID;
    
END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `konaklama_hizmeti`
--

DROP TABLE IF EXISTS `konaklama_hizmeti`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `konaklama_hizmeti` (
  `Konaklama_hizmeti_ID` int NOT NULL AUTO_INCREMENT,
  `Konaklama_hizmeti_adet` int NOT NULL,
  `Konaklama_hizmeti_tarih` date NOT NULL,
  `Konaklama_ID` int NOT NULL,
  `Ek_hizmet_ID` int NOT NULL,
  PRIMARY KEY (`Konaklama_hizmeti_ID`),
  KEY `FK_Konaklama_hizmeti_Konaklama_ID` (`Konaklama_ID`),
  KEY `FK_Konaklama_hizmeti_Ek_hizmet_ID` (`Ek_hizmet_ID`),
  CONSTRAINT `FK_Konaklama_hizmeti_Ek_hizmet_ID` FOREIGN KEY (`Ek_hizmet_ID`) REFERENCES `ek_hizmet` (`Ek_hizmet_ID`),
  CONSTRAINT `FK_Konaklama_hizmeti_Konaklama_ID` FOREIGN KEY (`Konaklama_ID`) REFERENCES `konaklama` (`Konaklama_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=141 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `konaklama_hizmeti`
--

LOCK TABLES `konaklama_hizmeti` WRITE;
/*!40000 ALTER TABLE `konaklama_hizmeti` DISABLE KEYS */;
INSERT INTO `konaklama_hizmeti` VALUES (1,2,'2026-01-11',1,1),(2,1,'2026-01-12',1,4),(3,1,'2026-01-13',2,2),(4,3,'2026-01-16',3,1),(5,2,'2026-01-17',3,5),(6,2,'2026-01-19',4,3),(7,2,'2026-01-21',5,1),(8,1,'2026-01-22',5,8),(9,1,'2026-01-23',6,6),(10,4,'2026-01-26',7,1),(11,2,'2026-01-27',7,2),(12,2,'2026-02-02',8,3),(13,3,'2026-02-04',9,1),(14,1,'2026-02-05',9,7),(15,1,'2026-02-06',10,4),(16,2,'2026-02-09',11,2),(17,2,'2026-02-10',11,9),(18,3,'2026-02-13',12,1),(19,2,'2026-02-15',13,5),(20,1,'2026-02-16',13,10),(21,1,'2026-02-17',14,3),(22,4,'2026-02-19',15,1),(23,2,'2026-02-20',15,2),(24,2,'2026-02-21',16,6),(25,2,'2026-02-23',17,4),(26,1,'2026-02-24',17,8),(27,3,'2026-02-25',18,1),(28,1,'2026-03-02',19,3),(29,2,'2026-03-04',20,2),(30,2,'2026-03-05',20,7),(31,3,'2026-03-08',21,1),(32,2,'2026-03-10',22,5),(33,1,'2026-03-11',22,9),(34,1,'2026-03-12',23,4),(35,4,'2026-03-15',24,1),(36,2,'2026-03-16',24,10),(37,2,'2026-03-17',25,2),(38,2,'2026-03-19',26,3),(39,3,'2026-03-21',27,1),(40,1,'2026-03-22',27,6),(41,1,'2026-03-23',28,8),(42,2,'2026-03-27',29,2),(43,3,'2026-03-29',30,1),(44,2,'2026-03-30',30,4),(45,2,'2026-04-02',31,5),(46,1,'2026-04-04',32,3),(47,4,'2026-04-06',33,1),(48,2,'2026-04-07',33,7),(49,2,'2026-04-08',34,2),(50,2,'2026-04-10',35,9),(51,3,'2026-04-12',36,1),(52,1,'2026-04-13',36,10),(53,1,'2026-04-14',37,4),(54,2,'2026-04-18',38,2),(55,3,'2026-04-20',39,1),(56,2,'2026-04-21',39,6),(57,2,'2026-04-22',40,3),(58,1,'2026-04-24',41,8),(59,4,'2026-04-26',42,1),(60,2,'2026-04-28',43,5),(61,2,'2026-05-02',44,2),(62,1,'2026-05-03',44,4),(63,3,'2026-05-04',45,1),(64,1,'2026-05-06',46,7),(65,2,'2026-05-08',47,2),(66,3,'2026-05-12',48,1),(67,2,'2026-05-13',48,9),(68,2,'2026-05-14',49,3),(69,1,'2026-05-16',50,10),(70,4,'2026-05-18',51,1),(71,2,'2026-05-20',52,2),(72,2,'2026-05-22',53,5),(73,1,'2026-05-23',53,6),(74,3,'2026-05-24',54,1),(75,1,'2026-05-26',55,4),(76,2,'2026-05-30',56,2),(77,3,'2026-06-02',57,1),(78,2,'2026-06-03',57,8),(79,2,'2026-06-04',58,3),(80,1,'2026-06-06',59,7),(81,4,'2026-06-08',60,1),(82,2,'2026-06-10',61,2),(83,2,'2026-06-12',62,5),(84,3,'2026-06-14',63,1),(85,1,'2026-06-15',63,9),(86,1,'2026-06-16',64,4),(87,2,'2026-06-20',65,2),(88,3,'2026-06-22',66,1),(89,2,'2026-06-24',67,3),(90,1,'2026-06-26',68,10),(91,4,'2026-06-28',69,1),(92,2,'2026-06-30',70,2),(93,2,'2026-07-02',71,6),(94,3,'2026-07-04',72,1),(95,1,'2026-07-06',73,5),(96,2,'2026-07-10',74,2),(97,3,'2026-07-12',75,1),(98,2,'2026-07-14',76,4),(99,1,'2026-07-16',77,8),(100,4,'2026-07-18',78,1),(101,2,'2026-07-20',79,2),(102,2,'2026-07-22',80,3),(103,3,'2026-07-24',81,1),(104,1,'2026-07-26',82,7),(105,2,'2026-07-30',83,2),(106,3,'2026-08-01',84,1),(107,2,'2026-08-03',85,5),(108,1,'2026-08-05',86,9),(109,4,'2026-08-07',87,1),(110,2,'2026-08-09',88,2),(111,2,'2026-08-11',89,4),(112,3,'2026-08-13',90,1),(113,1,'2026-08-15',91,10),(114,2,'2026-08-19',92,2),(115,3,'2026-08-21',93,1),(116,2,'2026-08-23',94,3),(117,1,'2026-08-25',95,6),(118,4,'2026-08-27',96,1),(119,2,'2026-08-29',97,2),(120,2,'2026-08-31',98,5),(121,3,'2026-09-02',99,1),(122,1,'2026-09-04',100,8),(123,2,'2026-09-08',101,2),(124,3,'2026-09-10',102,1),(125,2,'2026-09-12',103,4),(126,1,'2026-09-14',104,7),(127,4,'2026-09-16',105,1),(128,2,'2026-09-18',106,2),(129,2,'2026-09-20',107,3),(130,3,'2026-09-22',108,1),(131,1,'2026-09-24',109,9),(132,2,'2026-09-28',110,2),(133,3,'2026-09-30',111,1),(134,2,'2026-10-02',112,5),(135,1,'2026-10-04',113,10),(136,4,'2026-10-06',114,1),(137,2,'2026-10-08',115,2),(138,2,'2026-10-10',116,4),(139,3,'2026-10-12',117,1),(140,1,'2026-12-13',148,3);
/*!40000 ALTER TABLE `konaklama_hizmeti` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kullanici`
--

DROP TABLE IF EXISTS `kullanici`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kullanici` (
  `Kullanici_ID` int NOT NULL AUTO_INCREMENT,
  `Kullanici_adi` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Kullanici_sifre_hash` varchar(255) NOT NULL,
  `Kullanici_rol` varchar(30) NOT NULL,
  `Misafir_ID` int DEFAULT NULL,
  `Personel_ID` int DEFAULT NULL,
  PRIMARY KEY (`Kullanici_ID`),
  UNIQUE KEY `Kullanici_adi` (`Kullanici_adi`),
  UNIQUE KEY `Misafir_ID` (`Misafir_ID`),
  UNIQUE KEY `Personel_ID` (`Personel_ID`),
  CONSTRAINT `FK_Kullanici_Misafir` FOREIGN KEY (`Misafir_ID`) REFERENCES `misafir` (`Misafir_ID`),
  CONSTRAINT `FK_Kullanici_Personel` FOREIGN KEY (`Personel_ID`) REFERENCES `personel` (`Personel_ID`),
  CONSTRAINT `CHK_Kullanici_Bir_Profil` CHECK (((`Misafir_ID` is null) or (`Personel_ID` is null)))
) ENGINE=InnoDB AUTO_INCREMENT=83 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kullanici`
--

LOCK TABLES `kullanici` WRITE;
/*!40000 ALTER TABLE `kullanici` DISABLE KEYS */;
INSERT INTO `kullanici` VALUES (1,'khoder.alkhal','$2a$10$kPTcHiA8oaNxr/XV6z6LveLsU/HOBAI3E480eitLmLv5qnlwyOVXq','Yonetici',NULL,1),(2,'abdulkadir.elhamed','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Yonetici',NULL,2),(3,'mehmet.alp','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Yonetici',NULL,3),(4,'yasin.uzun','$2a$10$Ro8yftJlDe.5qK3sbohCD.Y9T6rjVObcpqpRR9Nt.XfNVjxhD.7kK','Resepsiyon',NULL,4),(5,'muhammet.eren','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Resepsiyon',NULL,5),(6,'yusuf.isci','$2a$10$TKIiavIFl8AUksDJyQ5oSeciwPPYYk0AFZBQvyYfs.UNNh8A9ae5y','Kat Gorevlisi',NULL,6),(7,'sude.karadag','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Resepsiyon',NULL,7),(8,'sahil.sezgin','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Kat Gorevlisi',NULL,8),(9,'ibrahim.kaya','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Kat Gorevlisi',NULL,9),(10,'ibrahim.almohammad','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Kat Gorevlisi',NULL,10),(11,'emre.yildirim','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Resepsiyon',NULL,11),(12,'deniz.aydin','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Kat Gorevlisi',NULL,12),(13,'mert.sahin','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Resepsiyon',NULL,13),(14,'ece.kilic','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Kat Gorevlisi',NULL,14),(15,'kaan.polat','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Resepsiyon',NULL,15),(16,'selin.aksoy','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Kat Gorevlisi',NULL,16),(17,'tarik.gunes','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Resepsiyon',NULL,17),(18,'buse.turan','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Kat Gorevlisi',NULL,18),(19,'onur.aslan','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Resepsiyon',NULL,19),(20,'dilara.kurt','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Kat Gorevlisi',NULL,20),(21,'hakan.tekin','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Kat Gorevlisi',NULL,21),(22,'melisa.cakir','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Resepsiyon',NULL,22),(23,'arda.yavuz','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Kat Gorevlisi',NULL,23),(24,'irem.korkmaz','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Kat Gorevlisi',NULL,24),(25,'kerem.ozdemir','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Resepsiyon',NULL,25),(26,'hakan.aydin','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',1,NULL),(27,'rifat.benveniste','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',2,NULL),(28,'esma.ulutas','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',3,NULL),(29,'sefa.aras','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',4,NULL),(30,'elif.aras','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',5,NULL),(31,'deniz.karahan01','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',6,NULL),(32,'selin.yildiz02','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',7,NULL),(33,'emre.acikgoz03','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',8,NULL),(34,'cansu.bulut04','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',9,NULL),(35,'kaan.ergin05','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',10,NULL),(36,'zeynep.sarikaya06','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',11,NULL),(37,'mert.kalkan07','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',12,NULL),(38,'irem.duman08','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',13,NULL),(39,'burak.gunduz09','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',14,NULL),(40,'elif.keskin10','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',15,NULL),(41,'tolga.tasci11','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',16,NULL),(42,'buse.acar12','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',17,NULL),(43,'hakan.sonmez13','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',18,NULL),(44,'melisa.ucar14','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',19,NULL),(45,'cem.bayraktar15','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',20,NULL),(46,'ece.altun16','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',21,NULL),(47,'koray.celikten17','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',22,NULL),(48,'duygu.kaplan18','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',23,NULL),(49,'oguz.turhan19','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',24,NULL),(50,'gizem.sevinc20','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',25,NULL),(51,'baris.eroglu21','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',26,NULL),(52,'nisa.yilmaz22','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',27,NULL),(53,'umut.ozcan23','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',28,NULL),(54,'pinar.kaya24','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',29,NULL),(55,'serkan.demirci25','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',30,NULL),(56,'asli.sahin26','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',31,NULL),(57,'yigit.aydin27','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',32,NULL),(58,'seda.arslan28','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',33,NULL),(59,'tuna.kilic29','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',34,NULL),(60,'ipek.polat30','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',35,NULL),(61,'kadir.aksoy31','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',36,NULL),(62,'bahar.gunes32','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',37,NULL),(63,'eren.turan33','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',38,NULL),(64,'merve.aslan34','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',39,NULL),(65,'alper.kurt35','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',40,NULL),(66,'ceren.tekin36','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',41,NULL),(67,'batuhan.cakir37','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',42,NULL),(68,'yagmur.yavuz38','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',43,NULL),(69,'volkan.korkmaz39','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',44,NULL),(70,'dilan.ozdemir40','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',45,NULL),(71,'furkan.dogan41','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',46,NULL),(72,'hande.ozturk42','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',47,NULL),(73,'sinan.cetin43','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',48,NULL),(74,'tugce.yildirim44','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',49,NULL),(75,'berk.aydin45','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',50,NULL),(76,'sude.kaya46','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',51,NULL),(77,'arda.karahan47','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',52,NULL),(78,'nazli.bulut48','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',53,NULL),(79,'kubilay.duman49','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',54,NULL),(80,'eda.keskin50','$2b$10$8K1p/a0dL1LXMw7.5h8eOu9v2m3n4o5p6q7r8s9t0u1v2w3x4y5z6','Misafir',55,NULL),(81,'test.misafir2026','$2a$10$dBorz7IluX/SgH1/b9ZCCukLeiYoTJaHj.tGDGwbGFlhSnD8veaY6','Misafir',58,NULL),(82,'misafir.kendiKayit2026','$2a$10$/KVik0t2LOabTMLx5FeU6.P5oPsarvrbD6WremKc2/XSWfXztXA2K','Misafir',59,NULL);
/*!40000 ALTER TABLE `kullanici` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `misafir`
--

DROP TABLE IF EXISTS `misafir`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `misafir` (
  `Misafir_ID` int NOT NULL AUTO_INCREMENT,
  `Misafir_ad` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Misafir_soyad` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Misafir_tc_pasaport_no` varchar(20) NOT NULL,
  `Misafir_telefon` varchar(20) NOT NULL,
  `Misafir_eposta` varchar(150) NOT NULL,
  `Misafir_dogum_tarihi` date NOT NULL,
  PRIMARY KEY (`Misafir_ID`),
  UNIQUE KEY `Misafir_tc_pasaport_no` (`Misafir_tc_pasaport_no`)
) ENGINE=InnoDB AUTO_INCREMENT=60 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `misafir`
--

LOCK TABLES `misafir` WRITE;
/*!40000 ALTER TABLE `misafir` DISABLE KEYS */;
INSERT INTO `misafir` VALUES (1,'Hakan','Aydin','36471829501','05327184920','hakan.aydin.vip@Gmail.com','1980-05-12'),(2,'Rifat','Benveniste','47582910612','05338295031','rifat.benveniste@Gmail.com','1975-09-24'),(3,'Esma','Ulutas','58693021723','05359306142','esma.ulutas@Gmail.com','1992-03-18'),(4,'Sefa','Aras','69704132834','05360417253','sefa.aras@Gmail.com','1989-11-02'),(5,'Elif','Aras','70815243945','05371528364','elif.aras@Gmail.com','1994-07-15'),(6,'Deniz','Karahan','10482917360','05324189012','deniz.karahan01@Gmail.com','1994-03-14'),(7,'Selin','Yildiz','21948573620','05335192834','selin.yildiz02@Gmail.com','1998-07-22'),(8,'Emre','Acikgoz','34819274650','05356201948','emre.acikgoz03@Gmail.com','1991-11-05'),(9,'Cansu','Bulut','45920183740','05367310852','cansu.bulut04@Gmail.com','2001-01-19'),(10,'Kaan','Ergin','56102938470','05378429761','kaan.ergin05@Gmail.com','1989-06-30'),(11,'Zeynep','Sarikaya','67213049580','05389538670','zeynep.sarikaya06@Gmail.com','1996-09-12'),(12,'Mert','Kalkan','78324150690','05391647589','mert.kalkan07@Gmail.com','1987-12-03'),(13,'Irem','Duman','89435261700','05412756498','irem.duman08@Gmail.com','2000-04-27'),(14,'Burak','Gunduz','11223344556','05423865317','burak.gunduz09@Gmail.com','1993-08-15'),(15,'Elif','Keskin','22334455667','05434974226','elif.keskin10@Gmail.com','1997-02-09'),(16,'Tolga','Tasci','33445566778','05445083135','tolga.tasci11@Gmail.com','1985-10-21'),(17,'Buse','Acar','44556677889','05456192044','buse.acar12@Gmail.com','1999-05-11'),(18,'Hakan','Sonmez','55667788990','05467201953','hakan.sonmez13@Gmail.com','1988-01-28'),(19,'Melisa','Ucar','66778899001','05478310862','melisa.ucar14@Gmail.com','2002-11-17'),(20,'Cem','Bayraktar','77889900112','05489429771','cem.bayraktar15@Gmail.com','1990-07-04'),(21,'Ece','Altun','88990011223','05491538680','ece.altun16@Gmail.com','1995-12-19'),(22,'Koray','Celikten','99001122334','05512647599','koray.celikten17@Gmail.com','1986-03-08'),(23,'Duygu','Kaplan','10293847562','05523756408','duygu.kaplan18@Gmail.com','1992-09-25'),(24,'Oguz','Turhan','20394857663','05534865317','oguz.turhan19@Gmail.com','1984-05-14'),(25,'Gizem','Sevinc','30495867764','05545974226','gizem.sevinc20@Gmail.com','2001-08-02'),(26,'Baris','Eroglu','40596877865','05556083135','baris.eroglu21@Gmail.com','1994-11-30'),(27,'Nisa','Yilmaz','50697887966','05057192044','nisa.yilmaz22@Gmail.com','1998-06-18'),(28,'Umut','Ozcan','60798897067','05068201953','umut.ozcan23@Gmail.com','1989-10-09'),(29,'Pinar','Kaya','70899807168','05079310862','pinar.kaya24@Gmail.com','1996-01-23'),(30,'Serkan','Demirci','80990817269','05310429771','serkan.demirci25@Gmail.com','1983-04-12'),(31,'Asli','Sahin','91091827370','05321538680','asli.sahin26@Gmail.com','2000-12-27'),(32,'Yigit','Aydin','12131415161','05332647599','yigit.aydin27@Gmail.com','1991-02-16'),(33,'Seda','Arslan','13141516172','05343756408','seda.arslan28@Gmail.com','1995-07-08'),(34,'Tuna','Kilic','14151617183','05354865317','tuna.kilic29@Gmail.com','1987-09-19'),(35,'Ipek','Polat','15161718194','05365974226','ipek.polat30@Gmail.com','2002-03-03'),(36,'Kadir','Aksoy','16171819205','05376083135','kadir.aksoy31@Gmail.com','1990-11-11'),(37,'Bahar','Gunes','17181920216','05387192044','bahar.gunes32@Gmail.com','1997-05-29'),(38,'Eren','Turan','18192021227','05398201953','eren.turan33@Gmail.com','1992-08-14'),(39,'Merve','Aslan','19202122238','05419310862','merve.aslan34@Gmail.com','1999-01-07'),(40,'Alper','Kurt','20212223249','05420429771','alper.kurt35@Gmail.com','1986-06-21'),(41,'Ceren','Tekin','21222324250','05431538680','ceren.tekin36@Gmail.com','2001-10-15'),(42,'Batuhan','Cakir','22232425261','05442647599','batuhan.cakir37@Gmail.com','1993-04-01'),(43,'Yagmur','Yavuz','23242526272','05453756408','yagmur.yavuz38@Gmail.com','1996-12-10'),(44,'Volkan','Korkmaz','24252627283','05464865317','volkan.korkmaz39@Gmail.com','1985-02-24'),(45,'Dilan','Ozdemir','25262728294','05475974226','dilan.ozdemir40@Gmail.com','2000-09-06'),(46,'Furkan','Dogan','26272829305','05486083135','furkan.dogan41@Gmail.com','1994-11-18'),(47,'Hande','Ozturk','27282930316','05497192044','hande.ozturk42@Gmail.com','1998-03-27'),(48,'Sinan','Cetin','28293031327','05518201953','sinan.cetin43@Gmail.com','1988-07-13'),(49,'Tugce','Yildirim','29303132338','05529310862','tugce.yildirim44@Gmail.com','2002-05-02'),(50,'Berk','Aydin','30313233349','05530429771','berk.aydin45@Gmail.com','1991-10-29'),(51,'Sude','Kaya','31323334350','05541538680','sude.kaya46@Gmail.com','1997-06-11'),(52,'Arda','Karahan','32333435361','05552647599','arda.karahan47@Gmail.com','1995-01-20'),(53,'Nazli','Bulut','33343536372','05053756408','nazli.bulut48@Gmail.com','2001-08-28'),(54,'Kubilay','Duman','34353637383','05064865317','kubilay.duman49@Gmail.com','1987-12-07'),(55,'Eda','Keskin','35363738394','05075974226','eda.keskin50@Gmail.com','1993-05-16'),(58,'Test','Misafir','TEST-2026-001','05550000001','test.misafir2026@example.com','1995-05-10'),(59,'Deniz','Kaya','TEST-PASS-2026-001','+90 555 000 0000','deniz.kaya@example.com','1995-06-15');
/*!40000 ALTER TABLE `misafir` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oda`
--

DROP TABLE IF EXISTS `oda`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `oda` (
  `Oda_ID` int NOT NULL AUTO_INCREMENT,
  `Oda_oda_numarasi` varchar(4) NOT NULL,
  `Oda_kat` int NOT NULL,
  `Oda_durum` enum('Bos','Dolu','Temizlikte','Bakimda') NOT NULL,
  `Oda_tipi_ID` int NOT NULL,
  PRIMARY KEY (`Oda_ID`),
  UNIQUE KEY `Oda_oda_numarasi` (`Oda_oda_numarasi`),
  KEY `FK_Oda_Oda_tipi_ID` (`Oda_tipi_ID`),
  CONSTRAINT `FK_Oda_Oda_tipi_ID` FOREIGN KEY (`Oda_tipi_ID`) REFERENCES `oda_tipi` (`Oda_tipi_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=206 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oda`
--

LOCK TABLES `oda` WRITE;
/*!40000 ALTER TABLE `oda` DISABLE KEYS */;
INSERT INTO `oda` VALUES (1,'100',1,'Bos',1),(2,'101',1,'Bos',2),(3,'102',1,'Dolu',3),(4,'103',1,'Bos',4),(5,'104',1,'Bos',5),(6,'105',1,'Bos',6),(7,'106',1,'Bakimda',7),(8,'107',1,'Dolu',8),(9,'108',1,'Bos',9),(10,'109',1,'Bos',10),(11,'110',1,'Bos',1),(12,'111',1,'Temizlikte',2),(13,'112',1,'Bos',3),(14,'113',1,'Dolu',4),(15,'114',1,'Bos',5),(16,'115',1,'Bakimda',6),(17,'116',1,'Bos',7),(18,'117',1,'Bos',8),(19,'118',1,'Dolu',9),(20,'119',1,'Temizlikte',10),(21,'120',1,'Bos',1),(22,'121',1,'Bos',2),(23,'122',1,'Bos',3),(24,'123',1,'Bakimda',4),(25,'124',1,'Dolu',5),(26,'125',1,'Bos',6),(27,'126',1,'Bos',7),(28,'127',1,'Temizlikte',8),(29,'128',1,'Bos',9),(30,'129',1,'Bos',10),(31,'130',1,'Bos',1),(32,'131',1,'Dolu',2),(33,'132',1,'Bakimda',3),(34,'133',1,'Bos',4),(35,'134',1,'Bos',5),(36,'135',1,'Temizlikte',6),(37,'136',1,'Bos',7),(38,'137',1,'Bos',8),(39,'138',1,'Dolu',9),(40,'139',1,'Bos',10),(41,'140',1,'Bos',1),(42,'141',1,'Bakimda',2),(43,'142',1,'Temizlikte',3),(44,'143',1,'Bos',4),(45,'144',1,'Dolu',5),(46,'145',1,'Bos',6),(47,'146',1,'Bos',7),(48,'147',1,'Bos',8),(49,'148',1,'Bos',9),(50,'149',1,'Temizlikte',10),(51,'150',2,'Bos',1),(52,'151',2,'Dolu',2),(53,'152',2,'Bos',3),(54,'153',2,'Bakimda',4),(55,'154',2,'Temizlikte',5),(56,'155',2,'Bos',6),(57,'156',2,'Bos',7),(58,'157',2,'Bos',8),(59,'158',2,'Dolu',9),(60,'159',2,'Bos',10),(61,'160',2,'Bos',1),(62,'161',2,'Temizlikte',2),(63,'162',2,'Bakimda',3),(64,'163',2,'Bos',4),(65,'164',2,'Dolu',5),(66,'165',2,'Bos',6),(67,'166',2,'Bos',7),(68,'167',2,'Bos',8),(69,'168',2,'Temizlikte',9),(70,'169',2,'Bos',10),(71,'170',2,'Bos',1),(72,'171',2,'Dolu',2),(73,'172',2,'Bakimda',3),(74,'173',2,'Bos',4),(75,'174',2,'Bos',5),(76,'175',2,'Temizlikte',6),(77,'176',2,'Bos',7),(78,'177',2,'Bos',8),(79,'178',2,'Dolu',9),(80,'179',2,'Bos',10),(81,'180',2,'Bos',1),(82,'181',2,'Bakimda',2),(83,'182',2,'Temizlikte',3),(84,'183',2,'Bos',4),(85,'184',2,'Bos',5),(86,'185',2,'Dolu',6),(87,'186',2,'Bos',7),(88,'187',2,'Bos',8),(89,'188',2,'Bos',9),(90,'189',2,'Temizlikte',10),(91,'190',2,'Bos',1),(92,'191',2,'Bos',2),(93,'192',2,'Dolu',3),(94,'193',2,'Bakimda',4),(95,'194',2,'Bos',5),(96,'195',2,'Temizlikte',6),(97,'196',2,'Bos',7),(98,'197',2,'Bos',8),(99,'198',2,'Dolu',9),(100,'199',2,'Bos',10),(101,'200',3,'Bos',1),(102,'201',3,'Dolu',2),(103,'202',3,'Bos',3),(104,'203',3,'Bakimda',4),(105,'204',3,'Temizlikte',5),(106,'205',3,'Bos',6),(107,'206',3,'Bos',7),(108,'207',3,'Bos',8),(109,'208',3,'Dolu',9),(110,'209',3,'Bos',10),(111,'210',3,'Bos',1),(112,'211',3,'Temizlikte',2),(113,'212',3,'Bakimda',3),(114,'213',3,'Bos',4),(115,'214',3,'Dolu',5),(116,'215',3,'Bos',6),(117,'216',3,'Bos',7),(118,'217',3,'Bos',8),(119,'218',3,'Temizlikte',9),(120,'219',3,'Bos',10),(121,'220',3,'Bos',1),(122,'221',3,'Dolu',2),(123,'222',3,'Bakimda',3),(124,'223',3,'Bos',4),(125,'224',3,'Bos',5),(126,'225',3,'Temizlikte',6),(127,'226',3,'Bos',7),(128,'227',3,'Bos',8),(129,'228',3,'Dolu',9),(130,'229',3,'Bos',10),(131,'230',3,'Bos',1),(132,'231',3,'Bakimda',2),(133,'232',3,'Temizlikte',3),(134,'233',3,'Bos',4),(135,'234',3,'Bos',5),(136,'235',3,'Dolu',6),(137,'236',3,'Bos',7),(138,'237',3,'Bos',8),(139,'238',3,'Bos',9),(140,'239',3,'Temizlikte',10),(141,'240',3,'Bos',1),(142,'241',3,'Bos',2),(143,'242',3,'Dolu',3),(144,'243',3,'Bakimda',4),(145,'244',3,'Bos',5),(146,'245',3,'Temizlikte',6),(147,'246',3,'Bos',7),(148,'247',3,'Bos',8),(149,'248',3,'Dolu',9),(150,'249',3,'Bos',10),(151,'250',4,'Bos',1),(152,'251',4,'Dolu',2),(153,'252',4,'Bos',3),(154,'253',4,'Bakimda',4),(155,'254',4,'Temizlikte',5),(156,'255',4,'Bos',6),(157,'256',4,'Bos',7),(158,'257',4,'Bos',8),(159,'258',4,'Dolu',9),(160,'259',4,'Bos',10),(161,'260',4,'Bos',1),(162,'261',4,'Temizlikte',2),(163,'262',4,'Bakimda',3),(164,'263',4,'Bos',4),(165,'264',4,'Dolu',5),(166,'265',4,'Bos',6),(167,'266',4,'Bos',7),(168,'267',4,'Bos',8),(169,'268',4,'Temizlikte',9),(170,'269',4,'Bos',10),(171,'270',4,'Bos',1),(172,'271',4,'Dolu',2),(173,'272',4,'Bakimda',3),(174,'273',4,'Bos',4),(175,'274',4,'Bos',5),(176,'275',4,'Temizlikte',6),(177,'276',4,'Bos',7),(178,'277',4,'Bos',8),(179,'278',4,'Dolu',9),(180,'279',4,'Bos',10),(181,'280',4,'Bos',1),(182,'281',4,'Bakimda',2),(183,'282',4,'Temizlikte',3),(184,'283',4,'Bos',4),(185,'284',4,'Bos',5),(186,'285',4,'Dolu',6),(187,'286',4,'Bos',7),(188,'287',4,'Bos',8),(189,'288',4,'Bos',9),(190,'289',4,'Temizlikte',10),(191,'290',4,'Temizlikte',1),(192,'291',4,'Bos',2),(193,'292',4,'Dolu',3),(194,'293',4,'Bakimda',4),(195,'294',4,'Bos',5),(196,'295',4,'Temizlikte',6),(197,'296',4,'Temizlikte',7),(198,'297',4,'Bos',8),(199,'298',4,'Dolu',9),(200,'299',4,'Bos',10);
/*!40000 ALTER TABLE `oda` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oda_tipi`
--

DROP TABLE IF EXISTS `oda_tipi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `oda_tipi` (
  `Oda_tipi_ID` int NOT NULL AUTO_INCREMENT,
  `Oda_tipi_tip_ad` varchar(60) NOT NULL,
  `Oda_tipi_kapasite` int NOT NULL,
  `Oda_tipi_aciklama` text NOT NULL,
  `Oda_tipi_temel_fiyat` decimal(10,2) NOT NULL,
  PRIMARY KEY (`Oda_tipi_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oda_tipi`
--

LOCK TABLES `oda_tipi` WRITE;
/*!40000 ALTER TABLE `oda_tipi` DISABLE KEYS */;
INSERT INTO `oda_tipi` VALUES (1,'Tek Kisilik Manzara Odasi',1,'Tek kisilik konaklamalar icin tasarlanmis, sade, ferah ve keyifli manzaraya bakan ekonomik oda.',1800.00),(2,'Terasli Cift Kisilik Oda',2,'Iki kisilik kullanim sunan, ozel teras alanina ve acik manzaraya sahip konforlu oda.',2950.00),(3,'Aile & Bahce Odasi',4,'Kalabalik aileler icin genis yerlesimli, dogrudan bahce alanina erisimi bulunan ferah aile odasi.',4200.00),(4,'Panoramik Aile Odasi',5,'Yuksek kapasiteli aile yerlesimine uygun, genis acili panoramik manzara sunan ozel oda.',5400.00),(5,'Genis Aile & Teras Suiti',6,'Genis aile veya grup konaklamalari icin oturma alani ve buyuk ozel teras sunan ust segment suit.',7500.00),(6,'Bahceli Cift Kisilik Oda',2,'Iki kisilik konaklama sunan, dogrudan bahceye acilan oturma alanli sakin oda.',3150.00),(7,'Manzarali Uc Kisilik Aile Odasi',3,'Uc kisilik aileler icin duzenlenmis, genis penceresinden acik manzara sunan oda.',4600.00),(8,'Terasli Aile Odasi',4,'Dort kisilik aile yerlesimine uygun, genis ozel terasli ve ferah planli oda.',5850.00),(9,'Panoramik Terasli Cift Kisilik Oda',2,'Iki kisilik ozel konaklama icin tasarlanmis, panoramik manzara ve genis terasli oda.',4900.00),(10,'Kose Manzarali Genis Aile Odasi',6,'Alti kisiye kadar konaklama saglayan, cift cephe manzarali ve genis aile odasi.',8200.00);
/*!40000 ALTER TABLE `oda_tipi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `odeme`
--

DROP TABLE IF EXISTS `odeme`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `odeme` (
  `Odeme_ID` int NOT NULL AUTO_INCREMENT,
  `Odeme_tutar` decimal(10,2) NOT NULL,
  `Odeme_odeme_turu` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Odeme_tarihi` date NOT NULL,
  `Konaklama_ID` int NOT NULL,
  PRIMARY KEY (`Odeme_ID`),
  UNIQUE KEY `Konaklama_ID` (`Konaklama_ID`),
  CONSTRAINT `FK_Odeme_Konaklama_ID` FOREIGN KEY (`Konaklama_ID`) REFERENCES `konaklama` (`Konaklama_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=119 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `odeme`
--

LOCK TABLES `odeme` WRITE;
/*!40000 ALTER TABLE `odeme` DISABLE KEYS */;
INSERT INTO `odeme` VALUES (1,5400.00,'Kredi Karti','2026-01-13',1),(2,3200.00,'Nakit','2026-01-14',2),(3,6850.00,'Kredi Karti','2026-01-18',3),(4,4100.00,'Banka Karti','2026-01-20',4),(5,6200.00,'Kredi Karti','2026-01-23',5),(6,3500.00,'Nakit','2026-01-24',6),(7,7900.00,'Kredi Karti','2026-01-28',7),(8,5750.00,'Banka Karti','2026-02-04',8),(9,6400.00,'Kredi Karti','2026-02-06',9),(10,3600.00,'Nakit','2026-02-07',10),(11,5900.00,'Kredi Karti','2026-02-11',11),(12,6300.00,'Banka Karti','2026-02-15',12),(13,6150.00,'Kredi Karti','2026-02-17',13),(14,3800.00,'Nakit','2026-02-18',14),(15,7600.00,'Kredi Karti','2026-02-21',15),(16,5800.00,'Banka Karti','2026-02-23',16),(17,6250.00,'Kredi Karti','2026-02-25',17),(18,6500.00,'Nakit','2026-02-27',18),(19,4200.00,'Kredi Karti','2026-03-03',19),(20,6900.00,'Banka Karti','2026-03-06',20),(21,7200.00,'Kredi Karti','2026-03-10',21),(22,7100.00,'Nakit','2026-03-12',22),(23,4350.00,'Kredi Karti','2026-03-13',23),(24,8400.00,'Banka Karti','2026-03-17',24),(25,6700.00,'Kredi Karti','2026-03-19',25),(26,4500.00,'Nakit','2026-03-20',26),(27,7350.00,'Kredi Karti','2026-03-23',27),(28,6800.00,'Banka Karti','2026-03-25',28),(29,6950.00,'Kredi Karti','2026-03-29',29),(30,7400.00,'Nakit','2026-03-31',30),(31,7150.00,'Kredi Karti','2026-04-04',31),(32,4600.00,'Banka Karti','2026-04-05',32),(33,8600.00,'Kredi Karti','2026-04-08',33),(34,6850.00,'Nakit','2026-04-10',34),(35,7050.00,'Kredi Karti','2026-04-12',35),(36,7500.00,'Banka Karti','2026-04-14',36),(37,4750.00,'Kredi Karti','2026-04-15',37),(38,6900.00,'Nakit','2026-04-20',38),(39,7450.00,'Kredi Karti','2026-04-22',39),(40,7100.00,'Banka Karti','2026-04-24',40),(41,7250.00,'Kredi Karti','2026-04-26',41),(42,8800.00,'Nakit','2026-04-28',42),(43,7300.00,'Kredi Karti','2026-04-30',43),(44,7150.00,'Banka Karti','2026-05-04',44),(45,7650.00,'Kredi Karti','2026-05-06',45),(46,4800.00,'Nakit','2026-05-07',46),(47,7200.00,'Kredi Karti','2026-05-10',47),(48,7700.00,'Banka Karti','2026-05-14',48),(49,7350.00,'Kredi Karti','2026-05-16',49),(50,4950.00,'Nakit','2026-05-17',50),(51,9100.00,'Kredi Karti','2026-05-20',51),(52,7400.00,'Banka Karti','2026-05-22',52),(53,7550.00,'Kredi Karti','2026-05-24',53),(54,7850.00,'Nakit','2026-05-26',54),(55,5100.00,'Kredi Karti','2026-05-27',55),(56,8900.00,'Banka Karti','2026-06-01',56),(57,9450.00,'Kredi Karti','2026-06-04',57),(58,9200.00,'Nakit','2026-06-06',58),(59,9050.00,'Kredi Karti','2026-06-08',59),(60,10800.00,'Banka Karti','2026-06-10',60),(61,9150.00,'Kredi Karti','2026-06-12',61),(62,9300.00,'Nakit','2026-06-14',62),(63,9650.00,'Kredi Karti','2026-06-16',63),(64,8950.00,'Banka Karti','2026-06-18',64),(65,9250.00,'Kredi Karti','2026-06-22',65),(66,9750.00,'Nakit','2026-06-24',66),(67,9400.00,'Kredi Karti','2026-06-26',67),(68,9100.00,'Banka Karti','2026-06-28',68),(69,11200.00,'Kredi Karti','2026-06-30',69),(70,9350.00,'Nakit','2026-07-02',70),(71,9500.00,'Kredi Karti','2026-07-04',71),(72,9850.00,'Banka Karti','2026-07-06',72),(73,9200.00,'Kredi Karti','2026-07-08',73),(74,9450.00,'Nakit','2026-07-12',74),(75,9900.00,'Kredi Karti','2026-07-14',75),(76,9550.00,'Banka Karti','2026-07-16',76),(77,9300.00,'Kredi Karti','2026-07-18',77),(78,11450.00,'Nakit','2026-07-20',78),(79,9600.00,'Kredi Karti','2026-07-22',79),(80,9700.00,'Banka Karti','2026-07-24',80),(81,10100.00,'Kredi Karti','2026-07-26',81),(82,9400.00,'Nakit','2026-07-28',82),(83,9650.00,'Kredi Karti','2026-08-01',83),(84,10050.00,'Banka Karti','2026-08-03',84),(85,9750.00,'Kredi Karti','2026-08-05',85),(86,9500.00,'Nakit','2026-08-07',86),(87,11600.00,'Kredi Karti','2026-08-09',87),(88,9800.00,'Banka Karti','2026-08-11',88),(89,9850.00,'Kredi Karti','2026-08-13',89),(90,10200.00,'Nakit','2026-08-15',90),(91,9550.00,'Kredi Karti','2026-08-17',91),(92,9700.00,'Banka Karti','2026-08-21',92),(93,10150.00,'Kredi Karti','2026-08-23',93),(94,9800.00,'Nakit','2026-08-25',94),(95,9600.00,'Kredi Karti','2026-08-27',95),(96,11500.00,'Banka Karti','2026-08-29',96),(97,9750.00,'Kredi Karti','2026-08-31',97),(98,7400.00,'Nakit','2026-09-02',98),(99,7850.00,'Kredi Karti','2026-09-04',99),(100,7150.00,'Banka Karti','2026-09-06',100),(101,7300.00,'Kredi Karti','2026-09-10',101),(102,7750.00,'Nakit','2026-09-12',102),(103,7450.00,'Kredi Karti','2026-09-14',103),(104,7200.00,'Banka Karti','2026-09-16',104),(105,8950.00,'Kredi Karti','2026-09-18',105),(106,7350.00,'Nakit','2026-09-20',106),(107,7500.00,'Kredi Karti','2026-09-22',107),(108,7900.00,'Banka Karti','2026-09-24',108),(109,7250.00,'Kredi Karti','2026-09-26',109),(110,7400.00,'Nakit','2026-09-30',110),(111,7800.00,'Kredi Karti','2026-10-02',111),(112,7550.00,'Banka Karti','2026-10-04',112),(113,7300.00,'Kredi Karti','2026-10-06',113),(114,9100.00,'Nakit','2026-10-08',114),(115,7450.00,'Kredi Karti','2026-10-10',115),(116,7600.00,'Banka Karti','2026-10-12',116),(117,2800.00,'kart','2026-12-05',146),(118,2230.00,'Nakit','2026-12-14',148);
/*!40000 ALTER TABLE `odeme` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `TRG_Odeme_Log_Insert` AFTER INSERT ON `odeme` FOR EACH ROW BEGIN
	INSERT INTO islem_log(
        Islem_log_tablo_adi,
        Islem_log_kayit_ID,
        Islem_log_islem_turu,
        Islem_log_islem_zamani,
        Islem_log_eski_veri,
        Islem_log_yeni_veri
    )
    VALUES(
		'odeme',
		NEW.Odeme_ID,
		'INSERT',
		now(),
        null,
		JSON_OBJECT(
			'Odeme_ID', NEW.Odeme_ID,
            'Odeme_tutar', NEW.Odeme_tutar,
            'Odeme_odeme_turu', NEW.Odeme_odeme_turu,
            'Odeme_tarihi', NEW.Odeme_tarihi,
            'Konaklama_ID', NEW.Konaklama_ID
        )
    );
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `TRG_Odeme_Log_Update` AFTER UPDATE ON `odeme` FOR EACH ROW BEGIN
	    INSERT INTO islem_log (
        Islem_log_tablo_adi,
        Islem_log_kayit_ID,
        Islem_log_islem_turu,
        Islem_log_islem_zamani,
        Islem_log_eski_veri,
        Islem_log_yeni_veri
		)
		VALUES(
			'odeme',
			NEW.Odeme_ID,
			'UPDATE',
			now(),
			JSON_OBJECT(
				'Odeme_ID', OLD.Odeme_ID,
				'Odeme_tutar', OLD.Odeme_tutar,
				'Odeme_odeme_turu', OLD.Odeme_odeme_turu,
				'Odeme_tarihi', OLD.Odeme_tarihi,
				'Konaklama_ID', OLD.Konaklama_ID
			),
            JSON_OBJECT(
				'Odeme_ID', NEW.Odeme_ID,
				'Odeme_tutar', NEW.Odeme_tutar,
				'Odeme_odeme_turu', NEW.Odeme_odeme_turu,
				'Odeme_tarihi', NEW.Odeme_tarihi,
				'Konaklama_ID', NEW.Konaklama_ID
			)
        
        );
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `TRG_Odeme_Log_Delete` AFTER DELETE ON `odeme` FOR EACH ROW BEGIN
	    INSERT INTO islem_log (
        Islem_log_tablo_adi,
        Islem_log_kayit_ID,
        Islem_log_islem_turu,
        Islem_log_islem_zamani,
        Islem_log_eski_veri,
        Islem_log_yeni_veri
    )
    values(
		'odeme',
		OLD.Odeme_ID,
		'DELETE',
		now(),
		JSON_OBJECT(
			'Odeme_ID', OLD.Odeme_ID,
			'Odeme_tutar', OLD.Odeme_tutar,
			'Odeme_odeme_turu', OLD.Odeme_odeme_turu,
			'Odeme_tarihi', OLD.Odeme_tarihi,
			'Konaklama_ID', OLD.Konaklama_ID
		),
		NULL
    
    );
    
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `personel`
--

DROP TABLE IF EXISTS `personel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personel` (
  `Personel_ID` int NOT NULL AUTO_INCREMENT,
  `Personel_ad` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Personel_soyad` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Personel_gorev` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Personel_ise_giris_tarihi` date NOT NULL,
  PRIMARY KEY (`Personel_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personel`
--

LOCK TABLES `personel` WRITE;
/*!40000 ALTER TABLE `personel` DISABLE KEYS */;
INSERT INTO `personel` VALUES (1,'Khoder','Almohammad Alkhal','Yonetici','2024-02-15'),(2,'Abdulkadir','Elhamed','Yonetici','2024-03-10'),(3,'Mehmet','Alp','Yonetici','2024-07-01'),(4,'Yasin','Uzun','Resepsiyon','2025-01-08'),(5,'Muhammet','Eren','Resepsiyon','2025-02-01'),(6,'Yusuf Sercan','Isci','Kat Gorevlisi','2025-03-12'),(7,'Sude Nur','Karadag','Resepsiyon','2025-04-05'),(8,'Sahil Deniz','Sezgin','Kat Gorevlisi','2025-05-18'),(9,'Ibrahim','Kaya','Kat Gorevlisi','2025-06-20'),(10,'Ibrahim','Almohammad','Kat Gorevlisi','2025-07-10'),(11,'Emre','Yildirim','Resepsiyon','2025-01-22'),(12,'Deniz','Aydin','Kat Gorevlisi','2025-02-14'),(13,'Mert','Sahin','Resepsiyon','2025-03-03'),(14,'Ece','Kilic','Kat Gorevlisi','2025-03-27'),(15,'Kaan','Polat','Resepsiyon','2025-04-19'),(16,'Selin','Aksoy','Kat Gorevlisi','2025-05-06'),(17,'Tarik','Gunes','Resepsiyon','2025-06-11'),(18,'Buse','Turan','Kat Gorevlisi','2025-07-02'),(19,'Onur','Aslan','Resepsiyon','2025-07-28'),(20,'Dilara','Kurt','Kat Gorevlisi','2025-08-12'),(21,'Abdulrezzak','Tekin','Kat Gorevlisi','2025-09-04'),(22,'Melisa','Cakir','Resepsiyon','2025-09-19'),(23,'Arda','Yavuz','Kat Gorevlisi','2025-10-07'),(24,'Irem','Korkmaz','Kat Gorevlisi','2025-10-25'),(25,'Kerem','Ozdemir','Resepsiyon','2025-11-12'),(26,'Mert','Kaya','Kat Görevlisi','2024-06-10');
/*!40000 ALTER TABLE `personel` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rezervasyon`
--

DROP TABLE IF EXISTS `rezervasyon`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rezervasyon` (
  `Rezervasyon_ID` int NOT NULL AUTO_INCREMENT,
  `Rezervasyon_kisi_sayisi` int NOT NULL,
  `Rezervasyon_durum` enum('Beklemede','Onaylandi','Iptal','tamamlandi') NOT NULL,
  `Rezervasyon_olusturma_tarihi` date NOT NULL,
  `Rezervasyon_planlanan_giris_tarihi` date NOT NULL,
  `Rezervasyon_planlanan_cikis_tarihi` date NOT NULL,
  `Misafir_ID` int NOT NULL,
  `Oda_ID` int NOT NULL,
  PRIMARY KEY (`Rezervasyon_ID`),
  KEY `FK_Rezervasyon_Misafir` (`Misafir_ID`),
  KEY `FK_Rezervasyon_Oda` (`Oda_ID`),
  CONSTRAINT `FK_Rezervasyon_Misafir` FOREIGN KEY (`Misafir_ID`) REFERENCES `misafir` (`Misafir_ID`),
  CONSTRAINT `FK_Rezervasyon_Oda` FOREIGN KEY (`Oda_ID`) REFERENCES `oda` (`Oda_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=206 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rezervasyon`
--

LOCK TABLES `rezervasyon` WRITE;
/*!40000 ALTER TABLE `rezervasyon` DISABLE KEYS */;
INSERT INTO `rezervasyon` VALUES (1,2,'tamamlandi','2026-01-02','2026-01-10','2026-01-13',1,1),(2,1,'tamamlandi','2026-01-05','2026-01-12','2026-01-14',2,2),(3,3,'tamamlandi','2026-01-08','2026-01-15','2026-01-18',3,3),(4,2,'tamamlandi','2026-01-10','2026-01-18','2026-01-20',4,4),(5,2,'tamamlandi','2026-01-12','2026-01-20','2026-01-23',5,5),(6,1,'tamamlandi','2026-01-14','2026-01-22','2026-01-24',6,6),(7,4,'tamamlandi','2026-01-15','2026-01-25','2026-01-28',7,7),(8,2,'Iptal','2026-01-18','2026-01-27','2026-01-29',8,8),(9,2,'tamamlandi','2026-01-20','2026-02-01','2026-02-04',9,9),(10,3,'tamamlandi','2026-01-22','2026-02-03','2026-02-06',10,10),(11,1,'tamamlandi','2026-01-25','2026-02-05','2026-02-07',11,11),(12,2,'tamamlandi','2026-01-27','2026-02-08','2026-02-11',12,12),(13,2,'Iptal','2026-01-29','2026-02-10','2026-02-12',13,13),(14,3,'tamamlandi','2026-02-01','2026-02-12','2026-02-15',14,14),(15,2,'tamamlandi','2026-02-03','2026-02-14','2026-02-17',15,15),(16,1,'tamamlandi','2026-02-05','2026-02-16','2026-02-18',16,16),(17,4,'tamamlandi','2026-02-07','2026-02-18','2026-02-21',17,17),(18,2,'tamamlandi','2026-02-10','2026-02-20','2026-02-23',18,18),(19,2,'tamamlandi','2026-02-12','2026-02-22','2026-02-25',19,19),(20,3,'tamamlandi','2026-02-14','2026-02-24','2026-02-27',20,20),(21,1,'tamamlandi','2026-02-16','2026-03-01','2026-03-03',21,21),(22,2,'tamamlandi','2026-02-18','2026-03-03','2026-03-06',22,22),(23,2,'Iptal','2026-02-20','2026-03-05','2026-03-08',23,23),(24,3,'tamamlandi','2026-02-22','2026-03-07','2026-03-10',24,24),(25,2,'tamamlandi','2026-02-25','2026-03-09','2026-03-12',25,25),(26,1,'tamamlandi','2026-02-27','2026-03-11','2026-03-13',26,26),(27,4,'tamamlandi','2026-03-01','2026-03-14','2026-03-17',27,27),(28,2,'tamamlandi','2026-03-03','2026-03-16','2026-03-19',28,28),(29,2,'tamamlandi','2026-03-05','2026-03-18','2026-03-20',29,29),(30,3,'tamamlandi','2026-03-08','2026-03-20','2026-03-23',30,30),(31,1,'tamamlandi','2026-03-10','2026-03-22','2026-03-25',31,31),(32,2,'Iptal','2026-03-12','2026-03-24','2026-03-26',32,32),(33,2,'tamamlandi','2026-03-15','2026-03-26','2026-03-29',33,33),(34,3,'tamamlandi','2026-03-17','2026-03-28','2026-03-31',34,34),(35,2,'tamamlandi','2026-03-20','2026-04-01','2026-04-04',35,35),(36,1,'tamamlandi','2026-03-22','2026-04-03','2026-04-05',36,36),(37,4,'tamamlandi','2026-03-25','2026-04-05','2026-04-08',37,37),(38,2,'tamamlandi','2026-03-27','2026-04-07','2026-04-10',38,38),(39,2,'tamamlandi','2026-03-29','2026-04-09','2026-04-12',39,39),(40,3,'tamamlandi','2026-04-01','2026-04-11','2026-04-14',40,40),(41,1,'tamamlandi','2026-04-03','2026-04-13','2026-04-15',41,41),(42,2,'Iptal','2026-04-05','2026-04-15','2026-04-18',42,42),(43,2,'tamamlandi','2026-04-07','2026-04-17','2026-04-20',43,43),(44,3,'tamamlandi','2026-04-10','2026-04-19','2026-04-22',44,44),(45,2,'tamamlandi','2026-04-12','2026-04-21','2026-04-24',45,45),(46,1,'tamamlandi','2026-04-14','2026-04-23','2026-04-26',46,46),(47,4,'tamamlandi','2026-04-16','2026-04-25','2026-04-28',47,47),(48,2,'tamamlandi','2026-04-18','2026-04-27','2026-04-30',48,48),(49,2,'tamamlandi','2026-04-20','2026-05-01','2026-05-04',49,49),(50,3,'tamamlandi','2026-04-22','2026-05-03','2026-05-06',50,50),(51,1,'tamamlandi','2026-04-24','2026-05-05','2026-05-07',51,51),(52,2,'tamamlandi','2026-04-26','2026-05-07','2026-05-10',52,52),(53,2,'Iptal','2026-04-28','2026-05-09','2026-05-11',53,53),(54,3,'tamamlandi','2026-04-30','2026-05-11','2026-05-14',54,54),(55,2,'tamamlandi','2026-05-02','2026-05-13','2026-05-16',55,55),(56,1,'tamamlandi','2026-05-04','2026-05-15','2026-05-17',1,56),(57,4,'tamamlandi','2026-05-06','2026-05-17','2026-05-20',2,57),(58,2,'tamamlandi','2026-05-08','2026-05-19','2026-05-22',3,58),(59,2,'tamamlandi','2026-05-10','2026-05-21','2026-05-24',4,59),(60,3,'tamamlandi','2026-05-12','2026-05-23','2026-05-26',5,60),(61,1,'tamamlandi','2026-05-14','2026-05-25','2026-05-27',6,61),(62,2,'Iptal','2026-05-16','2026-05-27','2026-05-29',7,62),(63,2,'tamamlandi','2026-05-18','2026-05-29','2026-06-01',8,63),(64,3,'tamamlandi','2026-05-20','2026-06-01','2026-06-04',9,64),(65,2,'tamamlandi','2026-05-22','2026-06-03','2026-06-06',10,65),(66,1,'tamamlandi','2026-05-24','2026-06-05','2026-06-08',11,66),(67,4,'tamamlandi','2026-05-26','2026-06-07','2026-06-10',12,67),(68,2,'tamamlandi','2026-05-28','2026-06-09','2026-06-12',13,68),(69,2,'tamamlandi','2026-05-30','2026-06-11','2026-06-14',14,69),(70,3,'tamamlandi','2026-06-01','2026-06-13','2026-06-16',15,70),(71,1,'tamamlandi','2026-06-03','2026-06-15','2026-06-18',16,71),(72,2,'Iptal','2026-06-05','2026-06-17','2026-06-19',17,72),(73,2,'tamamlandi','2026-06-07','2026-06-19','2026-06-22',18,73),(74,3,'tamamlandi','2026-06-09','2026-06-21','2026-06-24',19,74),(75,2,'tamamlandi','2026-06-11','2026-06-23','2026-06-26',20,75),(76,1,'tamamlandi','2026-06-13','2026-06-25','2026-06-28',21,76),(77,4,'tamamlandi','2026-06-15','2026-06-27','2026-06-30',22,77),(78,2,'tamamlandi','2026-06-17','2026-06-29','2026-07-02',23,78),(79,2,'tamamlandi','2026-06-19','2026-07-01','2026-07-04',24,79),(80,3,'tamamlandi','2026-06-21','2026-07-03','2026-07-06',25,80),(81,1,'tamamlandi','2026-06-23','2026-07-05','2026-07-08',26,81),(82,2,'Iptal','2026-06-25','2026-07-07','2026-07-09',27,82),(83,2,'tamamlandi','2026-06-27','2026-07-09','2026-07-12',28,83),(84,3,'tamamlandi','2026-06-29','2026-07-11','2026-07-14',29,84),(85,2,'tamamlandi','2026-07-01','2026-07-13','2026-07-16',30,85),(86,1,'tamamlandi','2026-07-03','2026-07-15','2026-07-18',31,86),(87,4,'tamamlandi','2026-07-05','2026-07-17','2026-07-20',32,87),(88,2,'tamamlandi','2026-07-07','2026-07-19','2026-07-22',33,88),(89,2,'tamamlandi','2026-07-09','2026-07-21','2026-07-24',34,89),(90,3,'tamamlandi','2026-07-11','2026-07-23','2026-07-26',35,90),(91,1,'tamamlandi','2026-07-13','2026-07-25','2026-07-28',36,91),(92,2,'Iptal','2026-07-15','2026-07-27','2026-07-29',37,92),(93,2,'tamamlandi','2026-07-17','2026-07-29','2026-08-01',38,93),(94,3,'tamamlandi','2026-07-19','2026-07-31','2026-08-03',39,94),(95,2,'tamamlandi','2026-07-21','2026-08-02','2026-08-05',40,95),(96,1,'tamamlandi','2026-07-23','2026-08-04','2026-08-07',41,96),(97,4,'tamamlandi','2026-07-25','2026-08-06','2026-08-09',42,97),(98,2,'tamamlandi','2026-07-27','2026-08-08','2026-08-11',43,98),(99,2,'tamamlandi','2026-07-29','2026-08-10','2026-08-13',44,99),(100,3,'tamamlandi','2026-07-31','2026-08-12','2026-08-15',45,100),(101,1,'tamamlandi','2026-08-02','2026-08-14','2026-08-17',46,101),(102,2,'Iptal','2026-08-04','2026-08-16','2026-08-18',47,102),(103,2,'tamamlandi','2026-08-06','2026-08-18','2026-08-21',48,103),(104,3,'tamamlandi','2026-08-08','2026-08-20','2026-08-23',49,104),(105,2,'tamamlandi','2026-08-10','2026-08-22','2026-08-25',50,105),(106,1,'tamamlandi','2026-08-12','2026-08-24','2026-08-27',51,106),(107,4,'tamamlandi','2026-08-14','2026-08-26','2026-08-29',52,107),(108,2,'tamamlandi','2026-08-16','2026-08-28','2026-08-31',53,108),(109,2,'tamamlandi','2026-08-18','2026-08-30','2026-09-02',54,109),(110,3,'tamamlandi','2026-08-20','2026-09-01','2026-09-04',55,110),(111,1,'tamamlandi','2026-08-22','2026-09-03','2026-09-06',1,111),(112,2,'Iptal','2026-08-24','2026-09-05','2026-09-07',2,112),(113,2,'tamamlandi','2026-08-26','2026-09-07','2026-09-10',3,113),(114,3,'tamamlandi','2026-08-28','2026-09-09','2026-09-12',4,114),(115,2,'tamamlandi','2026-08-30','2026-09-11','2026-09-14',5,115),(116,1,'tamamlandi','2026-09-01','2026-09-13','2026-09-16',6,116),(117,4,'tamamlandi','2026-09-03','2026-09-15','2026-09-18',7,117),(118,2,'tamamlandi','2026-09-05','2026-09-17','2026-09-20',8,118),(119,2,'tamamlandi','2026-09-07','2026-09-19','2026-09-22',9,119),(120,3,'tamamlandi','2026-09-09','2026-09-21','2026-09-24',10,120),(121,1,'tamamlandi','2026-09-11','2026-09-23','2026-09-26',11,121),(122,2,'Iptal','2026-09-13','2026-09-25','2026-09-27',12,122),(123,2,'tamamlandi','2026-09-15','2026-09-27','2026-09-30',13,123),(124,3,'tamamlandi','2026-09-17','2026-09-29','2026-10-02',14,124),(125,2,'tamamlandi','2026-09-19','2026-10-01','2026-10-04',15,125),(126,1,'tamamlandi','2026-09-21','2026-10-03','2026-10-06',16,126),(127,4,'tamamlandi','2026-09-23','2026-10-05','2026-10-08',17,127),(128,2,'tamamlandi','2026-09-25','2026-10-07','2026-10-10',18,128),(129,2,'tamamlandi','2026-09-27','2026-10-09','2026-10-12',19,129),(130,3,'tamamlandi','2026-09-29','2026-10-11','2026-10-14',20,130),(131,1,'tamamlandi','2026-10-01','2026-10-13','2026-10-16',21,131),(132,2,'Iptal','2026-10-03','2026-10-15','2026-10-17',22,132),(133,2,'tamamlandi','2026-10-05','2026-10-17','2026-10-20',23,133),(134,3,'tamamlandi','2026-10-07','2026-10-19','2026-10-22',24,134),(135,2,'tamamlandi','2026-10-09','2026-10-21','2026-10-24',25,135),(136,1,'tamamlandi','2026-10-11','2026-10-23','2026-10-26',26,136),(137,4,'tamamlandi','2026-10-13','2026-10-25','2026-10-28',27,137),(138,2,'tamamlandi','2026-10-15','2026-10-27','2026-10-30',28,138),(139,2,'tamamlandi','2026-10-17','2026-10-29','2026-11-01',29,139),(140,3,'tamamlandi','2026-10-19','2026-10-31','2026-11-03',30,140),(141,1,'tamamlandi','2026-10-21','2026-11-02','2026-11-05',31,141),(142,2,'Iptal','2026-10-23','2026-11-04','2026-11-06',32,142),(143,2,'tamamlandi','2026-10-25','2026-11-06','2026-11-09',33,143),(144,3,'tamamlandi','2026-10-27','2026-11-08','2026-11-11',34,144),(145,2,'tamamlandi','2026-10-29','2026-11-10','2026-11-13',35,145),(146,1,'tamamlandi','2026-10-31','2026-11-12','2026-11-15',36,146),(147,4,'tamamlandi','2026-11-02','2026-11-14','2026-11-17',37,147),(148,2,'tamamlandi','2026-11-04','2026-11-16','2026-11-19',38,148),(149,2,'tamamlandi','2026-11-06','2026-11-18','2026-11-21',39,149),(150,3,'tamamlandi','2026-11-08','2026-11-20','2026-11-23',40,150),(151,1,'tamamlandi','2026-11-10','2026-11-22','2026-11-25',41,151),(152,2,'Iptal','2026-11-12','2026-11-24','2026-11-26',42,152),(153,2,'tamamlandi','2026-11-14','2026-11-26','2026-11-29',43,153),(154,3,'tamamlandi','2026-11-16','2026-11-28','2026-12-01',44,154),(155,2,'Onaylandi','2026-11-18','2026-12-01','2026-12-04',45,155),(156,1,'Onaylandi','2026-11-19','2026-12-02','2026-12-05',46,156),(157,4,'Onaylandi','2026-11-20','2026-12-03','2026-12-06',47,157),(158,2,'Onaylandi','2026-11-21','2026-12-04','2026-12-07',48,158),(159,2,'Onaylandi','2026-11-22','2026-12-05','2026-12-08',49,159),(160,3,'Onaylandi','2026-11-23','2026-12-06','2026-12-09',50,160),(161,1,'Onaylandi','2026-11-24','2026-12-07','2026-12-10',51,161),(162,2,'Beklemede','2026-11-25','2026-12-08','2026-12-11',52,162),(163,2,'Onaylandi','2026-11-26','2026-12-09','2026-12-12',53,163),(164,3,'Onaylandi','2026-11-27','2026-12-10','2026-12-13',54,164),(165,2,'Onaylandi','2026-11-28','2026-12-11','2026-12-14',55,165),(166,1,'Beklemede','2026-11-28','2026-12-12','2026-12-15',1,166),(167,4,'Onaylandi','2026-11-29','2026-12-13','2026-12-16',2,167),(168,2,'Onaylandi','2026-11-29','2026-12-14','2026-12-17',3,168),(169,2,'Beklemede','2026-11-30','2026-12-15','2026-12-18',4,169),(170,3,'Onaylandi','2026-11-30','2026-12-16','2026-12-19',5,170),(171,1,'Onaylandi','2026-12-01','2026-12-17','2026-12-20',6,171),(172,2,'Iptal','2026-12-01','2026-12-18','2026-12-21',7,172),(173,2,'Onaylandi','2026-12-01','2026-12-19','2026-12-22',8,173),(174,3,'Beklemede','2026-12-01','2026-12-20','2026-12-23',9,174),(175,2,'Onaylandi','2026-12-01','2026-12-21','2026-12-24',10,175),(176,1,'Onaylandi','2026-12-01','2026-12-22','2026-12-25',11,176),(177,4,'Beklemede','2026-12-01','2026-12-23','2026-12-26',12,177),(178,2,'Onaylandi','2026-12-01','2026-12-24','2026-12-27',13,178),(179,2,'Onaylandi','2026-12-01','2026-12-25','2026-12-28',14,179),(180,3,'Beklemede','2026-12-01','2026-12-26','2026-12-29',15,180),(181,1,'Onaylandi','2026-12-01','2026-12-27','2026-12-30',16,181),(182,2,'Onaylandi','2026-12-01','2026-12-28','2026-12-31',17,182),(183,2,'Iptal','2026-08-05','2026-08-15','2026-08-18',18,183),(184,3,'tamamlandi','2026-08-07','2026-08-17','2026-08-20',19,184),(185,2,'tamamlandi','2026-08-09','2026-08-19','2026-08-22',20,185),(186,1,'tamamlandi','2026-08-11','2026-08-21','2026-08-24',21,186),(187,4,'tamamlandi','2026-08-13','2026-08-23','2026-08-26',22,187),(188,2,'tamamlandi','2026-08-15','2026-08-25','2026-08-28',23,188),(189,2,'tamamlandi','2026-08-17','2026-08-27','2026-08-30',24,189),(190,3,'tamamlandi','2026-08-19','2026-08-29','2026-09-01',25,190),(191,1,'tamamlandi','2026-08-21','2026-08-31','2026-09-03',26,191),(192,2,'Onaylandi','2026-11-22','2026-12-05','2026-12-08',27,192),(193,2,'Onaylandi','2026-11-23','2026-12-07','2026-12-10',28,193),(194,3,'Beklemede','2026-11-24','2026-12-09','2026-12-12',29,194),(195,2,'Onaylandi','2026-11-25','2026-12-11','2026-12-14',30,195),(196,1,'Onaylandi','2026-11-26','2026-12-13','2026-12-16',31,196),(197,2,'tamamlandi','2026-11-27','2026-12-15','2026-12-18',32,197),(198,2,'Onaylandi','2026-11-28','2026-12-17','2026-12-20',33,198),(199,2,'Onaylandi','2026-11-29','2026-12-19','2026-12-22',34,199),(200,3,'Iptal','2026-11-30','2026-12-21','2026-12-24',35,200),(201,2,'Iptal','2026-12-12','2027-01-10','2027-01-13',1,2),(202,2,'Iptal','2026-12-13','2026-12-18','2026-12-20',32,197),(203,1,'tamamlandi','2026-12-13','2026-12-13','2026-12-14',31,1),(204,1,'Iptal','2026-12-17','2027-01-01','2027-01-03',59,187),(205,1,'Beklemede','2026-12-18','2027-02-04','2027-02-06',59,1);
/*!40000 ALTER TABLE `rezervasyon` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `TRG_Rezervasyon_Cakisma_Ekleme` BEFORE INSERT ON `rezervasyon` FOR EACH ROW BEGIN
	IF NEW.Rezervasyon_durum <> 'Iptal'
		AND EXISTS (
			SELECT 1 
            FROM rezervasyon AS r
            WHERE r.Oda_ID = NEW.Oda_ID
				AND r.Rezervasyon_durum <> 'Iptal'
                AND NEW.Rezervasyon_planlanan_giris_tarihi < r.Rezervasyon_planlanan_cikis_tarihi
                AND NEW.Rezervasyon_planlanan_cikis_tarihi > r.Rezervasyon_planlanan_giris_tarihi
        ) 
	THEN
		SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Oda secilen tarihlerde dolu.';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `TRG_Rezervasyon_Log_Insert` AFTER INSERT ON `rezervasyon` FOR EACH ROW BEGIN
	INSERT INTO islem_log (
        Islem_log_tablo_adi,
        Islem_log_kayit_ID,
        Islem_log_islem_turu,
        Islem_log_islem_zamani,
        Islem_log_eski_veri,
        Islem_log_yeni_veri
    )
	VALUES (
        'rezervasyon',
        NEW.Rezervasyon_ID,
        'INSERT',
        NOW(),
        NULL,
			
		JSON_OBJECT(
			'Rezervasyon_ID', NEW.Rezervasyon_ID,
			'Rezervasyon_durum', NEW.Rezervasyon_durum,
			'Rezervasyon_kisi_sayisi', NEW.Rezervasyon_kisi_sayisi,
			'Rezervasyon_olusturma_tarihi', NEW.Rezervasyon_olusturma_tarihi,
			'Rezervasyon_planlanan_giris_tarihi', NEW.Rezervasyon_planlanan_giris_tarihi,
			'Rezervasyon_planlanan_cikis_tarihi', NEW.Rezervasyon_planlanan_cikis_tarihi,
			'Misafir_ID', NEW.Misafir_ID,
			'Oda_ID', NEW.Oda_ID
    )
);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `TRG_Rezervasyon_Cakisma_Guncelleme` BEFORE UPDATE ON `rezervasyon` FOR EACH ROW BEGIN
	IF NEW.Rezervasyon_durum <> 'Iptal'
		AND EXISTS (
			SELECT 1 
            FROM rezervasyon AS r
            WHERE r.Oda_ID = NEW.Oda_ID
				AND r.Rezervasyon_durum <> 'Iptal'
                AND NEW.Rezervasyon_planlanan_giris_tarihi < r.Rezervasyon_planlanan_cikis_tarihi
                AND NEW.Rezervasyon_planlanan_cikis_tarihi > r.Rezervasyon_planlanan_giris_tarihi
                AND r.Rezervasyon_ID <> OLD.Rezervasyon_ID
        ) 
	THEN
		SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Oda secilen tarihlerde dolu.';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `TRG_Rezervasyon_Log_Update` AFTER UPDATE ON `rezervasyon` FOR EACH ROW BEGIN
	INSERT INTO islem_log (
        Islem_log_tablo_adi,
        Islem_log_kayit_ID,
        Islem_log_islem_turu,
        Islem_log_islem_zamani,
        Islem_log_eski_veri,
        Islem_log_yeni_veri
    )
    VALUES (
        'rezervasyon',
        NEW.Rezervasyon_ID,
        'UPDATE',
        NOW(),
        JSON_OBJECT(
            'Rezervasyon_ID', OLD.Rezervasyon_ID,
            'Rezervasyon_durum', OLD.Rezervasyon_durum,
            'Rezervasyon_kisi_sayisi', OLD.Rezervasyon_kisi_sayisi,
            'Rezervasyon_olusturma_tarihi', OLD.Rezervasyon_olusturma_tarihi,
            'Rezervasyon_planlanan_giris_tarihi', OLD.Rezervasyon_planlanan_giris_tarihi,
            'Rezervasyon_planlanan_cikis_tarihi', OLD.Rezervasyon_planlanan_cikis_tarihi,
            'Misafir_ID', OLD.Misafir_ID,
            'Oda_ID', OLD.Oda_ID
        ),
        JSON_OBJECT(
			'Rezervasyon_ID', NEW.Rezervasyon_ID,
			'Rezervasyon_durum', NEW.Rezervasyon_durum,
			'Rezervasyon_kisi_sayisi', NEW.Rezervasyon_kisi_sayisi,
			'Rezervasyon_olusturma_tarihi', NEW.Rezervasyon_olusturma_tarihi,
			'Rezervasyon_planlanan_giris_tarihi', NEW.Rezervasyon_planlanan_giris_tarihi,
			'Rezervasyon_planlanan_cikis_tarihi', NEW.Rezervasyon_planlanan_cikis_tarihi,
			'Misafir_ID', NEW.Misafir_ID,
			'Oda_ID', NEW.Oda_ID
    )
    );
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `TRG_Rezervasyon_Log_Delete` AFTER DELETE ON `rezervasyon` FOR EACH ROW BEGIN
	INSERT INTO islem_log(
        Islem_log_tablo_adi,
        Islem_log_kayit_ID,
        Islem_log_islem_turu,
        Islem_log_islem_zamani,
        Islem_log_eski_veri,
        Islem_log_yeni_veri
    )
    values(
		'rezervasyon',
        OLD.Rezervasyon_ID,
        'DELETE',
        now(),
		JSON_OBJECT(
            'Rezervasyon_ID', OLD.Rezervasyon_ID,
            'Rezervasyon_durum', OLD.Rezervasyon_durum,
            'Rezervasyon_kisi_sayisi', OLD.Rezervasyon_kisi_sayisi,
            'Rezervasyon_olusturma_tarihi', OLD.Rezervasyon_olusturma_tarihi,
            'Rezervasyon_planlanan_giris_tarihi', OLD.Rezervasyon_planlanan_giris_tarihi,
            'Rezervasyon_planlanan_cikis_tarihi', OLD.Rezervasyon_planlanan_cikis_tarihi,
            'Misafir_ID', OLD.Misafir_ID,
            'Oda_ID', OLD.Oda_ID
        ),
        NULL
    
    );
    
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `sezon_fiyati`
--

DROP TABLE IF EXISTS `sezon_fiyati`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sezon_fiyati` (
  `Sezon_fiyati_ID` int NOT NULL AUTO_INCREMENT,
  `Sezon_fiyati_baslangic_tarihi` date NOT NULL,
  `Sezon_fiyati_bitis_tarihi` date NOT NULL,
  `Sezon_fiyati_gecelik_fiyat` decimal(10,2) NOT NULL,
  `Oda_tipi_ID` int NOT NULL,
  PRIMARY KEY (`Sezon_fiyati_ID`),
  KEY `FK_Sezon_fiyati_Oda_tipi_ID` (`Oda_tipi_ID`),
  CONSTRAINT `FK_Sezon_fiyati_Oda_tipi_ID` FOREIGN KEY (`Oda_tipi_ID`) REFERENCES `oda_tipi` (`Oda_tipi_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sezon_fiyati`
--

LOCK TABLES `sezon_fiyati` WRITE;
/*!40000 ALTER TABLE `sezon_fiyati` DISABLE KEYS */;
INSERT INTO `sezon_fiyati` VALUES (1,'2026-01-01','2026-04-30',1530.00,1),(2,'2026-01-01','2026-04-30',2500.00,2),(3,'2026-01-01','2026-04-30',3570.00,3),(4,'2026-01-01','2026-04-30',4590.00,4),(5,'2026-01-01','2026-04-30',6375.00,5),(6,'2026-01-01','2026-04-30',2680.00,6),(7,'2026-01-01','2026-04-30',3910.00,7),(8,'2026-01-01','2026-04-30',4970.00,8),(9,'2026-01-01','2026-04-30',4165.00,9),(10,'2026-01-01','2026-04-30',6970.00,10),(11,'2026-05-01','2026-06-14',1800.00,1),(12,'2026-05-01','2026-06-14',2950.00,2),(13,'2026-05-01','2026-06-14',4200.00,3),(14,'2026-05-01','2026-06-14',5400.00,4),(15,'2026-05-01','2026-06-14',7500.00,5),(16,'2026-05-01','2026-06-14',3150.00,6),(17,'2026-05-01','2026-06-14',4600.00,7),(18,'2026-05-01','2026-06-14',5850.00,8),(19,'2026-05-01','2026-06-14',4900.00,9),(20,'2026-05-01','2026-06-14',8200.00,10),(21,'2026-06-15','2026-09-15',2340.00,1),(22,'2026-06-15','2026-09-15',3835.00,2),(23,'2026-06-15','2026-09-15',5460.00,3),(24,'2026-06-15','2026-09-15',7020.00,4),(25,'2026-06-15','2026-09-15',9750.00,5),(26,'2026-06-15','2026-09-15',4095.00,6),(27,'2026-06-15','2026-09-15',5980.00,7),(28,'2026-06-15','2026-09-15',7605.00,8),(29,'2026-06-15','2026-09-15',6370.00,9),(30,'2026-06-15','2026-09-15',10660.00,10),(31,'2026-09-16','2026-12-31',1980.00,1),(32,'2026-09-16','2026-12-31',3245.00,2),(33,'2026-09-16','2026-12-31',4620.00,3),(34,'2026-09-16','2026-12-31',5940.00,4),(35,'2026-09-16','2026-12-31',8250.00,5),(36,'2026-09-16','2026-12-31',3465.00,6),(37,'2026-09-16','2026-12-31',5060.00,7),(38,'2026-09-16','2026-12-31',6435.00,8),(39,'2026-09-16','2026-12-31',5390.00,9),(40,'2026-09-16','2026-12-31',9020.00,10),(41,'2027-01-01','2027-04-30',1600.00,1);
/*!40000 ALTER TABLE `sezon_fiyati` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `temizlik_kaydi`
--

DROP TABLE IF EXISTS `temizlik_kaydi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `temizlik_kaydi` (
  `Temizlik_kayit_ID` int NOT NULL AUTO_INCREMENT,
  `Temizlik_kayit_tarih` date NOT NULL,
  `Temizlik_kayit_durum` enum('Beklemede','Devam ediyor','Iptal','tamamlandi') NOT NULL,
  `Oda_ID` int NOT NULL,
  `Personel_ID` int NOT NULL,
  PRIMARY KEY (`Temizlik_kayit_ID`),
  KEY `FK_Temizlik_kaydi_Oda_ID` (`Oda_ID`),
  KEY `FK_Temizlik_kaydi_Personel_ID` (`Personel_ID`),
  CONSTRAINT `FK_Temizlik_kaydi_Oda_ID` FOREIGN KEY (`Oda_ID`) REFERENCES `oda` (`Oda_ID`),
  CONSTRAINT `FK_Temizlik_kaydi_Personel_ID` FOREIGN KEY (`Personel_ID`) REFERENCES `personel` (`Personel_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=125 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `temizlik_kaydi`
--

LOCK TABLES `temizlik_kaydi` WRITE;
/*!40000 ALTER TABLE `temizlik_kaydi` DISABLE KEYS */;
INSERT INTO `temizlik_kaydi` VALUES (1,'2026-01-13','tamamlandi',1,6),(2,'2026-01-14','tamamlandi',2,8),(3,'2026-01-18','tamamlandi',3,9),(4,'2026-01-20','tamamlandi',4,10),(5,'2026-01-23','tamamlandi',5,12),(6,'2026-01-24','tamamlandi',6,14),(7,'2026-01-28','tamamlandi',7,16),(8,'2026-01-29','Iptal',8,18),(9,'2026-02-04','tamamlandi',9,20),(10,'2026-02-06','tamamlandi',10,21),(11,'2026-02-07','tamamlandi',11,23),(12,'2026-02-11','tamamlandi',12,24),(13,'2026-02-12','Iptal',13,6),(14,'2026-02-15','tamamlandi',14,8),(15,'2026-02-17','tamamlandi',15,9),(16,'2026-02-18','tamamlandi',16,10),(17,'2026-02-21','tamamlandi',17,12),(18,'2026-02-23','tamamlandi',18,14),(19,'2026-02-25','tamamlandi',19,16),(20,'2026-02-27','tamamlandi',20,18),(21,'2026-03-03','tamamlandi',21,20),(22,'2026-03-06','tamamlandi',22,21),(23,'2026-03-08','Iptal',23,23),(24,'2026-03-10','tamamlandi',24,24),(25,'2026-03-12','tamamlandi',25,6),(26,'2026-03-13','tamamlandi',26,8),(27,'2026-03-17','tamamlandi',27,9),(28,'2026-03-19','tamamlandi',28,10),(29,'2026-03-20','tamamlandi',29,12),(30,'2026-03-23','tamamlandi',30,14),(31,'2026-03-25','tamamlandi',31,16),(32,'2026-03-26','Iptal',32,18),(33,'2026-03-29','tamamlandi',33,20),(34,'2026-03-31','tamamlandi',34,21),(35,'2026-04-04','tamamlandi',35,23),(36,'2026-04-05','tamamlandi',36,24),(37,'2026-04-08','tamamlandi',37,6),(38,'2026-04-10','tamamlandi',38,8),(39,'2026-04-12','tamamlandi',39,9),(40,'2026-04-14','tamamlandi',40,10),(41,'2026-04-15','tamamlandi',41,12),(42,'2026-04-18','Iptal',42,14),(43,'2026-04-20','tamamlandi',43,16),(44,'2026-04-22','tamamlandi',44,18),(45,'2026-04-24','tamamlandi',45,20),(46,'2026-04-26','tamamlandi',46,21),(47,'2026-04-28','tamamlandi',47,23),(48,'2026-04-30','tamamlandi',48,24),(49,'2026-05-04','tamamlandi',49,6),(50,'2026-05-06','tamamlandi',50,8),(51,'2026-05-07','tamamlandi',51,9),(52,'2026-05-10','tamamlandi',52,10),(53,'2026-05-11','Iptal',53,12),(54,'2026-05-14','tamamlandi',54,14),(55,'2026-05-16','tamamlandi',55,16),(56,'2026-05-17','tamamlandi',56,18),(57,'2026-05-20','tamamlandi',57,20),(58,'2026-05-22','tamamlandi',58,21),(59,'2026-05-24','tamamlandi',59,23),(60,'2026-05-26','tamamlandi',60,24),(61,'2026-05-27','tamamlandi',61,6),(62,'2026-05-29','Iptal',62,8),(63,'2026-06-01','tamamlandi',63,9),(64,'2026-06-04','tamamlandi',64,10),(65,'2026-06-06','tamamlandi',65,12),(66,'2026-06-08','tamamlandi',66,14),(67,'2026-06-10','tamamlandi',67,16),(68,'2026-06-12','tamamlandi',68,18),(69,'2026-06-14','tamamlandi',69,20),(70,'2026-06-16','tamamlandi',70,21),(71,'2026-06-18','tamamlandi',71,23),(72,'2026-06-19','Iptal',72,24),(73,'2026-06-22','tamamlandi',73,6),(74,'2026-06-24','tamamlandi',74,8),(75,'2026-06-26','tamamlandi',75,9),(76,'2026-06-28','tamamlandi',76,10),(77,'2026-06-30','tamamlandi',77,12),(78,'2026-07-02','tamamlandi',78,14),(79,'2026-07-04','tamamlandi',79,16),(80,'2026-07-06','tamamlandi',80,18),(81,'2026-07-08','tamamlandi',81,20),(82,'2026-07-09','Iptal',82,21),(83,'2026-07-12','tamamlandi',83,23),(84,'2026-07-14','tamamlandi',84,24),(85,'2026-07-16','tamamlandi',85,6),(86,'2026-07-18','tamamlandi',86,8),(87,'2026-07-20','tamamlandi',87,9),(88,'2026-07-22','tamamlandi',88,10),(89,'2026-07-24','tamamlandi',89,12),(90,'2026-07-26','tamamlandi',90,14),(91,'2026-07-28','tamamlandi',91,16),(92,'2026-07-29','Iptal',92,18),(93,'2026-08-01','tamamlandi',93,20),(94,'2026-08-03','tamamlandi',94,21),(95,'2026-08-05','tamamlandi',95,23),(96,'2026-08-07','tamamlandi',96,24),(97,'2026-08-09','tamamlandi',97,6),(98,'2026-08-11','tamamlandi',98,8),(99,'2026-08-13','tamamlandi',99,9),(100,'2026-08-15','tamamlandi',100,10),(101,'2026-12-01','Devam ediyor',155,12),(102,'2026-12-01','Devam ediyor',156,14),(103,'2026-12-01','Devam ediyor',157,16),(104,'2026-12-01','Devam ediyor',158,18),(105,'2026-12-01','Devam ediyor',159,20),(106,'2026-12-01','Devam ediyor',160,21),(107,'2026-12-01','Devam ediyor',161,23),(108,'2026-12-01','Devam ediyor',163,24),(109,'2026-12-01','Devam ediyor',164,6),(110,'2026-12-01','Devam ediyor',165,8),(111,'2026-12-01','Beklemede',162,9),(112,'2026-12-01','Beklemede',166,10),(113,'2026-12-01','Beklemede',169,12),(114,'2026-12-01','Beklemede',174,14),(115,'2026-12-01','Beklemede',177,16),(116,'2026-12-01','Beklemede',180,18),(117,'2026-12-01','Beklemede',194,20),(118,'2026-12-01','Beklemede',197,21),(119,'2026-12-01','Beklemede',198,23),(120,'2026-12-01','Beklemede',199,6),(121,'2026-12-01','Beklemede',200,24),(122,'2026-12-15','tamamlandi',1,4),(123,'2026-12-15','Iptal',5,4),(124,'2026-12-15','tamamlandi',5,4);
/*!40000 ALTER TABLE `temizlik_kaydi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_gunun_giris_cikis`
--

DROP TABLE IF EXISTS `v_gunun_giris_cikis`;
/*!50001 DROP VIEW IF EXISTS `v_gunun_giris_cikis`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_gunun_giris_cikis` AS SELECT 
 1 AS `Islem_turu`,
 1 AS `Rezervasyon_ID`,
 1 AS `Misafir_adi`,
 1 AS `Oda_oda_numarasi`,
 1 AS `Islem_tarihi`,
 1 AS `Rezervasyon_durum`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_oda_durumu_son_temizlik`
--

DROP TABLE IF EXISTS `v_oda_durumu_son_temizlik`;
/*!50001 DROP VIEW IF EXISTS `v_oda_durumu_son_temizlik`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_oda_durumu_son_temizlik` AS SELECT 
 1 AS `Oda_oda_numarasi`,
 1 AS `Oda_kat`,
 1 AS `Oda_durum`,
 1 AS `Son_temizlik_tarihi`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping events for database 'hoteldb'
--

--
-- Dumping routines for database 'hoteldb'
--
/*!50003 DROP PROCEDURE IF EXISTS `Aylik_doluluk_ve_gelir_raporu` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `Aylik_doluluk_ve_gelir_raporu`(
    IN p_yil INT,
    IN p_ay INT
)
BEGIN
    DECLARE v_ay_baslangic DATE;
    DECLARE v_ay_bitis DATE;
    DECLARE v_ay_gun_sayisi INT;
    DECLARE v_aktif_oda_sayisi INT DEFAULT 0;
    DECLARE v_dolu_oda_gece INT DEFAULT 0;
    DECLARE v_doluluk_orani DECIMAL(6,2) DEFAULT 0.00;
    DECLARE v_oda_geliri DECIMAL(12,2) DEFAULT 0.00;
    DECLARE v_hizmet_geliri DECIMAL(12,2) DEFAULT 0.00;

    -- Seçilen yıl ve ayın ilk günü ve sonraki ayın ilk günü (aralık sonu için)
    SET v_ay_baslangic = STR_TO_DATE(CONCAT(p_yil, '-', LPAD(p_ay, 2, '0'), '-01'), '%Y-%m-%d');
    SET v_ay_bitis = DATE_ADD(v_ay_baslangic, INTERVAL 1 MONTH);
    SET v_ay_gun_sayisi = DATEDIFF(v_ay_bitis, v_ay_baslangic);

    -- Bakımda olmayan toplam oda sayısı
    SELECT COUNT(*)
    INTO v_aktif_oda_sayisi
    FROM Oda AS o
    WHERE o.Oda_durum <> 'Bakimda';

    -- Seçilen ay içinde iptal edilmemiş rezervasyonların/konaklamaların dolu oda-gece sayısı
    -- (Her rezervasyonun ay içine düşen gün sayısı kadar gece sayılır)
    SELECT COALESCE(SUM(
        GREATEST(
            0,
            DATEDIFF(
                LEAST(
                    DATE(COALESCE(k.konaklama_gercek_cikis_zamani, r.rezervasyon_planlanan_cikis_tarihi)),
                    v_ay_bitis
                ),
                GREATEST(
                    DATE(COALESCE(k.konaklama_gercek_giris_zamani, r.rezervasyon_planlanan_giris_tarihi)),
                    v_ay_baslangic
                )
            )
        )
    ), 0)
    INTO v_dolu_oda_gece
    FROM rezervasyon AS r
    INNER JOIN Oda AS o
        ON r.Oda_id = o.oda_id
    LEFT JOIN konaklama AS k
        ON k.rezervasyon_id = r.rezervasyon_id
    WHERE o.Oda_durum <> 'Bakimda'
      AND r.Rezervasyon_durum <> 'Iptal'
      AND DATE(COALESCE(k.konaklama_gercek_giris_zamani, r.rezervasyon_planlanan_giris_tarihi)) < v_ay_bitis
      AND DATE(COALESCE(k.konaklama_gercek_cikis_zamani, r.rezervasyon_planlanan_cikis_tarihi)) > v_ay_baslangic;

    IF v_aktif_oda_sayisi > 0 AND v_ay_gun_sayisi > 0 THEN
        SET v_doluluk_orani = (v_dolu_oda_gece / (v_aktif_oda_sayisi * v_ay_gun_sayisi)) * 100;
    ELSE
        SET v_doluluk_orani = 0.00;
    END IF;
    
    SELECT COALESCE(SUM(
        GREATEST(
            0,
            DATEDIFF(
                LEAST(
                    DATE(COALESCE(k.konaklama_gercek_cikis_zamani, r.rezervasyon_planlanan_cikis_tarihi)),
                    v_ay_bitis
                ),
                GREATEST(
                    DATE(COALESCE(k.konaklama_gercek_giris_zamani, r.rezervasyon_planlanan_giris_tarihi)),
                    v_ay_baslangic
                )
            )
        ) * COALESCE(
            (
                SELECT sf.Sezon_fiyati_gecelik_fiyat
                FROM sezon_fiyati AS sf
                WHERE sf.oda_tipi_id = o.Oda_tipi_id
                  AND v_ay_baslangic >= sf.Sezon_fiyati_baslangic_tarihi
                  AND v_ay_baslangic <= sf.Sezon_fiyati_bitis_tarihi
                ORDER BY sf.Sezon_fiyati_id DESC
                LIMIT 1
            ),
            ot.Oda_tipi_temel_fiyat
        )
    ), 0)
    INTO v_oda_geliri
    FROM konaklama AS k
    INNER JOIN rezervasyon AS r
        ON k.rezervasyon_id = r.rezervasyon_id
    INNER JOIN Oda AS o
        ON r.Oda_id = o.oda_id
    INNER JOIN oda_tipi AS ot
        ON o.Oda_tipi_id = ot.oda_tipi_id
    WHERE r.Rezervasyon_durum <> 'Iptal'
      AND DATE(COALESCE(k.konaklama_gercek_giris_zamani, r.rezervasyon_planlanan_giris_tarihi)) < v_ay_bitis
      AND DATE(COALESCE(k.konaklama_gercek_cikis_zamani, r.rezervasyon_planlanan_cikis_tarihi)) > v_ay_baslangic;

    SELECT COALESCE(SUM(kh.Konaklama_hizmeti_adet * eh.Ek_hizmet_birim_fiyat), 0)
    INTO v_hizmet_geliri
    FROM konaklama_hizmeti AS kh
    INNER JOIN ek_hizmet AS eh
        ON kh.Ek_hizmet_ID = eh.Ek_hizmet_ID
    INNER JOIN konaklama AS k
        ON kh.Konaklama_ID = k.konaklama_id
    INNER JOIN rezervasyon AS r
        ON k.rezervasyon_id = r.rezervasyon_id
    WHERE r.Rezervasyon_durum <> 'Iptal'
      AND DATE(COALESCE(k.konaklama_gercek_giris_zamani, r.rezervasyon_planlanan_giris_tarihi)) < v_ay_bitis
      AND DATE(COALESCE(k.konaklama_gercek_cikis_zamani, r.rezervasyon_planlanan_cikis_tarihi)) > v_ay_baslangic;

    SELECT
        p_yil AS yil,
        p_ay AS ay,
        v_ay_gun_sayisi AS ay_gun_sayisi,
        v_aktif_oda_sayisi AS aktif_oda_sayisi,
        v_dolu_oda_gece AS dolu_oda_gece,
        ROUND(v_doluluk_orani, 2) AS doluluk_orani_yuzde,
        v_oda_geliri AS oda_geliri,
        v_hizmet_geliri AS ek_hizmet_geliri,
        (v_oda_geliri + v_hizmet_geliri) AS toplam_gelir;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `Bos_oda` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `Bos_oda`(IN p_baslangic_tarihi DATE,
						 IN p_bitis_tarihi DATE , 
						 IN p_oda_tipi  INT
                         )
BEGIN
SELECT o.oda_id,
	   o.oda_oda_numarasi as oda_numarasi,
       o.Oda_kat as kat,
       ot.Oda_tipi_tip_ad as tip_adi,
       ot.oda_tipi_temel_fiyat as temel_fiyat,
       o.Oda_durum as durum
       FROM Oda as o INNER JOIN oda_tipi as ot 
       ON o.Oda_tipi_id = ot.oda_tipi_id
       where o.Oda_durum <> 'Bakimda'
       AND o.Oda_tipi_id = p_oda_tipi
       AND NOT EXISTS (
			Select 1 from rezervasyon as r 
            where r.Oda_id = o.oda_id
            AND r.Rezervasyon_durum <> 'Iptal'
            AND r.rezervasyon_planlanan_giris_tarihi < p_bitis_tarihi
			AND r.rezervasyon_planlanan_cikis_tarihi > p_baslangic_tarihi
       );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `konaklama_toplam_tutar` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `konaklama_toplam_tutar`(IN p_konaklama_id INT)
BEGIN
		declare v_oda_id INT;
        DECLARE v_oda_tipi_id INT;
        DECLARE v_temel_fiyat DECIMAL(10,2) DEFAULT 0;
        DECLARE v_giris_tarihi DATE;
        DECLARE v_cikis_tarihi DATE;
        DECLARE v_aktif_tarih DATE;
        DECLARE v_gece_fiyat DECIMAL(10,2);
        DECLARE v_oda_tutari DECIMAL(10, 2) DEFAULT 0;
        DECLARE v_hizmet_tutari DECIMAL(10,2) DEFAULT 0;
        
        SELECT r.Oda_id,
			   o.Oda_tipi_id,
               ot.Oda_tipi_temel_fiyat,
               date (coalesce(k.konaklama_gercek_giris_zamani, r.rezervasyon_planlanan_giris_tarihi)),
               date (coalesce(k.konaklama_gercek_cikis_zamani, r.rezervasyon_planlanan_cikis_tarihi))
			INTO 
				v_oda_id,
                v_oda_tipi_id,
                v_temel_fiyat,
                v_giris_tarihi,
                v_cikis_tarihi
                from konaklama as k
                INNER join rezervasyon as r
					on k.rezervasyon_id = r.rezervasyon_id
				INNER JOIN oda as o
					on r.oda_id = o.oda_id
                INNER JOIN oda_tipi as ot
					on o.oda_tipi_id = ot.oda_tipi_id
				WHERE k.konaklama_id = p_konaklama_id;
                
                set v_aktif_tarih = v_giris_tarihi;
                WHILE v_aktif_tarih < v_cikis_tarihi DO
					select coalesce(
						(
							Select sf.Sezon_fiyati_gecelik_fiyat 
                            from sezon_fiyati as sf
                            where sf.oda_tipi_id = v_oda_tipi_id
								AND v_aktif_tarih >= sf.Sezon_fiyati_baslangic_tarihi
								AND v_aktif_tarih <= sf.Sezon_fiyati_bitis_tarihi
							ORDER BY sf.Sezon_fiyati_id DESC
                            LIMIT 1
						),
                        v_temel_fiyat
				) INTO v_gece_fiyat;
                
                set v_oda_tutari = v_oda_tutari + coalesce(v_gece_fiyat, 0);
                set v_aktif_tarih = date_add(v_aktif_tarih, INTERVAL 1 DAY);
                END WHILE;
                
                select coalesce(SUM (kh.Konaklama_hizmeti_adet * eh.Ek_hizmet_birim_fiyat), 0)
                INTO v_hizmet_tutari
                from konaklama_hizmeti as kh
                INNER JOIN ek_hizmet as eh
					on kh.Ek_hizmet_ID = eh.Ek_hizmet_ID
				where kh.Konaklama_ID = p_konaklama_id;
                
                Select 
					p_konaklama_id as konaklama_id,
                    v_oda_tutari as oda_tutari,
                    v_hizmet_tutari as ek_hizmet_tutari,
                    (v_oda_tutari + v_hizmet_tutari) as genel_toplam;
    END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_Checkout_Transaction` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_Checkout_Transaction`(
    IN p_konaklama_id INT,
    IN p_checkout_personel_id INT,
    IN p_odeme_tutar DECIMAL(10,2),
    IN p_odeme_turu VARCHAR(30),
    OUT p_durum VARCHAR(255)
)
proc_body: BEGIN
    DECLARE v_rezervasyon_id INT DEFAULT NULL;
    DECLARE v_oda_id INT DEFAULT NULL;
    DECLARE v_mevcut_cikis DATETIME DEFAULT NULL;
    DECLARE v_personel_var INT DEFAULT 0;
    DECLARE v_hata_mesaji VARCHAR(200) DEFAULT 'Beklenmeyen veritabani hatasi';

    DECLARE CONTINUE HANDLER FOR NOT FOUND
    BEGIN
    END;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1 v_hata_mesaji = MESSAGE_TEXT;
        ROLLBACK;
        SET p_durum = CONCAT('BASARISIZ (ROLLBACK): ', v_hata_mesaji);
    END;

    IF p_konaklama_id IS NULL OR p_konaklama_id <= 0 THEN
        SET p_durum = 'BASARISIZ (ROLLBACK): Gecersiz Konaklama_ID.';
        LEAVE proc_body;
    END IF;

    IF p_odeme_tutar IS NULL OR p_odeme_tutar <= 0 THEN
        SET p_durum = 'BASARISIZ (ROLLBACK): Odeme tutari 0 veya negatif olamaz.';
        LEAVE proc_body;
    END IF;

    IF p_odeme_turu IS NULL OR LOWER(TRIM(p_odeme_turu)) NOT IN ('nakit', 'kart') THEN
        SET p_durum = 'BASARISIZ (ROLLBACK): Odeme turu yalnizca nakit veya kart olabilir.';
        LEAVE proc_body;
    END IF;

    START TRANSACTION;

        -- 1. Konaklama kaydını kilitle ve oku
        SELECT Rezervasyon_ID, Konaklama_gercek_cikis_zamani
        INTO v_rezervasyon_id, v_mevcut_cikis
        FROM konaklama
        WHERE Konaklama_ID = p_konaklama_id
        FOR UPDATE;

        IF v_rezervasyon_id IS NULL THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Konaklama kaydi bulunamadi';
        END IF;

        IF v_mevcut_cikis IS NOT NULL THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Bu konaklama zaten kapatilmis';
        END IF;

        -- Check-out personeli verildiyse geçerliliğini kontrol et
        IF p_checkout_personel_id IS NOT NULL THEN
            SELECT COUNT(*) INTO v_personel_var
            FROM personel
            WHERE Personel_ID = p_checkout_personel_id;

            IF v_personel_var = 0 THEN
                SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Gecersiz checkout_Personel_ID';
            END IF;
        END IF;

        -- Bağlı rezervasyonu kilitle ve Oda_ID'yi al
        SELECT Oda_ID
        INTO v_oda_id
        FROM rezervasyon
        WHERE Rezervasyon_ID = v_rezervasyon_id
        FOR UPDATE;

        IF v_oda_id IS NULL THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Bagli rezervasyon veya Oda_ID bulunamadi';
        END IF;

        -- İlgili odayı kilitle
        SELECT Oda_ID
        FROM oda
        WHERE Oda_ID = v_oda_id
        FOR UPDATE;

        -- 2. Konaklamayı kapat
        UPDATE konaklama
        SET Konaklama_gercek_cikis_zamani = NOW(),
            checkout_Personel_ID = COALESCE(p_checkout_personel_id, checkout_Personel_ID)
        WHERE Konaklama_ID = p_konaklama_id;

        -- Bağlı rezervasyonu tamamlandı yap
        UPDATE rezervasyon
        SET Rezervasyon_durum = 'tamamlandi'
        WHERE Rezervasyon_ID = v_rezervasyon_id;

        -- 3. Ödemeyi kaydet
        INSERT INTO odeme (Konaklama_ID, Odeme_tutar, Odeme_odeme_turu, Odeme_tarihi)
        VALUES (p_konaklama_id, p_odeme_tutar, LOWER(TRIM(p_odeme_turu)), CURDATE());

        -- 4. Oda durumunu 'Temizlikte' yap
        UPDATE oda
        SET Oda_durum = 'Temizlikte'
        WHERE Oda_ID = v_oda_id;

    COMMIT;
    SET p_durum = 'BASARILI (COMMIT): Check-out, odeme ve oda guncellemesi tamamlandi.';
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `v_gunun_giris_cikis`
--

/*!50001 DROP VIEW IF EXISTS `v_gunun_giris_cikis`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_gunun_giris_cikis` AS select 'Giris' AS `Islem_turu`,`r`.`Rezervasyon_ID` AS `Rezervasyon_ID`,concat(`m`.`Misafir_ad`,' ',`m`.`Misafir_soyad`) AS `Misafir_adi`,`o`.`Oda_oda_numarasi` AS `Oda_oda_numarasi`,`r`.`Rezervasyon_planlanan_giris_tarihi` AS `Islem_tarihi`,`r`.`Rezervasyon_durum` AS `Rezervasyon_durum` from ((`rezervasyon` `r` join `misafir` `m` on((`r`.`Misafir_ID` = `m`.`Misafir_ID`))) join `oda` `o` on((`r`.`Oda_ID` = `o`.`Oda_ID`))) where ((`r`.`Rezervasyon_planlanan_giris_tarihi` = curdate()) and (`r`.`Rezervasyon_durum` = 'Onaylandi')) union all select 'Cikis' AS `Islem_turu`,`r`.`Rezervasyon_ID` AS `Rezervasyon_ID`,concat(`m`.`Misafir_ad`,' ',`m`.`Misafir_soyad`) AS `Misafir_adi`,`o`.`Oda_oda_numarasi` AS `Oda_oda_numarasi`,`r`.`Rezervasyon_planlanan_cikis_tarihi` AS `Islem_tarihi`,`r`.`Rezervasyon_durum` AS `Rezervasyon_durum` from ((`rezervasyon` `r` join `misafir` `m` on((`r`.`Misafir_ID` = `m`.`Misafir_ID`))) join `oda` `o` on((`r`.`Oda_ID` = `o`.`Oda_ID`))) where ((`r`.`Rezervasyon_planlanan_cikis_tarihi` = curdate()) and (`r`.`Rezervasyon_durum` = 'Onaylandi')) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_oda_durumu_son_temizlik`
--

/*!50001 DROP VIEW IF EXISTS `v_oda_durumu_son_temizlik`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_oda_durumu_son_temizlik` AS select `o`.`Oda_oda_numarasi` AS `Oda_oda_numarasi`,`o`.`Oda_kat` AS `Oda_kat`,`o`.`Oda_durum` AS `Oda_durum`,max(`tk`.`Temizlik_kayit_tarih`) AS `Son_temizlik_tarihi` from (`oda` `o` left join `temizlik_kaydi` `tk` on(((`o`.`Oda_ID` = `tk`.`Oda_ID`) and (`tk`.`Temizlik_kayit_durum` = 'tamamlandi')))) group by `o`.`Oda_ID`,`o`.`Oda_oda_numarasi`,`o`.`Oda_kat`,`o`.`Oda_durum` */;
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

-- Dump completed on 2026-12-18 22:32:39
