/*
 Navicat Premium Dump SQL

 Source Server         : 本地MySQL
 Source Server Type    : MySQL
 Source Server Version : 80042 (8.0.42)
 Source Host           : localhost:3306
 Source Schema         : ad_assessment

 Target Server Type    : MySQL
 Target Server Version : 80042 (8.0.42)
 File Encoding         : 65001

 Date: 26/03/2026 15:42:19
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for patient_caregiver
-- ----------------------------
DROP TABLE IF EXISTS `patient_caregiver`;
CREATE TABLE `patient_caregiver`  (
  `relation_id` bigint NOT NULL AUTO_INCREMENT COMMENT '关系ID',
  `patient_id` bigint NOT NULL COMMENT '患者ID',
  `caregiver_id` bigint NOT NULL COMMENT '家属ID',
  `relation_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '关系类型（子女/配偶/父母/其他）',
  `status` tinyint NULL DEFAULT 0 COMMENT '状态 0-待确认 1-已确认 2-已拒绝',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `confirm_time` datetime NULL DEFAULT NULL COMMENT '确认时间',
  PRIMARY KEY (`relation_id`) USING BTREE,
  INDEX `idx_patient`(`patient_id` ASC) USING BTREE,
  INDEX `idx_caregiver`(`caregiver_id` ASC) USING BTREE,
  CONSTRAINT `fk_caregiver` FOREIGN KEY (`caregiver_id`) REFERENCES `sys_user` (`user_id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_patient` FOREIGN KEY (`patient_id`) REFERENCES `sys_user` (`user_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '患者-家属关系表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of patient_caregiver
-- ----------------------------
INSERT INTO `patient_caregiver` VALUES (1, 1, 2, '子女', 1, '2026-02-10 13:02:01', '2026-02-10 13:02:01');
INSERT INTO `patient_caregiver` VALUES (2, 1, 3, '子女', 1, '2026-02-10 20:26:40', '2026-02-10 20:27:21');

-- ----------------------------
-- Table structure for popular_science
-- ----------------------------
DROP TABLE IF EXISTS `popular_science`;
CREATE TABLE `popular_science`  (
  `science_id` bigint NOT NULL AUTO_INCREMENT COMMENT '科普ID',
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '图文内容',
  `image_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '图片URL',
  `video_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '视频链接',
  `category` tinyint NULL DEFAULT 1 COMMENT '分类 1-基础认知 2-用药指导 3-日常护理',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `sort` int NULL DEFAULT 0 COMMENT '排序',
  PRIMARY KEY (`science_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '科普知识表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of popular_science
-- ----------------------------
INSERT INTO `popular_science` VALUES (1, '健康科普：多喝水的好处', '每天喝8杯水能促进新陈代谢，帮助身体排出废物，维持正常的生理机能。', 'https://ts1.tc.mm.bing.net/th/id/R-C.be0024f7a0dabaeeb8a76ff2d2d77c2e?rik=Et6qhS1DvGgsDg&riu=http%3a%2f%2fn.sinaimg.cn%2fsinacn10114%2f420%2fw1118h902%2f20190909%2f9c1e-iekuaqs8823896.jpg&ehk=oMZoB27uxf4PGqrI4woQerQgK1QBd%2fxwsw0tFgcu4bI%3d&risl=&pid=ImgRaw&r=0', 'https://www.bilibili.com/video/BV1mV6gYLENZ?t=9.2', 1, '2026-02-01 22:24:29', 1);
INSERT INTO `popular_science` VALUES (2, '科技科普：AI是什么', '人工智能（AI，Artificial Intelligence）是利用计算机模拟、延伸和扩展人类智能的技术体系，涵盖感知、理解、推理、决策与行动等能力。它融合了计算机科学、数学、统计学、心理学等多学科知识，目标是让系统具备类似人类的智能水平。', 'https://insight.xiaoduoai.com/wp-content/uploads/2025/04/image-2169.png', 'https://www.bilibili.com/video/BV1K5411t7uq?t=5.0', 1, '2026-02-02 17:34:39', 1);
INSERT INTO `popular_science` VALUES (3, '健康科普：如何提高记忆力', '包括记忆力、定向力、判断力、计算能力、注意力和推理能力的训练。可以采用多种方法来增强认知功能。', 'https://pic2.zhimg.com/v2-ec1d4d33979bfeebd3f5729544d21ca1_r.jpg', 'https://news.qq.com/rain/a/20250723A045C600?ptag=bing.com', 1, '2026-02-02 17:45:51', 1);
INSERT INTO `popular_science` VALUES (4, '健康科普：什么是阿尔兹海默症', '阿尔茨海默病（Alzheimer’s disease，AD）是一种中枢神经系统的退行性病变，主要发生在老年或老年前期。 阿尔茨海默病的症状包括记忆障碍，失语，失用，失认以及视空间能力损害等。 该疾病通常需要长期治疗。', 'https://www.yantai.gov.cn/picture/-1/231017072602895382.png', 'https://www.bilibili.com/video/BV1Tx411Y7i1?t=6.5', 1, '2026-02-02 17:48:57', 1);
INSERT INTO `popular_science` VALUES (6, '健康科普：阿尔兹海默症和老年痴呆的区别', '阿尔茨海默病（Alzheimer\'s disease，AD）这个医学名词，是以发现者的名字来命名的。由于翻译成中文比较拗口，而且其症状以认知功能减退、日常生活能力下降为主，且容易发生各种奇怪的精神行为症状，因此人们常称之为“老年性痴呆”“老年痴呆症”“老年期痴呆”等。从医学角度看，这几个名词完全不是一个概念。', 'https://bpic.588ku.com/element_origin_min_pic/20/07/23/f82f5480e64d45df0337cab76f00f121.jpg', 'https://zhuanlan.zhihu.com/p/2009538603756303817', 1, '2026-02-28 15:50:11', 1);

-- ----------------------------
-- Table structure for question_option
-- ----------------------------
DROP TABLE IF EXISTS `question_option`;
CREATE TABLE `question_option`  (
  `option_id` bigint NOT NULL AUTO_INCREMENT COMMENT '选项ID',
  `question_id` bigint NOT NULL COMMENT '关联题目ID',
  `option_code` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '选项代码(A/B/C/D)',
  `option_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '选项内容',
  `option_value` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '选项值(用于动态题目)',
  `is_correct` tinyint NULL DEFAULT 0 COMMENT '是否正确答案',
  `sort` int NULL DEFAULT 0 COMMENT '排序',
  PRIMARY KEY (`option_id`) USING BTREE,
  INDEX `question_id`(`question_id` ASC) USING BTREE,
  CONSTRAINT `fk_option_question` FOREIGN KEY (`question_id`) REFERENCES `scale_question` (`question_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 57 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '题目选项表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of question_option
-- ----------------------------
INSERT INTO `question_option` VALUES (1, 6, 'A', '中国', 'china', 1, 1);
INSERT INTO `question_option` VALUES (2, 6, 'B', '美国', 'usa', 0, 2);
INSERT INTO `question_option` VALUES (3, 6, 'C', '日本', 'japan', 0, 3);
INSERT INTO `question_option` VALUES (4, 6, 'D', '英国', 'uk', 0, 4);
INSERT INTO `question_option` VALUES (5, 9, 'A', '医院', 'hospital', 0, 1);
INSERT INTO `question_option` VALUES (6, 9, 'B', '家里', 'home', 0, 2);
INSERT INTO `question_option` VALUES (7, 9, 'C', '社区中心', 'community', 0, 3);
INSERT INTO `question_option` VALUES (8, 9, 'D', '其他', 'other', 0, 4);
INSERT INTO `question_option` VALUES (9, 18, 'A', '手表', 'watch', 1, 1);
INSERT INTO `question_option` VALUES (10, 18, 'B', '钟表', 'clock', 0, 2);
INSERT INTO `question_option` VALUES (11, 18, 'C', '时钟', 'timer', 0, 3);
INSERT INTO `question_option` VALUES (12, 19, 'A', '铅笔', 'pencil', 1, 1);
INSERT INTO `question_option` VALUES (13, 19, 'B', '钢笔', 'pen', 0, 2);
INSERT INTO `question_option` VALUES (14, 19, 'C', '圆珠笔', 'ballpen', 0, 3);
INSERT INTO `question_option` VALUES (15, 20, 'A', '正确复述', 'correct', 1, 1);
INSERT INTO `question_option` VALUES (16, 20, 'B', '未能正确复述', 'incorrect', 0, 2);
INSERT INTO `question_option` VALUES (17, 27, 'A', '是，有变化', 'yes', 1, 1);
INSERT INTO `question_option` VALUES (18, 27, 'B', '否，没有变化', 'no', 0, 2);
INSERT INTO `question_option` VALUES (19, 28, 'A', '是，有变化', 'yes', 1, 1);
INSERT INTO `question_option` VALUES (20, 28, 'B', '否，没有变化', 'no', 0, 2);
INSERT INTO `question_option` VALUES (21, 29, 'A', '是，有变化', 'yes', 1, 1);
INSERT INTO `question_option` VALUES (22, 29, 'B', '否，没有变化', 'no', 0, 2);
INSERT INTO `question_option` VALUES (23, 30, 'A', '是，有变化', 'yes', 1, 1);
INSERT INTO `question_option` VALUES (24, 30, 'B', '否，没有变化', 'no', 0, 2);
INSERT INTO `question_option` VALUES (25, 31, 'A', '是，有变化', 'yes', 1, 1);
INSERT INTO `question_option` VALUES (26, 31, 'B', '否，没有变化', 'no', 0, 2);
INSERT INTO `question_option` VALUES (27, 32, 'A', '是，有变化', 'yes', 1, 1);
INSERT INTO `question_option` VALUES (28, 32, 'B', '否，没有变化', 'no', 0, 2);
INSERT INTO `question_option` VALUES (29, 33, 'A', '是，有变化', 'yes', 1, 1);
INSERT INTO `question_option` VALUES (30, 33, 'B', '否，没有变化', 'no', 0, 2);
INSERT INTO `question_option` VALUES (31, 34, 'A', '是，有变化', 'yes', 1, 1);
INSERT INTO `question_option` VALUES (32, 34, 'B', '否，没有变化', 'no', 0, 2);
INSERT INTO `question_option` VALUES (33, 35, 'A', '正确完成', 'correct', 1, 1);
INSERT INTO `question_option` VALUES (34, 35, 'B', '未能完成', 'incorrect', 0, 2);
INSERT INTO `question_option` VALUES (35, 36, 'A', '正确绘制', 'correct', 1, 1);
INSERT INTO `question_option` VALUES (36, 36, 'B', '未能正确绘制', 'incorrect', 0, 2);
INSERT INTO `question_option` VALUES (37, 37, 'A', '正确绘制', 'correct', 1, 1);
INSERT INTO `question_option` VALUES (38, 37, 'B', '未能正确绘制', 'incorrect', 0, 2);
INSERT INTO `question_option` VALUES (39, 38, 'A', '狮子', 'lion', 1, 1);
INSERT INTO `question_option` VALUES (40, 38, 'B', '老虎', 'tiger', 0, 2);
INSERT INTO `question_option` VALUES (41, 38, 'C', '豹子', 'leopard', 0, 3);
INSERT INTO `question_option` VALUES (42, 39, 'A', '犀牛', 'rhinoceros', 1, 1);
INSERT INTO `question_option` VALUES (43, 39, 'B', '河马', 'hippo', 0, 2);
INSERT INTO `question_option` VALUES (44, 39, 'C', '大象', 'elephant', 0, 3);
INSERT INTO `question_option` VALUES (45, 41, 'A', '正确复述', 'correct', 1, 1);
INSERT INTO `question_option` VALUES (46, 41, 'B', '未能正确复述', 'incorrect', 0, 2);
INSERT INTO `question_option` VALUES (47, 42, 'A', '正确复述（2-4-7）', 'correct', 1, 1);
INSERT INTO `question_option` VALUES (48, 42, 'B', '未能正确复述', 'incorrect', 0, 2);
INSERT INTO `question_option` VALUES (49, 44, 'A', '说出11个以上', 'correct', 1, 1);
INSERT INTO `question_option` VALUES (50, 44, 'B', '说出少于11个', 'incorrect', 0, 2);
INSERT INTO `question_option` VALUES (51, 45, 'A', '正确复述', 'correct', 1, 1);
INSERT INTO `question_option` VALUES (52, 45, 'B', '未能正确复述', 'incorrect', 0, 2);
INSERT INTO `question_option` VALUES (53, 54, 'A', '医院', 'hospital', 0, 1);
INSERT INTO `question_option` VALUES (54, 54, 'B', '家里', 'home', 1, 1);
INSERT INTO `question_option` VALUES (55, 54, 'C', '社区中心', 'community', 0, 3);
INSERT INTO `question_option` VALUES (56, 54, 'D', '其他', 'other', 0, 4);

-- ----------------------------
-- Table structure for reminder
-- ----------------------------
DROP TABLE IF EXISTS `reminder`;
CREATE TABLE `reminder`  (
  `reminder_id` bigint NOT NULL AUTO_INCREMENT COMMENT '提醒ID',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户ID',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '提醒标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '提醒内容',
  `reminder_time` datetime NULL DEFAULT NULL COMMENT '提醒时间',
  `type` tinyint NULL DEFAULT NULL COMMENT '类型 1-用药 2-测试',
  `is_read` tinyint NULL DEFAULT 0 COMMENT '是否已读',
  PRIMARY KEY (`reminder_id`) USING BTREE,
  INDEX `user_id`(`user_id` ASC) USING BTREE,
  CONSTRAINT `reminder_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `sys_user` (`user_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '日历提醒表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of reminder
-- ----------------------------
INSERT INTO `reminder` VALUES (1, 1, '吃药', '提醒我吃药，一次2片', '2026-02-07 15:23:00', 1, 1);
INSERT INTO `reminder` VALUES (2, 1, '喝水', '吃完药后半个小时喝一杯水', '2026-02-07 15:53:00', 1, 0);
INSERT INTO `reminder` VALUES (3, 1, '答题测试', '测试MMSE', '2026-02-08 15:56:00', 2, 0);
INSERT INTO `reminder` VALUES (4, 1, '答题', '测试ADL', '2026-02-08 15:54:00', 1, 0);
INSERT INTO `reminder` VALUES (5, 1, '吃药', '吃两颗', '2026-02-07 17:34:00', 1, 1);

-- ----------------------------
-- Table structure for reminder_rule
-- ----------------------------
DROP TABLE IF EXISTS `reminder_rule`;
CREATE TABLE `reminder_rule`  (
  `rule_id` bigint NOT NULL AUTO_INCREMENT,
  `reminder_id` bigint NOT NULL COMMENT '关联提醒ID',
  `repeat_type` tinyint NULL DEFAULT 1 COMMENT '重复类型 1-一次性 2-每日 3-每周 4-每月',
  `repeat_days` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '重复日期（每周1,3,5 或 每月1,15）',
  `end_time` datetime NULL DEFAULT NULL COMMENT '提醒结束时间',
  PRIMARY KEY (`rule_id`) USING BTREE,
  INDEX `reminder_id`(`reminder_id` ASC) USING BTREE,
  CONSTRAINT `reminder_rule_ibfk_1` FOREIGN KEY (`reminder_id`) REFERENCES `reminder` (`reminder_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '提醒重复规则表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of reminder_rule
-- ----------------------------

-- ----------------------------
-- Table structure for scale_assessment_rule
-- ----------------------------
DROP TABLE IF EXISTS `scale_assessment_rule`;
CREATE TABLE `scale_assessment_rule`  (
  `rule_id` bigint NOT NULL AUTO_INCREMENT,
  `scale_id` bigint NOT NULL COMMENT '关联量表ID',
  `score_min` int NOT NULL COMMENT '分数区间最小值',
  `score_max` int NOT NULL COMMENT '分数区间最大值',
  `level` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '等级(正常/轻度/中度/重度)',
  `assessment_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '评估结论',
  `suggestion` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '建议',
  PRIMARY KEY (`rule_id`) USING BTREE,
  INDEX `scale_id`(`scale_id` ASC) USING BTREE,
  CONSTRAINT `fk_rule_scale` FOREIGN KEY (`scale_id`) REFERENCES `test_scale` (`scale_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '量表评估规则表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of scale_assessment_rule
-- ----------------------------
INSERT INTO `scale_assessment_rule` VALUES (1, 1, 21, 24, '正常', '认知功能正常，无明显衰退迹象。', '保持健康生活方式，定期体检。');
INSERT INTO `scale_assessment_rule` VALUES (2, 1, 17, 20, '轻度', '轻度认知功能障碍。', '建议3-6个月复查，注意认知训练。');
INSERT INTO `scale_assessment_rule` VALUES (3, 1, 10, 16, '中度', '中度认知功能障碍。', '建议神经内科就诊，完善头颅MRI等检查。');
INSERT INTO `scale_assessment_rule` VALUES (4, 1, 0, 9, '重度', '重度认知功能障碍。', '建议尽快就医，需要专业医疗干预。');
INSERT INTO `scale_assessment_rule` VALUES (5, 2, 26, 30, '正常', '认知功能正常。', '保持健康生活方式。');
INSERT INTO `scale_assessment_rule` VALUES (6, 2, 18, 25, '轻度MCI', '轻度认知障碍（MCI）。', '建议定期随访，认知训练。');
INSERT INTO `scale_assessment_rule` VALUES (7, 2, 10, 17, '中度', '中度认知障碍。', '建议神经内科就诊评估。');
INSERT INTO `scale_assessment_rule` VALUES (8, 2, 0, 9, '重度', '重度认知障碍。', '建议尽快就医。');
INSERT INTO `scale_assessment_rule` VALUES (9, 3, 0, 1, '正常', '无明显认知功能下降。', '建议每年复查一次。');
INSERT INTO `scale_assessment_rule` VALUES (10, 3, 2, 8, '异常', '存在认知功能下降迹象。', '建议完善MMSE/MoCA评估，必要时神经内科就诊。');

-- ----------------------------
-- Table structure for scale_question
-- ----------------------------
DROP TABLE IF EXISTS `scale_question`;
CREATE TABLE `scale_question`  (
  `question_id` bigint NOT NULL AUTO_INCREMENT COMMENT '题目ID',
  `scale_id` bigint NOT NULL COMMENT '关联量表ID',
  `question_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '题目代码(如MMSE_Q1)',
  `question_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '题目内容',
  `question_type` tinyint NULL DEFAULT NULL COMMENT '题型: 1-单选 2-多选 3-填空 4-动态单选 5-操作题',
  `answer_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '答案类型: date/time/number/text/option',
  `correct_answer` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '正确答案(JSON格式)',
  `score` int NULL DEFAULT 1 COMMENT '题目分值',
  `dimension` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '认知维度(定向力/记忆力/注意力等)',
  `sort` int NULL DEFAULT 0 COMMENT '排序',
  `is_dynamic` tinyint NULL DEFAULT 0 COMMENT '是否动态题目(0-否 1-是)',
  `validation_rule` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '验证规则(JSON格式)',
  PRIMARY KEY (`question_id`) USING BTREE,
  INDEX `scale_id`(`scale_id` ASC) USING BTREE,
  CONSTRAINT `fk_question_scale` FOREIGN KEY (`scale_id`) REFERENCES `test_scale` (`scale_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 55 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '量表题目表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of scale_question
-- ----------------------------
INSERT INTO `scale_question` VALUES (1, 1, 'MMSE_Q1', '现在是哪一年？', 4, 'year', NULL, 1, '定向力-时间', 1, 1, '{\"type\":\"current_year\"}');
INSERT INTO `scale_question` VALUES (2, 1, 'MMSE_Q2', '现在是哪个季节？', 4, 'season', NULL, 1, '定向力-时间', 2, 1, '{\"type\":\"current_season\"}');
INSERT INTO `scale_question` VALUES (3, 1, 'MMSE_Q3', '现在是几月份？', 4, 'month', NULL, 1, '定向力-时间', 3, 1, '{\"type\":\"current_month\"}');
INSERT INTO `scale_question` VALUES (4, 1, 'MMSE_Q4', '今天是几号？', 4, 'date', NULL, 1, '定向力-时间', 4, 1, '{\"type\":\"current_date\"}');
INSERT INTO `scale_question` VALUES (5, 1, 'MMSE_Q5', '今天是星期几？', 4, 'weekday', NULL, 1, '定向力-时间', 5, 1, '{\"type\":\"current_weekday\"}');
INSERT INTO `scale_question` VALUES (6, 1, 'MMSE_Q6', '我们现在在哪个国家？', 1, 'option', NULL, 1, '定向力-地点', 6, 0, NULL);
INSERT INTO `scale_question` VALUES (7, 1, 'MMSE_Q7', '我们现在在哪个省份？', 3, 'text', NULL, 1, '定向力-地点', 7, 0, '{\"accept\":[\"广东\",\"广东省\",\"Guangdong\",\"guangxi\",\"广西\",\"广西壮族自治区\"]}');
INSERT INTO `scale_question` VALUES (8, 1, 'MMSE_Q8', '我们现在在哪个城市？', 3, 'text', NULL, 1, '定向力-地点', 8, 0, '{\"accept\":[\"广州\",\"广州市\",\"Guangzhou\",\"南宁\",\"南宁市\",\"钦州\",\"钦州市\",\"桂林\",\"桂林市\"]}');
INSERT INTO `scale_question` VALUES (9, 1, 'MMSE_Q9', '我们现在在什么地方？（医院/家里/社区）', 1, 'option', NULL, 1, '定向力-地点', 9, 0, NULL);
INSERT INTO `scale_question` VALUES (10, 1, 'MMSE_Q10', '我们现在在几楼？', 3, 'number', NULL, 1, '定向力-地点', 10, 0, '{\"type\":\"any_number\",\"accept\":[\"1\",\"2\",\"3\",\"4\",\"5\",\"6\",\"7\",\"8\",\"9\",\"10\"]}');
INSERT INTO `scale_question` VALUES (11, 1, 'MMSE_Q11', '请记住以下三个词：苹果、桌子、硬币（立即回忆）', 2, 'text', '[\"苹果\",\"桌子\",\"硬币\"]', 3, '即刻记忆', 11, 0, '{\"words\":[\"苹果\",\"桌子\",\"硬币\"],\"type\":\"immediate_recall\"}');
INSERT INTO `scale_question` VALUES (12, 1, 'MMSE_Q12', '请从100开始，每次减7：100-7=？', 3, 'number', '93', 1, '注意力和计算力', 12, 0, NULL);
INSERT INTO `scale_question` VALUES (13, 1, 'MMSE_Q13', '93-7=？', 3, 'number', '86', 1, '注意力和计算力', 13, 0, NULL);
INSERT INTO `scale_question` VALUES (14, 1, 'MMSE_Q14', '86-7=？', 3, 'number', '79', 1, '注意力和计算力', 14, 0, NULL);
INSERT INTO `scale_question` VALUES (15, 1, 'MMSE_Q15', '79-7=？', 3, 'number', '72', 1, '注意力和计算力', 15, 0, NULL);
INSERT INTO `scale_question` VALUES (16, 1, 'MMSE_Q16', '72-7=？', 3, 'number', '65', 1, '注意力和计算力', 16, 0, NULL);
INSERT INTO `scale_question` VALUES (17, 1, 'MMSE_Q17', '请回忆刚才让您记住的三个词是什么？', 2, 'text', '[\"苹果\",\"桌子\",\"硬币\"]', 3, '延迟回忆', 17, 0, '{\"words\":[\"苹果\",\"桌子\",\"硬币\"],\"type\":\"delayed_recall\"}');
INSERT INTO `scale_question` VALUES (18, 1, 'MMSE_Q18', '这是什么？', 1, 'option', NULL, 1, '语言-命名', 18, 0, '{\"imageUrl\":\"/images/questions/watch.jpg\"}');
INSERT INTO `scale_question` VALUES (19, 1, 'MMSE_Q19', '这是什么？', 1, 'option', NULL, 1, '语言-命名', 19, 0, '{\"imageUrl\":\"/images/questions/pencil.jpg\"}');
INSERT INTO `scale_question` VALUES (20, 1, 'MMSE_Q20', '请跟我重复：四十四只石狮子', 1, 'option', NULL, 1, '语言-复述', 20, 0, NULL);
INSERT INTO `scale_question` VALUES (27, 3, 'AD8_Q1', '判断力上的困难：比如做决定、计划复杂的活动', 1, 'option', '', 1, '认知能力', 1, 0, NULL);
INSERT INTO `scale_question` VALUES (28, 3, 'AD8_Q2', '对活动和爱好的兴趣降低', 1, 'option', NULL, 1, '情感', 2, 0, NULL);
INSERT INTO `scale_question` VALUES (29, 3, 'AD8_Q3', '重复相同的问题、故事或陈述', 1, 'option', NULL, 1, '记忆', 3, 0, NULL);
INSERT INTO `scale_question` VALUES (30, 3, 'AD8_Q4', '在学习使用工具、设备或小器具上有困难', 1, 'option', NULL, 1, '学习能力', 4, 0, NULL);
INSERT INTO `scale_question` VALUES (31, 3, 'AD8_Q5', '忘记正确的月份和年份', 1, 'option', NULL, 1, '定向力', 5, 0, NULL);
INSERT INTO `scale_question` VALUES (32, 3, 'AD8_Q6', '处理复杂的财务上有困难', 1, 'option', NULL, 1, '计算能力', 6, 0, NULL);
INSERT INTO `scale_question` VALUES (33, 3, 'AD8_Q7', '记住约会的时间有困难', 1, 'option', NULL, 1, '记忆', 7, 0, NULL);
INSERT INTO `scale_question` VALUES (34, 3, 'AD8_Q8', '有持续的思考和记忆方面的问题', 1, 'option', NULL, 1, '认知', 8, 0, NULL);
INSERT INTO `scale_question` VALUES (35, 2, 'MOCA_Q1', '请连接以下数字和字母：1-A-2-B-3-C', 1, 'option', NULL, 1, '视空间与执行功能', 1, 0, NULL);
INSERT INTO `scale_question` VALUES (36, 2, 'MOCA_Q2', '请画一个立方体', 1, 'option', NULL, 1, '视空间与执行功能', 2, 0, NULL);
INSERT INTO `scale_question` VALUES (37, 2, 'MOCA_Q3', '请画一个时钟（10点10分）', 1, 'option', NULL, 1, '视空间与执行功能', 3, 0, NULL);
INSERT INTO `scale_question` VALUES (38, 2, 'MOCA_Q4', '这是什么动物？', 1, 'option', NULL, 1, '命名', 4, 0, '{\"imageUrl\":\"https://img.icons8.com/color/480/lion.png\"}');
INSERT INTO `scale_question` VALUES (39, 2, 'MOCA_Q5', '这是什么动物？', 1, 'option', NULL, 1, '命名', 5, 0, '{\"imageUrl\":\"https://img.icons8.com/color/480/rhinoceros.png\"}');
INSERT INTO `scale_question` VALUES (40, 2, 'MOCA_Q6', '请记住以下五个词：脸、天鹅绒、教堂、雏菊、红色（立即回忆）', 2, 'text', '[\"脸\",\"天鹅绒\",\"教堂\",\"雏菊\",\"红色\"]', 5, '即刻记忆', 6, 0, '{\"words\":[\"脸\",\"天鹅绒\",\"教堂\",\"雏菊\",\"红色\"],\"type\":\"immediate_recall\"}');
INSERT INTO `scale_question` VALUES (41, 2, 'MOCA_Q7', '请重复以下数字：2-1-8-5-4', 1, 'option', NULL, 1, '注意力-顺背', 7, 0, NULL);
INSERT INTO `scale_question` VALUES (42, 2, 'MOCA_Q8', '请倒背以下数字：7-4-2', 1, 'option', NULL, 1, '注意力-倒背', 8, 0, NULL);
INSERT INTO `scale_question` VALUES (43, 2, 'MOCA_Q9', '请从100开始，每次减7：100-7=？', 3, 'number', '93', 1, '注意力-计算', 9, 0, NULL);
INSERT INTO `scale_question` VALUES (44, 2, 'MOCA_Q10', '请说出所有以\"发\"字开头的词语（1分钟内说出11个以上）', 1, 'option', NULL, 1, '语言-流畅性', 10, 0, NULL);
INSERT INTO `scale_question` VALUES (45, 2, 'MOCA_Q11', '请重复：我只知道今天他来帮忙', 1, 'option', NULL, 1, '语言-复述', 11, 0, NULL);
INSERT INTO `scale_question` VALUES (46, 2, 'MOCA_Q12', '火车和自行车有什么相似之处？', 3, 'text', NULL, 1, '抽象', 12, 0, '{\"accept\":[\"交通工具\",\"都是交通工具\",\"运输工具\",\"都能运输\"]}');
INSERT INTO `scale_question` VALUES (47, 2, 'MOCA_Q13', '手表和尺子有什么相似之处？', 3, 'text', NULL, 1, '抽象', 13, 0, '{\"accept\":[\"测量工具\",\"都是测量工具\",\"工具\",\"都能测量\"]}');
INSERT INTO `scale_question` VALUES (48, 2, 'MOCA_Q14', '请回忆刚才让您记住的五个词是什么？', 2, 'text', '[\"脸\",\"天鹅绒\",\"教堂\",\"雏菊\",\"红色\"]', 5, '延迟回忆', 14, 0, '{\"words\":[\"脸\",\"天鹅绒\",\"教堂\",\"雏菊\",\"红色\"],\"type\":\"delayed_recall\"}');
INSERT INTO `scale_question` VALUES (49, 2, 'MOCA_Q15', '今天是几号？', 4, 'date', NULL, 1, '定向力-时间', 15, 1, '{\"type\":\"current_date\"}');
INSERT INTO `scale_question` VALUES (50, 2, 'MOCA_Q16', '今天是星期几？', 4, 'weekday', NULL, 1, '定向力-时间', 16, 1, '{\"type\":\"current_weekday\"}');
INSERT INTO `scale_question` VALUES (51, 2, 'MOCA_Q17', '现在是几月份？', 4, 'month', NULL, 1, '定向力-时间', 17, 1, '{\"type\":\"current_month\"}');
INSERT INTO `scale_question` VALUES (52, 2, 'MOCA_Q18', '现在是哪一年？', 4, 'year', NULL, 1, '定向力-时间', 18, 1, '{\"type\":\"current_year\"}');
INSERT INTO `scale_question` VALUES (53, 2, 'MOCA_Q19', '我们现在在哪个城市？', 3, 'text', NULL, 1, '定向力-地点', 19, 0, '{\"accept\":[\"广州\",\"广州市\",\"南宁\",\"南宁市\",\"钦州\",\"钦州市\",\"桂林\",\"桂林市\"]}');
INSERT INTO `scale_question` VALUES (54, 2, 'MOCA_Q20', '我们现在在什么地方？', 1, 'option', NULL, 1, '定向力-地点', 20, 0, NULL);

-- ----------------------------
-- Table structure for sys_admin
-- ----------------------------
DROP TABLE IF EXISTS `sys_admin`;
CREATE TABLE `sys_admin`  (
  `admin_id` bigint NOT NULL AUTO_INCREMENT COMMENT '管理员ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '账号',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '密码(MD5加密)',
  `role` tinyint NOT NULL DEFAULT 1 COMMENT '角色 1-超级管理员 2-普通管理员',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`admin_id`) USING BTREE,
  UNIQUE INDEX `username`(`username` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '管理员表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_admin
-- ----------------------------
INSERT INTO `sys_admin` VALUES (1, 'admin', 'e10adc3949ba59abbe56e057f20f883e', 1, '2026-02-28 13:36:52');
INSERT INTO `sys_admin` VALUES (2, 'susuifei', '4e7188636bd86db1ebafb30c1263803c', 1, '2026-02-28 16:53:32');

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `user_id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `open_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '微信openid',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '手机号',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '密码(MD5加密)',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '姓名',
  `real_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '真实姓名',
  `age` int NULL DEFAULT NULL COMMENT '年龄',
  `birth_date` date NULL DEFAULT NULL COMMENT '出生日期',
  `education_level` tinyint NULL DEFAULT NULL COMMENT '教育程度 1-小学 2-初中 3-高中 4-大专 5-本科 6-研究生',
  `has_family_history` tinyint NULL DEFAULT 0 COMMENT '是否有家族病史 0-否 1-是',
  `symptoms` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '主要症状（逗号分隔）',
  `emergency_contact` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '紧急联系人',
  `emergency_phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '紧急联系电话',
  `chronic_diseases` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '慢性疾病（逗号分隔）',
  `current_medication` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '当前用药',
  `profile_completed` tinyint NULL DEFAULT 0 COMMENT '资料是否完善 0-否 1-是',
  `medical_history` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '病史',
  `is_caregiver` tinyint NULL DEFAULT 0 COMMENT '是否为家属 0-否 1-是',
  `caregiver_id` bigint NULL DEFAULT NULL COMMENT '关联患者ID',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `nick_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '微信昵称',
  `avatar_url` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '微信头像',
  `gender` tinyint NULL DEFAULT NULL COMMENT '性别（1男/2女/0未知）',
  PRIMARY KEY (`user_id`) USING BTREE,
  UNIQUE INDEX `open_id`(`open_id` ASC) USING BTREE,
  UNIQUE INDEX `phone`(`phone` ASC) USING BTREE,
  INDEX `caregiver_id`(`caregiver_id` ASC) USING BTREE,
  CONSTRAINT `sys_user_ibfk_1` FOREIGN KEY (`caregiver_id`) REFERENCES `sys_user` (`user_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 'ogode1_uwJK8hhAyYNvDK9wWDPcs', '18897684121', NULL, NULL, '苏穗妃', 19, '2006-10-08', 5, 1, '记忆力下降,定向障碍', '张小明', '13800138000', '高血压,糖尿病', '降压药（每日一次）', 1, NULL, 0, NULL, '2026-01-29 16:02:43', '2026-02-10 13:01:32', '小年', 'http://tmp/158ae0B5l14R3cf69db1c802847d8d90316b47acadc6.jpeg', 0);
INSERT INTO `sys_user` VALUES (2, 'test_caregiver_openid', '13900139000', NULL, '张小明', '张小明', 35, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 1, NULL, 1, NULL, '2026-02-10 13:01:49', '2026-02-10 13:01:49', NULL, NULL, 1);
INSERT INTO `sys_user` VALUES (3, 'ogode1-c1FvlopuZkQbnp7-T3drs', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, NULL, 0, NULL, '2026-02-10 19:47:50', '2026-02-10 19:47:49', '六级过了', 'wxfile://tmp_9a379586a4b9d37d632f7446270fc6bd629c5ea6bde514d3.jpg', 0);

-- ----------------------------
-- Table structure for sys_user_token
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_token`;
CREATE TABLE `sys_user_token`  (
  `token_id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL COMMENT '关联用户ID',
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '登录令牌',
  `expire_time` datetime NOT NULL COMMENT '过期时间',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`token_id`) USING BTREE,
  UNIQUE INDEX `token`(`token` ASC) USING BTREE,
  INDEX `user_id`(`user_id` ASC) USING BTREE,
  CONSTRAINT `sys_user_token_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `sys_user` (`user_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户登录令牌表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user_token
-- ----------------------------

-- ----------------------------
-- Table structure for system_notification
-- ----------------------------
DROP TABLE IF EXISTS `system_notification`;
CREATE TABLE `system_notification`  (
  `notification_id` bigint NOT NULL AUTO_INCREMENT COMMENT '通知ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `type` tinyint NULL DEFAULT NULL COMMENT '类型 1-绑定请求 2-测试提醒 3-异常提醒 4-系统通知',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '内容',
  `related_id` bigint NULL DEFAULT NULL COMMENT '关联ID（如relation_id）',
  `is_read` tinyint NULL DEFAULT 0 COMMENT '是否已读 0-未读 1-已读',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`notification_id`) USING BTREE,
  INDEX `idx_user`(`user_id` ASC) USING BTREE,
  CONSTRAINT `fk_notification_user` FOREIGN KEY (`user_id`) REFERENCES `sys_user` (`user_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '系统通知表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of system_notification
-- ----------------------------
INSERT INTO `system_notification` VALUES (1, 1, 1, '家属绑定请求', '张小明请求成为您的家属监护人', 1, 1, '2026-02-10 13:02:05');
INSERT INTO `system_notification` VALUES (2, 1, 1, '家属绑定请求', '六级过了 请求成为您的子女监护人', 2, 0, '2026-02-10 20:26:40');
INSERT INTO `system_notification` VALUES (3, 3, 4, '绑定成功', '苏穗妃 已同意您的绑定请求', 2, 1, '2026-02-10 20:27:21');

-- ----------------------------
-- Table structure for test_record
-- ----------------------------
DROP TABLE IF EXISTS `test_record`;
CREATE TABLE `test_record`  (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `scale_id` bigint NOT NULL COMMENT '量表ID',
  `total_score` int NULL DEFAULT 0 COMMENT '总分',
  `dimension_scores` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '各维度得分(JSON格式)',
  `assessment_level` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '评估等级',
  `assessment_result` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '评估报告',
  `suggestion` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '建议',
  `test_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '测试时间',
  `test_duration` int NULL DEFAULT NULL COMMENT '测试时长(秒)',
  PRIMARY KEY (`record_id`) USING BTREE,
  INDEX `user_id`(`user_id` ASC) USING BTREE,
  INDEX `scale_id`(`scale_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户测试记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of test_record
-- ----------------------------
INSERT INTO `test_record` VALUES (1, 1, 3, 5, '{\"认知\":1,\"执行功能\":1,\"情感\":0,\"定向力\":1,\"记忆\":0,\"学习能力\":1,\"计算能力\":1}', '异常', '存在认知功能下降迹象。', '建议完善MMSE/MoCA评估，必要时神经内科就诊。', '2026-02-09 21:09:03', NULL);
INSERT INTO `test_record` VALUES (2, 1, 3, 5, '{\"认知\":1,\"执行功能\":1,\"情感\":0,\"定向力\":1,\"记忆\":0,\"学习能力\":1,\"计算能力\":1}', '异常', '存在认知功能下降迹象。', '建议完善MMSE/MoCA评估，必要时神经内科就诊。', '2026-02-09 21:57:17', NULL);
INSERT INTO `test_record` VALUES (3, 1, 1, 10, '{\"延迟回忆\":0,\"注意力和计算力\":3,\"定向力-地点\":1,\"即刻记忆\":0,\"语言-复述\":1,\"定向力-时间\":3,\"语言-命名\":2}', '中度', '中度认知功能障碍。', '建议神经内科就诊，完善头颅MRI等检查。', '2026-02-09 22:43:14', NULL);
INSERT INTO `test_record` VALUES (4, 1, 1, 16, '{\"延迟回忆\":0,\"注意力和计算力\":5,\"定向力-地点\":4,\"即刻记忆\":0,\"语言-复述\":1,\"定向力-时间\":4,\"语言-命名\":2}', '中度', '中度认知功能障碍。', '建议神经内科就诊，完善头颅MRI等检查。', '2026-02-09 23:03:30', NULL);
INSERT INTO `test_record` VALUES (5, 1, 2, 25, '{\"延迟回忆\":5,\"注意力-顺背\":1,\"抽象\":0,\"视空间与执行功能\":3,\"注意力-倒背\":1,\"命名\":2,\"语言-流畅性\":0,\"即刻记忆\":5,\"语言-复述\":1,\"定向力-地点\":2,\"定向力-时间\":4,\"注意力-计算\":1}', '轻度MCI', '轻度认知障碍（MCI）。', '建议定期随访，认知训练。', '2026-02-09 23:18:38', NULL);
INSERT INTO `test_record` VALUES (6, 1, 1, 22, '{\"延迟回忆\":3,\"注意力和计算力\":5,\"定向力-地点\":4,\"即刻记忆\":3,\"语言-复述\":0,\"定向力-时间\":5,\"语言-命名\":2}', '正常', '认知功能正常，无明显衰退迹象。', '保持健康生活方式，定期体检。', '2026-02-10 12:16:52', NULL);
INSERT INTO `test_record` VALUES (7, 1, 3, 4, '{\"认知\":1,\"执行功能\":1,\"情感\":0,\"定向力\":0,\"记忆\":1,\"学习能力\":0,\"计算能力\":1}', '异常', '存在认知功能下降迹象。', '建议完善MMSE/MoCA评估，必要时神经内科就诊。', '2026-02-10 12:18:31', NULL);
INSERT INTO `test_record` VALUES (8, 1, 2, 25, '{\"延迟回忆\":5,\"注意力-顺背\":1,\"抽象\":0,\"视空间与执行功能\":3,\"注意力-倒背\":1,\"命名\":2,\"语言-流畅性\":0,\"即刻记忆\":5,\"语言-复述\":1,\"定向力-地点\":2,\"定向力-时间\":4,\"注意力-计算\":1}', '轻度MCI', '轻度认知障碍（MCI）。', '建议定期随访，认知训练。', '2026-02-10 12:26:54', NULL);

-- ----------------------------
-- Table structure for test_scale
-- ----------------------------
DROP TABLE IF EXISTS `test_scale`;
CREATE TABLE `test_scale`  (
  `scale_id` bigint NOT NULL AUTO_INCREMENT COMMENT '量表ID',
  `scale_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '量表名称',
  `scale_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '量表代码(MMSE/MOCA/AD8)',
  `scale_desc` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '量表描述',
  `total_score` int NULL DEFAULT NULL COMMENT '总分',
  `pass_score` int NULL DEFAULT NULL COMMENT '及格分',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`scale_id`) USING BTREE,
  UNIQUE INDEX `scale_code`(`scale_code` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '认知测试量表表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of test_scale
-- ----------------------------
INSERT INTO `test_scale` VALUES (1, 'MMSE简易精神状态检查', 'MMSE', '简易精神状态检查（Mini-Mental State Examination）是最常用的认知功能筛查工具，包含定向力、记忆力、注意力和计算力、回忆能力、语言能力五个维度，总分30分。', 24, 27, '2026-02-09 13:46:50');
INSERT INTO `test_scale` VALUES (2, 'MoCA蒙特利尔认知评估', 'MOCA', '蒙特利尔认知评估（Montreal Cognitive Assessment）用于筛查轻度认知障碍，覆盖视空间与执行功能、命名、记忆、注意力、语言、抽象、延迟回忆、定向力八个认知领域，总分30分。', 30, 26, '2026-02-09 13:46:50');
INSERT INTO `test_scale` VALUES (3, 'AD8阿尔茨海默病8题筛查', 'AD8', 'AD8是一个快速筛查工具，通过8个问题评估认知功能变化，每题1分，总分8分，≥2分提示需进一步评估。', 8, 2, '2026-02-09 13:46:50');

-- ----------------------------
-- Table structure for user_answer_record
-- ----------------------------
DROP TABLE IF EXISTS `user_answer_record`;
CREATE TABLE `user_answer_record`  (
  `answer_id` bigint NOT NULL AUTO_INCREMENT COMMENT '答题ID',
  `record_id` bigint NOT NULL COMMENT '关联测试记录ID',
  `question_id` bigint NOT NULL COMMENT '关联题目ID',
  `user_answer` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '用户答案',
  `is_correct` tinyint NULL DEFAULT 0 COMMENT '是否正确',
  `get_score` int NULL DEFAULT 0 COMMENT '该题得分',
  `answer_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '答题时间',
  PRIMARY KEY (`answer_id`) USING BTREE,
  INDEX `record_id`(`record_id` ASC) USING BTREE,
  INDEX `question_id`(`question_id` ASC) USING BTREE,
  CONSTRAINT `fk_answer_question` FOREIGN KEY (`question_id`) REFERENCES `scale_question` (`question_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_answer_record` FOREIGN KEY (`record_id`) REFERENCES `test_record` (`record_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 125 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户答题详情表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_answer_record
-- ----------------------------
INSERT INTO `user_answer_record` VALUES (1, 1, 27, 'yes', 1, 1, '2026-02-09 21:09:03');
INSERT INTO `user_answer_record` VALUES (2, 1, 28, 'no', 0, 0, '2026-02-09 21:09:03');
INSERT INTO `user_answer_record` VALUES (3, 1, 29, 'no', 0, 0, '2026-02-09 21:09:03');
INSERT INTO `user_answer_record` VALUES (4, 1, 30, 'yes', 1, 1, '2026-02-09 21:09:03');
INSERT INTO `user_answer_record` VALUES (5, 1, 31, 'yes', 1, 1, '2026-02-09 21:09:03');
INSERT INTO `user_answer_record` VALUES (6, 1, 32, 'yes', 1, 1, '2026-02-09 21:09:03');
INSERT INTO `user_answer_record` VALUES (7, 1, 33, 'no', 0, 0, '2026-02-09 21:09:03');
INSERT INTO `user_answer_record` VALUES (8, 1, 34, 'yes', 1, 1, '2026-02-09 21:09:03');
INSERT INTO `user_answer_record` VALUES (9, 2, 27, 'yes', 1, 1, '2026-02-09 21:57:17');
INSERT INTO `user_answer_record` VALUES (10, 2, 28, 'no', 0, 0, '2026-02-09 21:57:17');
INSERT INTO `user_answer_record` VALUES (11, 2, 29, 'no', 0, 0, '2026-02-09 21:57:17');
INSERT INTO `user_answer_record` VALUES (12, 2, 30, 'yes', 1, 1, '2026-02-09 21:57:17');
INSERT INTO `user_answer_record` VALUES (13, 2, 31, 'yes', 1, 1, '2026-02-09 21:57:17');
INSERT INTO `user_answer_record` VALUES (14, 2, 32, 'yes', 1, 1, '2026-02-09 21:57:17');
INSERT INTO `user_answer_record` VALUES (15, 2, 33, 'no', 0, 0, '2026-02-09 21:57:17');
INSERT INTO `user_answer_record` VALUES (16, 2, 34, 'yes', 1, 1, '2026-02-09 21:57:17');
INSERT INTO `user_answer_record` VALUES (17, 3, 1, '2026', 1, 1, '2026-02-09 22:43:14');
INSERT INTO `user_answer_record` VALUES (18, 3, 2, '春季', 0, 0, '2026-02-09 22:43:14');
INSERT INTO `user_answer_record` VALUES (19, 3, 3, '2', 1, 1, '2026-02-09 22:43:14');
INSERT INTO `user_answer_record` VALUES (20, 3, 4, '9', 1, 1, '2026-02-09 22:43:14');
INSERT INTO `user_answer_record` VALUES (21, 3, 5, '星期二', 0, 0, '2026-02-09 22:43:14');
INSERT INTO `user_answer_record` VALUES (22, 3, 6, 'china', 1, 1, '2026-02-09 22:43:14');
INSERT INTO `user_answer_record` VALUES (23, 3, 7, '广西', 0, 0, '2026-02-09 22:43:14');
INSERT INTO `user_answer_record` VALUES (24, 3, 8, '钦州', 0, 0, '2026-02-09 22:43:14');
INSERT INTO `user_answer_record` VALUES (25, 3, 9, 'home', 0, 0, '2026-02-09 22:43:14');
INSERT INTO `user_answer_record` VALUES (26, 3, 10, '2楼', 0, 0, '2026-02-09 22:43:14');
INSERT INTO `user_answer_record` VALUES (27, 3, 11, '苹果，桌子，硬币', 0, 0, '2026-02-09 22:43:14');
INSERT INTO `user_answer_record` VALUES (28, 3, 12, '93', 1, 1, '2026-02-09 22:43:14');
INSERT INTO `user_answer_record` VALUES (29, 3, 13, '90', 0, 0, '2026-02-09 22:43:14');
INSERT INTO `user_answer_record` VALUES (30, 3, 14, '79', 1, 1, '2026-02-09 22:43:14');
INSERT INTO `user_answer_record` VALUES (31, 3, 15, '72', 1, 1, '2026-02-09 22:43:14');
INSERT INTO `user_answer_record` VALUES (32, 3, 16, '69', 0, 0, '2026-02-09 22:43:14');
INSERT INTO `user_answer_record` VALUES (33, 3, 17, '苹果，桌子，硬币', 0, 0, '2026-02-09 22:43:14');
INSERT INTO `user_answer_record` VALUES (34, 3, 18, 'watch', 1, 1, '2026-02-09 22:43:14');
INSERT INTO `user_answer_record` VALUES (35, 3, 19, 'pencil', 1, 1, '2026-02-09 22:43:14');
INSERT INTO `user_answer_record` VALUES (36, 3, 20, 'correct', 1, 1, '2026-02-09 22:43:14');
INSERT INTO `user_answer_record` VALUES (37, 4, 1, '2026', 1, 1, '2026-02-09 23:03:30');
INSERT INTO `user_answer_record` VALUES (38, 4, 2, '春季', 0, 0, '2026-02-09 23:03:30');
INSERT INTO `user_answer_record` VALUES (39, 4, 3, '2', 1, 1, '2026-02-09 23:03:30');
INSERT INTO `user_answer_record` VALUES (40, 4, 4, '9', 1, 1, '2026-02-09 23:03:30');
INSERT INTO `user_answer_record` VALUES (41, 4, 5, '星期一', 1, 1, '2026-02-09 23:03:30');
INSERT INTO `user_answer_record` VALUES (42, 4, 6, 'china', 1, 1, '2026-02-09 23:03:30');
INSERT INTO `user_answer_record` VALUES (43, 4, 7, '广西', 1, 1, '2026-02-09 23:03:30');
INSERT INTO `user_answer_record` VALUES (44, 4, 8, '钦州', 1, 1, '2026-02-09 23:03:30');
INSERT INTO `user_answer_record` VALUES (45, 4, 9, 'home', 0, 0, '2026-02-09 23:03:30');
INSERT INTO `user_answer_record` VALUES (46, 4, 10, '2', 1, 1, '2026-02-09 23:03:30');
INSERT INTO `user_answer_record` VALUES (47, 4, 11, '苹果，桌子，硬币', 0, 0, '2026-02-09 23:03:30');
INSERT INTO `user_answer_record` VALUES (48, 4, 12, '93', 1, 1, '2026-02-09 23:03:30');
INSERT INTO `user_answer_record` VALUES (49, 4, 13, '86', 1, 1, '2026-02-09 23:03:30');
INSERT INTO `user_answer_record` VALUES (50, 4, 14, '79', 1, 1, '2026-02-09 23:03:30');
INSERT INTO `user_answer_record` VALUES (51, 4, 15, '72', 1, 1, '2026-02-09 23:03:30');
INSERT INTO `user_answer_record` VALUES (52, 4, 16, '65', 1, 1, '2026-02-09 23:03:30');
INSERT INTO `user_answer_record` VALUES (53, 4, 17, '苹果，桌子，硬币', 0, 0, '2026-02-09 23:03:30');
INSERT INTO `user_answer_record` VALUES (54, 4, 18, 'watch', 1, 1, '2026-02-09 23:03:30');
INSERT INTO `user_answer_record` VALUES (55, 4, 19, 'pencil', 1, 1, '2026-02-09 23:03:30');
INSERT INTO `user_answer_record` VALUES (56, 4, 20, 'correct', 1, 1, '2026-02-09 23:03:30');
INSERT INTO `user_answer_record` VALUES (57, 5, 35, 'correct', 1, 1, '2026-02-09 23:18:38');
INSERT INTO `user_answer_record` VALUES (58, 5, 36, 'correct', 1, 1, '2026-02-09 23:18:38');
INSERT INTO `user_answer_record` VALUES (59, 5, 37, 'correct', 1, 1, '2026-02-09 23:18:38');
INSERT INTO `user_answer_record` VALUES (60, 5, 38, 'lion', 1, 1, '2026-02-09 23:18:38');
INSERT INTO `user_answer_record` VALUES (61, 5, 39, 'rhinoceros', 1, 1, '2026-02-09 23:18:38');
INSERT INTO `user_answer_record` VALUES (62, 5, 40, '脸，天鹅绒，教堂，雏菊，红色', 1, 5, '2026-02-09 23:18:38');
INSERT INTO `user_answer_record` VALUES (63, 5, 41, 'correct', 1, 1, '2026-02-09 23:18:38');
INSERT INTO `user_answer_record` VALUES (64, 5, 42, 'correct', 1, 1, '2026-02-09 23:18:38');
INSERT INTO `user_answer_record` VALUES (65, 5, 43, '93', 1, 1, '2026-02-09 23:18:38');
INSERT INTO `user_answer_record` VALUES (66, 5, 44, 'incorrect', 0, 0, '2026-02-09 23:18:38');
INSERT INTO `user_answer_record` VALUES (67, 5, 45, 'correct', 1, 1, '2026-02-09 23:18:38');
INSERT INTO `user_answer_record` VALUES (68, 5, 46, '都有轮子', 0, 0, '2026-02-09 23:18:38');
INSERT INTO `user_answer_record` VALUES (69, 5, 47, '都有刻度', 0, 0, '2026-02-09 23:18:38');
INSERT INTO `user_answer_record` VALUES (70, 5, 48, '脸，天鹅绒，雏菊，教堂，红色', 1, 5, '2026-02-09 23:18:38');
INSERT INTO `user_answer_record` VALUES (71, 5, 49, '9', 1, 1, '2026-02-09 23:18:38');
INSERT INTO `user_answer_record` VALUES (72, 5, 50, '星期一', 1, 1, '2026-02-09 23:18:38');
INSERT INTO `user_answer_record` VALUES (73, 5, 51, '2', 1, 1, '2026-02-09 23:18:38');
INSERT INTO `user_answer_record` VALUES (74, 5, 52, '2026', 1, 1, '2026-02-09 23:18:38');
INSERT INTO `user_answer_record` VALUES (75, 5, 53, '钦州', 1, 1, '2026-02-09 23:18:38');
INSERT INTO `user_answer_record` VALUES (76, 5, 54, 'home', 1, 1, '2026-02-09 23:18:38');
INSERT INTO `user_answer_record` VALUES (77, 6, 1, '2026', 1, 1, '2026-02-10 12:16:52');
INSERT INTO `user_answer_record` VALUES (78, 6, 2, '冬季', 1, 1, '2026-02-10 12:16:52');
INSERT INTO `user_answer_record` VALUES (79, 6, 3, '2', 1, 1, '2026-02-10 12:16:52');
INSERT INTO `user_answer_record` VALUES (80, 6, 4, '10', 1, 1, '2026-02-10 12:16:52');
INSERT INTO `user_answer_record` VALUES (81, 6, 5, '星期二', 1, 1, '2026-02-10 12:16:52');
INSERT INTO `user_answer_record` VALUES (82, 6, 6, 'china', 1, 1, '2026-02-10 12:16:52');
INSERT INTO `user_answer_record` VALUES (83, 6, 7, '广西', 1, 1, '2026-02-10 12:16:52');
INSERT INTO `user_answer_record` VALUES (84, 6, 8, '钦州', 1, 1, '2026-02-10 12:16:52');
INSERT INTO `user_answer_record` VALUES (85, 6, 9, 'home', 0, 0, '2026-02-10 12:16:52');
INSERT INTO `user_answer_record` VALUES (86, 6, 10, '2', 1, 1, '2026-02-10 12:16:52');
INSERT INTO `user_answer_record` VALUES (87, 6, 11, '苹果，桌子，硬币', 1, 3, '2026-02-10 12:16:52');
INSERT INTO `user_answer_record` VALUES (88, 6, 12, '93', 1, 1, '2026-02-10 12:16:52');
INSERT INTO `user_answer_record` VALUES (89, 6, 13, '86', 1, 1, '2026-02-10 12:16:52');
INSERT INTO `user_answer_record` VALUES (90, 6, 14, '79', 1, 1, '2026-02-10 12:16:52');
INSERT INTO `user_answer_record` VALUES (91, 6, 15, '72', 1, 1, '2026-02-10 12:16:52');
INSERT INTO `user_answer_record` VALUES (92, 6, 16, '65', 1, 1, '2026-02-10 12:16:52');
INSERT INTO `user_answer_record` VALUES (93, 6, 17, '苹果，桌子，硬币', 1, 3, '2026-02-10 12:16:52');
INSERT INTO `user_answer_record` VALUES (94, 6, 18, 'watch', 1, 1, '2026-02-10 12:16:52');
INSERT INTO `user_answer_record` VALUES (95, 6, 19, 'pencil', 1, 1, '2026-02-10 12:16:52');
INSERT INTO `user_answer_record` VALUES (96, 6, 20, 'incorrect', 0, 0, '2026-02-10 12:16:52');
INSERT INTO `user_answer_record` VALUES (97, 7, 27, 'yes', 1, 1, '2026-02-10 12:18:31');
INSERT INTO `user_answer_record` VALUES (98, 7, 28, 'no', 0, 0, '2026-02-10 12:18:31');
INSERT INTO `user_answer_record` VALUES (99, 7, 29, 'yes', 1, 1, '2026-02-10 12:18:31');
INSERT INTO `user_answer_record` VALUES (100, 7, 30, 'no', 0, 0, '2026-02-10 12:18:31');
INSERT INTO `user_answer_record` VALUES (101, 7, 31, 'no', 0, 0, '2026-02-10 12:18:31');
INSERT INTO `user_answer_record` VALUES (102, 7, 32, 'yes', 1, 1, '2026-02-10 12:18:31');
INSERT INTO `user_answer_record` VALUES (103, 7, 33, 'no', 0, 0, '2026-02-10 12:18:31');
INSERT INTO `user_answer_record` VALUES (104, 7, 34, 'yes', 1, 1, '2026-02-10 12:18:31');
INSERT INTO `user_answer_record` VALUES (105, 8, 35, 'correct', 1, 1, '2026-02-10 12:26:54');
INSERT INTO `user_answer_record` VALUES (106, 8, 36, 'correct', 1, 1, '2026-02-10 12:26:54');
INSERT INTO `user_answer_record` VALUES (107, 8, 37, 'correct', 1, 1, '2026-02-10 12:26:54');
INSERT INTO `user_answer_record` VALUES (108, 8, 38, 'lion', 1, 1, '2026-02-10 12:26:54');
INSERT INTO `user_answer_record` VALUES (109, 8, 39, 'rhinoceros', 1, 1, '2026-02-10 12:26:54');
INSERT INTO `user_answer_record` VALUES (110, 8, 40, '脸，天鹅绒，红色，雏菊，教堂', 1, 5, '2026-02-10 12:26:54');
INSERT INTO `user_answer_record` VALUES (111, 8, 41, 'correct', 1, 1, '2026-02-10 12:26:54');
INSERT INTO `user_answer_record` VALUES (112, 8, 42, 'correct', 1, 1, '2026-02-10 12:26:54');
INSERT INTO `user_answer_record` VALUES (113, 8, 43, '93', 1, 1, '2026-02-10 12:26:54');
INSERT INTO `user_answer_record` VALUES (114, 8, 44, 'incorrect', 0, 0, '2026-02-10 12:26:54');
INSERT INTO `user_answer_record` VALUES (115, 8, 45, 'correct', 1, 1, '2026-02-10 12:26:54');
INSERT INTO `user_answer_record` VALUES (116, 8, 46, '都能搭人', 0, 0, '2026-02-10 12:26:54');
INSERT INTO `user_answer_record` VALUES (117, 8, 47, '都有数字', 0, 0, '2026-02-10 12:26:54');
INSERT INTO `user_answer_record` VALUES (118, 8, 48, '脸，红色，雏菊，教堂 ，天鹅绒', 1, 5, '2026-02-10 12:26:54');
INSERT INTO `user_answer_record` VALUES (119, 8, 49, '10', 1, 1, '2026-02-10 12:26:54');
INSERT INTO `user_answer_record` VALUES (120, 8, 50, '星期二', 1, 1, '2026-02-10 12:26:54');
INSERT INTO `user_answer_record` VALUES (121, 8, 51, '2', 1, 1, '2026-02-10 12:26:54');
INSERT INTO `user_answer_record` VALUES (122, 8, 52, '2026', 1, 1, '2026-02-10 12:26:54');
INSERT INTO `user_answer_record` VALUES (123, 8, 53, '钦州', 1, 1, '2026-02-10 12:26:54');
INSERT INTO `user_answer_record` VALUES (124, 8, 54, 'home', 1, 1, '2026-02-10 12:26:54');

SET FOREIGN_KEY_CHECKS = 1;
