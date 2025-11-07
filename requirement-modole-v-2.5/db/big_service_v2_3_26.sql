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

 Date: 26/03/2020 12:52:07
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
) ENGINE = InnoDB AUTO_INCREMENT = 1473 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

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
INSERT INTO `goal` VALUES (12, '维修', -1, -1, 6);
INSERT INTO `goal` VALUES (13, '维修', -1, 3, -1);
INSERT INTO `goal` VALUES (14, 'HEHE', -1, 4, -1);
INSERT INTO `goal` VALUES (15, 'HEIHEI', -1, 5, -1);
INSERT INTO `goal` VALUES (16, 'goal', -1, 6, -1);
INSERT INTO `goal` VALUES (17, 'HAHA', -1, 7, -1);
INSERT INTO `goal` VALUES (18, '治病', -1, 8, -1);
INSERT INTO `goal` VALUES (19, '急救', 18, 8, -1);
INSERT INTO `goal` VALUES (770, '婚礼', -1, 116, -1);
INSERT INTO `goal` VALUES (771, '饮食', 770, 116, -1);
INSERT INTO `goal` VALUES (772, '交通', 770, 116, -1);
INSERT INTO `goal` VALUES (773, '婚礼流程', 770, 116, -1);
INSERT INTO `goal` VALUES (774, '婚庆公司', 773, 116, -1);
INSERT INTO `goal` VALUES (775, '主持人', 774, 116, -1);
INSERT INTO `goal` VALUES (776, '婚车', 774, 116, -1);
INSERT INTO `goal` VALUES (777, '婚礼', -1, 117, -1);
INSERT INTO `goal` VALUES (778, '饮食', 777, 117, -1);
INSERT INTO `goal` VALUES (779, '交通', 777, 117, -1);
INSERT INTO `goal` VALUES (780, '婚礼流程', 777, 117, -1);
INSERT INTO `goal` VALUES (781, '婚庆公司', 780, 117, -1);
INSERT INTO `goal` VALUES (782, '主持人', 781, 117, -1);
INSERT INTO `goal` VALUES (783, '婚车', 781, 117, -1);
INSERT INTO `goal` VALUES (784, '婚礼', -1, -1, 8);
INSERT INTO `goal` VALUES (785, '饮食', 784, -1, 8);
INSERT INTO `goal` VALUES (786, '交通', 784, -1, 8);
INSERT INTO `goal` VALUES (787, '婚礼流程', 784, -1, 8);
INSERT INTO `goal` VALUES (788, '婚庆公司', 787, -1, 8);
INSERT INTO `goal` VALUES (789, '主持人', 788, -1, 8);
INSERT INTO `goal` VALUES (790, '婚车', 788, -1, 8);
INSERT INTO `goal` VALUES (791, '婚礼', -1, 118, -1);
INSERT INTO `goal` VALUES (792, '饮食', 791, 118, -1);
INSERT INTO `goal` VALUES (793, '交通', 791, 118, -1);
INSERT INTO `goal` VALUES (794, '婚礼流程', 791, 118, -1);
INSERT INTO `goal` VALUES (795, '婚庆公司', 794, 118, -1);
INSERT INTO `goal` VALUES (796, '主持人', 795, 118, -1);
INSERT INTO `goal` VALUES (797, '婚车', 795, 118, -1);
INSERT INTO `goal` VALUES (798, '婚礼', -1, 119, -1);
INSERT INTO `goal` VALUES (799, '饮食', 798, 119, -1);
INSERT INTO `goal` VALUES (800, '交通', 798, 119, -1);
INSERT INTO `goal` VALUES (801, '婚礼流程', 798, 119, -1);
INSERT INTO `goal` VALUES (802, '婚庆公司', 801, 119, -1);
INSERT INTO `goal` VALUES (803, '主持人', 802, 119, -1);
INSERT INTO `goal` VALUES (804, '婚车', 802, 119, -1);
INSERT INTO `goal` VALUES (805, '婚礼', -1, 120, -1);
INSERT INTO `goal` VALUES (806, '饮食', 805, 120, -1);
INSERT INTO `goal` VALUES (807, '交通', 805, 120, -1);
INSERT INTO `goal` VALUES (808, '婚礼流程', 805, 120, -1);
INSERT INTO `goal` VALUES (809, '婚庆公司', 808, 120, -1);
INSERT INTO `goal` VALUES (810, '主持人', 809, 120, -1);
INSERT INTO `goal` VALUES (811, '婚车', 809, 120, -1);
INSERT INTO `goal` VALUES (812, '婚礼', -1, 121, -1);
INSERT INTO `goal` VALUES (813, '饮食', 812, 121, -1);
INSERT INTO `goal` VALUES (814, '交通', 812, 121, -1);
INSERT INTO `goal` VALUES (815, '婚礼流程', 812, 121, -1);
INSERT INTO `goal` VALUES (816, '婚庆公司', 815, 121, -1);
INSERT INTO `goal` VALUES (817, '主持人', 816, 121, -1);
INSERT INTO `goal` VALUES (818, '婚车', 816, 121, -1);
INSERT INTO `goal` VALUES (819, '婚礼', -1, 123, -1);
INSERT INTO `goal` VALUES (820, '饮食', 819, 123, -1);
INSERT INTO `goal` VALUES (821, '交通', 819, 123, -1);
INSERT INTO `goal` VALUES (822, '婚礼流程', 819, 123, -1);
INSERT INTO `goal` VALUES (823, '婚庆公司', 822, 123, -1);
INSERT INTO `goal` VALUES (824, '主持人', 823, 123, -1);
INSERT INTO `goal` VALUES (825, '婚车', 823, 123, -1);
INSERT INTO `goal` VALUES (826, '婚礼', -1, 124, -1);
INSERT INTO `goal` VALUES (827, '饮食', 826, 124, -1);
INSERT INTO `goal` VALUES (828, '交通', 826, 124, -1);
INSERT INTO `goal` VALUES (829, '婚礼流程', 826, 124, -1);
INSERT INTO `goal` VALUES (830, '婚庆公司', 829, 124, -1);
INSERT INTO `goal` VALUES (831, '主持人', 830, 124, -1);
INSERT INTO `goal` VALUES (832, '婚车', 830, 124, -1);
INSERT INTO `goal` VALUES (833, '婚礼', -1, 125, -1);
INSERT INTO `goal` VALUES (834, '饮食', 833, 125, -1);
INSERT INTO `goal` VALUES (835, '交通', 833, 125, -1);
INSERT INTO `goal` VALUES (836, '婚礼流程', 833, 125, -1);
INSERT INTO `goal` VALUES (837, '婚庆公司', 836, 125, -1);
INSERT INTO `goal` VALUES (838, '主持人', 837, 125, -1);
INSERT INTO `goal` VALUES (839, '婚车', 837, 125, -1);
INSERT INTO `goal` VALUES (840, '婚礼', -1, 126, -1);
INSERT INTO `goal` VALUES (841, '饮食', 840, 126, -1);
INSERT INTO `goal` VALUES (842, '交通', 840, 126, -1);
INSERT INTO `goal` VALUES (843, '婚礼流程', 840, 126, -1);
INSERT INTO `goal` VALUES (844, '婚庆公司', 843, 126, -1);
INSERT INTO `goal` VALUES (845, '主持人', 844, 126, -1);
INSERT INTO `goal` VALUES (846, '婚车', 844, 126, -1);
INSERT INTO `goal` VALUES (847, '婚礼', -1, 127, -1);
INSERT INTO `goal` VALUES (848, '饮食', 847, 127, -1);
INSERT INTO `goal` VALUES (849, '交通', 847, 127, -1);
INSERT INTO `goal` VALUES (850, '婚礼流程', 847, 127, -1);
INSERT INTO `goal` VALUES (851, '婚庆公司', 850, 127, -1);
INSERT INTO `goal` VALUES (852, '主持人', 851, 127, -1);
INSERT INTO `goal` VALUES (853, '婚车', 851, 127, -1);
INSERT INTO `goal` VALUES (854, 'goal', -1, 128, -1);
INSERT INTO `goal` VALUES (855, '婚礼', -1, 129, -1);
INSERT INTO `goal` VALUES (856, '饮食', 855, 129, -1);
INSERT INTO `goal` VALUES (857, '交通', 855, 129, -1);
INSERT INTO `goal` VALUES (858, '婚礼流程', 855, 129, -1);
INSERT INTO `goal` VALUES (859, '婚庆公司', 858, 129, -1);
INSERT INTO `goal` VALUES (860, '主持人', 859, 129, -1);
INSERT INTO `goal` VALUES (861, '婚车', 859, 129, -1);
INSERT INTO `goal` VALUES (862, '婚礼', -1, 130, -1);
INSERT INTO `goal` VALUES (863, '饮食', 862, 130, -1);
INSERT INTO `goal` VALUES (864, '交通', 862, 130, -1);
INSERT INTO `goal` VALUES (865, '婚礼流程', 862, 130, -1);
INSERT INTO `goal` VALUES (866, '婚庆公司', 865, 130, -1);
INSERT INTO `goal` VALUES (867, '主持人', 866, 130, -1);
INSERT INTO `goal` VALUES (868, '婚车', 866, 130, -1);
INSERT INTO `goal` VALUES (869, '婚礼', -1, 131, -1);
INSERT INTO `goal` VALUES (870, '饮食', 869, 131, -1);
INSERT INTO `goal` VALUES (871, '交通', 869, 131, -1);
INSERT INTO `goal` VALUES (872, '婚礼流程', 869, 131, -1);
INSERT INTO `goal` VALUES (873, '婚庆公司', 872, 131, -1);
INSERT INTO `goal` VALUES (874, '主持人', 873, 131, -1);
INSERT INTO `goal` VALUES (875, '婚车', 873, 131, -1);
INSERT INTO `goal` VALUES (876, '婚礼', -1, 132, -1);
INSERT INTO `goal` VALUES (877, '饮食', 876, 132, -1);
INSERT INTO `goal` VALUES (878, '交通', 876, 132, -1);
INSERT INTO `goal` VALUES (879, '婚礼流程', 876, 132, -1);
INSERT INTO `goal` VALUES (880, '婚庆公司', 879, 132, -1);
INSERT INTO `goal` VALUES (881, '主持人', 880, 132, -1);
INSERT INTO `goal` VALUES (882, '婚车', 880, 132, -1);
INSERT INTO `goal` VALUES (883, '婚礼', -1, 133, -1);
INSERT INTO `goal` VALUES (884, '饮食', 883, 133, -1);
INSERT INTO `goal` VALUES (885, '交通', 883, 133, -1);
INSERT INTO `goal` VALUES (886, '婚礼流程', 883, 133, -1);
INSERT INTO `goal` VALUES (887, '婚庆公司', 886, 133, -1);
INSERT INTO `goal` VALUES (888, '主持人', 887, 133, -1);
INSERT INTO `goal` VALUES (889, '婚车', 887, 133, -1);
INSERT INTO `goal` VALUES (890, '婚礼', -1, 134, -1);
INSERT INTO `goal` VALUES (891, '饮食', 890, 134, -1);
INSERT INTO `goal` VALUES (892, '交通', 890, 134, -1);
INSERT INTO `goal` VALUES (893, '婚礼流程', 890, 134, -1);
INSERT INTO `goal` VALUES (894, '婚庆公司', 893, 134, -1);
INSERT INTO `goal` VALUES (895, '主持人', 894, 134, -1);
INSERT INTO `goal` VALUES (896, '婚车', 894, 134, -1);
INSERT INTO `goal` VALUES (897, '婚礼', -1, 135, -1);
INSERT INTO `goal` VALUES (898, '饮食', 897, 135, -1);
INSERT INTO `goal` VALUES (899, '交通', 897, 135, -1);
INSERT INTO `goal` VALUES (900, '婚礼流程', 897, 135, -1);
INSERT INTO `goal` VALUES (901, '婚庆公司', 900, 135, -1);
INSERT INTO `goal` VALUES (902, '主持人', 901, 135, -1);
INSERT INTO `goal` VALUES (903, '婚车', 901, 135, -1);
INSERT INTO `goal` VALUES (904, '婚礼', -1, 136, -1);
INSERT INTO `goal` VALUES (905, '饮食', 904, 136, -1);
INSERT INTO `goal` VALUES (906, '交通', 904, 136, -1);
INSERT INTO `goal` VALUES (907, '婚礼流程', 904, 136, -1);
INSERT INTO `goal` VALUES (908, '婚庆公司', 907, 136, -1);
INSERT INTO `goal` VALUES (909, '主持人', 908, 136, -1);
INSERT INTO `goal` VALUES (910, '婚车', 908, 136, -1);
INSERT INTO `goal` VALUES (911, '婚礼', -1, 137, -1);
INSERT INTO `goal` VALUES (912, '饮食', 911, 137, -1);
INSERT INTO `goal` VALUES (913, '交通', 911, 137, -1);
INSERT INTO `goal` VALUES (914, '婚礼流程', 911, 137, -1);
INSERT INTO `goal` VALUES (915, '婚庆公司', 914, 137, -1);
INSERT INTO `goal` VALUES (916, '主持人', 915, 137, -1);
INSERT INTO `goal` VALUES (917, '婚车', 915, 137, -1);
INSERT INTO `goal` VALUES (918, '婚礼', -1, 138, -1);
INSERT INTO `goal` VALUES (919, '饮食', 918, 138, -1);
INSERT INTO `goal` VALUES (920, '交通', 918, 138, -1);
INSERT INTO `goal` VALUES (921, '婚礼流程', 918, 138, -1);
INSERT INTO `goal` VALUES (922, '婚庆公司', 921, 138, -1);
INSERT INTO `goal` VALUES (923, '主持人', 922, 138, -1);
INSERT INTO `goal` VALUES (924, '婚车', 922, 138, -1);
INSERT INTO `goal` VALUES (925, '婚礼', -1, 139, -1);
INSERT INTO `goal` VALUES (926, '饮食', 925, 139, -1);
INSERT INTO `goal` VALUES (927, '交通', 925, 139, -1);
INSERT INTO `goal` VALUES (928, '婚礼流程', 925, 139, -1);
INSERT INTO `goal` VALUES (929, '婚庆公司', 928, 139, -1);
INSERT INTO `goal` VALUES (930, '主持人', 929, 139, -1);
INSERT INTO `goal` VALUES (931, '婚车', 929, 139, -1);
INSERT INTO `goal` VALUES (946, '婚礼', -1, 142, -1);
INSERT INTO `goal` VALUES (947, '饮食', 946, 142, -1);
INSERT INTO `goal` VALUES (948, '交通', 946, 142, -1);
INSERT INTO `goal` VALUES (949, '婚礼流程', 946, 142, -1);
INSERT INTO `goal` VALUES (950, '婚庆公司', 949, 142, -1);
INSERT INTO `goal` VALUES (951, '主持人', 950, 142, -1);
INSERT INTO `goal` VALUES (952, '婚车', 950, 142, -1);
INSERT INTO `goal` VALUES (953, '婚礼', -1, 143, -1);
INSERT INTO `goal` VALUES (954, '饮食', 953, 143, -1);
INSERT INTO `goal` VALUES (955, '交通', 953, 143, -1);
INSERT INTO `goal` VALUES (956, '婚礼流程', 953, 143, -1);
INSERT INTO `goal` VALUES (957, '婚庆公司', 956, 143, -1);
INSERT INTO `goal` VALUES (958, '主持人', 957, 143, -1);
INSERT INTO `goal` VALUES (959, '婚车', 957, 143, -1);
INSERT INTO `goal` VALUES (960, '婚礼', -1, 144, -1);
INSERT INTO `goal` VALUES (961, '饮食', 960, 144, -1);
INSERT INTO `goal` VALUES (962, '交通', 960, 144, -1);
INSERT INTO `goal` VALUES (963, '婚礼流程', 960, 144, -1);
INSERT INTO `goal` VALUES (964, '婚庆公司', 963, 144, -1);
INSERT INTO `goal` VALUES (965, '主持人', 964, 144, -1);
INSERT INTO `goal` VALUES (966, '婚车', 964, 144, -1);
INSERT INTO `goal` VALUES (967, '婚礼', -1, -1, 9);
INSERT INTO `goal` VALUES (968, '饮食', 967, -1, 9);
INSERT INTO `goal` VALUES (969, '交通', 967, -1, 9);
INSERT INTO `goal` VALUES (970, '婚礼流程', -1, -1, 10);
INSERT INTO `goal` VALUES (971, '婚庆公司', 970, -1, 10);
INSERT INTO `goal` VALUES (972, '主持人', 971, -1, 10);
INSERT INTO `goal` VALUES (973, '婚车', 971, -1, 10);
INSERT INTO `goal` VALUES (974, '婚礼', -1, -1, 11);
INSERT INTO `goal` VALUES (975, '交通', 974, -1, 11);
INSERT INTO `goal` VALUES (976, '婚礼流程', 974, -1, 11);
INSERT INTO `goal` VALUES (977, '婚庆公司', 976, -1, 11);
INSERT INTO `goal` VALUES (978, '主持人', 977, -1, 11);
INSERT INTO `goal` VALUES (979, '婚车', 977, -1, 11);
INSERT INTO `goal` VALUES (980, '饮食', 974, -1, 11);
INSERT INTO `goal` VALUES (981, '治病', -1, -1, 12);
INSERT INTO `goal` VALUES (982, '急救', 981, -1, 12);
INSERT INTO `goal` VALUES (983, '婚礼', -1, -1, 13);
INSERT INTO `goal` VALUES (984, '交通', 983, -1, 13);
INSERT INTO `goal` VALUES (985, '婚礼流程', 983, -1, 13);
INSERT INTO `goal` VALUES (986, '婚庆公司', 985, -1, 13);
INSERT INTO `goal` VALUES (987, '主持人', 986, -1, 13);
INSERT INTO `goal` VALUES (988, '婚车', 986, -1, 13);
INSERT INTO `goal` VALUES (989, '饮食', 983, -1, 13);
INSERT INTO `goal` VALUES (990, '治病', -1, -1, 14);
INSERT INTO `goal` VALUES (991, '急救', 990, -1, 14);
INSERT INTO `goal` VALUES (992, '婚礼', -1, -1, 15);
INSERT INTO `goal` VALUES (993, '交通', 992, -1, 15);
INSERT INTO `goal` VALUES (994, '婚礼流程', 992, -1, 15);
INSERT INTO `goal` VALUES (995, '婚庆公司', 994, -1, 15);
INSERT INTO `goal` VALUES (996, '主持人', 995, -1, 15);
INSERT INTO `goal` VALUES (997, '婚车', 995, -1, 15);
INSERT INTO `goal` VALUES (998, '饮食', 992, -1, 15);
INSERT INTO `goal` VALUES (999, '婚礼', -1, -1, 16);
INSERT INTO `goal` VALUES (1000, '交通', 999, -1, 16);
INSERT INTO `goal` VALUES (1001, '婚礼流程', 999, -1, 16);
INSERT INTO `goal` VALUES (1002, '婚庆公司', 1001, -1, 16);
INSERT INTO `goal` VALUES (1003, '主持人', 1002, -1, 16);
INSERT INTO `goal` VALUES (1004, '婚车', 1002, -1, 16);
INSERT INTO `goal` VALUES (1005, '饮食', 999, -1, 16);
INSERT INTO `goal` VALUES (1006, '治病', -1, -1, 17);
INSERT INTO `goal` VALUES (1007, '急救', 1006, -1, 17);
INSERT INTO `goal` VALUES (1008, '婚礼', -1, -1, 18);
INSERT INTO `goal` VALUES (1009, '交通', 1008, -1, 18);
INSERT INTO `goal` VALUES (1010, '婚礼流程', 1008, -1, 18);
INSERT INTO `goal` VALUES (1011, '婚庆公司', 1010, -1, 18);
INSERT INTO `goal` VALUES (1012, '主持人', 1011, -1, 18);
INSERT INTO `goal` VALUES (1013, '婚车', 1011, -1, 18);
INSERT INTO `goal` VALUES (1014, '饮食', 1008, -1, 18);
INSERT INTO `goal` VALUES (1015, '治病', -1, -1, 19);
INSERT INTO `goal` VALUES (1016, '急救', 1015, -1, 19);
INSERT INTO `goal` VALUES (1030, 'goal', -1, 145, -1);
INSERT INTO `goal` VALUES (1031, '婚礼', -1, -1, 23);
INSERT INTO `goal` VALUES (1032, '交通', 1031, -1, 23);
INSERT INTO `goal` VALUES (1033, '婚礼流程', 1031, -1, 23);
INSERT INTO `goal` VALUES (1034, '婚庆公司', 1033, -1, 23);
INSERT INTO `goal` VALUES (1035, '主持人', 1034, -1, 23);
INSERT INTO `goal` VALUES (1036, '婚车', 1034, -1, 23);
INSERT INTO `goal` VALUES (1037, '饮食', 1031, -1, 23);
INSERT INTO `goal` VALUES (1038, '治病', -1, -1, 24);
INSERT INTO `goal` VALUES (1039, '急救', 1038, -1, 24);
INSERT INTO `goal` VALUES (1072, '婚礼', -1, 140, -1);
INSERT INTO `goal` VALUES (1073, '饮食', 1072, 140, -1);
INSERT INTO `goal` VALUES (1074, '交通', 1072, 140, -1);
INSERT INTO `goal` VALUES (1075, '婚礼流程', 1072, 140, -1);
INSERT INTO `goal` VALUES (1076, '婚庆公司', 1075, 140, -1);
INSERT INTO `goal` VALUES (1077, '主持人', 1076, 140, -1);
INSERT INTO `goal` VALUES (1078, '婚车', 1076, 140, -1);
INSERT INTO `goal` VALUES (1079, '婚礼', -1, -1, 21);
INSERT INTO `goal` VALUES (1080, '饮食', 1079, -1, 21);
INSERT INTO `goal` VALUES (1081, '交通', 1079, -1, 21);
INSERT INTO `goal` VALUES (1086, 'Hehe', -1, 148, -1);
INSERT INTO `goal` VALUES (1088, 'goal', -1, 150, -1);
INSERT INTO `goal` VALUES (1089, 'Hehe', -1, -1, 27);
INSERT INTO `goal` VALUES (1107, '婚礼', -1, -1, 20);
INSERT INTO `goal` VALUES (1108, '饮食', 1107, -1, 20);
INSERT INTO `goal` VALUES (1109, '交通', 1107, -1, 20);
INSERT INTO `goal` VALUES (1110, '婚礼流程', 1107, -1, 20);
INSERT INTO `goal` VALUES (1111, '婚庆公司', 1110, -1, 20);
INSERT INTO `goal` VALUES (1112, '主持人', 1111, -1, 20);
INSERT INTO `goal` VALUES (1121, '婚礼流程', -1, -1, 22);
INSERT INTO `goal` VALUES (1122, '婚庆公司', 1121, -1, 22);
INSERT INTO `goal` VALUES (1123, '主持人', 1122, -1, 22);
INSERT INTO `goal` VALUES (1124, '婚车', 1122, -1, 22);
INSERT INTO `goal` VALUES (1125, '婚礼', -1, 141, -1);
INSERT INTO `goal` VALUES (1126, '饮食', 1125, 141, -1);
INSERT INTO `goal` VALUES (1127, '交通', 1125, 141, -1);
INSERT INTO `goal` VALUES (1128, '婚礼流程', 1125, 141, -1);
INSERT INTO `goal` VALUES (1129, '婚庆公司', 1128, 141, -1);
INSERT INTO `goal` VALUES (1130, '主持人', 1129, 141, -1);
INSERT INTO `goal` VALUES (1131, '婚车', 1129, 141, -1);
INSERT INTO `goal` VALUES (1132, 'Hehe', 1125, 141, -1);
INSERT INTO `goal` VALUES (1133, 'goal1', -1, 149, -1);
INSERT INTO `goal` VALUES (1134, 'goal2', 1133, 149, -1);
INSERT INTO `goal` VALUES (1135, 'goal3', 1133, 149, -1);
INSERT INTO `goal` VALUES (1139, 'goal', -1, 151, -1);
INSERT INTO `goal` VALUES (1149, 'goal', -1, 152, -1);
INSERT INTO `goal` VALUES (1150, 'goal', -1, 153, -1);
INSERT INTO `goal` VALUES (1151, 'goal', -1, 154, -1);
INSERT INTO `goal` VALUES (1152, 'goal', -1, 155, -1);
INSERT INTO `goal` VALUES (1153, 'goal', -1, 156, -1);
INSERT INTO `goal` VALUES (1154, 'goal', -1, 157, -1);
INSERT INTO `goal` VALUES (1155, 'goal', -1, 158, -1);
INSERT INTO `goal` VALUES (1156, 'goal', -1, 159, -1);
INSERT INTO `goal` VALUES (1163, 'rewrite1', -1, -1, 28);
INSERT INTO `goal` VALUES (1164, 'rewrite2', 1163, -1, 28);
INSERT INTO `goal` VALUES (1165, 'rewrite3', 1163, -1, 28);
INSERT INTO `goal` VALUES (1174, '嘻嘻嘻', -1, 160, -1);
INSERT INTO `goal` VALUES (1175, '老年人养老', -1, 161, -1);
INSERT INTO `goal` VALUES (1176, '胶饴', 1175, 161, -1);
INSERT INTO `goal` VALUES (1177, '老年人养老', -1, 162, -1);
INSERT INTO `goal` VALUES (1178, '治病', 1177, 162, -1);
INSERT INTO `goal` VALUES (1179, '老年人养老', -1, 163, -1);
INSERT INTO `goal` VALUES (1180, '治病啊', 1179, 163, -1);
INSERT INTO `goal` VALUES (1181, '老年人养老', -1, 164, -1);
INSERT INTO `goal` VALUES (1182, '治病啊', 1181, 164, -1);
INSERT INTO `goal` VALUES (1183, '老年人养老', -1, 165, -1);
INSERT INTO `goal` VALUES (1184, '治病啊', 1183, 165, -1);
INSERT INTO `goal` VALUES (1185, '老年人养老', -1, 166, -1);
INSERT INTO `goal` VALUES (1186, '治病啊', 1185, 166, -1);
INSERT INTO `goal` VALUES (1187, '老年人养老', -1, 167, -1);
INSERT INTO `goal` VALUES (1188, '治病啊', 1187, 167, -1);
INSERT INTO `goal` VALUES (1189, '老年人养老啊', -1, 168, -1);
INSERT INTO `goal` VALUES (1190, '治病啊', 1189, 168, -1);
INSERT INTO `goal` VALUES (1191, '老年人养老啊', -1, 169, -1);
INSERT INTO `goal` VALUES (1192, '治病啊', 1191, 169, -1);
INSERT INTO `goal` VALUES (1193, '老年人养老啊', -1, 170, -1);
INSERT INTO `goal` VALUES (1194, '治病啊', 1193, 170, -1);
INSERT INTO `goal` VALUES (1195, '老年人养老啊', -1, 171, -1);
INSERT INTO `goal` VALUES (1196, '治病啊', 1195, 171, -1);
INSERT INTO `goal` VALUES (1197, '老年人养老', -1, 172, -1);
INSERT INTO `goal` VALUES (1198, '治病啊', 1197, 172, -1);
INSERT INTO `goal` VALUES (1199, '老年人养老', -1, 173, -1);
INSERT INTO `goal` VALUES (1200, '治病啊', 1199, 173, -1);
INSERT INTO `goal` VALUES (1201, '老年人养老a', -1, 174, -1);
INSERT INTO `goal` VALUES (1202, '治病啊', 1201, 174, -1);
INSERT INTO `goal` VALUES (1203, '老年人养老a', -1, 175, -1);
INSERT INTO `goal` VALUES (1204, '治病啊a', 1203, 175, -1);
INSERT INTO `goal` VALUES (1205, '老年人养老呀', -1, 176, -1);
INSERT INTO `goal` VALUES (1206, '治病啊呀', 1205, 176, -1);
INSERT INTO `goal` VALUES (1207, '养老啊天呐', -1, 177, -1);
INSERT INTO `goal` VALUES (1208, '治病啊天呐', 1207, 177, -1);
INSERT INTO `goal` VALUES (1209, 'Wedding', -1, 179, -1);
INSERT INTO `goal` VALUES (1210, 'Inviting guests', 1209, 179, -1);
INSERT INTO `goal` VALUES (1211, 'Invitation card', 1210, 179, -1);
INSERT INTO `goal` VALUES (1212, 'Social network', 1210, 179, -1);
INSERT INTO `goal` VALUES (1213, 'Guests pick-up', 1209, 179, -1);
INSERT INTO `goal` VALUES (1214, 'Wedding planning ', 1209, 179, -1);
INSERT INTO `goal` VALUES (1215, 'Wedding car', 1214, 179, -1);
INSERT INTO `goal` VALUES (1216, 'Dress', 1214, 179, -1);
INSERT INTO `goal` VALUES (1217, 'Wedding banquet', 1209, 179, -1);
INSERT INTO `goal` VALUES (1218, ' Venue layout', 1217, 179, -1);
INSERT INTO `goal` VALUES (1219, 'Food', 1217, 179, -1);
INSERT INTO `goal` VALUES (1220, 'Wedding', -1, 180, -1);
INSERT INTO `goal` VALUES (1221, 'Inviting guests', 1220, 180, -1);
INSERT INTO `goal` VALUES (1222, 'Invitation card', 1221, 180, -1);
INSERT INTO `goal` VALUES (1223, 'Social network', 1221, 180, -1);
INSERT INTO `goal` VALUES (1224, 'Guests pick-up', 1220, 180, -1);
INSERT INTO `goal` VALUES (1225, 'Wedding planning ', 1220, 180, -1);
INSERT INTO `goal` VALUES (1226, 'Wedding car', 1225, 180, -1);
INSERT INTO `goal` VALUES (1227, 'Dress', 1225, 180, -1);
INSERT INTO `goal` VALUES (1228, 'Wedding banquet', 1220, 180, -1);
INSERT INTO `goal` VALUES (1229, ' Venue layout', 1228, 180, -1);
INSERT INTO `goal` VALUES (1230, 'Food', 1228, 180, -1);
INSERT INTO `goal` VALUES (1231, 'Wedding', -1, 181, -1);
INSERT INTO `goal` VALUES (1232, 'Inviting guests', 1231, 181, -1);
INSERT INTO `goal` VALUES (1233, 'Invitation card', 1232, 181, -1);
INSERT INTO `goal` VALUES (1234, 'Social network', 1232, 181, -1);
INSERT INTO `goal` VALUES (1235, 'Guests pick-up', 1231, 181, -1);
INSERT INTO `goal` VALUES (1236, 'Wedding planning ', 1231, 181, -1);
INSERT INTO `goal` VALUES (1237, 'Wedding car', 1236, 181, -1);
INSERT INTO `goal` VALUES (1238, 'Dress', 1236, 181, -1);
INSERT INTO `goal` VALUES (1239, 'Wedding banquet', 1231, 181, -1);
INSERT INTO `goal` VALUES (1240, ' Venue layout', 1239, 181, -1);
INSERT INTO `goal` VALUES (1241, 'Food', 1239, 181, -1);
INSERT INTO `goal` VALUES (1242, 'Wedding', -1, 183, -1);
INSERT INTO `goal` VALUES (1243, 'Inviting guests', 1242, 183, -1);
INSERT INTO `goal` VALUES (1244, 'Invitation card', 1243, 183, -1);
INSERT INTO `goal` VALUES (1245, 'Social network', 1243, 183, -1);
INSERT INTO `goal` VALUES (1246, 'Guests pick-up', 1242, 183, -1);
INSERT INTO `goal` VALUES (1247, 'Wedding planning ', 1242, 183, -1);
INSERT INTO `goal` VALUES (1248, 'Wedding car', 1247, 183, -1);
INSERT INTO `goal` VALUES (1249, 'Dress', 1247, 183, -1);
INSERT INTO `goal` VALUES (1250, 'Wedding banquet', 1242, 183, -1);
INSERT INTO `goal` VALUES (1251, ' Venue layout', 1250, 183, -1);
INSERT INTO `goal` VALUES (1252, 'Food', 1250, 183, -1);
INSERT INTO `goal` VALUES (1253, 'goal', -1, 184, -1);
INSERT INTO `goal` VALUES (1254, '治病', -1, 2, -1);
INSERT INTO `goal` VALUES (1255, '急救', 1254, 2, -1);
INSERT INTO `goal` VALUES (1256, '康复', 1254, 2, -1);
INSERT INTO `goal` VALUES (1258, 'goal', -1, 185, -1);
INSERT INTO `goal` VALUES (1259, 'goal1', 1258, 185, -1);
INSERT INTO `goal` VALUES (1267, 'goal', -1, 186, -1);
INSERT INTO `goal` VALUES (1268, 'goal1', 1267, 186, -1);
INSERT INTO `goal` VALUES (1460, '婚礼', -1, -1, 25);
INSERT INTO `goal` VALUES (1461, '交通', 1460, -1, 25);
INSERT INTO `goal` VALUES (1462, '婚礼流程', 1460, -1, 25);
INSERT INTO `goal` VALUES (1463, '婚庆公司', 1462, -1, 25);
INSERT INTO `goal` VALUES (1464, '主持人', 1463, -1, 25);
INSERT INTO `goal` VALUES (1465, '婚车', 1463, -1, 25);
INSERT INTO `goal` VALUES (1466, '饮食', 1460, -1, 25);
INSERT INTO `goal` VALUES (1467, '治病', -1, -1, 26);
INSERT INTO `goal` VALUES (1468, '急救', 1467, -1, 26);
INSERT INTO `goal` VALUES (1469, '老年人养老', -1, -1, 32);
INSERT INTO `goal` VALUES (1470, '治病啊', 1469, -1, 32);
INSERT INTO `goal` VALUES (1471, 'goal', -1, -1, 29);
INSERT INTO `goal` VALUES (1472, 'goal1', 1471, -1, 29);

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
INSERT INTO `goal_constraint` VALUES (2, '服务提供者', 'service-provider', 0, 9999, '0', '地铁');
INSERT INTO `goal_constraint` VALUES (3, '服务提供者', 'service-provider', 0, 9999, '0', '江边');
INSERT INTO `goal_constraint` VALUES (4, '服务提供者', 'service-provider', 0, 9999, '0', '地铁');
INSERT INTO `goal_constraint` VALUES (5, '服务提供者', 'service-provider', 0, 9999, '0', '江边');
INSERT INTO `goal_constraint` VALUES (11, 'after', 'after', 1, 9999, '10', '急救');
INSERT INTO `goal_constraint` VALUES (770, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (771, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (771, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (774, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (775, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (776, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (776, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (777, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (778, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (778, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (781, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (782, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (783, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (783, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (784, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (785, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (785, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (788, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (789, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (790, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (790, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (791, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (792, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (792, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (795, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (796, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (797, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (797, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (798, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (799, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (799, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (802, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (803, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (804, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (804, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (805, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (806, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (806, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (809, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (810, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (811, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (811, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (812, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (813, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (813, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (816, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (817, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (818, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (818, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (819, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (820, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (820, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (823, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (824, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (825, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (825, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (826, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (827, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (827, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (830, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (831, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (832, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (832, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (833, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (834, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (834, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (837, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (838, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (839, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (839, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (840, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (841, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (841, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (844, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (845, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (846, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (846, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (847, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (848, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (848, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (851, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (852, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (853, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (853, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (855, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (856, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (856, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (859, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (860, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (861, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (861, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (862, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (863, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (863, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (866, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (867, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (868, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (868, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (869, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (870, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (870, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (873, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (874, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (875, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (875, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (876, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (877, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (877, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (880, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (881, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (882, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (882, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (883, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (884, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (884, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (887, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (888, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (889, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (889, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (890, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (891, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (891, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (894, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (895, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (896, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (896, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (897, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (898, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (898, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (901, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (902, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (903, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (903, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (904, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (905, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (905, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (908, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (909, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (910, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (910, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (911, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (912, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (912, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (915, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (916, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (917, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (917, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (918, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (919, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (919, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (922, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (923, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (924, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (924, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (925, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (926, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (926, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (929, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (930, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (931, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (931, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (932, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (933, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (933, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (936, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (937, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (938, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (938, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (939, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (940, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (940, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (943, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (944, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (945, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (945, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (946, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (947, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (947, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (950, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (951, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (952, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (952, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (953, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (954, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (954, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (957, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (958, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (959, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (959, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (960, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (961, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (961, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (964, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (965, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (966, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (966, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (967, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (968, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (968, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (971, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (972, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (973, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (973, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (974, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (977, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (978, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (979, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (979, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (980, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (980, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (983, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (986, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (987, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (988, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (988, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (989, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (989, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (992, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (995, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (996, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (997, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (997, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (998, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (998, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (999, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (1002, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (1003, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (1004, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (1004, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (1005, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (1005, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (1008, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (1011, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (1012, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (1013, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (1013, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (1014, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (1014, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (1017, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (1018, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (1018, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (1021, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (1022, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (1023, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (1024, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (1024, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (1027, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (1028, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (1029, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (1029, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (1031, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (1034, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (1035, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (1036, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (1036, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (1037, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (1037, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (1049, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (1049, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (1050, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (1050, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (1054, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (1055, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (1055, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (1056, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (1056, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (1060, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (1061, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (1061, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (1064, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (1065, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (1065, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (1066, '花费', 'region', 5000, 8000, '0', '');
INSERT INTO `goal_constraint` VALUES (1066, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (1067, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (1067, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (1069, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (1069, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (1070, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (1070, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (1072, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (1072, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (1073, '婚桌数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (1073, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (1077, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (1078, '婚车数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (1078, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (1079, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (1079, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (1080, '婚桌数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (1080, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (1084, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (1085, '婚车数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (1085, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (1091, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (1092, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (1092, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (1095, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (1096, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (1097, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (1097, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (1099, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (1099, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (1100, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (1100, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (1104, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (1107, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (1107, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (1108, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (1108, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (1112, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (1114, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (1114, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (1117, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (1118, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (1119, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (1119, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (1122, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (1123, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (1124, '婚车数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (1124, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (1126, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (1126, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (1129, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (1130, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (1131, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (1131, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (1135, 'res1', 'enum', 0, 9999, '0', 'res1');
INSERT INTO `goal_constraint` VALUES (1135, 'res2', 'enum', 0, 9999, '0', 'res2');
INSERT INTO `goal_constraint` VALUES (1138, 'res1', 'enum', 0, 9999, '0', 'res1');
INSERT INTO `goal_constraint` VALUES (1138, 'res2', 'enum', 0, 9999, '0', 'res3');
INSERT INTO `goal_constraint` VALUES (1142, 'res1', 'enum', 0, 9999, '0', 'val1');
INSERT INTO `goal_constraint` VALUES (1145, 'res1', 'enum', 0, 9999, '0', 'val1');
INSERT INTO `goal_constraint` VALUES (1148, 'res1', 'enum', 0, 9999, '0', 'val1');
INSERT INTO `goal_constraint` VALUES (1148, 'res2', 'enum', 0, 9999, '0', 'val2');
INSERT INTO `goal_constraint` VALUES (1162, 'res1', 'enum', 0, 9999, '0', 'val1');
INSERT INTO `goal_constraint` VALUES (1162, 'res2', 'enum', 0, 9999, '0', 'val2');
INSERT INTO `goal_constraint` VALUES (1165, 'res1', 'enum', 0, 9999, '0', 'val1');
INSERT INTO `goal_constraint` VALUES (1165, 'res2', 'enum', 0, 9999, '0', 'val2');
INSERT INTO `goal_constraint` VALUES (1215, 'Cost', 'region', 0, 500, '$', '');
INSERT INTO `goal_constraint` VALUES (1215, 'Number', 'enum', 0, 9999, '0', '10');
INSERT INTO `goal_constraint` VALUES (1217, 'Table number', 'enum', 0, 9999, '0', '30');
INSERT INTO `goal_constraint` VALUES (1219, 'Dish number', 'enum', 0, 9999, '0', '8');
INSERT INTO `goal_constraint` VALUES (1226, 'Cost', 'region', 0, 500, '$', '');
INSERT INTO `goal_constraint` VALUES (1226, 'Number', 'enum', 0, 9999, '0', '10');
INSERT INTO `goal_constraint` VALUES (1228, 'Table number', 'enum', 0, 9999, '0', '30');
INSERT INTO `goal_constraint` VALUES (1230, 'Dish number', 'enum', 0, 9999, '0', '8');
INSERT INTO `goal_constraint` VALUES (1237, 'Cost', 'region', 0, 500, '$', '');
INSERT INTO `goal_constraint` VALUES (1237, 'Number', 'enum', 0, 9999, '0', '10');
INSERT INTO `goal_constraint` VALUES (1239, 'Table number', 'enum', 0, 9999, '0', '30');
INSERT INTO `goal_constraint` VALUES (1241, 'Dish number', 'enum', 0, 9999, '0', '8');
INSERT INTO `goal_constraint` VALUES (1248, 'Cost', 'region', 0, 500, '$', '');
INSERT INTO `goal_constraint` VALUES (1248, 'Number', 'enum', 0, 9999, '0', '10');
INSERT INTO `goal_constraint` VALUES (1250, 'Table number', 'enum', 0, 9999, '0', '30');
INSERT INTO `goal_constraint` VALUES (1252, 'Dish number', 'enum', 0, 9999, '0', '8');
INSERT INTO `goal_constraint` VALUES (1256, 'after', 'after', 1, 9999, '1255', '急救');
INSERT INTO `goal_constraint` VALUES (1267, 'a', 'enum', 0, 9999, '0', 'a');
INSERT INTO `goal_constraint` VALUES (1267, 'b', 'region', 0, 9999, 'a', '');
INSERT INTO `goal_constraint` VALUES (1464, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (1465, '车型', 'enum', 0, 9999, '0', '豪车就行');
INSERT INTO `goal_constraint` VALUES (1466, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (1471, 'res1', 'enum', 0, 9999, '0', 'val1');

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
-- Records of opt_target
-- ----------------------------
INSERT INTO `opt_target` VALUES (1086, 'hahahaha', 1);
INSERT INTO `opt_target` VALUES (1087, '花费', 0.48);
INSERT INTO `opt_target` VALUES (1088, '花费', 0.48);
INSERT INTO `opt_target` VALUES (1088, '用户评分', 0.52);
INSERT INTO `opt_target` VALUES (1209, 'Spend less money ', 1);
INSERT INTO `opt_target` VALUES (1213, 'Take less time', 1);
INSERT INTO `opt_target` VALUES (1220, 'Spend less money ', 1);
INSERT INTO `opt_target` VALUES (1224, 'Take less time', 1);
INSERT INTO `opt_target` VALUES (1231, 'Spend less money ', 1);
INSERT INTO `opt_target` VALUES (1235, 'Take less time', 1);
INSERT INTO `opt_target` VALUES (1242, 'Spend less money ', 1);
INSERT INTO `opt_target` VALUES (1246, 'Take less time', 1);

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
-- Records of require_contexts
-- ----------------------------
INSERT INTO `require_contexts` VALUES (128, '年龄', '1');
INSERT INTO `require_contexts` VALUES (128, '温度', '1');
INSERT INTO `require_contexts` VALUES (128, '性别', '男');
INSERT INTO `require_contexts` VALUES (128, '职业', '学生');
INSERT INTO `require_contexts` VALUES (128, '学历', '小学');
INSERT INTO `require_contexts` VALUES (128, '一天的时间段', '夜间');
INSERT INTO `require_contexts` VALUES (128, '节假日', '节假日');
INSERT INTO `require_contexts` VALUES (128, '环境', '室内');
INSERT INTO `require_contexts` VALUES (128, '天气', '晴天');
INSERT INTO `require_contexts` VALUES (145, '年龄', '');
INSERT INTO `require_contexts` VALUES (145, '温度', '');
INSERT INTO `require_contexts` VALUES (145, '性别', '');
INSERT INTO `require_contexts` VALUES (145, '职业', '');
INSERT INTO `require_contexts` VALUES (145, '学历', '');
INSERT INTO `require_contexts` VALUES (145, '一天的时间段', '');
INSERT INTO `require_contexts` VALUES (145, '节假日', '');
INSERT INTO `require_contexts` VALUES (145, '环境', '');
INSERT INTO `require_contexts` VALUES (145, '天气', '');
INSERT INTO `require_contexts` VALUES (149, '年龄', '');
INSERT INTO `require_contexts` VALUES (149, '温度', '');
INSERT INTO `require_contexts` VALUES (149, '性别', '');
INSERT INTO `require_contexts` VALUES (149, '职业', '');
INSERT INTO `require_contexts` VALUES (149, '学历', '');
INSERT INTO `require_contexts` VALUES (149, '一天的时间段', '');
INSERT INTO `require_contexts` VALUES (149, '节假日', '');
INSERT INTO `require_contexts` VALUES (149, '环境', '');
INSERT INTO `require_contexts` VALUES (149, '天气', '');
INSERT INTO `require_contexts` VALUES (150, '年龄', '');
INSERT INTO `require_contexts` VALUES (150, '温度', '');
INSERT INTO `require_contexts` VALUES (150, '性别', '');
INSERT INTO `require_contexts` VALUES (150, '职业', '');
INSERT INTO `require_contexts` VALUES (150, '学历', '');
INSERT INTO `require_contexts` VALUES (150, '一天的时间段', '');
INSERT INTO `require_contexts` VALUES (150, '节假日', '');
INSERT INTO `require_contexts` VALUES (150, '环境', '');
INSERT INTO `require_contexts` VALUES (150, '天气', '');
INSERT INTO `require_contexts` VALUES (151, '年龄', '');
INSERT INTO `require_contexts` VALUES (151, '温度', '');
INSERT INTO `require_contexts` VALUES (151, '性别', '');
INSERT INTO `require_contexts` VALUES (151, '职业', '');
INSERT INTO `require_contexts` VALUES (151, '学历', '');
INSERT INTO `require_contexts` VALUES (151, '一天的时间段', '');
INSERT INTO `require_contexts` VALUES (151, '节假日', '');
INSERT INTO `require_contexts` VALUES (151, '环境', '');
INSERT INTO `require_contexts` VALUES (151, '天气', '');
INSERT INTO `require_contexts` VALUES (152, '年龄', '');
INSERT INTO `require_contexts` VALUES (152, '温度', '');
INSERT INTO `require_contexts` VALUES (152, '性别', '');
INSERT INTO `require_contexts` VALUES (152, '职业', '');
INSERT INTO `require_contexts` VALUES (152, '学历', '');
INSERT INTO `require_contexts` VALUES (152, '一天的时间段', '');
INSERT INTO `require_contexts` VALUES (152, '节假日', '');
INSERT INTO `require_contexts` VALUES (152, '环境', '');
INSERT INTO `require_contexts` VALUES (152, '天气', '');
INSERT INTO `require_contexts` VALUES (153, '年龄', '');
INSERT INTO `require_contexts` VALUES (153, '温度', '');
INSERT INTO `require_contexts` VALUES (153, '性别', '');
INSERT INTO `require_contexts` VALUES (153, '职业', '');
INSERT INTO `require_contexts` VALUES (153, '学历', '');
INSERT INTO `require_contexts` VALUES (153, '一天的时间段', '');
INSERT INTO `require_contexts` VALUES (153, '节假日', '');
INSERT INTO `require_contexts` VALUES (153, '环境', '');
INSERT INTO `require_contexts` VALUES (153, '天气', '');
INSERT INTO `require_contexts` VALUES (154, '年龄', '');
INSERT INTO `require_contexts` VALUES (154, '温度', '');
INSERT INTO `require_contexts` VALUES (154, '性别', '');
INSERT INTO `require_contexts` VALUES (154, '职业', '');
INSERT INTO `require_contexts` VALUES (154, '学历', '');
INSERT INTO `require_contexts` VALUES (154, '一天的时间段', '');
INSERT INTO `require_contexts` VALUES (154, '节假日', '');
INSERT INTO `require_contexts` VALUES (154, '环境', '');
INSERT INTO `require_contexts` VALUES (154, '天气', '');
INSERT INTO `require_contexts` VALUES (155, '年龄', '');
INSERT INTO `require_contexts` VALUES (155, '温度', '');
INSERT INTO `require_contexts` VALUES (155, '性别', '');
INSERT INTO `require_contexts` VALUES (155, '职业', '');
INSERT INTO `require_contexts` VALUES (155, '学历', '');
INSERT INTO `require_contexts` VALUES (155, '一天的时间段', '');
INSERT INTO `require_contexts` VALUES (155, '节假日', '');
INSERT INTO `require_contexts` VALUES (155, '环境', '');
INSERT INTO `require_contexts` VALUES (155, '天气', '');
INSERT INTO `require_contexts` VALUES (156, '年龄', '');
INSERT INTO `require_contexts` VALUES (156, '温度', '');
INSERT INTO `require_contexts` VALUES (156, '性别', '');
INSERT INTO `require_contexts` VALUES (156, '职业', '');
INSERT INTO `require_contexts` VALUES (156, '学历', '');
INSERT INTO `require_contexts` VALUES (156, '一天的时间段', '');
INSERT INTO `require_contexts` VALUES (156, '节假日', '');
INSERT INTO `require_contexts` VALUES (156, '环境', '');
INSERT INTO `require_contexts` VALUES (156, '天气', '');
INSERT INTO `require_contexts` VALUES (157, '年龄', '');
INSERT INTO `require_contexts` VALUES (157, '温度', '');
INSERT INTO `require_contexts` VALUES (157, '性别', '');
INSERT INTO `require_contexts` VALUES (157, '职业', '');
INSERT INTO `require_contexts` VALUES (157, '学历', '');
INSERT INTO `require_contexts` VALUES (157, '一天的时间段', '');
INSERT INTO `require_contexts` VALUES (157, '节假日', '');
INSERT INTO `require_contexts` VALUES (157, '环境', '');
INSERT INTO `require_contexts` VALUES (157, '天气', '');
INSERT INTO `require_contexts` VALUES (158, '年龄', '');
INSERT INTO `require_contexts` VALUES (158, '温度', '');
INSERT INTO `require_contexts` VALUES (158, '性别', '');
INSERT INTO `require_contexts` VALUES (158, '职业', '');
INSERT INTO `require_contexts` VALUES (158, '学历', '');
INSERT INTO `require_contexts` VALUES (158, '一天的时间段', '');
INSERT INTO `require_contexts` VALUES (158, '节假日', '');
INSERT INTO `require_contexts` VALUES (158, '环境', '');
INSERT INTO `require_contexts` VALUES (158, '天气', '');
INSERT INTO `require_contexts` VALUES (159, '年龄', '');
INSERT INTO `require_contexts` VALUES (159, '温度', '');
INSERT INTO `require_contexts` VALUES (159, '性别', '');
INSERT INTO `require_contexts` VALUES (159, '职业', '');
INSERT INTO `require_contexts` VALUES (159, '学历', '');
INSERT INTO `require_contexts` VALUES (159, '一天的时间段', '');
INSERT INTO `require_contexts` VALUES (159, '节假日', '');
INSERT INTO `require_contexts` VALUES (159, '环境', '');
INSERT INTO `require_contexts` VALUES (159, '天气', '');
INSERT INTO `require_contexts` VALUES (160, '年龄', '');
INSERT INTO `require_contexts` VALUES (160, '温度', '');
INSERT INTO `require_contexts` VALUES (160, '性别', '');
INSERT INTO `require_contexts` VALUES (160, '职业', '');
INSERT INTO `require_contexts` VALUES (160, '学历', '');
INSERT INTO `require_contexts` VALUES (160, '一天的时间段', '');
INSERT INTO `require_contexts` VALUES (160, '节假日', '');
INSERT INTO `require_contexts` VALUES (160, '环境', '');
INSERT INTO `require_contexts` VALUES (160, '天气', '');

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
) ENGINE = InnoDB AUTO_INCREMENT = 33 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of require_pattern
-- ----------------------------
INSERT INTO `require_pattern` VALUES (20, '婚礼1', '0', '婚礼', '婚礼', '2019-12-29 15:22:33', 0, '2019-12-29 15:22:33', '-916313784');
INSERT INTO `require_pattern` VALUES (21, '婚礼2', '1', '婚礼', '婚礼', '2019-12-29 15:23:47', 0, '2019-12-29 15:23:47', NULL);
INSERT INTO `require_pattern` VALUES (22, '婚礼流程', '0', '婚礼流程', '婚礼', '2019-12-29 15:25:58', 0, '2019-12-29 15:25:58', '813602942');
INSERT INTO `require_pattern` VALUES (25, '婚礼', '0', '婚礼 新生成', 'new', '2019-12-30 01:39:02', 27, '2019-12-23 00:00:00', '-1645916456');
INSERT INTO `require_pattern` VALUES (26, '治病', '0', '治病 新生成', 'new', '2019-12-30 01:39:02', 0, '2019-11-19 17:00:11', '52141291');
INSERT INTO `require_pattern` VALUES (28, 'test_rewrite', '0', 'test_rewrite', 'test_rewrite', '2020-01-11 10:50:26', 0, '2019-12-21 08:05:09', '1707789913');
INSERT INTO `require_pattern` VALUES (29, 'Hehe', '0', 'Hehe', 'Hehe', '2020-02-28 14:55:39', 0, '2020-02-28 14:55:39', '-1979976654');
INSERT INTO `require_pattern` VALUES (32, '老年人养老', '5', '老年人养老 新生成', 'new', '2020-02-29 23:43:20', 5, '2020-02-25 14:01:38', '-112935628');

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
) ENGINE = InnoDB AUTO_INCREMENT = 33 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of require_pattern_detail
-- ----------------------------
INSERT INTO `require_pattern_detail` VALUES (1, 4);
INSERT INTO `require_pattern_detail` VALUES (2, 5);
INSERT INTO `require_pattern_detail` VALUES (3, 6);
INSERT INTO `require_pattern_detail` VALUES (4, 7);
INSERT INTO `require_pattern_detail` VALUES (5, 8);
INSERT INTO `require_pattern_detail` VALUES (6, 12);
INSERT INTO `require_pattern_detail` VALUES (7, 20);
INSERT INTO `require_pattern_detail` VALUES (7, 22);
INSERT INTO `require_pattern_detail` VALUES (8, 784);
INSERT INTO `require_pattern_detail` VALUES (9, 967);
INSERT INTO `require_pattern_detail` VALUES (10, 970);
INSERT INTO `require_pattern_detail` VALUES (11, 974);
INSERT INTO `require_pattern_detail` VALUES (12, 981);
INSERT INTO `require_pattern_detail` VALUES (13, 983);
INSERT INTO `require_pattern_detail` VALUES (14, 990);
INSERT INTO `require_pattern_detail` VALUES (15, 992);
INSERT INTO `require_pattern_detail` VALUES (16, 999);
INSERT INTO `require_pattern_detail` VALUES (17, 1006);
INSERT INTO `require_pattern_detail` VALUES (18, 1008);
INSERT INTO `require_pattern_detail` VALUES (19, 1015);
INSERT INTO `require_pattern_detail` VALUES (23, 1031);
INSERT INTO `require_pattern_detail` VALUES (24, 1038);
INSERT INTO `require_pattern_detail` VALUES (21, 1079);
INSERT INTO `require_pattern_detail` VALUES (27, 1089);
INSERT INTO `require_pattern_detail` VALUES (20, 1107);
INSERT INTO `require_pattern_detail` VALUES (22, 1121);
INSERT INTO `require_pattern_detail` VALUES (28, 1163);
INSERT INTO `require_pattern_detail` VALUES (25, 1460);
INSERT INTO `require_pattern_detail` VALUES (26, 1467);
INSERT INTO `require_pattern_detail` VALUES (32, 1469);
INSERT INTO `require_pattern_detail` VALUES (29, 1471);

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
) ENGINE = InnoDB AUTO_INCREMENT = 187 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_require
-- ----------------------------
INSERT INTO `user_require` VALUES ('test_require1', 1, '2019-11-09 14:29:15', 1, 'http://flowable-linan.192.168.42.159.nip.io/flowable-explorer/modeler.html?modelId=1574175248.6592703', '{\"extra\":[],\"restricts\":[{\"goalId\":2,\"restrictedGoalIds\":[],\"restrictedRpIds\":[1],\"restricts\":[{\"goalId\":2,\"key\":\"服务提供者\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"地铁\",\"valueType\":\"service-provider\"}]},{\"goalId\":3,\"restrictedGoalIds\":[],\"restrictedRpIds\":[2],\"restricts\":[{\"goalId\":3,\"key\":\"服务提供者\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"江边\",\"valueType\":\"service-provider\"}]}],\"success\":[{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"出行方式\",\"goalId\":2,\"hasMatched\":true,\"parentId\":1,\"requireId\":1,\"restricts\":[{\"$ref\":\"$.restricts[0].restricts[0]\"}],\"rpId\":-1},\"id\":2}],\"rps\":{\"data\":[{\"children\":[],\"goal\":{\"content\":\"出行方式\",\"goalId\":4,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":4,\"key\":\"服务提供者\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"地铁\",\"valueType\":\"service-provider\"}],\"rpId\":1},\"id\":4}],\"goalNum\":1,\"info\":{\"description\":\"老年人市内出行方式\",\"domain\":\"健康养老\",\"frequency\":0,\"name\":\"老年人市内旅行出行方式\",\"rpId\":1,\"timestamp\":1573309887000}}},{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"目的地\",\"goalId\":3,\"hasMatched\":true,\"parentId\":1,\"requireId\":1,\"restricts\":[{\"$ref\":\"$.restricts[1].restricts[0]\"}],\"rpId\":-1},\"id\":3}],\"rps\":{\"data\":[{\"children\":[],\"goal\":{\"content\":\"目的地\",\"goalId\":5,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":5,\"key\":\"服务提供者\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"江边\",\"valueType\":\"service-provider\"}],\"rpId\":2},\"id\":5}],\"goalNum\":1,\"info\":{\"description\":\"老年人旅行目的地\",\"domain\":\"健康养老\",\"frequency\":0,\"name\":\"老年人旅行目的地1\",\"rpId\":2,\"timestamp\":1573309966000}}}]}');
INSERT INTO `user_require` VALUES ('test_require1', 2, '2019-11-10 04:30:34', 0, NULL, '{\"extra\":[],\"restricts\":[{\"goalId\":25,\"restrictedGoalIds\":[24],\"restrictedRpIds\":[5],\"restricts\":[{\"goalId\":25,\"key\":\"after\",\"maxValue\":9999.0,\"minValue\":1.0,\"unit\":\"24\",\"value\":\"急救\",\"valueType\":\"after\"}]}],\"success\":[{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"急救\",\"goalId\":24,\"hasMatched\":true,\"parentId\":23,\"requireId\":2,\"restricts\":[],\"rpId\":-1},\"id\":24}],\"rps\":{\"data\":[{\"children\":[],\"goal\":{\"content\":\"急救\",\"goalId\":7,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":4},\"id\":7}],\"goalNum\":1,\"info\":{\"description\":\"老年人急救\",\"domain\":\"健康养老\",\"frequency\":0,\"name\":\"老年人急救1\",\"rpId\":4,\"timestamp\":1573360026000}}},{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"康复\",\"goalId\":25,\"hasMatched\":true,\"parentId\":23,\"requireId\":2,\"restricts\":[{\"$ref\":\"$.restricts[0].restricts[0]\"}],\"rpId\":-1},\"id\":25}],\"rps\":{\"data\":[{\"children\":[],\"goal\":{\"content\":\"康复\",\"goalId\":8,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":5},\"id\":8}],\"goalNum\":1,\"info\":{\"description\":\"老年人康复\",\"domain\":\"健康养老\",\"frequency\":0,\"name\":\"老年人康复1\",\"rpId\":5,\"timestamp\":1573360093000}}},{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"goal1\",\"goalId\":26,\"hasMatched\":true,\"parentId\":23,\"requireId\":2,\"restricts\":[],\"rpId\":-1},\"id\":26}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"goal2\",\"goalId\":21,\"hasMatched\":false,\"parentId\":20,\"requireId\":-1,\"restricts\":[],\"rpId\":7},\"id\":21}],\"goal\":{\"content\":\"goal\",\"goalId\":20,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":7},\"id\":20},{\"children\":[],\"goal\":{\"content\":\"goal1\",\"goalId\":22,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":7},\"id\":22}],\"goalNum\":3,\"info\":{\"description\":\"测试\",\"domain\":\"测试\",\"frequency\":0,\"name\":\"测试\",\"rpId\":7,\"timestamp\":1574304494000}}}]}');
INSERT INTO `user_require` VALUES ('test_require1', 3, '2019-11-10 05:21:11', 1, NULL, '{\"extra\":[],\"restricts\":[],\"success\":[{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"维修\",\"goalId\":13,\"hasMatched\":true,\"parentId\":-1,\"requireId\":3,\"restricts\":[],\"rpId\":-1},\"id\":13}],\"rps\":{\"data\":[{\"children\":[],\"goal\":{\"content\":\"维修\",\"goalId\":12,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":6},\"id\":12}],\"goalNum\":1,\"info\":{\"description\":\"修家电\",\"domain\":\"健康养老\",\"frequency\":0,\"name\":\"老年人家电维修\",\"rpId\":6,\"timestamp\":1573363231000}}}]}');
INSERT INTO `user_require` VALUES ('test_require1', 8, '2019-11-19 17:00:11', 2, 'http://flowable-linan.192.168.42.159.nip.io/flowable-explorer/modeler.html?modelId=1574643009.142759', '{\"extra\":[],\"restricts\":[],\"success\":[{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"急救\",\"goalId\":19,\"hasMatched\":true,\"parentId\":18,\"requireId\":8,\"restricts\":[],\"rpId\":-1},\"id\":19}],\"rps\":{\"data\":[{\"children\":[],\"goal\":{\"content\":\"急救\",\"goalId\":7,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":4},\"id\":7}],\"goalNum\":1,\"info\":{\"description\":\"老年人急救\",\"domain\":\"健康养老\",\"frequency\":0,\"name\":\"老年人急救1\",\"rpId\":4,\"timestamp\":1573360026000}}}]}');
INSERT INTO `user_require` VALUES ('1', 116, '2019-12-22 08:56:55', 1, NULL, '{\"contexts\":{},\"extra\":[],\"restricts\":[{\"goalId\":770,\"restrictedGoalIds\":[770,771,772,773,774,775,776],\"restrictedRpIds\":[8],\"restricts\":[{\"goalId\":770,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}]},{\"goalId\":771,\"restrictedGoalIds\":[771],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":771,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":771,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}]},{\"goalId\":774,\"restrictedGoalIds\":[774,775,776],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":774,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}]},{\"goalId\":775,\"restrictedGoalIds\":[775],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":775,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}]},{\"goalId\":776,\"restrictedGoalIds\":[776],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":776,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":776,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}]}],\"success\":[{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":771,\"hasMatched\":true,\"parentId\":770,\"requireId\":116,\"restricts\":[{\"goalId\":771,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":771,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":771},{\"children\":[],\"goal\":{\"content\":\"交通\",\"goalId\":772,\"hasMatched\":true,\"parentId\":770,\"requireId\":116,\"restricts\":[],\"rpId\":-1},\"id\":772},{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":775,\"hasMatched\":true,\"parentId\":774,\"requireId\":116,\"restricts\":[{\"goalId\":775,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":775},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":776,\"hasMatched\":true,\"parentId\":774,\"requireId\":116,\"restricts\":[{\"goalId\":776,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":776,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":776}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":774,\"hasMatched\":true,\"parentId\":773,\"requireId\":116,\"restricts\":[{\"goalId\":774,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":-1},\"id\":774}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":773,\"hasMatched\":true,\"parentId\":770,\"requireId\":116,\"restricts\":[],\"rpId\":-1},\"id\":773}],\"goal\":{\"content\":\"婚礼\",\"goalId\":770,\"hasMatched\":true,\"parentId\":-1,\"requireId\":116,\"restricts\":[{\"goalId\":770,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":770}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":785,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[{\"goalId\":785,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":785,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":785},{\"children\":[],\"goal\":{\"content\":\"交通\",\"goalId\":786,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":786},{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":789,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":789,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":789},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":790,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":790,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":790,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":790}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":788,\"hasMatched\":false,\"parentId\":787,\"requireId\":-1,\"restricts\":[{\"goalId\":788,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":8},\"id\":788}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":787,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":787}],\"goal\":{\"content\":\"婚礼\",\"goalId\":784,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":784,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":784}],\"goalNum\":7,\"info\":{\"description\":\"婚礼\",\"domain\":\"健康养老\",\"frequency\":0,\"fresh\":1577018148000,\"name\":\"婚礼\",\"rpId\":8,\"support\":0,\"timestamp\":1577018148000}}}],\"targetTree\":{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":771,\"hasMatched\":true,\"parentId\":770,\"requireId\":116,\"restricts\":[{\"$ref\":\"$.restricts[1].restricts[0]\"},{\"$ref\":\"$.restricts[1].restricts[1]\"}],\"rpId\":-1},\"id\":771},{\"children\":[],\"goal\":{\"content\":\"交通\",\"goalId\":772,\"hasMatched\":true,\"parentId\":770,\"requireId\":116,\"restricts\":[],\"rpId\":-1},\"id\":772},{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":775,\"hasMatched\":true,\"parentId\":774,\"requireId\":116,\"restricts\":[{\"$ref\":\"$.restricts[3].restricts[0]\"}],\"rpId\":-1},\"id\":775},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":776,\"hasMatched\":true,\"parentId\":774,\"requireId\":116,\"restricts\":[{\"$ref\":\"$.restricts[4].restricts[0]\"},{\"$ref\":\"$.restricts[4].restricts[1]\"}],\"rpId\":-1},\"id\":776}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":774,\"hasMatched\":true,\"parentId\":773,\"requireId\":116,\"restricts\":[{\"$ref\":\"$.restricts[2].restricts[0]\"}],\"rpId\":-1},\"id\":774}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":773,\"hasMatched\":true,\"parentId\":770,\"requireId\":116,\"restricts\":[],\"rpId\":-1},\"id\":773}],\"goal\":{\"content\":\"婚礼\",\"goalId\":770,\"hasMatched\":true,\"parentId\":-1,\"requireId\":116,\"restricts\":[{\"$ref\":\"$.restricts[0].restricts[0]\"}],\"rpId\":-1},\"id\":770}}');
INSERT INTO `user_require` VALUES ('1', 117, '2019-12-22 11:58:53', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('1', 118, '2019-12-22 12:37:55', 1, NULL, '{\"extra\":[{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":796,\"hasMatched\":false,\"parentId\":795,\"requireId\":118,\"restricts\":[{\"goalId\":796,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":796},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":797,\"hasMatched\":false,\"parentId\":795,\"requireId\":118,\"restricts\":[{\"goalId\":797,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":797,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":797}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":795,\"hasMatched\":false,\"parentId\":794,\"requireId\":118,\"restricts\":[{\"goalId\":795,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":-1},\"id\":795}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":794,\"hasMatched\":false,\"parentId\":791,\"requireId\":118,\"restricts\":[],\"rpId\":-1},\"id\":794}],\"restricts\":[{\"goalId\":791,\"restrictedGoalIds\":[792,793,794],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":791,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}]},{\"goalId\":792,\"restrictedGoalIds\":[792],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":792,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":792,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}]},{\"goalId\":795,\"restrictedGoalIds\":[796,797],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].goal.restricts[0]\"}]},{\"goalId\":796,\"restrictedGoalIds\":[796],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[0].goal.restricts[0]\"}]},{\"goalId\":797,\"restrictedGoalIds\":[797],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[0]\"},{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[1]\"}]}],\"success\":[{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":792,\"hasMatched\":true,\"parentId\":791,\"requireId\":118,\"restricts\":[{\"$ref\":\"$.restricts[1].restricts[0]\"},{\"$ref\":\"$.restricts[1].restricts[1]\"}],\"rpId\":-1},\"id\":792}],\"goal\":{\"content\":\"婚礼\",\"goalId\":791,\"hasMatched\":true,\"parentId\":-1,\"requireId\":118,\"restricts\":[{\"$ref\":\"$.restricts[0].restricts[0]\"}],\"rpId\":-1},\"id\":791}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":785,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[{\"goalId\":785,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":785,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":785},{\"children\":[],\"goal\":{\"content\":\"交通\",\"goalId\":786,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":786},{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":789,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":789,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":789},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":790,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":790,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":790,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":790}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":788,\"hasMatched\":false,\"parentId\":787,\"requireId\":-1,\"restricts\":[{\"goalId\":788,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":8},\"id\":788}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":787,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":787}],\"goal\":{\"content\":\"婚礼\",\"goalId\":784,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":784,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":784}],\"goalNum\":7,\"info\":{\"description\":\"婚礼\",\"domain\":\"健康养老\",\"frequency\":0,\"name\":\"婚礼\",\"rpId\":8,\"timestamp\":1577018148000}}}]}');
INSERT INTO `user_require` VALUES ('1', 119, '2019-12-22 12:48:33', 1, NULL, '{\"extra\":[{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":803,\"hasMatched\":false,\"parentId\":802,\"requireId\":119,\"restricts\":[{\"goalId\":803,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":803},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":804,\"hasMatched\":false,\"parentId\":802,\"requireId\":119,\"restricts\":[{\"goalId\":804,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":804,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":804}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":802,\"hasMatched\":false,\"parentId\":801,\"requireId\":119,\"restricts\":[{\"goalId\":802,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":-1},\"id\":802}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":801,\"hasMatched\":false,\"parentId\":798,\"requireId\":119,\"restricts\":[],\"rpId\":-1},\"id\":801}],\"restricts\":[{\"goalId\":798,\"restrictedGoalIds\":[799,800,801],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":798,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}]},{\"goalId\":799,\"restrictedGoalIds\":[799],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":799,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":799,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}]},{\"goalId\":802,\"restrictedGoalIds\":[803,804],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].goal.restricts[0]\"}]},{\"goalId\":803,\"restrictedGoalIds\":[803],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[0].goal.restricts[0]\"}]},{\"goalId\":804,\"restrictedGoalIds\":[804],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[0]\"},{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[1]\"}]}],\"success\":[{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":799,\"hasMatched\":true,\"parentId\":798,\"requireId\":119,\"restricts\":[{\"$ref\":\"$.restricts[1].restricts[0]\"},{\"$ref\":\"$.restricts[1].restricts[1]\"}],\"rpId\":-1},\"id\":799}],\"goal\":{\"content\":\"婚礼\",\"goalId\":798,\"hasMatched\":true,\"parentId\":-1,\"requireId\":119,\"restricts\":[{\"$ref\":\"$.restricts[0].restricts[0]\"}],\"rpId\":-1},\"id\":798}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":785,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[{\"goalId\":785,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":785,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":785},{\"children\":[],\"goal\":{\"content\":\"交通\",\"goalId\":786,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":786},{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":789,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":789,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":789},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":790,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":790,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":790,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":790}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":788,\"hasMatched\":false,\"parentId\":787,\"requireId\":-1,\"restricts\":[{\"goalId\":788,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":8},\"id\":788}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":787,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":787}],\"goal\":{\"content\":\"婚礼\",\"goalId\":784,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":784,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":784}],\"goalNum\":7,\"info\":{\"description\":\"婚礼\",\"domain\":\"健康养老\",\"frequency\":0,\"name\":\"婚礼\",\"rpId\":8,\"timestamp\":1577018148000}}}]}');
INSERT INTO `user_require` VALUES ('1', 120, '2019-12-22 12:50:57', 1, NULL, '{\"extra\":[{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":810,\"hasMatched\":false,\"parentId\":809,\"requireId\":120,\"restricts\":[{\"goalId\":810,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":810},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":811,\"hasMatched\":false,\"parentId\":809,\"requireId\":120,\"restricts\":[{\"goalId\":811,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":811,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":811}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":809,\"hasMatched\":false,\"parentId\":808,\"requireId\":120,\"restricts\":[{\"goalId\":809,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":-1},\"id\":809}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":808,\"hasMatched\":false,\"parentId\":805,\"requireId\":120,\"restricts\":[],\"rpId\":-1},\"id\":808}],\"restricts\":[{\"goalId\":805,\"restrictedGoalIds\":[806,807,808],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":805,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}]},{\"goalId\":806,\"restrictedGoalIds\":[806],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":806,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":806,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}]},{\"goalId\":809,\"restrictedGoalIds\":[810,811],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].goal.restricts[0]\"}]},{\"goalId\":810,\"restrictedGoalIds\":[810],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[0].goal.restricts[0]\"}]},{\"goalId\":811,\"restrictedGoalIds\":[811],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[0]\"},{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[1]\"}]}],\"success\":[{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":806,\"hasMatched\":true,\"parentId\":805,\"requireId\":120,\"restricts\":[{\"$ref\":\"$.restricts[1].restricts[0]\"},{\"$ref\":\"$.restricts[1].restricts[1]\"}],\"rpId\":-1},\"id\":806}],\"goal\":{\"content\":\"婚礼\",\"goalId\":805,\"hasMatched\":true,\"parentId\":-1,\"requireId\":120,\"restricts\":[{\"$ref\":\"$.restricts[0].restricts[0]\"}],\"rpId\":-1},\"id\":805}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":785,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[{\"goalId\":785,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":785,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":785},{\"children\":[],\"goal\":{\"content\":\"交通\",\"goalId\":786,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":786},{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":789,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":789,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":789},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":790,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":790,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":790,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":790}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":788,\"hasMatched\":false,\"parentId\":787,\"requireId\":-1,\"restricts\":[{\"goalId\":788,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":8},\"id\":788}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":787,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":787}],\"goal\":{\"content\":\"婚礼\",\"goalId\":784,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":784,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":784}],\"goalNum\":7,\"info\":{\"description\":\"婚礼\",\"domain\":\"健康养老\",\"frequency\":0,\"name\":\"婚礼\",\"rpId\":8,\"timestamp\":1577018148000}}}]}');
INSERT INTO `user_require` VALUES ('1', 121, '2019-12-22 13:01:41', 1, NULL, '{\"extra\":[{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":817,\"hasMatched\":false,\"parentId\":816,\"requireId\":121,\"restricts\":[{\"goalId\":817,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":817},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":818,\"hasMatched\":false,\"parentId\":816,\"requireId\":121,\"restricts\":[{\"goalId\":818,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":818,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":818}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":816,\"hasMatched\":false,\"parentId\":815,\"requireId\":121,\"restricts\":[{\"goalId\":816,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":-1},\"id\":816}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":815,\"hasMatched\":false,\"parentId\":812,\"requireId\":121,\"restricts\":[],\"rpId\":-1},\"id\":815}],\"restricts\":[{\"goalId\":812,\"restrictedGoalIds\":[813,814,815],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":812,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}]},{\"goalId\":813,\"restrictedGoalIds\":[813],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":813,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":813,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}]},{\"goalId\":816,\"restrictedGoalIds\":[817,818],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].goal.restricts[0]\"}]},{\"goalId\":817,\"restrictedGoalIds\":[817],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[0].goal.restricts[0]\"}]},{\"goalId\":818,\"restrictedGoalIds\":[818],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[0]\"},{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[1]\"}]}],\"success\":[{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":813,\"hasMatched\":true,\"parentId\":812,\"requireId\":121,\"restricts\":[{\"$ref\":\"$.restricts[1].restricts[0]\"},{\"$ref\":\"$.restricts[1].restricts[1]\"}],\"rpId\":-1},\"id\":813}],\"goal\":{\"content\":\"婚礼\",\"goalId\":812,\"hasMatched\":true,\"parentId\":-1,\"requireId\":121,\"restricts\":[{\"$ref\":\"$.restricts[0].restricts[0]\"}],\"rpId\":-1},\"id\":812}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":785,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[{\"goalId\":785,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":785,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":785},{\"children\":[],\"goal\":{\"content\":\"交通\",\"goalId\":786,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":786},{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":789,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":789,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":789},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":790,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":790,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":790,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":790}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":788,\"hasMatched\":false,\"parentId\":787,\"requireId\":-1,\"restricts\":[{\"goalId\":788,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":8},\"id\":788}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":787,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":787}],\"goal\":{\"content\":\"婚礼\",\"goalId\":784,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":784,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":784}],\"goalNum\":7,\"info\":{\"description\":\"婚礼\",\"domain\":\"健康养老\",\"frequency\":0,\"name\":\"婚礼\",\"rpId\":8,\"timestamp\":1577018148000}}}]}');
INSERT INTO `user_require` VALUES ('1', 123, '2019-12-22 13:21:52', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('1', 124, '2019-12-22 13:22:08', 1, NULL, '{\"extra\":[{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":831,\"hasMatched\":false,\"parentId\":830,\"requireId\":124,\"restricts\":[{\"goalId\":831,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":831},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":832,\"hasMatched\":false,\"parentId\":830,\"requireId\":124,\"restricts\":[{\"goalId\":832,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":832,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":832}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":830,\"hasMatched\":false,\"parentId\":829,\"requireId\":124,\"restricts\":[{\"goalId\":830,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":-1},\"id\":830}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":829,\"hasMatched\":false,\"parentId\":826,\"requireId\":124,\"restricts\":[],\"rpId\":-1},\"id\":829}],\"restricts\":[{\"goalId\":826,\"restrictedGoalIds\":[827,828,829],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":826,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}]},{\"goalId\":827,\"restrictedGoalIds\":[827],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":827,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":827,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}]},{\"goalId\":830,\"restrictedGoalIds\":[831,832],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].goal.restricts[0]\"}]},{\"goalId\":831,\"restrictedGoalIds\":[831],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[0].goal.restricts[0]\"}]},{\"goalId\":832,\"restrictedGoalIds\":[832],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[0]\"},{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[1]\"}]}],\"success\":[{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":827,\"hasMatched\":true,\"parentId\":826,\"requireId\":124,\"restricts\":[{\"$ref\":\"$.restricts[1].restricts[0]\"},{\"$ref\":\"$.restricts[1].restricts[1]\"}],\"rpId\":-1},\"id\":827}],\"goal\":{\"content\":\"婚礼\",\"goalId\":826,\"hasMatched\":true,\"parentId\":-1,\"requireId\":124,\"restricts\":[{\"$ref\":\"$.restricts[0].restricts[0]\"}],\"rpId\":-1},\"id\":826}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":785,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[{\"goalId\":785,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":785,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":785},{\"children\":[],\"goal\":{\"content\":\"交通\",\"goalId\":786,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":786},{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":789,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":789,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":789},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":790,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":790,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":790,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":790}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":788,\"hasMatched\":false,\"parentId\":787,\"requireId\":-1,\"restricts\":[{\"goalId\":788,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":8},\"id\":788}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":787,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":787}],\"goal\":{\"content\":\"婚礼\",\"goalId\":784,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":784,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":784}],\"goalNum\":7,\"info\":{\"description\":\"婚礼\",\"domain\":\"健康养老\",\"frequency\":0,\"name\":\"婚礼\",\"rpId\":8,\"timestamp\":1577018148000}}}]}');
INSERT INTO `user_require` VALUES ('1', 125, '2019-12-22 13:22:49', 1, NULL, '{\"extra\":[{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":838,\"hasMatched\":false,\"parentId\":837,\"requireId\":125,\"restricts\":[{\"goalId\":838,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":838},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":839,\"hasMatched\":false,\"parentId\":837,\"requireId\":125,\"restricts\":[{\"goalId\":839,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":839,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":839}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":837,\"hasMatched\":false,\"parentId\":836,\"requireId\":125,\"restricts\":[{\"goalId\":837,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":-1},\"id\":837}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":836,\"hasMatched\":false,\"parentId\":833,\"requireId\":125,\"restricts\":[],\"rpId\":-1},\"id\":836}],\"restricts\":[{\"goalId\":833,\"restrictedGoalIds\":[834,835,836],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":833,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}]},{\"goalId\":834,\"restrictedGoalIds\":[834],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":834,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":834,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}]},{\"goalId\":837,\"restrictedGoalIds\":[838,839],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].goal.restricts[0]\"}]},{\"goalId\":838,\"restrictedGoalIds\":[838],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[0].goal.restricts[0]\"}]},{\"goalId\":839,\"restrictedGoalIds\":[839],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[0]\"},{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[1]\"}]}],\"success\":[{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":834,\"hasMatched\":true,\"parentId\":833,\"requireId\":125,\"restricts\":[{\"$ref\":\"$.restricts[1].restricts[0]\"},{\"$ref\":\"$.restricts[1].restricts[1]\"}],\"rpId\":-1},\"id\":834}],\"goal\":{\"content\":\"婚礼\",\"goalId\":833,\"hasMatched\":true,\"parentId\":-1,\"requireId\":125,\"restricts\":[{\"$ref\":\"$.restricts[0].restricts[0]\"}],\"rpId\":-1},\"id\":833}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":785,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[{\"goalId\":785,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":785,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":785},{\"children\":[],\"goal\":{\"content\":\"交通\",\"goalId\":786,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":786},{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":789,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":789,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":789},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":790,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":790,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":790,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":790}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":788,\"hasMatched\":false,\"parentId\":787,\"requireId\":-1,\"restricts\":[{\"goalId\":788,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":8},\"id\":788}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":787,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":787}],\"goal\":{\"content\":\"婚礼\",\"goalId\":784,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":784,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":784}],\"goalNum\":7,\"info\":{\"description\":\"婚礼\",\"domain\":\"健康养老\",\"frequency\":0,\"name\":\"婚礼\",\"rpId\":8,\"timestamp\":1577018148000}}}]}');
INSERT INTO `user_require` VALUES ('1', 126, '2019-12-22 13:26:00', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('1', 127, '2019-12-22 13:28:15', 1, NULL, '{\"extra\":[{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":852,\"hasMatched\":false,\"parentId\":851,\"requireId\":127,\"restricts\":[{\"goalId\":852,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":852},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":853,\"hasMatched\":false,\"parentId\":851,\"requireId\":127,\"restricts\":[{\"goalId\":853,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":853,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":853}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":851,\"hasMatched\":false,\"parentId\":850,\"requireId\":127,\"restricts\":[{\"goalId\":851,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":-1},\"id\":851}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":850,\"hasMatched\":false,\"parentId\":847,\"requireId\":127,\"restricts\":[],\"rpId\":-1},\"id\":850}],\"restricts\":[{\"goalId\":847,\"restrictedGoalIds\":[848,849,850],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":847,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}]},{\"goalId\":848,\"restrictedGoalIds\":[848],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":848,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":848,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}]},{\"goalId\":851,\"restrictedGoalIds\":[852,853],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].goal.restricts[0]\"}]},{\"goalId\":852,\"restrictedGoalIds\":[852],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[0].goal.restricts[0]\"}]},{\"goalId\":853,\"restrictedGoalIds\":[853],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[0]\"},{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[1]\"}]}],\"success\":[{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":848,\"hasMatched\":true,\"parentId\":847,\"requireId\":127,\"restricts\":[{\"$ref\":\"$.restricts[1].restricts[0]\"},{\"$ref\":\"$.restricts[1].restricts[1]\"}],\"rpId\":-1},\"id\":848}],\"goal\":{\"content\":\"婚礼\",\"goalId\":847,\"hasMatched\":true,\"parentId\":-1,\"requireId\":127,\"restricts\":[{\"$ref\":\"$.restricts[0].restricts[0]\"}],\"rpId\":-1},\"id\":847}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":785,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[{\"goalId\":785,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":785,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":785},{\"children\":[],\"goal\":{\"content\":\"交通\",\"goalId\":786,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":786},{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":789,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":789,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":789},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":790,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":790,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":790,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":790}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":788,\"hasMatched\":false,\"parentId\":787,\"requireId\":-1,\"restricts\":[{\"goalId\":788,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":8},\"id\":788}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":787,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":787}],\"goal\":{\"content\":\"婚礼\",\"goalId\":784,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":784,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":784}],\"goalNum\":7,\"info\":{\"description\":\"婚礼\",\"domain\":\"健康养老\",\"frequency\":0,\"name\":\"婚礼\",\"rpId\":8,\"timestamp\":1577018148000}}}]}');
INSERT INTO `user_require` VALUES ('1', 129, '2019-12-23 07:47:32', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('1', 130, '2019-12-23 07:53:00', 1, NULL, '{\"extra\":[{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":867,\"hasMatched\":false,\"parentId\":866,\"requireId\":130,\"restricts\":[{\"goalId\":867,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":867},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":868,\"hasMatched\":false,\"parentId\":866,\"requireId\":130,\"restricts\":[{\"goalId\":868,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":868,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":868}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":866,\"hasMatched\":false,\"parentId\":865,\"requireId\":130,\"restricts\":[{\"goalId\":866,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":-1},\"id\":866}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":865,\"hasMatched\":false,\"parentId\":862,\"requireId\":130,\"restricts\":[],\"rpId\":-1},\"id\":865}],\"restricts\":[{\"goalId\":862,\"restrictedGoalIds\":[863,864,865],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":862,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}]},{\"goalId\":863,\"restrictedGoalIds\":[863],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":863,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":863,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}]},{\"goalId\":866,\"restrictedGoalIds\":[867,868],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].goal.restricts[0]\"}]},{\"goalId\":867,\"restrictedGoalIds\":[867],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[0].goal.restricts[0]\"}]},{\"goalId\":868,\"restrictedGoalIds\":[868],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[0]\"},{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[1]\"}]}],\"success\":[{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":863,\"hasMatched\":true,\"parentId\":862,\"requireId\":130,\"restricts\":[{\"$ref\":\"$.restricts[1].restricts[0]\"},{\"$ref\":\"$.restricts[1].restricts[1]\"}],\"rpId\":-1},\"id\":863}],\"goal\":{\"content\":\"婚礼\",\"goalId\":862,\"hasMatched\":true,\"parentId\":-1,\"requireId\":130,\"restricts\":[{\"$ref\":\"$.restricts[0].restricts[0]\"}],\"rpId\":-1},\"id\":862}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":785,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[{\"goalId\":785,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":785,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":785},{\"children\":[],\"goal\":{\"content\":\"交通\",\"goalId\":786,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":786},{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":789,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":789,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":789},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":790,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":790,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":790,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":790}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":788,\"hasMatched\":false,\"parentId\":787,\"requireId\":-1,\"restricts\":[{\"goalId\":788,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":8},\"id\":788}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":787,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":787}],\"goal\":{\"content\":\"婚礼\",\"goalId\":784,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":784,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":784}],\"goalNum\":7,\"info\":{\"description\":\"婚礼\",\"domain\":\"健康养老\",\"frequency\":0,\"name\":\"婚礼\",\"rpId\":8,\"timestamp\":1577018148000}}}]}');
INSERT INTO `user_require` VALUES ('1', 131, '2019-12-23 08:54:45', 1, NULL, '{\"extra\":[{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":874,\"hasMatched\":false,\"parentId\":873,\"requireId\":131,\"restricts\":[{\"goalId\":874,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":874},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":875,\"hasMatched\":false,\"parentId\":873,\"requireId\":131,\"restricts\":[{\"goalId\":875,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":875,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":875}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":873,\"hasMatched\":false,\"parentId\":872,\"requireId\":131,\"restricts\":[{\"goalId\":873,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":-1},\"id\":873}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":872,\"hasMatched\":false,\"parentId\":869,\"requireId\":131,\"restricts\":[],\"rpId\":-1},\"id\":872}],\"restricts\":[{\"goalId\":869,\"restrictedGoalIds\":[870,871,872],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":869,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}]},{\"goalId\":870,\"restrictedGoalIds\":[870],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":870,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":870,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}]},{\"goalId\":873,\"restrictedGoalIds\":[874,875],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].goal.restricts[0]\"}]},{\"goalId\":874,\"restrictedGoalIds\":[874],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[0].goal.restricts[0]\"}]},{\"goalId\":875,\"restrictedGoalIds\":[875],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[0]\"},{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[1]\"}]}],\"success\":[{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":870,\"hasMatched\":true,\"parentId\":869,\"requireId\":131,\"restricts\":[{\"$ref\":\"$.restricts[1].restricts[0]\"},{\"$ref\":\"$.restricts[1].restricts[1]\"}],\"rpId\":-1},\"id\":870}],\"goal\":{\"content\":\"婚礼\",\"goalId\":869,\"hasMatched\":true,\"parentId\":-1,\"requireId\":131,\"restricts\":[{\"$ref\":\"$.restricts[0].restricts[0]\"}],\"rpId\":-1},\"id\":869}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":785,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[{\"goalId\":785,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":785,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":785},{\"children\":[],\"goal\":{\"content\":\"交通\",\"goalId\":786,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":786},{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":789,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":789,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":789},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":790,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":790,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":790,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":790}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":788,\"hasMatched\":false,\"parentId\":787,\"requireId\":-1,\"restricts\":[{\"goalId\":788,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":8},\"id\":788}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":787,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":787}],\"goal\":{\"content\":\"婚礼\",\"goalId\":784,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":784,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":784}],\"goalNum\":7,\"info\":{\"description\":\"婚礼\",\"domain\":\"健康养老\",\"frequency\":0,\"name\":\"婚礼\",\"rpId\":8,\"timestamp\":1577018148000}}}]}');
INSERT INTO `user_require` VALUES ('1', 132, '2019-12-23 08:55:06', 1, NULL, '{\"extra\":[{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":881,\"hasMatched\":false,\"parentId\":880,\"requireId\":132,\"restricts\":[{\"goalId\":881,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":881},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":882,\"hasMatched\":false,\"parentId\":880,\"requireId\":132,\"restricts\":[{\"goalId\":882,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":882,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":882}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":880,\"hasMatched\":false,\"parentId\":879,\"requireId\":132,\"restricts\":[{\"goalId\":880,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":-1},\"id\":880}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":879,\"hasMatched\":false,\"parentId\":876,\"requireId\":132,\"restricts\":[],\"rpId\":-1},\"id\":879}],\"restricts\":[{\"goalId\":876,\"restrictedGoalIds\":[877,878,879],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":876,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}]},{\"goalId\":877,\"restrictedGoalIds\":[877],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":877,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":877,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}]},{\"goalId\":880,\"restrictedGoalIds\":[881,882],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].goal.restricts[0]\"}]},{\"goalId\":881,\"restrictedGoalIds\":[881],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[0].goal.restricts[0]\"}]},{\"goalId\":882,\"restrictedGoalIds\":[882],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[0]\"},{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[1]\"}]}],\"success\":[{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":877,\"hasMatched\":true,\"parentId\":876,\"requireId\":132,\"restricts\":[{\"$ref\":\"$.restricts[1].restricts[0]\"},{\"$ref\":\"$.restricts[1].restricts[1]\"}],\"rpId\":-1},\"id\":877}],\"goal\":{\"content\":\"婚礼\",\"goalId\":876,\"hasMatched\":true,\"parentId\":-1,\"requireId\":132,\"restricts\":[{\"$ref\":\"$.restricts[0].restricts[0]\"}],\"rpId\":-1},\"id\":876}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":785,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[{\"goalId\":785,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":785,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":785},{\"children\":[],\"goal\":{\"content\":\"交通\",\"goalId\":786,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":786},{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":789,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":789,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":789},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":790,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":790,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":790,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":790}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":788,\"hasMatched\":false,\"parentId\":787,\"requireId\":-1,\"restricts\":[{\"goalId\":788,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":8},\"id\":788}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":787,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":787}],\"goal\":{\"content\":\"婚礼\",\"goalId\":784,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":784,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":784}],\"goalNum\":7,\"info\":{\"description\":\"婚礼\",\"domain\":\"健康养老\",\"frequency\":0,\"name\":\"婚礼\",\"rpId\":8,\"timestamp\":1577018148000}}}]}');
INSERT INTO `user_require` VALUES ('1', 133, '2019-12-23 09:15:49', 1, NULL, '{\"extra\":[{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":888,\"hasMatched\":false,\"parentId\":887,\"requireId\":133,\"restricts\":[{\"goalId\":888,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":888},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":889,\"hasMatched\":false,\"parentId\":887,\"requireId\":133,\"restricts\":[{\"goalId\":889,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":889,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":889}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":887,\"hasMatched\":false,\"parentId\":886,\"requireId\":133,\"restricts\":[{\"goalId\":887,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":-1},\"id\":887}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":886,\"hasMatched\":false,\"parentId\":883,\"requireId\":133,\"restricts\":[],\"rpId\":-1},\"id\":886}],\"restricts\":[{\"goalId\":883,\"restrictedGoalIds\":[884,885,886],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":883,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}]},{\"goalId\":884,\"restrictedGoalIds\":[884],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":884,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":884,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}]},{\"goalId\":887,\"restrictedGoalIds\":[888,889],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].goal.restricts[0]\"}]},{\"goalId\":888,\"restrictedGoalIds\":[888],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[0].goal.restricts[0]\"}]},{\"goalId\":889,\"restrictedGoalIds\":[889],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[0]\"},{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[1]\"}]}],\"success\":[{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":884,\"hasMatched\":true,\"parentId\":883,\"requireId\":133,\"restricts\":[{\"$ref\":\"$.restricts[1].restricts[0]\"},{\"$ref\":\"$.restricts[1].restricts[1]\"}],\"rpId\":-1},\"id\":884}],\"goal\":{\"content\":\"婚礼\",\"goalId\":883,\"hasMatched\":true,\"parentId\":-1,\"requireId\":133,\"restricts\":[{\"$ref\":\"$.restricts[0].restricts[0]\"}],\"rpId\":-1},\"id\":883}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":785,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[{\"goalId\":785,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":785,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":785},{\"children\":[],\"goal\":{\"content\":\"交通\",\"goalId\":786,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":786},{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":789,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":789,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":789},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":790,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":790,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":790,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":790}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":788,\"hasMatched\":false,\"parentId\":787,\"requireId\":-1,\"restricts\":[{\"goalId\":788,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":8},\"id\":788}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":787,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":787}],\"goal\":{\"content\":\"婚礼\",\"goalId\":784,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":784,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":784}],\"goalNum\":7,\"info\":{\"description\":\"婚礼\",\"domain\":\"健康养老\",\"frequency\":0,\"name\":\"婚礼\",\"rpId\":8,\"timestamp\":1577018148000}}}]}');
INSERT INTO `user_require` VALUES ('1', 134, '2019-12-23 09:17:12', 1, NULL, '{\"extra\":[{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":895,\"hasMatched\":false,\"parentId\":894,\"requireId\":134,\"restricts\":[{\"goalId\":895,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":895},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":896,\"hasMatched\":false,\"parentId\":894,\"requireId\":134,\"restricts\":[{\"goalId\":896,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":896,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":896}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":894,\"hasMatched\":false,\"parentId\":893,\"requireId\":134,\"restricts\":[{\"goalId\":894,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":-1},\"id\":894}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":893,\"hasMatched\":false,\"parentId\":890,\"requireId\":134,\"restricts\":[],\"rpId\":-1},\"id\":893}],\"restricts\":[{\"goalId\":890,\"restrictedGoalIds\":[891,892,893],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":890,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}]},{\"goalId\":891,\"restrictedGoalIds\":[891],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":891,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":891,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}]},{\"goalId\":894,\"restrictedGoalIds\":[895,896],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].goal.restricts[0]\"}]},{\"goalId\":895,\"restrictedGoalIds\":[895],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[0].goal.restricts[0]\"}]},{\"goalId\":896,\"restrictedGoalIds\":[896],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[0]\"},{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[1]\"}]}],\"success\":[{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":891,\"hasMatched\":true,\"parentId\":890,\"requireId\":134,\"restricts\":[{\"$ref\":\"$.restricts[1].restricts[0]\"},{\"$ref\":\"$.restricts[1].restricts[1]\"}],\"rpId\":-1},\"id\":891}],\"goal\":{\"content\":\"婚礼\",\"goalId\":890,\"hasMatched\":true,\"parentId\":-1,\"requireId\":134,\"restricts\":[{\"$ref\":\"$.restricts[0].restricts[0]\"}],\"rpId\":-1},\"id\":890}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":785,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[{\"goalId\":785,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":785,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":785},{\"children\":[],\"goal\":{\"content\":\"交通\",\"goalId\":786,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":786},{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":789,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":789,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":789},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":790,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":790,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":790,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":790}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":788,\"hasMatched\":false,\"parentId\":787,\"requireId\":-1,\"restricts\":[{\"goalId\":788,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":8},\"id\":788}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":787,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":787}],\"goal\":{\"content\":\"婚礼\",\"goalId\":784,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":784,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":784}],\"goalNum\":7,\"info\":{\"description\":\"婚礼\",\"domain\":\"健康养老\",\"frequency\":0,\"name\":\"婚礼\",\"rpId\":8,\"timestamp\":1577018148000}}}]}');
INSERT INTO `user_require` VALUES ('1', 135, '2019-12-23 09:33:56', 1, NULL, '{\"extra\":[{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":902,\"hasMatched\":false,\"parentId\":901,\"requireId\":135,\"restricts\":[{\"goalId\":902,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":902},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":903,\"hasMatched\":false,\"parentId\":901,\"requireId\":135,\"restricts\":[{\"goalId\":903,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":903,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":903}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":901,\"hasMatched\":false,\"parentId\":900,\"requireId\":135,\"restricts\":[{\"goalId\":901,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":-1},\"id\":901}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":900,\"hasMatched\":false,\"parentId\":897,\"requireId\":135,\"restricts\":[],\"rpId\":-1},\"id\":900}],\"restricts\":[{\"goalId\":897,\"restrictedGoalIds\":[898,899,900],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":897,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}]},{\"goalId\":898,\"restrictedGoalIds\":[898],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":898,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":898,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}]},{\"goalId\":901,\"restrictedGoalIds\":[902,903],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].goal.restricts[0]\"}]},{\"goalId\":902,\"restrictedGoalIds\":[902],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[0].goal.restricts[0]\"}]},{\"goalId\":903,\"restrictedGoalIds\":[903],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[0]\"},{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[1]\"}]}],\"success\":[{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":898,\"hasMatched\":true,\"parentId\":897,\"requireId\":135,\"restricts\":[{\"$ref\":\"$.restricts[1].restricts[0]\"},{\"$ref\":\"$.restricts[1].restricts[1]\"}],\"rpId\":-1},\"id\":898}],\"goal\":{\"content\":\"婚礼\",\"goalId\":897,\"hasMatched\":true,\"parentId\":-1,\"requireId\":135,\"restricts\":[{\"$ref\":\"$.restricts[0].restricts[0]\"}],\"rpId\":-1},\"id\":897}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":785,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[{\"goalId\":785,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":785,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":785},{\"children\":[],\"goal\":{\"content\":\"交通\",\"goalId\":786,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":786},{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":789,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":789,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":789},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":790,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":790,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":790,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":790}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":788,\"hasMatched\":false,\"parentId\":787,\"requireId\":-1,\"restricts\":[{\"goalId\":788,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":8},\"id\":788}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":787,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":787}],\"goal\":{\"content\":\"婚礼\",\"goalId\":784,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":784,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":784}],\"goalNum\":7,\"info\":{\"description\":\"婚礼\",\"domain\":\"健康养老\",\"frequency\":0,\"name\":\"婚礼\",\"rpId\":8,\"timestamp\":1577018148000}}}]}');
INSERT INTO `user_require` VALUES ('1', 136, '2019-12-24 05:17:17', 1, NULL, '{\"extra\":[{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":909,\"hasMatched\":false,\"parentId\":908,\"requireId\":136,\"restricts\":[{\"goalId\":909,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":909},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":910,\"hasMatched\":false,\"parentId\":908,\"requireId\":136,\"restricts\":[{\"goalId\":910,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":910,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":910}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":908,\"hasMatched\":false,\"parentId\":907,\"requireId\":136,\"restricts\":[{\"goalId\":908,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":-1},\"id\":908}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":907,\"hasMatched\":false,\"parentId\":904,\"requireId\":136,\"restricts\":[],\"rpId\":-1},\"id\":907}],\"restricts\":[{\"goalId\":904,\"restrictedGoalIds\":[905,906,907],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":904,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}]},{\"goalId\":905,\"restrictedGoalIds\":[905],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":905,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":905,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}]},{\"goalId\":908,\"restrictedGoalIds\":[909,910],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].goal.restricts[0]\"}]},{\"goalId\":909,\"restrictedGoalIds\":[909],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[0].goal.restricts[0]\"}]},{\"goalId\":910,\"restrictedGoalIds\":[910],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[0]\"},{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[1]\"}]}],\"success\":[{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":905,\"hasMatched\":true,\"parentId\":904,\"requireId\":136,\"restricts\":[{\"$ref\":\"$.restricts[1].restricts[0]\"},{\"$ref\":\"$.restricts[1].restricts[1]\"}],\"rpId\":-1},\"id\":905}],\"goal\":{\"content\":\"婚礼\",\"goalId\":904,\"hasMatched\":true,\"parentId\":-1,\"requireId\":136,\"restricts\":[{\"$ref\":\"$.restricts[0].restricts[0]\"}],\"rpId\":-1},\"id\":904}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":785,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[{\"goalId\":785,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":785,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":785},{\"children\":[],\"goal\":{\"content\":\"交通\",\"goalId\":786,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":786},{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":789,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":789,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":789},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":790,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":790,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":790,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":790}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":788,\"hasMatched\":false,\"parentId\":787,\"requireId\":-1,\"restricts\":[{\"goalId\":788,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":8},\"id\":788}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":787,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":787}],\"goal\":{\"content\":\"婚礼\",\"goalId\":784,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":784,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":784}],\"goalNum\":7,\"info\":{\"description\":\"婚礼\",\"domain\":\"健康养老\",\"frequency\":0,\"name\":\"婚礼\",\"rpId\":8,\"timestamp\":1577018148000}}}]}');
INSERT INTO `user_require` VALUES ('1', 137, '2019-12-24 05:18:01', 1, NULL, '{\"extra\":[{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":916,\"hasMatched\":false,\"parentId\":915,\"requireId\":137,\"restricts\":[{\"goalId\":916,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":916},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":917,\"hasMatched\":false,\"parentId\":915,\"requireId\":137,\"restricts\":[{\"goalId\":917,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":917,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":917}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":915,\"hasMatched\":false,\"parentId\":914,\"requireId\":137,\"restricts\":[{\"goalId\":915,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":-1},\"id\":915}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":914,\"hasMatched\":false,\"parentId\":911,\"requireId\":137,\"restricts\":[],\"rpId\":-1},\"id\":914}],\"restricts\":[{\"goalId\":911,\"restrictedGoalIds\":[912,913,914],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":911,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}]},{\"goalId\":912,\"restrictedGoalIds\":[912],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":912,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":912,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}]},{\"goalId\":915,\"restrictedGoalIds\":[916,917],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].goal.restricts[0]\"}]},{\"goalId\":916,\"restrictedGoalIds\":[916],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[0].goal.restricts[0]\"}]},{\"goalId\":917,\"restrictedGoalIds\":[917],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[0]\"},{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[1]\"}]}],\"success\":[{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":912,\"hasMatched\":true,\"parentId\":911,\"requireId\":137,\"restricts\":[{\"$ref\":\"$.restricts[1].restricts[0]\"},{\"$ref\":\"$.restricts[1].restricts[1]\"}],\"rpId\":-1},\"id\":912}],\"goal\":{\"content\":\"婚礼\",\"goalId\":911,\"hasMatched\":true,\"parentId\":-1,\"requireId\":137,\"restricts\":[{\"$ref\":\"$.restricts[0].restricts[0]\"}],\"rpId\":-1},\"id\":911}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":785,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[{\"goalId\":785,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":785,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":785},{\"children\":[],\"goal\":{\"content\":\"交通\",\"goalId\":786,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":786},{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":789,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":789,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":789},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":790,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":790,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":790,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":790}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":788,\"hasMatched\":false,\"parentId\":787,\"requireId\":-1,\"restricts\":[{\"goalId\":788,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":8},\"id\":788}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":787,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":787}],\"goal\":{\"content\":\"婚礼\",\"goalId\":784,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":784,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":784}],\"goalNum\":7,\"info\":{\"description\":\"婚礼\",\"domain\":\"健康养老\",\"frequency\":0,\"name\":\"婚礼\",\"rpId\":8,\"timestamp\":1577018148000}}}]}');
INSERT INTO `user_require` VALUES ('1', 138, '2019-12-24 05:24:05', 1, NULL, '{\"extra\":[{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":923,\"hasMatched\":false,\"parentId\":922,\"requireId\":138,\"restricts\":[{\"goalId\":923,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":923},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":924,\"hasMatched\":false,\"parentId\":922,\"requireId\":138,\"restricts\":[{\"goalId\":924,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":924,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":924}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":922,\"hasMatched\":false,\"parentId\":921,\"requireId\":138,\"restricts\":[{\"goalId\":922,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":-1},\"id\":922}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":921,\"hasMatched\":false,\"parentId\":918,\"requireId\":138,\"restricts\":[],\"rpId\":-1},\"id\":921}],\"restricts\":[{\"goalId\":918,\"restrictedGoalIds\":[919,920,921],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":918,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}]},{\"goalId\":919,\"restrictedGoalIds\":[919],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":919,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":919,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}]},{\"goalId\":922,\"restrictedGoalIds\":[923,924],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].goal.restricts[0]\"}]},{\"goalId\":923,\"restrictedGoalIds\":[923],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[0].goal.restricts[0]\"}]},{\"goalId\":924,\"restrictedGoalIds\":[924],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[0]\"},{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[1]\"}]}],\"success\":[{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":919,\"hasMatched\":true,\"parentId\":918,\"requireId\":138,\"restricts\":[{\"$ref\":\"$.restricts[1].restricts[0]\"},{\"$ref\":\"$.restricts[1].restricts[1]\"}],\"rpId\":-1},\"id\":919}],\"goal\":{\"content\":\"婚礼\",\"goalId\":918,\"hasMatched\":true,\"parentId\":-1,\"requireId\":138,\"restricts\":[{\"$ref\":\"$.restricts[0].restricts[0]\"}],\"rpId\":-1},\"id\":918}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":785,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[{\"goalId\":785,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":785,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":785},{\"children\":[],\"goal\":{\"content\":\"交通\",\"goalId\":786,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":786},{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":789,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":789,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":789},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":790,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":790,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":790,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":790}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":788,\"hasMatched\":false,\"parentId\":787,\"requireId\":-1,\"restricts\":[{\"goalId\":788,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":8},\"id\":788}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":787,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":787}],\"goal\":{\"content\":\"婚礼\",\"goalId\":784,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":784,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":784}],\"goalNum\":7,\"info\":{\"description\":\"婚礼\",\"domain\":\"健康养老\",\"frequency\":0,\"name\":\"婚礼\",\"rpId\":8,\"timestamp\":1577018148000}}}]}');
INSERT INTO `user_require` VALUES ('1', 139, '2019-12-24 05:24:14', 1, NULL, '{\"extra\":[{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":930,\"hasMatched\":false,\"parentId\":929,\"requireId\":139,\"restricts\":[{\"goalId\":930,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":930},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":931,\"hasMatched\":false,\"parentId\":929,\"requireId\":139,\"restricts\":[{\"goalId\":931,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":931,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":931}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":929,\"hasMatched\":false,\"parentId\":928,\"requireId\":139,\"restricts\":[{\"goalId\":929,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":-1},\"id\":929}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":928,\"hasMatched\":false,\"parentId\":925,\"requireId\":139,\"restricts\":[],\"rpId\":-1},\"id\":928}],\"restricts\":[{\"goalId\":925,\"restrictedGoalIds\":[926,927,928],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":925,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}]},{\"goalId\":926,\"restrictedGoalIds\":[926],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":926,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":926,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}]},{\"goalId\":929,\"restrictedGoalIds\":[930,931],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].goal.restricts[0]\"}]},{\"goalId\":930,\"restrictedGoalIds\":[930],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[0].goal.restricts[0]\"}]},{\"goalId\":931,\"restrictedGoalIds\":[931],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[0]\"},{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[1]\"}]}],\"success\":[{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":926,\"hasMatched\":true,\"parentId\":925,\"requireId\":139,\"restricts\":[{\"$ref\":\"$.restricts[1].restricts[0]\"},{\"$ref\":\"$.restricts[1].restricts[1]\"}],\"rpId\":-1},\"id\":926}],\"goal\":{\"content\":\"婚礼\",\"goalId\":925,\"hasMatched\":true,\"parentId\":-1,\"requireId\":139,\"restricts\":[{\"$ref\":\"$.restricts[0].restricts[0]\"}],\"rpId\":-1},\"id\":925}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":785,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[{\"goalId\":785,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":785,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":785},{\"children\":[],\"goal\":{\"content\":\"交通\",\"goalId\":786,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":786},{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":789,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":789,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":789},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":790,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":790,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":790,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":790}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":788,\"hasMatched\":false,\"parentId\":787,\"requireId\":-1,\"restricts\":[{\"goalId\":788,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":8},\"id\":788}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":787,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":787}],\"goal\":{\"content\":\"婚礼\",\"goalId\":784,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":784,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":784}],\"goalNum\":7,\"info\":{\"description\":\"婚礼\",\"domain\":\"健康养老\",\"frequency\":0,\"name\":\"婚礼\",\"rpId\":8,\"timestamp\":1577018148000}}}]}');
INSERT INTO `user_require` VALUES ('test_require1', 140, '2019-12-24 07:54:02', 1, NULL, '{\"contexts\":{},\"extra\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":1076,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1075,\"requireId\":140,\"restricts\":[],\"rpId\":-1},\"id\":0},{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":1077,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1076,\"requireId\":140,\"restricts\":[{\"goalId\":1077,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":0},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":1078,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1076,\"requireId\":140,\"restricts\":[{\"goalId\":1078,\"key\":\"婚车数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":1078,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":0}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":1075,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1072,\"requireId\":140,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"restricts\":[{\"goalId\":1072,\"restrictedGoalIds\":[1072,1073,1074,1075,1076,1077,1078],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":1072,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":1072,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}]},{\"goalId\":1073,\"restrictedGoalIds\":[1073],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":1073,\"key\":\"婚桌数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":1073,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}]},{\"goalId\":1077,\"restrictedGoalIds\":[1077],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[1].goal.restricts[0]\"}]},{\"goalId\":1078,\"restrictedGoalIds\":[1078],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[2].goal.restricts[0]\"},{\"$ref\":\"$.extra[0].children[2].goal.restricts[1]\"}]}],\"success\":[{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":1073,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1072,\"requireId\":140,\"restricts\":[{\"goalId\":1073,\"key\":\"婚桌数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":1073,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":0},{\"children\":[],\"goal\":{\"content\":\"交通\",\"goalId\":1074,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1072,\"requireId\":140,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"goal\":{\"content\":\"婚礼\",\"goalId\":1072,\"hasMatched\":true,\"optTargets\":[],\"parentId\":-1,\"requireId\":140,\"restricts\":[{\"goalId\":1072,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":1072,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":1080,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1079,\"requireId\":-1,\"restricts\":[{\"goalId\":1080,\"key\":\"婚桌数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":1080,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}],\"rpId\":21},\"id\":1080},{\"children\":[],\"goal\":{\"content\":\"交通\",\"goalId\":1081,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1079,\"requireId\":-1,\"restricts\":[],\"rpId\":21},\"id\":1081}],\"goal\":{\"content\":\"婚礼\",\"goalId\":1079,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":1079,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":1079,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}],\"rpId\":21},\"id\":1079}],\"goalNum\":3,\"info\":{\"description\":\"婚礼\",\"domain\":\"婚礼\",\"frequency\":0,\"fresh\":1577604227000,\"name\":\"婚礼2\",\"rpId\":21,\"support\":0,\"timestamp\":1577604227000}}}],\"targetTree\":{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":1073,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1072,\"requireId\":140,\"restricts\":[{\"goalId\":1073,\"key\":\"婚桌数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":1073,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":1073},{\"children\":[],\"goal\":{\"content\":\"交通\",\"goalId\":1074,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1072,\"requireId\":140,\"restricts\":[],\"rpId\":-1},\"id\":1074},{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":1077,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1076,\"requireId\":140,\"restricts\":[{\"goalId\":1077,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":1077},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":1078,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1076,\"requireId\":140,\"restricts\":[{\"goalId\":1078,\"key\":\"婚车数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":1078,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":1078}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":1076,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1075,\"requireId\":140,\"restricts\":[],\"rpId\":-1},\"id\":1076}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":1075,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1072,\"requireId\":140,\"restricts\":[],\"rpId\":-1},\"id\":1075}],\"goal\":{\"content\":\"婚礼\",\"goalId\":1072,\"hasMatched\":false,\"optTargets\":[],\"parentId\":-1,\"requireId\":140,\"restricts\":[{\"goalId\":1072,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":1072,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":1072}}');
INSERT INTO `user_require` VALUES ('Hehe', 141, '2019-12-24 07:54:34', 1, NULL, '{\"contexts\":{},\"extra\":[{\"children\":[],\"goal\":{\"content\":\"Hehe\",\"goalId\":1132,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1125,\"requireId\":141,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"restricts\":[{\"goalId\":1126,\"restrictedGoalIds\":[1126],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":1126,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":1126,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}]},{\"goalId\":1129,\"restrictedGoalIds\":[1129,1130,1131],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":1129,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}]},{\"goalId\":1130,\"restrictedGoalIds\":[1130],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":1130,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}]},{\"goalId\":1131,\"restrictedGoalIds\":[1131],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":1131,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":1131,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}]}],\"success\":[{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"交通\",\"goalId\":1127,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1125,\"requireId\":141,\"restricts\":[],\"rpId\":-1},\"id\":0},{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":1130,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1129,\"requireId\":141,\"restricts\":[{\"goalId\":1130,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":0},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":1131,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1129,\"requireId\":141,\"restricts\":[{\"goalId\":1131,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":1131,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":0}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":1129,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1128,\"requireId\":141,\"restricts\":[{\"goalId\":1129,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":-1},\"id\":0}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":1128,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1125,\"requireId\":141,\"restricts\":[],\"rpId\":-1},\"id\":0},{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":1126,\"hasMatched\":true,\"optTargets\":[],\"parentId\":1125,\"requireId\":141,\"restricts\":[{\"goalId\":1126,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":1126,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":0}],\"goal\":{\"content\":\"婚礼\",\"goalId\":1125,\"hasMatched\":true,\"optTargets\":[],\"parentId\":-1,\"requireId\":141,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"交通\",\"goalId\":1041,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1040,\"requireId\":-1,\"restricts\":[],\"rpId\":25},\"id\":1041},{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":1044,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1043,\"requireId\":-1,\"restricts\":[{\"goalId\":1044,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":25},\"id\":1044},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":1045,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1043,\"requireId\":-1,\"restricts\":[{\"goalId\":1045,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":1045,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":25},\"id\":1045}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":1043,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1042,\"requireId\":-1,\"restricts\":[{\"goalId\":1043,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":25},\"id\":1043}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":1042,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1040,\"requireId\":-1,\"restricts\":[],\"rpId\":25},\"id\":1042},{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":1046,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1040,\"requireId\":-1,\"restricts\":[{\"goalId\":1046,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":1046,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}],\"rpId\":25},\"id\":1046}],\"goal\":{\"content\":\"婚礼\",\"goalId\":1040,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":1040,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}],\"rpId\":25},\"id\":1040}],\"goalNum\":7,\"info\":{\"description\":\"婚礼 新生成\",\"domain\":\"new\",\"frequency\":27,\"fresh\":1577091285000,\"name\":\"婚礼\",\"rpId\":25,\"support\":27,\"timestamp\":1577669942000}}}],\"targetTree\":{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":1126,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1125,\"requireId\":141,\"restricts\":[{\"goalId\":1126,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":1126,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":1126},{\"children\":[],\"goal\":{\"content\":\"交通\",\"goalId\":1127,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1125,\"requireId\":141,\"restricts\":[],\"rpId\":-1},\"id\":1127},{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":1130,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1129,\"requireId\":141,\"restricts\":[{\"goalId\":1130,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":1130},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":1131,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1129,\"requireId\":141,\"restricts\":[{\"goalId\":1131,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":1131,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":1131}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":1129,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1128,\"requireId\":141,\"restricts\":[{\"goalId\":1129,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":-1},\"id\":1129}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":1128,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1125,\"requireId\":141,\"restricts\":[],\"rpId\":-1},\"id\":1128},{\"children\":[],\"goal\":{\"content\":\"Hehe\",\"goalId\":1132,\"hasMatched\":false,\"optTargets\":[],\"parentId\":1125,\"requireId\":141,\"restricts\":[],\"rpId\":-1},\"id\":1132}],\"goal\":{\"content\":\"婚礼\",\"goalId\":1125,\"hasMatched\":false,\"optTargets\":[],\"parentId\":-1,\"requireId\":141,\"restricts\":[],\"rpId\":-1},\"id\":1125}}');
INSERT INTO `user_require` VALUES ('1', 142, '2019-12-25 07:18:33', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('1', 143, '2019-12-25 07:29:44', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('1', 144, '2019-12-25 11:55:12', 1, NULL, '{\"extra\":[{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":965,\"hasMatched\":false,\"parentId\":964,\"requireId\":144,\"restricts\":[{\"goalId\":965,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":965},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":966,\"hasMatched\":false,\"parentId\":964,\"requireId\":144,\"restricts\":[{\"goalId\":966,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":966,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":-1},\"id\":966}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":964,\"hasMatched\":false,\"parentId\":963,\"requireId\":144,\"restricts\":[{\"goalId\":964,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":-1},\"id\":964}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":963,\"hasMatched\":false,\"parentId\":960,\"requireId\":144,\"restricts\":[],\"rpId\":-1},\"id\":963}],\"restricts\":[{\"goalId\":960,\"restrictedGoalIds\":[961,962,963],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":960,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}]},{\"goalId\":961,\"restrictedGoalIds\":[961],\"restrictedRpIds\":[],\"restricts\":[{\"goalId\":961,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":961,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}]},{\"goalId\":964,\"restrictedGoalIds\":[965,966],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].goal.restricts[0]\"}]},{\"goalId\":965,\"restrictedGoalIds\":[965],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[0].goal.restricts[0]\"}]},{\"goalId\":966,\"restrictedGoalIds\":[966],\"restrictedRpIds\":[],\"restricts\":[{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[0]\"},{\"$ref\":\"$.extra[0].children[0].children[1].goal.restricts[1]\"}]}],\"success\":[{\"goals\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":961,\"hasMatched\":true,\"parentId\":960,\"requireId\":144,\"restricts\":[{\"$ref\":\"$.restricts[1].restricts[0]\"},{\"$ref\":\"$.restricts[1].restricts[1]\"}],\"rpId\":-1},\"id\":961}],\"goal\":{\"content\":\"婚礼\",\"goalId\":960,\"hasMatched\":true,\"parentId\":-1,\"requireId\":144,\"restricts\":[{\"$ref\":\"$.restricts[0].restricts[0]\"}],\"rpId\":-1},\"id\":960}],\"rps\":{\"data\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"饮食\",\"goalId\":785,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[{\"goalId\":785,\"key\":\"数量\",\"maxValue\":20.0,\"minValue\":15.0,\"unit\":\"桌\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":785,\"key\":\"菜系\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"川菜\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":785},{\"children\":[],\"goal\":{\"content\":\"交通\",\"goalId\":786,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":786},{\"children\":[{\"children\":[{\"children\":[],\"goal\":{\"content\":\"主持人\",\"goalId\":789,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":789,\"key\":\"性别\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"女\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":789},{\"children\":[],\"goal\":{\"content\":\"婚车\",\"goalId\":790,\"hasMatched\":false,\"parentId\":788,\"requireId\":-1,\"restricts\":[{\"goalId\":790,\"key\":\"数量\",\"maxValue\":8.0,\"minValue\":6.0,\"unit\":\"辆\",\"value\":\"\",\"valueType\":\"region\"},{\"goalId\":790,\"key\":\"车型\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"豪车就行\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":790}],\"goal\":{\"content\":\"婚庆公司\",\"goalId\":788,\"hasMatched\":false,\"parentId\":787,\"requireId\":-1,\"restricts\":[{\"goalId\":788,\"key\":\"花费\",\"maxValue\":8000.0,\"minValue\":5000.0,\"unit\":\"元\",\"value\":\"\",\"valueType\":\"region\"}],\"rpId\":8},\"id\":788}],\"goal\":{\"content\":\"婚礼流程\",\"goalId\":787,\"hasMatched\":false,\"parentId\":784,\"requireId\":-1,\"restricts\":[],\"rpId\":8},\"id\":787}],\"goal\":{\"content\":\"婚礼\",\"goalId\":784,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":784,\"key\":\"风格\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"西式\",\"valueType\":\"enum\"}],\"rpId\":8},\"id\":784}],\"goalNum\":7,\"info\":{\"description\":\"婚礼\",\"domain\":\"健康养老\",\"frequency\":0,\"name\":\"婚礼\",\"rpId\":8,\"timestamp\":1577018148000}}}]}');
INSERT INTO `user_require` VALUES ('1', 145, '2019-12-29 15:37:49', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('Hehe', 149, '2020-01-11 08:28:37', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('Hehe', 150, '2020-01-11 08:29:25', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('Hehe', 151, '2020-02-15 16:27:53', 1, NULL, '{\"contexts\":{\"温度\":\"\",\"天气\":\"\",\"职业\":\"\",\"一天的时间段\":\"\",\"节假日\":\"\",\"环境\":\"\",\"学历\":\"\",\"年龄\":\"\",\"性别\":\"\"},\"extra\":[{\"children\":[],\"goal\":{\"content\":\"goal\",\"goalId\":1139,\"hasMatched\":false,\"optTargets\":[],\"parentId\":-1,\"requireId\":151,\"restricts\":[],\"rpId\":-1},\"id\":0}],\"restricts\":[],\"success\":[],\"targetTree\":{\"children\":[],\"goal\":{\"$ref\":\"$.extra[0].goal\"},\"id\":1139}}');
INSERT INTO `user_require` VALUES ('Hehe', 152, '2020-02-20 04:36:35', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('Hehe', 153, '2020-02-20 04:50:36', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('Hehe', 154, '2020-02-20 04:53:06', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('Hehe', 155, '2020-02-20 04:54:39', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('Hehe', 156, '2020-02-20 04:55:34', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('Hehe', 157, '2020-02-20 04:56:46', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('Hehe', 158, '2020-02-20 12:59:28', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('Hehe', 159, '2020-02-20 13:00:06', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('Hehe', 160, '2020-02-20 14:16:40', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('Hehe', 161, '2020-02-25 13:36:40', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('Hehe', 162, '2020-02-25 13:44:57', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('Hehe', 163, '2020-02-25 13:51:02', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('Hehe', 164, '2020-02-25 13:52:29', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('Hehe', 165, '2020-02-25 14:01:38', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('Hehe', 166, '2020-02-25 14:15:13', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('Hehe', 167, '2020-02-25 14:15:37', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('test_require1', 183, '2020-02-28 12:15:45', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('Hehe', 184, '2020-02-28 12:40:25', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('test_require1', 185, '2020-02-28 14:23:42', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('test_require1', 186, '2020-02-28 20:42:35', 0, NULL, NULL);

-- ----------------------------
-- View structure for require
-- ----------------------------
DROP VIEW IF EXISTS `require`;
CREATE ALGORITHM = UNDEFINED DEFINER = `root`@`%` SQL SECURITY DEFINER VIEW `require` AS select `goal`.`goal_id` AS `require_id` from `goal` where (`goal`.`parent_id` = 0);

SET FOREIGN_KEY_CHECKS = 1;
