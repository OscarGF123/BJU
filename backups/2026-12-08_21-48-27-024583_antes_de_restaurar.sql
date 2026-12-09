/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.11.19-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: wizis_db    Database: wizis_db
-- ------------------------------------------------------
-- Server version	9.3.0

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `CarritoCompras`
--

DROP TABLE IF EXISTS `CarritoCompras`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `CarritoCompras` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `usuario_id_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `CarritoCompras_usuario_id_id_a282499c_uniq` (`usuario_id_id`),
  CONSTRAINT `CarritoCompras_usuario_id_id_a282499c_fk_Usuarios_id` FOREIGN KEY (`usuario_id_id`) REFERENCES `Usuarios` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `CarritoCompras`
--

LOCK TABLES `CarritoCompras` WRITE;
/*!40000 ALTER TABLE `CarritoCompras` DISABLE KEYS */;
INSERT INTO `CarritoCompras` VALUES
(1,1),
(2,3),
(4,5);
/*!40000 ALTER TABLE `CarritoCompras` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Categorias`
--

DROP TABLE IF EXISTS `Categorias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Categorias` (
  `atributoproducto_ptr_id` bigint NOT NULL,
  PRIMARY KEY (`atributoproducto_ptr_id`),
  CONSTRAINT `Categorias_atributoproducto_ptr_550d61d9_fk_productos` FOREIGN KEY (`atributoproducto_ptr_id`) REFERENCES `productos_atributoproducto` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Categorias`
--

LOCK TABLES `Categorias` WRITE;
/*!40000 ALTER TABLE `Categorias` DISABLE KEYS */;
INSERT INTO `Categorias` VALUES
(2);
/*!40000 ALTER TABLE `Categorias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Colores`
--

DROP TABLE IF EXISTS `Colores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Colores` (
  `atributoproducto_ptr_id` bigint NOT NULL,
  PRIMARY KEY (`atributoproducto_ptr_id`),
  CONSTRAINT `Colores_atributoproducto_ptr_df79e74a_fk_productos` FOREIGN KEY (`atributoproducto_ptr_id`) REFERENCES `productos_atributoproducto` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Colores`
--

LOCK TABLES `Colores` WRITE;
/*!40000 ALTER TABLE `Colores` DISABLE KEYS */;
INSERT INTO `Colores` VALUES
(6),
(8),
(11);
/*!40000 ALTER TABLE `Colores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ItemsCarritoCompras`
--

DROP TABLE IF EXISTS `ItemsCarritoCompras`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ItemsCarritoCompras` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `seleccionado` tinyint(1) NOT NULL,
  `cantidad` int unsigned NOT NULL,
  `carrito_compra_id_id` bigint NOT NULL,
  `producto_id_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `ItemsCarritoCompras_carrito_compra_id_id_38b2c6cf_fk_CarritoCo` (`carrito_compra_id_id`),
  KEY `ItemsCarritoCompras_producto_id_id_0a68276e_fk_Productos_id` (`producto_id_id`),
  CONSTRAINT `ItemsCarritoCompras_carrito_compra_id_id_38b2c6cf_fk_CarritoCo` FOREIGN KEY (`carrito_compra_id_id`) REFERENCES `CarritoCompras` (`id`),
  CONSTRAINT `ItemsCarritoCompras_producto_id_id_0a68276e_fk_Productos_id` FOREIGN KEY (`producto_id_id`) REFERENCES `Productos` (`id`),
  CONSTRAINT `ItemsCarritoCompras_chk_1` CHECK ((`cantidad` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=60 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ItemsCarritoCompras`
--

LOCK TABLES `ItemsCarritoCompras` WRITE;
/*!40000 ALTER TABLE `ItemsCarritoCompras` DISABLE KEYS */;
INSERT INTO `ItemsCarritoCompras` VALUES
(56,1,1,1,2),
(57,1,1,1,4);
/*!40000 ALTER TABLE `ItemsCarritoCompras` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ItemsVentas`
--

DROP TABLE IF EXISTS `ItemsVentas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ItemsVentas` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `cantidad` int unsigned NOT NULL,
  `producto_id` bigint NOT NULL,
  `venta_id` bigint NOT NULL,
  `precio_total` decimal(12,2) NOT NULL,
  `precio_unitario` decimal(12,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `ItemsVentas_producto_id_7a726399_fk_Productos_id` (`producto_id`),
  KEY `ItemsVentas_venta_id_449c2289_fk_Ventas_id` (`venta_id`),
  CONSTRAINT `ItemsVentas_producto_id_7a726399_fk_Productos_id` FOREIGN KEY (`producto_id`) REFERENCES `Productos` (`id`),
  CONSTRAINT `ItemsVentas_venta_id_449c2289_fk_Ventas_id` FOREIGN KEY (`venta_id`) REFERENCES `Ventas` (`id`),
  CONSTRAINT `ItemsVentas_chk_1` CHECK ((`cantidad` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ItemsVentas`
--

LOCK TABLES `ItemsVentas` WRITE;
/*!40000 ALTER TABLE `ItemsVentas` DISABLE KEYS */;
INSERT INTO `ItemsVentas` VALUES
(83,1,2,50,75000.00,75000.00),
(84,1,3,50,75000.00,75000.00),
(85,1,2,51,75000.00,75000.00),
(86,1,3,51,75000.00,75000.00),
(93,2,3,55,150000.00,75000.00),
(94,1,2,59,75000.00,75000.00),
(96,1,2,61,75000.00,75000.00),
(97,1,2,62,75000.00,75000.00),
(98,1,2,63,75000.00,75000.00),
(99,1,4,63,75000.00,75000.00);
/*!40000 ALTER TABLE `ItemsVentas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Marcas`
--

DROP TABLE IF EXISTS `Marcas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Marcas` (
  `atributoproducto_ptr_id` bigint NOT NULL,
  PRIMARY KEY (`atributoproducto_ptr_id`),
  CONSTRAINT `Marcas_atributoproducto_ptr_55fc456b_fk_productos` FOREIGN KEY (`atributoproducto_ptr_id`) REFERENCES `productos_atributoproducto` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Marcas`
--

LOCK TABLES `Marcas` WRITE;
/*!40000 ALTER TABLE `Marcas` DISABLE KEYS */;
INSERT INTO `Marcas` VALUES
(5);
/*!40000 ALTER TABLE `Marcas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Nombres`
--

DROP TABLE IF EXISTS `Nombres`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Nombres` (
  `atributoproducto_ptr_id` bigint NOT NULL,
  PRIMARY KEY (`atributoproducto_ptr_id`),
  CONSTRAINT `Nombres_atributoproducto_ptr_810d37a3_fk_productos` FOREIGN KEY (`atributoproducto_ptr_id`) REFERENCES `productos_atributoproducto` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Nombres`
--

LOCK TABLES `Nombres` WRITE;
/*!40000 ALTER TABLE `Nombres` DISABLE KEYS */;
INSERT INTO `Nombres` VALUES
(1),
(7),
(10);
/*!40000 ALTER TABLE `Nombres` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Productos`
--

DROP TABLE IF EXISTS `Productos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Productos` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `slug` varchar(50) DEFAULT NULL,
  `descripcion` longtext NOT NULL,
  `cantidad` int unsigned NOT NULL,
  `precio_unitario` decimal(12,2) NOT NULL,
  `pagina_principal` varchar(10) NOT NULL,
  `fecha_creacion` datetime(6) NOT NULL,
  `fecha_actualizacion` datetime(6) NOT NULL,
  `categoria_id` bigint NOT NULL,
  `color_id` bigint DEFAULT NULL,
  `marca_id` bigint DEFAULT NULL,
  `nombre_id` bigint DEFAULT NULL,
  `talla_id` bigint DEFAULT NULL,
  `tipo_id` bigint DEFAULT NULL,
  `precio_mayorista` decimal(12,2) NOT NULL,
  `cantidad_reservada` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`),
  KEY `Productos_categoria_id_eb0d807b_fk_Categoria` (`categoria_id`),
  KEY `Productos_color_id_13dd3ba9_fk_Colores_atributoproducto_ptr_id` (`color_id`),
  KEY `Productos_marca_id_a81a6882_fk_Marcas_atributoproducto_ptr_id` (`marca_id`),
  KEY `Productos_nombre_id_eb341692_fk_Nombres_atributoproducto_ptr_id` (`nombre_id`),
  KEY `Productos_talla_id_f82cac71_fk_Tallas_atributoproducto_ptr_id` (`talla_id`),
  KEY `Productos_tipo_id_fc4b6765_fk_Tipos_atributoproducto_ptr_id` (`tipo_id`),
  CONSTRAINT `Productos_categoria_id_eb0d807b_fk_Categoria` FOREIGN KEY (`categoria_id`) REFERENCES `Categorias` (`atributoproducto_ptr_id`),
  CONSTRAINT `Productos_color_id_13dd3ba9_fk_Colores_atributoproducto_ptr_id` FOREIGN KEY (`color_id`) REFERENCES `Colores` (`atributoproducto_ptr_id`),
  CONSTRAINT `Productos_marca_id_a81a6882_fk_Marcas_atributoproducto_ptr_id` FOREIGN KEY (`marca_id`) REFERENCES `Marcas` (`atributoproducto_ptr_id`),
  CONSTRAINT `Productos_nombre_id_eb341692_fk_Nombres_atributoproducto_ptr_id` FOREIGN KEY (`nombre_id`) REFERENCES `Nombres` (`atributoproducto_ptr_id`),
  CONSTRAINT `Productos_talla_id_f82cac71_fk_Tallas_atributoproducto_ptr_id` FOREIGN KEY (`talla_id`) REFERENCES `Tallas` (`atributoproducto_ptr_id`),
  CONSTRAINT `Productos_tipo_id_fc4b6765_fk_Tipos_atributoproducto_ptr_id` FOREIGN KEY (`tipo_id`) REFERENCES `Tipos` (`atributoproducto_ptr_id`),
  CONSTRAINT `Productos_cantidad_8e821892_check` CHECK ((`cantidad` >= 0)),
  CONSTRAINT `Productos_chk_1` CHECK ((`cantidad_reservada` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Productos`
--

LOCK TABLES `Productos` WRITE;
/*!40000 ALTER TABLE `Productos` DISABLE KEYS */;
INSERT INTO `Productos` VALUES
(1,'jean-baggy-beige','',98,75000.00,'Si','2026-06-09 00:58:50.929255','2026-11-10 02:31:56.586370',2,6,5,1,4,3,55000.00,2),
(2,'jean-baggy-azul-oscuro','',89,75000.00,'Si','2026-06-09 00:59:54.692093','2026-12-04 23:33:06.425161',2,8,5,7,4,3,55000.00,32),
(3,NULL,'',97,75000.00,'No','2026-06-09 01:00:35.585273','2026-11-13 15:51:04.212027',2,6,5,1,9,3,55000.00,21),
(4,'jean-baggy-verdoso','',97,75000.00,'Si','2026-06-09 01:01:33.282586','2026-12-04 23:33:06.428619',2,11,5,10,4,3,55000.00,3);
/*!40000 ALTER TABLE `Productos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Promociones`
--

DROP TABLE IF EXISTS `Promociones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Promociones` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `tipo_descuento` varchar(40) NOT NULL,
  `valor_descuento` int unsigned NOT NULL,
  `descripcion` longtext NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `Promociones_chk_1` CHECK ((`valor_descuento` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Promociones`
--

LOCK TABLES `Promociones` WRITE;
/*!40000 ALTER TABLE `Promociones` DISABLE KEYS */;
/*!40000 ALTER TABLE `Promociones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Tallas`
--

DROP TABLE IF EXISTS `Tallas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Tallas` (
  `atributoproducto_ptr_id` bigint NOT NULL,
  PRIMARY KEY (`atributoproducto_ptr_id`),
  CONSTRAINT `Tallas_atributoproducto_ptr_80ad7030_fk_productos` FOREIGN KEY (`atributoproducto_ptr_id`) REFERENCES `productos_atributoproducto` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Tallas`
--

LOCK TABLES `Tallas` WRITE;
/*!40000 ALTER TABLE `Tallas` DISABLE KEYS */;
INSERT INTO `Tallas` VALUES
(4),
(9),
(12);
/*!40000 ALTER TABLE `Tallas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Tipos`
--

DROP TABLE IF EXISTS `Tipos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Tipos` (
  `atributoproducto_ptr_id` bigint NOT NULL,
  PRIMARY KEY (`atributoproducto_ptr_id`),
  CONSTRAINT `Tipos_atributoproducto_ptr_34cf5b6c_fk_productos` FOREIGN KEY (`atributoproducto_ptr_id`) REFERENCES `productos_atributoproducto` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Tipos`
--

LOCK TABLES `Tipos` WRITE;
/*!40000 ALTER TABLE `Tipos` DISABLE KEYS */;
INSERT INTO `Tipos` VALUES
(3);
/*!40000 ALTER TABLE `Tipos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Usuarios`
--

DROP TABLE IF EXISTS `Usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Usuarios` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  `rol` varchar(50) NOT NULL,
  `numero_identificacion` varchar(20) NOT NULL,
  `conf_contrasena` varchar(128) DEFAULT NULL,
  `fecha_registro` datetime(6) NOT NULL,
  `telefono` varchar(120) DEFAULT NULL,
  `direccion` varchar(120) NOT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `preferencias` json NOT NULL,
  `historial_compras` json NOT NULL,
  `nivel_admin` int DEFAULT NULL,
  `modulos_acceso` json NOT NULL,
  `is_verified` tinyint(1) NOT NULL,
  `verification_token` char(32) DEFAULT NULL,
  `verification_token_created` datetime(6) DEFAULT NULL,
  `password_reset_token` char(32) DEFAULT NULL,
  `password_reset_token_created` datetime(6) DEFAULT NULL,
  `tipo_identificacion_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `numero_identificacion` (`numero_identificacion`),
  KEY `Usuarios_tipo_identificacion__6c49e36f_fk_tipos_ide` (`tipo_identificacion_id`),
  CONSTRAINT `Usuarios_tipo_identificacion__6c49e36f_fk_tipos_ide` FOREIGN KEY (`tipo_identificacion_id`) REFERENCES `tipos_identificacion` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Usuarios`
--

LOCK TABLES `Usuarios` WRITE;
/*!40000 ALTER TABLE `Usuarios` DISABLE KEYS */;
INSERT INTO `Usuarios` VALUES
(1,'pbkdf2_sha256$1200000$7JJ4YGRipFtLfMq8kpY0lb$3QtSSkp+yd1Jfu+beoe62rWqHmG8RTCinKUX5pRQcqc=','2026-12-06 03:03:29.359381',0,'Oscar','Oscar','Yesid','oscarhappy456@gmail.com',0,1,'2026-06-09 00:51:26.923774','superadmin','00000','oscarhappy','2026-06-09 00:51:26.923819','34879','asdfasd',NULL,'{}','[]',NULL,'[]',1,NULL,NULL,NULL,NULL,1),
(3,'pbkdf2_sha256$1200000$ELAF42mEqkrHd7bda9caIM$9Lfo6bnTfwPnpNouW9AZ0k697qeeeqVXzbmMinCh0BU=','2026-12-04 01:34:43.306279',0,'Yesid','Oscar Yesid','Gualteros','oswaldohappy252@gmail.com',0,1,'2026-12-04 01:33:59.717370','cliente','347289',NULL,'2026-12-04 01:33:59.717388','2345','sad f',NULL,'{}','[]',NULL,'[]',1,NULL,NULL,NULL,NULL,1),
(5,'pbkdf2_sha256$1200000$lmRUMiziiB3qNpHXJFcJzR$CVavp66HBCgaZ/JDHL0dspKbfp+fwTOK4zkngnubN0A=','2026-12-04 23:32:57.623120',0,'Felipe','Andres','Sandoval','afsandovalhiguera@gmail.com',0,1,'2026-12-04 23:28:00.416445','cliente','12002034','admin123','2026-12-04 23:28:00.416469','3120394895','direccion prueba',NULL,'{}','[]',NULL,'[]',1,'6025d3a2b62b40aca0837359c42a800c','2026-12-04 23:28:00.716782',NULL,NULL,1);
/*!40000 ALTER TABLE `Usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Usuarios_groups`
--

DROP TABLE IF EXISTS `Usuarios_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Usuarios_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `usuario_id` bigint NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `Usuarios_groups_usuario_id_group_id_e88b744a_uniq` (`usuario_id`,`group_id`),
  KEY `Usuarios_groups_group_id_890f65b0_fk_auth_group_id` (`group_id`),
  CONSTRAINT `Usuarios_groups_group_id_890f65b0_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `Usuarios_groups_usuario_id_88bd6b34_fk_Usuarios_id` FOREIGN KEY (`usuario_id`) REFERENCES `Usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Usuarios_groups`
--

LOCK TABLES `Usuarios_groups` WRITE;
/*!40000 ALTER TABLE `Usuarios_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `Usuarios_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Usuarios_user_permissions`
--

DROP TABLE IF EXISTS `Usuarios_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Usuarios_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `usuario_id` bigint NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `Usuarios_user_permissions_usuario_id_permission_id_82ba4004_uniq` (`usuario_id`,`permission_id`),
  KEY `Usuarios_user_permis_permission_id_dd067c85_fk_auth_perm` (`permission_id`),
  CONSTRAINT `Usuarios_user_permis_permission_id_dd067c85_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `Usuarios_user_permissions_usuario_id_d81d2a07_fk_Usuarios_id` FOREIGN KEY (`usuario_id`) REFERENCES `Usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Usuarios_user_permissions`
--

LOCK TABLES `Usuarios_user_permissions` WRITE;
/*!40000 ALTER TABLE `Usuarios_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `Usuarios_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Ventas`
--

DROP TABLE IF EXISTS `Ventas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Ventas` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `metodo_pago` varchar(150) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL,
  `total` decimal(12,2) NOT NULL,
  `descuento` decimal(12,2) NOT NULL,
  `fecha_creacion` datetime(6) NOT NULL,
  `fecha_actualizacion` datetime(6) NOT NULL,
  `usuario_id` bigint NOT NULL,
  `estado_venta` varchar(150) NOT NULL,
  `referencia_pago` varchar(150) NOT NULL,
  `fecha_expiracion` datetime(6) DEFAULT NULL,
  `link_cobro` varchar(300) DEFAULT NULL,
  `numero_guia` varchar(105) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `numero_guia` (`numero_guia`),
  KEY `Ventas_usuario_id_ed1ddd55_fk_Usuarios_id` (`usuario_id`),
  CONSTRAINT `Ventas_usuario_id_ed1ddd55_fk_Usuarios_id` FOREIGN KEY (`usuario_id`) REFERENCES `Usuarios` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Ventas`
--

LOCK TABLES `Ventas` WRITE;
/*!40000 ALTER TABLE `Ventas` DISABLE KEYS */;
INSERT INTO `Ventas` VALUES
(50,'por_definir',150000.00,150000.00,0.00,'2026-11-12 01:34:19.243527','2026-12-01 03:26:05.823436',1,'cancelado_por_usuario','11753912','2026-11-14 01:34:19.243544','https://payco.link/ced20e21-2f2f-4846-bf66-cd1ff369a78f','12341234321'),
(51,'por_definir',150000.00,150000.00,0.00,'2026-11-12 01:35:44.872462','2026-12-01 03:54:20.667094',1,'cancelado_por_usuario','11753932','2026-11-14 01:35:44.872471','https://payco.link/c08edd26-f904-468c-ace6-381dfa0533df',NULL),
(55,'EF',150000.00,150000.00,0.00,'2026-11-13 15:48:01.246202','2026-12-01 04:25:01.601765',1,'aceptado','393587048','2026-11-15 15:48:01.246216','https://payco.link/1ee8d517-81f2-4b73-b3f1-601b22eb627e','700084921536'),
(56,'you',0.00,0.00,0.00,'2026-11-27 03:05:30.570991','2026-11-27 05:38:14.823886',1,'expirado','asd','2026-11-29 03:05:30.571001','asd',NULL),
(57,'por_definir',0.00,0.00,0.00,'2026-11-27 03:19:27.017601','2026-12-01 02:49:20.593453',1,'desconocido','dsaf','2026-11-29 03:19:27.017610','adsf',NULL),
(58,'por_definir',0.00,0.00,0.00,'2026-11-27 03:54:16.345967','2026-12-01 02:49:06.634823',1,'cancelado_por_usuario','asdf','2026-11-29 03:54:16.345973','None',NULL),
(59,'por_definir',75000.00,75000.00,0.00,'2026-12-01 04:41:02.312338','2026-12-01 04:41:10.545826',1,'cancelado_por_usuario','11935463','2026-12-03 04:41:02.312361','https://payco.link/01e6abb7-d670-4a18-8a4f-7b361dd81f19',NULL),
(61,'PSE',75000.00,75000.00,0.00,'2026-12-01 05:00:03.891169','2026-12-01 05:02:03.684979',1,'aceptado','396566515','2026-12-03 05:00:03.891184','https://payco.link/460745a7-05e1-4af5-9861-d90c2444958f','240059183472'),
(62,'por_definir',75000.00,75000.00,0.00,'2026-12-01 05:16:44.179692','2026-12-03 23:10:35.260221',1,'expirado','11935528','2026-12-03 05:16:44.179706','https://payco.link/884a76ad-8f42-4ef5-bd57-7dd81b3334fe',NULL),
(63,'EF',150000.00,150000.00,0.00,'2026-12-04 23:31:04.278994','2026-12-04 23:33:06.412997',5,'aceptado','397526169','2026-12-06 23:31:04.279010','https://payco.link/c25568d0-84ba-490f-8aab-cb2090b77fd3',NULL);
/*!40000 ALTER TABLE `Ventas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group`
--

LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group_permissions`
--

LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES
(1,'Can add permission',2,'add_permission'),
(2,'Can change permission',2,'change_permission'),
(3,'Can delete permission',2,'delete_permission'),
(4,'Can view permission',2,'view_permission'),
(5,'Can add group',1,'add_group'),
(6,'Can change group',1,'change_group'),
(7,'Can delete group',1,'delete_group'),
(8,'Can view group',1,'view_group'),
(9,'Can add content type',3,'add_contenttype'),
(10,'Can change content type',3,'change_contenttype'),
(11,'Can delete content type',3,'delete_contenttype'),
(12,'Can view content type',3,'view_contenttype'),
(13,'Can add Persona',4,'add_persona'),
(14,'Can change Persona',4,'change_persona'),
(15,'Can delete Persona',4,'delete_persona'),
(16,'Can view Persona',4,'view_persona'),
(17,'Can add Carrito de Compra',5,'add_carritocompras'),
(18,'Can change Carrito de Compra',5,'change_carritocompras'),
(19,'Can delete Carrito de Compra',5,'delete_carritocompras'),
(20,'Can view Carrito de Compra',5,'view_carritocompras'),
(21,'Can add item del Carrito de Compra',6,'add_itemscarritocompras'),
(22,'Can change item del Carrito de Compra',6,'change_itemscarritocompras'),
(23,'Can delete item del Carrito de Compra',6,'delete_itemscarritocompras'),
(24,'Can view item del Carrito de Compra',6,'view_itemscarritocompras'),
(25,'Can add Tipo_identificacion',7,'add_tipoidentificacion'),
(26,'Can change Tipo_identificacion',7,'change_tipoidentificacion'),
(27,'Can delete Tipo_identificacion',7,'delete_tipoidentificacion'),
(28,'Can view Tipo_identificacion',7,'view_tipoidentificacion'),
(29,'Can add Usuario',8,'add_usuario'),
(30,'Can change Usuario',8,'change_usuario'),
(31,'Can delete Usuario',8,'delete_usuario'),
(32,'Can view Usuario',8,'view_usuario'),
(33,'Can add atributo producto',9,'add_atributoproducto'),
(34,'Can change atributo producto',9,'change_atributoproducto'),
(35,'Can delete atributo producto',9,'delete_atributoproducto'),
(36,'Can view atributo producto',9,'view_atributoproducto'),
(37,'Can add Nombre',14,'add_nombre'),
(38,'Can change Nombre',14,'change_nombre'),
(39,'Can delete Nombre',14,'delete_nombre'),
(40,'Can view Nombre',14,'view_nombre'),
(41,'Can add Talla',18,'add_talla'),
(42,'Can change Talla',18,'change_talla'),
(43,'Can delete Talla',18,'delete_talla'),
(44,'Can view Talla',18,'view_talla'),
(45,'Can add Color',11,'add_color'),
(46,'Can change Color',11,'change_color'),
(47,'Can delete Color',11,'delete_color'),
(48,'Can view Color',11,'view_color'),
(49,'Can add Categoria',10,'add_categoria'),
(50,'Can change Categoria',10,'change_categoria'),
(51,'Can delete Categoria',10,'delete_categoria'),
(52,'Can view Categoria',10,'view_categoria'),
(53,'Can add Marca',13,'add_marca'),
(54,'Can change Marca',13,'change_marca'),
(55,'Can delete Marca',13,'delete_marca'),
(56,'Can view Marca',13,'view_marca'),
(57,'Can add Tipo',19,'add_tipo'),
(58,'Can change Tipo',19,'change_tipo'),
(59,'Can delete Tipo',19,'delete_tipo'),
(60,'Can view Tipo',19,'view_tipo'),
(61,'Can add Promocion',16,'add_promocione'),
(62,'Can change Promocion',16,'change_promocione'),
(63,'Can delete Promocion',16,'delete_promocione'),
(64,'Can view Promocion',16,'view_promocione'),
(65,'Can add Producto',15,'add_producto'),
(66,'Can change Producto',15,'change_producto'),
(67,'Can delete Producto',15,'delete_producto'),
(68,'Can view Producto',15,'view_producto'),
(69,'Can add promocion producto',17,'add_promocionproducto'),
(70,'Can change promocion producto',17,'change_promocionproducto'),
(71,'Can delete promocion producto',17,'delete_promocionproducto'),
(72,'Can view promocion producto',17,'view_promocionproducto'),
(73,'Can add imagen',12,'add_imagen'),
(74,'Can change imagen',12,'change_imagen'),
(75,'Can delete imagen',12,'delete_imagen'),
(76,'Can view imagen',12,'view_imagen'),
(77,'Can add log entry',20,'add_logentry'),
(78,'Can change log entry',20,'change_logentry'),
(79,'Can delete log entry',20,'delete_logentry'),
(80,'Can view log entry',20,'view_logentry'),
(81,'Can add session',21,'add_session'),
(82,'Can change session',21,'change_session'),
(83,'Can delete session',21,'delete_session'),
(84,'Can view session',21,'view_session'),
(85,'Can add Venta',23,'add_ventas'),
(86,'Can change Venta',23,'change_ventas'),
(87,'Can delete Venta',23,'delete_ventas'),
(88,'Can view Venta',23,'view_ventas'),
(89,'Can add Item de la Venta',22,'add_itemsventas'),
(90,'Can change Item de la Venta',22,'change_itemsventas'),
(91,'Can delete Item de la Venta',22,'delete_itemsventas'),
(92,'Can view Item de la Venta',22,'view_itemsventas'),
(93,'Can add pedido',25,'add_pedido'),
(94,'Can change pedido',25,'change_pedido'),
(95,'Can delete pedido',25,'delete_pedido'),
(96,'Can view pedido',25,'view_pedido'),
(97,'Can add evento envio',24,'add_eventoenvio'),
(98,'Can change evento envio',24,'change_eventoenvio'),
(99,'Can delete evento envio',24,'delete_eventoenvio'),
(100,'Can view evento envio',24,'view_eventoenvio');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint unsigned NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_Usuarios_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_Usuarios_id` FOREIGN KEY (`user_id`) REFERENCES `Usuarios` (`id`),
  CONSTRAINT `django_admin_log_chk_1` CHECK ((`action_flag` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES
(20,'admin','logentry'),
(4,'apl','persona'),
(1,'auth','group'),
(2,'auth','permission'),
(5,'carrito_compras','carritocompras'),
(6,'carrito_compras','itemscarritocompras'),
(3,'contenttypes','contenttype'),
(24,'envios','eventoenvio'),
(25,'envios','pedido'),
(22,'epayco','itemsventas'),
(23,'epayco','ventas'),
(9,'productos','atributoproducto'),
(10,'productos','categoria'),
(11,'productos','color'),
(12,'productos','imagen'),
(13,'productos','marca'),
(14,'productos','nombre'),
(15,'productos','producto'),
(16,'productos','promocione'),
(17,'productos','promocionproducto'),
(18,'productos','talla'),
(19,'productos','tipo'),
(21,'sessions','session'),
(7,'usuarios','tipoidentificacion'),
(8,'usuarios','usuario');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=44 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES
(1,'contenttypes','0001_initial','2026-06-09 00:47:56.572729'),
(2,'contenttypes','0002_remove_content_type_name','2026-06-09 00:47:56.757992'),
(3,'auth','0001_initial','2026-06-09 00:47:57.336669'),
(4,'auth','0002_alter_permission_name_max_length','2026-06-09 00:47:57.555871'),
(5,'auth','0003_alter_user_email_max_length','2026-06-09 00:47:57.579802'),
(6,'auth','0004_alter_user_username_opts','2026-06-09 00:47:57.597853'),
(7,'auth','0005_alter_user_last_login_null','2026-06-09 00:47:57.610757'),
(8,'auth','0006_require_contenttypes_0002','2026-06-09 00:47:57.617352'),
(9,'auth','0007_alter_validators_add_error_messages','2026-06-09 00:47:57.633479'),
(10,'auth','0008_alter_user_username_max_length','2026-06-09 00:47:57.642785'),
(11,'auth','0009_alter_user_last_name_max_length','2026-06-09 00:47:57.652931'),
(12,'auth','0010_alter_group_name_max_length','2026-06-09 00:47:57.677145'),
(13,'auth','0011_update_proxy_permissions','2026-06-09 00:47:57.696374'),
(14,'auth','0012_alter_user_first_name_max_length','2026-06-09 00:47:57.704016'),
(15,'usuarios','0001_initial','2026-06-09 00:47:58.670793'),
(16,'admin','0001_initial','2026-06-09 00:48:03.535447'),
(17,'admin','0002_logentry_remove_auto_add','2026-06-09 00:48:03.563624'),
(18,'admin','0003_logentry_add_action_flag_choices','2026-06-09 00:48:03.576166'),
(19,'sessions','0001_initial','2026-06-09 00:48:03.645871'),
(20,'productos','0001_initial','2026-06-09 00:50:04.395742'),
(21,'carrito_compras','0001_initial','2026-09-06 02:04:29.559636'),
(22,'productos','0002_producto_precio_mayorista','2026-09-06 02:07:28.401416'),
(23,'productos','0003_alter_producto_precio_mayorista_and_more','2026-09-18 02:14:07.385739'),
(24,'epayco','0001_initial','2026-09-18 02:14:07.938287'),
(25,'epayco','0002_remove_ventas_estado_pago_itemsventas_precio_total_and_more','2026-09-19 23:10:28.200975'),
(26,'productos','0004_producto_cantidad_reservada_alter_producto_cantidad','2026-09-19 23:10:28.609212'),
(27,'carrito_compras','0002_alter_carritocompras_usuario_id','2026-09-26 00:10:24.491810'),
(28,'epayco','0003_alter_ventas_estado_venta','2026-09-26 00:10:24.504269'),
(29,'epayco','0004_rename_referencia_pago_ventas_invoce_number','2026-09-26 00:11:07.949969'),
(30,'epayco','0005_ventas_referencia_pago','2026-09-26 00:15:40.157136'),
(31,'epayco','0006_remove_ventas_invoce_number_ventas_fecha_expiracion_and_more','2026-10-08 01:06:45.633275'),
(32,'epayco','0007_alter_ventas_link_cobro','2026-11-10 02:01:56.791861'),
(33,'epayco','0008_alter_ventas_estado_venta','2026-11-27 02:24:34.733270'),
(34,'epayco','0009_ventas_numero_guia','2026-11-27 03:12:00.661531'),
(35,'envios','0001_initial','2026-11-27 04:37:59.260643'),
(36,'epayco','0010_remove_ventas_numero_guia','2026-11-27 05:30:35.683061'),
(37,'epayco','0011_ventas_numero_guia','2026-11-27 05:32:09.725939'),
(38,'envios','0002_pedido_guia_registrada_pedido_registro_confirmado','2026-12-01 03:08:29.136700'),
(39,'envios','0003_rename_creado_en_pedido_fecha_creacion','2026-12-01 03:19:34.693982'),
(40,'usuarios','0002_alter_usuario_direccion','2026-12-04 00:55:02.466580'),
(41,'epayco','0012_alter_itemsventas_options_alter_ventas_descuento_and_more','2026-12-04 22:54:45.990913'),
(42,'productos','0005_alter_categoria_options_alter_promocione_options_and_more','2026-12-04 22:54:46.031328'),
(43,'usuarios','0003_alter_tipoidentificacion_options_and_more','2026-12-04 22:54:46.074617');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
INSERT INTO `django_session` VALUES
('0a14l14ka6d7vwqo2ym4buh8jg1ht4kq','.eJxVjD0PwiAUAP8Ls2mkpfCeo4mzkzN5wCMQ-5VSJuN_tyYddL3L3UtYqluytfBqcxAXIcXplznyT56-gpZlyJ62PE-lqaXSmufSHL40t5HycH_szUQjX4_s75WopH3UITvTybbTkZBRag3OKa8UeknYGuil4RDaGFkxA7ABE5g0nHvEAFG8P_k2PM8:1xRtdF:cbQiSmYcDlloiv5Xfyvdpo2cUC_8A6jWBS4siZ0sS5w','2026-11-27 15:56:05.071830'),
('1hfgo3x9to1uaeaw9ejxvbxk8v95alr9','.eJxVjLsKwjAARf8lsxTzsomj4OzkHG5eNNimpWkm8d9NoYOO9x7OeRODug2mlrCa5MmVUHL6_SzcK-QdYFnG5LClOZeuloo1zaU7eOnuE9L4eDYnYwq3Q_trDShDC0W4oDgU05H3QUumrWBCU-lBmdXWeyl1tG4HFL1sS6gLFcE6QJw5-XwBB6g8oA:1xZHon:PmzAikI6l0hCuwyrNRQAWoLzWpv7AjCvxOPswL8msHo','2026-12-18 01:10:33.008303'),
('1kg68yclni9qq9ikhcjghfzt0jfp54gh','.eJxVjL0KgzAURt8lcxGMJjd2LHR26izfTa4Y6h_GTKXv3goO7XoO57xUh7wPXU6ydTGoqyrV5Zcx_FPmQ2Bdx-ixx2VORU4ZW1xScfpU3CfEsX18mxmT3M7s7zUgDceI2ZXGcC_OWO3QE4KzTA2c1RV6a2pDDflQBQ8WkKsrFiEbyOtQG_X-ABrDPXI:1xAFSJ:1xGQDnXwxu0THMUmJZbqNChXE6Xo1jrnxLEpyYiY1jg','2026-10-09 23:35:51.395423'),
('31hydgyl8g1noaiqlyqtterkgbhgvcks','eyJjYXJyaXRvIjp7IjMiOnsiY2FudGlkYWQiOjEsInNlbGVjY2lvbmFkbyI6dHJ1ZX19fQ:1wzl6P:QRp8k-q0dd-h1jlZvsX087qKumOJfgzGdW0fGB7cyKo','2026-09-11 01:09:53.080768'),
('7h0lb5hmz18j0r2syf9sfey5uoxqdoxj','.eJxVjL0KgzAURt8lcxGMJjd2LHR26izfTa4Y6h_GTKXv3goO7XoO57xUh7wPXU6ydTGoqyrV5Zcx_FPmQ2Bdx-ixx2VORU4ZW1xScfpU3CfEsX18mxmT3M7s7zUgDceI2ZXGcC_OWO3QE4KzTA2c1RV6a2pDDflQBQ8WkKsrFiEbyOtQG_X-ABrDPXI:1xPp06:yQn5Vir2FSZoG5M_sSArxGivsFgD4epQO9DrHLK02SI','2026-11-21 22:35:06.226185'),
('820lyhx5ifu6ndvqdob20de04aetpe10','.eJxVjL0KgzAURt8lcxGMJjd2LHR26izfTa4Y6h_GTKXv3goO7XoO57xUh7wPXU6ydTGoqyrV5Zcx_FPmQ2Bdx-ixx2VORU4ZW1xScfpU3CfEsX18mxmT3M7s7zUgDceI2ZXGcC_OWO3QE4KzTA2c1RV6a2pDDflQBQ8WkKsrFiEbyOtQG_X-ABrDPXI:1xAGF0:9zr-Bx5Xa1tbWKxfyw1aFOO1Wc5wgqcpg9GcHy8fqeA','2026-10-10 00:26:10.466167'),
('dl9i9b8g74i16p5b5ahzi0q8evljxdhm','.eJxVjL0KgzAURt8lcxGMJjd2LHR26izfTa4Y6h_GTKXv3goO7XoO57xUh7wPXU6ydTGoqyrV5Zcx_FPmQ2Bdx-ixx2VORU4ZW1xScfpU3CfEsX18mxmT3M7s7zUgDceI2ZXGcC_OWO3QE4KzTA2c1RV6a2pDDflQBQ8WkKsrFiEbyOtQG_X-ABrDPXI:1xAFtb:mlmwHiq1oJluNTPijH-smhS4VQ0wqUgV1lHA-QyeQNw','2026-10-10 00:04:03.440411'),
('e2c7knramxj7syw0o7l37fbzumswzpji','.eJxVjL0KgzAURt8lcxGMJjd2LHR26izfTa4Y6h_GTKXv3goO7XoO57xUh7wPXU6ydTGoqyrV5Zcx_FPmQ2Bdx-ixx2VORU4ZW1xScfpU3CfEsX18mxmT3M7s7zUgDceI2ZXGcC_OWO3QE4KzTA2c1RV6a2pDDflQBQ8WkKsrFiEbyOtQG_X-ABrDPXI:1xHsTE:c2V82wXC1K3_WVs6Ww-6kkppTZUIupIGB-e1WlOr0j0','2026-10-31 00:40:20.903452'),
('g2issiox5oxl9e5qcc0exncdq99jh7zt','.eJxVjL0KgzAURt8lcxGMJjd2LHR26izfTa4Y6h_GTKXv3goO7XoO57xUh7wPXU6ydTGoqyrV5Zcx_FPmQ2Bdx-ixx2VORU4ZW1xScfpU3CfEsX18mxmT3M7s7zUgDceI2ZXGcC_OWO3QE4KzTA2c1RV6a2pDDflQBQ8WkKsrFiEbyOtQG_X-ABrDPXI:1xPrzb:fu4PWclm8QBNrzUWtkcsOSzx0yyVomgsrUDd9i41Yqs','2026-11-22 01:46:47.672130'),
('gq0feuvolzcevk3z1z4xaz0avocq9id7','.eJxVjD0PwiAUAP8Ls2mkpfCeo4mzkzN5wCMQ-5VSJuN_tyYddL3L3UtYqluytfBqcxAXIcXplznyT56-gpZlyJ62PE-lqaXSmufSHL40t5HycH_szUQjX4_s75WopH3UITvTybbTkZBRag3OKa8UeknYGuil4RDaGFkxA7ABE5g0nHvEAFG8P_k2PM8:1xYFpk:xVZ0yB0A_TUjguBN3FadmmoxJ65Pu9P9nkV-K_A50Ak','2026-12-15 04:51:16.902272'),
('jqdc0zbq0dgk65uz8wef8hgr6hcrzq4x','.eJxVjL0KgzAURt8lcxGMJjd2LHR26izfTa4Y6h_GTKXv3goO7XoO57xUh7wPXU6ydTGoqyrV5Zcx_FPmQ2Bdx-ixx2VORU4ZW1xScfpU3CfEsX18mxmT3M7s7zUgDceI2ZXGcC_OWO3QE4KzTA2c1RV6a2pDDflQBQ8WkKsrFiEbyOtQG_X-ABrDPXI:1wxVPj:RUV5RiupXdqxm3DKoM6a__1cv99ZnG3mgItbxlt3sHE','2026-09-04 20:00:31.327260'),
('lt9fvnxsr71dmv5crtks8lf1zx6ptn6o','.eJxVjL0KgzAURt8lcxGMJjd2LHR26izfTa4Y6h_GTKXv3goO7XoO57xUh7wPXU6ydTGoqyrV5Zcx_FPmQ2Bdx-ixx2VORU4ZW1xScfpU3CfEsX18mxmT3M7s7zUgDceI2ZXGcC_OWO3QE4KzTA2c1RV6a2pDDflQBQ8WkKsrFiEbyOtQG_X-ABrDPXI:1x7May:U2z1vUEQAYItYgnqDfoB4AWtBjP_HavgJ52dd2W_rcg','2026-10-02 00:36:52.210768'),
('ma8siq1tbva2wu2ebee9n08swxkzufpa','.eJxVjLEOwiAURf-F2TRAgQeOJs5Ozs3jgSmxpU0pk_HfxaSDJne6957zYgPWfRxqiduQAjszwU6_nUd6xvwdcF2nRLinJZeulopbWkp37KW7zpim270xGed4ObA_14hlbKKecx5aZARtrVBeSDAGpAtgnHVO2Ch0oAcnCb6XxvcKSATy4NtXafb-AMGUO3I:1xa2XB:5LUH2jw-e1bJtvjF7b4JW0TbmcQCKbrfPu4oaPaQwtQ','2026-12-20 03:03:29.368593'),
('mt51cdxmxdwjkaebnliovynzx9ob5e8r','.eJxVjL0KgzAURt8lcxGMJjd2LHR26izfTa4Y6h_GTKXv3goO7XoO57xUh7wPXU6ydTGoqyrV5Zcx_FPmQ2Bdx-ixx2VORU4ZW1xScfpU3CfEsX18mxmT3M7s7zUgDceI2ZXGcC_OWO3QE4KzTA2c1RV6a2pDDflQBQ8WkKsrFiEbyOtQG_X-ABrDPXI:1xAFVd:Smt2tcOjUJPEyQrrYQOjSjBb9alI6uAQ-sssbgeAY2o','2026-10-09 23:39:17.810770'),
('o455sk9s2lzpibr5alapcpink94ordbk','.eJxVjLEOwiAURf-F2TRAgQeOJs5Ozs3jgSmxpU0pk_HfxaSDJne6957zYgPWfRxqiduQAjszwU6_nUd6xvwdcF2nRLinJZeulopbWkp37KW7zpim270xGed4ObA_14hlbKKecx5aZARtrVBeSDAGpAtgnHVO2Ch0oAcnCb6XxvcKSATy4NtXafb-AMGUO3I:1xZcnI:dSbVxBjeukHum4HLBWFDdVJM0M7J75rB5o4_s1pKfuY','2026-12-18 23:34:24.258572'),
('pkoy5hsol46uslnugjz9xdosio8jbebm','.eJxVjL0KgzAURt8lcxGMJjd2LHR26izfTa4Y6h_GTKXv3goO7XoO57xUh7wPXU6ydTGoqyrV5Zcx_FPmQ2Bdx-ixx2VORU4ZW1xScfpU3CfEsX18mxmT3M7s7zUgDceI2ZXGcC_OWO3QE4KzTA2c1RV6a2pDDflQBQ8WkKsrFiEbyOtQG_X-ABrDPXI:1wWkhy:YNZU6iZdqdIIiQnuUwA1uu5M7FtrAU7IgTdafqowMhk','2026-06-23 00:52:46.650182'),
('s9jrjqmjiw15vlc8n6re7z5wfekgt3sj','.eJxVjL0KgzAURt8lcxGMJjd2LHR26izfTa4Y6h_GTKXv3goO7XoO57xUh7wPXU6ydTGoqyrV5Zcx_FPmQ2Bdx-ixx2VORU4ZW1xScfpU3CfEsX18mxmT3M7s7zUgDceI2ZXGcC_OWO3QE4KzTA2c1RV6a2pDDflQBQ8WkKsrFiEbyOtQG_X-ABrDPXI:1x85Ws:Tb8LbdYueHxDqM6wK_2xlY_VVRsvapnTD8NaKi5jZz8','2026-10-04 00:35:38.722641');
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `envios_eventoenvio`
--

DROP TABLE IF EXISTS `envios_eventoenvio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `envios_eventoenvio` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `fecha` datetime(6) NOT NULL,
  `descripcion` varchar(200) NOT NULL,
  `ubicacion` varchar(100) NOT NULL,
  `pedido_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `evento_unico_por_pedido` (`pedido_id`,`fecha`,`descripcion`),
  CONSTRAINT `envios_eventoenvio_pedido_id_99806996_fk_envios_pedido_id` FOREIGN KEY (`pedido_id`) REFERENCES `envios_pedido` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `envios_eventoenvio`
--

LOCK TABLES `envios_eventoenvio` WRITE;
/*!40000 ALTER TABLE `envios_eventoenvio` DISABLE KEYS */;
/*!40000 ALTER TABLE `envios_eventoenvio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `envios_pedido`
--

DROP TABLE IF EXISTS `envios_pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `envios_pedido` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `estado_envio` varchar(30) NOT NULL,
  `fecha_entrega` datetime(6) DEFAULT NULL,
  `fecha_creacion` datetime(6) NOT NULL,
  `venta_id` bigint NOT NULL,
  `guia_registrada` varchar(50) NOT NULL,
  `registro_confirmado` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `venta_id` (`venta_id`),
  KEY `envios_pedido_guia_registrada_1b2d421e` (`guia_registrada`),
  CONSTRAINT `envios_pedido_venta_id_6cdbc287_fk_Ventas_id` FOREIGN KEY (`venta_id`) REFERENCES `Ventas` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `envios_pedido`
--

LOCK TABLES `envios_pedido` WRITE;
/*!40000 ALTER TABLE `envios_pedido` DISABLE KEYS */;
INSERT INTO `envios_pedido` VALUES
(1,'PENDIENTE',NULL,'2026-12-01 03:54:38.873111',55,'700084921536',1),
(3,'entregado_al_transportador',NULL,'2026-12-01 05:02:03.695208',61,'240059183472',1);
/*!40000 ALTER TABLE `envios_pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `productos_atributoproducto`
--

DROP TABLE IF EXISTS `productos_atributoproducto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `productos_atributoproducto` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `valor` varchar(50) NOT NULL,
  `estado` varchar(10) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `valor` (`valor`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productos_atributoproducto`
--

LOCK TABLES `productos_atributoproducto` WRITE;
/*!40000 ALTER TABLE `productos_atributoproducto` DISABLE KEYS */;
INSERT INTO `productos_atributoproducto` VALUES
(1,'Jean Baggy beige<zzzzz','Activo'),
(2,'Jeans','Activo'),
(3,'Baggy','Activo'),
(4,'28','Activo'),
(5,'Box Jeans','Activo'),
(6,'Beige','Activo'),
(7,'Jean Baggy Azul Oscuro','Activo'),
(8,'Azul Oscuro','Activo'),
(9,'30','Activo'),
(10,'Jean Baggy Verdoso','Activo'),
(11,'Verdoso','Activo'),
(12,'36','Activo');
/*!40000 ALTER TABLE `productos_atributoproducto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `productos_imagen`
--

DROP TABLE IF EXISTS `productos_imagen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `productos_imagen` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `link_imagen` varchar(100) NOT NULL,
  `portada` varchar(10) NOT NULL,
  `fecha_creacion` datetime(6) NOT NULL,
  `fecha_actualizacion` datetime(6) NOT NULL,
  `producto_id_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `link_imagen` (`link_imagen`),
  KEY `productos_imagen_producto_id_id_ea6e7b54_fk_Productos_id` (`producto_id_id`),
  CONSTRAINT `productos_imagen_producto_id_id_ea6e7b54_fk_Productos_id` FOREIGN KEY (`producto_id_id`) REFERENCES `Productos` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productos_imagen`
--

LOCK TABLES `productos_imagen` WRITE;
/*!40000 ALTER TABLE `productos_imagen` DISABLE KEYS */;
INSERT INTO `productos_imagen` VALUES
(1,'productos/WhatsApp_Image_2026-04-08_at_8.18.35_AM_1.jpeg','Si','2026-06-09 00:58:51.032633','2026-06-09 00:58:51.032658',1),
(2,'productos/WhatsApp_Image_2026-04-08_at_8.18.35_AM.jpeg','Si','2026-06-09 00:59:54.721553','2026-06-09 00:59:54.721580',2),
(3,'productos/WhatsApp_Image_2026-04-08_at_8.18.36_AM.jpeg','Si','2026-06-09 01:01:33.326733','2026-06-09 01:01:33.326822',4);
/*!40000 ALTER TABLE `productos_imagen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `productos_promocionproducto`
--

DROP TABLE IF EXISTS `productos_promocionproducto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `productos_promocionproducto` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `producto_id_id` bigint NOT NULL,
  `promocion_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `productos_promocionp_producto_id_id_326534fe_fk_Productos` (`producto_id_id`),
  KEY `productos_promocionp_promocion_id_5e451ff2_fk_Promocion` (`promocion_id`),
  CONSTRAINT `productos_promocionp_producto_id_id_326534fe_fk_Productos` FOREIGN KEY (`producto_id_id`) REFERENCES `Productos` (`id`),
  CONSTRAINT `productos_promocionp_promocion_id_5e451ff2_fk_Promocion` FOREIGN KEY (`promocion_id`) REFERENCES `Promociones` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productos_promocionproducto`
--

LOCK TABLES `productos_promocionproducto` WRITE;
/*!40000 ALTER TABLE `productos_promocionproducto` DISABLE KEYS */;
/*!40000 ALTER TABLE `productos_promocionproducto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tipos_identificacion`
--

DROP TABLE IF EXISTS `tipos_identificacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipos_identificacion` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `codigo` varchar(10) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tipos_identificacion`
--

LOCK TABLES `tipos_identificacion` WRITE;
/*!40000 ALTER TABLE `tipos_identificacion` DISABLE KEYS */;
INSERT INTO `tipos_identificacion` VALUES
(1,'Cedula Ciudadana','CC');
/*!40000 ALTER TABLE `tipos_identificacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'wizis_db'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-08 21:48:27
