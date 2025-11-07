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

 Date: 21/02/2020 20:09:13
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
) ENGINE = InnoDB AUTO_INCREMENT = 2844 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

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
INSERT INTO `goal` VALUES (17, 'HEHE', -1, 7, -1);
INSERT INTO `goal` VALUES (18, 'HEIHEI', -1, 8, -1);
INSERT INTO `goal` VALUES (20, 'HEIHEIHEIHEI', -1, 9, -1);
INSERT INTO `goal` VALUES (24, 'HEHEHE', -1, -1, 7);
INSERT INTO `goal` VALUES (2629, 'zOAoMrn6', -1, 749, -1);
INSERT INTO `goal` VALUES (2630, 'KB2kQdwt', 2629, 749, -1);
INSERT INTO `goal` VALUES (2631, 'iVvLnrwN', 2630, 749, -1);
INSERT INTO `goal` VALUES (2632, 'hG6IE7CN', 2631, 749, -1);
INSERT INTO `goal` VALUES (2633, 'AGFyDNza', 2632, 749, -1);
INSERT INTO `goal` VALUES (2634, '0a0', -1, 750, -1);
INSERT INTO `goal` VALUES (2635, '0b0', 2634, 750, -1);
INSERT INTO `goal` VALUES (2636, '0c0', 2635, 750, -1);
INSERT INTO `goal` VALUES (2637, '0c1', 2635, 750, -1);
INSERT INTO `goal` VALUES (2638, '0b1', 2634, 750, -1);
INSERT INTO `goal` VALUES (2639, '0c0', 2638, 750, -1);
INSERT INTO `goal` VALUES (2640, '0a0', -1, 751, -1);
INSERT INTO `goal` VALUES (2641, '0b0', 2640, 751, -1);
INSERT INTO `goal` VALUES (2642, '0c0', 2641, 751, -1);
INSERT INTO `goal` VALUES (2643, '0c1', 2641, 751, -1);
INSERT INTO `goal` VALUES (2644, '0b1', 2640, 751, -1);
INSERT INTO `goal` VALUES (2645, '0c0', 2644, 751, -1);
INSERT INTO `goal` VALUES (2646, 'LpmBY2Oc', -1, 752, -1);
INSERT INTO `goal` VALUES (2647, 'SMzKAWmH', 2646, 752, -1);
INSERT INTO `goal` VALUES (2648, '7kdUC8sy', 2647, 752, -1);
INSERT INTO `goal` VALUES (2649, 'acYxR9qi', 2648, 752, -1);
INSERT INTO `goal` VALUES (2650, 'zmj9Zits', 2649, 752, -1);
INSERT INTO `goal` VALUES (2651, 'F6kr4RIv', 2648, 752, -1);
INSERT INTO `goal` VALUES (2652, 'AXuDmJxC', 2651, 752, -1);
INSERT INTO `goal` VALUES (2653, 'cesIo0yQ', 2651, 752, -1);
INSERT INTO `goal` VALUES (2654, 'EcyJ2L74', 2647, 752, -1);
INSERT INTO `goal` VALUES (2655, 'INqr6Rfs', 2654, 752, -1);
INSERT INTO `goal` VALUES (2656, 'H3XeCYQc', 2655, 752, -1);
INSERT INTO `goal` VALUES (2657, 'U0RtuOd5', 2655, 752, -1);
INSERT INTO `goal` VALUES (2658, 'QiCWeBKu', 2654, 752, -1);
INSERT INTO `goal` VALUES (2659, 'SaVsH3b2', 2658, 752, -1);
INSERT INTO `goal` VALUES (2660, 's8rUgbC6', 2658, 752, -1);
INSERT INTO `goal` VALUES (2661, '6KLCw18p', 2646, 752, -1);
INSERT INTO `goal` VALUES (2662, 'xdUBVJo0', 2661, 752, -1);
INSERT INTO `goal` VALUES (2663, 'kb8sq6zx', 2662, 752, -1);
INSERT INTO `goal` VALUES (2664, '9c6ZAIHW', 2663, 752, -1);
INSERT INTO `goal` VALUES (2665, 'r5F82JYz', 2661, 752, -1);
INSERT INTO `goal` VALUES (2666, 'JQmr8IcP', 2665, 752, -1);
INSERT INTO `goal` VALUES (2667, 'QBUbvEdm', 2666, 752, -1);
INSERT INTO `goal` VALUES (2668, 'rUVEYphm', 2666, 752, -1);
INSERT INTO `goal` VALUES (2669, 'jE0Bb5XG', 2665, 752, -1);
INSERT INTO `goal` VALUES (2670, 'GcLpfQBK', 2669, 752, -1);
INSERT INTO `goal` VALUES (2671, 'zITxMue7', 2669, 752, -1);
INSERT INTO `goal` VALUES (2672, 'pN4O3bBw', -1, 753, -1);
INSERT INTO `goal` VALUES (2673, 'ioWUdj2q', 2672, 753, -1);
INSERT INTO `goal` VALUES (2674, 'u49selPE', 2673, 753, -1);
INSERT INTO `goal` VALUES (2675, 'p67DwGhe', 2674, 753, -1);
INSERT INTO `goal` VALUES (2676, '0MIsgLtk', 2675, 753, -1);
INSERT INTO `goal` VALUES (2677, 'VslSypDH', 2674, 753, -1);
INSERT INTO `goal` VALUES (2678, 'keLuIco2', 2677, 753, -1);
INSERT INTO `goal` VALUES (2679, 'eJ38bOI1', 2672, 753, -1);
INSERT INTO `goal` VALUES (2680, 'uKT6YxL3', 2679, 753, -1);
INSERT INTO `goal` VALUES (2681, 'fThXibCZ', 2680, 753, -1);
INSERT INTO `goal` VALUES (2682, 'aNGICjHB', 2681, 753, -1);
INSERT INTO `goal` VALUES (2683, 'FW6fNdaJ', 2681, 753, -1);
INSERT INTO `goal` VALUES (2684, 'o6WGufzB', 2680, 753, -1);
INSERT INTO `goal` VALUES (2685, '5QLEB2rK', 2684, 753, -1);
INSERT INTO `goal` VALUES (2686, '7H3QAd0x', 2684, 753, -1);
INSERT INTO `goal` VALUES (2687, '1a0', -1, 754, -1);
INSERT INTO `goal` VALUES (2688, '1b0', 2687, 754, -1);
INSERT INTO `goal` VALUES (2689, '1c0', 2688, 754, -1);
INSERT INTO `goal` VALUES (2690, '1b1', 2687, 754, -1);
INSERT INTO `goal` VALUES (2691, '1c0', 2690, 754, -1);
INSERT INTO `goal` VALUES (2692, '1c1', 2690, 754, -1);
INSERT INTO `goal` VALUES (2693, '1a0', -1, 755, -1);
INSERT INTO `goal` VALUES (2694, '1b0', 2693, 755, -1);
INSERT INTO `goal` VALUES (2695, '1c0', 2694, 755, -1);
INSERT INTO `goal` VALUES (2696, '1b1', 2693, 755, -1);
INSERT INTO `goal` VALUES (2697, '1c0', 2696, 755, -1);
INSERT INTO `goal` VALUES (2698, '1c1', 2696, 755, -1);
INSERT INTO `goal` VALUES (2699, '1a0', -1, 756, -1);
INSERT INTO `goal` VALUES (2700, '1b0', 2699, 756, -1);
INSERT INTO `goal` VALUES (2701, '1c0', 2700, 756, -1);
INSERT INTO `goal` VALUES (2702, '1b1', 2699, 756, -1);
INSERT INTO `goal` VALUES (2703, '1c0', 2702, 756, -1);
INSERT INTO `goal` VALUES (2704, '1c1', 2702, 756, -1);
INSERT INTO `goal` VALUES (2705, '6kwJAi49', -1, 757, -1);
INSERT INTO `goal` VALUES (2706, 'acsVPMmA', 2705, 757, -1);
INSERT INTO `goal` VALUES (2707, 'LxSp1gvV', 2706, 757, -1);
INSERT INTO `goal` VALUES (2708, 'agmTjeZS', 2707, 757, -1);
INSERT INTO `goal` VALUES (2709, '1XrgMYb2', 2708, 757, -1);
INSERT INTO `goal` VALUES (2710, 'xt053jYJ', 2708, 757, -1);
INSERT INTO `goal` VALUES (2711, 'U6deJI3u', 2707, 757, -1);
INSERT INTO `goal` VALUES (2712, 'y4n07lqN', 2711, 757, -1);
INSERT INTO `goal` VALUES (2713, 'KPsGBOZc', 2711, 757, -1);
INSERT INTO `goal` VALUES (2714, 'QkdJ2mKW', 2706, 757, -1);
INSERT INTO `goal` VALUES (2715, 'qgKcZwlv', 2714, 757, -1);
INSERT INTO `goal` VALUES (2716, 'MKiQymux', 2715, 757, -1);
INSERT INTO `goal` VALUES (2717, 'CX1rzKxB', 2715, 757, -1);
INSERT INTO `goal` VALUES (2718, 'NQzbrxZF', 2714, 757, -1);
INSERT INTO `goal` VALUES (2719, 'xNysLdnC', 2718, 757, -1);
INSERT INTO `goal` VALUES (2720, 'UgLZt23y', 2718, 757, -1);
INSERT INTO `goal` VALUES (2721, '2a0', -1, 758, -1);
INSERT INTO `goal` VALUES (2722, '2b0', 2721, 758, -1);
INSERT INTO `goal` VALUES (2723, '2c0', 2722, 758, -1);
INSERT INTO `goal` VALUES (2724, '2c1', 2722, 758, -1);
INSERT INTO `goal` VALUES (2725, '2b1', 2721, 758, -1);
INSERT INTO `goal` VALUES (2726, '2c0', 2725, 758, -1);
INSERT INTO `goal` VALUES (2727, '2a0', -1, 759, -1);
INSERT INTO `goal` VALUES (2728, '2b0', 2727, 759, -1);
INSERT INTO `goal` VALUES (2729, '2c0', 2728, 759, -1);
INSERT INTO `goal` VALUES (2730, '2c1', 2728, 759, -1);
INSERT INTO `goal` VALUES (2731, '2b1', 2727, 759, -1);
INSERT INTO `goal` VALUES (2732, '2c0', 2731, 759, -1);
INSERT INTO `goal` VALUES (2733, '2a0', -1, 760, -1);
INSERT INTO `goal` VALUES (2734, '2b0', 2733, 760, -1);
INSERT INTO `goal` VALUES (2735, '2c0', 2734, 760, -1);
INSERT INTO `goal` VALUES (2736, '2c1', 2734, 760, -1);
INSERT INTO `goal` VALUES (2737, '2b1', 2733, 760, -1);
INSERT INTO `goal` VALUES (2738, '2c0', 2737, 760, -1);
INSERT INTO `goal` VALUES (2739, 'o7xCcaL2', -1, 761, -1);
INSERT INTO `goal` VALUES (2740, 'Ux6lYAWL', 2739, 761, -1);
INSERT INTO `goal` VALUES (2741, 'UD7GIjHn', 2740, 761, -1);
INSERT INTO `goal` VALUES (2742, 'NYfI7q8k', 2741, 761, -1);
INSERT INTO `goal` VALUES (2743, 'ePwI0Tiu', 2742, 761, -1);
INSERT INTO `goal` VALUES (2744, 'nourKfHx', 2741, 761, -1);
INSERT INTO `goal` VALUES (2745, 'lY7ds0GE', 2744, 761, -1);
INSERT INTO `goal` VALUES (2746, '5U8fYIgk', 2740, 761, -1);
INSERT INTO `goal` VALUES (2747, 'bOsuMt7v', 2746, 761, -1);
INSERT INTO `goal` VALUES (2748, 'XaIKwkt4', 2747, 761, -1);
INSERT INTO `goal` VALUES (2749, 'f3M98DSs', 2747, 761, -1);
INSERT INTO `goal` VALUES (2750, 'WRSr6DAm', 2739, 761, -1);
INSERT INTO `goal` VALUES (2751, 'hwDUQKp5', 2750, 761, -1);
INSERT INTO `goal` VALUES (2752, 'uIneqA7V', 2751, 761, -1);
INSERT INTO `goal` VALUES (2753, '9q3POBw2', 2752, 761, -1);
INSERT INTO `goal` VALUES (2754, 'JH1YB5Zd', 2752, 761, -1);
INSERT INTO `goal` VALUES (2755, 'PC3O52Tj', 2750, 761, -1);
INSERT INTO `goal` VALUES (2756, 'eN3E8qRI', 2755, 761, -1);
INSERT INTO `goal` VALUES (2757, 'nQlK1yCF', 2756, 761, -1);
INSERT INTO `goal` VALUES (2758, '3a0', -1, 762, -1);
INSERT INTO `goal` VALUES (2759, '3b0', 2758, 762, -1);
INSERT INTO `goal` VALUES (2760, '3c0', 2759, 762, -1);
INSERT INTO `goal` VALUES (2761, '3b1', 2758, 762, -1);
INSERT INTO `goal` VALUES (2762, 'pKnIqGoO', -1, 763, -1);
INSERT INTO `goal` VALUES (2763, 'oTL0Sj3r', 2762, 763, -1);
INSERT INTO `goal` VALUES (2764, 'bnXk0Gco', 2763, 763, -1);
INSERT INTO `goal` VALUES (2765, 'fdqAuo58', 2764, 763, -1);
INSERT INTO `goal` VALUES (2766, 'D4q7stp9', 2765, 763, -1);
INSERT INTO `goal` VALUES (2767, 'jwfUXaoM', 2764, 763, -1);
INSERT INTO `goal` VALUES (2768, 'q0jgNmlK', 2767, 763, -1);
INSERT INTO `goal` VALUES (2769, 'iEa9KtSR', 2762, 763, -1);
INSERT INTO `goal` VALUES (2770, '8I9nUPRe', 2769, 763, -1);
INSERT INTO `goal` VALUES (2771, 'uZJapKVf', 2770, 763, -1);
INSERT INTO `goal` VALUES (2772, 'eQSutl10', 2771, 763, -1);
INSERT INTO `goal` VALUES (2773, 'txUhRsJf', 2771, 763, -1);
INSERT INTO `goal` VALUES (2774, '3a0', -1, 764, -1);
INSERT INTO `goal` VALUES (2775, '3b0', 2774, 764, -1);
INSERT INTO `goal` VALUES (2776, '3c0', 2775, 764, -1);
INSERT INTO `goal` VALUES (2777, '3b1', 2774, 764, -1);
INSERT INTO `goal` VALUES (2778, '3a0', -1, 765, -1);
INSERT INTO `goal` VALUES (2779, '3b0', 2778, 765, -1);
INSERT INTO `goal` VALUES (2780, '3c0', 2779, 765, -1);
INSERT INTO `goal` VALUES (2781, '3b1', 2778, 765, -1);
INSERT INTO `goal` VALUES (2782, 'SXCcDYGQ', -1, 766, -1);
INSERT INTO `goal` VALUES (2783, 'ovchN38z', 2782, 766, -1);
INSERT INTO `goal` VALUES (2784, 'lzLX5bqF', 2783, 766, -1);
INSERT INTO `goal` VALUES (2785, 'kbyBYm8g', 2784, 766, -1);
INSERT INTO `goal` VALUES (2786, 'FRKOa4rx', 2785, 766, -1);
INSERT INTO `goal` VALUES (2787, 'oWxPuq1s', 2785, 766, -1);
INSERT INTO `goal` VALUES (2788, 'vBIyh7KT', 2784, 766, -1);
INSERT INTO `goal` VALUES (2789, 'y09OobTj', 2788, 766, -1);
INSERT INTO `goal` VALUES (2790, '3dXajD97', 2788, 766, -1);
INSERT INTO `goal` VALUES (2791, '4a0', -1, 767, -1);
INSERT INTO `goal` VALUES (2792, '4b0', 2791, 767, -1);
INSERT INTO `goal` VALUES (2793, '4c0', 2792, 767, -1);
INSERT INTO `goal` VALUES (2794, '4c1', 2792, 767, -1);
INSERT INTO `goal` VALUES (2795, '4a0', -1, 768, -1);
INSERT INTO `goal` VALUES (2796, '4b0', 2795, 768, -1);
INSERT INTO `goal` VALUES (2797, '4c0', 2796, 768, -1);
INSERT INTO `goal` VALUES (2798, '4c1', 2796, 768, -1);
INSERT INTO `goal` VALUES (2799, '4a0', -1, 769, -1);
INSERT INTO `goal` VALUES (2800, '4b0', 2799, 769, -1);
INSERT INTO `goal` VALUES (2801, '4c0', 2800, 769, -1);
INSERT INTO `goal` VALUES (2802, '4c1', 2800, 769, -1);
INSERT INTO `goal` VALUES (2803, '4a0', -1, 770, -1);
INSERT INTO `goal` VALUES (2804, '4b0', 2803, 770, -1);
INSERT INTO `goal` VALUES (2805, '4c0', 2804, 770, -1);
INSERT INTO `goal` VALUES (2806, '4c1', 2804, 770, -1);
INSERT INTO `goal` VALUES (2807, 'DwkMl5ai', -1, 771, -1);
INSERT INTO `goal` VALUES (2808, 'G30bOF8U', -1, 772, -1);
INSERT INTO `goal` VALUES (2809, 'ldmgnMq9', -1, 773, -1);
INSERT INTO `goal` VALUES (2810, 'L5wtp8do', -1, 774, -1);
INSERT INTO `goal` VALUES (2811, 'UcTESqYI', -1, 775, -1);
INSERT INTO `goal` VALUES (2812, 'rXlHdy7z', -1, 776, -1);
INSERT INTO `goal` VALUES (2813, 'yhQHMEo5', -1, 777, -1);
INSERT INTO `goal` VALUES (2814, 'HEMmg5or', -1, 778, -1);
INSERT INTO `goal` VALUES (2815, 'GJ0t5Ywq', -1, 779, -1);
INSERT INTO `goal` VALUES (2816, 'LOi71UTb', -1, 780, -1);
INSERT INTO `goal` VALUES (2817, '2aNmKsqD', -1, 781, -1);
INSERT INTO `goal` VALUES (2818, 'YlsXuDL0', -1, 782, -1);
INSERT INTO `goal` VALUES (2819, 'QNMxwjRo', -1, 783, -1);
INSERT INTO `goal` VALUES (2820, 'HyFkxab3', -1, 784, -1);
INSERT INTO `goal` VALUES (2821, 'ATxKS5wu', -1, 785, -1);
INSERT INTO `goal` VALUES (2822, 'H8CGZSh3', -1, 786, -1);
INSERT INTO `goal` VALUES (2823, 'J0mTQp9y', -1, 787, -1);
INSERT INTO `goal` VALUES (2824, 'rgYklvXs', -1, 788, -1);
INSERT INTO `goal` VALUES (2825, 'hm71YeDy', -1, 789, -1);
INSERT INTO `goal` VALUES (2826, 'jZWBSnpG', -1, 790, -1);
INSERT INTO `goal` VALUES (2827, 'pB1kSOHr', -1, 791, -1);
INSERT INTO `goal` VALUES (2828, 'vXW1zdST', -1, 792, -1);
INSERT INTO `goal` VALUES (2829, 'fHZLzv7U', -1, 793, -1);
INSERT INTO `goal` VALUES (2830, 'mUQV2B9Z', -1, 794, -1);
INSERT INTO `goal` VALUES (2831, 'FoOBG9Ix', -1, 795, -1);
INSERT INTO `goal` VALUES (2832, 'dAGjpTqw', -1, 796, -1);
INSERT INTO `goal` VALUES (2833, 'ZALczP9Y', -1, 797, -1);
INSERT INTO `goal` VALUES (2834, 'AezvgUBS', -1, 798, -1);
INSERT INTO `goal` VALUES (2835, '婚礼', -1, 799, -1);
INSERT INTO `goal` VALUES (2836, '饮食', 2835, 799, -1);
INSERT INTO `goal` VALUES (2837, '交通', 2835, 799, -1);
INSERT INTO `goal` VALUES (2838, '婚礼流程', 2835, 799, -1);
INSERT INTO `goal` VALUES (2839, '婚庆公司', 2838, 799, -1);
INSERT INTO `goal` VALUES (2840, '主持人', 2839, 799, -1);
INSERT INTO `goal` VALUES (2841, '婚车', 2839, 799, -1);
INSERT INTO `goal` VALUES (2842, 'goal', -1, 800, -1);
INSERT INTO `goal` VALUES (2843, 'goal', -1, 802, -1);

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
INSERT INTO `goal_constraint` VALUES (2629, 'enum-k ZWL', 'enum', 0, 9999, 'none', 'val f15');
INSERT INTO `goal_constraint` VALUES (2629, 's-pxB3', 'service-provider', 0, 9999, 'none', 'FN7Qh');
INSERT INTO `goal_constraint` VALUES (2630, 'enum-k CxJ', 'enum', 0, 9999, 'none', 'val i8F');
INSERT INTO `goal_constraint` VALUES (2630, 'reg-k eEO', 'region', 294, 568, 'u 2vq', 'none');
INSERT INTO `goal_constraint` VALUES (2630, 'reg-k haH', 'region', 215, 254, 'u iSd', 'none');
INSERT INTO `goal_constraint` VALUES (2631, 'enum-k cjw', 'enum', 0, 9999, 'none', 'val Gbk');
INSERT INTO `goal_constraint` VALUES (2631, 'enum-k WhO', 'enum', 0, 9999, 'none', 'val o2s');
INSERT INTO `goal_constraint` VALUES (2632, 'enum-k 7nF', 'enum', 0, 9999, 'none', 'val vuU');
INSERT INTO `goal_constraint` VALUES (2633, 'enum-k aCs', 'enum', 0, 9999, 'none', 'val l1J');
INSERT INTO `goal_constraint` VALUES (2633, 's-peWv', 'service-provider', 0, 9999, 'none', 'fo7IM');
INSERT INTO `goal_constraint` VALUES (2635, 'reg-k qyA', 'region', 312, 318, 'u eZ4', 'none');
INSERT INTO `goal_constraint` VALUES (2635, 's-pJZU', 'service-provider', 0, 9999, 'none', '7o2hK');
INSERT INTO `goal_constraint` VALUES (2635, 's-pSuo', 'service-provider', 0, 9999, 'none', 'n8eHf');
INSERT INTO `goal_constraint` VALUES (2636, 'reg-k dse', 'region', 452, 731, 'u D6P', 'none');
INSERT INTO `goal_constraint` VALUES (2636, 'reg-k mit', 'region', 470, 639, 'u 4iA', 'none');
INSERT INTO `goal_constraint` VALUES (2636, 's-p8RK', 'service-provider', 0, 9999, 'none', '25HAM');
INSERT INTO `goal_constraint` VALUES (2637, 'enum-k kZb', 'enum', 0, 9999, 'none', 'val 5ak');
INSERT INTO `goal_constraint` VALUES (2637, 's-pN6J', 'service-provider', 0, 9999, 'none', 'j0sKY');
INSERT INTO `goal_constraint` VALUES (2638, 's-prEf', 'service-provider', 0, 9999, 'none', 'YF2Mh');
INSERT INTO `goal_constraint` VALUES (2641, 'reg-k qyA', 'region', 312, 318, 'u eZ4', 'none');
INSERT INTO `goal_constraint` VALUES (2641, 's-pJZU', 'service-provider', 0, 9999, 'none', '7o2hK');
INSERT INTO `goal_constraint` VALUES (2641, 's-pSuo', 'service-provider', 0, 9999, 'none', 'n8eHf');
INSERT INTO `goal_constraint` VALUES (2642, 'reg-k dse', 'region', 452, 731, 'u D6P', 'none');
INSERT INTO `goal_constraint` VALUES (2642, 'reg-k mit', 'region', 470, 639, 'u 4iA', 'none');
INSERT INTO `goal_constraint` VALUES (2642, 's-p8RK', 'service-provider', 0, 9999, 'none', '25HAM');
INSERT INTO `goal_constraint` VALUES (2643, 'enum-k kZb', 'enum', 0, 9999, 'none', 'val 5ak');
INSERT INTO `goal_constraint` VALUES (2643, 's-pN6J', 'service-provider', 0, 9999, 'none', 'j0sKY');
INSERT INTO `goal_constraint` VALUES (2644, 's-prEf', 'service-provider', 0, 9999, 'none', 'YF2Mh');
INSERT INTO `goal_constraint` VALUES (2646, 'enum-k Ck5', 'enum', 0, 9999, 'none', 'val 5xK');
INSERT INTO `goal_constraint` VALUES (2646, 'enum-k H7z', 'enum', 0, 9999, 'none', 'val znR');
INSERT INTO `goal_constraint` VALUES (2646, 's-pNzO', 'service-provider', 0, 9999, 'none', 'amIux');
INSERT INTO `goal_constraint` VALUES (2647, 'enum-k ACf', 'enum', 0, 9999, 'none', 'val yU4');
INSERT INTO `goal_constraint` VALUES (2647, 's-pCWu', 'service-provider', 0, 9999, 'none', 'w1Pfo');
INSERT INTO `goal_constraint` VALUES (2648, 's-p9iL', 'service-provider', 0, 9999, 'none', '0SL7T');
INSERT INTO `goal_constraint` VALUES (2649, 'enum-k WVm', 'enum', 0, 9999, 'none', 'val 9Uz');
INSERT INTO `goal_constraint` VALUES (2649, 'reg-k sPh', 'region', 459, 604, 'u 5pS', 'none');
INSERT INTO `goal_constraint` VALUES (2650, 'enum-k 6sp', 'enum', 0, 9999, 'none', 'val gBr');
INSERT INTO `goal_constraint` VALUES (2650, 'enum-k mFH', 'enum', 0, 9999, 'none', 'val r9i');
INSERT INTO `goal_constraint` VALUES (2651, 'enum-k mr3', 'enum', 0, 9999, 'none', 'val zFW');
INSERT INTO `goal_constraint` VALUES (2651, 'reg-k kjW', 'region', 176, 194, 'u 1Zo', 'none');
INSERT INTO `goal_constraint` VALUES (2651, 'reg-k skJ', 'region', 378, 835, 'u Lwq', 'none');
INSERT INTO `goal_constraint` VALUES (2652, 'reg-k lYo', 'region', 136, 607, 'u cA7', 'none');
INSERT INTO `goal_constraint` VALUES (2652, 'reg-k vaX', 'region', 220, 653, 'u Qsr', 'none');
INSERT INTO `goal_constraint` VALUES (2653, 's-pHYJ', 'service-provider', 0, 9999, 'none', '0OpeT');
INSERT INTO `goal_constraint` VALUES (2653, 's-puwn', 'service-provider', 0, 9999, 'none', 'zYA7X');
INSERT INTO `goal_constraint` VALUES (2654, 'enum-k qPv', 'enum', 0, 9999, 'none', 'val FuU');
INSERT INTO `goal_constraint` VALUES (2654, 'reg-k ad6', 'region', 180, 674, 'u 2BP', 'none');
INSERT INTO `goal_constraint` VALUES (2655, 'enum-k qgM', 'enum', 0, 9999, 'none', 'val liz');
INSERT INTO `goal_constraint` VALUES (2655, 'reg-k kCv', 'region', 116, 326, 'u p1t', 'none');
INSERT INTO `goal_constraint` VALUES (2656, 'reg-k 178', 'region', 142, 487, 'u 9aR', 'none');
INSERT INTO `goal_constraint` VALUES (2656, 's-pMSx', 'service-provider', 0, 9999, 'none', 'EzfZC');
INSERT INTO `goal_constraint` VALUES (2657, 'enum-k hEG', 'enum', 0, 9999, 'none', 'val 4M8');
INSERT INTO `goal_constraint` VALUES (2657, 'enum-k Qp5', 'enum', 0, 9999, 'none', 'val IRQ');
INSERT INTO `goal_constraint` VALUES (2658, 'enum-k ru6', 'enum', 0, 9999, 'none', 'val Pi6');
INSERT INTO `goal_constraint` VALUES (2659, 'reg-k HB8', 'region', 422, 918, 'u HLn', 'none');
INSERT INTO `goal_constraint` VALUES (2660, 'enum-k yCw', 'enum', 0, 9999, 'none', 'val Xq8');
INSERT INTO `goal_constraint` VALUES (2661, 'enum-k ajs', 'enum', 0, 9999, 'none', 'val DVy');
INSERT INTO `goal_constraint` VALUES (2661, 'enum-k TsN', 'enum', 0, 9999, 'none', 'val dVT');
INSERT INTO `goal_constraint` VALUES (2662, 's-pDIl', 'service-provider', 0, 9999, 'none', '67Jot');
INSERT INTO `goal_constraint` VALUES (2663, 'enum-k 0Nw', 'enum', 0, 9999, 'none', 'val gtZ');
INSERT INTO `goal_constraint` VALUES (2663, 'reg-k sKg', 'region', 355, 626, 'u xVv', 'none');
INSERT INTO `goal_constraint` VALUES (2664, 'reg-k LiX', 'region', 280, 611, 'u nYb', 'none');
INSERT INTO `goal_constraint` VALUES (2665, 'enum-k MgO', 'enum', 0, 9999, 'none', 'val NWY');
INSERT INTO `goal_constraint` VALUES (2665, 'enum-k UB2', 'enum', 0, 9999, 'none', 'val lJY');
INSERT INTO `goal_constraint` VALUES (2665, 'reg-k AZl', 'region', 311, 452, 'u 61a', 'none');
INSERT INTO `goal_constraint` VALUES (2666, 'reg-k Pgn', 'region', 428, 856, 'u s0Z', 'none');
INSERT INTO `goal_constraint` VALUES (2667, 'enum-k 3rM', 'enum', 0, 9999, 'none', 'val z70');
INSERT INTO `goal_constraint` VALUES (2667, 'reg-k zCI', 'region', 439, 652, 'u O7g', 'none');
INSERT INTO `goal_constraint` VALUES (2668, 'enum-k 5pY', 'enum', 0, 9999, 'none', 'val i8S');
INSERT INTO `goal_constraint` VALUES (2668, 'enum-k y39', 'enum', 0, 9999, 'none', 'val 5Ke');
INSERT INTO `goal_constraint` VALUES (2669, 'enum-k dKx', 'enum', 0, 9999, 'none', 'val PXr');
INSERT INTO `goal_constraint` VALUES (2670, 'reg-k BFi', 'region', 477, 660, 'u Oi6', 'none');
INSERT INTO `goal_constraint` VALUES (2671, 'enum-k VHu', 'enum', 0, 9999, 'none', 'val KcZ');
INSERT INTO `goal_constraint` VALUES (2671, 'reg-k CAa', 'region', 386, 394, 'u Zu7', 'none');
INSERT INTO `goal_constraint` VALUES (2672, 'enum-k 3ZT', 'enum', 0, 9999, 'none', 'val vSH');
INSERT INTO `goal_constraint` VALUES (2673, 'enum-k 7Rn', 'enum', 0, 9999, 'none', 'val xbk');
INSERT INTO `goal_constraint` VALUES (2673, 'reg-k KzB', 'region', 115, 368, 'u muw', 'none');
INSERT INTO `goal_constraint` VALUES (2674, 'reg-k KH5', 'region', 351, 506, 'u Om9', 'none');
INSERT INTO `goal_constraint` VALUES (2674, 's-pUe5', 'service-provider', 0, 9999, 'none', '9FbTg');
INSERT INTO `goal_constraint` VALUES (2675, 'enum-k Hag', 'enum', 0, 9999, 'none', 'val 0hJ');
INSERT INTO `goal_constraint` VALUES (2675, 'reg-k GWB', 'region', 360, 533, 'u 0zc', 'none');
INSERT INTO `goal_constraint` VALUES (2676, 'enum-k Ifq', 'enum', 0, 9999, 'none', 'val 2mf');
INSERT INTO `goal_constraint` VALUES (2676, 's-p0Oe', 'service-provider', 0, 9999, 'none', 'pMbSH');
INSERT INTO `goal_constraint` VALUES (2676, 's-pHqy', 'service-provider', 0, 9999, 'none', 'zXTIf');
INSERT INTO `goal_constraint` VALUES (2677, 'enum-k bY9', 'enum', 0, 9999, 'none', 'val dOW');
INSERT INTO `goal_constraint` VALUES (2678, 'enum-k DBb', 'enum', 0, 9999, 'none', 'val wdJ');
INSERT INTO `goal_constraint` VALUES (2678, 's-pfo5', 'service-provider', 0, 9999, 'none', 'bhyGF');
INSERT INTO `goal_constraint` VALUES (2679, 'enum-k caY', 'enum', 0, 9999, 'none', 'val xOE');
INSERT INTO `goal_constraint` VALUES (2679, 'enum-k V9X', 'enum', 0, 9999, 'none', 'val 8rs');
INSERT INTO `goal_constraint` VALUES (2679, 's-pSN9', 'service-provider', 0, 9999, 'none', 'E6W3j');
INSERT INTO `goal_constraint` VALUES (2680, 'enum-k VBR', 'enum', 0, 9999, 'none', 'val 18C');
INSERT INTO `goal_constraint` VALUES (2680, 'reg-k 75H', 'region', 168, 324, 'u QNf', 'none');
INSERT INTO `goal_constraint` VALUES (2680, 's-psVB', 'service-provider', 0, 9999, 'none', 'CNIWc');
INSERT INTO `goal_constraint` VALUES (2681, 's-p3Hs', 'service-provider', 0, 9999, 'none', 'LrbwO');
INSERT INTO `goal_constraint` VALUES (2682, 'enum-k FUa', 'enum', 0, 9999, 'none', 'val mce');
INSERT INTO `goal_constraint` VALUES (2683, 'reg-k F9G', 'region', 288, 319, 'u FIz', 'none');
INSERT INTO `goal_constraint` VALUES (2683, 'reg-k FW5', 'region', 332, 654, 'u jY2', 'none');
INSERT INTO `goal_constraint` VALUES (2684, 'enum-k a9w', 'enum', 0, 9999, 'none', 'val F2W');
INSERT INTO `goal_constraint` VALUES (2684, 's-p0ra', 'service-provider', 0, 9999, 'none', 'umGIM');
INSERT INTO `goal_constraint` VALUES (2684, 's-pdhH', 'service-provider', 0, 9999, 'none', 'm4Srd');
INSERT INTO `goal_constraint` VALUES (2685, 'enum-k Wp4', 'enum', 0, 9999, 'none', 'val GCm');
INSERT INTO `goal_constraint` VALUES (2686, 'enum-k IUA', 'enum', 0, 9999, 'none', 'val GVU');
INSERT INTO `goal_constraint` VALUES (2687, 'reg-k Vpx', 'region', 260, 733, 'u 8Fw', 'none');
INSERT INTO `goal_constraint` VALUES (2687, 'reg-k XE2', 'region', 322, 744, 'u PyH', 'none');
INSERT INTO `goal_constraint` VALUES (2687, 's-pcFw', 'service-provider', 0, 9999, 'none', 'EqpWU');
INSERT INTO `goal_constraint` VALUES (2688, 'reg-k 9Vy', 'region', 397, 768, 'u SkH', 'none');
INSERT INTO `goal_constraint` VALUES (2688, 'reg-k dsw', 'region', 317, 683, 'u cqC', 'none');
INSERT INTO `goal_constraint` VALUES (2689, 'enum-k Te6', 'enum', 0, 9999, 'none', 'val jyq');
INSERT INTO `goal_constraint` VALUES (2689, 'reg-k zS5', 'region', 403, 656, 'u JL1', 'none');
INSERT INTO `goal_constraint` VALUES (2689, 's-paXk', 'service-provider', 0, 9999, 'none', 'W9nhM');
INSERT INTO `goal_constraint` VALUES (2690, 's-pgw9', 'service-provider', 0, 9999, 'none', 'Kc7gf');
INSERT INTO `goal_constraint` VALUES (2691, 'enum-k Osj', 'enum', 0, 9999, 'none', 'val DXq');
INSERT INTO `goal_constraint` VALUES (2692, 'enum-k vOI', 'enum', 0, 9999, 'none', 'val DUb');
INSERT INTO `goal_constraint` VALUES (2693, 'reg-k Vpx', 'region', 260, 733, 'u 8Fw', 'none');
INSERT INTO `goal_constraint` VALUES (2693, 'reg-k XE2', 'region', 322, 744, 'u PyH', 'none');
INSERT INTO `goal_constraint` VALUES (2693, 's-pcFw', 'service-provider', 0, 9999, 'none', 'EqpWU');
INSERT INTO `goal_constraint` VALUES (2694, 'reg-k 9Vy', 'region', 397, 768, 'u SkH', 'none');
INSERT INTO `goal_constraint` VALUES (2694, 'reg-k dsw', 'region', 317, 683, 'u cqC', 'none');
INSERT INTO `goal_constraint` VALUES (2695, 'enum-k Te6', 'enum', 0, 9999, 'none', 'val jyq');
INSERT INTO `goal_constraint` VALUES (2695, 'reg-k zS5', 'region', 403, 656, 'u JL1', 'none');
INSERT INTO `goal_constraint` VALUES (2695, 's-paXk', 'service-provider', 0, 9999, 'none', 'W9nhM');
INSERT INTO `goal_constraint` VALUES (2696, 's-pgw9', 'service-provider', 0, 9999, 'none', 'Kc7gf');
INSERT INTO `goal_constraint` VALUES (2697, 'enum-k Osj', 'enum', 0, 9999, 'none', 'val DXq');
INSERT INTO `goal_constraint` VALUES (2698, 'enum-k vOI', 'enum', 0, 9999, 'none', 'val DUb');
INSERT INTO `goal_constraint` VALUES (2699, 'reg-k Vpx', 'region', 260, 733, 'u 8Fw', 'none');
INSERT INTO `goal_constraint` VALUES (2699, 'reg-k XE2', 'region', 322, 744, 'u PyH', 'none');
INSERT INTO `goal_constraint` VALUES (2699, 's-pcFw', 'service-provider', 0, 9999, 'none', 'EqpWU');
INSERT INTO `goal_constraint` VALUES (2700, 'reg-k 9Vy', 'region', 397, 768, 'u SkH', 'none');
INSERT INTO `goal_constraint` VALUES (2700, 'reg-k dsw', 'region', 317, 683, 'u cqC', 'none');
INSERT INTO `goal_constraint` VALUES (2701, 'enum-k Te6', 'enum', 0, 9999, 'none', 'val jyq');
INSERT INTO `goal_constraint` VALUES (2701, 'reg-k zS5', 'region', 403, 656, 'u JL1', 'none');
INSERT INTO `goal_constraint` VALUES (2701, 's-paXk', 'service-provider', 0, 9999, 'none', 'W9nhM');
INSERT INTO `goal_constraint` VALUES (2702, 's-pgw9', 'service-provider', 0, 9999, 'none', 'Kc7gf');
INSERT INTO `goal_constraint` VALUES (2703, 'enum-k Osj', 'enum', 0, 9999, 'none', 'val DXq');
INSERT INTO `goal_constraint` VALUES (2704, 'enum-k vOI', 'enum', 0, 9999, 'none', 'val DUb');
INSERT INTO `goal_constraint` VALUES (2705, 'enum-k NCn', 'enum', 0, 9999, 'none', 'val rD5');
INSERT INTO `goal_constraint` VALUES (2706, 'enum-k Xe3', 'enum', 0, 9999, 'none', 'val ajB');
INSERT INTO `goal_constraint` VALUES (2706, 'reg-k J9t', 'region', 445, 490, 'u Q0H', 'none');
INSERT INTO `goal_constraint` VALUES (2706, 's-pxtF', 'service-provider', 0, 9999, 'none', 'l6fyM');
INSERT INTO `goal_constraint` VALUES (2707, 'reg-k 27p', 'region', 177, 190, 'u yCj', 'none');
INSERT INTO `goal_constraint` VALUES (2707, 'reg-k iu3', 'region', 228, 558, 'u Rq6', 'none');
INSERT INTO `goal_constraint` VALUES (2707, 's-pqbG', 'service-provider', 0, 9999, 'none', 'dLlGJ');
INSERT INTO `goal_constraint` VALUES (2708, 's-pjL6', 'service-provider', 0, 9999, 'none', 'X4mT1');
INSERT INTO `goal_constraint` VALUES (2709, 'enum-k v8T', 'enum', 0, 9999, 'none', 'val wt5');
INSERT INTO `goal_constraint` VALUES (2709, 'reg-k ITx', 'region', 241, 683, 'u xMT', 'none');
INSERT INTO `goal_constraint` VALUES (2710, 'enum-k cul', 'enum', 0, 9999, 'none', 'val TWv');
INSERT INTO `goal_constraint` VALUES (2710, 'enum-k GHO', 'enum', 0, 9999, 'none', 'val 90m');
INSERT INTO `goal_constraint` VALUES (2710, 'reg-k L0R', 'region', 478, 889, 'u ylA', 'none');
INSERT INTO `goal_constraint` VALUES (2711, 'reg-k 5Fz', 'region', 151, 179, 'u KbF', 'none');
INSERT INTO `goal_constraint` VALUES (2711, 'reg-k qNH', 'region', 435, 912, 'u mtn', 'none');
INSERT INTO `goal_constraint` VALUES (2712, 'enum-k b2A', 'enum', 0, 9999, 'none', 'val hdL');
INSERT INTO `goal_constraint` VALUES (2712, 's-pwc7', 'service-provider', 0, 9999, 'none', 'iTrF0');
INSERT INTO `goal_constraint` VALUES (2713, 'reg-k HOR', 'region', 229, 357, 'u HCX', 'none');
INSERT INTO `goal_constraint` VALUES (2713, 's-pOi9', 'service-provider', 0, 9999, 'none', 'IWqTv');
INSERT INTO `goal_constraint` VALUES (2714, 'enum-k xWN', 'enum', 0, 9999, 'none', 'val 7NK');
INSERT INTO `goal_constraint` VALUES (2714, 'reg-k hYl', 'region', 285, 619, 'u 2Pi', 'none');
INSERT INTO `goal_constraint` VALUES (2714, 's-pcUX', 'service-provider', 0, 9999, 'none', 'B3RGo');
INSERT INTO `goal_constraint` VALUES (2715, 's-pn09', 'service-provider', 0, 9999, 'none', 'FZgIL');
INSERT INTO `goal_constraint` VALUES (2716, 'enum-k gDu', 'enum', 0, 9999, 'none', 'val 9oj');
INSERT INTO `goal_constraint` VALUES (2716, 'reg-k rE2', 'region', 220, 377, 'u qPz', 'none');
INSERT INTO `goal_constraint` VALUES (2716, 's-p1Zi', 'service-provider', 0, 9999, 'none', 'q87c5');
INSERT INTO `goal_constraint` VALUES (2717, 'enum-k J5N', 'enum', 0, 9999, 'none', 'val Hev');
INSERT INTO `goal_constraint` VALUES (2717, 'enum-k q8I', 'enum', 0, 9999, 'none', 'val hFe');
INSERT INTO `goal_constraint` VALUES (2717, 's-ps96', 'service-provider', 0, 9999, 'none', 'SZ3or');
INSERT INTO `goal_constraint` VALUES (2718, 'enum-k HDv', 'enum', 0, 9999, 'none', 'val EGA');
INSERT INTO `goal_constraint` VALUES (2719, 'enum-k 9zZ', 'enum', 0, 9999, 'none', 'val HC3');
INSERT INTO `goal_constraint` VALUES (2719, 's-pcVt', 'service-provider', 0, 9999, 'none', 'v8C9a');
INSERT INTO `goal_constraint` VALUES (2719, 's-prlA', 'service-provider', 0, 9999, 'none', '40Krt');
INSERT INTO `goal_constraint` VALUES (2720, 's-p7IF', 'service-provider', 0, 9999, 'none', 'GQnSl');
INSERT INTO `goal_constraint` VALUES (2722, 'enum-k MYm', 'enum', 0, 9999, 'none', 'val 2fC');
INSERT INTO `goal_constraint` VALUES (2722, 'reg-k 83b', 'region', 134, 394, 'u 7aK', 'none');
INSERT INTO `goal_constraint` VALUES (2723, 'enum-k dwW', 'enum', 0, 9999, 'none', 'val yTe');
INSERT INTO `goal_constraint` VALUES (2723, 'enum-k MsH', 'enum', 0, 9999, 'none', 'val ZE3');
INSERT INTO `goal_constraint` VALUES (2723, 's-poVf', 'service-provider', 0, 9999, 'none', 'zhg4d');
INSERT INTO `goal_constraint` VALUES (2725, 'enum-k KWB', 'enum', 0, 9999, 'none', 'val 9yS');
INSERT INTO `goal_constraint` VALUES (2728, 'enum-k MYm', 'enum', 0, 9999, 'none', 'val 2fC');
INSERT INTO `goal_constraint` VALUES (2728, 'reg-k 83b', 'region', 134, 394, 'u 7aK', 'none');
INSERT INTO `goal_constraint` VALUES (2729, 'enum-k dwW', 'enum', 0, 9999, 'none', 'val yTe');
INSERT INTO `goal_constraint` VALUES (2729, 'enum-k MsH', 'enum', 0, 9999, 'none', 'val ZE3');
INSERT INTO `goal_constraint` VALUES (2729, 's-poVf', 'service-provider', 0, 9999, 'none', 'zhg4d');
INSERT INTO `goal_constraint` VALUES (2731, 'enum-k KWB', 'enum', 0, 9999, 'none', 'val 9yS');
INSERT INTO `goal_constraint` VALUES (2734, 'enum-k MYm', 'enum', 0, 9999, 'none', 'val 2fC');
INSERT INTO `goal_constraint` VALUES (2734, 'reg-k 83b', 'region', 134, 394, 'u 7aK', 'none');
INSERT INTO `goal_constraint` VALUES (2735, 'enum-k dwW', 'enum', 0, 9999, 'none', 'val yTe');
INSERT INTO `goal_constraint` VALUES (2735, 'enum-k MsH', 'enum', 0, 9999, 'none', 'val ZE3');
INSERT INTO `goal_constraint` VALUES (2735, 's-poVf', 'service-provider', 0, 9999, 'none', 'zhg4d');
INSERT INTO `goal_constraint` VALUES (2737, 'enum-k KWB', 'enum', 0, 9999, 'none', 'val 9yS');
INSERT INTO `goal_constraint` VALUES (2739, 'enum-k A2h', 'enum', 0, 9999, 'none', 'val W9b');
INSERT INTO `goal_constraint` VALUES (2740, 'reg-k Wec', 'region', 108, 204, 'u xhG', 'none');
INSERT INTO `goal_constraint` VALUES (2741, 's-p38h', 'service-provider', 0, 9999, 'none', 'mhiHv');
INSERT INTO `goal_constraint` VALUES (2742, 's-pf1A', 'service-provider', 0, 9999, 'none', 'PodsN');
INSERT INTO `goal_constraint` VALUES (2743, 'reg-k 2V7', 'region', 277, 553, 'u oac', 'none');
INSERT INTO `goal_constraint` VALUES (2744, 'enum-k OKt', 'enum', 0, 9999, 'none', 'val 4TJ');
INSERT INTO `goal_constraint` VALUES (2744, 'enum-k x8C', 'enum', 0, 9999, 'none', 'val qiv');
INSERT INTO `goal_constraint` VALUES (2745, 'reg-k zHj', 'region', 405, 597, 'u 8a5', 'none');
INSERT INTO `goal_constraint` VALUES (2745, 'reg-k ZSv', 'region', 196, 568, 'u nNU', 'none');
INSERT INTO `goal_constraint` VALUES (2746, 'enum-k 0rO', 'enum', 0, 9999, 'none', 'val Tuz');
INSERT INTO `goal_constraint` VALUES (2746, 'enum-k KgB', 'enum', 0, 9999, 'none', 'val nha');
INSERT INTO `goal_constraint` VALUES (2746, 's-p7Sf', 'service-provider', 0, 9999, 'none', 'ikOIu');
INSERT INTO `goal_constraint` VALUES (2747, 'enum-k 8Tb', 'enum', 0, 9999, 'none', 'val FgM');
INSERT INTO `goal_constraint` VALUES (2747, 'reg-k G4o', 'region', 287, 313, 'u H4Q', 'none');
INSERT INTO `goal_constraint` VALUES (2747, 'reg-k ibK', 'region', 473, 696, 'u PmB', 'none');
INSERT INTO `goal_constraint` VALUES (2748, 's-pfvD', 'service-provider', 0, 9999, 'none', '13gav');
INSERT INTO `goal_constraint` VALUES (2749, 'enum-k Ejs', 'enum', 0, 9999, 'none', 'val Kg1');
INSERT INTO `goal_constraint` VALUES (2749, 'enum-k lkg', 'enum', 0, 9999, 'none', 'val fR3');
INSERT INTO `goal_constraint` VALUES (2749, 'reg-k hiX', 'region', 239, 285, 'u fWV', 'none');
INSERT INTO `goal_constraint` VALUES (2750, 'enum-k HYL', 'enum', 0, 9999, 'none', 'val xT6');
INSERT INTO `goal_constraint` VALUES (2750, 'enum-k zKf', 'enum', 0, 9999, 'none', 'val OAE');
INSERT INTO `goal_constraint` VALUES (2751, 's-pjDY', 'service-provider', 0, 9999, 'none', 'xrG7f');
INSERT INTO `goal_constraint` VALUES (2751, 's-pq4j', 'service-provider', 0, 9999, 'none', 'PsTGX');
INSERT INTO `goal_constraint` VALUES (2751, 's-psLK', 'service-provider', 0, 9999, 'none', 'PGE6t');
INSERT INTO `goal_constraint` VALUES (2752, 'reg-k FiO', 'region', 155, 609, 'u DyR', 'none');
INSERT INTO `goal_constraint` VALUES (2752, 's-ppbG', 'service-provider', 0, 9999, 'none', 'YQPnm');
INSERT INTO `goal_constraint` VALUES (2753, 'reg-k 6bf', 'region', 305, 340, 'u zoa', 'none');
INSERT INTO `goal_constraint` VALUES (2753, 'reg-k k1a', 'region', 408, 607, 'u 9cx', 'none');
INSERT INTO `goal_constraint` VALUES (2753, 's-pUa7', 'service-provider', 0, 9999, 'none', 'SkvTh');
INSERT INTO `goal_constraint` VALUES (2754, 'reg-k vMk', 'region', 130, 395, 'u s7E', 'none');
INSERT INTO `goal_constraint` VALUES (2754, 's-pbsA', 'service-provider', 0, 9999, 'none', 'DUKcd');
INSERT INTO `goal_constraint` VALUES (2755, 's-pq8b', 'service-provider', 0, 9999, 'none', 'Yw0Tg');
INSERT INTO `goal_constraint` VALUES (2756, 's-p3Jl', 'service-provider', 0, 9999, 'none', 'R9WS0');
INSERT INTO `goal_constraint` VALUES (2756, 's-ph0E', 'service-provider', 0, 9999, 'none', 'Jelr7');
INSERT INTO `goal_constraint` VALUES (2757, 'enum-k ZCd', 'enum', 0, 9999, 'none', 'val dFZ');
INSERT INTO `goal_constraint` VALUES (2757, 'reg-k Txw', 'region', 173, 473, 'u xBG', 'none');
INSERT INTO `goal_constraint` VALUES (2758, 'reg-k yha', 'region', 200, 345, 'u AkE', 'none');
INSERT INTO `goal_constraint` VALUES (2758, 's-pdak', 'service-provider', 0, 9999, 'none', 'o37xz');
INSERT INTO `goal_constraint` VALUES (2759, 'enum-k d8C', 'enum', 0, 9999, 'none', 'val T8i');
INSERT INTO `goal_constraint` VALUES (2760, 'enum-k PGw', 'enum', 0, 9999, 'none', 'val 4wV');
INSERT INTO `goal_constraint` VALUES (2760, 'enum-k WAV', 'enum', 0, 9999, 'none', 'val dos');
INSERT INTO `goal_constraint` VALUES (2760, 's-peVN', 'service-provider', 0, 9999, 'none', 'lU7Ik');
INSERT INTO `goal_constraint` VALUES (2761, 's-pmtj', 'service-provider', 0, 9999, 'none', '2b4AK');
INSERT INTO `goal_constraint` VALUES (2761, 's-pQBG', 'service-provider', 0, 9999, 'none', 'Yu0iF');
INSERT INTO `goal_constraint` VALUES (2762, 'reg-k wHd', 'region', 116, 278, 'u EBR', 'none');
INSERT INTO `goal_constraint` VALUES (2763, 'reg-k dPg', 'region', 383, 755, 'u Lpz', 'none');
INSERT INTO `goal_constraint` VALUES (2763, 's-pcVl', 'service-provider', 0, 9999, 'none', 'RLon0');
INSERT INTO `goal_constraint` VALUES (2764, 'reg-k D3P', 'region', 430, 677, 'u Vez', 'none');
INSERT INTO `goal_constraint` VALUES (2765, 'enum-k GvZ', 'enum', 0, 9999, 'none', 'val l7T');
INSERT INTO `goal_constraint` VALUES (2765, 's-p3Ud', 'service-provider', 0, 9999, 'none', '0OwUK');
INSERT INTO `goal_constraint` VALUES (2765, 's-pVkK', 'service-provider', 0, 9999, 'none', 'DLIic');
INSERT INTO `goal_constraint` VALUES (2766, 'reg-k FWe', 'region', 119, 422, 'u TLv', 'none');
INSERT INTO `goal_constraint` VALUES (2766, 'reg-k vIG', 'region', 389, 865, 'u ctq', 'none');
INSERT INTO `goal_constraint` VALUES (2767, 'enum-k bAx', 'enum', 0, 9999, 'none', 'val 3FQ');
INSERT INTO `goal_constraint` VALUES (2768, 'enum-k 6vc', 'enum', 0, 9999, 'none', 'val Hbj');
INSERT INTO `goal_constraint` VALUES (2768, 'enum-k gUb', 'enum', 0, 9999, 'none', 'val Y7X');
INSERT INTO `goal_constraint` VALUES (2769, 'reg-k Coc', 'region', 397, 490, 'u 5lU', 'none');
INSERT INTO `goal_constraint` VALUES (2770, 's-pmSs', 'service-provider', 0, 9999, 'none', 'rJSku');
INSERT INTO `goal_constraint` VALUES (2771, 'reg-k hVD', 'region', 498, 800, 'u Zhy', 'none');
INSERT INTO `goal_constraint` VALUES (2771, 'reg-k XtL', 'region', 114, 386, 'u Z8X', 'none');
INSERT INTO `goal_constraint` VALUES (2772, 'reg-k Wes', 'region', 133, 603, 'u XoU', 'none');
INSERT INTO `goal_constraint` VALUES (2773, 'enum-k RBA', 'enum', 0, 9999, 'none', 'val Fqd');
INSERT INTO `goal_constraint` VALUES (2773, 's-phvI', 'service-provider', 0, 9999, 'none', 'BRlsa');
INSERT INTO `goal_constraint` VALUES (2773, 's-pJMx', 'service-provider', 0, 9999, 'none', '0jHTg');
INSERT INTO `goal_constraint` VALUES (2774, 'reg-k yha', 'region', 200, 345, 'u AkE', 'none');
INSERT INTO `goal_constraint` VALUES (2774, 's-pdak', 'service-provider', 0, 9999, 'none', 'o37xz');
INSERT INTO `goal_constraint` VALUES (2775, 'enum-k d8C', 'enum', 0, 9999, 'none', 'val T8i');
INSERT INTO `goal_constraint` VALUES (2776, 'enum-k PGw', 'enum', 0, 9999, 'none', 'val 4wV');
INSERT INTO `goal_constraint` VALUES (2776, 'enum-k WAV', 'enum', 0, 9999, 'none', 'val dos');
INSERT INTO `goal_constraint` VALUES (2776, 's-peVN', 'service-provider', 0, 9999, 'none', 'lU7Ik');
INSERT INTO `goal_constraint` VALUES (2777, 's-pmtj', 'service-provider', 0, 9999, 'none', '2b4AK');
INSERT INTO `goal_constraint` VALUES (2777, 's-pQBG', 'service-provider', 0, 9999, 'none', 'Yu0iF');
INSERT INTO `goal_constraint` VALUES (2778, 'reg-k yha', 'region', 200, 345, 'u AkE', 'none');
INSERT INTO `goal_constraint` VALUES (2778, 's-pdak', 'service-provider', 0, 9999, 'none', 'o37xz');
INSERT INTO `goal_constraint` VALUES (2779, 'enum-k d8C', 'enum', 0, 9999, 'none', 'val T8i');
INSERT INTO `goal_constraint` VALUES (2780, 'enum-k PGw', 'enum', 0, 9999, 'none', 'val 4wV');
INSERT INTO `goal_constraint` VALUES (2780, 'enum-k WAV', 'enum', 0, 9999, 'none', 'val dos');
INSERT INTO `goal_constraint` VALUES (2780, 's-peVN', 'service-provider', 0, 9999, 'none', 'lU7Ik');
INSERT INTO `goal_constraint` VALUES (2781, 's-pmtj', 'service-provider', 0, 9999, 'none', '2b4AK');
INSERT INTO `goal_constraint` VALUES (2781, 's-pQBG', 'service-provider', 0, 9999, 'none', 'Yu0iF');
INSERT INTO `goal_constraint` VALUES (2782, 'enum-k vxM', 'enum', 0, 9999, 'none', 'val 41o');
INSERT INTO `goal_constraint` VALUES (2782, 'reg-k GRo', 'region', 337, 684, 'u kWn', 'none');
INSERT INTO `goal_constraint` VALUES (2782, 's-pYAe', 'service-provider', 0, 9999, 'none', 'D8gpL');
INSERT INTO `goal_constraint` VALUES (2783, 'reg-k r5T', 'region', 325, 720, 'u 0iO', 'none');
INSERT INTO `goal_constraint` VALUES (2783, 's-pCKb', 'service-provider', 0, 9999, 'none', 'a4t8G');
INSERT INTO `goal_constraint` VALUES (2784, 'enum-k Bqg', 'enum', 0, 9999, 'none', 'val aO6');
INSERT INTO `goal_constraint` VALUES (2784, 'reg-k SbH', 'region', 144, 428, 'u BHK', 'none');
INSERT INTO `goal_constraint` VALUES (2784, 's-pUwL', 'service-provider', 0, 9999, 'none', 'tauso');
INSERT INTO `goal_constraint` VALUES (2785, 'reg-k QrX', 'region', 135, 597, 'u rYE', 'none');
INSERT INTO `goal_constraint` VALUES (2786, 'reg-k aMz', 'region', 452, 579, 'u g8u', 'none');
INSERT INTO `goal_constraint` VALUES (2786, 's-paud', 'service-provider', 0, 9999, 'none', 'TDhI5');
INSERT INTO `goal_constraint` VALUES (2786, 's-pjIq', 'service-provider', 0, 9999, 'none', 'DYn2g');
INSERT INTO `goal_constraint` VALUES (2787, 'reg-k jPT', 'region', 177, 274, 'u bEH', 'none');
INSERT INTO `goal_constraint` VALUES (2788, 'reg-k KYk', 'region', 387, 765, 'u M7u', 'none');
INSERT INTO `goal_constraint` VALUES (2788, 'reg-k QZB', 'region', 124, 276, 'u Ahv', 'none');
INSERT INTO `goal_constraint` VALUES (2789, 'enum-k 0ph', 'enum', 0, 9999, 'none', 'val Phc');
INSERT INTO `goal_constraint` VALUES (2789, 's-paPu', 'service-provider', 0, 9999, 'none', 'FbjXo');
INSERT INTO `goal_constraint` VALUES (2789, 's-pvZr', 'service-provider', 0, 9999, 'none', '4tcN1');
INSERT INTO `goal_constraint` VALUES (2790, 'reg-k Ozm', 'region', 226, 602, 'u 6ir', 'none');
INSERT INTO `goal_constraint` VALUES (2790, 's-pw1X', 'service-provider', 0, 9999, 'none', 'MYH2E');
INSERT INTO `goal_constraint` VALUES (2791, 'enum-k HDK', 'enum', 0, 9999, 'none', 'val bSW');
INSERT INTO `goal_constraint` VALUES (2791, 's-pDU0', 'service-provider', 0, 9999, 'none', 'ixyeR');
INSERT INTO `goal_constraint` VALUES (2792, 's-p6zx', 'service-provider', 0, 9999, 'none', 'HYe6F');
INSERT INTO `goal_constraint` VALUES (2792, 's-pAad', 'service-provider', 0, 9999, 'none', 'jlQtG');
INSERT INTO `goal_constraint` VALUES (2794, 'enum-k 2Ur', 'enum', 0, 9999, 'none', 'val PJm');
INSERT INTO `goal_constraint` VALUES (2794, 's-pCUD', 'service-provider', 0, 9999, 'none', 's6B0c');
INSERT INTO `goal_constraint` VALUES (2795, 'enum-k HDK', 'enum', 0, 9999, 'none', 'val bSW');
INSERT INTO `goal_constraint` VALUES (2795, 's-pDU0', 'service-provider', 0, 9999, 'none', 'ixyeR');
INSERT INTO `goal_constraint` VALUES (2796, 's-p6zx', 'service-provider', 0, 9999, 'none', 'HYe6F');
INSERT INTO `goal_constraint` VALUES (2796, 's-pAad', 'service-provider', 0, 9999, 'none', 'jlQtG');
INSERT INTO `goal_constraint` VALUES (2798, 'enum-k 2Ur', 'enum', 0, 9999, 'none', 'val PJm');
INSERT INTO `goal_constraint` VALUES (2798, 's-pCUD', 'service-provider', 0, 9999, 'none', 's6B0c');
INSERT INTO `goal_constraint` VALUES (2799, 'enum-k HDK', 'enum', 0, 9999, 'none', 'val bSW');
INSERT INTO `goal_constraint` VALUES (2799, 's-pDU0', 'service-provider', 0, 9999, 'none', 'ixyeR');
INSERT INTO `goal_constraint` VALUES (2800, 's-p6zx', 'service-provider', 0, 9999, 'none', 'HYe6F');
INSERT INTO `goal_constraint` VALUES (2800, 's-pAad', 'service-provider', 0, 9999, 'none', 'jlQtG');
INSERT INTO `goal_constraint` VALUES (2802, 'enum-k 2Ur', 'enum', 0, 9999, 'none', 'val PJm');
INSERT INTO `goal_constraint` VALUES (2802, 's-pCUD', 'service-provider', 0, 9999, 'none', 's6B0c');
INSERT INTO `goal_constraint` VALUES (2803, 'enum-k HDK', 'enum', 0, 9999, 'none', 'val bSW');
INSERT INTO `goal_constraint` VALUES (2803, 's-pDU0', 'service-provider', 0, 9999, 'none', 'ixyeR');
INSERT INTO `goal_constraint` VALUES (2804, 's-p6zx', 'service-provider', 0, 9999, 'none', 'HYe6F');
INSERT INTO `goal_constraint` VALUES (2804, 's-pAad', 'service-provider', 0, 9999, 'none', 'jlQtG');
INSERT INTO `goal_constraint` VALUES (2806, 'enum-k 2Ur', 'enum', 0, 9999, 'none', 'val PJm');
INSERT INTO `goal_constraint` VALUES (2806, 's-pCUD', 'service-provider', 0, 9999, 'none', 's6B0c');
INSERT INTO `goal_constraint` VALUES (2835, '风格', 'enum', 0, 9999, '0', '西式');
INSERT INTO `goal_constraint` VALUES (2836, '数量', 'region', 15, 20, '桌', '');
INSERT INTO `goal_constraint` VALUES (2836, '菜系', 'enum', 0, 9999, '0', '川菜');
INSERT INTO `goal_constraint` VALUES (2839, '花费', 'region', 5000, 8000, '元', '');
INSERT INTO `goal_constraint` VALUES (2840, '性别', 'enum', 0, 9999, '0', '女');
INSERT INTO `goal_constraint` VALUES (2841, '数量', 'region', 6, 8, '辆', '');
INSERT INTO `goal_constraint` VALUES (2841, '车型', 'enum', 0, 9999, '0', '豪车就行');

