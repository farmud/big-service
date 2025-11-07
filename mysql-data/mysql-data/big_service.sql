-- MySQL dump 10.13  Distrib 8.0.29, for Win64 (x86_64)
--
-- Host: 172.16.17.72    Database: big_service
-- ------------------------------------------------------
-- Server version	8.2.0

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
-- Table structure for table `extern_service_status`
--

DROP TABLE IF EXISTS `extern_service_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `extern_service_status` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `activity_name` varchar(255) DEFAULT NULL,
  `bpmn_assignee_config` text,
  `context` text,
  `current_value` text,
  `error_message` varchar(255) DEFAULT NULL,
  `node_id` varchar(255) DEFAULT NULL,
  `ori_id` bigint DEFAULT NULL,
  `output_var` varchar(255) DEFAULT NULL,
  `role_assignee` varchar(255) DEFAULT NULL,
  `service_id` bigint DEFAULT NULL,
  `service_stage` varchar(255) DEFAULT NULL,
  `solution_name` text,
  `solution_node_id` varchar(255) DEFAULT NULL,
  `user_assignee` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `extern_service_status`
--

LOCK TABLES `extern_service_status` WRITE;
/*!40000 ALTER TABLE `extern_service_status` DISABLE KEYS */;
/*!40000 ALTER TABLE `extern_service_status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quality_index`
--

DROP TABLE IF EXISTS `quality_index`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `quality_index` (
  `index_id` bigint NOT NULL AUTO_INCREMENT,
  `combine_modep` varchar(255) DEFAULT NULL,
  `combine_modes` varchar(255) DEFAULT NULL,
  `compute_type` varchar(255) DEFAULT NULL,
  `could_optimize` bit(1) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `positive` bit(1) DEFAULT NULL,
  `required` bit(1) DEFAULT NULL,
  `threshold` double NOT NULL,
  `unit` varchar(255) DEFAULT NULL,
  `value_type` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`index_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quality_index`
--

LOCK TABLES `quality_index` WRITE;
/*!40000 ALTER TABLE `quality_index` DISABLE KEYS */;
INSERT INTO `quality_index` VALUES (1,NULL,NULL,NULL,NULL,'价格',NULL,0x00,0,'元','Integer');
/*!40000 ALTER TABLE `quality_index` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service`
--

DROP TABLE IF EXISTS `service`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service` (
  `service_id` bigint NOT NULL AUTO_INCREMENT,
  `create_timestamp` datetime(6) DEFAULT NULL,
  `removed` bit(1) NOT NULL,
  `service_name` varchar(255) DEFAULT NULL,
  `service_path` varchar(255) DEFAULT NULL,
  `service_type` varchar(255) DEFAULT NULL,
  `text_description` varchar(255) DEFAULT NULL,
  `version` varchar(255) DEFAULT NULL,
  `provider_id` bigint DEFAULT NULL,
  `region` varchar(255) DEFAULT NULL,
  `work_time` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`service_id`),
  KEY `FKoqygp74pbdmx8qpu546o91d6a` (`provider_id`) USING BTREE,
  CONSTRAINT `service_ibfk_1` FOREIGN KEY (`provider_id`) REFERENCES `service_provider` (`provider_id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service`
--

LOCK TABLES `service` WRITE;
/*!40000 ALTER TABLE `service` DISABLE KEYS */;
INSERT INTO `service` VALUES (16,'2019-11-22 14:52:39.848000',0x00,'call120',NULL,'UI','call120','1.0',1,NULL,NULL),(17,'2019-11-24 14:00:41.528000',0x00,'cure',NULL,'UI','治疗','1.0',1,NULL,NULL),(18,'2019-11-24 14:29:50.813000',0x00,'inform_family',NULL,'UI','通知家属','1.0',1,NULL,NULL),(19,'2019-12-09 09:09:37.636000',0x00,'make_random',NULL,'API','生成一个随机数','0.0.1',2,NULL,NULL),(23,'2023-12-07 03:44:05.341000',0x00,'服务',NULL,'API','','',1,'',''),(24,'2023-12-07 04:03:13.078000',0x00,'s test',NULL,'OFFLINE','s','v1',1,'哈尔滨','');
/*!40000 ALTER TABLE `service` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_api`
--

DROP TABLE IF EXISTS `service_api`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_api` (
  `api_id` bigint NOT NULL AUTO_INCREMENT,
  `api_type` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `removed` bit(1) NOT NULL,
  `template_context` varchar(255) DEFAULT NULL,
  `has_output` bigint DEFAULT NULL,
  `service_id` bigint DEFAULT NULL,
  `request_context` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`api_id`),
  KEY `FKicv9695qs93ho2xt60may71p7` (`has_output`) USING BTREE,
  KEY `FKfxfcgkbwefbogx9gc6ea6bhhq` (`service_id`) USING BTREE,
  CONSTRAINT `service_api_ibfk_1` FOREIGN KEY (`service_id`) REFERENCES `service` (`service_id`),
  CONSTRAINT `service_api_ibfk_2` FOREIGN KEY (`has_output`) REFERENCES `service_io` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_api`
--

