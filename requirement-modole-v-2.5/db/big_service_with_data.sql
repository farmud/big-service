/*
 Navicat Premium Data Transfer

 Source Server         : mysql57
 Source Server Type    : MySQL
 Source Server Version : 50727
 Source Host           : localhost:3306
 Source Schema         : big_service

 Target Server Type    : MySQL
 Target Server Version : 50727
 File Encoding         : 65001

 Date: 17/11/2019 23:08:08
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
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8 COLLATE = utf8_general_ci;

-- ----------------------------
-- Records of goal
-- ----------------------------
INSERT INTO `goal` VALUES (1, '老年人旅行', -1, 1, -1);
INSERT INTO `goal` VALUES (2, '出行方式', 1, 1, -1);
INSERT INTO `goal` VALUES (3, '目的地', 1, 1, -1);
INSERT INTO `goal` VALUES (4, '出行方式', -1, -1, 1);
INSERT INTO `goal` VALUES (5, '目的地', -1, -1, 2);
INSERT INTO `goal` VALUES (6, '通知家属', -1, -1, 3);
INSERT INTO `goal` VALUES (7, '急救', -1, -1, 4);
INSERT INTO `goal` VALUES (8, '康复', -1, -1, 5);
INSERT INTO `goal` VALUES (9, '治病', -1, 2, -1);
INSERT INTO `goal` VALUES (10, '急救', 9, 2, -1);
INSERT INTO `goal` VALUES (11, '康复', 9, 2, -1);
INSERT INTO `goal` VALUES (12, '维修', -1, -1, 6);
INSERT INTO `goal` VALUES (13, '维修', -1, 3, -1);
INSERT INTO `goal` VALUES (14, 'HEHE', -1, 4, -1);
INSERT INTO `goal` VALUES (15, 'HEIHEI', -1, 5, -1);
INSERT INTO `goal` VALUES (16, 'goal', -1, 6, -1);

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
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ;

-- ----------------------------
-- Records of goal_constraint
-- ----------------------------
INSERT INTO `goal_constraint` VALUES (2, '服务提供者', 'service-provider', 0, 9999, '0', '地铁');
INSERT INTO `goal_constraint` VALUES (3, '服务提供者', 'service-provider', 0, 9999, '0', '江边');
INSERT INTO `goal_constraint` VALUES (4, '服务提供者', 'service-provider', 0, 9999, '0', '地铁');
INSERT INTO `goal_constraint` VALUES (5, '服务提供者', 'service-provider', 0, 9999, '0', '江边');
INSERT INTO `goal_constraint` VALUES (11, 'after', 'after', 1, 9999, '10', '急救');

-- ----------------------------
-- Table structure for rc_goal
-- ----------------------------
DROP TABLE IF EXISTS `rc_goal`;
CREATE TABLE `rc_goal`  (
  `rc_id` int(11) NOT NULL,
  `goal_id` int(11) NOT NULL COMMENT '需求补全的额外部分',
  PRIMARY KEY (`rc_id`, `goal_id`) USING BTREE,
  INDEX `goal_id`(`goal_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ;

-- ----------------------------
-- Table structure for rc_rp
-- ----------------------------
DROP TABLE IF EXISTS `rc_rp`;
CREATE TABLE `rc_rp`  (
  `rc_id` int(11) NOT NULL,
  `rp_id` int(11) NOT NULL,
  PRIMARY KEY (`rc_id`, `rp_id`) USING BTREE,
  INDEX `rp_id`(`rp_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ;

-- ----------------------------
-- Table structure for require_completion
-- ----------------------------
DROP TABLE IF EXISTS `require_completion`;
CREATE TABLE `require_completion`  (
  `rc_id` int(11) NOT NULL COMMENT '需求补全',
  `require_id` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`rc_id`) USING BTREE,
  INDEX `require_id`(`require_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ;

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
  PRIMARY KEY (`rp_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8 COLLATE = utf8_general_ci ;

-- ----------------------------
-- Records of require_pattern
-- ----------------------------
INSERT INTO `require_pattern` VALUES (1, '老年人市内旅行出行方式', '0', '老年人市内出行方式', '健康养老', '2019-11-09 14:31:27');
INSERT INTO `require_pattern` VALUES (2, '老年人旅行目的地1', '0', '老年人旅行目的地', '健康养老', '2019-11-09 14:32:46');
INSERT INTO `require_pattern` VALUES (3, '老年人健康监控1', '0', '检测身体状况，小病', '健康养老', '2019-11-10 04:20:33');
INSERT INTO `require_pattern` VALUES (4, '老年人急救1', '0', '老年人急救', '健康养老', '2019-11-10 04:27:06');
INSERT INTO `require_pattern` VALUES (5, '老年人康复1', '0', '老年人康复', '健康养老', '2019-11-10 04:28:13');
INSERT INTO `require_pattern` VALUES (6, '老年人家电维修', '0', '修家电', '健康养老', '2019-11-10 05:20:31');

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
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8 COLLATE = utf8_general_ci ;

-- ----------------------------
-- Records of require_pattern_detail
-- ----------------------------
INSERT INTO `require_pattern_detail` VALUES (1, 4);
INSERT INTO `require_pattern_detail` VALUES (2, 5);
INSERT INTO `require_pattern_detail` VALUES (3, 6);
INSERT INTO `require_pattern_detail` VALUES (4, 7);
INSERT INTO `require_pattern_detail` VALUES (5, 8);
INSERT INTO `require_pattern_detail` VALUES (6, 12);

-- ----------------------------
-- Table structure for user_info
-- ----------------------------
DROP TABLE IF EXISTS `user_info`;
CREATE TABLE `user_info`  (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `tags` bigint(20) NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`user_id`) USING BTREE,
  UNIQUE INDEX `name`(`name`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci ;

-- ----------------------------
-- Records of user_info
-- ----------------------------
INSERT INTO `user_info` VALUES (1, 'test1', NULL, 'test1');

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
  PRIMARY KEY (`require_id`) USING BTREE,
  INDEX `goal_id`(`require_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8 COLLATE = utf8_general_ci ;

-- ----------------------------
-- Records of user_require
-- ----------------------------
INSERT INTO `user_require` VALUES ('test_require1', 1, '2019-11-09 14:29:15', 0, '');
INSERT INTO `user_require` VALUES ('test_require1', 2, '2019-11-10 04:30:34', 0, NULL);
INSERT INTO `user_require` VALUES ('test_require1', 3, '2019-11-10 05:21:11', 0, NULL);
INSERT INTO `user_require` VALUES ('test_require1', 4, '2019-11-10 17:07:22', 0, NULL);
INSERT INTO `user_require` VALUES ('test_require1', 5, '2019-11-10 17:08:06', 0, NULL);
INSERT INTO `user_require` VALUES ('test_require1', 6, '2019-11-17 12:00:09', 0, NULL);

-- ----------------------------
-- Table structure for user_tag
-- ----------------------------
DROP TABLE IF EXISTS `user_tag`;
CREATE TABLE `user_tag`  (
  `tag_id` int(11) NOT NULL,
  `tag_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`tag_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ;

-- ----------------------------
-- View structure for require
-- ----------------------------
DROP VIEW IF EXISTS `require`;
CREATE ALGORITHM = UNDEFINED DEFINER = `root`@`%` SQL SECURITY DEFINER VIEW `require` AS select `goal`.`goal_id` AS `require_id` from `goal` where (`goal`.`parent_id` = 0);

SET FOREIGN_KEY_CHECKS = 1;
