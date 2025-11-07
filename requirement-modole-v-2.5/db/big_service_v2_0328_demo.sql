/*
 Navicat Premium Data Transfer

 Source Server         : mysql57
 Source Server Type    : MySQL
 Source Server Version : 50727
 Source Host           : localhost:3306
 Source Schema         : big_service_v2

 Target Server Type    : MySQL
 Target Server Version : 50727
 File Encoding         : 65001

 Date: 27/03/2020 13:21:32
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
  PRIMARY KEY (`goal_id`) USING BTREE,
  INDEX `parent_id`(`parent_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1761 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of goal
-- ----------------------------
INSERT INTO `goal` VALUES (1619, '老人健康档案', -1, -1, 35);
INSERT INTO `goal` VALUES (1624, '居民健康一卡通', -1, -1, 37);
INSERT INTO `goal` VALUES (1630, '健康商城', -1, -1, 39);
INSERT INTO `goal` VALUES (1641, '社区服务机构服务', -1, -1, 43);
INSERT INTO `goal` VALUES (1642, '社区照料', 1641, -1, 43);
INSERT INTO `goal` VALUES (1645, '护理档案服务', -1, -1, 45);
INSERT INTO `goal` VALUES (1647, '志愿者服务', -1, -1, 47);
INSERT INTO `goal` VALUES (1651, '远程会诊', -1, -1, 49);
INSERT INTO `goal` VALUES (1652, '医生咨询', 1651, -1, 49);
INSERT INTO `goal` VALUES (1653, '远程影像', 1651, -1, 49);
INSERT INTO `goal` VALUES (1654, '康复服务', -1, -1, 50);
INSERT INTO `goal` VALUES (1683, '社区专业护理老人护理服务', -1, 192, -1);
INSERT INTO `goal` VALUES (1684, '社区服务机构服务', 1683, 192, -1);
INSERT INTO `goal` VALUES (1685, '社区照料', 1684, 192, -1);
INSERT INTO `goal` VALUES (1686, '护工服务', 1683, 192, -1);
INSERT INTO `goal` VALUES (1687, '术后陪护服务', 1686, 192, -1);
INSERT INTO `goal` VALUES (1688, '老人健康档案', 1683, 192, -1);
INSERT INTO `goal` VALUES (1689, '护理档案服务', 1683, 192, -1);
INSERT INTO `goal` VALUES (1690, '保姆服务', -1, -1, 34);
INSERT INTO `goal` VALUES (1691, '家庭医生', -1, -1, 36);
INSERT INTO `goal` VALUES (1692, '医生交流', 1691, -1, 36);
INSERT INTO `goal` VALUES (1693, '健康管理', 1691, -1, 36);
INSERT INTO `goal` VALUES (1694, '随访服务', 1691, -1, 36);
INSERT INTO `goal` VALUES (1695, '慢病管理', -1, -1, 38);
INSERT INTO `goal` VALUES (1696, '慢病筛查', 1695, -1, 38);
INSERT INTO `goal` VALUES (1697, '医生咨询', 1695, -1, 38);
INSERT INTO `goal` VALUES (1698, '健康随访', 1695, -1, 38);
INSERT INTO `goal` VALUES (1699, '远程监控', 1695, -1, 38);
INSERT INTO `goal` VALUES (1700, '护工服务', -1, -1, 44);
INSERT INTO `goal` VALUES (1701, '术后陪护服务', 1700, -1, 44);
INSERT INTO `goal` VALUES (1720, '居家自理老人的日常生活', -1, 190, -1);
INSERT INTO `goal` VALUES (1721, '保姆服务', 1720, 190, -1);
INSERT INTO `goal` VALUES (1722, '老人健康档案', 1720, 190, -1);
INSERT INTO `goal` VALUES (1723, '家庭医生', 1720, 190, -1);
INSERT INTO `goal` VALUES (1724, '医生交流', 1723, 190, -1);
INSERT INTO `goal` VALUES (1725, '健康管理', 1723, 190, -1);
INSERT INTO `goal` VALUES (1726, '随访服务', 1723, 190, -1);
INSERT INTO `goal` VALUES (1727, '居民健康一卡通', 1720, 190, -1);
INSERT INTO `goal` VALUES (1728, '慢病管理', 1720, 190, -1);
INSERT INTO `goal` VALUES (1729, '慢病筛查', 1728, 190, -1);
INSERT INTO `goal` VALUES (1730, '医生咨询', 1728, 190, -1);
INSERT INTO `goal` VALUES (1731, '健康随访', 1728, 190, -1);
INSERT INTO `goal` VALUES (1732, '远程监控', 1728, 190, -1);
INSERT INTO `goal` VALUES (1733, '健康商城', 1720, 190, -1);
INSERT INTO `goal` VALUES (1746, '社区专业护理老人助医', -1, 193, -1);
INSERT INTO `goal` VALUES (1747, '助医服务', 1746, 193, -1);
INSERT INTO `goal` VALUES (1748, '志愿者服务', 1746, 193, -1);
INSERT INTO `goal` VALUES (1749, '就诊服务', 1746, 193, -1);
INSERT INTO `goal` VALUES (1750, '预约挂号', 1749, 193, -1);
INSERT INTO `goal` VALUES (1751, '诊室排队', 1749, 193, -1);
INSERT INTO `goal` VALUES (1752, '远程会诊', 1746, 193, -1);
INSERT INTO `goal` VALUES (1753, '医生咨询', 1752, 193, -1);
INSERT INTO `goal` VALUES (1754, '远程影像', 1752, 193, -1);
INSERT INTO `goal` VALUES (1755, '老人健康档案', 1746, 193, -1);
INSERT INTO `goal` VALUES (1756, '康复服务', 1746, 193, -1);
INSERT INTO `goal` VALUES (1757, '就诊服务', -1, -1, 48);
INSERT INTO `goal` VALUES (1758, '预约挂号', 1757, -1, 48);
INSERT INTO `goal` VALUES (1759, '诊室排队', 1757, -1, 48);
INSERT INTO `goal` VALUES (1760, '助医服务', -1, -1, 46);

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
  `string_value` mediumtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  PRIMARY KEY (`goal_id`, `key`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of goal_constraint
-- ----------------------------
INSERT INTO `goal_constraint` VALUES (1686, '护理天数', 'enum', 0, 9999, '0', '3天');
INSERT INTO `goal_constraint` VALUES (1686, '花费', 'region', 0, 2000, '元', '');
INSERT INTO `goal_constraint` VALUES (1690, '花费', 'region', 0, 4000, '元', '');
INSERT INTO `goal_constraint` VALUES (1691, '花费', 'region', 0, 2800, '元', '');
INSERT INTO `goal_constraint` VALUES (1691, '距离', 'region', 0, 18, '公里', '');
INSERT INTO `goal_constraint` VALUES (1695, '疾病类别', 'enum', 0, 9999, '0', '心脑血管疾病');
INSERT INTO `goal_constraint` VALUES (1700, '护理天数', 'enum', 0, 9999, '0', '3天');
INSERT INTO `goal_constraint` VALUES (1700, '花费', 'region', 0, 1800, '元', '');
INSERT INTO `goal_constraint` VALUES (1721, '花费', 'region', 0, 5000, '元', '');
INSERT INTO `goal_constraint` VALUES (1723, '花费', 'region', 0, 3000, '元', '');
INSERT INTO `goal_constraint` VALUES (1723, '距离', 'region', 0, 20, '公里', '');
INSERT INTO `goal_constraint` VALUES (1728, '疾病类别', 'enum', 0, 9999, '0', '心脑血管疾病');
INSERT INTO `goal_constraint` VALUES (1736, '医院', 'enum', 0, 9999, '0', 'XXXX医院');
INSERT INTO `goal_constraint` VALUES (1740, '科室', 'enum', 0, 9999, '0', '内科');
INSERT INTO `goal_constraint` VALUES (1747, '医院', 'enum', 0, 9999, '0', 'XXXX医院');
INSERT INTO `goal_constraint` VALUES (1751, '科室', 'enum', 0, 9999, '0', '内科');
INSERT INTO `goal_constraint` VALUES (1759, '科室', 'enum', 0, 9999, '0', '内科');
INSERT INTO `goal_constraint` VALUES (1760, '医院', 'enum', 0, 9999, '0', 'XXXX医院');

-- ----------------------------
-- Table structure for opt_target
-- ----------------------------
DROP TABLE IF EXISTS `opt_target`;
CREATE TABLE `opt_target`  (
  `goal_id` int(11) NOT NULL,
  `name` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `weight` float NOT NULL
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for require_contexts
-- ----------------------------
DROP TABLE IF EXISTS `require_contexts`;
CREATE TABLE `require_contexts`  (
  `require_id` int(11) NOT NULL,
  `key` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `value` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL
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
) ENGINE = InnoDB AUTO_INCREMENT = 51 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of require_pattern
-- ----------------------------
INSERT INTO `require_pattern` VALUES (34, '老人家居服务保姆', '0', '为老人提供保姆服务', '养老', '2020-03-26 21:49:32', 0, '2020-03-26 21:49:32', '-49444734');
INSERT INTO `require_pattern` VALUES (35, '健康档案服务', '0', '为老人提供健康档案管理服务', '养老', '2020-03-26 21:50:31', 0, '2020-03-26 21:50:31', '1131853088');
INSERT INTO `require_pattern` VALUES (36, '家庭医生服务', '0', '为居家老人提供家庭医生', '养老', '2020-03-26 21:51:37', 0, '2020-03-26 21:51:37', '-1580318214');
INSERT INTO `require_pattern` VALUES (37, '一卡通服务', '0', '市民一卡通服务', '养老', '2020-03-26 21:52:05', 0, '2020-03-26 21:52:05', '463031765');
INSERT INTO `require_pattern` VALUES (38, '老人慢病管理服务', '0', '监控老人健康情况，管理老人慢病病情', '养老', '2020-03-26 21:54:47', 0, '2020-03-26 21:54:47', '-4390915768');
INSERT INTO `require_pattern` VALUES (39, '健康养老物品商城', '0', '为老年人提供购买健康养老物品的平台', '养老', '2020-03-26 21:56:00', 0, '2020-03-26 21:56:00', '-1723832906');
INSERT INTO `require_pattern` VALUES (43, '社区老人照料服务', '0', '在社区中为老人提供照料服务', '养老', '2020-03-26 22:06:07', 0, '2020-03-26 22:06:07', '-795588123');
INSERT INTO `require_pattern` VALUES (44, '老人护理服务', '0', '为行动不便老人提供护工服务', '养老', '2020-03-26 22:06:59', 0, '2020-03-26 22:06:59', '-2613834493');
INSERT INTO `require_pattern` VALUES (45, '护理档案管理', '0', '为陪护的老人提供护理档案', '养老', '2020-03-26 22:08:06', 0, '2020-03-26 22:08:06', '-226123147');
INSERT INTO `require_pattern` VALUES (46, '老年人助医服务', '0', '帮助行动不便生病老年人就医', '养老', '2020-03-26 22:10:35', 0, '2020-03-26 22:10:35', '-996651751');
INSERT INTO `require_pattern` VALUES (47, '社区志愿者服务', '0', '在社区中为了丰富老人的业余生活，提供的志愿者服务', '养老', '2020-03-26 22:12:28', 0, '2020-03-26 22:12:28', '560150431');
INSERT INTO `require_pattern` VALUES (48, '老年人就诊服务', '0', '为老年人提供就就诊帮助', '养老', '2020-03-26 22:14:38', 0, '2020-03-26 22:14:38', '-2217113113');
INSERT INTO `require_pattern` VALUES (49, '远程会诊', '0', '为行动不便的老人提供远程会诊服务', '养老', '2020-03-26 22:16:02', 0, '2020-03-26 22:16:02', '327383560');
INSERT INTO `require_pattern` VALUES (50, '老年人康复服务', '0', '帮助病后/术后老人康复，调理身体', '养老', '2020-03-26 22:17:30', 0, '2020-03-26 22:17:30', '1622930566');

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
) ENGINE = InnoDB AUTO_INCREMENT = 51 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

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
  PRIMARY KEY (`require_id`) USING BTREE,
  INDEX `goal_id`(`require_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 196 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_require
-- ----------------------------
INSERT INTO `user_require` VALUES ('test_require1', 190, '2020-03-26 13:20:21', 0, 'http://10.147.18.115:8080/flowable-explorer/modeler.html?modelId=1585280037.0269766a', '{\"contexts\":{},\"extra\":[],\"restricts\":[{\"goalId\":1721,\"restrictedGoalIds\":[1721],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":1721,\"key\":\"花费\",\"maxValue\":5000.0,\"minValue\":0.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}]},{\"goalId\":1723,\"restrictedGoalIds\":[1723,1724,1725,1726],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":1723,\"key\":\"花费\",\"maxValue\":3000.0,\"minValue\":0.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":1723,\"key\":\"距离\",\"maxValue\":20.0,\"minValue\":0.0,\"unit\":\"公里\",\"value\":\"\",\"valueType\":\"region\"}]},{\"goalId\":1728,\"restrictedGoalIds\":[1728,1729,1730,1731,1732],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":1728,\"key\":\"疾病类别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"心脑血管疾病\",\"valueType\":\"enum\"}]}],\"success\":[{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"保姆服务\",\"goalId\":1721,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1720,\"requireId\":190,\"restricts\":[{\"goalId\":1721,\"key\":\"花费\",\"maxValue\":5000.0,\"minValue\":0.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[],\"goal\":{\"content\":\"保姆服务\",\"goalId\":1690,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":1690,\"key\":\"花费\",\"maxValue\":4000.0,\"minValue\":0.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":34},\"id\":1690}],\"goalNum\":1,\"info\":{\"description\":\"为老人提供保姆服务\",\"domain\":\"养老\",\"frequency\":2,\"fresh\":1585230572000,\"md5\":\"-49444734\",\"name\":\"老人家居服务保姆\",\"rpId\":34,\"support\":0,\"timestamp\":1585230572000}}},{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"老人健康档案\",\"goalId\":1722,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1720,\"requireId\":190,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[],\"goal\":{\"content\":\"老人健康档案\",\"goalId\":1619,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":35},\"id\":1619}],\"goalNum\":1,\"info\":{\"description\":\"为老人提供健康档案管理服务\",\"domain\":\"养老\",\"frequency\":4,\"fresh\":1585230631000,\"md5\":\"1131853088\",\"name\":\"健康档案服务\",\"rpId\":35,\"support\":0,\"timestamp\":1585230631000}}},{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"医生交流\",\"goalId\":1724,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1723,\"requireId\":190,\"restricts\":[],\"rpId\":-1},\"id\":0},{\"children\":[],\"goal\":{\"content\":\"健康管理\",\"goalId\":1725,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1723,\"requireId\":190,\"restricts\":[],\"rpId\":-1},\"id\":0},{\"children\":[],\"goal\":{\"content\":\"随访服务\",\"goalId\":1726,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1723,\"requireId\":190,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"goal\":{\"content\":\"家庭医生\",\"goalId\":1723,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1720,\"requireId\":190,\"restricts\":[{\"goalId\":1723,\"key\":\"花费\",\"maxValue\":3000.0,\"minValue\":0.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":1723,\"key\":\"距离\",\"maxValue\":20.0,\"minValue\":0.0,\"unit\":\"公里\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"医生交流\",\"goalId\":1692,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1691,\"requireId\":-1,\"restricts\":[],\"rpId\":36},\"id\":1692},{\"children\":[],\"goal\":{\"content\":\"健康管理\",\"goalId\":1693,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1691,\"requireId\":-1,\"restricts\":[],\"rpId\":36},\"id\":1693},{\"children\":[],\"goal\":{\"content\":\"随访服务\",\"goalId\":1694,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1691,\"requireId\":-1,\"restricts\":[],\"rpId\":36},\"id\":1694}],\"goal\":{\"content\":\"家庭医生\",\"goalId\":1691,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":1691,\"key\":\"花费\",\"maxValue\":2800.0,\"minValue\":0.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":1691,\"key\":\"距离\",\"maxValue\":18.0,\"minValue\":0.0,\"unit\":\"公里\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":36},\"id\":1691}],\"goalNum\":4,\"info\":{\"description\":\"为居家老人提供家庭医生\",\"domain\":\"养老\",\"frequency\":2,\"fresh\":1585230697000,\"md5\":\"-1580318214\",\"name\":\"家庭医生服务\",\"rpId\":36,\"support\":0,\"timestamp\":1585230697000}}},{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"居民健康一卡通\",\"goalId\":1727,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1720,\"requireId\":190,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[],\"goal\":{\"content\":\"居民健康一卡通\",\"goalId\":1624,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":37},\"id\":1624}],\"goalNum\":1,\"info\":{\"description\":\"市民一卡通服务\",\"domain\":\"养老\",\"frequency\":2,\"fresh\":1585230725000,\"md5\":\"463031765\",\"name\":\"一卡通服务\",\"rpId\":37,\"support\":0,\"timestamp\":1585230725000}}},{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"慢病筛查\",\"goalId\":1729,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1728,\"requireId\":190,\"restricts\":[],\"rpId\":-1},\"id\":0},{\"children\":[],\"goal\":{\"content\":\"医生咨询\",\"goalId\":1730,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1728,\"requireId\":190,\"restricts\":[],\"rpId\":-1},\"id\":0},{\"children\":[],\"goal\":{\"content\":\"健康随访\",\"goalId\":1731,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1728,\"requireId\":190,\"restricts\":[],\"rpId\":-1},\"id\":0},{\"children\":[],\"goal\":{\"content\":\"远程监控\",\"goalId\":1732,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1728,\"requireId\":190,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"goal\":{\"content\":\"慢病管理\",\"goalId\":1728,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1720,\"requireId\":190,\"restricts\":[{\"goalId\":1728,\"key\":\"疾病类别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"心脑血管疾病\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"慢病筛查\",\"goalId\":1696,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1695,\"requireId\":-1,\"restricts\":[],\"rpId\":38},\"id\":1696},{\"children\":[],\"goal\":{\"content\":\"医生咨询\",\"goalId\":1697,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1695,\"requireId\":-1,\"restricts\":[],\"rpId\":38},\"id\":1697},{\"children\":[],\"goal\":{\"content\":\"健康随访\",\"goalId\":1698,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1695,\"requireId\":-1,\"restricts\":[],\"rpId\":38},\"id\":1698},{\"children\":[],\"goal\":{\"content\":\"远程监控\",\"goalId\":1699,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1695,\"requireId\":-1,\"restricts\":[],\"rpId\":38},\"id\":1699}],\"goal\":{\"content\":\"慢病管理\",\"goalId\":1695,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":1695,\"key\":\"疾病类别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"心脑血管疾病\",\"valueType\":\"enum\"}],\"rpId\":38},\"id\":1695}],\"goalNum\":5,\"info\":{\"description\":\"监控老人健康情况，管理老人慢病病情\",\"domain\":\"养老\",\"frequency\":2,\"fresh\":1585230887000,\"md5\":\"-4390915768\",\"name\":\"老人慢病管理服务\",\"rpId\":38,\"support\":0,\"timestamp\":1585230887000}}},{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"健康商城\",\"goalId\":1733,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1720,\"requireId\":190,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[],\"goal\":{\"content\":\"健康商城\",\"goalId\":1630,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":39},\"id\":1630}],\"goalNum\":1,\"info\":{\"description\":\"为老年人提供购买健康养老物品的平台\",\"domain\":\"养老\",\"frequency\":2,\"fresh\":1585230960000,\"md5\":\"-1723832906\",\"name\":\"健康养老物品商城\",\"rpId\":39,\"support\":0,\"timestamp\":1585230960000}}}],\"targetTree\":{\"children\":[{\"children\":[],\"goal\":{\"content\":\"保姆服务\",\"goalId\":1721,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1720,\"requireId\":190,\"restricts\":[{\"goalId\":1721,\"key\":\"花费\",\"maxValue\":5000.0,\"minValue\":0.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":-1},\"id\":1721},{\"children\":[],\"goal\":{\"content\":\"老人健康档案\",\"goalId\":1722,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1720,\"requireId\":190,\"restricts\":[],\"rpId\":-1},\"id\":1722},{\"children\":[{\"children\":[],\"goal\":{\"content\":\"医生交流\",\"goalId\":1724,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1723,\"requireId\":190,\"restricts\":[],\"rpId\":-1},\"id\":1724},{\"children\":[],\"goal\":{\"content\":\"健康管理\",\"goalId\":1725,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1723,\"requireId\":190,\"restricts\":[],\"rpId\":-1},\"id\":1725},{\"children\":[],\"goal\":{\"content\":\"随访服务\",\"goalId\":1726,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1723,\"requireId\":190,\"restricts\":[],\"rpId\":-1},\"id\":1726}],\"goal\":{\"content\":\"家庭医生\",\"goalId\":1723,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1720,\"requireId\":190,\"restricts\":[{\"goalId\":1723,\"key\":\"花费\",\"maxValue\":3000.0,\"minValue\":0.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":1723,\"key\":\"距离\",\"maxValue\":20.0,\"minValue\":0.0,\"unit\":\"公里\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":-1},\"id\":1723},{\"children\":[],\"goal\":{\"content\":\"居民健康一卡通\",\"goalId\":1727,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1720,\"requireId\":190,\"restricts\":[],\"rpId\":-1},\"id\":1727},{\"children\":[{\"children\":[],\"goal\":{\"content\":\"慢病筛查\",\"goalId\":1729,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1728,\"requireId\":190,\"restricts\":[],\"rpId\":-1},\"id\":1729},{\"children\":[],\"goal\":{\"content\":\"医生咨询\",\"goalId\":1730,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1728,\"requireId\":190,\"restricts\":[],\"rpId\":-1},\"id\":1730},{\"children\":[],\"goal\":{\"content\":\"健康随访\",\"goalId\":1731,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1728,\"requireId\":190,\"restricts\":[],\"rpId\":-1},\"id\":1731},{\"children\":[],\"goal\":{\"content\":\"远程监控\",\"goalId\":1732,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1728,\"requireId\":190,\"restricts\":[],\"rpId\":-1},\"id\":1732}],\"goal\":{\"content\":\"慢病管理\",\"goalId\":1728,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1720,\"requireId\":190,\"restricts\":[{\"goalId\":1728,\"key\":\"疾病类别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"心脑血管疾病\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":1728},{\"children\":[],\"goal\":{\"content\":\"健康商城\",\"goalId\":1733,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1720,\"requireId\":190,\"restricts\":[],\"rpId\":-1},\"id\":1733}],\"goal\":{\"content\":\"居家自理老人的日常生活\",\"goalId\":1720,\"hasMatched\":false,\"optTargets\":[],\"parentId\":-1,\"requireId\":190,\"restricts\":[],\"rpId\":-1},\"id\":1720}}');
INSERT INTO `user_require` VALUES ('test_require1', 192, '2020-03-26 14:40:59', 0, NULL, '{\"contexts\":{},\"extra\":[],\"restricts\":[{\"goalId\":1686,\"restrictedGoalIds\":[1686,1687],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":1686,\"key\":\"护理天数\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"3天\",\"valueType\":\"enum\"},{\"goalId\":1686,\"key\":\"花费\",\"maxValue\":2000.0,\"minValue\":0.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}]}],\"success\":[{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"社区照料\",\"goalId\":1685,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1684,\"requireId\":192,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"goal\":{\"content\":\"社区服务机构服务\",\"goalId\":1684,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1683,\"requireId\":192,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"社区照料\",\"goalId\":1642,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1641,\"requireId\":-1,\"restricts\":[],\"rpId\":43},\"id\":1642}],\"goal\":{\"content\":\"社区服务机构服务\",\"goalId\":1641,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":43},\"id\":1641}],\"goalNum\":2,\"info\":{\"description\":\"在社区中为老人提供照料服务\",\"domain\":\"养老\",\"frequency\":0,\"fresh\":1585231567000,\"md5\":\"-795588123\",\"name\":\"社区老人照料服务\",\"rpId\":43,\"support\":0,\"timestamp\":1585231567000}}},{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"术后陪护服务\",\"goalId\":1687,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1686,\"requireId\":192,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"goal\":{\"content\":\"护工服务\",\"goalId\":1686,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1683,\"requireId\":192,\"restricts\":[{\"goalId\":1686,\"key\":\"护理天数\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"3天\",\"valueType\":\"enum\"},{\"goalId\":1686,\"key\":\"花费\",\"maxValue\":2000.0,\"minValue\":0.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"术后陪护服务\",\"goalId\":1701,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1700,\"requireId\":-1,\"restricts\":[],\"rpId\":44},\"id\":1701}],\"goal\":{\"content\":\"护工服务\",\"goalId\":1700,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":1700,\"key\":\"护理天数\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"3天\",\"valueType\":\"enum\"},{\"goalId\":1700,\"key\":\"花费\",\"maxValue\":1800.0,\"minValue\":0.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":44},\"id\":1700}],\"goalNum\":2,\"info\":{\"description\":\"为行动不便老人提供护工服务\",\"domain\":\"养老\",\"frequency\":0,\"fresh\":1585231619000,\"md5\":\"-2613834493\",\"name\":\"老人护理服务\",\"rpId\":44,\"support\":0,\"timestamp\":1585231619000}}},{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"老人健康档案\",\"goalId\":1688,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1683,\"requireId\":192,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[],\"goal\":{\"content\":\"老人健康档案\",\"goalId\":1619,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":35},\"id\":1619}],\"goalNum\":1,\"info\":{\"description\":\"为老人提供健康档案管理服务\",\"domain\":\"养老\",\"frequency\":3,\"fresh\":1585230631000,\"md5\":\"1131853088\",\"name\":\"健康档案服务\",\"rpId\":35,\"support\":0,\"timestamp\":1585230631000}}},{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"护理档案服务\",\"goalId\":1689,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1683,\"requireId\":192,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[],\"goal\":{\"content\":\"护理档案服务\",\"goalId\":1645,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":45},\"id\":1645}],\"goalNum\":1,\"info\":{\"description\":\"为陪护的老人提供护理档案\",\"domain\":\"养老\",\"frequency\":0,\"fresh\":1585231686000,\"md5\":\"-226123147\",\"name\":\"护理档案管理\",\"rpId\":45,\"support\":0,\"timestamp\":1585231686000}}}],\"targetTree\":{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"社区照料\",\"goalId\":1685,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1684,\"requireId\":192,\"restricts\":[],\"rpId\":-1},\"id\":1685}],\"goal\":{\"content\":\"社区服务机构服务\",\"goalId\":1684,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1683,\"requireId\":192,\"restricts\":[],\"rpId\":-1},\"id\":1684},{\"children\":[{\"children\":[],\"goal\":{\"content\":\"术后陪护服务\",\"goalId\":1687,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1686,\"requireId\":192,\"restricts\":[],\"rpId\":-1},\"id\":1687}],\"goal\":{\"content\":\"护工服务\",\"goalId\":1686,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1683,\"requireId\":192,\"restricts\":[{\"goalId\":1686,\"key\":\"护理天数\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"3天\",\"valueType\":\"enum\"},{\"goalId\":1686,\"key\":\"花费\",\"maxValue\":2000.0,\"minValue\":0.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":-1},\"id\":1686},{\"children\":[],\"goal\":{\"content\":\"老人健康档案\",\"goalId\":1688,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1683,\"requireId\":192,\"restricts\":[],\"rpId\":-1},\"id\":1688},{\"children\":[],\"goal\":{\"content\":\"护理档案服务\",\"goalId\":1689,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1683,\"requireId\":192,\"restricts\":[],\"rpId\":-1},\"id\":1689}],\"goal\":{\"content\":\"社区专业护理老人护理服务\",\"goalId\":1683,\"hasMatched\":false,\"optTargets\":[],\"parentId\":-1,\"requireId\":192,\"restricts\":[],\"rpId\":-1},\"id\":1683}}');
INSERT INTO `user_require` VALUES ('test_require1', 193, '2020-03-26 14:53:30', 0, NULL, '{\"contexts\":{},\"extra\":[],\"restricts\":[{\"goalId\":1747,\"restrictedGoalIds\":[1747],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":1747,\"key\":\"医院\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"XXXX医院\",\"valueType\":\"enum\"}]},{\"goalId\":1751,\"restrictedGoalIds\":[1751],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":1751,\"key\":\"科室\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"内科\",\"valueType\":\"enum\"}]}],\"success\":[{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"助医服务\",\"goalId\":1747,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1746,\"requireId\":193,\"restricts\":[{\"goalId\":1747,\"key\":\"医院\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"XXXX医院\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[],\"goal\":{\"content\":\"助医服务\",\"goalId\":1760,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":1760,\"key\":\"医院\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"XXXX医院\",\"valueType\":\"enum\"}],\"rpId\":46},\"id\":1760}],\"goalNum\":1,\"info\":{\"description\":\"帮助行动不便生病老年人就医\",\"domain\":\"养老\",\"frequency\":0,\"fresh\":1585231835000,\"md5\":\"-996651751\",\"name\":\"老年人助医服务\",\"rpId\":46,\"support\":0,\"timestamp\":1585231835000}}},{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"志愿者服务\",\"goalId\":1748,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1746,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[],\"goal\":{\"content\":\"志愿者服务\",\"goalId\":1647,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":47},\"id\":1647}],\"goalNum\":1,\"info\":{\"description\":\"在社区中为了丰富老人的业余生活，提供的志愿者服务\",\"domain\":\"养老\",\"frequency\":0,\"fresh\":1585231948000,\"md5\":\"560150431\",\"name\":\"社区志愿者服务\",\"rpId\":47,\"support\":0,\"timestamp\":1585231948000}}},{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"预约挂号\",\"goalId\":1750,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1749,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":0},{\"children\":[],\"goal\":{\"content\":\"诊室排队\",\"goalId\":1751,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1749,\"requireId\":193,\"restricts\":[{\"goalId\":1751,\"key\":\"科室\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"内科\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":0}],\"goal\":{\"content\":\"就诊服务\",\"goalId\":1749,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1746,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"预约挂号\",\"goalId\":1758,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1757,\"requireId\":-1,\"restricts\":[],\"rpId\":48},\"id\":1758},{\"children\":[],\"goal\":{\"content\":\"诊室排队\",\"goalId\":1759,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1757,\"requireId\":-1,\"restricts\":[{\"goalId\":1759,\"key\":\"科室\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"内科\",\"valueType\":\"enum\"}],\"rpId\":48},\"id\":1759}],\"goal\":{\"content\":\"就诊服务\",\"goalId\":1757,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":48},\"id\":1757}],\"goalNum\":3,\"info\":{\"description\":\"为老年人提供就就诊帮助\",\"domain\":\"养老\",\"frequency\":0,\"fresh\":1585232078000,\"md5\":\"-2217113113\",\"name\":\"老年人就诊服务\",\"rpId\":48,\"support\":0,\"timestamp\":1585232078000}}},{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"医生咨询\",\"goalId\":1753,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1752,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":0},{\"children\":[],\"goal\":{\"content\":\"远程影像\",\"goalId\":1754,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1752,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"goal\":{\"content\":\"远程会诊\",\"goalId\":1752,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1746,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"医生咨询\",\"goalId\":1652,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1651,\"requireId\":-1,\"restricts\":[],\"rpId\":49},\"id\":1652},{\"children\":[],\"goal\":{\"content\":\"远程影像\",\"goalId\":1653,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1651,\"requireId\":-1,\"restricts\":[],\"rpId\":49},\"id\":1653}],\"goal\":{\"content\":\"远程会诊\",\"goalId\":1651,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":49},\"id\":1651}],\"goalNum\":3,\"info\":{\"description\":\"为行动不便的老人提供远程会诊服务\",\"domain\":\"养老\",\"frequency\":0,\"fresh\":1585232162000,\"md5\":\"327383560\",\"name\":\"远程会诊\",\"rpId\":49,\"support\":0,\"timestamp\":1585232162000}}},{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"老人健康档案\",\"goalId\":1755,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1746,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[],\"goal\":{\"content\":\"老人健康档案\",\"goalId\":1619,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":35},\"id\":1619}],\"goalNum\":1,\"info\":{\"description\":\"为老人提供健康档案管理服务\",\"domain\":\"养老\",\"frequency\":2,\"fresh\":1585230631000,\"md5\":\"1131853088\",\"name\":\"健康档案服务\",\"rpId\":35,\"support\":0,\"timestamp\":1585230631000}}},{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"康复服务\",\"goalId\":1756,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1746,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[],\"goal\":{\"content\":\"康复服务\",\"goalId\":1654,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":50},\"id\":1654}],\"goalNum\":1,\"info\":{\"description\":\"帮助病后/术后老人康复，调理身体\",\"domain\":\"养老\",\"frequency\":0,\"fresh\":1585232250000,\"md5\":\"1622930566\",\"name\":\"老年人康复服务\",\"rpId\":50,\"support\":0,\"timestamp\":1585232250000}}}],\"targetTree\":{\"children\":[{\"children\":[],\"goal\":{\"content\":\"助医服务\",\"goalId\":1747,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1746,\"requireId\":193,\"restricts\":[{\"goalId\":1747,\"key\":\"医院\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"XXXX医院\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":1747},{\"children\":[],\"goal\":{\"content\":\"志愿者服务\",\"goalId\":1748,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1746,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":1748},{\"children\":[{\"children\":[],\"goal\":{\"content\":\"预约挂号\",\"goalId\":1750,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1749,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":1750},{\"children\":[],\"goal\":{\"content\":\"诊室排队\",\"goalId\":1751,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1749,\"requireId\":193,\"restricts\":[{\"goalId\":1751,\"key\":\"科室\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"内科\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":1751}],\"goal\":{\"content\":\"就诊服务\",\"goalId\":1749,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1746,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":1749},{\"children\":[{\"children\":[],\"goal\":{\"content\":\"医生咨询\",\"goalId\":1753,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1752,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":1753},{\"children\":[],\"goal\":{\"content\":\"远程影像\",\"goalId\":1754,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1752,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":1754}],\"goal\":{\"content\":\"远程会诊\",\"goalId\":1752,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1746,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":1752},{\"children\":[],\"goal\":{\"content\":\"老人健康档案\",\"goalId\":1755,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1746,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":1755},{\"children\":[],\"goal\":{\"content\":\"康复服务\",\"goalId\":1756,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1746,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":1756}],\"goal\":{\"content\":\"社区专业护理老人助医\",\"goalId\":1746,\"hasMatched\":false,\"optTargets\":[],\"parentId\":-1,\"requireId\":193,\"restricts\":[],\"rpId\":-1},\"id\":1746}}');

-- ----------------------------
-- View structure for require
-- ----------------------------
DROP VIEW IF EXISTS `require`;
CREATE ALGORITHM = UNDEFINED DEFINER = `root`@`%` SQL SECURITY DEFINER VIEW `require` AS select `goal`.`goal_id` AS `require_id` from `goal` where (`goal`.`parent_id` = 0);

SET FOREIGN_KEY_CHECKS = 1;
