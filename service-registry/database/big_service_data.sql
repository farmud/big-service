/*
Navicat MySQL Data Transfer

Source Server         : 192.168.42.159
Source Server Version : 50724
Source Host           : 192.168.42.159:31291
Source Database       : big_service

Target Server Type    : MYSQL
Target Server Version : 50724
File Encoding         : 65001

Date: 2019-12-10 18:57:26
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Records of service
-- ----------------------------
INSERT INTO `service` VALUES ('16', '2019-11-22 14:52:39.848000', '\0', 'call120', null, 'UI', 'call120', '1.0', '1');
INSERT INTO `service` VALUES ('17', '2019-11-24 14:00:41.528000', '\0', 'cure', null, 'UI', '治疗', '1.0', '1');
INSERT INTO `service` VALUES ('18', '2019-11-24 14:29:50.813000', '\0', 'inform_family', null, 'UI', '通知家属', '1.0', '1');
INSERT INTO `service` VALUES ('19', '2019-12-09 09:09:37.636000', '\0', 'make_random', null, 'API', '生成一个随机数', '0.0.1', '2');

-- ----------------------------
-- Records of service_api
-- ----------------------------
INSERT INTO `service_api` VALUES ('5', 'FINISH', '结束服务', '\0', 'http://192.168.42.159:30548/rest/finish/call120/${sessionId}', '5', '16');
INSERT INTO `service_api` VALUES ('6', 'VIEW', '查看救护车进度', '\0', 'http://192.168.42.159:30548/call120.html?sessionId=${sessionId}', null, '16');
INSERT INTO `service_api` VALUES ('7', 'ASYNC_REQUEST', '发起请求', '\0', 'http://192.168.42.159:30548/rest/create/call120/${sessionId}', '6', '16');
INSERT INTO `service_api` VALUES ('8', 'VIEW', '更新救护车进度', '\0', 'http://192.168.42.159:30548/call120hs.html?sessionId=${sessionId}', null, '16');
INSERT INTO `service_api` VALUES ('9', 'ASYNC_REQUEST', '发起请求', '\0', 'http://192.168.42.159:30548/rest/create/cure/${sessionId}', '7', '17');
INSERT INTO `service_api` VALUES ('10', 'FINISH', '结束服务', '\0', 'http://192.168.42.159:30548/rest/finish/cure/${sessionId}', '8', '17');
INSERT INTO `service_api` VALUES ('11', 'VIEW', '查看病人的状况', '\0', 'http://192.168.42.159:30548/cure_family.html?sessionId=${sessionId}', null, '17');
INSERT INTO `service_api` VALUES ('12', 'VIEW', '添加诊断结论', '\0', 'http://192.168.42.159:30548/cure_doctor.html?sessionId=${sessionId}', null, '17');
INSERT INTO `service_api` VALUES ('13', 'FINISH', '结束服务', '\0', 'http://192.168.42.159:30548/rest/finish/inform-family/${sessionId}', '9', '18');
INSERT INTO `service_api` VALUES ('14', 'ASYNC_REQUEST', '发起请求', '\0', 'http://192.168.42.159:30548/rest/create/inform-family/${sessionId}', '10', '18');
INSERT INTO `service_api` VALUES ('15', 'VIEW', '更新自身状态', '\0', 'http://192.168.42.159:30548/inform_family.html?sessionId=${sessionId}', null, '18');
INSERT INTO `service_api` VALUES ('16', 'VIEW', '查看病人状态', '\0', 'http://192.168.42.159:30548/inform_family_fm.html?sessionId=${sessionId}', null, '18');
INSERT INTO `service_api` VALUES ('17', 'SYNC_REQUEST', '生成一定指定范围内的随机数', '\0', 'http://rest-demo-linan.192.168.42.159.nip.io/?range_from=${param_range_from}&range_to=${param_range_to}', '11', '19');

-- ----------------------------
-- Records of service_api_role_mapping
-- ----------------------------
INSERT INTO `service_api_role_mapping` VALUES ('5', '医生', '16');
INSERT INTO `service_api_role_mapping` VALUES ('8', '医生', '16');
INSERT INTO `service_api_role_mapping` VALUES ('10', '医生', '17');
INSERT INTO `service_api_role_mapping` VALUES ('12', '医生', '17');
INSERT INTO `service_api_role_mapping` VALUES ('11', '家属', '17');
INSERT INTO `service_api_role_mapping` VALUES ('16', '家属', '18');
INSERT INTO `service_api_role_mapping` VALUES ('6', '病人', '16');
INSERT INTO `service_api_role_mapping` VALUES ('15', '病人', '18');

-- ----------------------------
-- Records of service_category
-- ----------------------------
INSERT INTO `service_category` VALUES ('1', '交通', '交通类服务', '\0', null);
INSERT INTO `service_category` VALUES ('2', '租车', '各类与租车相关的业务', '\0', '1');
INSERT INTO `service_category` VALUES ('3', '出租车', '出租车', '\0', '2');
INSERT INTO `service_category` VALUES ('4', '顺风车', '顺风车', '\0', '2');
INSERT INTO `service_category` VALUES ('5', '健康养老', '健康养老', '\0', null);
INSERT INTO `service_category` VALUES ('6', '医疗保健', '医疗保健', '\0', '5');
INSERT INTO `service_category` VALUES ('7', '日常娱乐', '日常娱乐', '\0', '5');
INSERT INTO `service_category` VALUES ('8', '看护', '看护', '\0', '5');
INSERT INTO `service_category` VALUES ('9', '保姆', '保姆', '\0', '8');
INSERT INTO `service_category` VALUES ('10', '清洁工', '清洁工', '\0', '8');
INSERT INTO `service_category` VALUES ('11', '护理员', '护理员', '', '7');

-- ----------------------------
-- Records of service_category_mapping
-- ----------------------------
INSERT INTO `service_category_mapping` VALUES ('16', '1', '\0');
INSERT INTO `service_category_mapping` VALUES ('16', '2', '\0');
INSERT INTO `service_category_mapping` VALUES ('16', '3', '');
INSERT INTO `service_category_mapping` VALUES ('16', '5', '\0');
INSERT INTO `service_category_mapping` VALUES ('16', '6', '');
INSERT INTO `service_category_mapping` VALUES ('17', '5', '\0');
INSERT INTO `service_category_mapping` VALUES ('17', '6', '');
INSERT INTO `service_category_mapping` VALUES ('18', '5', '\0');
INSERT INTO `service_category_mapping` VALUES ('18', '8', '');
INSERT INTO `service_category_mapping` VALUES ('18', '9', '');
INSERT INTO `service_category_mapping` VALUES ('18', '10', '');
INSERT INTO `service_category_mapping` VALUES ('19', '5', '\0');
INSERT INTO `service_category_mapping` VALUES ('19', '7', '');

-- ----------------------------
-- Records of service_deployment
-- ----------------------------
INSERT INTO `service_deployment` VALUES ('EXTERNAL', null, null, null, null, null, '16', null);
INSERT INTO `service_deployment` VALUES ('EXTERNAL', null, null, null, null, null, '17', null);
INSERT INTO `service_deployment` VALUES ('EXTERNAL', null, null, null, null, null, '18', null);
INSERT INTO `service_deployment` VALUES ('EXTERNAL', '', '', '', '', '', '19', 'default');

-- ----------------------------
-- Records of service_io
-- ----------------------------
INSERT INTO `service_io` VALUES ('output', '5', '请求结果', 'xsd:string', null, null, null);
INSERT INTO `service_io` VALUES ('output', '6', '请求是否成功', 'xsd:bool', null, null, null);
INSERT INTO `service_io` VALUES ('output', '7', '请求是否成功', 'xsd:bool', null, null, null);
INSERT INTO `service_io` VALUES ('output', '8', '诊断结果及历史', 'xsd:object', null, null, null);
INSERT INTO `service_io` VALUES ('output', '9', '诊断结果及历史', 'xsd:object', null, null, null);
INSERT INTO `service_io` VALUES ('output', '10', '请求是否成功', 'xsd:bool', null, null, null);
INSERT INTO `service_io` VALUES ('output', '11', '生成的随机数', 'xsd:int', null, null, null);
INSERT INTO `service_io` VALUES ('input', '12', '区间起始，默认为0', 'xsd:int', '0', '17', 'range_from');
INSERT INTO `service_io` VALUES ('input', '13', '区间结束，默认为100', 'xsd:int', '1', '17', 'range_to');

-- ----------------------------
-- Records of service_provider
-- ----------------------------
INSERT INTO `service_provider` VALUES ('1', '哈尔滨工业大学', 'ICES', '\0');
INSERT INTO `service_provider` VALUES ('2', '杭州', '阿里巴巴', '\0');

-- ----------------------------
-- Records of service_role
-- ----------------------------
INSERT INTO `service_role` VALUES ('医生', '16');
INSERT INTO `service_role` VALUES ('病人', '16');
INSERT INTO `service_role` VALUES ('医生', '17');
INSERT INTO `service_role` VALUES ('家属', '17');
INSERT INTO `service_role` VALUES ('家属', '18');
INSERT INTO `service_role` VALUES ('病人', '18');

-- ----------------------------
-- Records of service_solution
-- ----------------------------
INSERT INTO `service_solution` VALUES ('6191598028801024', null, '老年人旅行', null, '2019-11-25 00:45:53.912000', null, '1', null, 'INITIALIZATION', '4eedea4fec0b4a48b2378c7b254ecbf9');
INSERT INTO `service_solution` VALUES ('6191605793113088', '2019-11-25 01:01:07.318000', '治病', null, '2019-11-25 00:47:52.386000', 'http://flowable-linan.192.168.42.159.nip.io/flowable-explorer/modeler.html?modelId=1574643009.142759', '8', '2019-11-25 09:06:03.000000', 'RUNNING', '4eedea4fec0b4a48b2378c7b254ecbf9');
INSERT INTO `service_solution` VALUES ('6191609759613952', null, '治病', null, '2019-11-25 00:48:52.910000', null, '2', null, 'INITIALIZATION', '4eedea4fec0b4a48b2378c7b254ecbf9');
INSERT INTO `service_solution` VALUES ('6191610320339968', null, '维修', null, '2019-11-25 00:49:01.466000', null, '3', null, 'INITIALIZATION', '4eedea4fec0b4a48b2378c7b254ecbf9');

-- ----------------------------
-- Records of service_status
-- ----------------------------
INSERT INTO `service_status` VALUES ('1', null, '{}', null, null, 'CREATED', null, '17', '6191605793113088');
INSERT INTO `service_status` VALUES ('2', '呼叫120_0', '{}', 'ui_var2', '病人,医生', 'RUNNING', '医生病人', '16', '6191605793113088');
INSERT INTO `service_status` VALUES ('3', '通知家属_0', '{}', 'ui_var3', '家属,病人', 'RUNNING', '病人家属', '18', '6191605793113088');

-- ----------------------------
-- Records of solution_instance
-- ----------------------------
INSERT INTO `solution_instance` VALUES ('0f62b02f-0f1f-11ea-b1fd-e86a645af2d5', '86400000', 'process:1:0fcac0d2-0f1f-11ea-b1fd-e86a645af2d5', '0fe43c43-0f1f-11ea-b1fd-e86a645af2d5', '6191605793113088');

-- ----------------------------
-- Records of solution_instance_temp_vars
-- ----------------------------

-- ----------------------------
-- Records of t_web_permission
-- ----------------------------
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
INSERT INTO `t_web_permission` VALUES ('164', '根', '0', '0', null, '/', null, null, null, null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('165', '用户组管理', '8', '0', null, '/permission/user-group', null, null, '5', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('166', '查询用户组', '165', '1', null, '/user-group/list', null, null, '1', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('167', '添加用户组', '165', '1', null, '/user-group/add', null, null, '2', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('168', '修改用户组', '165', '1', null, '/user-group/update', null, null, '3', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('169', '删除用户组', '165', '1', null, '/user-group/delete', null, null, '4', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('170', '服务提供商管理', '156', '0', null, '/service-mange/service-provider/', null, null, '6', null, null, null, null, null, null);
INSERT INTO `t_web_permission` VALUES ('171', '服务API列表查看', '156', '0', null, '/service-mange/list-service/list-api', null, null, '7', null, null, null, null, null, null);

-- ----------------------------
-- Records of t_web_role
-- ----------------------------
INSERT INTO `t_web_role` VALUES ('1', 'admin', null, '2', '超级管理员');
INSERT INTO `t_web_role` VALUES ('2', 'pattern', null, '1', '服务模式管理者');
INSERT INTO `t_web_role` VALUES ('12', 'require', null, null, '终端需求用户');
INSERT INTO `t_web_role` VALUES ('13', 'registry', null, null, '服务提供商角色');

-- ----------------------------
-- Records of t_web_role_dept
-- ----------------------------
INSERT INTO `t_web_role_dept` VALUES ('8', '2', '17');
INSERT INTO `t_web_role_dept` VALUES ('9', '2', '6');

-- ----------------------------
-- Records of t_web_role_permission
-- ----------------------------
INSERT INTO `t_web_role_permission` VALUES ('1712', '1', '1');
INSERT INTO `t_web_role_permission` VALUES ('1713', '1', '100');
INSERT INTO `t_web_role_permission` VALUES ('1714', '1', '101');
INSERT INTO `t_web_role_permission` VALUES ('1715', '1', '153');
INSERT INTO `t_web_role_permission` VALUES ('1716', '1', '154');
INSERT INTO `t_web_role_permission` VALUES ('1717', '1', '155');
INSERT INTO `t_web_role_permission` VALUES ('1718', '1', '150');
INSERT INTO `t_web_role_permission` VALUES ('1719', '1', '151');
INSERT INTO `t_web_role_permission` VALUES ('1720', '1', '152');
INSERT INTO `t_web_role_permission` VALUES ('1721', '1', '156');
INSERT INTO `t_web_role_permission` VALUES ('1722', '1', '157');
INSERT INTO `t_web_role_permission` VALUES ('1723', '1', '158');
INSERT INTO `t_web_role_permission` VALUES ('1724', '1', '159');
INSERT INTO `t_web_role_permission` VALUES ('1725', '1', '170');
INSERT INTO `t_web_role_permission` VALUES ('1726', '1', '171');
INSERT INTO `t_web_role_permission` VALUES ('1727', '1', '32');
INSERT INTO `t_web_role_permission` VALUES ('1728', '1', '33');
INSERT INTO `t_web_role_permission` VALUES ('1729', '1', '34');
INSERT INTO `t_web_role_permission` VALUES ('1730', '1', '35');
INSERT INTO `t_web_role_permission` VALUES ('1731', '1', '160');
INSERT INTO `t_web_role_permission` VALUES ('1732', '1', '161');
INSERT INTO `t_web_role_permission` VALUES ('1733', '1', '162');
INSERT INTO `t_web_role_permission` VALUES ('1734', '1', '163');
INSERT INTO `t_web_role_permission` VALUES ('1735', '1', '8');
INSERT INTO `t_web_role_permission` VALUES ('1736', '1', '9');
INSERT INTO `t_web_role_permission` VALUES ('1737', '1', '16');
INSERT INTO `t_web_role_permission` VALUES ('1738', '1', '17');
INSERT INTO `t_web_role_permission` VALUES ('1739', '1', '18');
INSERT INTO `t_web_role_permission` VALUES ('1740', '1', '19');
INSERT INTO `t_web_role_permission` VALUES ('1741', '1', '10');
INSERT INTO `t_web_role_permission` VALUES ('1742', '1', '43');
INSERT INTO `t_web_role_permission` VALUES ('1743', '1', '20');
INSERT INTO `t_web_role_permission` VALUES ('1744', '1', '21');
INSERT INTO `t_web_role_permission` VALUES ('1745', '1', '22');
INSERT INTO `t_web_role_permission` VALUES ('1746', '1', '23');
INSERT INTO `t_web_role_permission` VALUES ('1747', '1', '11');
INSERT INTO `t_web_role_permission` VALUES ('1748', '1', '24');
INSERT INTO `t_web_role_permission` VALUES ('1749', '1', '25');
INSERT INTO `t_web_role_permission` VALUES ('1750', '1', '26');
INSERT INTO `t_web_role_permission` VALUES ('1751', '1', '27');
INSERT INTO `t_web_role_permission` VALUES ('1752', '1', '165');
INSERT INTO `t_web_role_permission` VALUES ('1753', '1', '166');
INSERT INTO `t_web_role_permission` VALUES ('1754', '1', '167');
INSERT INTO `t_web_role_permission` VALUES ('1755', '1', '168');
INSERT INTO `t_web_role_permission` VALUES ('1756', '1', '169');
INSERT INTO `t_web_role_permission` VALUES ('1757', '1', '4');
INSERT INTO `t_web_role_permission` VALUES ('1758', '13', '1');
INSERT INTO `t_web_role_permission` VALUES ('1759', '13', '156');
INSERT INTO `t_web_role_permission` VALUES ('1760', '13', '157');
INSERT INTO `t_web_role_permission` VALUES ('1761', '13', '158');
INSERT INTO `t_web_role_permission` VALUES ('1762', '13', '159');
INSERT INTO `t_web_role_permission` VALUES ('1763', '13', '170');
INSERT INTO `t_web_role_permission` VALUES ('1764', '13', '171');
INSERT INTO `t_web_role_permission` VALUES ('1765', '13', '160');
INSERT INTO `t_web_role_permission` VALUES ('1766', '13', '161');
INSERT INTO `t_web_role_permission` VALUES ('1767', '13', '162');
INSERT INTO `t_web_role_permission` VALUES ('1768', '13', '163');
INSERT INTO `t_web_role_permission` VALUES ('1769', '2', '1');
INSERT INTO `t_web_role_permission` VALUES ('1770', '2', '150');
INSERT INTO `t_web_role_permission` VALUES ('1771', '2', '151');
INSERT INTO `t_web_role_permission` VALUES ('1772', '2', '152');
INSERT INTO `t_web_role_permission` VALUES ('1773', '2', '160');
INSERT INTO `t_web_role_permission` VALUES ('1774', '2', '162');
INSERT INTO `t_web_role_permission` VALUES ('1783', '12', '1');
INSERT INTO `t_web_role_permission` VALUES ('1784', '12', '100');
INSERT INTO `t_web_role_permission` VALUES ('1785', '12', '101');
INSERT INTO `t_web_role_permission` VALUES ('1786', '12', '153');
INSERT INTO `t_web_role_permission` VALUES ('1787', '12', '154');
INSERT INTO `t_web_role_permission` VALUES ('1788', '12', '155');
INSERT INTO `t_web_role_permission` VALUES ('1789', '12', '160');
INSERT INTO `t_web_role_permission` VALUES ('1790', '12', '161');
INSERT INTO `t_web_role_permission` VALUES ('1791', '12', '162');


-- ----------------------------
-- Records of t_web_user
-- ----------------------------
INSERT INTO `t_web_user` VALUES ('1', 'admin', 'E10ADC3949BA59ABBE56E057F20F883E', '管理员', '17601269', '2019-09-07 10:08:25', '1', '4', null, null);
INSERT INTO `t_web_user` VALUES ('2', 'editor', 'E10ADC3949BA59ABBE56E057F20F883E', '测试员1', '121212121212', '2019-09-09 16:40:43', '1', '16', '', null);
INSERT INTO `t_web_user` VALUES ('4eca87e97a8b47e2816d4813d535e998', 'test', 'E10ADC3949BA59ABBE56E057F20F883E', 'w', '1', '2019-11-11 03:54:40', '1', '4', null, null);
INSERT INTO `t_web_user` VALUES ('4eedea4fec0b4a48b2378c7b254ecbf9', 'test_require1', 'E10ADC3949BA59ABBE56E057F20F883E', 'nan酱', '110120119', '2019-11-17 21:16:25', '1', '4', null, null);
INSERT INTO `t_web_user` VALUES ('ad904a794a10434b8dec1de8ce23a288', '辉桑', 'E10ADC3949BA59ABBE56E057F20F883E', '辉桑', '1111111', '2019-09-18 13:47:51', '0', '20', null, null);
INSERT INTO `t_web_user` VALUES ('b88bb916dc054870ae124d92710ac3d3', '云桑', 'E10ADC3949BA59ABBE56E057F20F883E', '云桑', '1760126', '2019-09-18 11:11:39', '0', '18', null, null);
INSERT INTO `t_web_user` VALUES ('c2bd6773d48643a9ac4540a551ba6ffb', '用嗓', 'E10ADC3949BA59ABBE56E057F20F883E', '用嗓', '22222', '2019-09-18 15:16:13', '0', '8', null, null);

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
INSERT INTO `t_web_user_role` VALUES ('142', '4eedea4fec0b4a48b2378c7b254ecbf9', '12');

-- ----------------------------
-- Records of user_group
-- ----------------------------
INSERT INTO `user_group` VALUES ('医生', '医生');
INSERT INTO `user_group` VALUES ('家属', '家属');
INSERT INTO `user_group` VALUES ('病人', '病人');

-- ----------------------------
-- Records of user_group_mapping
-- ----------------------------
INSERT INTO `user_group_mapping` VALUES ('医生', '1');
INSERT INTO `user_group_mapping` VALUES ('家属', '2');
INSERT INTO `user_group_mapping` VALUES ('病人', '4eedea4fec0b4a48b2378c7b254ecbf9');
