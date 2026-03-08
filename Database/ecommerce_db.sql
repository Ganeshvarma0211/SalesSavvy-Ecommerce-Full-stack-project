-- MySQL dump 10.13  Distrib 8.0.38, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: salesdb
-- ------------------------------------------------------
-- Server version	8.0.39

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
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `product_id` int NOT NULL,
  `quantity` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`,`product_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
INSERT INTO `cart` VALUES (13,1,2,1);
/*!40000 ALTER TABLE `cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `category_name` varchar(255) NOT NULL,
  PRIMARY KEY (`category_id`),
  UNIQUE KEY `category_name` (`category_name`),
  UNIQUE KEY `UK41g4n0emuvcm3qyf1f6cn43c0` (`category_name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (3,'Accessories'),(5,'Mobile Accessories'),(4,'Mobiles'),(2,'Pants'),(1,'Shirts');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jwt_token`
--

DROP TABLE IF EXISTS `jwt_token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jwt_token` (
  `token_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` varchar(255) DEFAULT NULL,
  `expiry_at` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`token_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `jwt_token_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=88 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jwt_token`
--

LOCK TABLES `jwt_token` WRITE;
/*!40000 ALTER TABLE `jwt_token` DISABLE KEYS */;
INSERT INTO `jwt_token` VALUES (1,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3NjU1NDk0MDAsImV4cCI6MTc2NTU1MzAwMH0.6XE7jQtAe80IZuoa5w6DkbWa05EANYwGfwuCvTGeFn6piywP6u2ocCXpumUziV8R-joZiy76m-ga6xZbybO-bw','2025-12-12T19:53:20.231238800','2025-12-12T20:53:20.231238800'),(2,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3NjU1NDk0MDEsImV4cCI6MTc2NTU1MzAwMX0.oxuX-uZh3F2PiLZMIGCY8aKZ_lALiT0Ye8XFktoUj19A-u_Js4OdHEHttRAxMN5lBm66TBjg92eGZxpFB0NlVg','2025-12-12T19:53:21.070526800','2025-12-12T20:53:21.070526800'),(3,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3NjU1NDk0MDksImV4cCI6MTc2NTU1MzAwOX0.GcHcajod6vBTVXiR1aPBfzkAGZSU2g6k-UhWtsJJ_nHCV_p7kcMltoAEf6G5CGzROVwE_PA1FLq11dYj3FdTDA','2025-12-12T19:53:29.135201100','2025-12-12T20:53:29.135201100'),(4,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3NjU1NDk0NjgsImV4cCI6MTc2NTU1MzA2OH0.ZLss-seHRPIThVON2o81fVtgEI_x4l1Bwcggfw1ZnsvcVF3obM9F0yd8Wiy-bPsZNbv_MYr-l9Y5OoRGDar-gQ','2025-12-12T19:54:28.834352500','2025-12-12T20:54:28.834352500'),(5,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3NjU1NTEzNjQsImV4cCI6MTc2NTU1NDk2NH0.HAh8beiCGllAzh7ujs5kJgqEmYtFqPOUNp2_zQzcNcYJt6qBbXKElQitzqT2gTeSUuOTqyhusMd-aCFkx_REJg','2025-12-12T20:26:04.168572300','2025-12-12T21:26:04.172765100'),(6,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3NjU1NTE0MDIsImV4cCI6MTc2NTU1NTAwMn0._LA1_KjEchg1HM1WWsUEaWyf1NeU60zJjB9BgKg-Y14tEBxrH8wvSU4c3hyLTQgRCkVt1uhRj-EyPbeTqQKXyQ','2025-12-12T20:26:42.775150300','2025-12-12T21:26:42.775150300'),(7,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3NjU2MjczNjQsImV4cCI6MTc2NTYzMDk2NH0.HN5UPH2FN7U2CiEluAAlyMRX_1AlEZPeJMdr8blASkzK0sNol0Xdp0XDQJmu_BPZyLk92LUmRJwKOpYRQhHwTQ','2025-12-13T17:32:44.396013400','2025-12-13T18:32:44.396013400'),(8,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3NjU2MjczNzksImV4cCI6MTc2NTYzMDk3OX0.X8Xgs6DuxWHp-eZ8X6B1ab4JBZpBLSVcmKYtrvg2qkJTsMtPw7MJXqCIc2K_sNIeXADycO2iAi7gAmEnzLNGHA','2025-12-13T17:32:59.927095800','2025-12-13T18:32:59.927095800'),(9,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3NjU2Mjc2MzAsImV4cCI6MTc2NTYzMTIzMH0.ESN_o87dNROwZcnaRf23UTjYH_NRb4cqdjFXEYoq5LAU7u97XpbmRjN7r1ySwSvWE81g5qbPmMSyq7qyklikBw','2025-12-13T17:37:10.040021700','2025-12-13T18:37:10.040021700'),(10,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3NjU2Mjc2NDksImV4cCI6MTc2NTYzMTI0OX0.yiVKwBeD3UgCSgLsJOwyMcAIhJxbkPGGZnzMBNaQXt_9oJeTctpGXcphRwgUotmYCdxgAvQWFwsgxxh5zomvfw','2025-12-13T17:37:29.712959800','2025-12-13T18:37:29.712959800'),(11,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3NjU2Mjc5ODMsImV4cCI6MTc2NTYzMTU4M30.GGyvf_USAmdrl9eOY1BGO7OJ8y_fh_wiLeMU5Fct-wnh6h2Zr1rHqArPQWNRFEQMYHUZPP3DdtumhhScZCFKUQ','2025-12-13T17:43:03.537713400','2025-12-13T18:43:03.537713400'),(12,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3NjU2MzM3ODgsImV4cCI6MTc2NTYzNzM4OH0.pZvn09IkskeIzNoxFDQQk6Mqgxt0msoXthYh1amkalENI7M7UR5vmOP6po4cE7Ut7ZVeGYCtokfoeumjnaPQAA','2025-12-13T19:19:48.547668900','2025-12-13T20:19:48.547668900'),(13,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3NjU2MzM3ODgsImV4cCI6MTc2NTYzNzM4OH0.pZvn09IkskeIzNoxFDQQk6Mqgxt0msoXthYh1amkalENI7M7UR5vmOP6po4cE7Ut7ZVeGYCtokfoeumjnaPQAA','2025-12-13T19:19:48.595340700','2025-12-13T20:19:48.595340700'),(14,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3NjU2MzM5NjYsImV4cCI6MTc2NTYzNzU2Nn0.M51mArVftdZs35aivvWEP7jUtLVm9RWSXib6OoDnxLcbg1QAtH2TV9Nia_4Otr8tEYJNqxWcd4NOkUMvOBC6Gg','2025-12-13T19:22:46.832454700','2025-12-13T20:22:46.832454700'),(15,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3NjU2MzgzMDQsImV4cCI6MTc2NTY0MTkwNH0.COUnOjhnF7Zo96AM9a-VqQVSDdYIZVlGLoJvI8z1gLHLiGPo7ZWhGMctW9QgpbMwn4MqAwclQf7Z7kS3S3c50g','2025-12-13T20:35:04.204050200','2025-12-13T21:35:04.204050200'),(16,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3NjU2NDAyMzIsImV4cCI6MTc2NTY0MzgzMn0.aQ64uI9mq3dGkyScmV7MDssDPi1Q0hdAZJ906B3acEqmX12hquShGRk4P10e7_YHzfoxTfkJPjLKBCWoQlU7xQ','2025-12-13T21:07:12.229339100','2025-12-13T22:07:12.229339100'),(17,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3NjU2NDAyNjksImV4cCI6MTc2NTY0Mzg2OX0.bTu-U5cwrvsfj4oqhtLzS1u0jiFD7eyEzPfT6e9hTmBjw4LSkFM1rm9iV-v78uB7gF2Rpc2pvah_f7SSOrDrxw','2025-12-13T21:07:49.947874400','2025-12-13T22:07:49.947874400'),(18,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3NjU2NDM2NzAsImV4cCI6MTc2NTY0NzI3MH0.RizXLaOJapUM3R5dtGN7HLd_7XijU_NxqlFj9MghDJUT7UqOrXB3NMTB0iPOzH9PZeoDTedSfEIcHv68NtbmaQ','2025-12-13T22:04:30.214879600','2025-12-13T23:04:30.214879600'),(19,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3NjU2ODc2NjIsImV4cCI6MTc2NTY5MTI2Mn0._ogn1-p2d8unY5HN5q-xaI3qaBLx_0_gAtx-FrgwqxJlZa3yciEchcrIgDBvFOffMtditPcHES79ZMH95w5UZw','2025-12-14T10:17:42.270786400','2025-12-14T11:17:42.270786400'),(20,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3Njk2MDY4ODAsImV4cCI6MTc2OTYxMDQ4MH0.zxSWH9bkY0iuLeACrnUECh55p6BQriNJrjdcqPrTV0tyykdNdiJgVOk426zVaqY7LInLZzK4noS32SynO7Yv1w','2026-01-28T18:58:00.357404100','2026-01-28T19:58:00.357404100'),(21,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3Njk2MDY4ODAsImV4cCI6MTc2OTYxMDQ4MH0.zxSWH9bkY0iuLeACrnUECh55p6BQriNJrjdcqPrTV0tyykdNdiJgVOk426zVaqY7LInLZzK4noS32SynO7Yv1w','2026-01-28T18:58:00.460877500','2026-01-28T19:58:00.460877500'),(22,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3Njk2MTM3MjgsImV4cCI6MTc2OTYxNzMyOH0.y9OcfY52rv4E0BzrQzvY4FlO-dEnsU5bXcV4YtA9PpqgEoh3y-RTIf6FdKeXTB8piDkgs09Ybzytrzd-Kmn2PA','2026-01-28T20:52:08.942716700','2026-01-28T21:52:08.943595900'),(23,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3Njk2MTY5OTgsImV4cCI6MTc2OTYyMDU5OH0.NI3PfQVSM0FWZvRKSaG7rfyJd3OfPU74BC3Bc6WmzH8VvxG5wJ1NxDL3AzTVi9KQ1djq1oLkKugweCqipdFinw','2026-01-28T21:46:38.547256600','2026-01-28T22:46:38.548261900'),(24,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3Njk2MTcyMTIsImV4cCI6MTc2OTYyMDgxMn0.YOLgyfw7O_bkIQKLjmUyP-_7uu-IB4avbFCY-SaplXAQglUiH264FUQvWXzy2tZb-C_oYVvnmrZk1K12rMulYQ','2026-01-28T21:50:12.757777500','2026-01-28T22:50:12.757777500'),(25,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3Njk2OTE2ODAsImV4cCI6MTc2OTY5NTI4MH0.KcgJVeyGpUy_tNvZq5anmo536vqhne59fXH9ibxz-cj8JRusdAMregnVw2vhz7TDoZxQeH6LrU1GixNYB1vRRQ','2026-01-29T18:31:21.000480400','2026-01-29T19:31:21.000480400'),(26,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3Njk2OTE4ODksImV4cCI6MTc2OTY5NTQ4OX0.AbeZnPkVxUUh9eTXC1hl5CwceU0w1LFmdJ6SFNcpoUvYm2MO5r7q1USXgUN1dQvhKYopeTQcNX_Upi03Tvv2pg','2026-01-29T18:34:49.081714700','2026-01-29T19:34:49.081714700'),(27,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3Njk2OTIxNjcsImV4cCI6MTc2OTY5NTc2N30.HC7qIC0pMsnL9J5fPfkAP_VBGkUS2wqYUxiKeZx5I3jVtogVFTe3M0CconPaAB2iDcr2-2eWn4tCjtnazOrQVg','2026-01-29T18:39:27.073830100','2026-01-29T19:39:27.075483600'),(28,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3Njk3MDEzMjIsImV4cCI6MTc2OTcwNDkyMn0.R-fGqUdARX9sjohIyAQjS8T2-v8sscl1xEr7oyUCje-gpHaFTYbwd-SiAy25xh6y20myN-2g87srrO1VtJpzKQ','2026-01-29T21:12:02.483554600','2026-01-29T22:12:02.483554600'),(29,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3Njk3NDk5MDQsImV4cCI6MTc2OTc1MzUwNH0.0cKqyM8mKy7usDRc58HoT99motO73Srn43vCsW5rBkl8d2Pbbnjb5lRC9OSYAbnK8aurcpmrHLnHQgX0cqvXhw','2026-01-30T10:41:44.605645600','2026-01-30T11:41:44.605645600'),(30,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3Njk3NTA5NzcsImV4cCI6MTc2OTc1NDU3N30.T10YVaCZkXiipzxYhm0bOd9VUhDIl5oDiA_hXxyjX9vbKni2TlwtxoF3tZpNoj5KpFGMLbsmJqhwLX_rCtSOng','2026-01-30T10:59:37.160514900','2026-01-30T11:59:37.160514900'),(31,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3Njk3ODE5MDksImV4cCI6MTc2OTc4NTUwOX0.tAbXcNt1xDhv2qTltojnmLHRJzeU9fnuA1WxDOe_reVf_YIPjXE9eoKJv-n9h_ToM4CKgsrY39LnwFt9unUDPw','2026-01-30T19:35:09.665612500','2026-01-30T20:35:09.670112700'),(32,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3NzAwMTI5MjAsImV4cCI6MTc3MDAxNjUyMH0.jZ7N0Kuhz4qN9qw_EcU-4gLMq5tqUAq3HZwEgpv5piboXxbSMYXccZmPC0E6UtZfpMJcB7AxxQzJU0TiOe_cKw','2026-02-02T11:45:20.511977100','2026-02-02T12:45:20.511977100'),(33,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3NzAwMTMyMDIsImV4cCI6MTc3MDAxNjgwMn0.dc-8OayhDNaLTxsyjygQsja2zEey8c7x3GN3Ulo-B2hjycOXhOIPOCBzEKJUyh0IrPztc9rk8hIgx9SVs9iIQg','2026-02-02T11:50:02.425839','2026-02-02T12:50:02.425839'),(34,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3NzAwMTM0NTQsImV4cCI6MTc3MDAxNzA1NH0.OXzrAdjHufYmx0mgXZvq5qNRulopxRJioSW00O-1gnubNrYSrZHGrZWBHhbEKrRjvkqFQfVTvpS7DcDreqQGkw','2026-02-02T11:54:14.221344100','2026-02-02T12:54:14.221344100'),(35,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3NzAwMTQxNjksImV4cCI6MTc3MDAxNzc2OX0.tBeN4dGGmg5YFb7IVtNQg9BL780uvpSOcRepTLkk5jZvC6n1anz7iKWkC7wMBJ3XbUOfaRqwMViIjQsmvDk5nw','2026-02-02T12:06:09.929495600','2026-02-02T13:06:09.929495600'),(36,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3NzAwMTQzMzIsImV4cCI6MTc3MDAxNzkzMn0.q9AGnHdwnklaUCtEZ8dRMVG-aebtda0mMa5rEju85vFqTYU9H3xgrQeOb49L2Aio91cBKXED6nkfOdWEbjlpTg','2026-02-02T12:08:52.570081600','2026-02-02T13:08:52.570081600'),(37,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3NzAwMTQ0ODMsImV4cCI6MTc3MDAxODA4M30.YpwC76f7Bp8OXOKQdKUevcrL8EEa84vK5xGUiEvHfCwS2ZkTeYIsmnVO0nSySxGP6fk4a3EJTBPbxNANz_GDNA','2026-02-02T12:11:23.333071800','2026-02-02T13:11:23.333071800'),(38,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3NzAwMTQ2NzEsImV4cCI6MTc3MDAxODI3MX0.FP4x8DGpYN70hDKTsLK8YhWhGKyBulOgw1YeHPcRRabKlmWjix31Ij2SuTCjpX3plCtWC0dJSPvElq-v3hPuWg','2026-02-02T12:14:31.267856','2026-02-02T13:14:31.267856'),(39,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3NzAwMTQ5MTksImV4cCI6MTc3MDAxODUxOX0.eVcoV5mCkFyz0Ba5ldmJF_6TH40x3ddlWl3eUEShO5hvYfGdjnQGB7XjNAn_6UpUUHjNiXHJKonTfbNun-fmEQ','2026-02-02T12:18:40.031092','2026-02-02T13:18:40.031092'),(40,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJHYW5lc2giLCJpYXQiOjE3NzAwMTU2MjUsImV4cCI6MTc3MDAxOTIyNX0.6o_gxoq-ZhImYofc2NX-8jZOJb2X1MUqrr1FiSi7RRQm9pan51KK6ztv7vXHW6kRh77EQlTqhqLISBtx6XeVxw','2026-02-02T12:30:25.047870','2026-02-02T13:30:25.047870'),(41,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcwMDE2MTMwLCJleHAiOjE3NzAwMTk3MzB9.u2Rsdi0VAItkWKTDY5a2UtMDBYgrBpCv2y-UsRyXcm7-Z31KD-yhBWHf9A2zN36O-iZ9RgefhYfOzGddUPujVQ','2026-02-02T12:38:50.480708100','2026-02-02T13:38:50.480708100'),(42,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcwMDE2MjMwLCJleHAiOjE3NzAwMTk4MzB9.5etZ4k_6AzXFX6NmtfbBQkIqhrEcLzVCot3XqZ3f1D25K7qMGMZ6XJEbOyPiY1mrf1SBwmEsP9AtBA4JDpEoxQ','2026-02-02T12:40:30.675474300','2026-02-02T13:40:30.675474300'),(43,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcwNjExODc3LCJleHAiOjE3NzA2MTU0Nzd9.IGurtmPVJUi1wV61EG_75tJ5wfaQI9NDEQ1jBMS4qQ9ccPG6alOYvuk68BFRsoA7W7W74CAD7jCBE6iHbQtjIg','2026-02-09T10:07:57.521590900','2026-02-09T11:07:57.521590900'),(44,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcwODk3NTczLCJleHAiOjE3NzA5MDExNzN9.1s5kuJLlRsel1lwGl1Luh1lkGkfa-UUMuS-0achsF8qoXS35O422YoQ0kt2F3HHk3T1a62kyhhG_RfSWlpU0Kg','2026-02-12T17:29:33.767042700','2026-02-12T18:29:33.767042700'),(45,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcwOTAyNTAxLCJleHAiOjE3NzA5MDYxMDF9.kQc4541EM2qHPhBaxV0zOFA0o1AFQTYWXd8aBDjiT8s1_TSLEH3VTVhdPMlRyibFdN0gIUfN0kFZLeoLLaOHsQ','2026-02-12T18:51:41.536862500','2026-02-12T19:51:41.537966800'),(46,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcwOTAyNTk5LCJleHAiOjE3NzA5MDYxOTl9.nkBm1HRxkCgnNfqZQEceq1xobKF8REVZEZ2eOOrBoXPplxwS4AXf4gjxeWkFrj3EpkpIJh1zpU6XONszTeuvTA','2026-02-12T18:53:19.824226900','2026-02-12T19:53:19.824226900'),(47,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcwOTA3NzY0LCJleHAiOjE3NzA5MTEzNjR9.NuehgBY2Ys_kDcwPjMSzRX9fEoVbH8QCIwZ9tjfJnysh1kIYAPDOW96TlRtofNWqZi74OynvDbmHhWHoeQ9ifg','2026-02-12T20:19:24.450344400','2026-02-12T21:19:24.450344400'),(48,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcwOTA4Mjg5LCJleHAiOjE3NzA5MTE4ODl9.htgZ5WmS48hUyP08hWXcAqNTgHsuEsx2x4g-0u49cEqIhIeXoo1iGQ3hU2DEJnpGz1nEvj07ErF13u103stsSw','2026-02-12T20:28:09.157368400','2026-02-12T21:28:09.157368400'),(49,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcwOTA5NzM4LCJleHAiOjE3NzA5MTMzMzh9.NElGIzmQm5gOQhVVx4YX9gnKb7BqID1a7hVeVilLG0Gp1iqEfTfJVGU11h9Pfls5z8cz-lMhwF_CVVc8DpsQKg','2026-02-12T20:52:18.555103900','2026-02-12T21:52:18.555103900'),(50,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcwOTEwOTY4LCJleHAiOjE3NzA5MTQ1Njh9.GMRLT898saklt5DJPkLcBL6pX9Vkcnq6fnkWfYR1eTm_XSa81rdOskzvh8KVja1nXVdQipOtod06V6xgYzW3wQ','2026-02-12T21:12:48.870794900','2026-02-12T22:12:48.870794900'),(51,2,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJ2aXB1bEBnbWFpbC5jb20iLCJpYXQiOjE3NzA5MTE0NzcsImV4cCI6MTc3MDkxNTA3N30.QCD4akR0H9acH4y_xhRGN-ILyV2PG0G8hPYPeR9Em-Y2PGDYiVCAvzSzTX9pDiZA-RkhHFxskkknvEZ8kwkV6g','2026-02-12T21:21:17.318747400','2026-02-12T22:21:17.318747400'),(52,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcwOTEyNzExLCJleHAiOjE3NzA5MTYzMTF9.c6akSw7_JAPWU6cGSCJBWADC7UiVRQnzYje8T2G5UokscR6jYeZq9ofopPGfFj--b4CpGvqOgY2veQunfMujPA','2026-02-12T21:41:51.362061400','2026-02-12T22:41:51.362061400'),(53,2,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJ2aXB1bEBnbWFpbC5jb20iLCJpYXQiOjE3NzA5MTM5OTUsImV4cCI6MTc3MDkxNzU5NX0.JXlaNCiiEoe--y-vWuAzJN9T5u3G-Unx6oOu2YlQ4hFZnx1IfWIaN-t8GCcY0cj7BwSmpJPrfWgMIZfi0qPCYw','2026-02-12T22:03:15.766429200','2026-02-12T23:03:15.766429200'),(54,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcwOTE1NDE4LCJleHAiOjE3NzA5MTkwMTh9.CuNZCRXJ2hG-LDY9vIeVqtyUaW9jPfmq-TE01cx-oje_lagPKSqWMLYw-gVeRtnXhi9e_5B2i5lXZx4BnOi5zQ','2026-02-12T22:26:58.593659100','2026-02-12T23:26:58.593659100'),(55,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcwOTU3MjY0LCJleHAiOjE3NzA5NjA4NjR9.JE9DYR0c5v41DstSbolrj5Vr8TDmEpdnpgoVqoF0clz0B1dewlVw_vmd37A58qZW9e2TzTWSMnMLVL26UdaeSQ','2026-02-13T10:04:24.442576900','2026-02-13T11:04:24.442576900'),(56,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcwOTYwOTE1LCJleHAiOjE3NzA5NjQ1MTV9.lNoG9m5ThaRFXiJV14iaXEfAs9FV4u_-Q9GRs_CYTZ_va6mOKiBj_CdGu742S2AZBjBv7nG7Nk9N5-t_PMbxaQ','2026-02-13T11:05:15.934013300','2026-02-13T12:05:15.934013300'),(57,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcxNTkwOTUwLCJleHAiOjE3NzE1OTQ1NTB9.VjTaKQpPVPfY_utruMOiF6n3lFX9cs6Gd99dhZ3yWgWQXUCFEvPE38KoWWzA_3uac-E5UQUyNjBRFPvrW64S-A','2026-02-20T18:05:50.312792200','2026-02-20T19:05:50.312792200'),(58,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcxNTkxODg1LCJleHAiOjE3NzE1OTU0ODV9.xU5wZzrr8aOJJAScoThxsXCuQ5whel1y8E3UtuibwDlmMeHNWPvIHBoEJD6X-VOfz1wc_xeG2fcT5HbtCyOMdw','2026-02-20T18:21:25.519558','2026-02-20T19:21:25.519558'),(59,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcxNjAzMDE2LCJleHAiOjE3NzE2MDY2MTZ9.oBl5XqpYT8hafsG2Eo8vacjwTVrcXppDOHQ666amGy5mrd_39ctotuO3x7XwmNyKhJ0WW9qZehPmGtoaKqJ9EA','2026-02-20T21:26:56.976650900','2026-02-20T22:26:56.976650900'),(60,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcxNjQ3NTE4LCJleHAiOjE3NzE2NTExMTh9.vgvLtAtCgYWPTsfXrpj7PTmrUdlEGsQYtfJwPpJqYU1K0WwpAxrD4MlS0e2RALcCCi8vcaf1jE7nRZ39sPf3dg','2026-02-21T09:48:38.620034900','2026-02-21T10:48:38.620034900'),(61,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcxNjQ4MTM0LCJleHAiOjE3NzE2NTE3MzR9.0KZSDsy_xWOoA-JB7uUnPKyHn2qVa-TFyDyqDWc9z1lp4jOjLWnHbCp_7BrG23I02vLMorOJzn-2ktiJTVBT8A','2026-02-21T09:58:54.162861300','2026-02-21T10:58:54.162861300'),(62,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcxNjg2Mzg2LCJleHAiOjE3NzE2ODk5ODZ9.GhiB4s-pG97MDSh5NMRSwiKqEge15Hjo45F_Pi6ztBQTp84kme-qTfKORiFrTQE5P63twVRhLSwX7qU1E9_bEg','2026-02-21T20:36:26.330908500','2026-02-21T21:36:26.334014700'),(63,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcxNzM3ODc1LCJleHAiOjE3NzE3NDE0NzV9.nXi7eSfIqKGehygMHKSZMKC2KZ6nzKVV6mQS3Q31ZItTMPu5cJ-uwr8mZ_twbdXObGbRfm-U_lex6Db-ikC_2g','2026-02-22T10:54:35.711218800','2026-02-22T11:54:35.711218800'),(64,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcxNzM4MTAzLCJleHAiOjE3NzE3NDE3MDN9.cjbqaeAdH6lNUkokEEtG_tF9qho91V0R039oaVtWRNOPxYSR9W4KJcbCUO2nK2Xh0YGAqzFNYdngblXtx9pJug','2026-02-22T10:58:23.665044800','2026-02-22T11:58:23.665044800'),(65,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcxNzUyMTI3LCJleHAiOjE3NzE3NTU3Mjd9.NWpH1k4lLo1YRKIbt_Q9R1VjE_EypKq1Vy7ngyMwCyXUpac9pGW--QFGbeSmUr2BteKu_r9PzrUAof4BmeSt4A','2026-02-22T14:52:07.428101500','2026-02-22T15:52:07.429588'),(66,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcxNzU0NTk5LCJleHAiOjE3NzE3NTgxOTl9.NgCEga7AFpc64pHS6M75HvYFgJnq4Vo_-cDrcFJ7xqtG8JJ8z23VsbXFlIpEFc2shySA0aBEX2qlsaBWp7EDoA','2026-02-22T15:33:19.810496','2026-02-22T16:33:19.810496'),(67,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcxNzU0OTI2LCJleHAiOjE3NzE3NTg1MjZ9.oSqaxiyv0QckypDo-anRjo-Iqi4-fbFKGApC57LYinTG5ncro26pApcKgu-RYzweOUSrM8fGfr4X61GAHvfJCA','2026-02-22T15:38:46.099214900','2026-02-22T16:38:46.099214900'),(68,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcxNzc2MzQzLCJleHAiOjE3NzE3Nzk5NDN9.xtkvRw37FEBUvqLzysAfjue5tcbcb1NYguJmQqsRM6on_f_sS5CbJrloFW_A6u1BVpwhgH0253nDKou6pyQxQw','2026-02-22T21:35:43.993179300','2026-02-22T22:35:43.993179300'),(69,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcxNzc2MzQzLCJleHAiOjE3NzE3Nzk5NDN9.xtkvRw37FEBUvqLzysAfjue5tcbcb1NYguJmQqsRM6on_f_sS5CbJrloFW_A6u1BVpwhgH0253nDKou6pyQxQw','2026-02-22T21:35:43.937344900','2026-02-22T22:35:43.937344900'),(70,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcxNzc2NDg1LCJleHAiOjE3NzE3ODAwODV9.yXaE9YuZhG3aakX2UmnEx5FZVO_rmOi15xgBQTgAbSl25E3asmCKCbJa-tiOPTf7Lm-vXMDz33ikSbAaniGQJg','2026-02-22T21:38:05.708143600','2026-02-22T22:38:05.708143600'),(71,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcxNzc3ODQzLCJleHAiOjE3NzE3ODE0NDN9.9mqnP77BATpMxwns4xihReDtvnjrQ6lOlnrlvixB7VrdJIIr8kpjOicKvmRPZIcXlROsqtxA1E2sCzeP47A6Ww','2026-02-22T22:00:44.074636100','2026-02-22T23:00:44.074636100'),(72,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcxODkwNTE1LCJleHAiOjE3NzE4OTQxMTV9.tVJua-FgNKqFQZdfq3TKj6wb7ExgZYNuwpg4yD9aVJXAZFMmd96R0jrGKsT7E7KBPonoLhUzxjbH0icuSFzOpg','2026-02-24T05:18:35.927728700','2026-02-24T06:18:35.927728700'),(73,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcxODkwNTE1LCJleHAiOjE3NzE4OTQxMTV9.tVJua-FgNKqFQZdfq3TKj6wb7ExgZYNuwpg4yD9aVJXAZFMmd96R0jrGKsT7E7KBPonoLhUzxjbH0icuSFzOpg','2026-02-24T05:18:35.927728700','2026-02-24T06:18:35.927728700'),(74,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcxODkwNTc4LCJleHAiOjE3NzE4OTQxNzh9.XVQydq2LcelZs4ennHl6MR1eM4Z7BJk2uCnS5gt7sWKbnckQwvpeZzzG5vndYs45SEzVQpiv5WvS2Vvw3M7v9Q','2026-02-24T05:19:38.735217700','2026-02-24T06:19:38.735217700'),(75,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcxODkwNTc4LCJleHAiOjE3NzE4OTQxNzh9.XVQydq2LcelZs4ennHl6MR1eM4Z7BJk2uCnS5gt7sWKbnckQwvpeZzzG5vndYs45SEzVQpiv5WvS2Vvw3M7v9Q','2026-02-24T05:19:38.905921','2026-02-24T06:19:38.905921'),(76,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcxODkwNzExLCJleHAiOjE3NzE4OTQzMTF9.UV8KXsrHwA-ysDzrxnQZI1rd-iV7SHSEONrBZe4nUoGwDwWUKfn7ng2ZXDQP2rpmyVuvs4A4FHtT3HXVR2tYIQ','2026-02-24T05:21:51.391005400','2026-02-24T06:21:51.391005400'),(77,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcxOTA1ODc2LCJleHAiOjE3NzE5MDk0NzZ9.PwN_GWpAs01IqSQwRP3AGwn_cPtiATgfjA3rF94KEWqoiq5qHcwJI9MZzh5pWyR88une-0VCL8UDlFNatJpsCA','2026-02-24T09:34:36.608131100','2026-02-24T10:34:36.608131100'),(78,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcxOTA3NjExLCJleHAiOjE3NzE5MTEyMTF9.vIyMKIh_9xh4u_5gXthzluPjuzwoOPpOEcoLTWh_uCp38sOVrV-3_86-Ykx6QoTNRO0WLzmlk1Tcc7auq39jng','2026-02-24T10:03:31.912439900','2026-02-24T11:03:31.912439900'),(79,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcxOTIwMjI4LCJleHAiOjE3NzE5MjM4Mjh9.wvqL2mm-Mozpkq-Nc6ap29vLdBIa1FOPtbGSz8_bNi33aS065ClYyft8NCWVYO72pt4pyyjESC1D7ZZP71vPPg','2026-02-24T13:33:48.719244100','2026-02-24T14:33:48.719244100'),(80,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcxOTI3NDI3LCJleHAiOjE3NzE5MzEwMjd9.N3d8VUyeaZ4z7cNGUfGzg0g_zbWpnxHK_H-u-joquLUpxGNv1o0itEi4Sws4gFJBgj3vXbclXG77_wFb2YqtHg','2026-02-24T15:33:47.756695400','2026-02-24T16:33:47.756695400'),(81,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcxOTMyNjM1LCJleHAiOjE3NzE5MzYyMzV9.mteyAXLyBhOCFuXrkhgSxScqQ5WsVzMlWEDCrdgbV7PX-LJwMW1yFkJO2bLR0mDtpY_F4c_9dZgGWFJcOB3wMw','2026-02-24T17:00:35.566881300','2026-02-24T18:00:35.569940700'),(82,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcyNzk5MTU5LCJleHAiOjE3NzI4MDI3NTl9.7VqPAsI8sD-xUVkNMXnyBvk44PEirL0O8UvHnvE5yvjTf_nzZpSozFq9X3_A08MYwg6jZSbRoppBrH8l_dv_LA','2026-03-06T17:42:39.101269800','2026-03-06T18:42:39.101269800'),(83,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcyODAwMjYyLCJleHAiOjE3NzI4MDM4NjJ9.nbo3DzQlp-mPQwiYUpRsTS3LaN3moar9drMvtoekJSPv7KLp1WEsvqhsBZPiPdL49oXyCfrSizwgR07E6nDxxA','2026-03-06T18:01:02.081204100','2026-03-06T19:01:02.081204100'),(84,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcyODAxNDUzLCJleHAiOjE3NzI4MDUwNTN9.ZRt1XWBLF0yFoxEAsujpSncbhpfzNexTXoLI3z92Ut9w24yqownpicGZqwOgF_xwb-x6MXG5TDEhE2GobLFJlQ','2026-03-06T18:20:53.376055300','2026-03-06T19:20:53.376055300'),(85,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcyODAzMDA5LCJleHAiOjE3NzI4MDY2MDl9.QXmf-RC0XOEiN5wL5nUtDNtl1YuRykGZXdUlmSt6DEfK4c3uT0XsJIQsVOzDCiudVXCw5kQhJ3uFyCgFL9GRGw','2026-03-06T18:46:49.277752500','2026-03-06T19:46:49.277752500'),(86,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcyODA2OTkxLCJleHAiOjE3NzI4MTA1OTF9.2cbLX-tdJqhb91bXsgKuEAX2_4zh_uVVz2OzTJ2kIFozgvB8G4_8kkiiEU_BturY_fWBRxwnjJxITxb5LWTf2w','2026-03-06T19:53:11.112592300','2026-03-06T20:53:11.112592300'),(87,1,'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJnYW5lc2h2YXJtYS50cmltdWxhc2V0dGlAZ21haWwuY29tIiwiaWF0IjoxNzcyOTAwNDAyLCJleHAiOjE3NzI5MDQwMDJ9.kQugN7aFFgwF788ccni6xXS1gbjiuW8Z2S1p1hjtl7OTk8gUlYLAlbQIelu3vtR1MITxp65NbFUWWrrlytqoAw','2026-03-07T21:50:03.019192400','2026-03-07T22:50:03.019192400');
/*!40000 ALTER TABLE `jwt_token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `order_item_id` int NOT NULL AUTO_INCREMENT,
  `order_id` varchar(50) NOT NULL,
  `product_id` int NOT NULL,
  `quantity` int NOT NULL,
  `price_per_unit` decimal(38,2) DEFAULT NULL,
  `total_price` double NOT NULL,
  PRIMARY KEY (`order_item_id`),
  KEY `order_id` (`order_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON DELETE CASCADE,
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,'ORD-B3982C77',1,2,499.99,0),(2,'ORD-B3982C77',2,2,599.99,0),(3,'ORD-E4109689',1,2,499.99,0),(4,'ORD-E4109689',2,2,599.99,0);
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `order_id` varchar(50) NOT NULL,
  `user_id` int NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `status` enum('PLACED','CONFIRMED','SHIPPED','DELIVERED','CANCELLED') DEFAULT 'PLACED',
  `payment_status` enum('PENDING','PAID','FAILED','REFUNDED') DEFAULT 'PENDING',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `address` varchar(255) NOT NULL,
  PRIMARY KEY (`order_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES ('ORD-B3982C77',1,2199.96,'PLACED','PENDING','2026-03-06 13:17:01','2026-03-06 13:17:01','Garisepudi'),('ORD-E4109689',1,2199.96,'PLACED','PENDING','2026-03-06 14:23:38','2026-03-06 14:23:38','Garisepudi');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `productimages`
--

DROP TABLE IF EXISTS `productimages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `productimages` (
  `image_id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL,
  `image_url` text NOT NULL,
  PRIMARY KEY (`image_id`),
  KEY `FKjji6hlkuywsthaocoslq3l621` (`product_id`),
  CONSTRAINT `FKjji6hlkuywsthaocoslq3l621` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
  CONSTRAINT `productimages_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=97 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productimages`
--

LOCK TABLES `productimages` WRITE;
/*!40000 ALTER TABLE `productimages` DISABLE KEYS */;
INSERT INTO `productimages` VALUES (1,1,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt1.png'),(2,2,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt10.png'),(3,3,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt11.png'),(4,4,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt12.png'),(5,5,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt12.png'),(6,6,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt14.png'),(7,7,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt15.png'),(8,8,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt2.png'),(9,9,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt1.png'),(10,10,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt1.png'),(11,11,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt1.png'),(12,12,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt1.png'),(13,13,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt1.png'),(14,14,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt11.png'),(15,15,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt12.png'),(17,17,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt14.png'),(18,18,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt15.png'),(19,19,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt10.png'),(20,20,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph11.png'),(21,21,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph12.png'),(22,22,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph13.png'),(23,23,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph14.png'),(24,24,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph15.png'),(25,25,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph16.png'),(26,26,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph17.png'),(27,27,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph2.png'),(28,28,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph3.png'),(29,29,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph4.png'),(30,30,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph5.png'),(31,31,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/tv1.png'),(32,32,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/tv10.png'),(33,33,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/tv11.png'),(34,34,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/tv12.png'),(35,35,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/tv13.png'),(36,36,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/tv14.png'),(37,37,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/tv15.png'),(38,38,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/tv2.png'),(39,39,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/tv3.png'),(40,40,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/tv4.png'),(41,41,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/tv5.png'),(42,42,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/tv6.png'),(43,43,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/tv7.png'),(44,44,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/tv8.png'),(45,45,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/tv9.png'),(46,46,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/tv9.png'),(47,47,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt1.png'),(48,48,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt1.png'),(49,49,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt1.png'),(50,50,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt1.png'),(51,51,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph11.png'),(53,53,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt1.png'),(54,54,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph11.png'),(56,56,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt1.png'),(57,57,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph11.png'),(58,58,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph11.png'),(59,59,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt1.png'),(60,60,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph11.png'),(61,61,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt1.png'),(62,62,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph11.png'),(63,63,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph11.png'),(64,64,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph11.png'),(65,65,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt1.png'),(66,66,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph11.png'),(68,68,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph11.png'),(69,69,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt1.png'),(70,70,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt1.png'),(72,72,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph11.png'),(73,73,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt1.png'),(74,74,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/tv7.png'),(75,75,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt1.png'),(76,76,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph11.png'),(77,77,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph11.png'),(78,78,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/tv7.png'),(79,79,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt1.png'),(80,80,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt1.png'),(81,81,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt1.png'),(82,82,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt1.png'),(83,83,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph11.png'),(84,84,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph11.png'),(85,85,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph11.png'),(86,86,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph11.png'),(87,87,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph11.png'),(88,88,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph11.png'),(89,89,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph11.png'),(90,90,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph11.png'),(91,91,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph11.png'),(92,92,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph11.png'),(93,93,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph11.png'),(94,94,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/ph11.png'),(95,95,'https://production-inventory-service.s3.ap-south-1.amazonaws.com/kodnest-documents/salessavvy/COSTOMER+IMAGES/shirt1.png');
/*!40000 ALTER TABLE `productimages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `product_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `description` text,
  `price` decimal(38,2) NOT NULL,
  `stock` int NOT NULL,
  `category_id` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`product_id`),
  KEY `FKog2rp4qthbtt2lfyhfo32lsw9` (`category_id`),
  CONSTRAINT `FKog2rp4qthbtt2lfyhfo32lsw9` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`),
  CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=97 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'Shirt1','Stylish Shirt1',499.99,96,1,'2025-01-01 06:41:26','2026-03-06 14:23:38'),(2,'Shirt2','Stylish Shirt2',599.99,96,1,'2025-01-01 06:41:26','2026-03-06 14:23:38'),(3,'Shirt3','Stylish Shirt3',699.99,100,1,'2025-01-01 06:41:26','2025-01-01 06:41:26'),(4,'Shirt4','Stylish Shirt4',799.99,100,1,'2025-01-01 06:41:26','2025-01-01 06:41:26'),(5,'Shirt5','Stylish Shirt5',899.99,100,1,'2025-01-01 06:41:26','2025-01-01 06:41:26'),(6,'Shirt6','Stylish Shirt6',999.99,100,1,'2025-01-01 06:41:26','2025-01-01 06:41:26'),(7,'Shirt7','Stylish Shirt7',1099.99,100,1,'2025-01-01 06:41:26','2025-01-01 06:41:26'),(8,'Shirt8','Stylish Shirt8',1199.99,100,1,'2025-01-01 06:41:26','2025-01-01 06:41:26'),(9,'Shirt9','Stylish Shirt9',1299.99,100,1,'2025-01-01 06:41:26','2025-01-01 06:41:26'),(10,'Shirt10','Stylish Shirt10',1399.99,100,1,'2025-01-01 06:41:26','2025-01-01 06:41:26'),(11,'Shirt11','Stylish Shirt11',1499.99,100,1,'2025-01-01 06:41:26','2025-01-01 06:41:26'),(12,'Shirt12','Best Shirt In the Segment',987.00,200,1,'2025-01-27 09:28:30','2025-02-10 00:05:12'),(13,'Shirt13','Stylish Shirt13',1699.99,100,1,'2025-01-01 06:41:26','2025-01-01 06:41:26'),(14,'Shirt14','Stylish Shirt14',1799.99,100,1,'2025-01-01 06:41:26','2025-01-01 06:41:26'),(15,'Shirt15','Stylish Shirt15',1899.99,100,1,'2025-01-01 06:41:26','2025-01-01 06:41:26'),(16,'Pant1','Stylish Pant1',799.99,50,2,'2025-01-04 13:38:11','2025-01-04 13:38:11'),(17,'Pant2','Stylish Pant2',899.50,45,2,'2025-01-04 13:38:11','2025-01-04 13:38:11'),(18,'Pant3','Stylish Pant3',759.99,40,2,'2025-01-04 13:38:11','2025-01-04 13:38:11'),(19,'Pant4','Stylish Pant4',689.99,55,2,'2025-01-04 13:38:11','2025-01-04 13:38:11'),(20,'Pant5','Stylish Pant5',999.99,30,2,'2025-01-04 13:38:11','2025-01-04 13:38:11'),(21,'Pant6','Stylish Pant6',699.99,20,2,'2025-01-04 13:38:11','2025-01-04 13:38:11'),(22,'Pant7','Stylish Pant7',849.50,35,2,'2025-01-04 13:38:11','2025-01-04 13:38:11'),(23,'Pant8','Stylish Pant8',799.00,60,2,'2025-01-04 13:38:11','2025-01-04 13:38:11'),(24,'Pant9','Stylish Pant9',729.99,25,2,'2025-01-04 13:38:11','2025-01-04 13:38:11'),(25,'Pant10','Stylish Pant10',889.99,50,2,'2025-01-04 13:38:11','2025-01-04 13:38:11'),(26,'Pant11','Stylish Pant11',819.99,40,2,'2025-01-04 13:38:11','2025-01-04 13:38:11'),(27,'Shirt Colourful','Best Shirt',750.00,50,1,'2025-01-27 09:28:30','2025-01-27 09:28:30'),(28,'cool shirt','colourful shirt',800.00,50,1,'2025-01-27 09:28:30','2025-01-27 09:28:30'),(29,'Best color Shirt','Cool color shirt',900.00,90,1,'2025-01-27 09:28:30','2025-03-17 06:24:39'),(30,'Pant15','Stylish Pant15',899.99,90,2,'2025-01-04 13:38:11','2025-01-04 13:38:11'),(31,'TV1','Smart TV1 with HD display',18999.99,20,3,'2025-01-04 13:58:04','2025-01-04 14:28:22'),(32,'TV2','Smart TV2 with Full HD display',21999.50,15,3,'2025-01-04 13:58:04','2025-01-04 14:28:22'),(33,'TV3','Smart TV3 with 4K display',29999.00,10,3,'2025-01-04 13:58:04','2025-01-04 14:28:22'),(34,'TV4','Smart TV4 with HDR and Dolby Vision',25999.99,12,3,'2025-01-04 13:58:04','2025-01-04 14:28:22'),(35,'TV5','Smart TV5 with Ultra HD screen',34999.99,8,3,'2025-01-04 13:58:04','2025-01-04 14:28:22'),(36,'TV6','Smart TV6 with Alexa Built-in',27999.50,18,3,'2025-01-04 13:58:04','2025-01-04 14:28:22'),(37,'TV7','Smart TV7 with Android OS',22999.00,22,3,'2025-01-04 13:58:04','2025-01-04 14:28:22'),(38,'TV8','Smart TV8 with High Refresh Rate',31999.99,14,3,'2025-01-04 13:58:04','2025-01-04 14:28:22'),(39,'TV9','Smart TV9 with Thin Bezels',24999.99,20,3,'2025-01-04 13:58:04','2025-01-04 14:28:22'),(40,'TV10','Smart TV10 with AI Upscaling',39999.00,5,3,'2025-01-04 13:58:04','2025-01-04 14:28:22'),(41,'Speaker','Worlds BEst',12999.99,50,3,'2025-01-04 14:01:27','2025-01-04 14:44:51'),(42,'Nikon DSLR','Indias best',8999.50,75,3,'2025-01-04 14:01:27','2025-01-04 14:44:51'),(43,'NIK DSLR2','Sales Choice',15999.00,40,3,'2025-01-04 14:01:27','2025-01-04 14:44:51'),(44,'NIC DSLR3','Capture Nik',19999.99,30,3,'2025-01-04 14:01:27','2025-01-04 14:44:51'),(45,'LAPTOP','Smart TV15 with AI Upscaling',24999.99,25,3,'2025-01-04 14:01:27','2025-01-04 14:44:51'),(46,'Mobile1','Mobile6 with gaming chipset and high refresh rate',19999.99,50,4,'2025-01-04 14:01:27','2025-01-04 14:42:48'),(47,'Mobile2','Mobile7 with gaming chipset and high refresh rate',8999.50,55,4,'2025-01-04 14:01:27','2025-01-04 14:42:48'),(48,'Mobile3','Mobile8 with gaming chipset and high refresh rate',22999.00,50,4,'2025-01-04 14:01:27','2025-01-04 14:42:48'),(49,'Mobile4','Mobile9 with gaming chipset and high refresh rate',8999.50,55,4,'2025-01-04 14:01:27','2025-01-04 14:42:48'),(50,'Mobile5','Mobile10 with gaming chipset and high refresh rate',39999.00,50,4,'2025-01-04 14:01:27','2025-01-04 14:44:51'),(51,'Mobile6','Mobile10 with gaming chipset and high refresh rate',48765.00,30,4,'2025-01-04 14:01:27','2025-01-04 14:44:51'),(53,'Mobile8','Mobile12with gaming chipset and high refresh rate',34598.00,345,4,'2025-01-04 14:01:27','2025-01-04 14:44:51'),(54,'Mobile9','Mobile13 with gaming chipset and high refresh rate',45673.00,45,4,'2025-01-04 14:01:27','2025-01-04 14:44:51'),(56,'Mobile11','Mobile15 with gaming chipset and high refresh rate',23412.00,65,4,'2025-01-04 14:01:27','2025-01-04 14:44:51'),(57,'Mobile12','Mobile12 with gaming chipset and high refresh rate',89765.00,456,4,'2025-01-04 14:01:27','2025-01-04 14:44:51'),(58,'Mobile13','Mobile14 with gaming chipset and high refresh rate',23456.00,567,4,'2025-01-04 14:01:27','2025-01-04 14:44:51'),(59,'Mobile14','Mobile11 with gaming chipset and high refresh rate',99990.00,234,4,'2025-01-04 14:01:27','2025-01-04 14:44:51'),(60,'Mobile15','Mobile15 with gaming chipset and high refresh rate',45389.00,225,4,'2025-01-04 14:01:27','2025-01-06 09:41:42'),(61,'Mobile Accessory -1','Durable and practical mobile accessory for everyday use.',999.00,30,5,'2025-01-27 09:28:30','2025-03-17 06:28:55'),(62,'Mobile Accessory 2','Durable and practical mobile accessory for everyday use.',349.50,200,5,'2025-01-06 09:53:10','2025-01-06 09:53:10'),(63,'Mobile Accessory 3','A versatile mobile accessory with modern features.',899.00,80,5,'2025-01-06 09:53:10','2025-01-06 09:53:10'),(64,'Mobile Accessory 4','Reliable mobile accessory designed for convenience.',749.75,120,5,'2025-01-06 09:53:10','2025-01-06 09:53:10'),(65,'Mobile Accessory 5','Mobile accessory offering comfort and durability.',199.99,250,5,'2025-01-06 09:53:10','2025-01-06 09:53:10'),(66,'Mobile Accessory 6','A stylish and protective mobile accessory.',249.99,500,5,'2025-01-06 09:53:10','2025-01-06 09:53:10'),(68,'Mobile Accessory 8','An essential mobile accessory designed for convenience.',399.50,350,5,'2025-01-06 09:53:10','2025-01-06 09:53:10'),(69,'super','awesome',999.00,40,5,'2025-01-27 09:28:30','2025-08-29 01:44:06'),(70,'Mobile Accessory 10','Compact and efficient mobile accessory for all your needs.',1099.99,100,5,'2025-01-06 09:53:10','2025-01-06 09:53:10'),(71,'cool','verycool',876.00,50,5,'2025-01-27 00:33:52','2025-01-27 00:33:52'),(72,'Louies-2','Cool Louies 2.',156.99,321,1,'2025-01-21 09:03:32','2025-01-21 09:03:32'),(73,'awesome','awesome',8989.00,50,1,'2025-01-27 00:33:52','2025-08-29 01:46:02'),(74,'spykershirt','best shirt',999.00,100,1,'2025-01-22 13:27:55','2025-01-22 13:27:55'),(75,'Spy shirts','good cool',99.00,200,1,'2025-01-22 14:03:24','2025-01-22 14:03:24'),(76,'spyker hot shirt','best shirt',999.00,100,1,'2025-01-22 14:15:19','2025-01-22 14:15:19'),(77,'louies s[yker','cool hot shirt',854.00,20,1,'2025-01-22 14:18:57','2025-01-22 14:18:57'),(78,'78','marvalous',768.00,100,1,'2025-01-27 08:47:25','2025-08-29 01:49:14'),(79,'LouiesSpiker','wonderful striped shirt',899.00,200,1,'2025-01-26 23:09:32','2025-01-26 23:09:32'),(80,'spiker','adsjfkhbsjkdf',999.00,200,1,'2025-01-26 23:10:00','2025-01-26 23:10:00'),(81,'spyker12','wednc ewjhcew',999.00,20,1,'2025-01-26 23:56:17','2025-01-26 23:56:17'),(82,'gyshirt','dcjhbSJDHCac',899.00,10,1,'2025-01-27 00:02:17','2025-01-27 00:02:17'),(83,'aKS;JC','ZADJLNSV ',767.00,29,1,'2025-01-27 00:03:04','2025-01-27 00:03:04'),(84,'hgdv','wedjkcwev',644.00,10,1,'2025-01-27 00:11:08','2025-01-27 00:11:08'),(85,'sdfhjb1','sdkjvb',657.00,20,1,'2025-01-27 00:19:07','2025-01-27 00:19:07'),(86,'sdkfjn','sdfkjn',23.00,23,1,'2025-01-27 00:20:27','2025-01-27 00:20:27'),(87,'dsf','sdfb',23.00,23,1,'2025-01-27 00:23:04','2025-01-27 00:23:04'),(88,'dsfbvsdf','sdfb',23.00,21,1,'2025-01-27 00:25:04','2025-01-27 00:25:04'),(89,'shiet','asdvwefg',23.00,23,1,'2025-01-27 00:31:25','2025-01-27 00:31:25'),(90,'zdf','sdfb',23.00,23,1,'2025-01-27 00:33:52','2025-01-27 00:33:52'),(91,'shirtspyker','aschjadc',123.00,23,1,'2025-01-27 08:21:14','2025-01-27 08:21:14'),(92,'asdkjc','wdf',12.00,23,1,'2025-01-27 08:21:32','2025-01-27 08:21:32'),(93,'abc','dfghj',40.00,5,1,'2025-01-27 08:34:08','2025-01-27 08:34:08'),(94,'abc2','gyvhujnkml,',30.00,3,1,'2025-01-27 08:47:25','2025-01-27 08:47:25'),(95,'blueShirt','Awesome Blue Shirt',876.00,20,1,'2025-01-27 09:28:30','2025-01-27 00:33:52');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `user_name` varchar(255) NOT NULL,
  `role` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `user_name` (`user_name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'ganeshvarma.trimulasetti@gmail.com','$2a$10$nwTYobKNFAXjATuCTazn9eFY.XIPYHCLXmyZPwNlk0MRZF7OEonei','Ganesh','Admin','2025-12-12 14:20:38','2025-12-12 14:20:38'),(2,'vipul@gmail.com','$2a$10$zhUvVO2to0ldGr4sAkJPd.g7o.zLkPR43NlN7f1P3EGG8dbgR7Pbq','Vipul','Customer','2026-02-12 15:50:45','2026-02-12 15:50:45');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wishlist`
--

DROP TABLE IF EXISTS `wishlist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wishlist` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `product_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`,`product_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `wishlist_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `wishlist_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wishlist`
--

LOCK TABLES `wishlist` WRITE;
/*!40000 ALTER TABLE `wishlist` DISABLE KEYS */;
INSERT INTO `wishlist` VALUES (2,1,3,'2026-02-02 07:10:32'),(4,1,28,'2026-02-12 15:00:30'),(5,2,2,'2026-02-12 15:51:25'),(6,2,3,'2026-02-12 15:57:39'),(7,2,84,'2026-02-12 16:33:27'),(8,1,21,'2026-02-12 16:59:45');
/*!40000 ALTER TABLE `wishlist` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-08 12:19:11
