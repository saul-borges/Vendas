-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: vendas
-- ------------------------------------------------------
-- Server version	5.7.44-log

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
-- Table structure for table `clientes`
--

DROP TABLE IF EXISTS `clientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clientes` (
  `Codigo` int(11) NOT NULL AUTO_INCREMENT,
  `Nome` varchar(100) NOT NULL,
  `Cidade` varchar(20) DEFAULT NULL,
  `UF` varchar(2) DEFAULT NULL,
  PRIMARY KEY (`Codigo`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientes`
--

LOCK TABLES `clientes` WRITE;
/*!40000 ALTER TABLE `clientes` DISABLE KEYS */;
INSERT INTO `clientes` VALUES (1,'Ana Beatriz Silveira','Guaíba','RS'),(2,'João Pedro Almeida','Campinas','SP'),(3,'Larissa Moura','Salvador','BA'),(4,'Felipe Rocha','Belo Horizonte','MG'),(5,'Camila Ferreira','Curitiba','PR'),(6,'Lucas Martins','Recife','PE'),(7,'Mariana Costa','Florianópolis','SC'),(8,'Rafael Oliveira','Fortaleza','CE'),(9,'Juliana Ribeiro','São Luís','MA'),(10,'Bruno Carvalho','Goiânia','GO'),(11,'Vanessa Lima','Porto Alegre','RS'),(12,'Gustavo Nunes','Vitória','ES'),(13,'Patrícia Duarte','Teresina','PI'),(14,'Eduardo Tavares','João Pessoa','PB'),(15,'Aline Barros','Aracaju','SE'),(16,'Rodrigo Santana','Manaus','AM'),(17,'Fernanda Pires','Natal','RN'),(18,'Thiago Monteiro','Belém','PA'),(19,'Simone Andrade','Palmas','TO'),(20,'Daniel Figueiredo','Rio de Janeiro','RJ');
/*!40000 ALTER TABLE `clientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dadosgerais`
--

DROP TABLE IF EXISTS `dadosgerais`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dadosgerais` (
  `NumPedido` int(11) NOT NULL AUTO_INCREMENT,
  `DataEmissao` datetime DEFAULT NULL,
  `CodCliente` int(11) DEFAULT NULL,
  `ValorTotal` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`NumPedido`),
  KEY `idx_pedido` (`NumPedido`),
  KEY `idx_cliente` (`CodCliente`),
  CONSTRAINT `dadosgerais_ibfk_1` FOREIGN KEY (`CodCliente`) REFERENCES `clientes` (`Codigo`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dadosgerais`
--

LOCK TABLES `dadosgerais` WRITE;
/*!40000 ALTER TABLE `dadosgerais` DISABLE KEYS */;
INSERT INTO `dadosgerais` VALUES (2,'2025-09-20 01:57:08',5,0.00),(3,'2025-09-20 02:07:08',5,4045.50),(4,'2025-09-20 02:12:19',5,5034.40),(5,'2025-09-20 02:16:40',5,1359.20),(6,'2025-09-20 02:18:08',5,1519.20),(7,'2025-09-20 02:18:26',7,1908.50),(9,'2025-09-20 17:29:39',7,0.00),(10,'2025-09-20 17:58:34',7,0.00),(11,'2025-09-21 01:31:15',5,0.00);
/*!40000 ALTER TABLE `dadosgerais` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedidosprodutos`
--

DROP TABLE IF EXISTS `pedidosprodutos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedidosprodutos` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `NumPedido` int(11) DEFAULT NULL,
  `CodProduto` int(11) DEFAULT NULL,
  `Quantidade` int(11) DEFAULT NULL,
  `ValorUnitario` decimal(10,2) DEFAULT NULL,
  `ValorTotal` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `idx_pedido` (`NumPedido`),
  KEY `idx_produto` (`CodProduto`),
  CONSTRAINT `pedidosprodutos_ibfk_1` FOREIGN KEY (`CodProduto`) REFERENCES `produtos` (`Codigo`) ON DELETE CASCADE,
  CONSTRAINT `pedidosprodutos_ibfk_2` FOREIGN KEY (`NumPedido`) REFERENCES `dadosgerais` (`NumPedido`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedidosprodutos`
--

LOCK TABLES `pedidosprodutos` WRITE;
/*!40000 ALTER TABLE `pedidosprodutos` DISABLE KEYS */;
INSERT INTO `pedidosprodutos` VALUES (1,4,4,56,89.90,5034.40),(5,7,2,14,129.90,1818.60),(6,7,4,1,89.90,89.90);
/*!40000 ALTER TABLE `pedidosprodutos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produtos`
--

DROP TABLE IF EXISTS `produtos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produtos` (
  `Codigo` int(11) NOT NULL AUTO_INCREMENT,
  `Descricao` varchar(100) NOT NULL,
  `PrecoVenda` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`Codigo`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produtos`
--

LOCK TABLES `produtos` WRITE;
/*!40000 ALTER TABLE `produtos` DISABLE KEYS */;
INSERT INTO `produtos` VALUES (1,'Camiseta Algodão Premium',49.90),(2,'Fone Bluetooth Sport',129.90),(3,'Mochila Executiva Impermeável',199.00),(4,'Cafeteira Elétrica 750ml',89.90),(5,'Livro “Gestão Ágil de Projetos”',59.90),(6,'Teclado Mecânico RGB',249.90),(7,'Mouse Gamer 7200 DPI',139.90),(8,'Cadeira Escritório Ergonômica',499.00),(9,'Smartwatch Pulse Fit',349.90),(10,'Garrafa Térmica Inox 1L',69.90),(11,'Headset com Microfone USB',159.90),(12,'Caixa de Som Bluetooth 20W',189.90),(13,'Carregador Portátil 10.000mAh',89.90),(14,'Óculos de Sol UV400',79.90),(15,'Jogo de Toalhas 5 peças',119.90),(16,'Liquidificador 900W',149.90),(17,'Kit Ferramentas 40 peças',99.90),(18,'Relógio Analógico Masculino',229.90),(19,'Bolsa Feminina Couro Sintético',159.90),(20,'Tapete Decorativo 2x1,5m',189.90);
/*!40000 ALTER TABLE `produtos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'vendas'
--

--
-- Dumping routines for database 'vendas'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-21 18:45:22
