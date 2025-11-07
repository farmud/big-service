/*
 Navicat Premium Data Transfer

 Source Server         : mysql57
 Source Server Type    : MySQL
 Source Server Version : 50727
 Source Host           : localhost:3306
 Source Schema         : link_admin

 Target Server Type    : MySQL
 Target Server Version : 50727
 File Encoding         : 65001

 Date: 21/02/2020 20:09:38
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for t_video
-- ----------------------------
DROP TABLE IF EXISTS `t_video`;
CREATE TABLE `t_video`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `path` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `createtime` datetime(0) NULL DEFAULT NULL,
  `url` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_video
-- ----------------------------
INSERT INTO `t_video` VALUES (11, '2019-10-04_37aaadf19afbfbdc4e3053380cf071d5.mp4', '/opt/store/linkadmin/tiktok/2019-10-04_37aaadf19afbfbdc4e3053380cf071d5.mp4', '2019-10-04 17:33:06', NULL);
INSERT INTO `t_video` VALUES (15, '2019-10-21_2.mp4', '/opt/store/linkadmin/tiktok/2019-10-21_2.mp4', '2019-10-21 20:14:05', NULL);

-- ----------------------------
-- Table structure for t_web_datascope
-- ----------------------------
DROP TABLE IF EXISTS `t_web_datascope`;
CREATE TABLE `t_web_datascope`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `role_id` int(11) NULL DEFAULT NULL,
  `targetCategory` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `targetId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `targetName` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `targetUrl` varchar(150) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `permissionId` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for t_web_dept
-- ----------------------------
DROP TABLE IF EXISTS `t_web_dept`;
CREATE TABLE `t_web_dept`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `parent_id` int(11) NULL DEFAULT NULL,
  `levels` int(11) NULL DEFAULT NULL,
  `for_service` int(11) NULL DEFAULT NULL,
  `deleted` int(11) NULL DEFAULT NULL,
  `sorts` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 26 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_web_dept
-- ----------------------------
INSERT INTO `t_web_dept` VALUES (2, '上海集团', 0, 0, NULL, 0, 1);
INSERT INTO `t_web_dept` VALUES (4, '青浦分公司', 2, 1, NULL, 0, 12);
INSERT INTO `t_web_dept` VALUES (6, '人事部', 4, 2, NULL, 0, 11);
INSERT INTO `t_web_dept` VALUES (8, '信息中心', 4, 2, NULL, 0, 13);
INSERT INTO `t_web_dept` VALUES (9, '运维部', 4, 2, NULL, 0, 14);
INSERT INTO `t_web_dept` VALUES (10, '安全部', 4, 2, NULL, 0, 15);
INSERT INTO `t_web_dept` VALUES (11, 'IT与流程', 5, 2, NULL, 0, 21);
INSERT INTO `t_web_dept` VALUES (12, '快递系统研发部', 11, 2, NULL, 0, 12);
INSERT INTO `t_web_dept` VALUES (13, '渠道系统研发部', 11, 2, NULL, 0, 13);
INSERT INTO `t_web_dept` VALUES (14, '整车业务研发部', 11, 2, NULL, 0, 13);
INSERT INTO `t_web_dept` VALUES (15, '物流系统研发部', 11, 2, NULL, 0, 14);
INSERT INTO `t_web_dept` VALUES (16, '徐汇分公司', 2, 1, NULL, 0, 2);
INSERT INTO `t_web_dept` VALUES (17, '研发部', 16, NULL, NULL, 0, 21);
INSERT INTO `t_web_dept` VALUES (18, '快递系统研发部', 4, NULL, NULL, 0, 1);
INSERT INTO `t_web_dept` VALUES (20, '流程中心', 4, NULL, NULL, 0, NULL);
INSERT INTO `t_web_dept` VALUES (21, '渠道系统研发部', 22, NULL, NULL, 0, 1);
INSERT INTO `t_web_dept` VALUES (22, '西安分公司', 2, NULL, NULL, 0, NULL);
INSERT INTO `t_web_dept` VALUES (25, '程序员鼓励师', 16, NULL, NULL, 0, NULL);

-- ----------------------------
-- Table structure for t_web_dict
-- ----------------------------
DROP TABLE IF EXISTS `t_web_dict`;
CREATE TABLE `t_web_dict`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `data_type` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '0' COMMENT ' 父ID ',
  `data_key` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT ' 数据编码 ',
  `data_value` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT ' 数据名称/值 ',
  `sorts` int(11) UNSIGNED NULL DEFAULT 1 COMMENT ' 顺序 ',
  `description` varchar(400) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '数据描述',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_web_dict
-- ----------------------------
INSERT INTO `t_web_dict` VALUES (2, 'data_scope', '1', '自定义数据权限', 1, '12');
INSERT INTO `t_web_dict` VALUES (3, 'data_scope', '2', '全部数据权限', 2, '');
INSERT INTO `t_web_dict` VALUES (4, 'data_scope', '3', '本部门数据权限', 3, '');
INSERT INTO `t_web_dict` VALUES (5, 'data_scope', '4', '本部门及以下数据权限', 4, '');
INSERT INTO `t_web_dict` VALUES (6, 'data_scope', '5', '仅本人数据权限', 5, '');
INSERT INTO `t_web_dict` VALUES (9, 'sex', '1', '男', 1, '');
INSERT INTO `t_web_dict` VALUES (10, 'sex', '2', '女', 2, '');

-- ----------------------------
-- Table structure for t_web_logs
-- ----------------------------
DROP TABLE IF EXISTS `t_web_logs`;
CREATE TABLE `t_web_logs`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `loginuser` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `vsername` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `title` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `url` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `ip` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `createtime` datetime(0) NULL DEFAULT NULL,
  `duration` int(11) NULL DEFAULT NULL,
  `request_method` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `content_type` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `request_params` varchar(2000) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `response_result` varchar(2000) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `state` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1629 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_web_logs
-- ----------------------------
INSERT INTO `t_web_logs` VALUES (1518, NULL, NULL, '登录', 'http://localhost:8888/rest/user/login', '0:0:0:0:0:0:0:1', '2019-11-10 12:47:34', 2853, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":50000,\"msg\":\"无效的用户名或密码\"}', 0);
INSERT INTO `t_web_logs` VALUES (1519, NULL, NULL, '登录', 'http://localhost:8888/rest/user/login', '0:0:0:0:0:0:0:1', '2019-11-10 12:47:59', 7, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":50000,\"msg\":\"无效的用户名或密码\"}', 0);
INSERT INTO `t_web_logs` VALUES (1520, NULL, NULL, '登录', 'http://localhost:8888/rest/user/login', '0:0:0:0:0:0:0:1', '2019-11-10 12:48:06', 4, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":50000,\"msg\":\"无效的用户名或密码\"}', 0);
INSERT INTO `t_web_logs` VALUES (1521, NULL, NULL, '登录', 'http://localhost:8888/rest/user/login', '0:0:0:0:0:0:0:1', '2019-11-10 12:49:25', 2120, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":20000,\"result\":\"JjUMQqFQdoEP8ipgMzoK1w==\"}', 1);
INSERT INTO `t_web_logs` VALUES (1522, NULL, NULL, '退出', 'http://localhost:8888/rest/user/logout', '0:0:0:0:0:0:0:1', '2019-11-10 12:50:23', 3, 'GET', NULL, 'null', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1523, NULL, NULL, '登录', 'http://localhost:8888/rest/user/login', '0:0:0:0:0:0:0:1', '2019-11-10 12:50:37', 9, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":20000,\"result\":\"K40GwCp75WtNOfVdYMhK/g==\"}', 1);
INSERT INTO `t_web_logs` VALUES (1524, NULL, NULL, '退出', 'http://localhost:8888/rest/user/logout', '0:0:0:0:0:0:0:1', '2019-11-10 12:53:43', 2, 'GET', NULL, 'null', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1525, NULL, NULL, '登录', 'http://localhost:8888/rest/user/login', '0:0:0:0:0:0:0:1', '2019-11-10 12:53:46', 5, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":20000,\"result\":\"HIxBBqcnWb8TymOF7PA+RQ==\"}', 1);
INSERT INTO `t_web_logs` VALUES (1526, NULL, NULL, '登录', 'http://localhost:8888/rest/user/login', '0:0:0:0:0:0:0:1', '2019-11-10 12:55:06', 9, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":20000,\"result\":\"BFqIJ7wB11ZOQXf+ztMSew==\"}', 1);
INSERT INTO `t_web_logs` VALUES (1527, 'admin', '管理员', '修改角色', 'http://localhost:8888/rest/role/update', '0:0:0:0:0:0:0:1', '2019-11-10 13:33:44', 177, 'POST', 'application/json;charset=UTF-8', '{\"data_scope\":\"1\",\"description\":\"系统演示角色\",\"id\":2,\"limit\":0,\"name\":\"editor\",\"page\":0,\"permIds\":\"1,8,9,16,17,18,19,10,43,20,21,22,23,11,24,25,26,27\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1528, 'admin', '管理员', '修改角色', 'http://localhost:8888/rest/role/update', '0:0:0:0:0:0:0:1', '2019-11-10 14:37:55', 156, 'POST', 'application/json;charset=UTF-8', '{\"data_scope\":\"2\",\"description\":\"超级管理员\",\"id\":1,\"limit\":0,\"name\":\"admin\",\"page\":0,\"permIds\":\"32,33,34,35,1,100,8,9,16,17,18,19,10,43,20,21,22,23,11,24,25,26,27,4\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1529, 'admin', '管理员', '修改角色', 'http://localhost:8888/rest/role/update', '0:0:0:0:0:0:0:1', '2019-11-10 14:41:44', 114, 'POST', 'application/json;charset=UTF-8', '{\"data_scope\":\"2\",\"description\":\"超级管理员\",\"id\":1,\"limit\":0,\"name\":\"admin\",\"page\":0,\"permIds\":\"32,33,34,35,1,100,101,8,9,16,17,18,19,10,43,20,21,22,23,11,24,25,26,27,4\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1530, 'admin', '管理员', '修改角色', 'http://localhost:8888/rest/role/update', '0:0:0:0:0:0:0:1', '2019-11-10 14:57:38', 119, 'POST', 'application/json;charset=UTF-8', '{\"data_scope\":\"2\",\"description\":\"超级管理员\",\"id\":1,\"limit\":0,\"name\":\"admin\",\"page\":0,\"permIds\":\"150,151,152,32,33,34,35,1,100,101,8,9,16,17,18,19,10,43,20,21,22,23,11,24,25,26,27,4\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1531, 'admin', '管理员', '修改角色', 'http://localhost:8888/rest/role/update', '0:0:0:0:0:0:0:1', '2019-11-10 15:22:51', 117, 'POST', 'application/json;charset=UTF-8', '{\"data_scope\":\"2\",\"description\":\"超级管理员\",\"id\":1,\"limit\":0,\"name\":\"admin\",\"page\":0,\"permIds\":\"150,151,152,32,33,34,35,1,100,101,153,8,9,16,17,18,19,10,43,20,21,22,23,11,24,25,26,27,4\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1532, 'admin', '管理员', '修改角色', 'http://localhost:8888/rest/role/update', '0:0:0:0:0:0:0:1', '2019-11-10 15:29:46', 131, 'POST', 'application/json;charset=UTF-8', '{\"data_scope\":\"2\",\"description\":\"超级管理员\",\"id\":1,\"limit\":0,\"name\":\"admin\",\"page\":0,\"permIds\":\"150,151,152,32,33,34,35,1,100,101,153,154,155,8,9,16,17,18,19,10,43,20,21,22,23,11,24,25,26,27,4\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1533, NULL, NULL, '登录', 'http://localhost:8888/rest/user/login', '0:0:0:0:0:0:0:1', '2019-11-11 01:43:56', 4353, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":20000,\"result\":\"Q8RNHQeba3iHki/SIsbQUQ==\"}', 1);
INSERT INTO `t_web_logs` VALUES (1534, 'admin', '管理员', '添加用户', 'http://localhost:8888/rest/user/add', '0:0:0:0:0:0:0:1', '2019-11-11 03:49:47', 19, 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"email\":\"\",\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"1\",\"name\":\"test\",\"page\":0,\"password\":\"123456\",\"roleIds\":[2],\"state\":1,\"uid\":\"\",\"vserName\":\"w\"}', '{\"code\":50000,\"msg\":\"请分配部门\"}', 0);
INSERT INTO `t_web_logs` VALUES (1535, 'admin', '管理员', '添加用户', 'http://localhost:8888/rest/user/add', '0:0:0:0:0:0:0:1', '2019-11-11 03:54:39', 1314, 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"email\":\"\",\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"1\",\"name\":\"test\",\"page\":0,\"password\":\"123456\",\"roleIds\":[2],\"state\":1,\"uid\":\"\",\"vserName\":\"w\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1536, 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 03:55:58', 260, 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"123456\",\"roleIds\":[1],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1537, 'admin', '管理员', '新增角色', 'http://localhost:8888/rest/role/add', '0:0:0:0:0:0:0:1', '2019-11-11 03:59:59', 419, 'POST', 'application/json;charset=UTF-8', '{\"description\":\"终端需求用户\",\"id\":12,\"limit\":0,\"name\":\"require\",\"page\":0,\"permIds\":\"1,100,101,153,154,155\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1538, 'admin', '管理员', '删除角色', 'http://localhost:8888/rest/role/delete', '0:0:0:0:0:0:0:1', '2019-11-11 04:00:15', 111, 'GET', NULL, 'id=11', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1539, 'admin', '管理员', '修改角色', 'http://localhost:8888/rest/role/update', '0:0:0:0:0:0:0:1', '2019-11-11 04:03:41', 425, 'POST', 'application/json;charset=UTF-8', '{\"data_scope\":\"1\",\"description\":\"服务模式管理者\",\"id\":2,\"limit\":0,\"name\":\"pattern\",\"page\":0,\"permIds\":\"150,151,152,1,18\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1540, NULL, NULL, '退出', 'http://localhost:8888/rest/user/logout', '0:0:0:0:0:0:0:1', '2019-11-11 04:18:59', 4, 'GET', NULL, 'null', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1541, NULL, NULL, '登录', 'http://localhost:8888/rest/user/login', '0:0:0:0:0:0:0:1', '2019-11-11 04:19:06', 19, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":20000,\"result\":\"G3KTKSz3uPai9sP3yzbYDQ==\"}', 1);
INSERT INTO `t_web_logs` VALUES (1542, 'admin', '管理员', '新增角色', 'http://localhost:8888/rest/role/add', '0:0:0:0:0:0:0:1', '2019-11-11 04:26:32', 17, 'POST', 'application/json;charset=UTF-8', '{\"description\":\"服务提供商角色\",\"limit\":0,\"name\":\"registry\",\"page\":0,\"permIds\":\"\"}', '{\"code\":50000,\"msg\":\"权限许可不能为空\"}', 0);
INSERT INTO `t_web_logs` VALUES (1543, 'admin', '管理员', '新增角色', 'http://localhost:8888/rest/role/add', '0:0:0:0:0:0:0:1', '2019-11-11 04:26:40', 109, 'POST', 'application/json;charset=UTF-8', '{\"description\":\"服务提供商角色\",\"id\":13,\"limit\":0,\"name\":\"registry\",\"page\":0,\"permIds\":\"1\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1544, 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 04:26:56', 252, 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,13],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1545, 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 04:27:04', 251, 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,13],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1546, 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 04:27:09', 421, 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,13],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1547, 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 04:27:17', 328, 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,13,12],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1548, 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 04:27:26', 459, 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,13,12],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1549, 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 04:27:40', 384, 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,13,12,2],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1550, 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 04:27:49', 288, 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,13,12],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1551, 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 04:27:54', 518, 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,13,12,2],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1552, NULL, NULL, '退出', 'http://localhost:8888/rest/user/logout', '0:0:0:0:0:0:0:1', '2019-11-11 05:18:11', 2, 'GET', NULL, 'null', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1553, NULL, NULL, '登录', 'http://localhost:8888/rest/user/login', '0:0:0:0:0:0:0:1', '2019-11-11 05:18:13', 4, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":20000,\"result\":\"48900fWelWHuSACklwLhcw==\"}', 1);
INSERT INTO `t_web_logs` VALUES (1554, NULL, NULL, '退出', 'http://localhost:8888/rest/user/logout', '0:0:0:0:0:0:0:1', '2019-11-11 05:20:04', 1, 'GET', NULL, 'null', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1555, NULL, NULL, '登录', 'http://localhost:8888/rest/user/login', '0:0:0:0:0:0:0:1', '2019-11-11 05:23:11', 6, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":20000,\"result\":\"UiQi9a2uEiyQRbLWuhChtw==\"}', 1);
INSERT INTO `t_web_logs` VALUES (1556, NULL, NULL, '登录', 'http://localhost:8888/rest/user/login', '0:0:0:0:0:0:0:1', '2019-11-11 05:43:15', 4125, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":20000,\"result\":\"ircNkshbDNrwsFzmXhMFkw==\"}', 1);
INSERT INTO `t_web_logs` VALUES (1557, 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 09:18:09', 348, 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,12,2],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1558, 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 09:18:17', 445, 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,12,2,13],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1559, 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 09:18:40', 464, 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,12,2],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1560, 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 09:23:42', 513, 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,12,2,13],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1561, 'admin', '管理员', '新增权限', 'http://localhost:8888/rest/permission/add', '0:0:0:0:0:0:0:1', '2019-11-11 09:32:03', 98, 'POST', 'application/json;charset=UTF-8', '{\"menu\":true,\"name\":\"服务管理\",\"parentId\":0,\"permission\":false,\"root\":true,\"sorts\":7,\"types\":0,\"url\":\"/service-mange\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1562, 'admin', '管理员', '新增权限', 'http://localhost:8888/rest/permission/add', '0:0:0:0:0:0:0:1', '2019-11-11 09:32:38', 58, 'POST', 'application/json;charset=UTF-8', '{\"menu\":true,\"name\":\"服务注册\",\"parentId\":156,\"permission\":false,\"root\":false,\"sorts\":1,\"types\":0,\"url\":\"/service-mange/add-service/\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1563, 'admin', '管理员', '修改角色', 'http://localhost:8888/rest/role/update', '0:0:0:0:0:0:0:1', '2019-11-11 09:33:09', 88, 'POST', 'application/json;charset=UTF-8', '{\"description\":\"服务提供商角色\",\"id\":13,\"limit\":0,\"name\":\"registry\",\"page\":0,\"permIds\":\"1,156,157\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1564, 'admin', '管理员', '修改角色', 'http://localhost:8888/rest/role/update', '0:0:0:0:0:0:0:1', '2019-11-11 09:42:22', 163, 'POST', 'application/json;charset=UTF-8', '{\"data_scope\":\"2\",\"description\":\"超级管理员\",\"id\":1,\"limit\":0,\"name\":\"admin\",\"page\":0,\"permIds\":\"1,100,101,153,154,155,150,151,152,156,157,8,9,16,17,18,19,10,43,20,21,22,23,11,24,25,26,27,32,33,34,35,4\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1565, 'admin', '管理员', '新增权限', 'http://localhost:8888/rest/permission/add', '0:0:0:0:0:0:0:1', '2019-11-11 09:44:50', 88, 'POST', 'application/json;charset=UTF-8', '{\"menu\":true,\"name\":\"搜索服务\",\"parentId\":156,\"permission\":false,\"root\":false,\"sorts\":2,\"types\":0,\"url\":\"/service-mange/service-category/\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1566, 'admin', '管理员', '修改权限', 'http://localhost:8888/rest/permission/update', '0:0:0:0:0:0:0:1', '2019-11-11 09:45:58', 77, 'POST', 'application/json;charset=UTF-8', '{\"id\":158,\"menu\":true,\"name\":\"搜索服务\",\"parentId\":156,\"permission\":false,\"root\":false,\"sorts\":2,\"types\":0,\"url\":\"/service-mange/list-service/\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1567, 'admin', '管理员', '新增权限', 'http://localhost:8888/rest/permission/add', '0:0:0:0:0:0:0:1', '2019-11-11 09:48:15', 64, 'POST', 'application/json;charset=UTF-8', '{\"menu\":true,\"name\":\"服务目录管理\",\"parentId\":156,\"permission\":false,\"root\":false,\"sorts\":3,\"types\":0,\"url\":\"/service-mange/service-category/\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1568, 'admin', '管理员', '修改角色', 'http://localhost:8888/rest/role/update', '0:0:0:0:0:0:0:1', '2019-11-11 09:58:01', 216, 'POST', 'application/json;charset=UTF-8', '{\"description\":\"服务提供商角色\",\"id\":13,\"limit\":0,\"name\":\"registry\",\"page\":0,\"permIds\":\"1,156,157,158,159\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1569, 'admin', '管理员', '修改角色', 'http://localhost:8888/rest/role/update', '0:0:0:0:0:0:0:1', '2019-11-11 09:58:07', 129, 'POST', 'application/json;charset=UTF-8', '{\"data_scope\":\"2\",\"description\":\"超级管理员\",\"id\":1,\"limit\":0,\"name\":\"admin\",\"page\":0,\"permIds\":\"1,100,101,153,154,155,150,151,152,156,157,158,159,8,9,16,17,18,19,10,43,20,21,22,23,11,24,25,26,27,32,33,34,35,4\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1570, 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 19:08:26', 421, 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"1\",\"name\":\"test\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[2,12],\"state\":1,\"uid\":\"4eca87e97a8b47e2816d4813d535e998\",\"vserName\":\"w\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1571, 'admin', '管理员', '新增权限', 'http://localhost:8888/rest/permission/add', '0:0:0:0:0:0:0:1', '2019-11-11 19:29:50', 100, 'POST', 'application/json;charset=UTF-8', '{\"menu\":true,\"name\":\"服务方案管理\",\"parentId\":0,\"permission\":false,\"root\":true,\"sorts\":5,\"types\":0,\"url\":\"/service-solution\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1572, 'admin', '管理员', '新增权限', 'http://localhost:8888/rest/permission/add', '0:0:0:0:0:0:0:1', '2019-11-11 19:30:11', 120, 'POST', 'application/json;charset=UTF-8', '{\"menu\":true,\"name\":\"查询服务方案\",\"parentId\":160,\"permission\":false,\"root\":false,\"sorts\":1,\"types\":0,\"url\":\"/service-solution/list-solution\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1573, 'admin', '管理员', '新增权限', 'http://localhost:8888/rest/permission/add', '0:0:0:0:0:0:0:1', '2019-11-11 19:30:31', 71, 'POST', 'application/json;charset=UTF-8', '{\"menu\":true,\"name\":\"进行中方案\",\"parentId\":160,\"permission\":false,\"root\":false,\"sorts\":2,\"types\":0,\"url\":\"/service-solution/list-by-user\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1574, 'admin', '管理员', '新增权限', 'http://localhost:8888/rest/permission/add', '0:0:0:0:0:0:0:1', '2019-11-11 19:31:01', 75, 'POST', 'application/json;charset=UTF-8', '{\"menu\":true,\"name\":\"已发起的方案\",\"parentId\":160,\"permission\":false,\"root\":false,\"sorts\":3,\"types\":0,\"url\":\"/service-solution/list-by-creator\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1575, 'admin', '管理员', '修改角色', 'http://localhost:8888/rest/role/update', '0:0:0:0:0:0:0:1', '2019-11-11 19:31:46', 121, 'POST', 'application/json;charset=UTF-8', '{\"description\":\"服务提供商角色\",\"id\":13,\"limit\":0,\"name\":\"registry\",\"page\":0,\"permIds\":\"1,160,161,162,163,156,157,158,159\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1576, NULL, NULL, '登录', 'http://localhost:8888/rest/user/login', '0:0:0:0:0:0:0:1', '2019-11-11 20:45:25', 49, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":20000,\"result\":\"NlmIbHLF4M+ANRKObTBAeg==\"}', 1);
INSERT INTO `t_web_logs` VALUES (1577, 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 21:11:20', 162, 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"1\",\"name\":\"test\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[2],\"state\":1,\"uid\":\"4eca87e97a8b47e2816d4813d535e998\",\"vserName\":\"w\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1578, 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 22:29:08', 243, 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"1\",\"name\":\"test\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[2,13],\"state\":1,\"uid\":\"4eca87e97a8b47e2816d4813d535e998\",\"vserName\":\"w\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1579, 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 22:29:16', 263, 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"1\",\"name\":\"test\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[2],\"state\":1,\"uid\":\"4eca87e97a8b47e2816d4813d535e998\",\"vserName\":\"w\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1580, NULL, NULL, '登录', 'http://localhost:8888/rest/user/login', '0:0:0:0:0:0:0:1', '2019-11-15 10:00:28', 5343, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":20000,\"result\":\"ENgulre39QpkPlrxF66nZA==\"}', 1);
INSERT INTO `t_web_logs` VALUES (1581, 'admin', '管理员', '修改角色', 'http://localhost:8888/rest/role/update', '0:0:0:0:0:0:0:1', '2019-11-15 10:07:08', 475, 'POST', 'application/json;charset=UTF-8', '{\"data_scope\":\"2\",\"description\":\"超级管理员\",\"id\":1,\"limit\":0,\"name\":\"admin\",\"page\":0,\"permIds\":\"1,100,101,153,154,155,160,161,162,163,150,151,152,156,157,158,159,8,9,16,17,18,19,10,43,20,21,22,23,11,24,25,26,27,32,33,34,35,4\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1582, NULL, NULL, '登录', 'http://localhost:8888/rest/user/login', '0:0:0:0:0:0:0:1', '2019-11-15 10:25:49', 8, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":20000,\"result\":\"3/bmQHJPO84ZxVT6UNtMLg==\"}', 1);
INSERT INTO `t_web_logs` VALUES (1583, NULL, NULL, '登录', 'http://localhost:8888/rest/user/login', '0:0:0:0:0:0:0:1', '2019-11-15 10:26:51', 7, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":20000,\"result\":\"fSZlzfbb/ACqLXZhrALieQ==\"}', 1);
INSERT INTO `t_web_logs` VALUES (1584, 'admin', '管理员', '删除权限', 'http://localhost:18080/rest/permission/delete', '0:0:0:0:0:0:0:1', '2020-02-03 12:10:44', 59, 'GET', NULL, 'id=154', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1585, 'admin', '管理员', '删除权限', 'http://localhost:18080/rest/permission/delete', '0:0:0:0:0:0:0:1', '2020-02-03 12:10:48', 33, 'GET', NULL, 'id=155', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1586, 'admin', '管理员', '新增权限', 'http://localhost:18080/rest/permission/add', '0:0:0:0:0:0:0:1', '2020-02-03 12:11:17', 52, 'POST', 'application/json;charset=UTF-8', '{\"menu\":true,\"name\":\"需求模式挖掘\",\"parentId\":100,\"permission\":false,\"root\":false,\"sorts\":5,\"types\":0,\"url\":\"/requires/mine-rp/index\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1587, NULL, NULL, '退出', 'http://localhost:18080/rest/user/logout', '0:0:0:0:0:0:0:1', '2020-02-03 12:11:24', 4, 'GET', NULL, 'null', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1588, NULL, NULL, '登录', 'http://localhost:18080/rest/user/login', '0:0:0:0:0:0:0:1', '2020-02-03 12:11:33', 6, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"test_require1\",\"username\":\"test_require1\"}', '{\"code\":50000,\"msg\":\"无效的用户名或密码\"}', 0);
INSERT INTO `t_web_logs` VALUES (1589, NULL, NULL, '登录', 'http://localhost:18080/rest/user/login', '0:0:0:0:0:0:0:1', '2020-02-03 12:11:47', 5, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"test_require1\"}', '{\"code\":50000,\"msg\":\"无效的用户名或密码\"}', 0);
INSERT INTO `t_web_logs` VALUES (1590, NULL, NULL, '登录', 'http://localhost:18080/rest/user/login', '0:0:0:0:0:0:0:1', '2020-02-03 12:12:00', 19, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":20000,\"result\":\"auAC65464c35aYHhjRMFmA==\"}', 1);
INSERT INTO `t_web_logs` VALUES (1591, 'admin', '管理员', '添加用户', 'http://localhost:18080/rest/user/add', '0:0:0:0:0:0:0:1', '2020-02-03 12:12:33', 20, 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"email\":\"123\",\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"123\",\"name\":\"test_require1\",\"page\":0,\"password\":\"123456\",\"roleIds\":[12],\"state\":1,\"uid\":\"\",\"vserName\":\"nan\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1592, 'admin', '管理员', '修改角色', 'http://localhost:18080/rest/role/update', '0:0:0:0:0:0:0:1', '2020-02-03 12:12:45', 20, 'POST', 'application/json;charset=UTF-8', '{\"description\":\"终端需求用户\",\"id\":12,\"limit\":0,\"name\":\"require\",\"page\":0,\"permIds\":\"1,100,101,153,165\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1593, NULL, NULL, '退出', 'http://localhost:18080/rest/user/logout', '0:0:0:0:0:0:0:1', '2020-02-03 12:12:55', 2, 'GET', NULL, 'null', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1594, NULL, NULL, '登录', 'http://localhost:18080/rest/user/login', '0:0:0:0:0:0:0:1', '2020-02-03 12:13:01', 6, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"test_require1\"}', '{\"code\":20000,\"result\":\"L2oTmh0I9XezzpX3mktpKw==\"}', 1);
INSERT INTO `t_web_logs` VALUES (1595, NULL, NULL, '登录', 'http://localhost:18080/rest/user/login', '0:0:0:0:0:0:0:1', '2020-02-03 12:13:06', 6, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"test_require1\"}', '{\"code\":20000,\"result\":\"L6LpxQEnXFx8w9fPckAamw==\"}', 1);
INSERT INTO `t_web_logs` VALUES (1596, NULL, NULL, '登录', 'http://localhost:18080/rest/user/login', '0:0:0:0:0:0:0:1', '2020-02-03 12:13:14', 6, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":20000,\"result\":\"S9yA3O13okqdo5RRH/9naw==\"}', 1);
INSERT INTO `t_web_logs` VALUES (1597, 'admin', '管理员', '修改用户', 'http://localhost:18080/rest/user/update', '0:0:0:0:0:0:0:1', '2020-02-03 12:13:32', 30, 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"123\",\"name\":\"test_require1\",\"page\":0,\"password\":\"123456\",\"roleIds\":[12],\"state\":1,\"uid\":\"8a35175f572a496ea26fb982cc2f83d5\",\"vserName\":\"nan\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1598, NULL, NULL, '退出', 'http://localhost:18080/rest/user/logout', '0:0:0:0:0:0:0:1', '2020-02-03 12:13:36', 2, 'GET', NULL, 'null', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1599, NULL, NULL, '登录', 'http://localhost:18080/rest/user/login', '0:0:0:0:0:0:0:1', '2020-02-03 12:13:43', 5, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"test_require1\"}', '{\"code\":20000,\"result\":\"oo0/694F/Dtifk0yJB7jsg==\"}', 1);
INSERT INTO `t_web_logs` VALUES (1600, NULL, NULL, '登录', 'http://localhost:18080/rest/user/login', '0:0:0:0:0:0:0:1', '2020-02-03 12:14:16', 6, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"test_require1\"}', '{\"code\":20000,\"result\":\"UuVVYmbmjMdXCBdnwY1mNw==\"}', 1);
INSERT INTO `t_web_logs` VALUES (1601, NULL, NULL, '退出', 'http://localhost:18080/rest/user/logout', '0:0:0:0:0:0:0:1', '2020-02-03 12:15:28', 2, 'GET', NULL, 'null', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1602, NULL, NULL, '登录', 'http://localhost:18080/rest/user/login', '0:0:0:0:0:0:0:1', '2020-02-03 12:15:29', 6, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":20000,\"result\":\"j+2TvSlXhlAm2swfLXCM+Q==\"}', 1);
INSERT INTO `t_web_logs` VALUES (1603, 'admin', '管理员', '新增权限', 'http://localhost:18080/rest/permission/add', '0:0:0:0:0:0:0:1', '2020-02-03 12:15:47', 42, 'POST', 'application/json;charset=UTF-8', '{\"menu\":true,\"name\":\"新增需求\",\"parentId\":100,\"permission\":false,\"root\":false,\"sorts\":3,\"types\":0,\"url\":\"/requires/add-require/index\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1604, 'admin', '管理员', '新增权限', 'http://localhost:18080/rest/permission/add', '0:0:0:0:0:0:0:1', '2020-02-03 12:16:15', 12, 'POST', 'application/json;charset=UTF-8', '{\"menu\":true,\"name\":\"新增需求模式\",\"parentId\":100,\"permission\":false,\"root\":false,\"sorts\":4,\"types\":0,\"url\":\"/requires/add-rp/index\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1605, 'admin', '管理员', '修改角色', 'http://localhost:18080/rest/role/update', '0:0:0:0:0:0:0:1', '2020-02-03 12:16:56', 22, 'POST', 'application/json;charset=UTF-8', '{\"description\":\"终端需求用户\",\"id\":12,\"limit\":0,\"name\":\"require\",\"page\":0,\"permIds\":\"1,100,101,153,166,167,165\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1606, 'admin', '管理员', '修改角色', 'http://localhost:18080/rest/role/update', '0:0:0:0:0:0:0:1', '2020-02-03 12:17:03', 49, 'POST', 'application/json;charset=UTF-8', '{\"data_scope\":\"2\",\"description\":\"超级管理员\",\"id\":1,\"limit\":0,\"name\":\"admin\",\"page\":0,\"permIds\":\"1,100,101,153,166,167,165,150,151,152,156,157,158,159,32,33,34,35,160,161,162,163,8,9,16,17,18,19,10,43,20,21,22,23,11,24,25,26,27,4\"}', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1607, NULL, NULL, '退出', 'http://localhost:18080/rest/user/logout', '0:0:0:0:0:0:0:1', '2020-02-03 12:17:14', 1, 'GET', NULL, 'null', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1608, NULL, NULL, '登录', 'http://localhost:18080/rest/user/login', '0:0:0:0:0:0:0:1', '2020-02-03 12:17:20', 7, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"test_require1\"}', '{\"code\":20000,\"result\":\"7UlsGEK8WWD3HmoQIx4Hfg==\"}', 1);
INSERT INTO `t_web_logs` VALUES (1609, NULL, NULL, '登录', 'http://localhost:18080/rest/user/login', '0:0:0:0:0:0:0:1', '2020-02-03 12:54:47', 2751, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"test_require1\"}', '{\"code\":20000,\"result\":\"TypdiO7HRwITi6MpsC3tBg==\"}', 1);
INSERT INTO `t_web_logs` VALUES (1610, NULL, NULL, '登录', 'http://localhost:18080/rest/user/login', '0:0:0:0:0:0:0:1', '2020-02-04 14:36:05', 5022, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"test_require1\"}', '{\"code\":20000,\"result\":\"gQtOg98cStCfzan4I+QDHA==\"}', 1);
INSERT INTO `t_web_logs` VALUES (1611, NULL, NULL, '登录', 'http://localhost:18080/rest/user/login', '0:0:0:0:0:0:0:1', '2020-02-06 15:02:38', 2538, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"test_require1\"}', '{\"code\":20000,\"result\":\"5vrmci/eeKCisM0W0uWhoA==\"}', 1);
INSERT INTO `t_web_logs` VALUES (1612, NULL, NULL, '登录', 'http://localhost:18080/rest/user/login', '0:0:0:0:0:0:0:1', '2020-02-08 22:45:34', 2848, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"test_require1\"}', '{\"code\":20000,\"result\":\"GGsEllkpudHimyMlr5K62Q==\"}', 1);
INSERT INTO `t_web_logs` VALUES (1613, NULL, NULL, '登录', 'http://localhost:18080/rest/user/login', '0:0:0:0:0:0:0:1', '2020-02-17 22:43:41', 2279, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"test_require1\"}', '{\"code\":20000,\"result\":\"ud8M5iiVNZM7ZM4O3yap4A==\"}', 1);
INSERT INTO `t_web_logs` VALUES (1614, NULL, NULL, '登录', 'http://localhost:18080/rest/user/login', '0:0:0:0:0:0:0:1', '2020-02-19 22:51:27', 2488, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"test_require1\"}', '{\"code\":20000,\"result\":\"+/ZPy2jyWlArQIlCvAR3bg==\"}', 1);
INSERT INTO `t_web_logs` VALUES (1615, NULL, NULL, '登录', 'http://localhost:18080/rest/user/login', '0:0:0:0:0:0:0:1', '2020-02-19 23:54:14', 33, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"test_require1\"}', '{\"code\":20000,\"result\":\"At/2SaBJlGJxrCGy9Y2bvg==\"}', 1);
INSERT INTO `t_web_logs` VALUES (1616, NULL, NULL, '登录', 'http://localhost:18080/rest/user/login', '0:0:0:0:0:0:0:1', '2020-02-20 11:39:27', 6193, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"test_require1\"}', '{\"code\":20000,\"result\":\"A3XKlvJJrzuDU1tCyF17XA==\"}', 1);
INSERT INTO `t_web_logs` VALUES (1617, NULL, NULL, '登录', 'http://localhost:18080/rest/user/login', '0:0:0:0:0:0:0:1', '2020-02-21 11:22:40', 6641, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"test_require1\"}', '{\"code\":20000,\"result\":\"Qcwvthohpa8SJ2NY+GU8fQ==\"}', 1);
INSERT INTO `t_web_logs` VALUES (1618, NULL, NULL, '登录', 'http://localhost:18080/rest/user/login', '0:0:0:0:0:0:0:1', '2020-02-21 11:51:19', 2862, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"test_requrie1\"}', '{\"code\":50000,\"msg\":\"无效的用户名或密码\"}', 0);
INSERT INTO `t_web_logs` VALUES (1619, NULL, NULL, '登录', 'http://localhost:18080/rest/user/login', '0:0:0:0:0:0:0:1', '2020-02-21 11:51:29', 15, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"test_requrie1\"}', '{\"code\":50000,\"msg\":\"无效的用户名或密码\"}', 0);
INSERT INTO `t_web_logs` VALUES (1620, NULL, NULL, '登录', 'http://localhost:18080/rest/user/login', '0:0:0:0:0:0:0:1', '2020-02-21 11:51:51', 1635, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"test_requrie1\"}', '{\"code\":50000,\"msg\":\"无效的用户名或密码\"}', 0);
INSERT INTO `t_web_logs` VALUES (1621, NULL, NULL, '登录', 'http://localhost:18080/rest/user/login', '0:0:0:0:0:0:0:1', '2020-02-21 11:51:59', 1855, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":20000,\"result\":\"nxUwjqNytOQ9peSRs1Andg==\"}', 1);
INSERT INTO `t_web_logs` VALUES (1622, NULL, NULL, '退出', 'http://localhost:18080/rest/user/logout', '0:0:0:0:0:0:0:1', '2020-02-21 11:52:12', 10, 'GET', NULL, 'null', '{\"code\":20000}', 1);
INSERT INTO `t_web_logs` VALUES (1623, NULL, NULL, '登录', 'http://localhost:18080/rest/user/login', '0:0:0:0:0:0:0:1', '2020-02-21 11:52:19', 6, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"test_requrie1\"}', '{\"code\":50000,\"msg\":\"无效的用户名或密码\"}', 0);
INSERT INTO `t_web_logs` VALUES (1624, NULL, NULL, '登录', 'http://localhost:18080/rest/user/login', '0:0:0:0:0:0:0:1', '2020-02-21 11:54:18', 14, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"test_requrie1\"}', '{\"code\":50000,\"msg\":\"无效的用户名或密码\"}', 0);
INSERT INTO `t_web_logs` VALUES (1625, NULL, NULL, '登录', 'http://localhost:18080/rest/user/login', '0:0:0:0:0:0:0:1', '2020-02-21 11:54:44', 8, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"test_requrie1\"}', '{\"code\":50000,\"msg\":\"无效的用户名或密码\"}', 0);
INSERT INTO `t_web_logs` VALUES (1626, NULL, NULL, '登录', 'http://localhost:18080/rest/user/login', '0:0:0:0:0:0:0:1', '2020-02-21 11:54:55', 8, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"test_require1\"}', '{\"code\":50000,\"msg\":\"该账户已被禁用\"}', 0);
INSERT INTO `t_web_logs` VALUES (1627, NULL, NULL, '登录', 'http://localhost:18080/rest/user/login', '0:0:0:0:0:0:0:1', '2020-02-21 11:55:04', 12, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"test_require1\"}', '{\"code\":20000,\"result\":\"4IIF5CZhzDiEpMqPOg3P8A==\"}', 1);
INSERT INTO `t_web_logs` VALUES (1628, NULL, NULL, '登录', 'http://localhost:18080/rest/user/login', '0:0:0:0:0:0:0:1', '2020-02-21 13:02:36', 92, 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"test_require1\"}', '{\"code\":20000,\"result\":\"585/mFEGxP8HFjh87PiZYg==\"}', 1);

-- ----------------------------
-- Table structure for t_web_permission
-- ----------------------------
DROP TABLE IF EXISTS `t_web_permission`;
CREATE TABLE `t_web_permission`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `parent_id` int(11) NOT NULL,
  `types` int(11) NULL DEFAULT NULL,
  `i_frame` int(11) NULL DEFAULT NULL COMMENT '是否外链',
  `url` varchar(150) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `levels` int(11) NULL DEFAULT NULL,
  `state` int(11) NULL DEFAULT NULL,
  `sorts` int(11) NULL DEFAULT NULL,
  `description` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `component_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `component_path` varchar(150) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `icon` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '图标',
  `cache` int(11) NULL DEFAULT NULL,
  `hidden` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `parent_id`(`parent_id`) USING BTREE,
  CONSTRAINT `t_web_permission_ibfk_1` FOREIGN KEY (`parent_id`) REFERENCES `t_web_permission` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 168 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_web_permission
-- ----------------------------
INSERT INTO `t_web_permission` VALUES (1, '首页', 0, 0, NULL, '/', NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (4, '外链', 0, 0, NULL, 'https://github.com/252956/vue-link-admin', NULL, NULL, 202, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (8, '系统权限', 0, 0, NULL, '/permission', NULL, NULL, 100, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (9, '用户管理', 8, 0, NULL, '/permission/user', NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (10, '角色管理', 8, 0, NULL, '/permission/role', NULL, NULL, 2, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (11, '权限管理', 8, 0, NULL, '/permission/permission', NULL, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (16, '查询用户', 9, 1, NULL, '/rest/user/list', NULL, NULL, 200, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (17, '新增用户', 9, 1, NULL, '/rest/user/add', NULL, NULL, 201, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (18, '修改用户', 9, 1, NULL, '/rest/user/update', NULL, NULL, 202, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (19, '删除用户', 9, 1, NULL, '/rest/user/delete', NULL, NULL, 203, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (20, '查询列表', 10, 1, NULL, '/rest/role/list', NULL, NULL, 210, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (21, '新增角色', 10, 1, NULL, '/rest/role/add', NULL, NULL, 211, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (22, '修改角色', 10, 1, NULL, '/rest/role/update', NULL, NULL, 212, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (23, '删除角色', 10, 1, NULL, '/rest/role/delete', NULL, NULL, 213, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (24, '权限查询', 11, 1, NULL, '/rest/permission/all', NULL, NULL, 220, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (25, '新增权限', 11, 1, NULL, '/rest/permission/add', NULL, NULL, 221, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (26, '修改权限', 11, 1, NULL, '/rest/permission/update', NULL, NULL, 222, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (27, '删除权限', 11, 1, NULL, '/rest/permission/delete', NULL, NULL, 223, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (32, '系统监控', 0, 0, NULL, '/monitor', NULL, NULL, 101, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (33, '错误日志', 32, 0, NULL, '/monitor/error-log', NULL, NULL, 40, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (34, '业务日志', 32, 0, NULL, '/monitor/blog', NULL, NULL, 41, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (35, '查询', 34, 1, NULL, '/rest/logs/blog/list', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (43, '数据权限', 10, 1, NULL, '/rest/role/saveDataScope', NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (100, '需求管理', 0, 0, NULL, '/requires', NULL, NULL, 2, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (101, '需求维护', 100, 0, NULL, '/requires/all-requires/index', NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (150, '服务模式管理', 0, 0, NULL, '/sp', NULL, NULL, 5, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (151, '偶对表维护', 150, 0, NULL, '/service-pattern/rpsp', NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (152, '服务模式维护', 150, 0, NULL, '/service-pattern/TableMain', NULL, NULL, 2, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (153, '需求模式维护', 100, 0, NULL, '/requires/all-rps/index', NULL, NULL, 2, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (156, '服务管理', 0, 0, NULL, '/service-mange', NULL, NULL, 7, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (157, '服务注册', 156, 0, NULL, '/service-mange/add-service/', NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (158, '搜索服务', 156, 0, NULL, '/service-mange/list-service/', NULL, NULL, 2, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (159, '服务目录管理', 156, 0, NULL, '/service-mange/service-category/', NULL, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (160, '服务方案管理', 0, 0, NULL, '/service-solution', NULL, NULL, 5, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (161, '查询服务方案', 160, 0, NULL, '/service-solution/list-solution', NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (162, '进行中方案', 160, 0, NULL, '/service-solution/list-by-user', NULL, NULL, 2, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (163, '已发起的方案', 160, 0, NULL, '/service-solution/list-by-creator', NULL, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (164, '根', 0, 0, NULL, '/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (165, '需求模式挖掘', 100, 0, NULL, '/requires/mine-rp/index', NULL, NULL, 5, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (166, '新增需求', 100, 0, NULL, '/requires/add-require/index', NULL, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_web_permission` VALUES (167, '新增需求模式', 100, 0, NULL, '/requires/add-rp/index', NULL, NULL, 4, NULL, NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for t_web_role
-- ----------------------------
DROP TABLE IF EXISTS `t_web_role`;
CREATE TABLE `t_web_role`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `levels` int(11) NULL DEFAULT NULL COMMENT '新增用户时只能赋予比自己级别低的角色',
  `data_scope` varchar(11) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
  `description` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_web_role
-- ----------------------------
INSERT INTO `t_web_role` VALUES (1, 'admin', NULL, '2', '超级管理员');
INSERT INTO `t_web_role` VALUES (2, 'pattern', NULL, '1', '服务模式管理者');
INSERT INTO `t_web_role` VALUES (12, 'require', NULL, NULL, '终端需求用户');
INSERT INTO `t_web_role` VALUES (13, 'registry', NULL, NULL, '服务提供商角色');

-- ----------------------------
-- Table structure for t_web_role_dept
-- ----------------------------
DROP TABLE IF EXISTS `t_web_role_dept`;
CREATE TABLE `t_web_role_dept`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `role_id` int(11) NOT NULL,
  `dept_id` int(11) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_web_role_dept
-- ----------------------------
INSERT INTO `t_web_role_dept` VALUES (8, 2, 17);
INSERT INTO `t_web_role_dept` VALUES (9, 2, 6);

-- ----------------------------
-- Table structure for t_web_role_permission
-- ----------------------------
DROP TABLE IF EXISTS `t_web_role_permission`;
CREATE TABLE `t_web_role_permission`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `role_id` int(11) NOT NULL,
  `perm_id` int(11) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1656 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_web_role_permission
-- ----------------------------
INSERT INTO `t_web_role_permission` VALUES (1474, 2, 150);
INSERT INTO `t_web_role_permission` VALUES (1475, 2, 151);
INSERT INTO `t_web_role_permission` VALUES (1476, 2, 152);
INSERT INTO `t_web_role_permission` VALUES (1477, 2, 1);
INSERT INTO `t_web_role_permission` VALUES (1478, 2, 18);
INSERT INTO `t_web_role_permission` VALUES (1556, 13, 1);
INSERT INTO `t_web_role_permission` VALUES (1557, 13, 160);
INSERT INTO `t_web_role_permission` VALUES (1558, 13, 161);
INSERT INTO `t_web_role_permission` VALUES (1559, 13, 162);
INSERT INTO `t_web_role_permission` VALUES (1560, 13, 163);
INSERT INTO `t_web_role_permission` VALUES (1561, 13, 156);
INSERT INTO `t_web_role_permission` VALUES (1562, 13, 157);
INSERT INTO `t_web_role_permission` VALUES (1563, 13, 158);
INSERT INTO `t_web_role_permission` VALUES (1564, 13, 159);
INSERT INTO `t_web_role_permission` VALUES (1609, 12, 1);
INSERT INTO `t_web_role_permission` VALUES (1610, 12, 100);
INSERT INTO `t_web_role_permission` VALUES (1611, 12, 101);
INSERT INTO `t_web_role_permission` VALUES (1612, 12, 153);
INSERT INTO `t_web_role_permission` VALUES (1613, 12, 166);
INSERT INTO `t_web_role_permission` VALUES (1614, 12, 167);
INSERT INTO `t_web_role_permission` VALUES (1615, 12, 165);
INSERT INTO `t_web_role_permission` VALUES (1616, 1, 1);
INSERT INTO `t_web_role_permission` VALUES (1617, 1, 100);
INSERT INTO `t_web_role_permission` VALUES (1618, 1, 101);
INSERT INTO `t_web_role_permission` VALUES (1619, 1, 153);
INSERT INTO `t_web_role_permission` VALUES (1620, 1, 166);
INSERT INTO `t_web_role_permission` VALUES (1621, 1, 167);
INSERT INTO `t_web_role_permission` VALUES (1622, 1, 165);
INSERT INTO `t_web_role_permission` VALUES (1623, 1, 150);
INSERT INTO `t_web_role_permission` VALUES (1624, 1, 151);
INSERT INTO `t_web_role_permission` VALUES (1625, 1, 152);
INSERT INTO `t_web_role_permission` VALUES (1626, 1, 156);
INSERT INTO `t_web_role_permission` VALUES (1627, 1, 157);
INSERT INTO `t_web_role_permission` VALUES (1628, 1, 158);
INSERT INTO `t_web_role_permission` VALUES (1629, 1, 159);
INSERT INTO `t_web_role_permission` VALUES (1630, 1, 32);
INSERT INTO `t_web_role_permission` VALUES (1631, 1, 33);
INSERT INTO `t_web_role_permission` VALUES (1632, 1, 34);
INSERT INTO `t_web_role_permission` VALUES (1633, 1, 35);
INSERT INTO `t_web_role_permission` VALUES (1634, 1, 160);
INSERT INTO `t_web_role_permission` VALUES (1635, 1, 161);
INSERT INTO `t_web_role_permission` VALUES (1636, 1, 162);
INSERT INTO `t_web_role_permission` VALUES (1637, 1, 163);
INSERT INTO `t_web_role_permission` VALUES (1638, 1, 8);
INSERT INTO `t_web_role_permission` VALUES (1639, 1, 9);
INSERT INTO `t_web_role_permission` VALUES (1640, 1, 16);
INSERT INTO `t_web_role_permission` VALUES (1641, 1, 17);
INSERT INTO `t_web_role_permission` VALUES (1642, 1, 18);
INSERT INTO `t_web_role_permission` VALUES (1643, 1, 19);
INSERT INTO `t_web_role_permission` VALUES (1644, 1, 10);
INSERT INTO `t_web_role_permission` VALUES (1645, 1, 43);
INSERT INTO `t_web_role_permission` VALUES (1646, 1, 20);
INSERT INTO `t_web_role_permission` VALUES (1647, 1, 21);
INSERT INTO `t_web_role_permission` VALUES (1648, 1, 22);
INSERT INTO `t_web_role_permission` VALUES (1649, 1, 23);
INSERT INTO `t_web_role_permission` VALUES (1650, 1, 11);
INSERT INTO `t_web_role_permission` VALUES (1651, 1, 24);
INSERT INTO `t_web_role_permission` VALUES (1652, 1, 25);
INSERT INTO `t_web_role_permission` VALUES (1653, 1, 26);
INSERT INTO `t_web_role_permission` VALUES (1654, 1, 27);
INSERT INTO `t_web_role_permission` VALUES (1655, 1, 4);

-- ----------------------------
-- Table structure for t_web_user
-- ----------------------------
DROP TABLE IF EXISTS `t_web_user`;
CREATE TABLE `t_web_user`  (
  `uid` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `password` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `vsername` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `mobile` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `createTime` datetime(0) NULL DEFAULT NULL,
  `state` int(11) NULL DEFAULT NULL,
  `deptid` varchar(11) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `email` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `lastLoginTime` datetime(0) NULL DEFAULT NULL,
  PRIMARY KEY (`uid`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_web_user
-- ----------------------------
INSERT INTO `t_web_user` VALUES ('1', 'admin', 'E10ADC3949BA59ABBE56E057F20F883E', '管理员', '17601269', '2019-09-07 10:08:25', 1, '4', NULL, NULL);
INSERT INTO `t_web_user` VALUES ('2', 'editor', 'E10ADC3949BA59ABBE56E057F20F883E', '测试员1', '121212121212', '2019-09-09 16:40:43', 1, '16', '', NULL);
INSERT INTO `t_web_user` VALUES ('4eca87e97a8b47e2816d4813d535e998', 'test', 'E10ADC3949BA59ABBE56E057F20F883E', 'w', '1', '2019-11-11 03:54:40', 1, NULL, NULL, NULL);
INSERT INTO `t_web_user` VALUES ('8a35175f572a496ea26fb982cc2f83d5', 'test_require1', 'E10ADC3949BA59ABBE56E057F20F883E', 'nan', '123', '2020-02-03 12:12:33', 1, '16', NULL, NULL);
INSERT INTO `t_web_user` VALUES ('ad904a794a10434b8dec1de8ce23a288', '辉桑', 'E10ADC3949BA59ABBE56E057F20F883E', '辉桑', '1111111', '2019-09-18 13:47:51', 0, '20', NULL, NULL);
INSERT INTO `t_web_user` VALUES ('b88bb916dc054870ae124d92710ac3d3', '云桑', 'E10ADC3949BA59ABBE56E057F20F883E', '云桑', '1760126', '2019-09-18 11:11:39', 0, '18', NULL, NULL);
INSERT INTO `t_web_user` VALUES ('c2bd6773d48643a9ac4540a551ba6ffb', '用嗓', 'E10ADC3949BA59ABBE56E057F20F883E', '用嗓', '22222', '2019-09-18 15:16:13', 0, '8', NULL, NULL);

-- ----------------------------
-- Table structure for t_web_user_role
-- ----------------------------
DROP TABLE IF EXISTS `t_web_user_role`;
CREATE TABLE `t_web_user_role`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `role_id` int(11) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 141 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_web_user_role
-- ----------------------------
INSERT INTO `t_web_user_role` VALUES (22, '93bad36e94ab48ab977f9718147c573f', 2);
INSERT INTO `t_web_user_role` VALUES (39, 'ab334041dc2c4786a7bddb49bf8b7816', 2);
INSERT INTO `t_web_user_role` VALUES (40, 'ab334041dc2c4786a7bddb49bf8b7816', 8);
INSERT INTO `t_web_user_role` VALUES (41, 'ab334041dc2c4786a7bddb49bf8b7816', 10);
INSERT INTO `t_web_user_role` VALUES (42, 'ab334041dc2c4786a7bddb49bf8b7816', 9);
INSERT INTO `t_web_user_role` VALUES (54, '696413831f394ac7b502e828e9ccda3e', 1);
INSERT INTO `t_web_user_role` VALUES (55, '6535f71edf3d4e5f9891426bda3de1a1', 1);
INSERT INTO `t_web_user_role` VALUES (56, '54136c2416984fa196f970d715e807e1', 1);
INSERT INTO `t_web_user_role` VALUES (57, '6b6f0cbdda8d464c90ac58e68a37694e', 2);
INSERT INTO `t_web_user_role` VALUES (58, '4b452255b3be4fc6829e6db2922257e1', 2);
INSERT INTO `t_web_user_role` VALUES (59, '8dc0a90caeed4310a9c499ef3f1d3c1d', 1);
INSERT INTO `t_web_user_role` VALUES (71, 'fa350415ebcc43c2a86cc0cbad98a0a2', 2);
INSERT INTO `t_web_user_role` VALUES (79, '2', 2);
INSERT INTO `t_web_user_role` VALUES (80, 'dde9b279949e4e76ac3fff531d712227', 11);
INSERT INTO `t_web_user_role` VALUES (82, '2a1d17d2f4184e238816fd8b96195a3e', 2);
INSERT INTO `t_web_user_role` VALUES (87, 'b730512de92c4689a87ed0fdd1e2bffc', 2);
INSERT INTO `t_web_user_role` VALUES (89, 'ad904a794a10434b8dec1de8ce23a288', 2);
INSERT INTO `t_web_user_role` VALUES (91, 'c2bd6773d48643a9ac4540a551ba6ffb', 2);
INSERT INTO `t_web_user_role` VALUES (93, 'b88bb916dc054870ae124d92710ac3d3', 2);
INSERT INTO `t_web_user_role` VALUES (129, '1', 1);
INSERT INTO `t_web_user_role` VALUES (130, '1', 12);
INSERT INTO `t_web_user_role` VALUES (131, '1', 2);
INSERT INTO `t_web_user_role` VALUES (132, '1', 13);
INSERT INTO `t_web_user_role` VALUES (138, '4eca87e97a8b47e2816d4813d535e998', 2);
INSERT INTO `t_web_user_role` VALUES (140, '8a35175f572a496ea26fb982cc2f83d5', 12);

SET FOREIGN_KEY_CHECKS = 1;
