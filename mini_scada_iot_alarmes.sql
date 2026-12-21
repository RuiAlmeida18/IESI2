-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: mini_scada_iot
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
-- Table structure for table `alarmes`
--

DROP TABLE IF EXISTS `alarmes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `alarmes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `sensor_id` int NOT NULL,
  `leitura_id` int DEFAULT NULL,
  `limite_id` int DEFAULT NULL,
  `valor_registado` decimal(12,3) NOT NULL,
  `tipo_limite_ultrapassado` enum('MINIMO','MAXIMO') COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor_limite` decimal(12,3) NOT NULL,
  `severidade` enum('BAIXA','MEDIA','ALTA','CRITICA') COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` enum('ATIVO','RECONHECIDO','RESOLVIDO') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ATIVO',
  `mensagem` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reconhecido_por` int DEFAULT NULL,
  `reconhecido_em` datetime DEFAULT NULL,
  `resolvido_por` int DEFAULT NULL,
  `resolvido_em` datetime DEFAULT NULL,
  `data_hora` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_alarmes_leitura` (`leitura_id`),
  KEY `fk_alarmes_limite` (`limite_id`),
  KEY `fk_alarmes_reconhecido_por` (`reconhecido_por`),
  KEY `fk_alarmes_resolvido_por` (`resolvido_por`),
  KEY `idx_alarmes_estado` (`estado`),
  KEY `idx_alarmes_sensor_data` (`sensor_id`,`data_hora`),
  CONSTRAINT `fk_alarmes_leitura` FOREIGN KEY (`leitura_id`) REFERENCES `leituras` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_alarmes_limite` FOREIGN KEY (`limite_id`) REFERENCES `limites` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_alarmes_reconhecido_por` FOREIGN KEY (`reconhecido_por`) REFERENCES `utilizadores` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_alarmes_resolvido_por` FOREIGN KEY (`resolvido_por`) REFERENCES `utilizadores` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_alarmes_sensor` FOREIGN KEY (`sensor_id`) REFERENCES `sensores` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-17 11:52:52
