-- MySQL dump 10.13  Distrib 8.0.29, for Win64 (x86_64)
--
-- Host: 172.16.17.72    Database: requirement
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
-- Table structure for table `goal`
--

DROP TABLE IF EXISTS `goal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `goal` (
  `goal_id` int NOT NULL AUTO_INCREMENT,
  `content` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `parent_id` int DEFAULT '0',
  `require_id` int DEFAULT NULL,
  `rp_id` int DEFAULT NULL,
  `node_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  PRIMARY KEY (`goal_id`,`node_id`) USING BTREE,
  KEY `parent_id` (`parent_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1890 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `goal`
--

LOCK TABLES `goal` WRITE;
/*!40000 ALTER TABLE `goal` DISABLE KEYS */;
INSERT INTO `goal` VALUES (1619,'老人健康档案',-1,-1,35,'12345678'),(1624,'居民健康一卡通',-1,-1,37,'12345678'),(1630,'健康商城',-1,-1,39,'12345678'),(1641,'社区服务机构服务',-1,-1,43,'12345678'),(1642,'社区照料',1641,-1,43,'12345678'),(1645,'护理档案服务',-1,-1,45,'12345678'),(1647,'志愿者服务',-1,-1,47,'12345678'),(1651,'远程会诊',-1,-1,49,'12345678'),(1652,'医生咨询',1651,-1,49,'12345678'),(1653,'远程影像',1651,-1,49,'12345678'),(1654,'康复服务',-1,-1,50,'12345678'),(1690,'保姆服务',-1,-1,34,'12345678'),(1691,'家庭医生',-1,-1,36,'12345678'),(1692,'医生交流',1691,-1,36,'12345678'),(1693,'健康管理',1691,-1,36,'12345678'),(1694,'随访服务',1691,-1,36,'12345678'),(1695,'慢病管理',-1,-1,38,'12345678'),(1696,'慢病筛查',1695,-1,38,'12345678'),(1697,'医生咨询',1695,-1,38,'12345678'),(1698,'健康随访',1695,-1,38,'12345678'),(1699,'远程监控',1695,-1,38,'12345678'),(1700,'护工服务',-1,-1,44,'12345678'),(1701,'术后陪护服务',1700,-1,44,'12345678'),(1757,'就诊服务',-1,-1,48,'12345678'),(1758,'预约挂号',1757,-1,48,'12345678'),(1759,'诊室排队',1757,-1,48,'12345678'),(1760,'助医服务',-1,-1,46,'12345678'),(1789,'社区专业护理老人护理服务',-1,192,-1,'12345678'),(1790,'社区服务机构服务',1789,192,-1,'12345678'),(1791,'社区照料',1790,192,-1,'12345678'),(1792,'护工服务',1789,192,-1,'12345678'),(1793,'术后陪护服务',1792,192,-1,'12345678'),(1794,'老人健康档案',1789,192,-1,'12345678'),(1795,'护理档案服务',1789,192,-1,'12345678'),(1855,'老人助医',-1,193,-1,'12345678'),(1856,'助医服务',1855,193,-1,'12345678'),(1857,'志愿者服务',1855,193,-1,'12345678'),(1858,'就诊服务',1855,193,-1,'12345678'),(1859,'预约挂号',1858,193,-1,'12345678'),(1860,'诊室排队',1858,193,-1,'12345678'),(1861,'远程会诊',1855,193,-1,'12345678'),(1862,'医生咨询',1861,193,-1,'12345678'),(1863,'远程影像',1861,193,-1,'12345678'),(1864,'老人健康档案',1855,193,-1,'12345678'),(1865,'康复服务',1855,193,-1,'12345678'),(1867,'g1',-1,-1,51,'12345678'),(1868,'g2',1867,-1,51,'12345678'),(1869,'g3',1867,-1,51,'12345678'),(1870,'goal1',1869,-1,51,'12345678'),(1873,'goal',-1,-1,52,'12345678'),(1874,'',1873,-1,52,'12345678'),(1875,'goaltest',-1,197,-1,'12345678'),(1877,'goal1',-1,198,-1,'12345678'),(1878,'goal2',1877,198,-1,'12345678'),(1879,'goal3',1877,198,-1,'12345678'),(1880,'goal1',-1,-1,53,'12345678'),(1881,'goal2',1880,-1,53,'12345678'),(1882,'goal1',-1,-1,54,'12345678'),(1883,'goal3',1882,-1,54,'12345678'),(1885,'goal',-1,200,-1,'12345678'),(1889,'goal',-1,201,-1,'12345678');
/*!40000 ALTER TABLE `goal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `goal_constraint`
--

DROP TABLE IF EXISTS `goal_constraint`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `goal_constraint` (
  `goal_id` int NOT NULL,
  `key` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `value_type` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `min_num_value` float(255,0) DEFAULT NULL,
  `max_num_value` float(255,0) DEFAULT NULL,
  `unit` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `string_value` mediumtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `node_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  PRIMARY KEY (`goal_id`,`key`,`node_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `goal_constraint`
--

LOCK TABLES `goal_constraint` WRITE;
/*!40000 ALTER TABLE `goal_constraint` DISABLE KEYS */;
INSERT INTO `goal_constraint` VALUES (1690,'花费','region',0,4000,'元','','12345678'),(1691,'花费','region',0,2800,'元','','12345678'),(1691,'距离','region',0,18,'公里','','12345678'),(1695,'疾病类别','enum',0,9999,'0','心脑血管疾病','12345678'),(1700,'护理天数','enum',0,9999,'0','3天','12345678'),(1700,'花费','region',0,1800,'元','','12345678'),(1736,'医院','enum',0,9999,'0','XXXX医院','12345678'),(1740,'科室','enum',0,9999,'0','内科','12345678'),(1759,'科室','enum',0,9999,'0','内科','12345678'),(1760,'医院','enum',0,9999,'0','XXXX医院','12345678'),(1762,'花费','region',0,5000,'元','','12345678'),(1764,'花费','region',0,3000,'元','','12345678'),(1764,'距离','region',0,20,'公里','','12345678'),(1769,'疾病类别','enum',0,9999,'0','心脑血管疾病','12345678'),(1792,'护理天数','enum',0,9999,'0','3天','12345678'),(1792,'花费','region',0,2000,'元','','12345678'),(1797,'医院','enum',0,9999,'0','XXXX医院','12345678'),(1801,'科室','enum',0,9999,'0','内科','12345678'),(1819,'医院','enum',0,9999,'0','XXXX医院','12345678'),(1823,'科室','enum',0,9999,'0','内科','12345678'),(1856,'医院','enum',0,9999,'0','XXXX医院','12345678'),(1860,'科室','enum',0,9999,'0','内科','12345678'),(1867,'r1','enum',0,9999,'0','v1','12345678'),(1867,'r2','enum',0,9999,'0','v2','12345678'),(1873,'test','region',0,9999,'0','','12345678');
/*!40000 ALTER TABLE `goal_constraint` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `opt_target`
--

DROP TABLE IF EXISTS `opt_target`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `opt_target` (
  `goal_id` int NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `weight` float NOT NULL,
  `node_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  PRIMARY KEY (`goal_id`,`node_id`,`name`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `opt_target`
--

LOCK TABLES `opt_target` WRITE;
/*!40000 ALTER TABLE `opt_target` DISABLE KEYS */;
INSERT INTO `opt_target` VALUES (1761,'花费',1,'12345678'),(1789,'好评率',1,'12345678'),(1789,'花费',2,'12345678'),(1796,'最长响应时间',1,'12345678'),(1818,'最长响应时间',1,'12345678'),(1855,'最长响应时间',1,'12345678');
/*!40000 ALTER TABLE `opt_target` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `require`
--

DROP TABLE IF EXISTS `require`;
/*!50001 DROP VIEW IF EXISTS `require`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `require` AS SELECT 
 1 AS `require_id`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `require_contexts`
--

DROP TABLE IF EXISTS `require_contexts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `require_contexts` (
  `require_id` int NOT NULL,
  `key` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `value` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `node_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  PRIMARY KEY (`require_id`,`node_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `require_contexts`
--

LOCK TABLES `require_contexts` WRITE;
/*!40000 ALTER TABLE `require_contexts` DISABLE KEYS */;
/*!40000 ALTER TABLE `require_contexts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `require_pattern`
--

DROP TABLE IF EXISTS `require_pattern`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `require_pattern` (
  `rp_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `frequency` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `domain` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `timestamp` datetime DEFAULT NULL,
  `support` int DEFAULT NULL,
  `fresh` datetime DEFAULT NULL,
  `md5` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  PRIMARY KEY (`rp_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=56 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `require_pattern`
--

LOCK TABLES `require_pattern` WRITE;
/*!40000 ALTER TABLE `require_pattern` DISABLE KEYS */;
INSERT INTO `require_pattern` VALUES (34,'老人家居服务保姆','10','为老人提供保姆服务','养老','2020-03-26 21:49:32',0,'2020-03-26 21:49:32','-49444734'),(35,'健康档案服务','22','为老人提供健康档案管理服务','养老','2020-03-26 21:50:31',0,'2020-03-26 21:50:31','1131853088'),(36,'家庭医生服务','10','为居家老人提供家庭医生','养老','2020-03-26 21:51:37',0,'2020-03-26 21:51:37','-1580318214'),(37,'一卡通服务','10','市民一卡通服务','养老','2020-03-26 21:52:05',0,'2020-03-26 21:52:05','463031765'),(38,'老人慢病管理服务','9','监控老人健康情况，管理老人慢病病情','养老','2020-03-26 21:54:47',0,'2020-03-26 21:54:47','-4390915768'),(39,'健康养老物品商城','10','为老年人提供购买健康养老物品的平台','养老','2020-03-26 21:56:00',0,'2020-03-26 21:56:00','-1723832906'),(43,'社区老人照料服务','7','在社区中为老人提供照料服务','养老','2020-03-26 22:06:07',0,'2020-03-26 22:06:07','-795588123'),(44,'老人护理服务','7','为行动不便老人提供护工服务','养老','2020-03-26 22:06:59',0,'2020-03-26 22:06:59','-2613834493'),(45,'护理档案管理','7','为陪护的老人提供护理档案','养老','2020-03-26 22:08:06',0,'2020-03-26 22:08:06','-226123147'),(46,'老年人助医服务','5','帮助行动不便生病老年人就医','养老','2020-03-26 22:10:35',0,'2020-03-26 22:10:35','-996651751'),(47,'社区志愿者服务','5','在社区中为了丰富老人的业余生活，提供的志愿者服务','养老','2020-03-26 22:12:28',0,'2020-03-26 22:12:28','560150431'),(48,'老年人就诊服务','5','为老年人提供就就诊帮助','养老','2020-03-26 22:14:38',0,'2020-03-26 22:14:38','-2217113113'),(49,'远程会诊','5','为行动不便的老人提供远程会诊服务','养老','2020-03-26 22:16:02',0,'2020-03-26 22:16:02','327383560'),(50,'老年人康复服务','5','帮助病后/术后老人康复，调理身体','养老','2020-03-26 22:17:30',0,'2020-03-26 22:17:30','1622930566'),(51,'1','0','1','1','2020-05-27 21:42:04',0,'2020-05-27 21:42:04','350443101'),(52,'he','2','test','test','2020-07-03 18:58:09',0,'2020-07-03 18:58:09','-53993360'),(53,'goal1','6','test','','2023-11-26 14:19:07',0,'2023-11-26 14:19:07','-2481317628'),(54,'goal1','0','test2','','2023-11-26 14:21:43',0,'2023-11-26 14:21:43','-2481317597');
/*!40000 ALTER TABLE `require_pattern` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `require_pattern_detail`
--

DROP TABLE IF EXISTS `require_pattern_detail`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `require_pattern_detail` (
  `rp_id` int NOT NULL AUTO_INCREMENT,
  `goal_id` int NOT NULL,
  PRIMARY KEY (`rp_id`,`goal_id`) USING BTREE,
  KEY `goal_id` (`goal_id`) USING BTREE,
  KEY `rp_id` (`rp_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `require_pattern_detail`
--

LOCK TABLES `require_pattern_detail` WRITE;
/*!40000 ALTER TABLE `require_pattern_detail` DISABLE KEYS */;
INSERT INTO `require_pattern_detail` VALUES (35,1619),(37,1624),(39,1630),(43,1641),(45,1645),(47,1647),(49,1651),(50,1654),(34,1690),(36,1691),(38,1695),(44,1700),(48,1757),(46,1760),(51,1867),(52,1873),(53,1880),(54,1882);
/*!40000 ALTER TABLE `require_pattern_detail` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_require`
--

DROP TABLE IF EXISTS `user_require`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_require` (
  `user_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `require_id` int NOT NULL AUTO_INCREMENT,
  `timestamp` datetime DEFAULT NULL,
  `state` int DEFAULT NULL,
  `service_scheme_url` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `match_result` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `node_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  PRIMARY KEY (`require_id`,`node_id`) USING BTREE,
  KEY `goal_id` (`require_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=204 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_require`
--

LOCK TABLES `user_require` WRITE;
/*!40000 ALTER TABLE `user_require` DISABLE KEYS */;
INSERT INTO `user_require` VALUES ('admin',192,'2020-03-26 14:40:59',2,'http://172.16.17.72:8080/flowable-explorer/modeler.html?modelId=1701769253.194301a','{\"contexts\":{},\"extra\":[],\"restricts\":[{\"goalId\":1792,\"restrictedGoalIds\":[1792,1793],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":1792,\"key\":\"护理天数\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"3天\",\"valueType\":\"enum\"},{\"goalId\":1792,\"key\":\"花费\",\"maxValue\":2000.0,\"minValue\":0.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}]}],\"success\":[{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"社区照料\",\"goalId\":1791,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1790,\"requireId\":192,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"goal\":{\"content\":\"社区服务机构服务\",\"goalId\":1790,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1789,\"requireId\":192,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"社区照料\",\"goalId\":1642,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":1641,\"requireId\":-1,\"restricts\":[],\"rpId\":43},\"id\":1642}],\"goal\":{\"content\":\"社区服务机构服务\",\"goalId\":1641,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":43},\"id\":1641}],\"goalNum\":2,\"info\":{\"description\":\"在社区中为老人提供照料服务\",\"domain\":\"养老\",\"frequency\":6,\"fresh\":1585231567000,\"md5\":\"-795588123\",\"name\":\"社区老人照料服务\",\"rpId\":43,\"support\":0,\"timestamp\":1585231567000}}},{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"术后陪护服务\",\"goalId\":1793,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1792,\"requireId\":192,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"goal\":{\"content\":\"护工服务\",\"goalId\":1792,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1789,\"requireId\":192,\"restricts\":[{\"goalId\":1792,\"key\":\"护理天数\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"3天\",\"valueType\":\"enum\"},{\"goalId\":1792,\"key\":\"花费\",\"maxValue\":2000.0,\"minValue\":0.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"术后陪护服务\",\"goalId\":1701,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":1700,\"requireId\":-1,\"restricts\":[],\"rpId\":44},\"id\":1701}],\"goal\":{\"content\":\"护工服务\",\"goalId\":1700,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":1700,\"key\":\"护理天数\",\"maxValue\":9999.0,\"minValue\":0.0,\"nodeId\":\"12345678\",\"unit\":\"0\",\"value\":\"3天\",\"valueType\":\"enum\"},{\"goalId\":1700,\"key\":\"花费\",\"maxValue\":1800.0,\"minValue\":0.0,\"nodeId\":\"12345678\",\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":44},\"id\":1700}],\"goalNum\":2,\"info\":{\"description\":\"为行动不便老人提供护工服务\",\"domain\":\"养老\",\"frequency\":6,\"fresh\":1585231619000,\"md5\":\"-2613834493\",\"name\":\"老人护理服务\",\"rpId\":44,\"support\":0,\"timestamp\":1585231619000}}},{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"老人健康档案\",\"goalId\":1794,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1789,\"requireId\":192,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[],\"goal\":{\"content\":\"老人健康档案\",\"goalId\":1619,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":35},\"id\":1619}],\"goalNum\":1,\"info\":{\"description\":\"为老人提供健康档案管理服务\",\"domain\":\"养老\",\"frequency\":21,\"fresh\":1585230631000,\"md5\":\"1131853088\",\"name\":\"健康档案服务\",\"rpId\":35,\"support\":0,\"timestamp\":1585230631000}}},{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"护理档案服务\",\"goalId\":1795,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1789,\"requireId\":192,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[],\"goal\":{\"content\":\"护理档案服务\",\"goalId\":1645,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":45},\"id\":1645}],\"goalNum\":1,\"info\":{\"description\":\"为陪护的老人提供护理档案\",\"domain\":\"养老\",\"frequency\":6,\"fresh\":1585231686000,\"md5\":\"-226123147\",\"name\":\"护理档案管理\",\"rpId\":45,\"support\":0,\"timestamp\":1585231686000}}}],\"targetTree\":{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"社区照料\",\"goalId\":1791,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":1790,\"requireId\":192,\"restricts\":[],\"rpId\":-1},\"id\":1791}],\"goal\":{\"content\":\"社区服务机构服务\",\"goalId\":1790,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":1789,\"requireId\":192,\"restricts\":[],\"rpId\":-1},\"id\":1790},{\"children\":[{\"children\":[],\"goal\":{\"content\":\"术后陪护服务\",\"goalId\":1793,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":1792,\"requireId\":192,\"restricts\":[],\"rpId\":-1},\"id\":1793}],\"goal\":{\"content\":\"护工服务\",\"goalId\":1792,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":1789,\"requireId\":192,\"restricts\":[{\"goalId\":1792,\"key\":\"护理天数\",\"maxValue\":9999.0,\"minValue\":0.0,\"nodeId\":\"12345678\",\"unit\":\"0\",\"value\":\"3天\",\"valueType\":\"enum\"},{\"goalId\":1792,\"key\":\"花费\",\"maxValue\":2000.0,\"minValue\":0.0,\"nodeId\":\"12345678\",\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":-1},\"id\":1792},{\"children\":[],\"goal\":{\"content\":\"老人健康档案\",\"goalId\":1794,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":1789,\"requireId\":192,\"restricts\":[],\"rpId\":-1},\"id\":1794},{\"children\":[],\"goal\":{\"content\":\"护理档案服务\",\"goalId\":1795,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":1789,\"requireId\":192,\"restricts\":[],\"rpId\":-1},\"id\":1795}],\"goal\":{\"content\":\"社区专业护理老人护理服务\",\"goalId\":1789,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[{\"goalId\":1789,\"name\":\"好评率\",\"nodeId\":\"12345678\",\"weight\":1.0},{\"goalId\":1789,\"name\":\"花费\",\"nodeId\":\"12345678\",\"weight\":2.0}],\"parentId\":-1,\"requireId\":192,\"restricts\":[],\"rpId\":-1},\"id\":1789}}','12345678'),('admin',193,'2020-03-26 14:53:30',1,'http://10.147.18.115:8080/flowable-explorer/modeler.html?modelId=1585369198.001924a','{\"contexts\":{},\"extra\":[],\"restricts\":[{\"goalId\":1856,\"restrictedGoalIds\":[1856],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":1856,\"key\":\"医院\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"XXXX医院\",\"valueType\":\"enum\"}]},{\"goalId\":1860,\"restrictedGoalIds\":[1860],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":1860,\"key\":\"科室\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"内科\",\"valueType\":\"enum\"}]}],\"success\":[{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"助医服务\",\"goalId\":1856,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1855,\"requireId\":193,\"restricts\":[{\"goalId\":1856,\"key\":\"医院\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"XXXX医院\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[],\"goal\":{\"content\":\"助医服务\",\"goalId\":1760,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":1760,\"key\":\"医院\",\"maxValue\":9999.0,\"minValue\":0.0,\"nodeId\":\"12345678\",\"unit\":\"0\",\"value\":\"XXXX医院\",\"valueType\":\"enum\"}],\"rpId\":46},\"id\":1760}],\"goalNum\":1,\"info\":{\"description\":\"帮助行动不便生病老年人就医\",\"domain\":\"养老\",\"frequency\":4,\"fresh\":1585231835000,\"md5\":\"-996651751\",\"name\":\"老年人助医服务\",\"rpId\":46,\"support\":0,\"timestamp\":1585231835000}}},{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"志愿者服务\",\"goalId\":1857,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1855,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[],\"goal\":{\"content\":\"志愿者服务\",\"goalId\":1647,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":47},\"id\":1647}],\"goalNum\":1,\"info\":{\"description\":\"在社区中为了丰富老人的业余生活，提供的志愿者服务\",\"domain\":\"养老\",\"frequency\":4,\"fresh\":1585231948000,\"md5\":\"560150431\",\"name\":\"社区志愿者服务\",\"rpId\":47,\"support\":0,\"timestamp\":1585231948000}}},{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"预约挂号\",\"goalId\":1859,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1858,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":0},{\"children\":[],\"goal\":{\"content\":\"诊室排队\",\"goalId\":1860,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1858,\"requireId\":193,\"restricts\":[{\"goalId\":1860,\"key\":\"科室\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"内科\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":0}],\"goal\":{\"content\":\"就诊服务\",\"goalId\":1858,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1855,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"预约挂号\",\"goalId\":1758,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":1757,\"requireId\":-1,\"restricts\":[],\"rpId\":48},\"id\":1758},{\"children\":[],\"goal\":{\"content\":\"诊室排队\",\"goalId\":1759,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":1757,\"requireId\":-1,\"restricts\":[{\"goalId\":1759,\"key\":\"科室\",\"maxValue\":9999.0,\"minValue\":0.0,\"nodeId\":\"12345678\",\"unit\":\"0\",\"value\":\"内科\",\"valueType\":\"enum\"}],\"rpId\":48},\"id\":1759}],\"goal\":{\"content\":\"就诊服务\",\"goalId\":1757,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":48},\"id\":1757}],\"goalNum\":3,\"info\":{\"description\":\"为老年人提供就就诊帮助\",\"domain\":\"养老\",\"frequency\":4,\"fresh\":1585232078000,\"md5\":\"-2217113113\",\"name\":\"老年人就诊服务\",\"rpId\":48,\"support\":0,\"timestamp\":1585232078000}}},{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"医生咨询\",\"goalId\":1862,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1861,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":0},{\"children\":[],\"goal\":{\"content\":\"远程影像\",\"goalId\":1863,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1861,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"goal\":{\"content\":\"远程会诊\",\"goalId\":1861,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1855,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"医生咨询\",\"goalId\":1652,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":1651,\"requireId\":-1,\"restricts\":[],\"rpId\":49},\"id\":1652},{\"children\":[],\"goal\":{\"content\":\"远程影像\",\"goalId\":1653,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":1651,\"requireId\":-1,\"restricts\":[],\"rpId\":49},\"id\":1653}],\"goal\":{\"content\":\"远程会诊\",\"goalId\":1651,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":49},\"id\":1651}],\"goalNum\":3,\"info\":{\"description\":\"为行动不便的老人提供远程会诊服务\",\"domain\":\"养老\",\"frequency\":4,\"fresh\":1585232162000,\"md5\":\"327383560\",\"name\":\"远程会诊\",\"rpId\":49,\"support\":0,\"timestamp\":1585232162000}}},{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"老人健康档案\",\"goalId\":1864,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1855,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[],\"goal\":{\"content\":\"老人健康档案\",\"goalId\":1619,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":35},\"id\":1619}],\"goalNum\":1,\"info\":{\"description\":\"为老人提供健康档案管理服务\",\"domain\":\"养老\",\"frequency\":19,\"fresh\":1585230631000,\"md5\":\"1131853088\",\"name\":\"健康档案服务\",\"rpId\":35,\"support\":0,\"timestamp\":1585230631000}}},{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"康复服务\",\"goalId\":1865,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1855,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[],\"goal\":{\"content\":\"康复服务\",\"goalId\":1654,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":50},\"id\":1654}],\"goalNum\":1,\"info\":{\"description\":\"帮助病后/术后老人康复，调理身体\",\"domain\":\"养老\",\"frequency\":4,\"fresh\":1585232250000,\"md5\":\"1622930566\",\"name\":\"老年人康复服务\",\"rpId\":50,\"support\":0,\"timestamp\":1585232250000}}}],\"targetTree\":{\"children\":[{\"children\":[],\"goal\":{\"content\":\"助医服务\",\"goalId\":1856,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":1855,\"requireId\":193,\"restricts\":[{\"goalId\":1856,\"key\":\"医院\",\"maxValue\":9999.0,\"minValue\":0.0,\"nodeId\":\"12345678\",\"unit\":\"0\",\"value\":\"XXXX医院\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":1856},{\"children\":[],\"goal\":{\"content\":\"志愿者服务\",\"goalId\":1857,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":1855,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":1857},{\"children\":[{\"children\":[],\"goal\":{\"content\":\"预约挂号\",\"goalId\":1859,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":1858,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":1859},{\"children\":[],\"goal\":{\"content\":\"诊室排队\",\"goalId\":1860,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":1858,\"requireId\":193,\"restricts\":[{\"goalId\":1860,\"key\":\"科室\",\"maxValue\":9999.0,\"minValue\":0.0,\"nodeId\":\"12345678\",\"unit\":\"0\",\"value\":\"内科\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":1860}],\"goal\":{\"content\":\"就诊服务\",\"goalId\":1858,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":1855,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":1858},{\"children\":[{\"children\":[],\"goal\":{\"content\":\"医生咨询\",\"goalId\":1862,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":1861,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":1862},{\"children\":[],\"goal\":{\"content\":\"远程影像\",\"goalId\":1863,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":1861,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":1863}],\"goal\":{\"content\":\"远程会诊\",\"goalId\":1861,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":1855,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":1861},{\"children\":[],\"goal\":{\"content\":\"老人健康档案\",\"goalId\":1864,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":1855,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":1864},{\"children\":[],\"goal\":{\"content\":\"康复服务\",\"goalId\":1865,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":1855,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":1865}],\"goal\":{\"content\":\"老人助医\",\"goalId\":1855,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[{\"goalId\":1855,\"name\":\"最长响应时间\",\"nodeId\":\"12345678\",\"weight\":1.0}],\"parentId\":-1,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":1855}}','12345678'),('admin',197,'2023-11-25 17:20:20',1,NULL,'{\"contexts\":{},\"extra\":[{\"children\":[],\"goal\":{\"content\":\"goaltest\",\"goalId\":1875,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":-1,\"requireId\":197,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"restricts\":[],\"success\":[],\"targetTree\":{\"children\":[],\"goal\":{\"$ref\":\"$.extra[0].goal\"},\"id\":1875}}','12345678'),('admin',198,'2023-11-25 17:24:56',1,NULL,'{\"contexts\":{},\"extra\":[{\"children\":[],\"goal\":{\"content\":\"goal3\",\"goalId\":1879,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1877,\"requireId\":198,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"restricts\":[],\"success\":[{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"goal2\",\"goalId\":1878,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1877,\"requireId\":198,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"goal\":{\"content\":\"goal1\",\"goalId\":1877,\"hasMatched\":true,\"optTargets\":[],\"parentId\":-1,\"requireId\":198,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"goal2\",\"goalId\":1881,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":1880,\"requireId\":-1,\"restricts\":[],\"rpId\":53},\"id\":1881}],\"goal\":{\"content\":\"goal1\",\"goalId\":1880,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":53},\"id\":1880}],\"goalNum\":2,\"info\":{\"description\":\"test\",\"domain\":\"\",\"frequency\":2,\"fresh\":1700979547000,\"md5\":\"-2481317628\",\"name\":\"goal1\",\"rpId\":53,\"support\":0,\"timestamp\":1700979547000}}}],\"targetTree\":{\"children\":[{\"children\":[],\"goal\":{\"content\":\"goal2\",\"goalId\":1878,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":1877,\"requireId\":198,\"restricts\":[],\"rpId\":-1},\"id\":1878},{\"children\":[],\"goal\":{\"content\":\"goal3\",\"goalId\":1879,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":1877,\"requireId\":198,\"restricts\":[],\"rpId\":-1},\"id\":1879}],\"goal\":{\"content\":\"goal1\",\"goalId\":1877,\"hasMatched\":false,\"nodeId\":\"12345678\",\"optTargets\":[],\"parentId\":-1,\"requireId\":198,\"restricts\":[],\"rpId\":-1},\"id\":1877}}','12345678'),('admin',200,'2023-12-06 19:29:39',4,NULL,NULL,'12345678'),('admin',201,'2023-12-06 19:31:21',4,NULL,NULL,'12345678');
/*!40000 ALTER TABLE `user_require` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `require`
--

/*!50001 DROP VIEW IF EXISTS `require`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `require` AS select `goal`.`goal_id` AS `require_id` from `goal` where (`goal`.`parent_id` = 0) */;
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

-- Dump completed on 2023-12-08 12:04:13