-- ----------------------------
-- Table structure for rc_goal
-- ----------------------------
DROP TABLE IF EXISTS `rc_goal`;
CREATE TABLE `rc_goal`  (
  `rc_id` int(11) NOT NULL,
  `goal_id` int(11) NOT NULL COMMENT '需求补全的额外部分',
  PRIMARY KEY (`rc_id`, `goal_id`) USING BTREE,
  INDEX `goal_id`(`goal_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for rc_rp
-- ----------------------------
DROP TABLE IF EXISTS `rc_rp`;
CREATE TABLE `rc_rp`  (
  `rc_id` int(11) NOT NULL,
  `rp_id` int(11) NOT NULL,
  PRIMARY KEY (`rc_id`, `rp_id`) USING BTREE,
  INDEX `rp_id`(`rp_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for require_completion
-- ----------------------------
DROP TABLE IF EXISTS `require_completion`;
CREATE TABLE `require_completion`  (
  `rc_id` int(11) NOT NULL COMMENT '需求补全',
  `require_id` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`rc_id`) USING BTREE,
  INDEX `require_id`(`require_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for require_contexts
-- ----------------------------
DROP TABLE IF EXISTS `require_contexts`;
CREATE TABLE `require_contexts`  (
  `require_id` int(11) NULL DEFAULT NULL,
  `key` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `value` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of require_contexts
-- ----------------------------
INSERT INTO `require_contexts` VALUES (802, '年龄', '1');
INSERT INTO `require_contexts` VALUES (802, '温度', '1');
INSERT INTO `require_contexts` VALUES (802, '性别', '男');
INSERT INTO `require_contexts` VALUES (802, '职业', '老师');
INSERT INTO `require_contexts` VALUES (802, '学历', '初中');
INSERT INTO `require_contexts` VALUES (802, '一天的时间段', '下午');
INSERT INTO `require_contexts` VALUES (802, '节假日', '工作日');
INSERT INTO `require_contexts` VALUES (802, '环境', '室内');
INSERT INTO `require_contexts` VALUES (802, '天气', '晴天');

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
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of require_pattern
-- ----------------------------
INSERT INTO `require_pattern` VALUES (1, '老年人市内旅行出行方式', '0', '老年人市内出行方式', '健康养老', '2019-11-09 14:31:27');
INSERT INTO `require_pattern` VALUES (2, '老年人旅行目的地1', '0', '老年人旅行目的地', '健康养老', '2019-11-09 14:32:46');
INSERT INTO `require_pattern` VALUES (3, '老年人健康监控1', '0', '检测身体状况，小病', '健康养老', '2019-11-10 04:20:33');
INSERT INTO `require_pattern` VALUES (4, '老年人急救1', '0', '老年人急救', '健康养老', '2019-11-10 04:27:06');
INSERT INTO `require_pattern` VALUES (5, '老年人康复1', '0', '老年人康复', '健康养老', '2019-11-10 04:28:13');
INSERT INTO `require_pattern` VALUES (6, '老年人家电维修', '0', '修家电', '健康养老', '2019-11-10 05:20:31');
INSERT INTO `require_pattern` VALUES (7, 'HEHE', '0', 'HEHE', 'HEHEHE', '2019-11-24 15:37:16');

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
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of require_pattern_detail
-- ----------------------------
INSERT INTO `require_pattern_detail` VALUES (1, 4);
INSERT INTO `require_pattern_detail` VALUES (2, 5);
INSERT INTO `require_pattern_detail` VALUES (3, 6);
INSERT INTO `require_pattern_detail` VALUES (4, 7);
INSERT INTO `require_pattern_detail` VALUES (5, 8);
INSERT INTO `require_pattern_detail` VALUES (6, 12);
INSERT INTO `require_pattern_detail` VALUES (7, 24);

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
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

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
  `match_result` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  PRIMARY KEY (`require_id`) USING BTREE,
  INDEX `goal_id`(`require_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 803 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_require
-- ----------------------------
INSERT INTO `user_require` VALUES ('test_require1', 1, '2019-11-09 14:29:15', 2, 'http://flowable-linan.192.168.42.159.nip.io/flowable-explorer/modeler.html?modelId=1574600241.6305158', '{\"extra\":[],\"restricts\":[{\"goalId\":2,\"restrictedGoalIds\":[],\"restrictedRpIds\":[1],\"restricts\":[{\"goalId\":2,\"key\":\"服务提供者\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"地铁\",\"valueType\":\"service-provider\"}]},{\"goalId\":3,\"restrictedGoalIds\":[],\"restrictedRpIds\":[2],\"restricts\":[{\"goalId\":3,\"key\":\"服务提供者\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"江边\",\"valueType\":\"service-provider\"}]}],\"success\":[{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"出行方式\",\"goalId\":2,\"hasMatched\":true,\"parentId\":1,\"requireId\":1,\"restricts\":[{\"$ref\":\"$.restricts[0].restricts[0]\"}],\"rpId\":-1},\"id\":2}],\"rps\":{\"data\":[{\"children\":[],\"goal\":{\"content\":\"出行方式\",\"goalId\":4,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":4,\"key\":\"服务提供者\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"地铁\",\"valueType\":\"service-provider\"}],\"rpId\":1},\"id\":4}],\"goalNum\":1,\"info\":{\"description\":\"老年人市内出行方式\",\"domain\":\"健康养老\",\"frequency\":0,\"name\":\"老年人市内旅行出行方式\",\"rpId\":1,\"timestamp\":1573309887000}}},{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"目的地\",\"goalId\":3,\"hasMatched\":true,\"parentId\":1,\"requireId\":1,\"restricts\":[{\"$ref\":\"$.restricts[1].restricts[0]\"}],\"rpId\":-1},\"id\":3}],\"rps\":{\"data\":[{\"children\":[],\"goal\":{\"content\":\"目的地\",\"goalId\":5,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[{\"goalId\":5,\"key\":\"服务提供者\",\"maxValue\":9999.0,\"minValue\":0.0,\"unit\":\"0\",\"value\":\"江边\",\"valueType\":\"service-provider\"}],\"rpId\":2},\"id\":5}],\"goalNum\":1,\"info\":{\"description\":\"老年人旅行目的地\",\"domain\":\"健康养老\",\"frequency\":0,\"name\":\"老年人旅行目的地1\",\"rpId\":2,\"timestamp\":1573309966000}}}]}');
INSERT INTO `user_require` VALUES ('test_require1', 2, '2019-11-10 04:30:34', 1, 'http://flowable-linan.192.168.42.159.nip.io/flowable-explorer/modeler.html?modelId=1574596648.7302177', '{\"extra\":[],\"restricts\":[{\"goalId\":11,\"restrictedGoalIds\":[10],\"restrictedRpIds\":[5],\"restricts\":[{\"goalId\":11,\"key\":\"after\",\"maxValue\":9999.0,\"minValue\":1.0,\"unit\":\"10\",\"value\":\"急救\",\"valueType\":\"after\"}]}],\"success\":[{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"急救\",\"goalId\":10,\"hasMatched\":true,\"parentId\":9,\"requireId\":2,\"restricts\":[],\"rpId\":-1},\"id\":10}],\"rps\":{\"data\":[{\"children\":[],\"goal\":{\"content\":\"急救\",\"goalId\":7,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":4},\"id\":7}],\"goalNum\":1,\"info\":{\"description\":\"老年人急救\",\"domain\":\"健康养老\",\"frequency\":0,\"name\":\"老年人急救1\",\"rpId\":4,\"timestamp\":1573360026000}}},{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"康复\",\"goalId\":11,\"hasMatched\":true,\"parentId\":9,\"requireId\":2,\"restricts\":[{\"$ref\":\"$.restricts[0].restricts[0]\"}],\"rpId\":-1},\"id\":11}],\"rps\":{\"data\":[{\"children\":[],\"goal\":{\"content\":\"康复\",\"goalId\":8,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":5},\"id\":8}],\"goalNum\":1,\"info\":{\"description\":\"老年人康复\",\"domain\":\"健康养老\",\"frequency\":0,\"name\":\"老年人康复1\",\"rpId\":5,\"timestamp\":1573360093000}}}]}');
INSERT INTO `user_require` VALUES ('test_require1', 3, '2019-11-10 05:21:11', 1, 'http://flowable-linan.192.168.42.159.nip.io/flowable-explorer/modeler.html?modelId=1574597068.7110283', '{\"extra\":[],\"restricts\":[],\"success\":[{\"goals\":[{\"children\":[],\"goal\":{\"content\":\"维修\",\"goalId\":13,\"hasMatched\":true,\"parentId\":-1,\"requireId\":3,\"restricts\":[],\"rpId\":-1},\"id\":13}],\"rps\":{\"data\":[{\"children\":[],\"goal\":{\"content\":\"维修\",\"goalId\":12,\"hasMatched\":false,\"parentId\":-1,\"requireId\":-1,\"restricts\":[],\"rpId\":6},\"id\":12}],\"goalNum\":1,\"info\":{\"description\":\"修家电\",\"domain\":\"健康养老\",\"frequency\":0,\"name\":\"老年人家电维修\",\"rpId\":6,\"timestamp\":1573363231000}}}]}');
INSERT INTO `user_require` VALUES ('test_require2', 9, '2019-11-24 08:47:33', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 749, '2019-12-21 08:05:03', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 750, '2019-12-21 08:05:04', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 751, '2019-12-21 08:05:04', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 752, '2019-12-21 08:05:05', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 753, '2019-12-21 08:05:07', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 754, '2019-12-21 08:05:07', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 755, '2019-12-21 08:05:07', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 756, '2019-12-21 08:05:07', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 757, '2019-12-21 08:05:07', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 758, '2019-12-21 08:05:08', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 759, '2019-12-21 08:05:08', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 760, '2019-12-21 08:05:08', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 761, '2019-12-21 08:05:08', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 762, '2019-12-21 08:05:08', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 763, '2019-12-21 08:05:08', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 764, '2019-12-21 08:05:08', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 765, '2019-12-21 08:05:08', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 766, '2019-12-21 08:05:08', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 767, '2019-12-21 08:05:09', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 768, '2019-12-21 08:05:09', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 769, '2019-12-21 08:05:09', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 770, '2019-12-21 08:05:09', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 771, '2019-12-21 08:05:09', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 772, '2019-12-21 08:05:09', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 773, '2019-12-21 08:05:09', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 774, '2019-12-21 08:05:09', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 775, '2019-12-21 08:05:09', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 776, '2019-12-21 08:05:09', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 777, '2019-12-21 08:05:09', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 778, '2019-12-21 08:05:09', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 779, '2019-12-21 08:05:09', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 780, '2019-12-21 08:05:09', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 781, '2019-12-21 08:05:09', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 782, '2019-12-21 08:05:09', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 783, '2019-12-21 08:05:09', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 784, '2019-12-21 08:05:09', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 785, '2019-12-21 08:05:09', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 786, '2019-12-21 08:05:09', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 787, '2019-12-21 08:05:09', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 788, '2019-12-21 08:05:09', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 789, '2019-12-21 08:05:09', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 790, '2019-12-21 08:05:09', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 791, '2019-12-21 08:05:09', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 792, '2019-12-21 08:05:09', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 793, '2019-12-21 08:05:09', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 794, '2019-12-21 08:05:09', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 795, '2019-12-21 08:05:09', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 796, '2019-12-21 08:05:09', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 797, '2019-12-21 08:05:09', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('fucking-user', 798, '2019-12-21 08:05:09', 0, NULL, NULL);
INSERT INTO `user_require` VALUES ('test_require1', 802, '2019-12-22 05:16:21', 0, NULL, NULL);

-- ----------------------------
-- Table structure for user_tag
-- ----------------------------
DROP TABLE IF EXISTS `user_tag`;
CREATE TABLE `user_tag`  (
  `tag_id` int(11) NOT NULL,
  `tag_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`tag_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- View structure for require
-- ----------------------------
DROP VIEW IF EXISTS `require`;
CREATE ALGORITHM = UNDEFINED DEFINER = `root`@`%` SQL SECURITY DEFINER VIEW `require` AS select `goal`.`goal_id` AS `require_id` from `goal` where (`goal`.`parent_id` = 0);

SET FOREIGN_KEY_CHECKS = 1;
