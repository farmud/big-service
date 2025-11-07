/*
 Navicat Premium Data Transfer

 Source Server         : mysql57
 Source Server Type    : MySQL
 Source Server Version : 50730
 Source Host           : localhost:3306
 Source Schema         : big_service_v2

 Target Server Type    : MySQL
 Target Server Version : 50730
 File Encoding         : 65001

 Date: 12/07/2020 16:14:27
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for goal
-- ----------------------------
DROP TABLE IF EXISTS `goal`;
CREATE TABLE `goal`  (
  `goal_id` int(11) NOT NULL AUTO_INCREMENT,
  `content` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `parent_id` int(11) NULL DEFAULT 0,
  `require_id` int(255) NULL DEFAULT NULL,
  `rp_id` int(255) NULL DEFAULT NULL,
  `node_id` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  PRIMARY KEY (`goal_id`, `node_id`) USING BTREE,
  INDEX `parent_id`(`parent_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1873 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of goal
-- ----------------------------
INSERT INTO `goal` VALUES (1619, '老人健康档案', -1, -1, 35, '12345678');
INSERT INTO `goal` VALUES (1624, '居民健康一卡通', -1, -1, 37, '12345678');
INSERT INTO `goal` VALUES (1630, '健康商城', -1, -1, 39, '12345678');
INSERT INTO `goal` VALUES (1641, '社区服务机构服务', -1, -1, 43, '12345678');
INSERT INTO `goal` VALUES (1642, '社区照料', 1641, -1, 43, '12345678');
INSERT INTO `goal` VALUES (1645, '护理档案服务', -1, -1, 45, '12345678');
INSERT INTO `goal` VALUES (1647, '志愿者服务', -1, -1, 47, '12345678');
INSERT INTO `goal` VALUES (1651, '远程会诊', -1, -1, 49, '12345678');
INSERT INTO `goal` VALUES (1652, '医生咨询', 1651, -1, 49, '12345678');
INSERT INTO `goal` VALUES (1653, '远程影像', 1651, -1, 49, '12345678');
INSERT INTO `goal` VALUES (1654, '康复服务', -1, -1, 50, '12345678');
INSERT INTO `goal` VALUES (1690, '保姆服务', -1, -1, 34, '12345678');
INSERT INTO `goal` VALUES (1691, '家庭医生', -1, -1, 36, '12345678');
INSERT INTO `goal` VALUES (1692, '医生交流', 1691, -1, 36, '12345678');
INSERT INTO `goal` VALUES (1693, '健康管理', 1691, -1, 36, '12345678');
INSERT INTO `goal` VALUES (1694, '随访服务', 1691, -1, 36, '12345678');
INSERT INTO `goal` VALUES (1695, '慢病管理', -1, -1, 38, '12345678');
INSERT INTO `goal` VALUES (1696, '慢病筛查', 1695, -1, 38, '12345678');
INSERT INTO `goal` VALUES (1697, '医生咨询', 1695, -1, 38, '12345678');
INSERT INTO `goal` VALUES (1698, '健康随访', 1695, -1, 38, '12345678');
INSERT INTO `goal` VALUES (1699, '远程监控', 1695, -1, 38, '12345678');
INSERT INTO `goal` VALUES (1700, '护工服务', -1, -1, 44, '12345678');
INSERT INTO `goal` VALUES (1701, '术后陪护服务', 1700, -1, 44, '12345678');
INSERT INTO `goal` VALUES (1757, '就诊服务', -1, -1, 48, '12345678');
INSERT INTO `goal` VALUES (1758, '预约挂号', 1757, -1, 48, '12345678');
INSERT INTO `goal` VALUES (1759, '诊室排队', 1757, -1, 48, '12345678');
INSERT INTO `goal` VALUES (1760, '助医服务', -1, -1, 46, '12345678');
INSERT INTO `goal` VALUES (1789, '社区专业护理老人护理服务', -1, 192, -1, '12345678');
INSERT INTO `goal` VALUES (1790, '社区服务机构服务', 1789, 192, -1, '12345678');
INSERT INTO `goal` VALUES (1791, '社区照料', 1790, 192, -1, '12345678');
INSERT INTO `goal` VALUES (1792, '护工服务', 1789, 192, -1, '12345678');
INSERT INTO `goal` VALUES (1793, '术后陪护服务', 1792, 192, -1, '12345678');
INSERT INTO `goal` VALUES (1794, '老人健康档案', 1789, 192, -1, '12345678');
INSERT INTO `goal` VALUES (1795, '护理档案服务', 1789, 192, -1, '12345678');
INSERT INTO `goal` VALUES (1855, '老人助医', -1, 193, -1, '12345678');
INSERT INTO `goal` VALUES (1856, '助医服务', 1855, 193, -1, '12345678');
INSERT INTO `goal` VALUES (1857, '志愿者服务', 1855, 193, -1, '12345678');
INSERT INTO `goal` VALUES (1858, '就诊服务', 1855, 193, -1, '12345678');
INSERT INTO `goal` VALUES (1859, '预约挂号', 1858, 193, -1, '12345678');
INSERT INTO `goal` VALUES (1860, '诊室排队', 1858, 193, -1, '12345678');
INSERT INTO `goal` VALUES (1861, '远程会诊', 1855, 193, -1, '12345678');
INSERT INTO `goal` VALUES (1862, '医生咨询', 1861, 193, -1, '12345678');
INSERT INTO `goal` VALUES (1863, '远程影像', 1861, 193, -1, '12345678');
INSERT INTO `goal` VALUES (1864, '老人健康档案', 1855, 193, -1, '12345678');
INSERT INTO `goal` VALUES (1865, '康复服务', 1855, 193, -1, '12345678');
INSERT INTO `goal` VALUES (1867, 'g1', -1, -1, 51, '12345678');
INSERT INTO `goal` VALUES (1868, 'g2', 1867, -1, 51, '12345678');
INSERT INTO `goal` VALUES (1869, 'g3', 1867, -1, 51, '12345678');
INSERT INTO `goal` VALUES (1870, 'goal1', 1869, -1, 51, '12345678');
INSERT INTO `goal` VALUES (1871, 'goal', -1, -1, 52, '12345678');

-- ----------------------------
-- Table structure for goal_constraint
-- ----------------------------
DROP TABLE IF EXISTS `goal_constraint`;
CREATE TABLE `goal_constraint`  (
  `goal_id` int(11) NOT NULL,
  `key` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `value_type` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `min_num_value` float(255, 0) NULL DEFAULT NULL,
  `max_num_value` float(255, 0) NULL DEFAULT NULL,
  `unit` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `string_value` mediumtext CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `node_id` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  PRIMARY KEY (`goal_id`, `key`, `node_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of goal_constraint
-- ----------------------------
INSERT INTO `goal_constraint` VALUES (1690, '花费', 'region', 0, 4000, '元', '', '12345678');
INSERT INTO `goal_constraint` VALUES (1691, '花费', 'region', 0, 2800, '元', '', '12345678');
INSERT INTO `goal_constraint` VALUES (1691, '距离', 'region', 0, 18, '公里', '', '12345678');
INSERT INTO `goal_constraint` VALUES (1695, '疾病类别', 'enum', 0, 9999, '0', '心脑血管疾病', '12345678');
INSERT INTO `goal_constraint` VALUES (1700, '护理天数', 'enum', 0, 9999, '0', '3天', '12345678');
INSERT INTO `goal_constraint` VALUES (1700, '花费', 'region', 0, 1800, '元', '', '12345678');
INSERT INTO `goal_constraint` VALUES (1736, '医院', 'enum', 0, 9999, '0', 'XXXX医院', '12345678');
INSERT INTO `goal_constraint` VALUES (1740, '科室', 'enum', 0, 9999, '0', '内科', '12345678');
INSERT INTO `goal_constraint` VALUES (1759, '科室', 'enum', 0, 9999, '0', '内科', '12345678');
INSERT INTO `goal_constraint` VALUES (1760, '医院', 'enum', 0, 9999, '0', 'XXXX医院', '12345678');
INSERT INTO `goal_constraint` VALUES (1762, '花费', 'region', 0, 5000, '元', '', '12345678');
INSERT INTO `goal_constraint` VALUES (1764, '花费', 'region', 0, 3000, '元', '', '12345678');
INSERT INTO `goal_constraint` VALUES (1764, '距离', 'region', 0, 20, '公里', '', '12345678');
INSERT INTO `goal_constraint` VALUES (1769, '疾病类别', 'enum', 0, 9999, '0', '心脑血管疾病', '12345678');
INSERT INTO `goal_constraint` VALUES (1792, '护理天数', 'enum', 0, 9999, '0', '3天', '12345678');
INSERT INTO `goal_constraint` VALUES (1792, '花费', 'region', 0, 2000, '元', '', '12345678');
INSERT INTO `goal_constraint` VALUES (1797, '医院', 'enum', 0, 9999, '0', 'XXXX医院', '12345678');
INSERT INTO `goal_constraint` VALUES (1801, '科室', 'enum', 0, 9999, '0', '内科', '12345678');
INSERT INTO `goal_constraint` VALUES (1819, '医院', 'enum', 0, 9999, '0', 'XXXX医院', '12345678');
INSERT INTO `goal_constraint` VALUES (1823, '科室', 'enum', 0, 9999, '0', '内科', '12345678');
INSERT INTO `goal_constraint` VALUES (1856, '医院', 'enum', 0, 9999, '0', 'XXXX医院', '12345678');
INSERT INTO `goal_constraint` VALUES (1860, '科室', 'enum', 0, 9999, '0', '内科', '12345678');
INSERT INTO `goal_constraint` VALUES (1867, 'r1', 'enum', 0, 9999, '0', 'v1', '12345678');
INSERT INTO `goal_constraint` VALUES (1867, 'r2', 'enum', 0, 9999, '0', 'v2', '12345678');

-- ----------------------------
-- Table structure for opt_target
-- ----------------------------
DROP TABLE IF EXISTS `opt_target`;
CREATE TABLE `opt_target`  (
  `goal_id` int(11) NOT NULL,
  `name` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `weight` float NOT NULL,
  `node_id` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  PRIMARY KEY (`goal_id`, `node_id`, `name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of opt_target
-- ----------------------------
INSERT INTO `opt_target` VALUES (1761, '花费', 1, '12345678');
INSERT INTO `opt_target` VALUES (1789, '好评率', 1, '12345678');
INSERT INTO `opt_target` VALUES (1789, '花费', 2, '12345678');
INSERT INTO `opt_target` VALUES (1796, '最长响应时间', 1, '12345678');
INSERT INTO `opt_target` VALUES (1818, '最长响应时间', 1, '12345678');
INSERT INTO `opt_target` VALUES (1855, '最长响应时间', 1, '12345678');

-- ----------------------------
-- Table structure for require_contexts
-- ----------------------------
DROP TABLE IF EXISTS `require_contexts`;
CREATE TABLE `require_contexts`  (
  `require_id` int(11) NOT NULL,
  `key` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `value` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `node_id` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  PRIMARY KEY (`require_id`, `node_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for require_pattern
-- ----------------------------
DROP TABLE IF EXISTS `require_pattern`;
CREATE TABLE `require_pattern`  (
  `rp_id` int(255) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `frequency` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `domain` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `timestamp` datetime(0) NULL DEFAULT NULL,
  `support` int(255) NULL DEFAULT NULL,
  `fresh` datetime(0) NULL DEFAULT NULL,
  `md5` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`rp_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 53 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of require_pattern
-- ----------------------------
INSERT INTO `require_pattern` VALUES (34, '老人家居服务保姆', '10', '为老人提供保姆服务', '养老', '2020-03-26 21:49:32', 0, '2020-03-26 21:49:32', '-49444734');
INSERT INTO `require_pattern` VALUES (35, '健康档案服务', '19', '为老人提供健康档案管理服务', '养老', '2020-03-26 21:50:31', 0, '2020-03-26 21:50:31', '1131853088');
INSERT INTO `require_pattern` VALUES (36, '家庭医生服务', '10', '为居家老人提供家庭医生', '养老', '2020-03-26 21:51:37', 0, '2020-03-26 21:51:37', '-1580318214');
INSERT INTO `require_pattern` VALUES (37, '一卡通服务', '10', '市民一卡通服务', '养老', '2020-03-26 21:52:05', 0, '2020-03-26 21:52:05', '463031765');
INSERT INTO `require_pattern` VALUES (38, '老人慢病管理服务', '9', '监控老人健康情况，管理老人慢病病情', '养老', '2020-03-26 21:54:47', 0, '2020-03-26 21:54:47', '-4390915768');
INSERT INTO `require_pattern` VALUES (39, '健康养老物品商城', '10', '为老年人提供购买健康养老物品的平台', '养老', '2020-03-26 21:56:00', 0, '2020-03-26 21:56:00', '-1723832906');
INSERT INTO `require_pattern` VALUES (43, '社区老人照料服务', '5', '在社区中为老人提供照料服务', '养老', '2020-03-26 22:06:07', 0, '2020-03-26 22:06:07', '-795588123');
INSERT INTO `require_pattern` VALUES (44, '老人护理服务', '5', '为行动不便老人提供护工服务', '养老', '2020-03-26 22:06:59', 0, '2020-03-26 22:06:59', '-2613834493');
INSERT INTO `require_pattern` VALUES (45, '护理档案管理', '5', '为陪护的老人提供护理档案', '养老', '2020-03-26 22:08:06', 0, '2020-03-26 22:08:06', '-226123147');
INSERT INTO `require_pattern` VALUES (46, '老年人助医服务', '4', '帮助行动不便生病老年人就医', '养老', '2020-03-26 22:10:35', 0, '2020-03-26 22:10:35', '-996651751');
INSERT INTO `require_pattern` VALUES (47, '社区志愿者服务', '4', '在社区中为了丰富老人的业余生活，提供的志愿者服务', '养老', '2020-03-26 22:12:28', 0, '2020-03-26 22:12:28', '560150431');
INSERT INTO `require_pattern` VALUES (48, '老年人就诊服务', '4', '为老年人提供就就诊帮助', '养老', '2020-03-26 22:14:38', 0, '2020-03-26 22:14:38', '-2217113113');
INSERT INTO `require_pattern` VALUES (49, '远程会诊', '4', '为行动不便的老人提供远程会诊服务', '养老', '2020-03-26 22:16:02', 0, '2020-03-26 22:16:02', '327383560');
INSERT INTO `require_pattern` VALUES (50, '老年人康复服务', '4', '帮助病后/术后老人康复，调理身体', '养老', '2020-03-26 22:17:30', 0, '2020-03-26 22:17:30', '1622930566');
INSERT INTO `require_pattern` VALUES (51, '1', '0', '1', '1', '2020-05-27 21:42:04', 0, '2020-05-27 21:42:04', '350443101');
INSERT INTO `require_pattern` VALUES (52, 'he', '2', 'he', 'he', '2020-07-03 18:58:09', 0, '2020-07-03 18:58:09', '98526077');

-- ----------------------------
-- Table structure for require_pattern_detail
-- ----------------------------
DROP TABLE IF EXISTS `require_pattern_detail`;
CREATE TABLE `require_pattern_detail`  (
  `rp_id` int(11) NOT NULL AUTO_INCREMENT,
  `goal_id` int(11) NOT NULL,
  PRIMARY KEY (`rp_id`, `goal_id`) USING BTREE,
  INDEX `goal_id`(`goal_id`) USING BTREE,
  INDEX `rp_id`(`rp_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 53 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of require_pattern_detail
-- ----------------------------
INSERT INTO `require_pattern_detail` VALUES (35, 1619);
INSERT INTO `require_pattern_detail` VALUES (37, 1624);
INSERT INTO `require_pattern_detail` VALUES (39, 1630);
INSERT INTO `require_pattern_detail` VALUES (43, 1641);
INSERT INTO `require_pattern_detail` VALUES (45, 1645);
INSERT INTO `require_pattern_detail` VALUES (47, 1647);
INSERT INTO `require_pattern_detail` VALUES (49, 1651);
INSERT INTO `require_pattern_detail` VALUES (50, 1654);
INSERT INTO `require_pattern_detail` VALUES (34, 1690);
INSERT INTO `require_pattern_detail` VALUES (36, 1691);
INSERT INTO `require_pattern_detail` VALUES (38, 1695);
INSERT INTO `require_pattern_detail` VALUES (44, 1700);
INSERT INTO `require_pattern_detail` VALUES (48, 1757);
INSERT INTO `require_pattern_detail` VALUES (46, 1760);
INSERT INTO `require_pattern_detail` VALUES (51, 1867);
INSERT INTO `require_pattern_detail` VALUES (52, 1871);

-- ----------------------------
-- Table structure for user_require
-- ----------------------------
DROP TABLE IF EXISTS `user_require`;
CREATE TABLE `user_require`  (
  `user_id` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `require_id` int(11) NOT NULL AUTO_INCREMENT,
  `timestamp` datetime(0) NULL DEFAULT NULL,
  `state` int(255) NULL DEFAULT NULL,
  `service_scheme_url` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `match_result` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `node_id` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  PRIMARY KEY (`require_id`, `node_id`) USING BTREE,
  INDEX `goal_id`(`require_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 197 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_require
-- ----------------------------
INSERT INTO `user_require` VALUES ('test_require1', 192, '2020-03-26 14:40:59', 1, 'http://10.147.18.115:8080/flowable-explorer/modeler.html?modelId=1585369149.442765a', '{\"contexts\":{},\"extra\":[],\"restricts\":[{\"goalId\":1792,\"restrictedGoalIds\":[1792,1793],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":1792,\"key\":\"护理天数\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"3天\",\"valueType\":\"enum\"},{\"goalId\":1792,\"key\":\"花费\",\"maxValue\":2000.0,\"minValue\":0.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}]}],\"success\":[{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"社区照料\",\"goalId\":1791,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1790,\"requireId\":192,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"goal\":{\"content\":\"社区服务机构服务\",\"goalId\":1790,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1789,\"requireId\":192,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"社区照料\",\"goalId\":1642,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1641,\"requireId\":-1,\"restricts\":[],\"rpId\":43},\"id\":1642}],\"goal\":{\"content\":\"社区服务机构服务\",\"goalId\":1641,\"hasMatched\":false,\"optTargets\":[],\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":43},\"id\":1641}],\"goalNum\":2,\"info\":{\"description\":\"在社区中为老人提供照料服务\",\"domain\":\"养老\",\"frequency\":4,\"fresh\":1585231567000,\"md5\":\"-795588123\",\"name\":\"社区老人照料服务\",\"rpId\":43,\"support\":0,\"timestamp\":1585231567000}}},{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"术后陪护服务\",\"goalId\":1793,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1792,\"requireId\":192,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"goal\":{\"content\":\"护工服务\",\"goalId\":1792,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1789,\"requireId\":192,\"restricts\":[{\"goalId\":1792,\"key\":\"护理天数\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"3天\",\"valueType\":\"enum\"},{\"goalId\":1792,\"key\":\"花费\",\"maxValue\":2000.0,\"minValue\":0.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"术后陪护服务\",\"goalId\":1701,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1700,\"requireId\":-1,\"restricts\":[],\"rpId\":44},\"id\":1701}],\"goal\":{\"content\":\"护工服务\",\"goalId\":1700,\"hasMatched\":false,\"optTargets\":[],\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":1700,\"key\":\"护理天数\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"3天\",\"valueType\":\"enum\"},{\"goalId\":1700,\"key\":\"花费\",\"maxValue\":1800.0,\"minValue\":0.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":44},\"id\":1700}],\"goalNum\":2,\"info\":{\"description\":\"为行动不便老人提供护工服务\",\"domain\":\"养老\",\"frequency\":4,\"fresh\":1585231619000,\"md5\":\"-2613834493\",\"name\":\"老人护理服务\",\"rpId\":44,\"support\":0,\"timestamp\":1585231619000}}},{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"老人健康档案\",\"goalId\":1794,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1789,\"requireId\":192,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[],\"goal\":{\"content\":\"老人健康档案\",\"goalId\":1619,\"hasMatched\":false,\"optTargets\":[],\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":35},\"id\":1619}],\"goalNum\":1,\"info\":{\"description\":\"为老人提供健康档案管理服务\",\"domain\":\"养老\",\"frequency\":12,\"fresh\":1585230631000,\"md5\":\"1131853088\",\"name\":\"健康档案服务\",\"rpId\":35,\"support\":0,\"timestamp\":1585230631000}}},{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"护理档案服务\",\"goalId\":1795,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1789,\"requireId\":192,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[],\"goal\":{\"content\":\"护理档案服务\",\"goalId\":1645,\"hasMatched\":false,\"optTargets\":[],\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":45},\"id\":1645}],\"goalNum\":1,\"info\":{\"description\":\"为陪护的老人提供护理档案\",\"domain\":\"养老\",\"frequency\":4,\"fresh\":1585231686000,\"md5\":\"-226123147\",\"name\":\"护理档案管理\",\"rpId\":45,\"support\":0,\"timestamp\":1585231686000}}}],\"targetTree\":{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"社区照料\",\"goalId\":1791,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1790,\"requireId\":192,\"restricts\":[],\"rpId\":-1},\"id\":1791}],\"goal\":{\"content\":\"社区服务机构服务\",\"goalId\":1790,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1789,\"requireId\":192,\"restricts\":[],\"rpId\":-1},\"id\":1790},{\"children\":[{\"children\":[],\"goal\":{\"content\":\"术后陪护服务\",\"goalId\":1793,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1792,\"requireId\":192,\"restricts\":[],\"rpId\":-1},\"id\":1793}],\"goal\":{\"content\":\"护工服务\",\"goalId\":1792,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1789,\"requireId\":192,\"restricts\":[{\"goalId\":1792,\"key\":\"护理天数\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"3天\",\"valueType\":\"enum\"},{\"goalId\":1792,\"key\":\"花费\",\"maxValue\":2000.0,\"minValue\":0.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":-1},\"id\":1792},{\"children\":[],\"goal\":{\"content\":\"老人健康档案\",\"goalId\":1794,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1789,\"requireId\":192,\"restricts\":[],\"rpId\":-1},\"id\":1794},{\"children\":[],\"goal\":{\"content\":\"护理档案服务\",\"goalId\":1795,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1789,\"requireId\":192,\"restricts\":[],\"rpId\":-1},\"id\":1795}],\"goal\":{\"content\":\"社区专业护理老人护理服务\",\"goalId\":1789,\"hasMatched\":false,\"optTargets\":[{\"goalId\":1789,\"name\":\"好评率\",\"weight\":1.0},{\"goalId\":1789,\"name\":\"花费\",\"weight\":2.0}],\"parentId\":-1,\"requireId\":192,\"restricts\":[],\"rpId\":-1},\"id\":1789}}', '12345678');
INSERT INTO `user_require` VALUES ('test_require1', 193, '2020-03-26 14:53:30', 0, 'http://10.147.18.115:8080/flowable-explorer/modeler.html?modelId=1585369198.001924a', '{\"contexts\":{},\"extra\":[],\"restricts\":[{\"goalId\":1830,\"restrictedGoalIds\":[1830],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":1830,\"key\":\"医院\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"XXXX医院\",\"valueType\":\"enum\"}]},{\"goalId\":1834,\"restrictedGoalIds\":[1834],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":1834,\"key\":\"科室\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"内科\",\"valueType\":\"enum\"}]}],\"success\":[{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"助医服务\",\"goalId\":1830,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1829,\"requireId\":193,\"restricts\":[{\"goalId\":1830,\"key\":\"医院\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"XXXX医院\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[],\"goal\":{\"content\":\"助医服务\",\"goalId\":1760,\"hasMatched\":false,\"optTargets\":[],\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":1760,\"key\":\"医院\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"XXXX医院\",\"valueType\":\"enum\"}],\"rpId\":46},\"id\":1760}],\"goalNum\":1,\"info\":{\"description\":\"帮助行动不便生病老年人就医\",\"domain\":\"养老\",\"frequency\":3,\"fresh\":1585231835000,\"md5\":\"-996651751\",\"name\":\"老年人助医服务\",\"rpId\":46,\"support\":0,\"timestamp\":1585231835000}}},{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"志愿者服务\",\"goalId\":1831,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1829,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[],\"goal\":{\"content\":\"志愿者服务\",\"goalId\":1647,\"hasMatched\":false,\"optTargets\":[],\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":47},\"id\":1647}],\"goalNum\":1,\"info\":{\"description\":\"在社区中为了丰富老人的业余生活，提供的志愿者服务\",\"domain\":\"养老\",\"frequency\":3,\"fresh\":1585231948000,\"md5\":\"560150431\",\"name\":\"社区志愿者服务\",\"rpId\":47,\"support\":0,\"timestamp\":1585231948000}}},{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"预约挂号\",\"goalId\":1833,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1832,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":0},{\"children\":[],\"goal\":{\"content\":\"诊室排队\",\"goalId\":1834,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1832,\"requireId\":193,\"restricts\":[{\"goalId\":1834,\"key\":\"科室\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"内科\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":0}],\"goal\":{\"content\":\"就诊服务\",\"goalId\":1832,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1829,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"预约挂号\",\"goalId\":1758,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1757,\"requireId\":-1,\"restricts\":[],\"rpId\":48},\"id\":1758},{\"children\":[],\"goal\":{\"content\":\"诊室排队\",\"goalId\":1759,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1757,\"requireId\":-1,\"restricts\":[{\"goalId\":1759,\"key\":\"科室\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"内科\",\"valueType\":\"enum\"}],\"rpId\":48},\"id\":1759}],\"goal\":{\"content\":\"就诊服务\",\"goalId\":1757,\"hasMatched\":false,\"optTargets\":[],\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":48},\"id\":1757}],\"goalNum\":3,\"info\":{\"description\":\"为老年人提供就就诊帮助\",\"domain\":\"养老\",\"frequency\":3,\"fresh\":1585232078000,\"md5\":\"-2217113113\",\"name\":\"老年人就诊服务\",\"rpId\":48,\"support\":0,\"timestamp\":1585232078000}}},{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"医生咨询\",\"goalId\":1836,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1835,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":0},{\"children\":[],\"goal\":{\"content\":\"远程影像\",\"goalId\":1837,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1835,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"goal\":{\"content\":\"远程会诊\",\"goalId\":1835,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1829,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"医生咨询\",\"goalId\":1652,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1651,\"requireId\":-1,\"restricts\":[],\"rpId\":49},\"id\":1652},{\"children\":[],\"goal\":{\"content\":\"远程影像\",\"goalId\":1653,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1651,\"requireId\":-1,\"restricts\":[],\"rpId\":49},\"id\":1653}],\"goal\":{\"content\":\"远程会诊\",\"goalId\":1651,\"hasMatched\":false,\"optTargets\":[],\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":49},\"id\":1651}],\"goalNum\":3,\"info\":{\"description\":\"为行动不便的老人提供远程会诊服务\",\"domain\":\"养老\",\"frequency\":3,\"fresh\":1585232162000,\"md5\":\"327383560\",\"name\":\"远程会诊\",\"rpId\":49,\"support\":0,\"timestamp\":1585232162000}}},{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"老人健康档案\",\"goalId\":1838,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1829,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[],\"goal\":{\"content\":\"老人健康档案\",\"goalId\":1619,\"hasMatched\":false,\"optTargets\":[],\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":35},\"id\":1619}],\"goalNum\":1,\"info\":{\"description\":\"为老人提供健康档案管理服务\",\"domain\":\"养老\",\"frequency\":12,\"fresh\":1585230631000,\"md5\":\"1131853088\",\"name\":\"健康档案服务\",\"rpId\":35,\"support\":0,\"timestamp\":1585230631000}}},{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"康复服务\",\"goalId\":1839,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1829,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[],\"goal\":{\"content\":\"康复服务\",\"goalId\":1654,\"hasMatched\":false,\"optTargets\":[],\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":50},\"id\":1654}],\"goalNum\":1,\"info\":{\"description\":\"帮助病后/术后老人康复，调理身体\",\"domain\":\"养老\",\"frequency\":3,\"fresh\":1585232250000,\"md5\":\"1622930566\",\"name\":\"老年人康复服务\",\"rpId\":50,\"support\":0,\"timestamp\":1585232250000}}}],\"targetTree\":{\"children\":[{\"children\":[],\"goal\":{\"content\":\"助医服务\",\"goalId\":1830,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1829,\"requireId\":193,\"restricts\":[{\"goalId\":1830,\"key\":\"医院\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"XXXX医院\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":1830},{\"children\":[],\"goal\":{\"content\":\"志愿者服务\",\"goalId\":1831,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1829,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":1831},{\"children\":[{\"children\":[],\"goal\":{\"content\":\"预约挂号\",\"goalId\":1833,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1832,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":1833},{\"children\":[],\"goal\":{\"content\":\"诊室排队\",\"goalId\":1834,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1832,\"requireId\":193,\"restricts\":[{\"goalId\":1834,\"key\":\"科室\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"内科\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":1834}],\"goal\":{\"content\":\"就诊服务\",\"goalId\":1832,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1829,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":1832},{\"children\":[{\"children\":[],\"goal\":{\"content\":\"医生咨询\",\"goalId\":1836,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1835,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":1836},{\"children\":[],\"goal\":{\"content\":\"远程影像\",\"goalId\":1837,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1835,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":1837}],\"goal\":{\"content\":\"远程会诊\",\"goalId\":1835,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1829,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":1835},{\"children\":[],\"goal\":{\"content\":\"老人健康档案\",\"goalId\":1838,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1829,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":1838},{\"children\":[],\"goal\":{\"content\":\"康复服务\",\"goalId\":1839,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1829,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":1839}],\"goal\":{\"content\":\"老人助医\",\"goalId\":1829,\"hasMatched\":false,\"optTargets\":[{\"goalId\":1829,\"name\":\"最长响应时间\",\"weight\":1.0}],\"parentId\":-1,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":1829}}', '12345678');

-- ----------------------------
-- View structure for require
-- ----------------------------
DROP VIEW IF EXISTS `require`;
CREATE ALGORITHM = UNDEFINED DEFINER = `root`@`%` SQL SECURITY DEFINER VIEW `require` AS select `goal`.`goal_id` AS `require_id` from `goal` where (`goal`.`parent_id` = 0);

SET FOREIGN_KEY_CHECKS = 1;
