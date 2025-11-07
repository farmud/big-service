/*
Navicat MySQL Data Transfer

Source Server         : localhost
Source Server Version : 80018
Source Host           : localhost:3306
Source Database       : link_admin

Target Server Type    : MYSQL
Target Server Version : 80018
File Encoding         : 65001

Date: 2019-11-17 11:20:01
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for `t_video`
-- ----------------------------
DROP TABLE IF EXISTS `t_video`;
CREATE TABLE `t_video` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) DEFAULT NULL,
  `path` varchar(100) DEFAULT NULL,
  `createtime` datetime DEFAULT NULL,
  `url` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- ----------------------------
-- Records of t_video
-- ----------------------------
INSERT INTO `t_video` VALUES ('11', '2019-10-04_37aaadf19afbfbdc4e3053380cf071d5.mp4', '/opt/store/linkadmin/tiktok/2019-10-04_37aaadf19afbfbdc4e3053380cf071d5.mp4', '2019-10-04 17:33:06', null);
INSERT INTO `t_video` VALUES ('15', '2019-10-21_2.mp4', '/opt/store/linkadmin/tiktok/2019-10-21_2.mp4', '2019-10-21 20:14:05', null);

-- ----------------------------
-- Table structure for `t_web_datascope`
-- ----------------------------
DROP TABLE IF EXISTS `t_web_datascope`;
CREATE TABLE `t_web_datascope` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `role_id` int(11) DEFAULT NULL,
  `targetCategory` varchar(30) DEFAULT NULL,
  `targetId` varchar(32) DEFAULT NULL,
  `targetName` varchar(30) DEFAULT NULL,
  `targetUrl` varchar(150) NOT NULL,
  `permissionId` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_web_datascope
-- ----------------------------

-- ----------------------------
-- Table structure for `t_web_dept`
-- ----------------------------
DROP TABLE IF EXISTS `t_web_dept`;
CREATE TABLE `t_web_dept` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `levels` int(11) DEFAULT NULL,
  `for_service` int(11) DEFAULT NULL,
  `deleted` int(11) DEFAULT NULL,
  `sorts` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_web_dept
-- ----------------------------
INSERT INTO `t_web_dept` VALUES ('2', '上海集团', '0', '0', null, '0', '1');
INSERT INTO `t_web_dept` VALUES ('4', '青浦分公司', '2', '1', null, '0', '12');
INSERT INTO `t_web_dept` VALUES ('6', '人事部', '4', '2', null, '0', '11');
INSERT INTO `t_web_dept` VALUES ('8', '信息中心', '4', '2', null, '0', '13');
INSERT INTO `t_web_dept` VALUES ('9', '运维部', '4', '2', null, '0', '14');
INSERT INTO `t_web_dept` VALUES ('10', '安全部', '4', '2', null, '0', '15');
INSERT INTO `t_web_dept` VALUES ('11', 'IT与流程', '5', '2', null, '0', '21');
INSERT INTO `t_web_dept` VALUES ('12', '快递系统研发部', '11', '2', null, '0', '12');
INSERT INTO `t_web_dept` VALUES ('13', '渠道系统研发部', '11', '2', null, '0', '13');
INSERT INTO `t_web_dept` VALUES ('14', '整车业务研发部', '11', '2', null, '0', '13');
INSERT INTO `t_web_dept` VALUES ('15', '物流系统研发部', '11', '2', null, '0', '14');
INSERT INTO `t_web_dept` VALUES ('16', '徐汇分公司', '2', '1', null, '0', '2');
INSERT INTO `t_web_dept` VALUES ('17', '研发部', '16', null, null, '0', '21');
INSERT INTO `t_web_dept` VALUES ('18', '快递系统研发部', '4', null, null, '0', '1');
INSERT INTO `t_web_dept` VALUES ('20', '流程中心', '4', null, null, '0', null);
INSERT INTO `t_web_dept` VALUES ('21', '渠道系统研发部', '22', null, null, '0', '1');
INSERT INTO `t_web_dept` VALUES ('22', '西安分公司', '2', null, null, '0', null);
INSERT INTO `t_web_dept` VALUES ('25', '程序员鼓励师', '16', null, null, '0', null);

-- ----------------------------
-- Table structure for `t_web_dict`
-- ----------------------------
DROP TABLE IF EXISTS `t_web_dict`;
CREATE TABLE `t_web_dict` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `data_type` varchar(50) NOT NULL DEFAULT '0' COMMENT ' 父ID ',
  `data_key` varchar(50) NOT NULL COMMENT ' 数据编码 ',
  `data_value` varchar(200) NOT NULL COMMENT ' 数据名称/值 ',
  `sorts` int(11) unsigned DEFAULT '1' COMMENT ' 顺序 ',
  `description` varchar(400) DEFAULT NULL COMMENT '数据描述',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- ----------------------------
-- Records of t_web_dict
-- ----------------------------
INSERT INTO `t_web_dict` VALUES ('2', 'data_scope', '1', '自定义数据权限', '1', '12');
INSERT INTO `t_web_dict` VALUES ('3', 'data_scope', '2', '全部数据权限', '2', '');
INSERT INTO `t_web_dict` VALUES ('4', 'data_scope', '3', '本部门数据权限', '3', '');
INSERT INTO `t_web_dict` VALUES ('5', 'data_scope', '4', '本部门及以下数据权限', '4', '');
INSERT INTO `t_web_dict` VALUES ('6', 'data_scope', '5', '仅本人数据权限', '5', '');
INSERT INTO `t_web_dict` VALUES ('9', 'sex', '1', '男', '1', '');
INSERT INTO `t_web_dict` VALUES ('10', 'sex', '2', '女', '2', '');

-- ----------------------------
-- Table structure for `t_web_logs`
-- ----------------------------
DROP TABLE IF EXISTS `t_web_logs`;
CREATE TABLE `t_web_logs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `loginuser` varchar(30) DEFAULT NULL,
  `vsername` varchar(30) DEFAULT NULL,
  `title` varchar(100) DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL,
  `ip` varchar(30) DEFAULT NULL,
  `createtime` datetime DEFAULT NULL,
  `duration` int(11) DEFAULT NULL,
  `request_method` varchar(30) DEFAULT NULL,
  `content_type` varchar(50) DEFAULT NULL,
  `request_params` varchar(2000) DEFAULT NULL,
  `response_result` varchar(2000) DEFAULT NULL,
  `state` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1584 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_web_logs
-- ----------------------------
INSERT INTO `t_web_logs` VALUES ('1518', null, null, '登录', 'http://localhost:8888/rest/user/login', '0:0:0:0:0:0:0:1', '2019-11-10 12:47:34', '2853', 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":50000,\"msg\":\"无效的用户名或密码\"}', '0');
INSERT INTO `t_web_logs` VALUES ('1519', null, null, '登录', 'http://localhost:8888/rest/user/login', '0:0:0:0:0:0:0:1', '2019-11-10 12:47:59', '7', 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":50000,\"msg\":\"无效的用户名或密码\"}', '0');
INSERT INTO `t_web_logs` VALUES ('1520', null, null, '登录', 'http://localhost:8888/rest/user/login', '0:0:0:0:0:0:0:1', '2019-11-10 12:48:06', '4', 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":50000,\"msg\":\"无效的用户名或密码\"}', '0');
INSERT INTO `t_web_logs` VALUES ('1521', null, null, '登录', 'http://localhost:8888/rest/user/login', '0:0:0:0:0:0:0:1', '2019-11-10 12:49:25', '2120', 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":20000,\"result\":\"JjUMQqFQdoEP8ipgMzoK1w==\"}', '1');
INSERT INTO `t_web_logs` VALUES ('1522', null, null, '退出', 'http://localhost:8888/rest/user/logout', '0:0:0:0:0:0:0:1', '2019-11-10 12:50:23', '3', 'GET', null, 'null', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1523', null, null, '登录', 'http://localhost:8888/rest/user/login', '0:0:0:0:0:0:0:1', '2019-11-10 12:50:37', '9', 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":20000,\"result\":\"K40GwCp75WtNOfVdYMhK/g==\"}', '1');
INSERT INTO `t_web_logs` VALUES ('1524', null, null, '退出', 'http://localhost:8888/rest/user/logout', '0:0:0:0:0:0:0:1', '2019-11-10 12:53:43', '2', 'GET', null, 'null', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1525', null, null, '登录', 'http://localhost:8888/rest/user/login', '0:0:0:0:0:0:0:1', '2019-11-10 12:53:46', '5', 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":20000,\"result\":\"HIxBBqcnWb8TymOF7PA+RQ==\"}', '1');
INSERT INTO `t_web_logs` VALUES ('1526', null, null, '登录', 'http://localhost:8888/rest/user/login', '0:0:0:0:0:0:0:1', '2019-11-10 12:55:06', '9', 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":20000,\"result\":\"BFqIJ7wB11ZOQXf+ztMSew==\"}', '1');
INSERT INTO `t_web_logs` VALUES ('1527', 'admin', '管理员', '修改角色', 'http://localhost:8888/rest/role/update', '0:0:0:0:0:0:0:1', '2019-11-10 13:33:44', '177', 'POST', 'application/json;charset=UTF-8', '{\"data_scope\":\"1\",\"description\":\"系统演示角色\",\"id\":2,\"limit\":0,\"name\":\"editor\",\"page\":0,\"permIds\":\"1,8,9,16,17,18,19,10,43,20,21,22,23,11,24,25,26,27\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1528', 'admin', '管理员', '修改角色', 'http://localhost:8888/rest/role/update', '0:0:0:0:0:0:0:1', '2019-11-10 14:37:55', '156', 'POST', 'application/json;charset=UTF-8', '{\"data_scope\":\"2\",\"description\":\"超级管理员\",\"id\":1,\"limit\":0,\"name\":\"admin\",\"page\":0,\"permIds\":\"32,33,34,35,1,100,8,9,16,17,18,19,10,43,20,21,22,23,11,24,25,26,27,4\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1529', 'admin', '管理员', '修改角色', 'http://localhost:8888/rest/role/update', '0:0:0:0:0:0:0:1', '2019-11-10 14:41:44', '114', 'POST', 'application/json;charset=UTF-8', '{\"data_scope\":\"2\",\"description\":\"超级管理员\",\"id\":1,\"limit\":0,\"name\":\"admin\",\"page\":0,\"permIds\":\"32,33,34,35,1,100,101,8,9,16,17,18,19,10,43,20,21,22,23,11,24,25,26,27,4\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1530', 'admin', '管理员', '修改角色', 'http://localhost:8888/rest/role/update', '0:0:0:0:0:0:0:1', '2019-11-10 14:57:38', '119', 'POST', 'application/json;charset=UTF-8', '{\"data_scope\":\"2\",\"description\":\"超级管理员\",\"id\":1,\"limit\":0,\"name\":\"admin\",\"page\":0,\"permIds\":\"150,151,152,32,33,34,35,1,100,101,8,9,16,17,18,19,10,43,20,21,22,23,11,24,25,26,27,4\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1531', 'admin', '管理员', '修改角色', 'http://localhost:8888/rest/role/update', '0:0:0:0:0:0:0:1', '2019-11-10 15:22:51', '117', 'POST', 'application/json;charset=UTF-8', '{\"data_scope\":\"2\",\"description\":\"超级管理员\",\"id\":1,\"limit\":0,\"name\":\"admin\",\"page\":0,\"permIds\":\"150,151,152,32,33,34,35,1,100,101,153,8,9,16,17,18,19,10,43,20,21,22,23,11,24,25,26,27,4\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1532', 'admin', '管理员', '修改角色', 'http://localhost:8888/rest/role/update', '0:0:0:0:0:0:0:1', '2019-11-10 15:29:46', '131', 'POST', 'application/json;charset=UTF-8', '{\"data_scope\":\"2\",\"description\":\"超级管理员\",\"id\":1,\"limit\":0,\"name\":\"admin\",\"page\":0,\"permIds\":\"150,151,152,32,33,34,35,1,100,101,153,154,155,8,9,16,17,18,19,10,43,20,21,22,23,11,24,25,26,27,4\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1533', null, null, '登录', 'http://localhost:8888/rest/user/login', '0:0:0:0:0:0:0:1', '2019-11-11 01:43:56', '4353', 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":20000,\"result\":\"Q8RNHQeba3iHki/SIsbQUQ==\"}', '1');
INSERT INTO `t_web_logs` VALUES ('1534', 'admin', '管理员', '添加用户', 'http://localhost:8888/rest/user/add', '0:0:0:0:0:0:0:1', '2019-11-11 03:49:47', '19', 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"email\":\"\",\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"1\",\"name\":\"test\",\"page\":0,\"password\":\"123456\",\"roleIds\":[2],\"state\":1,\"uid\":\"\",\"vserName\":\"w\"}', '{\"code\":50000,\"msg\":\"请分配部门\"}', '0');
INSERT INTO `t_web_logs` VALUES ('1535', 'admin', '管理员', '添加用户', 'http://localhost:8888/rest/user/add', '0:0:0:0:0:0:0:1', '2019-11-11 03:54:39', '1314', 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"email\":\"\",\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"1\",\"name\":\"test\",\"page\":0,\"password\":\"123456\",\"roleIds\":[2],\"state\":1,\"uid\":\"\",\"vserName\":\"w\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1536', 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 03:55:58', '260', 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"123456\",\"roleIds\":[1],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1537', 'admin', '管理员', '新增角色', 'http://localhost:8888/rest/role/add', '0:0:0:0:0:0:0:1', '2019-11-11 03:59:59', '419', 'POST', 'application/json;charset=UTF-8', '{\"description\":\"终端需求用户\",\"id\":12,\"limit\":0,\"name\":\"require\",\"page\":0,\"permIds\":\"1,100,101,153,154,155\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1538', 'admin', '管理员', '删除角色', 'http://localhost:8888/rest/role/delete', '0:0:0:0:0:0:0:1', '2019-11-11 04:00:15', '111', 'GET', null, 'id=11', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1539', 'admin', '管理员', '修改角色', 'http://localhost:8888/rest/role/update', '0:0:0:0:0:0:0:1', '2019-11-11 04:03:41', '425', 'POST', 'application/json;charset=UTF-8', '{\"data_scope\":\"1\",\"description\":\"服务模式管理者\",\"id\":2,\"limit\":0,\"name\":\"pattern\",\"page\":0,\"permIds\":\"150,151,152,1,18\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1540', null, null, '退出', 'http://localhost:8888/rest/user/logout', '0:0:0:0:0:0:0:1', '2019-11-11 04:18:59', '4', 'GET', null, 'null', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1541', null, null, '登录', 'http://localhost:8888/rest/user/login', '0:0:0:0:0:0:0:1', '2019-11-11 04:19:06', '19', 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":20000,\"result\":\"G3KTKSz3uPai9sP3yzbYDQ==\"}', '1');
INSERT INTO `t_web_logs` VALUES ('1542', 'admin', '管理员', '新增角色', 'http://localhost:8888/rest/role/add', '0:0:0:0:0:0:0:1', '2019-11-11 04:26:32', '17', 'POST', 'application/json;charset=UTF-8', '{\"description\":\"服务提供商角色\",\"limit\":0,\"name\":\"registry\",\"page\":0,\"permIds\":\"\"}', '{\"code\":50000,\"msg\":\"权限许可不能为空\"}', '0');
INSERT INTO `t_web_logs` VALUES ('1543', 'admin', '管理员', '新增角色', 'http://localhost:8888/rest/role/add', '0:0:0:0:0:0:0:1', '2019-11-11 04:26:40', '109', 'POST', 'application/json;charset=UTF-8', '{\"description\":\"服务提供商角色\",\"id\":13,\"limit\":0,\"name\":\"registry\",\"page\":0,\"permIds\":\"1\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1544', 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 04:26:56', '252', 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,13],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1545', 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 04:27:04', '251', 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,13],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1546', 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 04:27:09', '421', 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,13],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1547', 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 04:27:17', '328', 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,13,12],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1548', 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 04:27:26', '459', 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,13,12],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1549', 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 04:27:40', '384', 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,13,12,2],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1550', 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 04:27:49', '288', 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,13,12],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1551', 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 04:27:54', '518', 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,13,12,2],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1552', null, null, '退出', 'http://localhost:8888/rest/user/logout', '0:0:0:0:0:0:0:1', '2019-11-11 05:18:11', '2', 'GET', null, 'null', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1553', null, null, '登录', 'http://localhost:8888/rest/user/login', '0:0:0:0:0:0:0:1', '2019-11-11 05:18:13', '4', 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":20000,\"result\":\"48900fWelWHuSACklwLhcw==\"}', '1');
INSERT INTO `t_web_logs` VALUES ('1554', null, null, '退出', 'http://localhost:8888/rest/user/logout', '0:0:0:0:0:0:0:1', '2019-11-11 05:20:04', '1', 'GET', null, 'null', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1555', null, null, '登录', 'http://localhost:8888/rest/user/login', '0:0:0:0:0:0:0:1', '2019-11-11 05:23:11', '6', 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":20000,\"result\":\"UiQi9a2uEiyQRbLWuhChtw==\"}', '1');
INSERT INTO `t_web_logs` VALUES ('1556', null, null, '登录', 'http://localhost:8888/rest/user/login', '0:0:0:0:0:0:0:1', '2019-11-11 05:43:15', '4125', 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":20000,\"result\":\"ircNkshbDNrwsFzmXhMFkw==\"}', '1');
INSERT INTO `t_web_logs` VALUES ('1557', 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 09:18:09', '348', 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,12,2],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1558', 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 09:18:17', '445', 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,12,2,13],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1559', 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 09:18:40', '464', 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,12,2],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1560', 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 09:23:42', '513', 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"deptName\":\"青浦分公司\",\"deptid\":4,\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"17601269\",\"name\":\"admin\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[1,12,2,13],\"state\":1,\"uid\":\"1\",\"vserName\":\"管理员\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1561', 'admin', '管理员', '新增权限', 'http://localhost:8888/rest/permission/add', '0:0:0:0:0:0:0:1', '2019-11-11 09:32:03', '98', 'POST', 'application/json;charset=UTF-8', '{\"menu\":true,\"name\":\"服务管理\",\"parentId\":0,\"permission\":false,\"root\":true,\"sorts\":7,\"types\":0,\"url\":\"/service-mange\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1562', 'admin', '管理员', '新增权限', 'http://localhost:8888/rest/permission/add', '0:0:0:0:0:0:0:1', '2019-11-11 09:32:38', '58', 'POST', 'application/json;charset=UTF-8', '{\"menu\":true,\"name\":\"服务注册\",\"parentId\":156,\"permission\":false,\"root\":false,\"sorts\":1,\"types\":0,\"url\":\"/service-mange/add-service/\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1563', 'admin', '管理员', '修改角色', 'http://localhost:8888/rest/role/update', '0:0:0:0:0:0:0:1', '2019-11-11 09:33:09', '88', 'POST', 'application/json;charset=UTF-8', '{\"description\":\"服务提供商角色\",\"id\":13,\"limit\":0,\"name\":\"registry\",\"page\":0,\"permIds\":\"1,156,157\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1564', 'admin', '管理员', '修改角色', 'http://localhost:8888/rest/role/update', '0:0:0:0:0:0:0:1', '2019-11-11 09:42:22', '163', 'POST', 'application/json;charset=UTF-8', '{\"data_scope\":\"2\",\"description\":\"超级管理员\",\"id\":1,\"limit\":0,\"name\":\"admin\",\"page\":0,\"permIds\":\"1,100,101,153,154,155,150,151,152,156,157,8,9,16,17,18,19,10,43,20,21,22,23,11,24,25,26,27,32,33,34,35,4\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1565', 'admin', '管理员', '新增权限', 'http://localhost:8888/rest/permission/add', '0:0:0:0:0:0:0:1', '2019-11-11 09:44:50', '88', 'POST', 'application/json;charset=UTF-8', '{\"menu\":true,\"name\":\"搜索服务\",\"parentId\":156,\"permission\":false,\"root\":false,\"sorts\":2,\"types\":0,\"url\":\"/service-mange/service-category/\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1566', 'admin', '管理员', '修改权限', 'http://localhost:8888/rest/permission/update', '0:0:0:0:0:0:0:1', '2019-11-11 09:45:58', '77', 'POST', 'application/json;charset=UTF-8', '{\"id\":158,\"menu\":true,\"name\":\"搜索服务\",\"parentId\":156,\"permission\":false,\"root\":false,\"sorts\":2,\"types\":0,\"url\":\"/service-mange/list-service/\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1567', 'admin', '管理员', '新增权限', 'http://localhost:8888/rest/permission/add', '0:0:0:0:0:0:0:1', '2019-11-11 09:48:15', '64', 'POST', 'application/json;charset=UTF-8', '{\"menu\":true,\"name\":\"服务目录管理\",\"parentId\":156,\"permission\":false,\"root\":false,\"sorts\":3,\"types\":0,\"url\":\"/service-mange/service-category/\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1568', 'admin', '管理员', '修改角色', 'http://localhost:8888/rest/role/update', '0:0:0:0:0:0:0:1', '2019-11-11 09:58:01', '216', 'POST', 'application/json;charset=UTF-8', '{\"description\":\"服务提供商角色\",\"id\":13,\"limit\":0,\"name\":\"registry\",\"page\":0,\"permIds\":\"1,156,157,158,159\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1569', 'admin', '管理员', '修改角色', 'http://localhost:8888/rest/role/update', '0:0:0:0:0:0:0:1', '2019-11-11 09:58:07', '129', 'POST', 'application/json;charset=UTF-8', '{\"data_scope\":\"2\",\"description\":\"超级管理员\",\"id\":1,\"limit\":0,\"name\":\"admin\",\"page\":0,\"permIds\":\"1,100,101,153,154,155,150,151,152,156,157,158,159,8,9,16,17,18,19,10,43,20,21,22,23,11,24,25,26,27,32,33,34,35,4\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1570', 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 19:08:26', '421', 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"1\",\"name\":\"test\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[2,12],\"state\":1,\"uid\":\"4eca87e97a8b47e2816d4813d535e998\",\"vserName\":\"w\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1571', 'admin', '管理员', '新增权限', 'http://localhost:8888/rest/permission/add', '0:0:0:0:0:0:0:1', '2019-11-11 19:29:50', '100', 'POST', 'application/json;charset=UTF-8', '{\"menu\":true,\"name\":\"服务方案管理\",\"parentId\":0,\"permission\":false,\"root\":true,\"sorts\":5,\"types\":0,\"url\":\"/service-solution\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1572', 'admin', '管理员', '新增权限', 'http://localhost:8888/rest/permission/add', '0:0:0:0:0:0:0:1', '2019-11-11 19:30:11', '120', 'POST', 'application/json;charset=UTF-8', '{\"menu\":true,\"name\":\"查询服务方案\",\"parentId\":160,\"permission\":false,\"root\":false,\"sorts\":1,\"types\":0,\"url\":\"/service-solution/list-solution\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1573', 'admin', '管理员', '新增权限', 'http://localhost:8888/rest/permission/add', '0:0:0:0:0:0:0:1', '2019-11-11 19:30:31', '71', 'POST', 'application/json;charset=UTF-8', '{\"menu\":true,\"name\":\"进行中方案\",\"parentId\":160,\"permission\":false,\"root\":false,\"sorts\":2,\"types\":0,\"url\":\"/service-solution/list-by-user\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1574', 'admin', '管理员', '新增权限', 'http://localhost:8888/rest/permission/add', '0:0:0:0:0:0:0:1', '2019-11-11 19:31:01', '75', 'POST', 'application/json;charset=UTF-8', '{\"menu\":true,\"name\":\"已发起的方案\",\"parentId\":160,\"permission\":false,\"root\":false,\"sorts\":3,\"types\":0,\"url\":\"/service-solution/list-by-creator\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1575', 'admin', '管理员', '修改角色', 'http://localhost:8888/rest/role/update', '0:0:0:0:0:0:0:1', '2019-11-11 19:31:46', '121', 'POST', 'application/json;charset=UTF-8', '{\"description\":\"服务提供商角色\",\"id\":13,\"limit\":0,\"name\":\"registry\",\"page\":0,\"permIds\":\"1,160,161,162,163,156,157,158,159\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1576', null, null, '登录', 'http://localhost:8888/rest/user/login', '0:0:0:0:0:0:0:1', '2019-11-11 20:45:25', '49', 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":20000,\"result\":\"NlmIbHLF4M+ANRKObTBAeg==\"}', '1');
INSERT INTO `t_web_logs` VALUES ('1577', 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 21:11:20', '162', 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"1\",\"name\":\"test\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[2],\"state\":1,\"uid\":\"4eca87e97a8b47e2816d4813d535e998\",\"vserName\":\"w\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1578', 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 22:29:08', '243', 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"1\",\"name\":\"test\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[2,13],\"state\":1,\"uid\":\"4eca87e97a8b47e2816d4813d535e998\",\"vserName\":\"w\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1579', 'admin', '管理员', '修改用户', 'http://localhost:8888/rest/user/update', '0:0:0:0:0:0:0:1', '2019-11-11 22:29:16', '263', 'POST', 'application/json;charset=UTF-8', '{\"avatar\":\"pic\",\"introduction\":\"hello word\",\"limit\":0,\"mobile\":\"1\",\"name\":\"test\",\"page\":0,\"password\":\"E10ADC3949BA59ABBE56E057F20F883E\",\"roleIds\":[2],\"state\":1,\"uid\":\"4eca87e97a8b47e2816d4813d535e998\",\"vserName\":\"w\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1580', null, null, '登录', 'http://localhost:8888/rest/user/login', '0:0:0:0:0:0:0:1', '2019-11-15 10:00:28', '5343', 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":20000,\"result\":\"ENgulre39QpkPlrxF66nZA==\"}', '1');
INSERT INTO `t_web_logs` VALUES ('1581', 'admin', '管理员', '修改角色', 'http://localhost:8888/rest/role/update', '0:0:0:0:0:0:0:1', '2019-11-15 10:07:08', '475', 'POST', 'application/json;charset=UTF-8', '{\"data_scope\":\"2\",\"description\":\"超级管理员\",\"id\":1,\"limit\":0,\"name\":\"admin\",\"page\":0,\"permIds\":\"1,100,101,153,154,155,160,161,162,163,150,151,152,156,157,158,159,8,9,16,17,18,19,10,43,20,21,22,23,11,24,25,26,27,32,33,34,35,4\"}', '{\"code\":20000}', '1');
INSERT INTO `t_web_logs` VALUES ('1582', null, null, '登录', 'http://localhost:8888/rest/user/login', '0:0:0:0:0:0:0:1', '2019-11-15 10:25:49', '8', 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":20000,\"result\":\"3/bmQHJPO84ZxVT6UNtMLg==\"}', '1');
INSERT INTO `t_web_logs` VALUES ('1583', null, null, '登录', 'http://localhost:8888/rest/user/login', '0:0:0:0:0:0:0:1', '2019-11-15 10:26:51', '7', 'POST', 'application/json;charset=UTF-8', '{\"password\":\"123456\",\"username\":\"admin\"}', '{\"code\":20000,\"result\":\"fSZlzfbb/ACqLXZhrALieQ==\"}', '1');

-- ----------------------------
-- Table structure for `t_web_permission`
-- ----------------------------
DROP TABLE IF EXISTS `t_web_permission`;
CREATE TABLE `t_web_permission` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(30) NOT NULL,
  `parent_id` int(11) NOT NULL,
  `types` int(11) DEFAULT NULL,
  `i_frame` int(11) DEFAULT NULL COMMENT '是否外链',
  `url` varchar(150) DEFAULT NULL,
  `levels` int(11) DEFAULT NULL,
  `state` int(11) DEFAULT NULL,
  `sorts` int(11) DEFAULT NULL,
  `description` varchar(100) DEFAULT NULL,
  `component_name` varchar(50) DEFAULT NULL,
  `component_path` varchar(150) DEFAULT NULL,
  `icon` varchar(50) DEFAULT NULL COMMENT '图标',
  `cache` int(11) DEFAULT NULL,
  `hidden` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `parent_id` (`parent_id`),
  CONSTRAINT `t_web_permission_ibfk_1` FOREIGN KEY (`parent_id`) REFERENCES `t_web_permission` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=164 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_web_permission
-- ----------------------------
INSERT INTO `t_web_permission` VALUES ('0', '根', '0', '0', null, '/', null, null, null, null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('1', '首页', '0', '0', null, '/', null, null, '1', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('4', '外链', '0', '0', null, 'https://github.com/252956/vue-link-admin', null, null, '202', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('8', '系统权限', '0', '0', null, '/permission', null, null, '100', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('9', '用户管理', '8', '0', null, '/permission/user', null, null, '1', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('10', '角色管理', '8', '0', null, '/permission/role', null, null, '2', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('11', '权限管理', '8', '0', null, '/permission/permission', null, null, '3', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('16', '查询用户', '9', '1', null, '/rest/user/list', null, null, '200', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('17', '新增用户', '9', '1', null, '/rest/user/add', null, null, '201', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('18', '修改用户', '9', '1', null, '/rest/user/update', null, null, '202', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('19', '删除用户', '9', '1', null, '/rest/user/delete', null, null, '203', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('20', '查询列表', '10', '1', null, '/rest/role/list', null, null, '210', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('21', '新增角色', '10', '1', null, '/rest/role/add', null, null, '211', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('22', '修改角色', '10', '1', null, '/rest/role/update', null, null, '212', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('23', '删除角色', '10', '1', null, '/rest/role/delete', null, null, '213', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('24', '权限查询', '11', '1', null, '/rest/permission/all', null, null, '220', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('25', '新增权限', '11', '1', null, '/rest/permission/add', null, null, '221', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('26', '修改权限', '11', '1', null, '/rest/permission/update', null, null, '222', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('27', '删除权限', '11', '1', null, '/rest/permission/delete', null, null, '223', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('32', '系统监控', '0', '0', null, '/monitor', null, null, '101', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('33', '错误日志', '32', '0', null, '/monitor/error-log', null, null, '40', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('34', '业务日志', '32', '0', null, '/monitor/blog', null, null, '41', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('35', '查询', '34', '1', null, '/rest/logs/blog/list', null, null, null, null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('43', '数据权限', '10', '1', null, '/rest/role/saveDataScope', null, null, '1', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('100', '需求管理', '0', '0', null, '/requires', null, null, '2', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('101', '需求维护', '100', '0', null, '/requires/all-requires/index', null, null, '1', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('150', '服务模式管理', '0', '0', null, '/sp', null, null, '5', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('151', '偶对表维护', '150', '0', null, '/service-pattern/rpsp', null, null, '1', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('152', '服务模式维护', '150', '0', null, '/service-pattern/TableMain', null, null, '2', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('153', '需求模式维护', '100', '0', null, '/requires/all-rps/index', null, null, '2', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('154', '新增需求', '100', '0', null, '/requires/add-require/index', null, null, '3', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('155', '新增需求模式', '100', '0', null, '/requires/add-rp/index', null, null, '4', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('156', '服务管理', '0', '0', null, '/service-mange', null, null, '7', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('157', '服务注册', '156', '0', null, '/service-mange/add-service/', null, null, '1', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('158', '搜索服务', '156', '0', null, '/service-mange/list-service/', null, null, '2', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('159', '服务目录管理', '156', '0', null, '/service-mange/service-category/', null, null, '3', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('160', '服务方案管理', '0', '0', null, '/service-solution', null, null, '5', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('161', '查询服务方案', '160', '0', null, '/service-solution/list-solution', null, null, '1', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('162', '进行中方案', '160', '0', null, '/service-solution/list-by-user', null, null, '2', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('163', '已发起的方案', '160', '0', null, '/service-solution/list-by-creator', null, null, '3', null, null, null, null, null, null);

-- ----------------------------
-- Table structure for `t_web_role`
-- ----------------------------
DROP TABLE IF EXISTS `t_web_role`;
CREATE TABLE `t_web_role` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(30) NOT NULL,
  `levels` int(11) DEFAULT NULL COMMENT '新增用户时只能赋予比自己级别低的角色',
  `data_scope` varchar(11) DEFAULT NULL COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
  `description` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_web_role
-- ----------------------------
INSERT INTO `t_web_role` VALUES ('1', 'admin', null, '2', '超级管理员');
INSERT INTO `t_web_role` VALUES ('2', 'pattern', null, '1', '服务模式管理者');
INSERT INTO `t_web_role` VALUES ('12', 'require', null, null, '终端需求用户');
INSERT INTO `t_web_role` VALUES ('13', 'registry', null, null, '服务提供商角色');

-- ----------------------------
-- Table structure for `t_web_role_dept`
-- ----------------------------
DROP TABLE IF EXISTS `t_web_role_dept`;
CREATE TABLE `t_web_role_dept` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `role_id` int(11) NOT NULL,
  `dept_id` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- ----------------------------
-- Records of t_web_role_dept
-- ----------------------------
INSERT INTO `t_web_role_dept` VALUES ('8', '2', '17');
INSERT INTO `t_web_role_dept` VALUES ('9', '2', '6');

-- ----------------------------
-- Table structure for `t_web_role_permission`
-- ----------------------------
DROP TABLE IF EXISTS `t_web_role_permission`;
CREATE TABLE `t_web_role_permission` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `role_id` int(11) NOT NULL,
  `perm_id` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1604 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_web_role_permission
-- ----------------------------
INSERT INTO `t_web_role_permission` VALUES ('1468', '12', '1');
INSERT INTO `t_web_role_permission` VALUES ('1469', '12', '100');
INSERT INTO `t_web_role_permission` VALUES ('1470', '12', '101');
INSERT INTO `t_web_role_permission` VALUES ('1471', '12', '153');
INSERT INTO `t_web_role_permission` VALUES ('1472', '12', '154');
INSERT INTO `t_web_role_permission` VALUES ('1473', '12', '155');
INSERT INTO `t_web_role_permission` VALUES ('1474', '2', '150');
INSERT INTO `t_web_role_permission` VALUES ('1475', '2', '151');
INSERT INTO `t_web_role_permission` VALUES ('1476', '2', '152');
INSERT INTO `t_web_role_permission` VALUES ('1477', '2', '1');
INSERT INTO `t_web_role_permission` VALUES ('1478', '2', '18');
INSERT INTO `t_web_role_permission` VALUES ('1556', '13', '1');
INSERT INTO `t_web_role_permission` VALUES ('1557', '13', '160');
INSERT INTO `t_web_role_permission` VALUES ('1558', '13', '161');
INSERT INTO `t_web_role_permission` VALUES ('1559', '13', '162');
INSERT INTO `t_web_role_permission` VALUES ('1560', '13', '163');
INSERT INTO `t_web_role_permission` VALUES ('1561', '13', '156');
INSERT INTO `t_web_role_permission` VALUES ('1562', '13', '157');
INSERT INTO `t_web_role_permission` VALUES ('1563', '13', '158');
INSERT INTO `t_web_role_permission` VALUES ('1564', '13', '159');
INSERT INTO `t_web_role_permission` VALUES ('1565', '1', '1');
INSERT INTO `t_web_role_permission` VALUES ('1566', '1', '100');
INSERT INTO `t_web_role_permission` VALUES ('1567', '1', '101');
INSERT INTO `t_web_role_permission` VALUES ('1568', '1', '153');
INSERT INTO `t_web_role_permission` VALUES ('1569', '1', '154');
INSERT INTO `t_web_role_permission` VALUES ('1570', '1', '155');
INSERT INTO `t_web_role_permission` VALUES ('1571', '1', '160');
INSERT INTO `t_web_role_permission` VALUES ('1572', '1', '161');
INSERT INTO `t_web_role_permission` VALUES ('1573', '1', '162');
INSERT INTO `t_web_role_permission` VALUES ('1574', '1', '163');
INSERT INTO `t_web_role_permission` VALUES ('1575', '1', '150');
INSERT INTO `t_web_role_permission` VALUES ('1576', '1', '151');
INSERT INTO `t_web_role_permission` VALUES ('1577', '1', '152');
INSERT INTO `t_web_role_permission` VALUES ('1578', '1', '156');
INSERT INTO `t_web_role_permission` VALUES ('1579', '1', '157');
INSERT INTO `t_web_role_permission` VALUES ('1580', '1', '158');
INSERT INTO `t_web_role_permission` VALUES ('1581', '1', '159');
INSERT INTO `t_web_role_permission` VALUES ('1582', '1', '8');
INSERT INTO `t_web_role_permission` VALUES ('1583', '1', '9');
INSERT INTO `t_web_role_permission` VALUES ('1584', '1', '16');
INSERT INTO `t_web_role_permission` VALUES ('1585', '1', '17');
INSERT INTO `t_web_role_permission` VALUES ('1586', '1', '18');
INSERT INTO `t_web_role_permission` VALUES ('1587', '1', '19');
INSERT INTO `t_web_role_permission` VALUES ('1588', '1', '10');
INSERT INTO `t_web_role_permission` VALUES ('1589', '1', '43');
INSERT INTO `t_web_role_permission` VALUES ('1590', '1', '20');
INSERT INTO `t_web_role_permission` VALUES ('1591', '1', '21');
INSERT INTO `t_web_role_permission` VALUES ('1592', '1', '22');
INSERT INTO `t_web_role_permission` VALUES ('1593', '1', '23');
INSERT INTO `t_web_role_permission` VALUES ('1594', '1', '11');
INSERT INTO `t_web_role_permission` VALUES ('1595', '1', '24');
INSERT INTO `t_web_role_permission` VALUES ('1596', '1', '25');
INSERT INTO `t_web_role_permission` VALUES ('1597', '1', '26');
INSERT INTO `t_web_role_permission` VALUES ('1598', '1', '27');
INSERT INTO `t_web_role_permission` VALUES ('1599', '1', '32');
INSERT INTO `t_web_role_permission` VALUES ('1600', '1', '33');
INSERT INTO `t_web_role_permission` VALUES ('1601', '1', '34');
INSERT INTO `t_web_role_permission` VALUES ('1602', '1', '35');
INSERT INTO `t_web_role_permission` VALUES ('1603', '1', '4');

-- ----------------------------
-- Table structure for `t_web_user`
-- ----------------------------
DROP TABLE IF EXISTS `t_web_user`;
CREATE TABLE `t_web_user` (
  `uid` varchar(32) NOT NULL,
  `name` varchar(30) NOT NULL,
  `password` varchar(100) NOT NULL,
  `vsername` varchar(30) DEFAULT NULL,
  `mobile` varchar(50) DEFAULT NULL,
  `createTime` datetime DEFAULT NULL,
  `state` int(11) DEFAULT NULL,
  `deptid` varchar(11) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `lastLoginTime` datetime DEFAULT NULL,
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_web_user
-- ----------------------------
INSERT INTO `t_web_user` VALUES ('1', 'admin', 'E10ADC3949BA59ABBE56E057F20F883E', '管理员', '17601269', '2019-09-07 10:08:25', '1', '4', null, null);
INSERT INTO `t_web_user` VALUES ('2', 'editor', 'E10ADC3949BA59ABBE56E057F20F883E', '测试员1', '121212121212', '2019-09-09 16:40:43', '1', '16', '', null);
INSERT INTO `t_web_user` VALUES ('4eca87e97a8b47e2816d4813d535e998', 'test', 'E10ADC3949BA59ABBE56E057F20F883E', 'w', '1', '2019-11-11 03:54:40', '1', null, null, null);
INSERT INTO `t_web_user` VALUES ('ad904a794a10434b8dec1de8ce23a288', '辉桑', 'E10ADC3949BA59ABBE56E057F20F883E', '辉桑', '1111111', '2019-09-18 13:47:51', '0', '20', null, null);
INSERT INTO `t_web_user` VALUES ('b88bb916dc054870ae124d92710ac3d3', '云桑', 'E10ADC3949BA59ABBE56E057F20F883E', '云桑', '1760126', '2019-09-18 11:11:39', '0', '18', null, null);
INSERT INTO `t_web_user` VALUES ('c2bd6773d48643a9ac4540a551ba6ffb', '用嗓', 'E10ADC3949BA59ABBE56E057F20F883E', '用嗓', '22222', '2019-09-18 15:16:13', '0', '8', null, null);

-- ----------------------------
-- Table structure for `t_web_user_role`
-- ----------------------------
DROP TABLE IF EXISTS `t_web_user_role`;
CREATE TABLE `t_web_user_role` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` varchar(32) NOT NULL,
  `role_id` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=139 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_web_user_role
-- ----------------------------
INSERT INTO `t_web_user_role` VALUES ('22', '93bad36e94ab48ab977f9718147c573f', '2');
INSERT INTO `t_web_user_role` VALUES ('39', 'ab334041dc2c4786a7bddb49bf8b7816', '2');
INSERT INTO `t_web_user_role` VALUES ('40', 'ab334041dc2c4786a7bddb49bf8b7816', '8');
INSERT INTO `t_web_user_role` VALUES ('41', 'ab334041dc2c4786a7bddb49bf8b7816', '10');
INSERT INTO `t_web_user_role` VALUES ('42', 'ab334041dc2c4786a7bddb49bf8b7816', '9');
INSERT INTO `t_web_user_role` VALUES ('54', '696413831f394ac7b502e828e9ccda3e', '1');
INSERT INTO `t_web_user_role` VALUES ('55', '6535f71edf3d4e5f9891426bda3de1a1', '1');
INSERT INTO `t_web_user_role` VALUES ('56', '54136c2416984fa196f970d715e807e1', '1');
INSERT INTO `t_web_user_role` VALUES ('57', '6b6f0cbdda8d464c90ac58e68a37694e', '2');
INSERT INTO `t_web_user_role` VALUES ('58', '4b452255b3be4fc6829e6db2922257e1', '2');
INSERT INTO `t_web_user_role` VALUES ('59', '8dc0a90caeed4310a9c499ef3f1d3c1d', '1');
INSERT INTO `t_web_user_role` VALUES ('71', 'fa350415ebcc43c2a86cc0cbad98a0a2', '2');
INSERT INTO `t_web_user_role` VALUES ('79', '2', '2');
INSERT INTO `t_web_user_role` VALUES ('80', 'dde9b279949e4e76ac3fff531d712227', '11');
INSERT INTO `t_web_user_role` VALUES ('82', '2a1d17d2f4184e238816fd8b96195a3e', '2');
INSERT INTO `t_web_user_role` VALUES ('87', 'b730512de92c4689a87ed0fdd1e2bffc', '2');
INSERT INTO `t_web_user_role` VALUES ('89', 'ad904a794a10434b8dec1de8ce23a288', '2');
INSERT INTO `t_web_user_role` VALUES ('91', 'c2bd6773d48643a9ac4540a551ba6ffb', '2');
INSERT INTO `t_web_user_role` VALUES ('93', 'b88bb916dc054870ae124d92710ac3d3', '2');
INSERT INTO `t_web_user_role` VALUES ('129', '1', '1');
INSERT INTO `t_web_user_role` VALUES ('130', '1', '12');
INSERT INTO `t_web_user_role` VALUES ('131', '1', '2');
INSERT INTO `t_web_user_role` VALUES ('132', '1', '13');
INSERT INTO `t_web_user_role` VALUES ('138', '4eca87e97a8b47e2816d4813d535e998', '2');