LOCK TABLES `service_api` WRITE;
/*!40000 ALTER TABLE `service_api` DISABLE KEYS */;
INSERT INTO `service_api` VALUES (5,'FINISH','结束服务',0x00,'http://192.168.42.159:30548/rest/finish/call120/${sessionId}',5,16,NULL),(6,'VIEW','查看救护车进度',0x00,'http://192.168.42.159:30548/call120.html?sessionId=${sessionId}',NULL,16,NULL),(7,'ASYNC_REQUEST','发起请求',0x00,'http://192.168.42.159:30548/rest/create/call120/${sessionId}',6,16,NULL),(8,'VIEW','更新救护车进度',0x00,'http://192.168.42.159:30548/call120hs.html?sessionId=${sessionId}',NULL,16,NULL),(9,'ASYNC_REQUEST','发起请求',0x00,'http://192.168.42.159:30548/rest/create/cure/${sessionId}',7,17,NULL),(10,'FINISH','结束服务',0x00,'http://192.168.42.159:30548/rest/finish/cure/${sessionId}',8,17,NULL),(11,'VIEW','查看病人的状况',0x00,'http://192.168.42.159:30548/cure_family.html?sessionId=${sessionId}',NULL,17,NULL),(12,'VIEW','添加诊断结论',0x00,'http://192.168.42.159:30548/cure_doctor.html?sessionId=${sessionId}',NULL,17,NULL),(13,'FINISH','结束服务',0x00,'http://192.168.42.159:30548/rest/finish/inform-family/${sessionId}',9,18,NULL),(14,'ASYNC_REQUEST','发起请求',0x00,'http://192.168.42.159:30548/rest/create/inform-family/${sessionId}',10,18,NULL),(15,'VIEW','更新自身状态',0x00,'http://192.168.42.159:30548/inform_family.html?sessionId=${sessionId}',NULL,18,NULL),(16,'VIEW','查看病人状态',0x00,'http://192.168.42.159:30548/inform_family_fm.html?sessionId=${sessionId}',NULL,18,NULL),(17,'SYNC_REQUEST','生成一定指定范围内的随机数',0x00,'http://rest-demo-linan.192.168.42.159.nip.io/?range_from=${param_range_from}&range_to=${param_range_to}',11,19,NULL);
/*!40000 ALTER TABLE `service_api` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_api_role_mapping`
--

DROP TABLE IF EXISTS `service_api_role_mapping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_api_role_mapping` (
  `api_id` bigint NOT NULL,
  `name` varchar(30) NOT NULL,
  `service_id` bigint NOT NULL,
  PRIMARY KEY (`api_id`,`name`,`service_id`),
  KEY `FK760crhvxh3qttb6c64dv9fey1` (`name`,`service_id`) USING BTREE,
  CONSTRAINT `service_api_role_mapping_ibfk_1` FOREIGN KEY (`api_id`) REFERENCES `service_api` (`api_id`),
  CONSTRAINT `service_api_role_mapping_ibfk_2` FOREIGN KEY (`name`, `service_id`) REFERENCES `service_role` (`name`, `service_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_api_role_mapping`
--

LOCK TABLES `service_api_role_mapping` WRITE;
/*!40000 ALTER TABLE `service_api_role_mapping` DISABLE KEYS */;
INSERT INTO `service_api_role_mapping` VALUES (5,'医生',16),(8,'医生',16),(10,'医生',17),(12,'医生',17),(11,'家属',17),(16,'家属',18),(6,'病人',16),(15,'病人',18);
/*!40000 ALTER TABLE `service_api_role_mapping` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_category`
--

DROP TABLE IF EXISTS `service_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_category` (
  `category_id` bigint NOT NULL AUTO_INCREMENT,
  `catelogy_name` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `removed` bit(1) NOT NULL,
  `parent_id` bigint DEFAULT NULL,
  PRIMARY KEY (`category_id`),
  KEY `FK44uaiwk92hhxa5nbk0grrw9n9` (`parent_id`) USING BTREE,
  CONSTRAINT `service_category_ibfk_1` FOREIGN KEY (`parent_id`) REFERENCES `service_category` (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_category`
--

LOCK TABLES `service_category` WRITE;
/*!40000 ALTER TABLE `service_category` DISABLE KEYS */;
INSERT INTO `service_category` VALUES (1,'交通','交通类服务',0x00,NULL),(2,'租车','各类与租车相关的业务',0x00,1),(3,'出租车','出租车',0x00,2),(4,'顺风车','顺风车',0x00,2),(5,'健康养老','健康养老',0x00,NULL),(6,'医疗保健','医疗保健',0x00,5),(7,'日常娱乐','日常娱乐',0x00,5),(8,'看护','看护',0x00,5),(9,'保姆','保姆',0x00,8),(10,'清洁工','清洁工',0x00,8),(11,'护理员','护理员',0x01,7);
/*!40000 ALTER TABLE `service_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_category_mapping`
--

DROP TABLE IF EXISTS `service_category_mapping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_category_mapping` (
  `service_id` bigint NOT NULL,
  `category_id` bigint NOT NULL,
  `full_link` bit(1) DEFAULT NULL,
  PRIMARY KEY (`service_id`,`category_id`),
  KEY `FKg2b4bhl5jl1io8m9me2fq2quk` (`category_id`) USING BTREE,
  CONSTRAINT `service_category_mapping_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `service_category` (`category_id`),
  CONSTRAINT `service_category_mapping_ibfk_2` FOREIGN KEY (`service_id`) REFERENCES `service` (`service_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_category_mapping`
--

LOCK TABLES `service_category_mapping` WRITE;
/*!40000 ALTER TABLE `service_category_mapping` DISABLE KEYS */;
INSERT INTO `service_category_mapping` VALUES (16,1,0x00),(16,2,0x00),(16,3,0x01),(16,5,0x00),(16,6,0x01),(17,5,0x00),(17,6,0x01),(18,5,0x00),(18,8,0x01),(18,9,0x01),(18,10,0x01),(19,5,0x00),(19,7,0x01),(23,1,0x01),(23,2,0x01),(23,3,0x01),(23,4,0x01),(24,5,0x01),(24,6,0x01),(24,7,0x01),(24,8,0x01),(24,9,0x01),(24,10,0x01);
/*!40000 ALTER TABLE `service_category_mapping` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_deployment`
--

DROP TABLE IF EXISTS `service_deployment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_deployment` (
  `deployment_type` varchar(255) DEFAULT NULL,
  `docker_image` varchar(255) DEFAULT NULL,
  `git_branch` varchar(255) DEFAULT NULL,
  `git_url` varchar(255) DEFAULT NULL,
  `s2i_image` varchar(255) DEFAULT NULL,
  `s2i_version` varchar(255) DEFAULT NULL,
  `service_service_id` bigint NOT NULL,
  `protocol` varchar(255) DEFAULT NULL,
  `deploy_name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`service_service_id`),
  CONSTRAINT `service_deployment_ibfk_1` FOREIGN KEY (`service_service_id`) REFERENCES `service` (`service_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_deployment`
--

LOCK TABLES `service_deployment` WRITE;
/*!40000 ALTER TABLE `service_deployment` DISABLE KEYS */;
INSERT INTO `service_deployment` VALUES ('EXTERNAL',NULL,NULL,NULL,NULL,NULL,16,NULL,NULL),('EXTERNAL',NULL,NULL,NULL,NULL,NULL,17,NULL,NULL),('EXTERNAL',NULL,NULL,NULL,NULL,NULL,18,NULL,NULL),('EXTERNAL','','','','','',19,'default',NULL),('GIT_S2I','','','','','',23,'default',NULL),('EXTERNAL','','','','','',24,'default',NULL);
/*!40000 ALTER TABLE `service_deployment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_feature`
--

DROP TABLE IF EXISTS `service_feature`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_feature` (
  `feature_id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `text_description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`feature_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_feature`
--

LOCK TABLES `service_feature` WRITE;
/*!40000 ALTER TABLE `service_feature` DISABLE KEYS */;
INSERT INTO `service_feature` VALUES (1,'服务feature1','test');
/*!40000 ALTER TABLE `service_feature` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_feature_intentions`
--

DROP TABLE IF EXISTS `service_feature_intentions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_feature_intentions` (
  `service_feature_feature_id` bigint NOT NULL,
  `intentions` varchar(255) DEFAULT NULL,
  KEY `FKcseyycy16201d9d28ma2gepi5` (`service_feature_feature_id`),
  CONSTRAINT `FKcseyycy16201d9d28ma2gepi5` FOREIGN KEY (`service_feature_feature_id`) REFERENCES `service_feature` (`feature_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_feature_intentions`
--

LOCK TABLES `service_feature_intentions` WRITE;
/*!40000 ALTER TABLE `service_feature_intentions` DISABLE KEYS */;
/*!40000 ALTER TABLE `service_feature_intentions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_feature_mapping`
--

DROP TABLE IF EXISTS `service_feature_mapping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_feature_mapping` (
  `service_id` bigint NOT NULL,
  `feature_id` bigint NOT NULL,
  PRIMARY KEY (`service_id`,`feature_id`),
  KEY `FK8efdsdlmpe60mgoyvsxmocsxj` (`feature_id`),
  CONSTRAINT `FK8efdsdlmpe60mgoyvsxmocsxj` FOREIGN KEY (`feature_id`) REFERENCES `service_feature` (`feature_id`),
  CONSTRAINT `FK8seod9yv3uu2bdcudrmmxmdeb` FOREIGN KEY (`service_id`) REFERENCES `service` (`service_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_feature_mapping`
--

LOCK TABLES `service_feature_mapping` WRITE;
/*!40000 ALTER TABLE `service_feature_mapping` DISABLE KEYS */;
/*!40000 ALTER TABLE `service_feature_mapping` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_index`
--

DROP TABLE IF EXISTS `service_index`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_index` (
  `index_id` bigint NOT NULL,
  `service_id` bigint NOT NULL,
  `value` double DEFAULT NULL,
  PRIMARY KEY (`index_id`,`service_id`),
  KEY `FKlee7eitegq686j1l5nqougfni` (`service_id`),
  CONSTRAINT `FKlee7eitegq686j1l5nqougfni` FOREIGN KEY (`service_id`) REFERENCES `service` (`service_id`),
  CONSTRAINT `FKm42vjjx1o7ol63va33l53ayi5` FOREIGN KEY (`index_id`) REFERENCES `quality_index` (`index_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_index`
--

LOCK TABLES `service_index` WRITE;
/*!40000 ALTER TABLE `service_index` DISABLE KEYS */;
/*!40000 ALTER TABLE `service_index` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_io`
--

DROP TABLE IF EXISTS `service_io`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_io` (
  `io_type` varchar(30) NOT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `comment` varchar(255) DEFAULT NULL,
  `xsd_type` varchar(255) DEFAULT NULL,
  `rank` int DEFAULT NULL,
  `api_id` bigint DEFAULT NULL,
  `parameter_name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKo0rilphb7qd4lvgt4pu00ycbl` (`api_id`) USING BTREE,
  CONSTRAINT `service_io_ibfk_1` FOREIGN KEY (`api_id`) REFERENCES `service_api` (`api_id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_io`
--

LOCK TABLES `service_io` WRITE;
/*!40000 ALTER TABLE `service_io` DISABLE KEYS */;
INSERT INTO `service_io` VALUES ('output',5,'请求结果','xsd:string',NULL,NULL,NULL),('output',6,'请求是否成功','xsd:bool',NULL,NULL,NULL),('output',7,'请求是否成功','xsd:bool',NULL,NULL,NULL),('output',8,'诊断结果及历史','xsd:object',NULL,NULL,NULL),('output',9,'诊断结果及历史','xsd:object',NULL,NULL,NULL),('output',10,'请求是否成功','xsd:bool',NULL,NULL,NULL),('output',11,'生成的随机数','xsd:int',NULL,NULL,NULL),('input',12,'区间起始，默认为0','xsd:int',0,17,'range_from'),('input',13,'区间结束，默认为100','xsd:int',1,17,'range_to');
/*!40000 ALTER TABLE `service_io` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_provider`
--

DROP TABLE IF EXISTS `service_provider`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_provider` (
  `provider_id` bigint NOT NULL AUTO_INCREMENT,
  `location` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `removed` bit(1) DEFAULT NULL,
  PRIMARY KEY (`provider_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_provider`
--

LOCK TABLES `service_provider` WRITE;
/*!40000 ALTER TABLE `service_provider` DISABLE KEYS */;
INSERT INTO `service_provider` VALUES (1,'哈尔滨工业大学','ICES',0x00),(2,'杭州','阿里巴巴',0x00);
/*!40000 ALTER TABLE `service_provider` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_role`
--

DROP TABLE IF EXISTS `service_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_role` (
  `name` varchar(30) NOT NULL,
  `service_id` bigint NOT NULL,
  PRIMARY KEY (`name`,`service_id`),
  KEY `FKafffub47uh7i8566emjwqlb49` (`service_id`) USING BTREE,
  CONSTRAINT `service_role_ibfk_1` FOREIGN KEY (`service_id`) REFERENCES `service` (`service_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_role`
--

LOCK TABLES `service_role` WRITE;
/*!40000 ALTER TABLE `service_role` DISABLE KEYS */;
INSERT INTO `service_role` VALUES ('医生',16),('病人',16),('医生',17),('家属',17),('家属',18),('病人',18);
/*!40000 ALTER TABLE `service_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_solution`
--

DROP TABLE IF EXISTS `service_solution`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_solution` (
  `id` bigint NOT NULL,
  `create_timestamp` datetime(6) DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `finish_timestamp` datetime(6) DEFAULT NULL,
  `initial_timestamp` datetime(6) DEFAULT NULL,
  `operation_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `require_id` int DEFAULT NULL,
  `start_timestamp` datetime(6) DEFAULT NULL,
  `state` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `creator_id` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKiksbpw14ss0y0quj58galtmxw` (`creator_id`),
  CONSTRAINT `FKiksbpw14ss0y0quj58galtmxw` FOREIGN KEY (`creator_id`) REFERENCES `t_web_user` (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_solution`
--

LOCK TABLES `service_solution` WRITE;
/*!40000 ALTER TABLE `service_solution` DISABLE KEYS */;
INSERT INTO `service_solution` VALUES (6191598028801024,NULL,'老年人旅行',NULL,'2019-11-25 00:45:53.912000',NULL,1,NULL,'INITIALIZATION','1'),(6191605793113088,'2019-11-25 01:01:07.318000','治病',NULL,'2019-11-25 00:47:52.386000','http://127.0.0.1:8080/flowable-explorer/modeler.html?modelId=7501',192,'2019-11-25 09:06:03.000000','RUNNING','1'),(6191609759613952,NULL,'治病',NULL,'2019-11-25 00:48:52.910000',NULL,193,NULL,'INITIALIZATION','1'),(6191610320339968,NULL,'维修',NULL,'2019-11-25 00:49:01.466000',NULL,3,NULL,'INITIALIZATION','1'),(14466256357573632,NULL,'goaltest',NULL,'2023-11-25 17:20:19.915000',NULL,197,NULL,'INITIALIZATION','1'),(14466274432599040,NULL,'goal1',NULL,'2023-11-25 17:24:55.718000',NULL,198,NULL,'INITIALIZATION','1');
/*!40000 ALTER TABLE `service_solution` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_status`
--

DROP TABLE IF EXISTS `service_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_status` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `activity_name` varchar(255) DEFAULT NULL,
  `bpmn_assignee_config` text,
  `current_value` text,
  `error_message` varchar(255) DEFAULT NULL,
  `node_id` varchar(255) DEFAULT NULL,
  `output_var` varchar(255) DEFAULT NULL,
  `role_assignee` varchar(255) DEFAULT NULL,
  `service_id` bigint DEFAULT NULL,
  `service_stage` varchar(255) DEFAULT NULL,
  `user_assignee` varchar(255) DEFAULT NULL,
  `session_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKi16vl3ygl8ha33bk6gaphpys9` (`session_id`),
  CONSTRAINT `FKi16vl3ygl8ha33bk6gaphpys9` FOREIGN KEY (`session_id`) REFERENCES `solution_instance` (`session_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_status`
--

LOCK TABLES `service_status` WRITE;
/*!40000 ALTER TABLE `service_status` DISABLE KEYS */;
/*!40000 ALTER TABLE `service_status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `solution_instance`
--

DROP TABLE IF EXISTS `solution_instance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `solution_instance` (
  `session_id` bigint NOT NULL,
  `deploy_id` varchar(255) DEFAULT NULL,
  `finish_timestamp` datetime(6) DEFAULT NULL,
  `life_span` bigint DEFAULT NULL,
  `process_definition_id` varchar(255) DEFAULT NULL,
  `process_id` varchar(255) DEFAULT NULL,
  `start_timestamp` datetime(6) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `solution_id` bigint DEFAULT NULL,
  PRIMARY KEY (`session_id`),
  KEY `FK77mlxuyi41y72qeq51xf26xl6` (`solution_id`),
  CONSTRAINT `FK77mlxuyi41y72qeq51xf26xl6` FOREIGN KEY (`solution_id`) REFERENCES `service_solution` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `solution_instance`
--

LOCK TABLES `solution_instance` WRITE;
/*!40000 ALTER TABLE `solution_instance` DISABLE KEYS */;
INSERT INTO `solution_instance` VALUES (1,'1',NULL,NULL,'1','9197','2023-11-25 00:47:52.386000',NULL,6191605793113088);
/*!40000 ALTER TABLE `solution_instance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `solution_instance_temp_var_types`
--

DROP TABLE IF EXISTS `solution_instance_temp_var_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `solution_instance_temp_var_types` (
  `solution_instance_session_id` bigint NOT NULL,
  `temp_var_types` varchar(255) DEFAULT NULL,
  `temp_var_types_key` varchar(255) NOT NULL,
  PRIMARY KEY (`solution_instance_session_id`,`temp_var_types_key`),
  CONSTRAINT `FK441q1iuav6exobv9p1ho4kad3` FOREIGN KEY (`solution_instance_session_id`) REFERENCES `solution_instance` (`session_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `solution_instance_temp_var_types`
--

LOCK TABLES `solution_instance_temp_var_types` WRITE;
/*!40000 ALTER TABLE `solution_instance_temp_var_types` DISABLE KEYS */;
/*!40000 ALTER TABLE `solution_instance_temp_var_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `solution_instance_temp_vars`
--

DROP TABLE IF EXISTS `solution_instance_temp_vars`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `solution_instance_temp_vars` (
  `solution_instance_session_id` bigint NOT NULL,
  `temp_vars` text,
  `temp_vars_key` varchar(255) NOT NULL,
  PRIMARY KEY (`solution_instance_session_id`,`temp_vars_key`),
  CONSTRAINT `FKcbhf4i3il653fsx88fiy03tmq` FOREIGN KEY (`solution_instance_session_id`) REFERENCES `solution_instance` (`session_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `solution_instance_temp_vars`
--

LOCK TABLES `solution_instance_temp_vars` WRITE;
/*!40000 ALTER TABLE `solution_instance_temp_vars` DISABLE KEYS */;
/*!40000 ALTER TABLE `solution_instance_temp_vars` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_video`
--

DROP TABLE IF EXISTS `t_video`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_video` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) DEFAULT NULL,
  `path` varchar(100) DEFAULT NULL,
  `createtime` datetime DEFAULT NULL,
  `url` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_video`
--

LOCK TABLES `t_video` WRITE;
/*!40000 ALTER TABLE `t_video` DISABLE KEYS */;
INSERT INTO `t_video` VALUES (11,'2019-10-04_37aaadf19afbfbdc4e3053380cf071d5.mp4','/opt/store/linkadmin/tiktok/2019-10-04_37aaadf19afbfbdc4e3053380cf071d5.mp4','2019-10-04 17:33:06',NULL),(15,'2019-10-21_2.mp4','/opt/store/linkadmin/tiktok/2019-10-21_2.mp4','2019-10-21 20:14:05',NULL);
/*!40000 ALTER TABLE `t_video` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_web_datascope`
--

DROP TABLE IF EXISTS `t_web_datascope`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_web_datascope` (
  `id` int NOT NULL AUTO_INCREMENT,
  `role_id` int DEFAULT NULL,
  `targetCategory` varchar(30) DEFAULT NULL,
  `targetId` varchar(32) DEFAULT NULL,
  `targetName` varchar(30) DEFAULT NULL,
  `targetUrl` varchar(150) NOT NULL,
  `permissionId` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_web_datascope`
--

LOCK TABLES `t_web_datascope` WRITE;
/*!40000 ALTER TABLE `t_web_datascope` DISABLE KEYS */;
/*!40000 ALTER TABLE `t_web_datascope` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_web_dept`
--

DROP TABLE IF EXISTS `t_web_dept`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_web_dept` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `parent_id` int DEFAULT NULL,
  `levels` int DEFAULT NULL,
  `for_service` int DEFAULT NULL,
  `deleted` int DEFAULT NULL,
  `sorts` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_web_dept`
--

LOCK TABLES `t_web_dept` WRITE;
/*!40000 ALTER TABLE `t_web_dept` DISABLE KEYS */;
INSERT INTO `t_web_dept` VALUES (2,'上海集团',0,0,NULL,0,1),(4,'青浦分公司',2,1,NULL,0,12),(6,'人事部',4,2,NULL,0,11),(8,'信息中心',4,2,NULL,0,13),(9,'运维部',4,2,NULL,0,14),(10,'安全部',4,2,NULL,0,15),(11,'IT与流程',5,2,NULL,0,21),(12,'快递系统研发部',11,2,NULL,0,12),(13,'渠道系统研发部',11,2,NULL,0,13),(14,'整车业务研发部',11,2,NULL,0,13),(15,'物流系统研发部',11,2,NULL,0,14),(16,'徐汇分公司',2,1,NULL,0,2),(17,'研发部',16,NULL,NULL,0,21),(18,'快递系统研发部',4,NULL,NULL,0,1),(20,'流程中心',4,NULL,NULL,0,NULL),(21,'渠道系统研发部',22,NULL,NULL,0,1),(22,'西安分公司',2,NULL,NULL,0,NULL),(25,'程序员鼓励师',16,NULL,NULL,0,NULL);
/*!40000 ALTER TABLE `t_web_dept` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_web_dict`
--

DROP TABLE IF EXISTS `t_web_dict`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_web_dict` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `data_type` varchar(50) NOT NULL DEFAULT '0' COMMENT ' 父ID ',
  `data_key` varchar(50) NOT NULL COMMENT ' 数据编码 ',
  `data_value` varchar(200) NOT NULL COMMENT ' 数据名称/值 ',
  `sorts` int unsigned DEFAULT '1' COMMENT ' 顺序 ',
  `description` varchar(400) DEFAULT NULL COMMENT '数据描述',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_web_dict`
--

LOCK TABLES `t_web_dict` WRITE;
/*!40000 ALTER TABLE `t_web_dict` DISABLE KEYS */;
INSERT INTO `t_web_dict` VALUES (2,'data_scope','1','自定义数据权限',1,'12'),(3,'data_scope','2','全部数据权限',2,''),(4,'data_scope','3','本部门数据权限',3,''),(5,'data_scope','4','本部门及以下数据权限',4,''),(6,'data_scope','5','仅本人数据权限',5,''),(9,'sex','1','男',1,''),(10,'sex','2','女',2,'');
/*!40000 ALTER TABLE `t_web_dict` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_web_logs`
--

DROP TABLE IF EXISTS `t_web_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_web_logs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `loginuser` varchar(30) DEFAULT NULL,
  `vsername` varchar(30) DEFAULT NULL,
  `title` varchar(100) DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL,
  `ip` varchar(30) DEFAULT NULL,
  `createtime` datetime DEFAULT NULL,
  `duration` int DEFAULT NULL,
  `request_method` varchar(30) DEFAULT NULL,
  `content_type` varchar(50) DEFAULT NULL,
  `request_params` varchar(2000) DEFAULT NULL,
  `response_result` varchar(2000) DEFAULT NULL,
  `state` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1654 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_web_logs`
--

LOCK TABLES `t_web_logs` WRITE;
/*!40000 ALTER TABLE `t_web_logs` DISABLE KEYS */;
INSERT INTO `t_web_logs` VALUES (1518,NULL,NULL,'登录','http://localhost:8888/rest/user/login','0:0:0:0:0:0:0:1','2019-11-10 12:47:34',2853,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":50000,\"msg\":\"无效的用户名或密码\"}',0),(1519,NULL,NULL,'登录','http://localhost:8888/rest/user/login','0:0:0:0:0:0:0:1','2019-11-10 12:47:59',7,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":50000,\"msg\":\"无效的用户名或密码\"}',0),(1520,NULL,NULL,'登录','http://localhost:8888/rest/user/login','0:0:0:0:0:0:0:1','2019-11-10 12:48:06',4,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":50000,\"msg\":\"无效的用户名或密码\"}',0),(1521,NULL,NULL,'登录','http://localhost:8888/rest/user/login','0:0:0:0:0:0:0:1','2019-11-10 12:49:25',2120,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":20000,\"result\":\"JjUMQqFQdoEP8ipgMzoK1w==\"}',1),(1522,NULL,NULL,'退出','http://localhost:8888/rest/user/logout','0:0:0:0:0:0:0:1','2019-11-10 12:50:23',3,'GET',NULL,'null','{\"code\":20000}',1),(1523,NULL,NULL,'登录','http://localhost:8888/rest/user/login','0:0:0:0:0:0:0:1','2019-11-10 12:50:37',9,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":20000,\"result\":\"K40GwCp75WtNOfVdYMhK/g==\"}',1),(1524,NULL,NULL,'退出','http://localhost:8888/rest/user/logout','0:0:0:0:0:0:0:1','2019-11-10 12:53:43',2,'GET',NULL,'null','{\"code\":20000}',1),(1525,NULL,NULL,'登录','http://localhost:8888/rest/user/login','0:0:0:0:0:0:0:1','2019-11-10 12:53:46',5,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":20000,\"result\":\"HIxBBqcnWb8TymOF7PA+RQ==\"}',1),(1526,NULL,NULL,'登录','http://localhost:8888/rest/user/login','0:0:0:0:0:0:0:1','2019-11-10 12:55:06',9,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":20000,\"result\":\"BFqIJ7wB11ZOQXf+ztMSew==\"}',1),(1527,'admin','管理员','修改角色','http://localhost:8888/rest/role/update','0:0:0:0:0:0:0:1','2019-11-10 13:33:44',177,'POST','application/json;charset=UTF-8','{\"data_scope\":\"1\",\"description\":\"系统演示角色\",\"id\":2,\"limit\":0,\"name\":\"editor\",\"page\":0,\"permIds\":\"1,8,9,16,17,18,19,10,43,20,21,22,23,11,24,25,26,27\"}','{\"code\":20000}',1),(1528,'admin','管理员','修改角色','http://localhost:8888/rest/role/update','0:0:0:0:0:0:0:1','2019-11-10 14:37:55',156,'POST','application/json;charset=UTF-8','{\"data_scope\":\"2\",\"description\":\"超级管理员\",\"id\":1,\"limit\":0,\"name\":\"admin\",\"page\":0,\"permIds\":\"32,33,34,35,1,100,8,9,16,17,18,19,10,43,20,21,22,23,11,24,25,26,27,4\"}','{\"code\":20000}',1),(1529,'admin','管理员','修改角色','http://localhost:8888/rest/role/update','0:0:0:0:0:0:0:1','2019-11-10 14:41:44',114,'POST','application/json;charset=UTF-8','{\"data_scope\":\"2\",\"description\":\"超级管理员\",\"id\":1,\"limit\":0,\"name\":\"admin\",\"page\":0,\"permIds\":\"32,33,34,35,1,100,101,8,9,16,17,18,19,10,43,20,21,22,23,11,24,25,26,27,4\"}','{\"code\":20000}',1),(1530,'admin','管理员','修改角色','http://localhost:8888/rest/role/update','0:0:0:0:0:0:0:1','2019-11-10 14:57:38',119,'POST','application/json;charset=UTF-8','{\"data_scope\":\"2\",\"description\":\"超级管理员\",\"id\":1,\"limit\":0,\"name\":\"admin\",\"page\":0,\"permIds\":\"150,151,152,32,33,34,35,1,100,101,8,9,16,17,18,19,10,43,20,21,22,23,11,24,25,26,27,4\"}','{\"code\":20000}',1),(1531,'admin','管理员','修改角色','http://localhost:8888/rest/role/update','0:0:0:0:0:0:0:1','2019-11-10 15:22:51',117,'POST','application/json;charset=UTF-8','{\"data_scope\":\"2\",\"description\":\"超级管理员\",\"id\":1,\"limit\":0,\"name\":\"admin\",\"page\":0,\"permIds\":\"150,151,152,32,33,34,35,1,100,101,153,8,9,16,17,18,19,10,43,20,21,22,23,11,24,25,26,27,4\"}','{\"code\":20000}',1),(1532,'admin','管理员','修改角色','http://localhost:8888/rest/role/update','0:0:0:0:0:0:0:1','2019-11-10 15:29:46',131,'POST','application/json;charset=UTF-8','{\"data_scope\":\"2\",\"description\":\"超级管理员\",\"id\":1,\"limit\":0,\"name\":\"admin\",\"page\":0,\"permIds\":\"150,151,152,32,33,34,35,1,100,101,153,154,155,8,9,16,17,18,19,10,43,20,21,22,23,11,24,25,26,27,4\"}','{\"code\":20000}',1),(1533,NULL,NULL,'登录','http://localhost:8888/rest/user/login','0:0:0:0:0:0:0:1','2019-11-11 01:43:56',4353,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":20000,\"result\":\"Q8RNHQeba3iHki/SIsbQUQ==\"}',1),(1534,'admin','管理员','添加用户','http://localhost:8888/rest/user/add','0:0:0:0:0:0:0:1','2019-11-11 03:49:47',19,'POST','application/json;charset=UTF-8','{\"avatar\":\"pic\",\"email\":\"\",\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"1\",\"name\":\"test\",\"page\":0,\"password\":\"123456\",\"roleIds\":[2],\"state\":1,\"uid\":\"\",\"vserName\":\"w\"}','{\"code\":50000,\"msg\":\"请分配部门\"}',0),(1535,'admin','管理员','添加用户','http://localhost:8888/rest/user/add','0:0:0:0:0:0:0:1','2019-11-11 03:54:39',1314,'POST','application/json;charset=UTF-8','{\"avatar\":\"pic\",\"email\":\"\",\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"1\",\"name\":\"test\",\"page\":0,\"password\":\"123456\",\"roleIds\":[2],\"state\":1,\"uid\":\"\",\"vserName\":\"w\"}','{\"code\":20000}',1),(1536,'admin','管理员','修改用户','http://localhost:8888/rest/user/update','0:0:0:0:0:0:0:1','2019-11-11 03:55:58',260,'POST','application/json;charset=UTF-8','{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"123456\",\"roleIds\":[1],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}','{\"code\":20000}',1),(1537,'admin','管理员','新增角色','http://localhost:8888/rest/role/add','0:0:0:0:0:0:0:1','2019-11-11 03:59:59',419,'POST','application/json;charset=UTF-8','{\"description\":\"终端需求用户\",\"id\":12,\"limit\":0,\"name\":\"require\",\"page\":0,\"permIds\":\"1,100,101,153,154,155\"}','{\"code\":20000}',1),(1538,'admin','管理员','删除角色','http://localhost:8888/rest/role/delete','0:0:0:0:0:0:0:1','2019-11-11 04:00:15',111,'GET',NULL,'id=11','{\"code\":20000}',1),(1539,'admin','管理员','修改角色','http://localhost:8888/rest/role/update','0:0:0:0:0:0:0:1','2019-11-11 04:03:41',425,'POST','application/json;charset=UTF-8','{\"data_scope\":\"1\",\"description\":\"服务模式管理者\",\"id\":2,\"limit\":0,\"name\":\"pattern\",\"page\":0,\"permIds\":\"150,151,152,1,18\"}','{\"code\":20000}',1),(1540,NULL,NULL,'退出','http://localhost:8888/rest/user/logout','0:0:0:0:0:0:0:1','2019-11-11 04:18:59',4,'GET',NULL,'null','{\"code\":20000}',1),(1541,NULL,NULL,'登录','http://localhost:8888/rest/user/login','0:0:0:0:0:0:0:1','2019-11-11 04:19:06',19,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":20000,\"result\":\"G3KTKSz3uPai9sP3yzbYDQ==\"}',1),(1542,'admin','管理员','新增角色','http://localhost:8888/rest/role/add','0:0:0:0:0:0:0:1','2019-11-11 04:26:32',17,'POST','application/json;charset=UTF-8','{\"description\":\"服务提供商角色\",\"limit\":0,\"name\":\"registry\",\"page\":0,\"permIds\":\"\"}','{\"code\":50000,\"msg\":\"权限许可不能为空\"}',0),(1543,'admin','管理员','新增角色','http://localhost:8888/rest/role/add','0:0:0:0:0:0:0:1','2019-11-11 04:26:40',109,'POST','application/json;charset=UTF-8','{\"description\":\"服务提供商角色\",\"id\":13,\"limit\":0,\"name\":\"registry\",\"page\":0,\"permIds\":\"1\"}','{\"code\":20000}',1),(1544,'admin','管理员','修改用户','http://localhost:8888/rest/user/update','0:0:0:0:0:0:0:1','2019-11-11 04:26:56',252,'POST','application/json;charset=UTF-8','{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,13],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}','{\"code\":20000}',1),(1545,'admin','管理员','修改用户','http://localhost:8888/rest/user/update','0:0:0:0:0:0:0:1','2019-11-11 04:27:04',251,'POST','application/json;charset=UTF-8','{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,13],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}','{\"code\":20000}',1),(1546,'admin','管理员','修改用户','http://localhost:8888/rest/user/update','0:0:0:0:0:0:0:1','2019-11-11 04:27:09',421,'POST','application/json;charset=UTF-8','{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,13],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}','{\"code\":20000}',1),(1547,'admin','管理员','修改用户','http://localhost:8888/rest/user/update','0:0:0:0:0:0:0:1','2019-11-11 04:27:17',328,'POST','application/json;charset=UTF-8','{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,13,12],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}','{\"code\":20000}',1),(1548,'admin','管理员','修改用户','http://localhost:8888/rest/user/update','0:0:0:0:0:0:0:1','2019-11-11 04:27:26',459,'POST','application/json;charset=UTF-8','{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,13,12],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}','{\"code\":20000}',1),(1549,'admin','管理员','修改用户','http://localhost:8888/rest/user/update','0:0:0:0:0:0:0:1','2019-11-11 04:27:40',384,'POST','application/json;charset=UTF-8','{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,13,12,2],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}','{\"code\":20000}',1),(1550,'admin','管理员','修改用户','http://localhost:8888/rest/user/update','0:0:0:0:0:0:0:1','2019-11-11 04:27:49',288,'POST','application/json;charset=UTF-8','{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,13,12],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}','{\"code\":20000}',1),(1551,'admin','管理员','修改用户','http://localhost:8888/rest/user/update','0:0:0:0:0:0:0:1','2019-11-11 04:27:54',518,'POST','application/json;charset=UTF-8','{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,13,12,2],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}','{\"code\":20000}',1),(1552,NULL,NULL,'退出','http://localhost:8888/rest/user/logout','0:0:0:0:0:0:0:1','2019-11-11 05:18:11',2,'GET',NULL,'null','{\"code\":20000}',1),(1553,NULL,NULL,'登录','http://localhost:8888/rest/user/login','0:0:0:0:0:0:0:1','2019-11-11 05:18:13',4,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":20000,\"result\":\"48900fWelWHuSACklwLhcw==\"}',1),(1554,NULL,NULL,'退出','http://localhost:8888/rest/user/logout','0:0:0:0:0:0:0:1','2019-11-11 05:20:04',1,'GET',NULL,'null','{\"code\":20000}',1),(1555,NULL,NULL,'登录','http://localhost:8888/rest/user/login','0:0:0:0:0:0:0:1','2019-11-11 05:23:11',6,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":20000,\"result\":\"UiQi9a2uEiyQRbLWuhChtw==\"}',1),(1556,NULL,NULL,'登录','http://localhost:8888/rest/user/login','0:0:0:0:0:0:0:1','2019-11-11 05:43:15',4125,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":20000,\"result\":\"ircNkshbDNrwsFzmXhMFkw==\"}',1),(1557,'admin','管理员','修改用户','http://localhost:8888/rest/user/update','0:0:0:0:0:0:0:1','2019-11-11 09:18:09',348,'POST','application/json;charset=UTF-8','{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,12,2],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}','{\"code\":20000}',1),(1558,'admin','管理员','修改用户','http://localhost:8888/rest/user/update','0:0:0:0:0:0:0:1','2019-11-11 09:18:17',445,'POST','application/json;charset=UTF-8','{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,12,2,13],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}','{\"code\":20000}',1),(1559,'admin','管理员','修改用户','http://localhost:8888/rest/user/update','0:0:0:0:0:0:0:1','2019-11-11 09:18:40',464,'POST','application/json;charset=UTF-8','{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,12,2],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}','{\"code\":20000}',1),(1560,'admin','管理员','修改用户','http://localhost:8888/rest/user/update','0:0:0:0:0:0:0:1','2019-11-11 09:23:42',513,'POST','application/json;charset=UTF-8','{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,12,2,13],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}','{\"code\":20000}',1),(1561,'admin','管理员','新增权限','http://localhost:8888/rest/permission/add','0:0:0:0:0:0:0:1','2019-11-11 09:32:03',98,'POST','application/json;charset=UTF-8','{\"menu\":true,\"name\":\"服务管理\",\"parentId\":0,\"permission\":false,\"root\":true,\"sorts\":7,\"types\":0,\"url\":\"/service-mange\"}','{\"code\":20000}',1),(1562,'admin','管理员','新增权限','http://localhost:8888/rest/permission/add','0:0:0:0:0:0:0:1','2019-11-11 09:32:38',58,'POST','application/json;charset=UTF-8','{\"menu\":true,\"name\":\"服务注册\",\"parentId\":156,\"permission\":false,\"root\":false,\"sorts\":1,\"types\":0,\"url\":\"/service-mange/add-service/\"}','{\"code\":20000}',1),(1563,'admin','管理员','修改角色','http://localhost:8888/rest/role/update','0:0:0:0:0:0:0:1','2019-11-11 09:33:09',88,'POST','application/json;charset=UTF-8','{\"description\":\"服务提供商角色\",\"id\":13,\"limit\":0,\"name\":\"registry\",\"page\":0,\"permIds\":\"1,156,157\"}','{\"code\":20000}',1),(1564,'admin','管理员','修改角色','http://localhost:8888/rest/role/update','0:0:0:0:0:0:0:1','2019-11-11 09:42:22',163,'POST','application/json;charset=UTF-8','{\"data_scope\":\"2\",\"description\":\"超级管理员\",\"id\":1,\"limit\":0,\"name\":\"admin\",\"page\":0,\"permIds\":\"1,100,101,153,154,155,150,151,152,156,157,8,9,16,17,18,19,10,43,20,21,22,23,11,24,25,26,27,32,33,34,35,4\"}','{\"code\":20000}',1),(1565,'admin','管理员','新增权限','http://localhost:8888/rest/permission/add','0:0:0:0:0:0:0:1','2019-11-11 09:44:50',88,'POST','application/json;charset=UTF-8','{\"menu\":true,\"name\":\"搜索服务\",\"parentId\":156,\"permission\":false,\"root\":false,\"sorts\":2,\"types\":0,\"url\":\"/service-mange/service-category/\"}','{\"code\":20000}',1),(1566,'admin','管理员','修改权限','http://localhost:8888/rest/permission/update','0:0:0:0:0:0:0:1','2019-11-11 09:45:58',77,'POST','application/json;charset=UTF-8','{\"id\":158,\"menu\":true,\"name\":\"搜索服务\",\"parentId\":156,\"permission\":false,\"root\":false,\"sorts\":2,\"types\":0,\"url\":\"/service-mange/list-service/\"}','{\"code\":20000}',1),(1567,'admin','管理员','新增权限','http://localhost:8888/rest/permission/add','0:0:0:0:0:0:0:1','2019-11-11 09:48:15',64,'POST','application/json;charset=UTF-8','{\"menu\":true,\"name\":\"服务目录管理\",\"parentId\":156,\"permission\":false,\"root\":false,\"sorts\":3,\"types\":0,\"url\":\"/service-mange/service-category/\"}','{\"code\":20000}',1),(1568,'admin','管理员','修改角色','http://localhost:8888/rest/role/update','0:0:0:0:0:0:0:1','2019-11-11 09:58:01',216,'POST','application/json;charset=UTF-8','{\"description\":\"服务提供商角色\",\"id\":13,\"limit\":0,\"name\":\"registry\",\"page\":0,\"permIds\":\"1,156,157,158,159\"}','{\"code\":20000}',1),(1569,'admin','管理员','修改角色','http://localhost:8888/rest/role/update','0:0:0:0:0:0:0:1','2019-11-11 09:58:07',129,'POST','application/json;charset=UTF-8','{\"data_scope\":\"2\",\"description\":\"超级管理员\",\"id\":1,\"limit\":0,\"name\":\"admin\",\"page\":0,\"permIds\":\"1,100,101,153,154,155,150,151,152,156,157,158,159,8,9,16,17,18,19,10,43,20,21,22,23,11,24,25,26,27,32,33,34,35,4\"}','{\"code\":20000}',1),(1570,'admin','管理员','修改用户','http://localhost:8888/rest/user/update','0:0:0:0:0:0:0:1','2019-11-11 19:08:26',421,'POST','application/json;charset=UTF-8','{\"avatar\":\"pic\",\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"1\",\"name\":\"test\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[2,12],\"state\":1,\"uid\":\"4eca87e97a8b47e2816d4813d535e998\",\"vserName\":\"w\"}','{\"code\":20000}',1),(1571,'admin','管理员','新增权限','http://localhost:8888/rest/permission/add','0:0:0:0:0:0:0:1','2019-11-11 19:29:50',100,'POST','application/json;charset=UTF-8','{\"menu\":true,\"name\":\"服务方案管理\",\"parentId\":0,\"permission\":false,\"root\":true,\"sorts\":5,\"types\":0,\"url\":\"/service-solution\"}','{\"code\":20000}',1),(1572,'admin','管理员','新增权限','http://localhost:8888/rest/permission/add','0:0:0:0:0:0:0:1','2019-11-11 19:30:11',120,'POST','application/json;charset=UTF-8','{\"menu\":true,\"name\":\"查询服务方案\",\"parentId\":160,\"permission\":false,\"root\":false,\"sorts\":1,\"types\":0,\"url\":\"/service-solution/list-solution\"}','{\"code\":20000}',1),(1573,'admin','管理员','新增权限','http://localhost:8888/rest/permission/add','0:0:0:0:0:0:0:1','2019-11-11 19:30:31',71,'POST','application/json;charset=UTF-8','{\"menu\":true,\"name\":\"进行中方案\",\"parentId\":160,\"permission\":false,\"root\":false,\"sorts\":2,\"types\":0,\"url\":\"/service-solution/list-by-user\"}','{\"code\":20000}',1),(1574,'admin','管理员','新增权限','http://localhost:8888/rest/permission/add','0:0:0:0:0:0:0:1','2019-11-11 19:31:01',75,'POST','application/json;charset=UTF-8','{\"menu\":true,\"name\":\"已发起的方案\",\"parentId\":160,\"permission\":false,\"root\":false,\"sorts\":3,\"types\":0,\"url\":\"/service-solution/list-by-creator\"}','{\"code\":20000}',1),(1575,'admin','管理员','修改角色','http://localhost:8888/rest/role/update','0:0:0:0:0:0:0:1','2019-11-11 19:31:46',121,'POST','application/json;charset=UTF-8','{\"description\":\"服务提供商角色\",\"id\":13,\"limit\":0,\"name\":\"registry\",\"page\":0,\"permIds\":\"1,160,161,162,163,156,157,158,159\"}','{\"code\":20000}',1),(1576,NULL,NULL,'登录','http://localhost:8888/rest/user/login','0:0:0:0:0:0:0:1','2019-11-11 20:45:25',49,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":20000,\"result\":\"NlmIbHLF4M+ANRKObTBAeg==\"}',1),(1577,'admin','管理员','修改用户','http://localhost:8888/rest/user/update','0:0:0:0:0:0:0:1','2019-11-11 21:11:20',162,'POST','application/json;charset=UTF-8','{\"avatar\":\"pic\",\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"1\",\"name\":\"test\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[2],\"state\":1,\"uid\":\"4eca87e97a8b47e2816d4813d535e998\",\"vserName\":\"w\"}','{\"code\":20000}',1),(1578,'admin','管理员','修改用户','http://localhost:8888/rest/user/update','0:0:0:0:0:0:0:1','2019-11-11 22:29:08',243,'POST','application/json;charset=UTF-8','{\"avatar\":\"pic\",\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"1\",\"name\":\"test\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[2,13],\"state\":1,\"uid\":\"4eca87e97a8b47e2816d4813d535e998\",\"vserName\":\"w\"}','{\"code\":20000}',1),(1579,'admin','管理员','修改用户','http://localhost:8888/rest/user/update','0:0:0:0:0:0:0:1','2019-11-11 22:29:16',263,'POST','application/json;charset=UTF-8','{\"avatar\":\"pic\",\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"1\",\"name\":\"test\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[2],\"state\":1,\"uid\":\"4eca87e97a8b47e2816d4813d535e998\",\"vserName\":\"w\"}','{\"code\":20000}',1),(1580,NULL,NULL,'登录','http://localhost:8888/rest/user/login','0:0:0:0:0:0:0:1','2019-11-15 10:00:28',5343,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":20000,\"result\":\"ENgulre39QpkPlrxF66nZA==\"}',1),(1581,'admin','管理员','修改角色','http://localhost:8888/rest/role/update','0:0:0:0:0:0:0:1','2019-11-15 10:07:08',475,'POST','application/json;charset=UTF-8','{\"data_scope\":\"2\",\"description\":\"超级管理员\",\"id\":1,\"limit\":0,\"name\":\"admin\",\"page\":0,\"permIds\":\"1,100,101,153,154,155,160,161,162,163,150,151,152,156,157,158,159,8,9,16,17,18,19,10,43,20,21,22,23,11,24,25,26,27,32,33,34,35,4\"}','{\"code\":20000}',1),(1582,NULL,NULL,'登录','http://localhost:8888/rest/user/login','0:0:0:0:0:0:0:1','2019-11-15 10:25:49',8,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":20000,\"result\":\"3/bmQHJPO84ZxVT6UNtMLg==\"}',1),(1583,NULL,NULL,'登录','http://localhost:8888/rest/user/login','0:0:0:0:0:0:0:1','2019-11-15 10:26:51',7,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":20000,\"result\":\"fSZlzfbb/ACqLXZhrALieQ==\"}',1),(1584,NULL,NULL,'登录','http://127.0.0.1:8091/rest/user/login','127.0.0.1','2023-11-22 19:54:10',9,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":50000,\"msg\":\"Error in execution; nested exception is io.lettuce.core.RedisCommandExecutionException: NOAUTH Authentication required.\"}',0),(1585,NULL,NULL,'登录','http://127.0.0.1:8091/rest/user/login','127.0.0.1','2023-11-22 19:55:18',6,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":50000,\"msg\":\"Error in execution; nested exception is io.lettuce.core.RedisCommandExecutionException: NOAUTH Authentication required.\"}',0),(1586,NULL,NULL,'登录','http://127.0.0.1:8091/rest/user/login','127.0.0.1','2023-11-22 19:56:37',7,'POST','application/json','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":50000,\"msg\":\"Error in execution; nested exception is io.lettuce.core.RedisCommandExecutionException: NOAUTH Authentication required.\"}',0),(1587,NULL,NULL,'登录','http://127.0.0.1:8091/rest/user/login','127.0.0.1','2023-11-22 20:12:09',1163,'POST','application/json','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":20000,\"result\":\"tWbq4fBxiH2FAh6EvpCQkQ==\"}',1),(1588,NULL,NULL,'登录','http://127.0.0.1:8091/rest/user/login','127.0.0.1','2023-11-22 20:12:19',7,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":20000,\"result\":\"4Eu5vH9yGVvT+4t4lMemWA==\"}',1),(1589,NULL,NULL,'登录','http://127.0.0.1:8091/rest/user/login','127.0.0.1','2023-11-22 20:41:13',25,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":20000,\"result\":\"jaVUvVj+0BnoTx0Pj0BRxw==\"}',1),(1590,NULL,NULL,'登录','http://127.0.0.1:8091/rest/user/login','127.0.0.1','2023-11-22 20:59:48',677,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":20000,\"result\":\"+HC0RAgCo1m6bwq370sRdw==\"}',1),(1591,NULL,NULL,'登录','http://127.0.0.1:8091/rest/user/login','127.0.0.1','2023-11-25 15:37:28',205,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":20000,\"result\":\"CC278D7phv/JOx+q3B2Xiw==\"}',1),(1592,NULL,NULL,'登录','http://127.0.0.1:8091/rest/user/login','127.0.0.1','2023-11-26 14:17:25',1089,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":20000,\"result\":\"7Jf+qZip62gxv2yy40Zkvg==\"}',1),(1593,NULL,NULL,'登录','http://127.0.0.1:8091/rest/user/login','127.0.0.1','2023-11-29 15:35:20',2324,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":20000,\"result\":\"AS1EHP6iQVwP8ln3O848uw==\"}',1),(1594,NULL,NULL,'登录','http://127.0.0.1:8091/rest/user/login','127.0.0.1','2023-11-29 15:35:58',9,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":20000,\"result\":\"+olzWtbTK1FdJUVSL8gBtA==\"}',1),(1595,NULL,NULL,'登录','http://172.16.17.72:8091/rest/user/login','172.16.17.21','2023-11-30 20:51:33',690,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":50000,\"msg\":\"Unable to connect to Redis; nested exception is io.lettuce.core.RedisConnectionException: Unable to connect to 172.16.17.72:6379\"}',0),(1596,NULL,NULL,'登录','http://172.16.17.72:8091/rest/user/login','172.16.17.21','2023-11-30 20:51:40',26,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":50000,\"msg\":\"Unable to connect to Redis; nested exception is io.lettuce.core.RedisConnectionException: Unable to connect to 172.16.17.72:6379\"}',0),(1597,NULL,NULL,'登录','http://172.16.17.72:8091/rest/user/login','172.16.17.21','2023-11-30 20:52:23',15,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":50000,\"msg\":\"Unable to connect to Redis; nested exception is io.lettuce.core.RedisConnectionException: Unable to connect to 172.16.17.72:6379\"}',0),(1598,NULL,NULL,'登录','http://172.16.17.72:8091/rest/user/login','172.16.17.21','2023-11-30 20:52:27',19,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":50000,\"msg\":\"Unable to connect to Redis; nested exception is io.lettuce.core.RedisConnectionException: Unable to connect to 172.16.17.72:6379\"}',0),(1599,NULL,NULL,'登录','http://172.16.17.72:8091/rest/user/login','172.16.17.21','2023-11-30 20:55:56',22,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":50000,\"msg\":\"Unable to connect to Redis; nested exception is io.lettuce.core.RedisConnectionException: Unable to connect to 172.16.17.72:6379\"}',0),(1600,NULL,NULL,'登录','http://172.16.17.72:8091/rest/user/login','172.16.17.21','2023-11-30 21:01:34',18,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":50000,\"msg\":\"Unable to connect to Redis; nested exception is io.lettuce.core.RedisConnectionException: Unable to connect to 172.16.17.72:6379\"}',0),(1601,NULL,NULL,'登录','http://172.16.17.72:8091/rest/user/login','172.16.17.21','2023-11-30 21:01:39',14,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":50000,\"msg\":\"Unable to connect to Redis; nested exception is io.lettuce.core.RedisConnectionException: Unable to connect to 172.16.17.72:6379\"}',0),(1602,NULL,NULL,'登录','http://172.16.17.72:8091/rest/user/login','172.16.17.21','2023-11-30 21:01:43',13,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":50000,\"msg\":\"Unable to connect to Redis; nested exception is io.lettuce.core.RedisConnectionException: Unable to connect to 172.16.17.72:6379\"}',0),(1603,NULL,NULL,'登录','http://172.16.17.72:8091/rest/user/login','172.16.17.21','2023-11-30 21:05:46',298,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":20000,\"result\":\"p8yK+YLzg224rX9RQ0qQmw==\"}',1),(1604,NULL,NULL,'登录','http://172.16.17.72:8091/rest/user/login','172.16.16.68','2023-12-01 14:23:10',159,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":20000,\"result\":\"kb1e+qIOxcfmo/GPG33ILg==\"}',1),(1605,'admin','管理员','新增权限','http://172.16.17.72:8091/rest/permission/add','172.16.16.68','2023-12-01 15:07:21',87,'POST','application/json;charset=UTF-8','{\"menu\":true,\"name\":\"领域内服务模式\",\"parentId\":150,\"permission\":false,\"root\":false,\"types\":0,\"url\":\"\"}','{\"code\":20000}',1),(1606,'admin','管理员','修改权限','http://172.16.17.72:8091/rest/permission/update','172.16.16.68','2023-12-01 15:08:09',48,'POST','application/json;charset=UTF-8','{\"id\":165,\"menu\":true,\"name\":\"领域内服务模式\",\"parentId\":150,\"permission\":false,\"root\":false,\"sorts\":3,\"types\":0,\"url\":\"/service-pattern/list-domain-inner\"}','{\"code\":20000}',1),(1607,'admin','管理员','新增权限','http://172.16.17.72:8091/rest/permission/add','172.16.16.68','2023-12-01 15:09:35',501,'POST','application/json;charset=UTF-8','{\"menu\":true,\"name\":\"参数管理\",\"parentId\":0,\"permission\":false,\"root\":true,\"types\":0,\"url\":\"/service-pattern/config\"}','{\"code\":50000,\"msg\":\"操作失败\"}',0),(1608,'admin','管理员','新增权限','http://172.16.17.72:8091/rest/permission/add','172.16.16.68','2023-12-01 15:09:40',14,'POST','application/json;charset=UTF-8','{\"menu\":true,\"name\":\"参数管理\",\"parentId\":0,\"permission\":false,\"root\":true,\"sorts\":5,\"types\":0,\"url\":\"/service-pattern/config\"}','{\"code\":50000,\"msg\":\"操作失败\"}',0),(1609,'admin','管理员','新增权限','http://172.16.17.72:8091/rest/permission/add','172.16.16.68','2023-12-01 15:09:44',11,'POST','application/json;charset=UTF-8','{\"menu\":true,\"name\":\"参数管理\",\"parentId\":0,\"permission\":false,\"root\":true,\"sorts\":0,\"types\":0,\"url\":\"/service-pattern/config\"}','{\"code\":50000,\"msg\":\"操作失败\"}',0),(1610,'admin','管理员','新增权限','http://172.16.17.72:8091/rest/permission/add','172.16.16.68','2023-12-01 15:09:49',12,'POST','application/json;charset=UTF-8','{\"menu\":true,\"name\":\"参数管理\",\"parentId\":0,\"permission\":false,\"root\":true,\"sorts\":0,\"types\":0,\"url\":\"service-pattern/config\"}','{\"code\":50000,\"msg\":\"操作失败\"}',0),(1611,'admin','管理员','新增权限','http://172.16.17.72:8091/rest/permission/add','172.16.16.68','2023-12-01 15:10:00',11,'POST','application/json;charset=UTF-8','{\"menu\":true,\"name\":\"参数管理\",\"parentId\":0,\"permission\":false,\"root\":true,\"sorts\":0,\"types\":0,\"url\":\"service-pattern/config\"}','{\"code\":50000,\"msg\":\"操作失败\"}',0),(1612,'admin','管理员','新增权限','http://172.16.17.72:8091/rest/permission/add','172.16.16.68','2023-12-01 15:10:47',10,'POST','application/json;charset=UTF-8','{\"menu\":true,\"name\":\"参数配置\",\"parentId\":0,\"permission\":false,\"root\":true,\"sorts\":300,\"types\":0,\"url\":\"/service-pattern/config\"}','{\"code\":50000,\"msg\":\"操作失败\"}',0),(1613,'admin','管理员','新增权限','http://172.16.17.72:8091/rest/permission/add','172.16.16.68','2023-12-01 15:10:48',10,'POST','application/json;charset=UTF-8','{\"menu\":true,\"name\":\"参数配置\",\"parentId\":0,\"permission\":false,\"root\":true,\"sorts\":300,\"types\":0,\"url\":\"/service-pattern/config\"}','{\"code\":50000,\"msg\":\"操作失败\"}',0),(1614,'admin','管理员','新增权限','http://172.16.17.72:8091/rest/permission/add','172.16.16.68','2023-12-01 15:10:57',10,'POST','application/json;charset=UTF-8','{\"menu\":false,\"name\":\"参数配置\",\"parentId\":0,\"permission\":true,\"root\":true,\"sorts\":300,\"types\":1,\"url\":\"/service-pattern/config\"}','{\"code\":50000,\"msg\":\"操作失败\"}',0),(1615,'admin','管理员','新增权限','http://172.16.17.72:8091/rest/permission/add','172.16.16.68','2023-12-01 15:13:50',8,'POST','application/json;charset=UTF-8','{\"menu\":true,\"name\":\"参数配置\",\"parentId\":150,\"permission\":false,\"root\":false,\"sorts\":4,\"types\":0,\"url\":\"/service-pattern/config\"}','{\"code\":20000}',1),(1616,'admin','管理员','新增权限','http://172.16.17.72:8091/rest/permission/add','172.16.16.68','2023-12-01 15:15:00',11,'POST','application/json;charset=UTF-8','{\"menu\":true,\"name\":\"参数配置\",\"parentId\":0,\"permission\":false,\"root\":true,\"sorts\":6,\"types\":0,\"url\":\"/service-pattern/config\"}','{\"code\":50000,\"msg\":\"操作失败\"}',0),(1617,'admin','管理员','新增权限','http://172.16.17.72:8091/rest/permission/add','172.16.16.68','2023-12-01 15:15:01',11,'POST','application/json;charset=UTF-8','{\"menu\":true,\"name\":\"参数配置\",\"parentId\":0,\"permission\":false,\"root\":true,\"sorts\":6,\"types\":0,\"url\":\"/service-pattern/config\"}','{\"code\":50000,\"msg\":\"操作失败\"}',0),(1618,'admin','管理员','新增权限','http://172.16.17.72:8091/rest/permission/add','172.16.16.68','2023-12-01 15:15:10',9,'POST','application/json;charset=UTF-8','{\"menu\":true,\"name\":\"参数配置\",\"parentId\":0,\"permission\":false,\"root\":true,\"sorts\":6,\"types\":0,\"url\":\"/service-pattern/config\"}','{\"code\":50000,\"msg\":\"操作失败\"}',0),(1619,'admin','管理员','新增权限','http://172.16.17.72:8091/rest/permission/add','172.16.16.68','2023-12-01 15:15:52',6,'POST','application/json;charset=UTF-8','{\"menu\":true,\"name\":\"参数配置\",\"parentId\":156,\"permission\":false,\"root\":false,\"sorts\":6,\"types\":0,\"url\":\"/service-pattern/config\"}','{\"code\":20000}',1),(1620,'admin','管理员','修改角色','http://172.16.17.72:8091/rest/role/update','172.16.16.68','2023-12-01 15:16:26',56,'POST','application/json;charset=UTF-8','{\"data_scope\":\"2\",\"description\":\"超级管理员\",\"id\":1,\"limit\":0,\"name\":\"admin\",\"page\":0,\"permIds\":\"1,100,101,153,154,155,150,151,152,165,174,156,157,158,159,178,32,33,34,35,160,161,162,163,8,9,16,17,18,19,10,43,20,21,22,23,11,24,25,26,27,4\"}','{\"code\":20000}',1),(1621,'admin','管理员','删除权限','http://172.16.17.72:8091/rest/permission/delete','172.16.16.68','2023-12-01 15:22:34',10,'GET',NULL,'id=178','{\"code\":20000}',1),(1622,'admin','管理员','删除权限','http://172.16.17.72:8091/rest/permission/delete','172.16.16.68','2023-12-01 15:22:44',12,'GET',NULL,'id=174','{\"code\":20000}',1),(1623,'admin','管理员','删除权限','http://172.16.17.72:8091/rest/permission/delete','172.16.16.68','2023-12-01 15:22:58',10,'GET',NULL,'id=165','{\"code\":20000}',1),(1624,'admin','管理员','删除权限','http://172.16.17.72:8091/rest/permission/delete','172.16.16.68','2023-12-01 15:23:05',9,'GET',NULL,'id=151','{\"code\":20000}',1),(1625,'admin','管理员','新增权限','http://172.16.17.72:8091/rest/permission/add','172.16.16.68','2023-12-01 15:24:59',10,'POST','application/json;charset=UTF-8','{\"menu\":true,\"name\":\"参数配置\",\"parentId\":150,\"permission\":false,\"root\":false,\"sorts\":2,\"types\":0,\"url\":\"/service-pattern/config\"}','{\"code\":20000}',1),(1626,'admin','管理员','新增权限','http://172.16.17.72:8091/rest/permission/add','172.16.16.68','2023-12-01 15:26:10',7,'POST','application/json;charset=UTF-8','{\"menu\":true,\"name\":\"服务方案展示\",\"parentId\":150,\"permission\":false,\"root\":false,\"sorts\":4,\"types\":0,\"url\":\"/service-pattern/solution\"}','{\"code\":20000}',1),(1627,'admin','管理员','修改角色','http://172.16.17.72:8091/rest/role/update','172.16.16.68','2023-12-01 15:26:24',28,'POST','application/json;charset=UTF-8','{\"data_scope\":\"2\",\"description\":\"超级管理员\",\"id\":1,\"limit\":0,\"name\":\"admin\",\"page\":0,\"permIds\":\"1,100,101,153,154,155,150,179,152,180,156,157,158,159,32,33,34,35,160,161,162,163,8,9,16,17,18,19,10,43,20,21,22,23,11,24,25,26,27,4\"}','{\"code\":20000}',1),(1628,'admin','管理员','修改权限','http://172.16.17.72:8091/rest/permission/update','172.16.16.68','2023-12-01 15:27:41',6,'POST','application/json;charset=UTF-8','{\"id\":179,\"menu\":true,\"name\":\"参数配置\",\"parentId\":150,\"permission\":false,\"root\":false,\"sorts\":2,\"types\":0,\"url\":\"/service-pattern/config\"}','{\"code\":20000}',1),(1629,'admin','管理员','修改角色','http://172.16.17.72:8091/rest/role/update','172.16.16.68','2023-12-01 15:29:25',34,'POST','application/json;charset=UTF-8','{\"data_scope\":\"2\",\"description\":\"超级管理员\",\"id\":1,\"limit\":0,\"name\":\"admin\",\"page\":0,\"permIds\":\"1,100,101,153,154,155,150,179,152,180,156,157,158,159,32,33,34,35,160,161,162,163,8,9,16,17,18,19,10,43,20,21,22,23,11,24,25,26,27,4\"}','{\"code\":20000}',1),(1630,'admin','管理员','新增权限','http://172.16.17.72:8091/rest/permission/add','172.16.16.68','2023-12-01 15:31:57',6,'POST','application/json;charset=UTF-8','{\"menu\":true,\"name\":\"偶对表管理\",\"parentId\":150,\"permission\":false,\"root\":false,\"sorts\":1,\"types\":0,\"url\":\"/service-pattern/rpsp\"}','{\"code\":20000}',1),(1631,'admin','管理员','修改角色','http://172.16.17.72:8091/rest/role/update','172.16.16.68','2023-12-01 15:32:15',29,'POST','application/json;charset=UTF-8','{\"data_scope\":\"2\",\"description\":\"超级管理员\",\"id\":1,\"limit\":0,\"name\":\"admin\",\"page\":0,\"permIds\":\"1,100,101,153,154,155,150,181,179,152,180,156,157,158,159,32,33,34,35,160,161,162,163,8,9,16,17,18,19,10,43,20,21,22,23,11,24,25,26,27,4\"}','{\"code\":20000}',1),(1632,NULL,NULL,'登录','http://172.16.17.72:8091/rest/user/login','172.16.17.21','2023-12-04 13:24:38',172,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":20000,\"result\":\"abfu0Xk6y0xvQbSz7MvQcg==\"}',1),(1633,NULL,NULL,'登录','http://172.16.17.72:8091/rest/user/login','172.16.17.21','2023-12-04 19:29:15',8,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":20000,\"result\":\"VcxSMgRYPrsZ410grgw9Eg==\"}',1),(1634,NULL,NULL,'登录','http://172.16.17.72:8091/rest/user/login','172.16.17.21','2023-12-05 10:27:52',55,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":20000,\"result\":\"O/sP6sAF3GjQojTftSWfYQ==\"}',1),(1635,NULL,NULL,'登录','http://172.16.17.72:8091/rest/user/login','172.16.16.68','2023-12-06 19:25:29',9,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":20000,\"result\":\"eMQahC0OylH1C5tcf43MNw==\"}',1),(1636,'admin','管理员','新增权限','http://172.16.17.72:8091/rest/permission/add','172.16.16.68','2023-12-06 21:44:13',7,'POST','application/json;charset=UTF-8','{\"menu\":true,\"name\":\"查看接口列表\",\"parentId\":156,\"permission\":false,\"root\":false,\"sorts\":4,\"types\":0,\"url\":\"/list-api\"}','{\"code\":20000}',1),(1637,'admin','管理员','修改权限','http://172.16.17.72:8091/rest/permission/update','172.16.16.68','2023-12-06 21:44:31',9,'POST','application/json;charset=UTF-8','{\"id\":182,\"menu\":true,\"name\":\"查看接口列表\",\"parentId\":156,\"permission\":false,\"root\":false,\"sorts\":4,\"types\":0,\"url\":\"/service-mange/list-service/list-api\"}','{\"code\":20000}',1),(1638,'admin','管理员','新增权限','http://172.16.17.72:8091/rest/permission/add','172.16.16.68','2023-12-06 21:44:56',7,'POST','application/json;charset=UTF-8','{\"menu\":true,\"name\":\"服务领域管理\",\"parentId\":156,\"permission\":false,\"root\":false,\"sorts\":5,\"types\":0,\"url\":\"/service-mange/service-category/\"}','{\"code\":20000}',1),(1639,'admin','管理员','修改权限','http://172.16.17.72:8091/rest/permission/update','172.16.16.68','2023-12-06 21:45:06',7,'POST','application/json;charset=UTF-8','{\"id\":182,\"menu\":true,\"name\":\"查看接口列表\",\"parentId\":156,\"permission\":false,\"root\":false,\"sorts\":4,\"types\":0,\"url\":\"/service-mange/list-service/list-api/\"}','{\"code\":20000}',1),(1640,'admin','管理员','修改权限','http://172.16.17.72:8091/rest/permission/update','172.16.16.68','2023-12-06 21:45:08',5,'POST','application/json;charset=UTF-8','{\"id\":183,\"menu\":true,\"name\":\"服务领域管理\",\"parentId\":156,\"permission\":false,\"root\":false,\"sorts\":5,\"types\":0,\"url\":\"/service-mange/service-category/\"}','{\"code\":20000}',1),(1641,'admin','管理员','新增权限','http://172.16.17.72:8091/rest/permission/add','172.16.16.68','2023-12-06 21:45:39',6,'POST','application/json;charset=UTF-8','{\"menu\":true,\"name\":\"服务提供商管理\",\"parentId\":156,\"permission\":false,\"root\":false,\"sorts\":6,\"types\":0,\"url\":\"/service-mange/service-provider/\"}','{\"code\":20000}',1),(1642,'admin','管理员','修改权限','http://172.16.17.72:8091/rest/permission/update','172.16.16.68','2023-12-06 21:46:02',8,'POST','application/json;charset=UTF-8','{\"id\":159,\"menu\":true,\"name\":\"服务领域管理\",\"parentId\":156,\"permission\":false,\"root\":false,\"sorts\":3,\"types\":0,\"url\":\"/service-mange/service-category/\"}','{\"code\":20000}',1),(1643,'admin','管理员','删除权限','http://172.16.17.72:8091/rest/permission/delete','172.16.16.68','2023-12-06 21:46:05',10,'GET',NULL,'id=183','{\"code\":20000}',1),(1644,'admin','管理员','修改权限','http://172.16.17.72:8091/rest/permission/update','172.16.16.68','2023-12-06 21:46:09',11,'POST','application/json;charset=UTF-8','{\"id\":184,\"menu\":true,\"name\":\"服务提供商管理\",\"parentId\":156,\"permission\":false,\"root\":false,\"sorts\":5,\"types\":0,\"url\":\"/service-mange/service-provider/\"}','{\"code\":20000}',1),(1645,'admin','管理员','新增权限','http://172.16.17.72:8091/rest/permission/add','172.16.16.68','2023-12-06 21:46:50',7,'POST','application/json;charset=UTF-8','{\"menu\":true,\"name\":\"服务类型新增\",\"parentId\":156,\"permission\":false,\"root\":false,\"sorts\":6,\"types\":0,\"url\":\"/service-mange/add-service/add_feature\"}','{\"code\":20000}',1),(1646,'admin','管理员','新增权限','http://172.16.17.72:8091/rest/permission/add','172.16.16.68','2023-12-06 21:47:11',6,'POST','application/json;charset=UTF-8','{\"menu\":true,\"name\":\"服务类型检索\",\"parentId\":156,\"permission\":false,\"root\":false,\"sorts\":7,\"types\":0,\"url\":\"/service-mange/list-service/list_feature\"}','{\"code\":20000}',1),(1647,'admin','管理员','新增权限','http://172.16.17.72:8091/rest/permission/add','172.16.16.68','2023-12-06 21:47:36',6,'POST','application/json;charset=UTF-8','{\"menu\":true,\"name\":\"质量指标管理\",\"parentId\":156,\"permission\":false,\"root\":false,\"sorts\":8,\"types\":0,\"url\":\"/service-mange/quality-index/\"}','{\"code\":20000}',1),(1648,'admin','管理员','修改角色','http://172.16.17.72:8091/rest/role/update','172.16.16.68','2023-12-06 21:47:56',34,'POST','application/json;charset=UTF-8','{\"data_scope\":\"2\",\"description\":\"超级管理员\",\"id\":1,\"limit\":0,\"name\":\"admin\",\"page\":0,\"permIds\":\"1,100,101,153,154,155,150,181,179,152,180,156,157,158,159,182,184,185,186,187,32,33,34,35,160,161,162,163,8,9,16,17,18,19,10,43,20,21,22,23,11,24,25,26,27,4\"}','{\"code\":20000}',1),(1649,'admin','管理员','修改权限','http://172.16.17.72:8091/rest/permission/update','172.16.16.68','2023-12-06 22:05:01',10,'POST','application/json;charset=UTF-8','{\"id\":184,\"menu\":true,\"name\":\"服务提供商管理\",\"parentId\":156,\"permission\":false,\"root\":false,\"sorts\":4,\"types\":0,\"url\":\"/service-mange/service-provider/\"}','{\"code\":20000}',1),(1650,'admin','管理员','修改权限','http://172.16.17.72:8091/rest/permission/update','172.16.16.68','2023-12-06 22:05:05',5,'POST','application/json;charset=UTF-8','{\"id\":184,\"menu\":true,\"name\":\"服务提供商管理\",\"parentId\":156,\"permission\":false,\"root\":false,\"sorts\":4,\"types\":0,\"url\":\"/service-mange/service-provider/\"}','{\"code\":20000}',1),(1651,'admin','管理员','修改权限','http://172.16.17.72:8091/rest/permission/update','172.16.16.68','2023-12-06 22:05:11',7,'POST','application/json;charset=UTF-8','{\"id\":182,\"menu\":true,\"name\":\"查看接口列表\",\"parentId\":156,\"permission\":false,\"root\":false,\"sorts\":5,\"types\":0,\"url\":\"/service-mange/list-service/list-api/\"}','{\"code\":20000}',1),(1652,'admin','管理员','修改权限','http://172.16.17.72:8091/rest/permission/update','172.16.16.68','2023-12-06 22:06:00',7,'POST','application/json;charset=UTF-8','{\"id\":187,\"menu\":true,\"name\":\"质量指标管理\",\"parentId\":156,\"permission\":false,\"root\":false,\"sorts\":8,\"types\":0,\"url\":\"/service-mange/quality-index\"}','{\"code\":20000}',1),(1653,NULL,NULL,'登录','http://172.16.17.72:8091/rest/user/login','172.16.16.68','2023-12-07 10:54:34',9,'POST','application/json;charset=UTF-8','{\"password\":\"123456\",\"username\":\"admin\"}','{\"code\":20000,\"result\":\"10rOd1V9Yo3EIatQYHhkMQ==\"}',1);
/*!40000 ALTER TABLE `t_web_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_web_permission`
--

DROP TABLE IF EXISTS `t_web_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_web_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(30) NOT NULL,
  `parent_id` int NOT NULL,
  `types` int DEFAULT NULL,
  `i_frame` int DEFAULT NULL COMMENT '是否外链',
  `url` varchar(150) DEFAULT NULL,
  `levels` int DEFAULT NULL,
  `state` int DEFAULT NULL,
  `sorts` int DEFAULT NULL,
  `description` varchar(100) DEFAULT NULL,
  `component_name` varchar(50) DEFAULT NULL,
  `component_path` varchar(150) DEFAULT NULL,
  `icon` varchar(50) DEFAULT NULL COMMENT '图标',
  `cache` int DEFAULT NULL,
  `hidden` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `parent_id` (`parent_id`),
  CONSTRAINT `t_web_permission_ibfk_1` FOREIGN KEY (`parent_id`) REFERENCES `t_web_permission` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=188 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_web_permission`
--

LOCK TABLES `t_web_permission` WRITE;
/*!40000 ALTER TABLE `t_web_permission` DISABLE KEYS */;
INSERT INTO `t_web_permission` VALUES (1,'首页',0,0,NULL,'/',NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL),(4,'外链',0,0,NULL,'https://github.com/252956/vue-link-admin',NULL,NULL,202,NULL,NULL,NULL,NULL,NULL,NULL),(8,'系统权限',0,0,NULL,'/permission',NULL,NULL,100,NULL,NULL,NULL,NULL,NULL,NULL),(9,'用户管理',8,0,NULL,'/permission/user',NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL),(10,'角色管理',8,0,NULL,'/permission/role',NULL,NULL,2,NULL,NULL,NULL,NULL,NULL,NULL),(11,'权限管理',8,0,NULL,'/permission/permission',NULL,NULL,3,NULL,NULL,NULL,NULL,NULL,NULL),(16,'查询用户',9,1,NULL,'/rest/user/list',NULL,NULL,200,NULL,NULL,NULL,NULL,NULL,NULL),(17,'新增用户',9,1,NULL,'/rest/user/add',NULL,NULL,201,NULL,NULL,NULL,NULL,NULL,NULL),(18,'修改用户',9,1,NULL,'/rest/user/update',NULL,NULL,202,NULL,NULL,NULL,NULL,NULL,NULL),(19,'删除用户',9,1,NULL,'/rest/user/delete',NULL,NULL,203,NULL,NULL,NULL,NULL,NULL,NULL),(20,'查询列表',10,1,NULL,'/rest/role/list',NULL,NULL,210,NULL,NULL,NULL,NULL,NULL,NULL),(21,'新增角色',10,1,NULL,'/rest/role/add',NULL,NULL,211,NULL,NULL,NULL,NULL,NULL,NULL),(22,'修改角色',10,1,NULL,'/rest/role/update',NULL,NULL,212,NULL,NULL,NULL,NULL,NULL,NULL),(23,'删除角色',10,1,NULL,'/rest/role/delete',NULL,NULL,213,NULL,NULL,NULL,NULL,NULL,NULL),(24,'权限查询',11,1,NULL,'/rest/permission/all',NULL,NULL,220,NULL,NULL,NULL,NULL,NULL,NULL),(25,'新增权限',11,1,NULL,'/rest/permission/add',NULL,NULL,221,NULL,NULL,NULL,NULL,NULL,NULL),(26,'修改权限',11,1,NULL,'/rest/permission/update',NULL,NULL,222,NULL,NULL,NULL,NULL,NULL,NULL),(27,'删除权限',11,1,NULL,'/rest/permission/delete',NULL,NULL,223,NULL,NULL,NULL,NULL,NULL,NULL),(32,'系统监控',0,0,NULL,'/monitor',NULL,NULL,101,NULL,NULL,NULL,NULL,NULL,NULL),(33,'错误日志',32,0,NULL,'/monitor/error-log',NULL,NULL,40,NULL,NULL,NULL,NULL,NULL,NULL),(34,'业务日志',32,0,NULL,'/monitor/blog',NULL,NULL,41,NULL,NULL,NULL,NULL,NULL,NULL),(35,'查询',34,1,NULL,'/rest/logs/blog/list',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(43,'数据权限',10,1,NULL,'/rest/role/saveDataScope',NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL),(100,'需求管理',0,0,NULL,'/requires',NULL,NULL,2,NULL,NULL,NULL,NULL,NULL,NULL),(101,'需求维护',100,0,NULL,'/requires/all-requires/index',NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL),(150,'服务模式管理',0,0,NULL,'/sp',NULL,NULL,5,NULL,NULL,NULL,NULL,NULL,NULL),(152,'服务模式维护',150,0,NULL,'/service-pattern/TableMain',NULL,NULL,2,NULL,NULL,NULL,NULL,NULL,NULL),(153,'需求模式维护',100,0,NULL,'/requires/all-rps/index',NULL,NULL,2,NULL,NULL,NULL,NULL,NULL,NULL),(154,'新增需求',100,0,NULL,'/requires/add-require/index',NULL,NULL,3,NULL,NULL,NULL,NULL,NULL,NULL),(155,'新增需求模式',100,0,NULL,'/requires/add-rp/index',NULL,NULL,4,NULL,NULL,NULL,NULL,NULL,NULL),(156,'服务管理',0,0,NULL,'/service-mange',NULL,NULL,7,NULL,NULL,NULL,NULL,NULL,NULL),(157,'服务注册',156,0,NULL,'/service-mange/add-service/',NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL),(158,'搜索服务',156,0,NULL,'/service-mange/list-service/',NULL,NULL,2,NULL,NULL,NULL,NULL,NULL,NULL),(159,'服务领域管理',156,0,NULL,'/service-mange/service-category/',NULL,NULL,3,NULL,NULL,NULL,NULL,NULL,NULL),(160,'服务方案管理',0,0,NULL,'/service-solution',NULL,NULL,5,NULL,NULL,NULL,NULL,NULL,NULL),(161,'查询服务方案',160,0,NULL,'/service-solution/list-solution',NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL),(162,'进行中方案',160,0,NULL,'/service-solution/list-by-user',NULL,NULL,2,NULL,NULL,NULL,NULL,NULL,NULL),(163,'已发起的方案',160,0,NULL,'/service-solution/list-by-creator',NULL,NULL,3,NULL,NULL,NULL,NULL,NULL,NULL),(164,'根',0,0,NULL,'/',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(179,'参数配置',150,0,NULL,'/service-pattern/config',NULL,NULL,2,NULL,NULL,NULL,NULL,NULL,NULL),(180,'服务方案展示',150,0,NULL,'/service-pattern/solution',NULL,NULL,4,NULL,NULL,NULL,NULL,NULL,NULL),(181,'偶对表管理',150,0,NULL,'/service-pattern/rpsp',NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL),(182,'查看接口列表',156,0,NULL,'/service-mange/list-service/list-api/',NULL,NULL,5,NULL,NULL,NULL,NULL,NULL,NULL),(184,'服务提供商管理',156,0,NULL,'/service-mange/service-provider/',NULL,NULL,4,NULL,NULL,NULL,NULL,NULL,NULL),(185,'服务类型新增',156,0,NULL,'/service-mange/add-service/add_feature',NULL,NULL,6,NULL,NULL,NULL,NULL,NULL,NULL),(186,'服务类型检索',156,0,NULL,'/service-mange/list-service/list_feature',NULL,NULL,7,NULL,NULL,NULL,NULL,NULL,NULL),(187,'质量指标管理',156,0,NULL,'/service-mange/quality-index',NULL,NULL,8,NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `t_web_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_web_role`
--

DROP TABLE IF EXISTS `t_web_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_web_role` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(30) NOT NULL,
  `levels` int DEFAULT NULL COMMENT '新增用户时只能赋予比自己级别低的角色',
  `data_scope` varchar(11) DEFAULT NULL COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
  `description` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_web_role`
--

LOCK TABLES `t_web_role` WRITE;
/*!40000 ALTER TABLE `t_web_role` DISABLE KEYS */;
INSERT INTO `t_web_role` VALUES (1,'admin',NULL,'2','超级管理员'),(2,'pattern',NULL,'1','服务模式管理者'),(12,'require',NULL,NULL,'终端需求用户'),(13,'registry',NULL,NULL,'服务提供商角色');
/*!40000 ALTER TABLE `t_web_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_web_role_dept`
--

DROP TABLE IF EXISTS `t_web_role_dept`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_web_role_dept` (
  `id` int NOT NULL AUTO_INCREMENT,
  `role_id` int NOT NULL,
  `dept_id` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_web_role_dept`
--

LOCK TABLES `t_web_role_dept` WRITE;
/*!40000 ALTER TABLE `t_web_role_dept` DISABLE KEYS */;
INSERT INTO `t_web_role_dept` VALUES (8,2,17),(9,2,6);
/*!40000 ALTER TABLE `t_web_role_dept` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_web_role_permission`
--

DROP TABLE IF EXISTS `t_web_role_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_web_role_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `role_id` int NOT NULL,
  `perm_id` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1813 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_web_role_permission`
--

LOCK TABLES `t_web_role_permission` WRITE;
/*!40000 ALTER TABLE `t_web_role_permission` DISABLE KEYS */;
INSERT INTO `t_web_role_permission` VALUES (1468,12,1),(1469,12,100),(1470,12,101),(1471,12,153),(1472,12,154),(1473,12,155),(1474,2,150),(1476,2,152),(1477,2,1),(1478,2,18),(1556,13,1),(1557,13,160),(1558,13,161),(1559,13,162),(1560,13,163),(1561,13,156),(1562,13,157),(1563,13,158),(1564,13,159),(1767,1,1),(1768,1,100),(1769,1,101),(1770,1,153),(1771,1,154),(1772,1,155),(1773,1,150),(1774,1,181),(1775,1,179),(1776,1,152),(1777,1,180),(1778,1,156),(1779,1,157),(1780,1,158),(1781,1,159),(1782,1,182),(1783,1,184),(1784,1,185),(1785,1,186),(1786,1,187),(1787,1,32),(1788,1,33),(1789,1,34),(1790,1,35),(1791,1,160),(1792,1,161),(1793,1,162),(1794,1,163),(1795,1,8),(1796,1,9),(1797,1,16),(1798,1,17),(1799,1,18),(1800,1,19),(1801,1,10),(1802,1,43),(1803,1,20),(1804,1,21),(1805,1,22),(1806,1,23),(1807,1,11),(1808,1,24),(1809,1,25),(1810,1,26),(1811,1,27),(1812,1,4);
/*!40000 ALTER TABLE `t_web_role_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_web_user`
--

DROP TABLE IF EXISTS `t_web_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_web_user` (
  `uid` varchar(32) NOT NULL,
  `name` varchar(30) NOT NULL,
  `password` varchar(100) NOT NULL,
  `vsername` varchar(30) DEFAULT NULL,
  `mobile` varchar(50) DEFAULT NULL,
  `createTime` datetime DEFAULT NULL,
  `state` int DEFAULT NULL,
  `deptid` varchar(11) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `lastLoginTime` datetime DEFAULT NULL,
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_web_user`
--

LOCK TABLES `t_web_user` WRITE;
/*!40000 ALTER TABLE `t_web_user` DISABLE KEYS */;
INSERT INTO `t_web_user` VALUES ('1','admin','E10ADC3949BA59ABBE56E057F20F883E','管理员','17601269','2019-09-07 10:08:25',1,'4',NULL,NULL),('2','editor','E10ADC3949BA59ABBE56E057F20F883E','测试员1','121212121212','2019-09-09 16:40:43',1,'16','',NULL),('4eca87e97a8b47e2816d4813d535e998','test','E10ADC3949BA59ABBE56E057F20F883E','w','1','2019-11-11 03:54:40',1,NULL,NULL,NULL),('ad904a794a10434b8dec1de8ce23a288','辉桑','E10ADC3949BA59ABBE56E057F20F883E','辉桑','1111111','2019-09-18 13:47:51',0,'20',NULL,NULL),('b88bb916dc054870ae124d92710ac3d3','云桑','E10ADC3949BA59ABBE56E057F20F883E','云桑','1760126','2019-09-18 11:11:39',0,'18',NULL,NULL),('c2bd6773d48643a9ac4540a551ba6ffb','用嗓','E10ADC3949BA59ABBE56E057F20F883E','用嗓','22222','2019-09-18 15:16:13',0,'8',NULL,NULL);
/*!40000 ALTER TABLE `t_web_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_web_user_role`
--

DROP TABLE IF EXISTS `t_web_user_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_web_user_role` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` varchar(32) NOT NULL,
  `role_id` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=139 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_web_user_role`
--

LOCK TABLES `t_web_user_role` WRITE;
/*!40000 ALTER TABLE `t_web_user_role` DISABLE KEYS */;
INSERT INTO `t_web_user_role` VALUES (22,'93bad36e94ab48ab977f9718147c573f',2),(39,'ab334041dc2c4786a7bddb49bf8b7816',2),(40,'ab334041dc2c4786a7bddb49bf8b7816',8),(41,'ab334041dc2c4786a7bddb49bf8b7816',10),(42,'ab334041dc2c4786a7bddb49bf8b7816',9),(54,'696413831f394ac7b502e828e9ccda3e',1),(55,'6535f71edf3d4e5f9891426bda3de1a1',1),(56,'54136c2416984fa196f970d715e807e1',1),(57,'6b6f0cbdda8d464c90ac58e68a37694e',2),(58,'4b452255b3be4fc6829e6db2922257e1',2),(59,'8dc0a90caeed4310a9c499ef3f1d3c1d',1),(71,'fa350415ebcc43c2a86cc0cbad98a0a2',2),(79,'2',2),(80,'dde9b279949e4e76ac3fff531d712227',11),(82,'2a1d17d2f4184e238816fd8b96195a3e',2),(87,'b730512de92c4689a87ed0fdd1e2bffc',2),(89,'ad904a794a10434b8dec1de8ce23a288',2),(91,'c2bd6773d48643a9ac4540a551ba6ffb',2),(93,'b88bb916dc054870ae124d92710ac3d3',2),(129,'1',1),(130,'1',12),(131,'1',2),(132,'1',13),(138,'4eca87e97a8b47e2816d4813d535e998',2);
/*!40000 ALTER TABLE `t_web_user_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_group`
--

DROP TABLE IF EXISTS `user_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_group` (
  `group_name` varchar(30) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`group_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_group`
--

LOCK TABLES `user_group` WRITE;
/*!40000 ALTER TABLE `user_group` DISABLE KEYS */;
INSERT INTO `user_group` VALUES ('医生','医生'),('家属','家属'),('病人','病人');
/*!40000 ALTER TABLE `user_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_group_mapping`
--

DROP TABLE IF EXISTS `user_group_mapping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_group_mapping` (
  `group_name` varchar(30) NOT NULL,
  `uid` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  PRIMARY KEY (`group_name`,`uid`),
  KEY `FKgwx4tfdypthp5trrih8butph3` (`uid`),
  CONSTRAINT `FK4v4xtjf0ayrqatcdc4x5kylsq` FOREIGN KEY (`group_name`) REFERENCES `user_group` (`group_name`),
  CONSTRAINT `FKgwx4tfdypthp5trrih8butph3` FOREIGN KEY (`uid`) REFERENCES `t_web_user` (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_group_mapping`
--

LOCK TABLES `user_group_mapping` WRITE;
/*!40000 ALTER TABLE `user_group_mapping` DISABLE KEYS */;
INSERT INTO `user_group_mapping` VALUES ('医生','1'),('家属','2'),('病人','4eedea4fec0b4a48b2378c7b254ecbf9');
/*!40000 ALTER TABLE `user_group_mapping` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_token`
--

DROP TABLE IF EXISTS `user_token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_token` (
  `provider_id` bigint NOT NULL,
  `uid` varchar(255) NOT NULL,
  `token` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`provider_id`,`uid`),
  CONSTRAINT `FKr8jjym0vro8cvs8hlteq2jarj` FOREIGN KEY (`provider_id`) REFERENCES `service_provider` (`provider_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_token`
--

LOCK TABLES `user_token` WRITE;
/*!40000 ALTER TABLE `user_token` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_token` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2023-12-08 12:01:30
