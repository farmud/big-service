/*
Navicat MySQL Data Transfer

Source Server         : 192.168.42.159
Source Server Version : 50724
Source Host           : 192.168.42.159:31291
Source Database       : big_service

Target Server Type    : MYSQL
Target Server Version : 50724
File Encoding         : 65001

Date: 2019-12-10 18:54:19
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for service
-- ----------------------------
DROP TABLE IF EXISTS `service`;
CREATE TABLE `service` (
  `service_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `create_timestamp` datetime(6) DEFAULT NULL,
  `removed` bit(1) NOT NULL,
  `service_name` varchar(255) DEFAULT NULL,
  `service_path` varchar(255) DEFAULT NULL,
  `service_type` varchar(255) DEFAULT NULL,
  `text_description` varchar(255) DEFAULT NULL,
  `version` varchar(255) DEFAULT NULL,
  `provider_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`service_id`),
  KEY `FKoqygp74pbdmx8qpu546o91d6a` (`provider_id`) USING BTREE,
  CONSTRAINT `service_ibfk_1` FOREIGN KEY (`provider_id`) REFERENCES `service_provider` (`provider_id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Table structure for service_api
-- ----------------------------
DROP TABLE IF EXISTS `service_api`;
CREATE TABLE `service_api` (
  `api_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `api_type` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `removed` bit(1) NOT NULL,
  `template_context` varchar(255) DEFAULT NULL,
  `has_output` bigint(20) DEFAULT NULL,
  `service_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`api_id`),
  KEY `FKicv9695qs93ho2xt60may71p7` (`has_output`) USING BTREE,
  KEY `FKfxfcgkbwefbogx9gc6ea6bhhq` (`service_id`) USING BTREE,
  CONSTRAINT `service_api_ibfk_1` FOREIGN KEY (`service_id`) REFERENCES `service` (`service_id`),
  CONSTRAINT `service_api_ibfk_2` FOREIGN KEY (`has_output`) REFERENCES `service_io` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Table structure for service_api_role_mapping
-- ----------------------------
DROP TABLE IF EXISTS `service_api_role_mapping`;
CREATE TABLE `service_api_role_mapping` (
  `api_id` bigint(20) NOT NULL,
  `name` varchar(30) NOT NULL,
  `service_id` bigint(20) NOT NULL,
  PRIMARY KEY (`api_id`,`name`,`service_id`),
  KEY `FK760crhvxh3qttb6c64dv9fey1` (`name`,`service_id`) USING BTREE,
  CONSTRAINT `service_api_role_mapping_ibfk_1` FOREIGN KEY (`api_id`) REFERENCES `service_api` (`api_id`),
  CONSTRAINT `service_api_role_mapping_ibfk_2` FOREIGN KEY (`name`, `service_id`) REFERENCES `service_role` (`name`, `service_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Table structure for service_category
-- ----------------------------
DROP TABLE IF EXISTS `service_category`;
CREATE TABLE `service_category` (
  `category_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `catelogy_name` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `removed` bit(1) NOT NULL,
  `parent_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`category_id`),
  KEY `FK44uaiwk92hhxa5nbk0grrw9n9` (`parent_id`) USING BTREE,
  CONSTRAINT `service_category_ibfk_1` FOREIGN KEY (`parent_id`) REFERENCES `service_category` (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Table structure for service_category_mapping
-- ----------------------------
DROP TABLE IF EXISTS `service_category_mapping`;
CREATE TABLE `service_category_mapping` (
  `service_id` bigint(20) NOT NULL,
  `category_id` bigint(20) NOT NULL,
  `full_link` bit(1) DEFAULT NULL,
  PRIMARY KEY (`service_id`,`category_id`),
  KEY `FKg2b4bhl5jl1io8m9me2fq2quk` (`category_id`) USING BTREE,
  CONSTRAINT `service_category_mapping_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `service_category` (`category_id`),
  CONSTRAINT `service_category_mapping_ibfk_2` FOREIGN KEY (`service_id`) REFERENCES `service` (`service_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Table structure for service_deployment
-- ----------------------------
DROP TABLE IF EXISTS `service_deployment`;
CREATE TABLE `service_deployment` (
  `deployment_type` varchar(255) DEFAULT NULL,
  `docker_image` varchar(255) DEFAULT NULL,
  `git_branch` varchar(255) DEFAULT NULL,
  `git_url` varchar(255) DEFAULT NULL,
  `s2i_image` varchar(255) DEFAULT NULL,
  `s2i_version` varchar(255) DEFAULT NULL,
  `service_service_id` bigint(20) NOT NULL,
  `protocol` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`service_service_id`),
  CONSTRAINT `service_deployment_ibfk_1` FOREIGN KEY (`service_service_id`) REFERENCES `service` (`service_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Table structure for service_io
-- ----------------------------
DROP TABLE IF EXISTS `service_io`;
CREATE TABLE `service_io` (
  `io_type` varchar(30) NOT NULL,
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `comment` varchar(255) DEFAULT NULL,
  `xsd_type` varchar(255) DEFAULT NULL,
  `rank` int(11) DEFAULT NULL,
  `api_id` bigint(20) DEFAULT NULL,
  `parameter_name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKo0rilphb7qd4lvgt4pu00ycbl` (`api_id`) USING BTREE,
  CONSTRAINT `service_io_ibfk_1` FOREIGN KEY (`api_id`) REFERENCES `service_api` (`api_id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Table structure for service_provider
-- ----------------------------
DROP TABLE IF EXISTS `service_provider`;
CREATE TABLE `service_provider` (
  `provider_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `location` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `removed` bit(1) DEFAULT NULL,
  PRIMARY KEY (`provider_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Table structure for service_role
-- ----------------------------
DROP TABLE IF EXISTS `service_role`;
CREATE TABLE `service_role` (
  `name` varchar(30) NOT NULL,
  `service_id` bigint(20) NOT NULL,
  PRIMARY KEY (`name`,`service_id`),
  KEY `FKafffub47uh7i8566emjwqlb49` (`service_id`) USING BTREE,
  CONSTRAINT `service_role_ibfk_1` FOREIGN KEY (`service_id`) REFERENCES `service` (`service_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Table structure for service_solution
-- ----------------------------
DROP TABLE IF EXISTS `service_solution`;
CREATE TABLE `service_solution` (
  `id` bigint(20) NOT NULL,
  `create_timestamp` datetime(6) DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 DEFAULT NULL,
  `finish_timestamp` datetime(6) DEFAULT NULL,
  `initial_timestamp` datetime(6) DEFAULT NULL,
  `operation_url` varchar(255) CHARACTER SET utf8mb4 DEFAULT NULL,
  `require_id` int(11) DEFAULT NULL,
  `start_timestamp` datetime(6) DEFAULT NULL,
  `state` varchar(255) CHARACTER SET utf8mb4 DEFAULT NULL,
  `creator_id` varchar(32) CHARACTER SET utf8 DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKiksbpw14ss0y0quj58galtmxw` (`creator_id`),
  CONSTRAINT `FKiksbpw14ss0y0quj58galtmxw` FOREIGN KEY (`creator_id`) REFERENCES `t_web_user` (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Table structure for service_status
-- ----------------------------
DROP TABLE IF EXISTS `service_status`;
CREATE TABLE `service_status` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `activity_name` varchar(255) CHARACTER SET utf8mb4 DEFAULT NULL,
  `current_value` varchar(255) CHARACTER SET utf8mb4 DEFAULT NULL,
  `output_var` varchar(255) CHARACTER SET utf8mb4 DEFAULT NULL,
  `role_assignee` varchar(255) CHARACTER SET utf8mb4 DEFAULT NULL,
  `service_stage` varchar(255) CHARACTER SET utf8mb4 DEFAULT NULL,
  `user_assignee` varchar(255) CHARACTER SET utf8mb4 DEFAULT NULL,
  `service_id` bigint(20) DEFAULT NULL,
  `session_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKs2o6a0679msixqql14n4rrtav` (`service_id`),
  KEY `FKi16vl3ygl8ha33bk6gaphpys9` (`session_id`),
  CONSTRAINT `FKi16vl3ygl8ha33bk6gaphpys9` FOREIGN KEY (`session_id`) REFERENCES `solution_instance` (`solution_id`),
  CONSTRAINT `FKs2o6a0679msixqql14n4rrtav` FOREIGN KEY (`service_id`) REFERENCES `service` (`service_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Table structure for solution_instance
-- ----------------------------
DROP TABLE IF EXISTS `solution_instance`;
CREATE TABLE `solution_instance` (
  `deploy_id` varchar(255) CHARACTER SET utf8mb4 DEFAULT NULL,
  `life_span` bigint(20) DEFAULT NULL,
  `process_definition_id` varchar(255) CHARACTER SET utf8mb4 DEFAULT NULL,
  `process_id` varchar(255) CHARACTER SET utf8mb4 DEFAULT NULL,
  `solution_id` bigint(20) NOT NULL,
  PRIMARY KEY (`solution_id`),
  CONSTRAINT `FK77mlxuyi41y72qeq51xf26xl6` FOREIGN KEY (`solution_id`) REFERENCES `service_solution` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Table structure for solution_instance_temp_vars
-- ----------------------------
DROP TABLE IF EXISTS `solution_instance_temp_vars`;
CREATE TABLE `solution_instance_temp_vars` (
  `solution_instance_solution_id` bigint(20) NOT NULL,
  `temp_vars` varchar(255) CHARACTER SET utf8mb4 DEFAULT NULL,
  `temp_vars_key` varchar(255) CHARACTER SET utf8mb4 NOT NULL,
  PRIMARY KEY (`solution_instance_solution_id`,`temp_vars_key`),
  CONSTRAINT `FKmcua93btoigbl90xdxq5a25vp` FOREIGN KEY (`solution_instance_solution_id`) REFERENCES `solution_instance` (`solution_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Table structure for t_video
-- ----------------------------
DROP TABLE IF EXISTS `t_video`;
CREATE TABLE `t_video` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) DEFAULT NULL,
  `path` varchar(100) DEFAULT NULL,
  `createtime` datetime DEFAULT NULL,
  `url` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Table structure for t_web_datascope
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
-- Table structure for t_web_dept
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
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Table structure for t_web_dict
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
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Table structure for t_web_logs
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
) ENGINE=InnoDB AUTO_INCREMENT=1892 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Table structure for t_web_permission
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
) ENGINE=InnoDB AUTO_INCREMENT=172 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Table structure for t_web_role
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
-- Table structure for t_web_role_dept
-- ----------------------------
DROP TABLE IF EXISTS `t_web_role_dept`;
CREATE TABLE `t_web_role_dept` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `role_id` int(11) NOT NULL,
  `dept_id` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Table structure for t_web_role_permission
-- ----------------------------
DROP TABLE IF EXISTS `t_web_role_permission`;
CREATE TABLE `t_web_role_permission` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `role_id` int(11) NOT NULL,
  `perm_id` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1792 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Table structure for t_web_user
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
-- Table structure for t_web_user_role
-- ----------------------------
DROP TABLE IF EXISTS `t_web_user_role`;
CREATE TABLE `t_web_user_role` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` varchar(32) NOT NULL,
  `role_id` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=143 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Table structure for user_group
-- ----------------------------
DROP TABLE IF EXISTS `user_group`;
CREATE TABLE `user_group` (
  `group_name` varchar(30) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`group_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Table structure for user_group_mapping
-- ----------------------------
DROP TABLE IF EXISTS `user_group_mapping`;
CREATE TABLE `user_group_mapping` (
  `group_name` varchar(30) NOT NULL,
  `uid` varchar(32) CHARACTER SET utf8 NOT NULL,
  PRIMARY KEY (`group_name`,`uid`),
  KEY `FKgwx4tfdypthp5trrih8butph3` (`uid`),
  CONSTRAINT `FK4v4xtjf0ayrqatcdc4x5kylsq` FOREIGN KEY (`group_name`) REFERENCES `user_group` (`group_name`),
  CONSTRAINT `FKgwx4tfdypthp5trrih8butph3` FOREIGN KEY (`uid`) REFERENCES `t_web_user` (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
