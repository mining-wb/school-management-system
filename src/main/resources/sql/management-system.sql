/*
 Navicat Premium Dump SQL

 Source Server         : 实训
 Source Server Type    : MySQL
 Source Server Version : 80041 (8.0.41)
 Source Host           : localhost:3306
 Source Schema         : management-system

 Target Server Type    : MySQL
 Target Server Version : 80041 (8.0.41)
 File Encoding         : 65001

 Date: 07/07/2025 08:12:23
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for audit_log
-- ----------------------------
DROP TABLE IF EXISTS `audit_log`;
CREATE TABLE `audit_log`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户ID',
  `username` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '用户名',
  `operation_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '操作类型',
  `operation_desc` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '操作描述',
  `resource_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '资源类型',
  `resource_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '资源ID',
  `resource_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '资源名称',
  `before_data` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '操作前数据',
  `after_data` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '操作后数据',
  `ip_address` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'IP地址',
  `user_agent` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '用户代理',
  `request_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '请求URL',
  `request_method` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '请求方法',
  `request_params` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '请求参数',
  `response_status` int NULL DEFAULT NULL COMMENT '响应状态码',
  `response_time` bigint NULL DEFAULT NULL COMMENT '响应时间（毫秒）',
  `operation_result` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '操作结果',
  `error_message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '错误信息',
  `session_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '会话ID',
  `module_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '模块名称',
  `permission_code` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '权限编码',
  `role_id` bigint NULL DEFAULT NULL COMMENT '角色ID',
  `role_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '角色名称',
  `operation_time` datetime NULL DEFAULT NULL COMMENT '操作时间',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_operation_type`(`operation_type` ASC) USING BTREE,
  INDEX `idx_resource_type`(`resource_type` ASC) USING BTREE,
  INDEX `idx_operation_time`(`operation_time` ASC) USING BTREE,
  INDEX `idx_ip_address`(`ip_address` ASC) USING BTREE,
  INDEX `idx_permission_code`(`permission_code` ASC) USING BTREE,
  INDEX `idx_audit_log_composite`(`user_id` ASC, `operation_time` ASC) USING BTREE,
  INDEX `idx_audit_log_permission`(`permission_code` ASC, `operation_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '审计日志表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of audit_log
-- ----------------------------

-- ----------------------------
-- Table structure for config
-- ----------------------------
DROP TABLE IF EXISTS `config`;
CREATE TABLE `config`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '配置参数值',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '配置文件' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of config
-- ----------------------------
INSERT INTO `config` VALUES (1, 'picture1', 'http://192.168.197.40:8080/management-system/upload/picture1.jpg');
INSERT INTO `config` VALUES (2, 'picture2', 'http://192.168.197.40:8080/management-system/upload/picture2.jpg');
INSERT INTO `config` VALUES (3, 'picture3', 'http://192.168.197.40:8080/management-system/upload/picture3.jpg');
INSERT INTO `config` VALUES (6, 'homepage', NULL);

-- ----------------------------
-- Table structure for discusskechengxinxi
-- ----------------------------
DROP TABLE IF EXISTS `discusskechengxinxi`;
CREATE TABLE `discusskechengxinxi`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint NOT NULL COMMENT '关联表id',
  `userid` bigint NOT NULL COMMENT '用户id',
  `nickname` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `content` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '评论内容',
  `reply` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '回复内容',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1618458012755 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '课程信息评论表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of discusskechengxinxi
-- ----------------------------
INSERT INTO `discusskechengxinxi` VALUES (131, '2025-01-15 11:06:15', 1, 1, '用户名1', '评论内容1', '回复内容1');
INSERT INTO `discusskechengxinxi` VALUES (132, '2025-01-15 11:06:15', 2, 2, '用户名2', '评论内容2', '回复内容2');
INSERT INTO `discusskechengxinxi` VALUES (133, '2025-01-15 11:06:15', 3, 3, '用户名3', '评论内容3', '回复内容3');
INSERT INTO `discusskechengxinxi` VALUES (134, '2025-01-15 11:06:15', 4, 4, '用户名4', '评论内容4', '回复内容4');
INSERT INTO `discusskechengxinxi` VALUES (135, '2025-01-15 11:06:15', 5, 5, '用户名5', '评论内容5', '回复内容5');
INSERT INTO `discusskechengxinxi` VALUES (136, '2025-01-15 11:06:15', 6, 6, '用户名6', '评论内容6', '回复内容6');
INSERT INTO `discusskechengxinxi` VALUES (1618458012754, '2025-01-15 11:40:11', 31, 1618457931834, '001', '登录后可以评论 收藏  选课等操作  未登录状态进入课程详情页  会自动跳到登录界面', '这里可以回复学生的评论');

-- ----------------------------
-- Table structure for discusskechengzuoye
-- ----------------------------
DROP TABLE IF EXISTS `discusskechengzuoye`;
CREATE TABLE `discusskechengzuoye`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint NOT NULL COMMENT '关联表id',
  `userid` bigint NOT NULL COMMENT '用户id',
  `nickname` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `content` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '评论内容',
  `reply` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '回复内容',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 147 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '课程作业评论表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of discusskechengzuoye
-- ----------------------------
INSERT INTO `discusskechengzuoye` VALUES (141, '2025-01-15 11:06:15', 1, 1, '用户名1', '评论内容1', '回复内容1');
INSERT INTO `discusskechengzuoye` VALUES (142, '2025-01-15 11:06:15', 2, 2, '用户名2', '评论内容2', '回复内容2');
INSERT INTO `discusskechengzuoye` VALUES (143, '2025-01-15 11:06:15', 3, 3, '用户名3', '评论内容3', '回复内容3');
INSERT INTO `discusskechengzuoye` VALUES (144, '2025-01-15 11:06:15', 4, 4, '用户名4', '评论内容4', '回复内容4');
INSERT INTO `discusskechengzuoye` VALUES (145, '2025-01-15 11:06:15', 5, 5, '用户名5', '评论内容5', '回复内容5');
INSERT INTO `discusskechengzuoye` VALUES (146, '2025-01-15 11:06:15', 6, 6, '用户名6', '评论内容6', '回复内容6');

-- ----------------------------
-- Table structure for dynamic_permission_rule
-- ----------------------------
DROP TABLE IF EXISTS `dynamic_permission_rule`;
CREATE TABLE `dynamic_permission_rule`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `rule_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '规则名称',
  `rule_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '规则类型',
  `rule_condition` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '规则条件',
  `permission_codes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '权限编码列表',
  `priority` int NULL DEFAULT 0 COMMENT '优先级',
  `enabled` tinyint(1) NULL DEFAULT 1 COMMENT '是否启用',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '规则描述',
  `created_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_rule_type`(`rule_type` ASC) USING BTREE,
  INDEX `idx_enabled`(`enabled` ASC) USING BTREE,
  INDEX `idx_priority`(`priority` ASC) USING BTREE,
  INDEX `idx_dynamic_rule_type_enabled`(`rule_type` ASC, `enabled` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '动态权限规则表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of dynamic_permission_rule
-- ----------------------------
INSERT INTO `dynamic_permission_rule` VALUES (1, '课程进行中权限', 'course_status', '{\"courseStatus\": \"进行中\"}', '[\"course:active:view\", \"course:active:participate\", \"course:active:discuss\"]', 1, 1, '课程进行中时自动分配相关权限', '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `dynamic_permission_rule` VALUES (2, '考试时间权限', 'time_based', '{\"timeSlot\": \"exam_time\"}', '[\"exam:take\", \"exam:submit\"]', 2, 1, '考试时间段内自动分配考试权限', '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `dynamic_permission_rule` VALUES (3, '办公时间权限', 'time_based', '{\"timeSlot\": \"office_hours\"}', '[\"office:consult\", \"office:apply\"]', 3, 1, '办公时间内自动分配咨询权限', '2025-06-26 21:22:23', '2025-06-26 21:22:23');

-- ----------------------------
-- Table structure for exampaper
-- ----------------------------
DROP TABLE IF EXISTS `exampaper`;
CREATE TABLE `exampaper`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '试卷名称',
  `time` int NOT NULL COMMENT '考试时长(分钟)',
  `status` int NOT NULL DEFAULT 0 COMMENT '试卷状态',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1618458379068 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '试卷表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of exampaper
-- ----------------------------
INSERT INTO `exampaper` VALUES (1618457852801, '2025-01-15 11:37:32', 'XX作业客观题', 30, 1);
INSERT INTO `exampaper` VALUES (1618458379067, '2025-01-15 11:46:18', '这里添加新的题库标题', 30, 1);

-- ----------------------------
-- Table structure for examquestion
-- ----------------------------
DROP TABLE IF EXISTS `examquestion`;
CREATE TABLE `examquestion`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `paperid` bigint NOT NULL COMMENT '所属试卷id（外键）',
  `papername` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '试卷名称',
  `questionname` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '试题名称',
  `options` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '选项，json字符串',
  `score` bigint NULL DEFAULT 0 COMMENT '分值',
  `answer` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '正确答案',
  `analysis` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '答案解析',
  `type` bigint NULL DEFAULT 0 COMMENT '试题类型，0：单选题 1：多选题 2：判断题 3：填空题（暂不考虑多项填空）',
  `sequence` bigint NULL DEFAULT 100 COMMENT '试题排序，值越大排越前面',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1618457893684 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '试题表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of examquestion
-- ----------------------------
INSERT INTO `examquestion` VALUES (1618457878494, '2025-01-15 11:37:58', 1618457852801, 'XX作业客观题', '客观题题目', '[]', 50, '111111111111111111111', '1', 3, 1);
INSERT INTO `examquestion` VALUES (1618457893683, '2025-01-15 11:38:13', 1618457852801, 'XX作业客观题', '客观题题目2', '[]', 50, '2222222222222', '2', 3, 2);

-- ----------------------------
-- Table structure for examrecord
-- ----------------------------
DROP TABLE IF EXISTS `examrecord`;
CREATE TABLE `examrecord`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint NOT NULL COMMENT '用户id',
  `username` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `paperid` bigint NOT NULL COMMENT '试卷id（外键）',
  `papername` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '试卷名称',
  `questionid` bigint NOT NULL COMMENT '试题id（外键）',
  `questionname` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '试题名称',
  `options` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '选项，json字符串',
  `score` bigint NULL DEFAULT 0 COMMENT '分值',
  `answer` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '正确答案',
  `analysis` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '答案解析',
  `myscore` bigint NOT NULL DEFAULT 0 COMMENT '试题得分',
  `myanswer` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '考生答案',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1618458152379 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '考试记录表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of examrecord
-- ----------------------------
INSERT INTO `examrecord` VALUES (1618458149343, '2025-01-15 11:42:28', 1618457931834, NULL, 1618457852801, 'XX作业客观题', 1618457878494, '客观题题目', '[]', 50, '111111111111111111111', '1', 0, '这里进行客观题答题');
INSERT INTO `examrecord` VALUES (1618458152378, '2025-01-15 11:42:31', 1618457931834, NULL, 1618457852801, 'XX作业客观题', 1618457893683, '客观题题目2', '[]', 50, '2222222222222', '2', 50, '2222222222222');

-- ----------------------------
-- Table structure for jiaoshi
-- ----------------------------
DROP TABLE IF EXISTS `jiaoshi`;
CREATE TABLE `jiaoshi`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jiaoshigonghao` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '教师工号',
  `mima` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '密码',
  `jiaoshixingming` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '教师姓名',
  `xingbie` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '性别',
  `zhaopian` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '照片',
  `zhicheng` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '职称',
  `lianxidianhua` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '联系电话',
  `jiaoshiyouxiang` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '教师邮箱',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `jiaoshigonghao`(`jiaoshigonghao` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1618458218596 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '教师' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of jiaoshi
-- ----------------------------
INSERT INTO `jiaoshi` VALUES (11, '2025-01-15 11:06:15', '教师1', '123456', '教师姓名1', '女', 'http://192.168.197.40:8080/management-system/upload/jiaoshi_zhaopian1.jpg', '职称1', '13823888881', '773890001@qq.com');
INSERT INTO `jiaoshi` VALUES (12, '2025-01-15 11:06:15', '教师2', '123456', '教师姓名2', '女', 'http://192.168.197.40:8080/management-system/upload/jiaoshi_zhaopian2.jpg', '职称2', '13823888882', '773890002@qq.com');
INSERT INTO `jiaoshi` VALUES (13, '2025-01-15 11:06:15', '教师3', '123456', '教师姓名3', '男', 'http://192.168.197.40:8080/management-system/upload/jiaoshi_zhaopian3.jpg', '职称3', '13823888883', '773890003@qq.com');
INSERT INTO `jiaoshi` VALUES (14, '2025-01-15 11:06:15', '教师4', '123456', '教师姓名4', '男', 'http://192.168.197.40:8080/management-system/upload/jiaoshi_zhaopian4.jpg', '职称4', '13823888884', '773890004@qq.com');
INSERT INTO `jiaoshi` VALUES (15, '2025-01-15 11:06:15', '教师5', '123456', '教师姓名5', '男', 'http://192.168.197.40:8080/management-system/upload/jiaoshi_zhaopian5.jpg', '职称5', '13823888885', '773890005@qq.com');
INSERT INTO `jiaoshi` VALUES (16, '2025-01-15 11:06:15', '教师6', '123456', '教师姓名6', '男', 'http://192.168.197.40:8080/management-system/upload/jiaoshi_zhaopian6.jpg', '职称6', '13823888886', '773890006@qq.com');
INSERT INTO `jiaoshi` VALUES (1618458218595, '2025-01-15 11:43:38', '000', '000', '李老师', NULL, NULL, '助教', '16459878652', '12@265.com');

-- ----------------------------
-- Table structure for kechengxinxi
-- ----------------------------
DROP TABLE IF EXISTS `kechengxinxi`;
CREATE TABLE `kechengxinxi`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `kechengzhangjie` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '课程章节',
  `banjimingcheng` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '班级名称',
  `kechengtupian` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '课程图片',
  `kechengshipin` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '课程视频',
  `kechengxiangqing` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '课程详情',
  `kechengkejian` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '课程课件',
  `jiaoshigonghao` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '教师工号',
  `jiaoshixingming` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '教师姓名',
  `jiaoshiyouxiang` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '教师邮箱',
  `clicktime` datetime NULL DEFAULT NULL COMMENT '最近点击时间',
  `clicknum` int NULL DEFAULT 0 COMMENT '点击次数',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 37 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '课程信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of kechengxinxi
-- ----------------------------
INSERT INTO `kechengxinxi` VALUES (31, '2025-01-15 11:06:15', '课程章节1', '班级名称1', 'http://192.168.197.40:8080/management-system/upload/kechengxinxi_kechengtupian1.jpg', 'http://192.168.197.40:8080/management-system/upload/1618457679300.mp4', '<p><img src=\"http://192.168.197.40:8080/management-system/upload/1618457661297.jpg\"></p>', 'http://192.168.197.40:8080/management-system/upload/1618457667208.docx', '教师1', '教师姓名1', '773890001@qq.com', '2025-07-05 18:42:26', 12);
INSERT INTO `kechengxinxi` VALUES (32, '2025-01-15 11:06:15', '课程章节2', '班级名称2', 'http://192.168.197.40:8080/management-system/upload/kechengxinxi_kechengtupian2.jpg', 'http://192.168.197.40:8080/management-system/upload/1618457707739.mp4', '<p><img src=\"http://192.168.197.40:8080/management-system/upload/1618457722050.jpeg\"></p>', 'http://192.168.197.40:8080/management-system/upload/1618457711548.docx', '教师工号2', '教师姓名2', '773890002@qq.com', '2025-07-05 11:56:00', 7);
INSERT INTO `kechengxinxi` VALUES (33, '2025-01-15 11:06:15', '课程章节3', '班级名称3', 'http://192.168.197.40:8080/management-system/upload/kechengxinxi_kechengtupian3.jpg', '', '课程详情3', '', '教师工号3', '教师姓名3', '773890003@qq.com', '2025-01-15 11:06:15', 3);
INSERT INTO `kechengxinxi` VALUES (34, '2025-01-15 11:06:15', '课程章节4', '班级名称4', 'http://192.168.197.40:8080/management-system/upload/kechengxinxi_kechengtupian4.jpg', '', '课程详情4', '', '教师工号4', '教师姓名4', '773890004@qq.com', '2025-01-15 11:06:15', 4);
INSERT INTO `kechengxinxi` VALUES (35, '2025-01-15 11:06:15', '课程章节5', '班级名称5', 'http://192.168.197.40:8080/management-system/upload/kechengxinxi_kechengtupian5.jpg', '', '课程详情5', '', '教师工号5', '教师姓名5', '773890005@qq.com', '2025-01-15 11:06:15', 5);
INSERT INTO `kechengxinxi` VALUES (36, '2025-01-15 11:06:15', '课程章节6', '班级名称6', 'http://192.168.197.40:8080/management-system/upload/kechengxinxi_kechengtupian6.jpg', '', '课程详情6', '', '教师工号6', '教师姓名6', '773890006@qq.com', '2025-01-15 11:06:15', 6);

-- ----------------------------
-- Table structure for kechengzuoye
-- ----------------------------
DROP TABLE IF EXISTS `kechengzuoye`;
CREATE TABLE `kechengzuoye`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zuoyemingcheng` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '作业名称',
  `kechengzhangjie` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '课程章节',
  `banjimingcheng` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '班级名称',
  `zuoyetupian` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '作业图片',
  `zuoyeyaoqiu` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '作业要求',
  `zhuguantimu` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '主观题目',
  `faburiqi` date NULL DEFAULT NULL COMMENT '发布日期',
  `zuoyefujian` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '作业附件',
  `jiaoshigonghao` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '教师工号',
  `jiaoshixingming` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '教师姓名',
  `jiaoshiyouxiang` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '教师邮箱',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 47 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '课程作业' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of kechengzuoye
-- ----------------------------
INSERT INTO `kechengzuoye` VALUES (41, '2025-01-15 11:06:15', '作业名称1', '课程章节1', '班级名称1', 'http://192.168.197.40:8080/management-system/upload/kechengzuoye_zuoyetupian1.jpg', '作业要求1', '<p>主观题目1</p>', '2025-01-15', 'http://192.168.197.40:8080/management-system/upload/1618457732960.docx', '教师1', '教师姓名1', '773890001@qq.com');
INSERT INTO `kechengzuoye` VALUES (42, '2025-01-15 11:06:15', '作业名称2', '课程章节2', '班级名称2', 'http://192.168.197.40:8080/management-system/upload/kechengzuoye_zuoyetupian2.jpg', '作业要求2', '主观题目2', '2025-01-15', '', '教师工号2', '教师姓名2', '773890002@qq.com');
INSERT INTO `kechengzuoye` VALUES (43, '2025-01-15 11:06:15', '作业名称3', '课程章节3', '班级名称3', 'http://192.168.197.40:8080/management-system/upload/kechengzuoye_zuoyetupian3.jpg', '作业要求3', '主观题目3', '2025-01-15', '', '教师工号3', '教师姓名3', '773890003@qq.com');
INSERT INTO `kechengzuoye` VALUES (44, '2025-01-15 11:06:15', '作业名称4', '课程章节4', '班级名称4', 'http://192.168.197.40:8080/management-system/upload/kechengzuoye_zuoyetupian4.jpg', '作业要求4', '主观题目4', '2025-01-15', '', '教师工号4', '教师姓名4', '773890004@qq.com');
INSERT INTO `kechengzuoye` VALUES (45, '2025-01-15 11:06:15', '作业名称5', '课程章节5', '班级名称5', 'http://192.168.197.40:8080/management-system/upload/kechengzuoye_zuoyetupian5.jpg', '作业要求5', '主观题目5', '2025-01-15', '', '教师工号5', '教师姓名5', '773890005@qq.com');
INSERT INTO `kechengzuoye` VALUES (46, '2025-01-15 11:06:15', '作业名称6', '课程章节6', '班级名称6', 'http://192.168.197.40:8080/management-system/upload/kechengzuoye_zuoyetupian6.jpg', '作业要求6', '主观题目6', '2025-01-15', '', '教师工号6', '教师姓名6', '773890006@qq.com');

-- ----------------------------
-- Table structure for mfa_config
-- ----------------------------
DROP TABLE IF EXISTS `mfa_config`;
CREATE TABLE `mfa_config`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `auth_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '认证类型',
  `enabled` tinyint(1) NULL DEFAULT 0 COMMENT '是否启用',
  `config_data` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '配置数据',
  `created_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_user_auth_type`(`user_id` ASC, `auth_type` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_auth_type`(`auth_type` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '多因素认证配置表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of mfa_config
-- ----------------------------

-- ----------------------------
-- Table structure for mfa_log
-- ----------------------------
DROP TABLE IF EXISTS `mfa_log`;
CREATE TABLE `mfa_log`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `auth_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '认证类型',
  `success` tinyint(1) NULL DEFAULT 0 COMMENT '是否成功',
  `ip_address` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'IP地址',
  `user_agent` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '用户代理',
  `error_message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '错误信息',
  `created_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_auth_type`(`auth_type` ASC) USING BTREE,
  INDEX `idx_success`(`success` ASC) USING BTREE,
  INDEX `idx_created_time`(`created_time` ASC) USING BTREE,
  INDEX `idx_mfa_log_user_time`(`user_id` ASC, `created_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '多因素认证日志表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of mfa_log
-- ----------------------------

-- ----------------------------
-- Table structure for news
-- ----------------------------
DROP TABLE IF EXISTS `news`;
CREATE TABLE `news`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '标题',
  `introduction` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '简介',
  `picture` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '图片',
  `content` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '内容',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1618458562470 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '公告信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of news
-- ----------------------------
INSERT INTO `news` VALUES (121, '2025-01-15 11:06:15', '2025年夏季实训', '关于2025年夏季实训的相关通知', 'http://192.168.197.40:8080/management-system/upload/news_spring2025.jpg', '<p>各位同学：</p><p>2025年夏季实训将于2025年6月25日开始，请各位同学及时抵达。</p>');
INSERT INTO `news` VALUES (122, '2025-01-15 11:06:15', '实训环境安排通知', '关于实训教学及住宿环境安排', 'http://192.168.197.40:8080/management-system/upload/news_picture1.jpg', '<p>各位同学：</p><p>实训环境如图。</p>');
INSERT INTO `news` VALUES (123, '2025-01-15 11:06:15', '教师培训通知', '关于教师教学技能培训的通知', 'http://192.168.197.40:8080/management-system/upload/news_teacher_training.jpg', '<p>各位教师：</p><p>本期培训即将开始</p>');
INSERT INTO `news` VALUES (1618458562469, '2025-01-15 11:49:21', '这里添加新的公告信息', '11111111', 'http://192.168.197.40:8080/management-system/upload/1618458548625.jpg', '<p><img src=\"http://192.168.197.40:8080/management-system/upload/1618458551719.jpg\">等会演示未登录状态的跳转</p>');

-- ----------------------------
-- Table structure for permission
-- ----------------------------
DROP TABLE IF EXISTS `permission`;
CREATE TABLE `permission`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `parent_id` bigint NULL DEFAULT 0 COMMENT '父级权限ID',
  `permission_code` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '权限编码',
  `permission_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '权限名称',
  `permission_description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '权限描述',
  `permission_type` int NULL DEFAULT 1 COMMENT '权限类型：1-菜单权限，2-按钮权限，3-数据权限',
  `url` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '访问路径',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '图标',
  `sort` int NULL DEFAULT 0 COMMENT '排序',
  `status` int NULL DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updatetime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_permission_code`(`permission_code` ASC) USING BTREE,
  INDEX `idx_parent_id`(`parent_id` ASC) USING BTREE,
  INDEX `idx_permission_type`(`permission_type` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 55 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '权限表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of permission
-- ----------------------------
INSERT INTO `permission` VALUES (1, 0, 'system:manage', '系统管理', '系统管理模块', 1, '/system', 'el-icon-setting', 1, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (2, 1, 'user:manage', '用户管理', '用户管理功能', 1, '/system/user', 'el-icon-user', 1, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (3, 1, 'user:add', '新增用户', '新增用户权限', 2, NULL, NULL, 1, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (4, 1, 'user:edit', '编辑用户', '编辑用户权限', 2, NULL, NULL, 2, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (5, 1, 'user:delete', '删除用户', '删除用户权限', 2, NULL, NULL, 3, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (6, 1, 'user:view', '查看用户', '查看用户权限', 2, NULL, NULL, 4, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (7, 1, 'role:manage', '角色管理', '角色管理功能', 1, '/system/role', 'el-icon-s-check', 2, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (8, 7, 'role:add', '新增角色', '新增角色权限', 2, NULL, NULL, 1, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (9, 7, 'role:edit', '编辑角色', '编辑角色权限', 2, NULL, NULL, 2, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (10, 7, 'role:delete', '删除角色', '删除角色权限', 2, NULL, NULL, 3, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (11, 7, 'role:view', '查看角色', '查看角色权限', 2, NULL, NULL, 4, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (12, 7, 'role:assign', '分配权限', '分配角色权限', 2, NULL, NULL, 5, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (13, 1, 'permission:manage', '权限管理', '权限管理功能', 1, '/system/permission', 'el-icon-key', 3, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (14, 13, 'permission:add', '新增权限', '新增权限权限', 2, NULL, NULL, 1, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (15, 13, 'permission:edit', '编辑权限', '编辑权限权限', 2, NULL, NULL, 2, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (16, 13, 'permission:delete', '删除权限', '删除权限权限', 2, NULL, NULL, 3, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (17, 13, 'permission:view', '查看权限', '查看权限权限', 2, NULL, NULL, 4, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (18, 13, 'permission:import', '导入权限', '批量导入权限', 2, NULL, NULL, 5, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (19, 0, 'course:manage', '课程管理', '课程管理模块', 1, '/course', 'el-icon-reading', 2, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (20, 19, 'course:add', '新增课程', '新增课程权限', 2, NULL, NULL, 1, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (21, 19, 'course:edit', '编辑课程', '编辑课程权限', 2, NULL, NULL, 2, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (22, 19, 'course:delete', '删除课程', '删除课程权限', 2, NULL, NULL, 3, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (23, 19, 'course:view', '查看课程', '查看课程权限', 2, NULL, NULL, 4, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (24, 19, 'course:active:view', '查看进行中课程', '查看进行中课程权限', 2, NULL, NULL, 5, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (25, 19, 'course:active:participate', '参与课程', '参与课程权限', 2, NULL, NULL, 6, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (26, 19, 'course:active:discuss', '课程讨论', '课程讨论权限', 2, NULL, NULL, 7, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (27, 0, 'homework:manage', '作业管理', '作业管理模块', 1, '/homework', 'el-icon-edit-outline', 3, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (28, 27, 'homework:add', '新增作业', '新增作业权限', 2, NULL, NULL, 1, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (29, 27, 'homework:edit', '编辑作业', '编辑作业权限', 2, NULL, NULL, 2, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (30, 27, 'homework:delete', '删除作业', '删除作业权限', 2, NULL, NULL, 3, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (31, 27, 'homework:view', '查看作业', '查看作业权限', 2, NULL, NULL, 4, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (32, 27, 'homework:submit', '提交作业', '提交作业权限', 2, NULL, NULL, 5, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (33, 0, 'exam:manage', '考试管理', '考试管理模块', 1, '/exam', 'el-icon-document', 4, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (34, 33, 'exam:add', '新增考试', '新增考试权限', 2, NULL, NULL, 1, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (35, 33, 'exam:edit', '编辑考试', '编辑考试权限', 2, NULL, NULL, 2, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (36, 33, 'exam:delete', '删除考试', '删除考试权限', 2, NULL, NULL, 3, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (37, 33, 'exam:view', '查看考试', '查看考试权限', 2, NULL, NULL, 4, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (38, 33, 'exam:take', '参加考试', '参加考试权限', 2, NULL, NULL, 5, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (39, 33, 'exam:submit', '提交答案', '提交答案权限', 2, NULL, NULL, 6, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (40, 0, 'grade:manage', '成绩管理', '成绩管理模块', 1, '/grade', 'el-icon-trophy', 5, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (41, 40, 'grade:add', '新增成绩', '新增成绩权限', 2, NULL, NULL, 1, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (42, 40, 'grade:edit', '编辑成绩', '编辑成绩权限', 2, NULL, NULL, 2, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (43, 40, 'grade:delete', '删除成绩', '删除成绩权限', 2, NULL, NULL, 3, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (44, 40, 'grade:view', '查看成绩', '查看成绩权限', 2, NULL, NULL, 4, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (45, 0, 'course:select', '选课管理', '选课管理模块', 1, '/course-select', 'el-icon-plus', 6, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (46, 45, 'course:select:add', '选课', '选课权限', 2, NULL, NULL, 1, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (47, 45, 'course:select:cancel', '退课', '退课权限', 2, NULL, NULL, 2, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (48, 45, 'course:select:view', '查看选课', '查看选课权限', 2, NULL, NULL, 3, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (49, 0, 'audit:manage', '审计日志', '审计日志模块', 1, '/audit', 'el-icon-document-copy', 7, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (50, 49, 'audit:view', '查看日志', '查看审计日志权限', 2, NULL, NULL, 1, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (51, 49, 'audit:export', '导出日志', '导出审计日志权限', 2, NULL, NULL, 2, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (52, 0, 'office:manage', '办公管理', '办公管理模块', 1, '/office', 'el-icon-office-building', 8, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (53, 52, 'office:consult', '咨询', '咨询权限', 2, NULL, NULL, 1, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (54, 52, 'office:apply', '申请', '申请权限', 2, NULL, NULL, 2, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (55, 0, 'comment:manage', '评论管理', '评论管理模块', 1, '/comment', 'el-icon-chat-round', 9, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (56, 55, 'comment:add', '新增评论', '新增评论权限', 2, NULL, NULL, 1, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (57, 55, 'comment:edit', '编辑评论', '编辑评论权限', 2, NULL, NULL, 2, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (58, 55, 'comment:delete', '删除评论', '删除评论权限', 2, NULL, NULL, 3, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (59, 55, 'comment:view', '查看评论', '查看评论权限', 2, NULL, NULL, 4, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (60, 55, 'comment:reply', '回复评论', '回复评论权限', 2, NULL, NULL, 5, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (61, 0, 'teacher:manage', '教师管理', '教师管理模块', 1, '/teacher', 'el-icon-user', 10, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (62, 61, 'teacher:add', '新增教师', '新增教师权限', 2, NULL, NULL, 1, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (63, 61, 'teacher:edit', '编辑教师', '编辑教师权限', 2, NULL, NULL, 2, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (64, 61, 'teacher:delete', '删除教师', '删除教师权限', 2, NULL, NULL, 3, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (65, 61, 'teacher:view', '查看教师', '查看教师权限', 2, NULL, NULL, 4, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (66, 0, 'student:manage', '学生管理', '学生管理模块', 1, '/student', 'el-icon-user', 11, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (67, 66, 'student:add', '新增学生', '新增学生权限', 2, NULL, NULL, 1, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (68, 66, 'student:edit', '编辑学生', '编辑学生权限', 2, NULL, NULL, 2, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (69, 66, 'student:delete', '删除学生', '删除学生权限', 2, NULL, NULL, 3, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (70, 66, 'student:view', '查看学生', '查看学生权限', 2, NULL, NULL, 4, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (71, 0, 'question:manage', '试题管理', '试题管理模块', 1, '/question', 'el-icon-edit', 12, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (72, 71, 'question:add', '新增试题', '新增试题权限', 2, NULL, NULL, 1, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (73, 71, 'question:edit', '编辑试题', '编辑试题权限', 2, NULL, NULL, 2, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (74, 71, 'question:delete', '删除试题', '删除试题权限', 2, NULL, NULL, 3, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (75, 71, 'question:view', '查看试题', '查看试题权限', 2, NULL, NULL, 4, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (76, 0, 'news:manage', '公告管理', '公告管理模块', 1, '/news', 'el-icon-bell', 13, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (77, 76, 'news:add', '新增公告', '新增公告权限', 2, NULL, NULL, 1, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (78, 76, 'news:edit', '编辑公告', '编辑公告权限', 2, NULL, NULL, 2, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (79, 76, 'news:delete', '删除公告', '删除公告权限', 2, NULL, NULL, 3, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (80, 76, 'news:view', '查看公告', '查看公告权限', 2, NULL, NULL, 4, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (81, 0, 'config:manage', '系统配置', '系统配置管理模块', 1, '/config', 'el-icon-setting', 14, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (82, 81, 'config:edit', '编辑配置', '编辑系统配置权限', 2, NULL, NULL, 1, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (83, 81, 'config:view', '查看配置', '查看系统配置权限', 2, NULL, NULL, 2, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (84, 0, 'storeup:manage', '收藏管理', '收藏管理模块', 1, '/storeup', 'el-icon-star-off', 15, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (85, 84, 'storeup:add', '收藏', '收藏权限', 2, NULL, NULL, 1, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (86, 84, 'storeup:delete', '删除收藏', '删除收藏权限', 2, NULL, NULL, 2, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (87, 84, 'storeup:view', '查看收藏', '查看收藏权限', 2, NULL, NULL, 3, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (88, 0, 'data:manage', '数据分析', '数据分析模块', 1, '/data', 'el-icon-data-analysis', 16, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (89, 88, 'data:view', '查看数据', '查看数据权限', 2, NULL, NULL, 1, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (90, 88, 'data:analyze', '分析数据', '分析数据权限', 2, NULL, NULL, 2, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `permission` VALUES (91, 88, 'data:export', '导出数据', '导出数据权限', 2, NULL, NULL, 3, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');

-- ----------------------------
-- Table structure for permission_cache_config
-- ----------------------------
DROP TABLE IF EXISTS `permission_cache_config`;
CREATE TABLE `permission_cache_config`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `cache_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '缓存键',
  `cache_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '缓存类型',
  `expire_time` int NULL DEFAULT 1800 COMMENT '过期时间（秒）',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '描述',
  `created_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_cache_key`(`cache_key` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '权限缓存配置表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of permission_cache_config
-- ----------------------------
INSERT INTO `permission_cache_config` VALUES (1, 'user_permissions', 'user_permissions', 1800, '用户权限缓存', '2025-06-26 21:22:23');
INSERT INTO `permission_cache_config` VALUES (2, 'role_permissions', 'role_permissions', 1800, '角色权限缓存', '2025-06-26 21:22:23');
INSERT INTO `permission_cache_config` VALUES (3, 'permission_tree', 'permission_tree', 3600, '权限树缓存', '2025-06-26 21:22:23');
INSERT INTO `permission_cache_config` VALUES (4, 'user_permission_check', 'permission_check', 600, '用户权限检查缓存', '2025-06-26 21:22:23');

-- ----------------------------
-- Table structure for role
-- ----------------------------
DROP TABLE IF EXISTS `role`;
CREATE TABLE `role`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `role_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色编码',
  `role_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色名称',
  `role_description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '角色描述',
  `role_type` int NULL DEFAULT 2 COMMENT '角色类型：1-系统角色，2-自定义角色',
  `status` int NULL DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
  `sort` int NULL DEFAULT 0 COMMENT '排序',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updatetime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_role_code`(`role_code` ASC) USING BTREE,
  INDEX `idx_role_type`(`role_type` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of role
-- ----------------------------
INSERT INTO `role` VALUES (1, 'SUPER_ADMIN', '超级管理员', '系统超级管理员，拥有所有权限', 1, 1, 1, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `role` VALUES (2, 'SYSTEM_ADMIN', '系统管理员', '系统管理员，负责系统配置和用户管理', 1, 1, 2, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `role` VALUES (3, 'DEPT_ADMIN', '院系管理员', '院系管理员，负责院系内用户和课程管理', 1, 1, 3, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `role` VALUES (4, 'TEACHER', '教师', '教师角色，负责课程教学和作业管理', 1, 1, 4, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `role` VALUES (5, 'STUDENT', '学生', '学生角色，可以选课、提交作业、参加考试', 1, 1, 5, '2025-06-26 21:22:23', '2025-06-26 21:22:23');
INSERT INTO `role` VALUES (6, 'GUEST', '访客', '访客角色，只能查看公开信息', 1, 1, 6, '2025-06-26 21:22:23', '2025-06-26 21:22:23');

-- ----------------------------
-- Table structure for role_permission
-- ----------------------------
DROP TABLE IF EXISTS `role_permission`;
CREATE TABLE `role_permission`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `permission_id` bigint NOT NULL COMMENT '权限ID',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_role_permission`(`role_id` ASC, `permission_id` ASC) USING BTREE,
  INDEX `idx_role_id`(`role_id` ASC) USING BTREE,
  INDEX `idx_permission_id`(`permission_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 150 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色权限关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of role_permission
-- ----------------------------
INSERT INTO `role_permission` VALUES (1, 1, 1, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (2, 1, 2, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (3, 1, 3, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (4, 1, 4, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (5, 1, 5, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (6, 1, 6, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (7, 1, 7, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (8, 1, 8, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (9, 1, 9, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (10, 1, 10, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (11, 1, 11, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (12, 1, 12, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (13, 1, 13, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (14, 1, 14, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (15, 1, 15, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (16, 1, 16, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (17, 1, 17, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (18, 1, 18, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (19, 1, 19, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (20, 1, 20, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (21, 1, 21, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (22, 1, 22, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (23, 1, 23, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (24, 1, 24, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (25, 1, 25, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (26, 1, 26, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (27, 1, 27, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (28, 1, 28, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (29, 1, 29, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (30, 1, 30, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (31, 1, 31, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (32, 1, 32, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (33, 1, 33, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (34, 1, 34, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (35, 1, 35, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (36, 1, 36, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (37, 1, 37, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (38, 1, 38, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (39, 1, 39, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (40, 1, 40, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (41, 1, 41, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (42, 1, 42, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (43, 1, 43, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (44, 1, 44, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (45, 1, 45, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (46, 1, 46, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (47, 1, 47, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (48, 1, 48, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (49, 1, 49, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (50, 1, 50, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (51, 1, 51, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (52, 1, 52, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (53, 1, 53, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (54, 1, 54, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (64, 2, 51, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (65, 2, 49, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (66, 2, 50, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (67, 2, 1, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (71, 3, 26, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (72, 3, 25, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (73, 3, 24, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (74, 3, 20, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (75, 3, 22, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (76, 3, 21, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (77, 3, 19, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (78, 3, 45, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (79, 3, 46, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (80, 3, 47, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (81, 3, 48, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (82, 3, 23, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (83, 3, 34, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (84, 3, 36, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (85, 3, 35, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (86, 3, 33, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (87, 3, 39, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (88, 3, 38, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (89, 3, 37, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (90, 3, 41, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (91, 3, 43, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (92, 3, 42, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (93, 3, 40, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (94, 3, 44, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (95, 3, 28, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (96, 3, 30, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (97, 3, 29, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (98, 3, 27, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (99, 3, 32, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (100, 3, 31, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (102, 4, 26, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (103, 4, 25, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (104, 4, 24, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (105, 4, 20, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (106, 4, 22, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (107, 4, 21, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (108, 4, 19, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (109, 4, 45, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (110, 4, 46, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (111, 4, 47, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (112, 4, 48, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (113, 4, 23, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (114, 4, 34, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (115, 4, 36, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (116, 4, 35, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (117, 4, 33, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (118, 4, 39, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (119, 4, 38, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (120, 4, 37, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (121, 4, 41, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (122, 4, 43, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (123, 4, 42, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (124, 4, 40, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (125, 4, 44, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (126, 4, 28, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (127, 4, 30, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (128, 4, 29, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (129, 4, 27, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (130, 4, 32, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (131, 4, 31, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (133, 5, 46, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (134, 5, 47, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (135, 5, 48, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (136, 5, 39, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (137, 5, 38, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (138, 5, 44, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (139, 5, 32, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (140, 6, 50, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (141, 6, 24, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (142, 6, 48, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (143, 6, 23, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (144, 6, 37, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (145, 6, 44, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (146, 6, 31, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (147, 6, 17, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (148, 6, 11, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (149, 6, 6, '2025-06-26 21:22:23');
-- 超级管理员 拥有所有新权限
INSERT INTO `role_permission` VALUES (150, 1, 55, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (151, 1, 56, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (152, 1, 57, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (153, 1, 58, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (154, 1, 59, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (155, 1, 60, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (156, 1, 61, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (157, 1, 62, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (158, 1, 63, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (159, 1, 64, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (160, 1, 65, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (161, 1, 66, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (162, 1, 67, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (163, 1, 68, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (164, 1, 69, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (165, 1, 70, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (166, 1, 71, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (167, 1, 72, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (168, 1, 73, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (169, 1, 74, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (170, 1, 75, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (171, 1, 76, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (172, 1, 77, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (173, 1, 78, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (174, 1, 79, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (175, 1, 80, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (176, 1, 81, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (177, 1, 82, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (178, 1, 83, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (179, 1, 84, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (180, 1, 85, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (181, 1, 86, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (182, 1, 87, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (183, 1, 88, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (184, 1, 89, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (185, 1, 90, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (186, 1, 91, '2025-06-26 21:22:23');
-- 系统管理员 权限
INSERT INTO `role_permission` VALUES (187, 2, 55, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (188, 2, 58, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (189, 2, 59, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (190, 2, 61, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (191, 2, 62, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (192, 2, 63, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (193, 2, 64, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (194, 2, 65, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (195, 2, 66, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (196, 2, 67, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (197, 2, 68, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (198, 2, 69, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (199, 2, 70, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (200, 2, 71, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (201, 2, 72, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (202, 2, 73, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (203, 2, 74, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (204, 2, 75, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (205, 2, 76, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (206, 2, 77, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (207, 2, 78, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (208, 2, 79, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (209, 2, 80, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (210, 2, 81, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (211, 2, 82, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (212, 2, 83, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (213, 2, 84, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (214, 2, 86, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (215, 2, 87, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (216, 2, 88, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (217, 2, 89, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (218, 2, 90, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (219, 2, 91, '2025-06-26 21:22:23');
-- 教师 权限
INSERT INTO `role_permission` VALUES (220, 4, 55, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (221, 4, 56, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (222, 4, 59, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (223, 4, 60, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (224, 4, 65, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (225, 4, 70, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (226, 4, 71, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (227, 4, 72, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (228, 4, 73, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (229, 4, 74, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (230, 4, 75, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (231, 4, 80, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (232, 4, 83, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (233, 4, 85, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (234, 4, 87, '2025-06-26 21:22:23');
-- 学生 权限
INSERT INTO `role_permission` VALUES (235, 5, 56, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (236, 5, 59, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (237, 5, 80, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (238, 5, 83, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (239, 5, 85, '2025-06-26 21:22:23');
INSERT INTO `role_permission` VALUES (240, 5, 87, '2025-06-26 21:22:23');

-- ----------------------------
-- Table structure for storeup
-- ----------------------------
DROP TABLE IF EXISTS `storeup`;
CREATE TABLE `storeup`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint NOT NULL COMMENT '用户id',
  `refid` bigint NULL DEFAULT NULL COMMENT '收藏id',
  `tablename` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '表名',
  `name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '收藏名称',
  `picture` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '收藏图片',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1618458052367 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '收藏表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of storeup
-- ----------------------------
INSERT INTO `storeup` VALUES (1618458030851, '2025-01-15 11:40:30', 1618457931834, 31, 'kechengxinxi', '课程章节1', 'http://192.168.197.40:8080/management-system/upload/kechengxinxi_kechengtupian1.jpg');
INSERT INTO `storeup` VALUES (1618458052366, '2025-01-15 11:40:52', 1618457931834, 32, 'kechengxinxi', '课程章节2', 'http://192.168.197.40:8080/management-system/upload/kechengxinxi_kechengtupian2.jpg');

-- ----------------------------
-- Table structure for token
-- ----------------------------
DROP TABLE IF EXISTS `token`;
CREATE TABLE `token`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint NOT NULL COMMENT '用户id',
  `username` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '用户名',
  `tablename` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '表名',
  `role` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '角色',
  `token` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = 'token表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of token
-- ----------------------------
INSERT INTO `token` VALUES (1, 1, 'abo', 'users', '管理员', 'scmwt2oo5ebqh8fg5s0tt8fx8b58iswk', '2025-01-15 11:33:21', '2025-07-05 14:57:31');
INSERT INTO `token` VALUES (2, 11, '教师1', 'jiaoshi', '管理员', '4mgc5o5ic1voi122j8l33btd49bbjqdr', '2025-01-15 11:37:17', '2025-07-05 20:04:22');
INSERT INTO `token` VALUES (3, 1618457931834, '001', 'xuesheng', '学生', 'eag4iavdm7bsgtistuqc8epz0dkk09me', '2025-01-15 11:38:56', '2025-07-05 20:04:40');
INSERT INTO `token` VALUES (4, 1618458218595, '000', 'jiaoshi', '管理员', 'bfecwjxl1dow6oxht6q4ezgm896ztlze', '2025-01-15 11:47:01', '2025-01-15 12:47:02');

-- ----------------------------
-- Table structure for user_role
-- ----------------------------
DROP TABLE IF EXISTS `user_role`;
CREATE TABLE `user_role`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `user_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户类型：users-系统用户，jiaoshi-教师，xuesheng-学生',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_user_role`(`user_id` ASC, `user_type` ASC, `role_id` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_role_id`(`role_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 23 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户角色关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user_role
-- ----------------------------
INSERT INTO `user_role` VALUES (1, 1, 'users', 1, '2025-06-26 21:22:23');
INSERT INTO `user_role` VALUES (2, 1618458218595, 'jiaoshi', 4, '2025-06-26 21:22:23');
INSERT INTO `user_role` VALUES (3, 11, 'jiaoshi', 4, '2025-06-26 21:22:23');
INSERT INTO `user_role` VALUES (4, 12, 'jiaoshi', 4, '2025-06-26 21:22:23');
INSERT INTO `user_role` VALUES (5, 13, 'jiaoshi', 4, '2025-06-26 21:22:23');
INSERT INTO `user_role` VALUES (6, 14, 'jiaoshi', 4, '2025-06-26 21:22:23');
INSERT INTO `user_role` VALUES (7, 15, 'jiaoshi', 4, '2025-06-26 21:22:23');
INSERT INTO `user_role` VALUES (8, 16, 'jiaoshi', 4, '2025-06-26 21:22:23');
INSERT INTO `user_role` VALUES (9, 1618457931834, 'xuesheng', 5, '2025-06-26 21:22:23');
INSERT INTO `user_role` VALUES (10, 21, 'xuesheng', 5, '2025-06-26 21:22:23');
INSERT INTO `user_role` VALUES (11, 22, 'xuesheng', 5, '2025-06-26 21:22:23');
INSERT INTO `user_role` VALUES (12, 23, 'xuesheng', 5, '2025-06-26 21:22:23');
INSERT INTO `user_role` VALUES (13, 24, 'xuesheng', 5, '2025-06-26 21:22:23');
INSERT INTO `user_role` VALUES (14, 25, 'xuesheng', 5, '2025-06-26 21:22:23');
INSERT INTO `user_role` VALUES (15, 26, 'xuesheng', 5, '2025-06-26 21:22:23');
INSERT INTO `user_role` VALUES (16, 2, 'users', 1, '2025-07-05 13:39:35');
INSERT INTO `user_role` VALUES (17, 3, 'users', 4, '2025-07-05 13:39:35');
INSERT INTO `user_role` VALUES (18, 0, 'users', 1, '2025-06-05 13:39:35');
INSERT INTO `user_role` VALUES (19, 1, 'users', 4, '2025-06-10 13:39:35');
INSERT INTO `user_role` VALUES (20, 2, 'users', 4, '2025-06-15 13:39:35');
INSERT INTO `user_role` VALUES (21, 3, 'users', 5, '2025-06-20 13:39:35');
INSERT INTO `user_role` VALUES (22, 4, 'users', 5, '2025-06-25 13:39:35');

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '用户名',
  `password` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '密码',
  `role` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '管理员' COMMENT '角色',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '用户表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES (1, 'abo', 'abo', '管理员', '2025-01-15 11:06:15');
INSERT INTO `users` VALUES (2, 'admin2023', 'admin123', '管理员', '2025-07-05 13:39:35');
INSERT INTO `users` VALUES (3, 'teacher2023', 'teacher123', '管理员', '2025-07-05 13:39:35');
INSERT INTO `users` VALUES (4, 'user001', 'pass123', '管理员', '2025-06-05 13:39:35');
INSERT INTO `users` VALUES (5, 'user002', 'pass123', '管理员', '2025-06-10 13:39:35');
INSERT INTO `users` VALUES (6, 'user003', 'pass123', '管理员', '2025-06-15 13:39:35');
INSERT INTO `users` VALUES (7, 'user004', 'pass123', '管理员', '2025-06-20 13:39:35');
INSERT INTO `users` VALUES (8, 'user005', 'pass123', '管理员', '2025-06-25 13:39:35');

-- ----------------------------
-- Table structure for xuesheng
-- ----------------------------
DROP TABLE IF EXISTS `xuesheng`;
CREATE TABLE `xuesheng`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `xuehao` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '学号',
  `mima` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '密码',
  `xueshengxingming` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '学生姓名',
  `xingbie` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '性别',
  `touxiang` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '头像',
  `shouji` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '手机',
  `banji` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '班级',
  `youxiang` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '邮箱',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `xuehao`(`xuehao` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1618457931835 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '学生' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of xuesheng
-- ----------------------------
INSERT INTO `xuesheng` VALUES (21, '2025-01-15 11:06:15', '学生1', '123456', '学生姓名1', '男', 'http://192.168.197.40:8080/management-system/upload/xuesheng_touxiang1.jpg', '13823888881', '班级1', '773890001@qq.com');
INSERT INTO `xuesheng` VALUES (22, '2025-01-15 11:06:15', '学生2', '123456', '学生姓名2', '男', 'http://192.168.197.40:8080/management-system/upload/xuesheng_touxiang2.jpg', '13823888882', '班级2', '773890002@qq.com');
INSERT INTO `xuesheng` VALUES (23, '2025-01-15 11:06:15', '学生3', '123456', '学生姓名3', '男', 'http://192.168.197.40:8080/management-system/upload/xuesheng_touxiang3.jpg', '13823888883', '班级3', '773890003@qq.com');
INSERT INTO `xuesheng` VALUES (24, '2025-01-15 11:06:15', '学生4', '123456', '学生姓名4', '男', 'http://192.168.197.40:8080/management-system/upload/xuesheng_touxiang4.jpg', '13823888884', '班级4', '773890004@qq.com');
INSERT INTO `xuesheng` VALUES (25, '2025-01-15 11:06:15', '学生5', '123456', '学生姓名5', '男', 'http://192.168.197.40:8080/management-system/upload/xuesheng_touxiang5.jpg', '13823888885', '班级5', '773890005@qq.com');
INSERT INTO `xuesheng` VALUES (26, '2025-01-15 11:06:15', '学生6', '123456', '学生姓名6', '男', 'http://192.168.197.40:8080/management-system/upload/xuesheng_touxiang6.jpg', '13823888886', '班级6', '773890006@qq.com');
INSERT INTO `xuesheng` VALUES (1618457931834, '2025-01-15 11:38:51', '001', '001', '小吴', '男', 'http://192.168.197.40:8080/management-system/upload/1618457945389.jpeg', '13456545981', '一班', '16@12.com');

-- ----------------------------
-- Table structure for xueshengchengji
-- ----------------------------
DROP TABLE IF EXISTS `xueshengchengji`;
CREATE TABLE `xueshengchengji`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zuoyemingcheng` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '作业名称',
  `zuoyetupian` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '作业图片',
  `zhuguantichengji` int NOT NULL COMMENT '主观题成绩',
  `keguantichengji` int NOT NULL COMMENT '客观题成绩',
  `chengjizongfen` int NULL DEFAULT NULL COMMENT '成绩总分',
  `chengjidengji` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '成绩等级',
  `chengjipingyu` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '成绩评语',
  `xuehao` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '学号',
  `xueshengxingming` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '学生姓名',
  `banji` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '班级',
  `jiaoshigonghao` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '教师工号',
  `jiaoshixingming` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '教师姓名',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1618458335658 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '学生成绩' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of xueshengchengji
-- ----------------------------
INSERT INTO `xueshengchengji` VALUES (71, '2025-01-15 11:06:15', '作业名称1', 'http://192.168.197.40:8080/management-system/upload/1618457768775.jpg', 1, 1, 2, '不及格', '成绩评语1', '学号1', '学生姓名1', '班级1', '教师工号1', '教师姓名1');
INSERT INTO `xueshengchengji` VALUES (72, '2025-01-15 11:06:15', '作业名称2', 'http://192.168.197.40:8080/management-system/upload/1618457781629.jpg', 30, 30, 60, '及格', '成绩评语2', '学号2', '学生姓名2', '班级2', '教师工号2', '教师姓名2');
INSERT INTO `xueshengchengji` VALUES (73, '2025-01-15 11:06:15', '作业名称3', 'http://192.168.197.40:8080/management-system/upload/1618457797027.jpg', 3, 3, 6, '良好', '成绩评语3', '学号3', '学生姓名3', '班级3', '教师工号3', '教师姓名3');
INSERT INTO `xueshengchengji` VALUES (74, '2025-01-15 11:06:15', '作业名称4', 'http://192.168.197.40:8080/management-system/upload/1618457809487.jpg', 4, 4, 8, '优秀', '成绩评语4', '学号4', '学生姓名4', '班级4', '教师工号4', '教师姓名4');
INSERT INTO `xueshengchengji` VALUES (75, '2025-01-15 11:06:15', '作业名称5', 'http://192.168.197.40:8080/management-system/upload/1618457819952.jpg', 5, 5, 10, '优秀', '成绩评语5', '学号5', '学生姓名5', '班级5', '教师工号5', '教师姓名5');
INSERT INTO `xueshengchengji` VALUES (1618458335657, '2025-01-15 11:45:34', '作业名称1', 'http://192.168.197.40:8080/management-system/upload/kechengzuoye_zuoyetupian1.jpg', 70, 50, 120, '良好', '这里添加学生的主观题客观题成绩', '001', '小吴', '一班', '教师1', '教师姓名1');

-- ----------------------------
-- Table structure for xueshengxuanke
-- ----------------------------
DROP TABLE IF EXISTS `xueshengxuanke`;
CREATE TABLE `xueshengxuanke`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `kechengzhangjie` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '课程章节',
  `kechengtupian` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '课程图片',
  `jiaoshigonghao` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '教师工号',
  `jiaoshixingming` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '教师姓名',
  `kechengshipin` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '课程视频',
  `kechengkejian` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '课程课件',
  `xuankeshijian` datetime NULL DEFAULT NULL COMMENT '选课时间',
  `xuankebeizhu` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '选课备注',
  `xuehao` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '学号',
  `xueshengxingming` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '学生姓名',
  `banji` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '班级',
  `shouji` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '手机',
  `sfsh` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '否' COMMENT '是否审核',
  `shhf` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '审核回复',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1618458037323 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '学生选课' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of xueshengxuanke
-- ----------------------------
INSERT INTO `xueshengxuanke` VALUES (51, '2025-01-15 11:06:15', '课程章节1', 'http://192.168.197.40:8080/management-system/upload/xueshengxuanke_kechengtupian1.jpg', '教师工号1', '教师姓名1', '', '', '2025-01-15 11:06:15', '选课备注1', '学号1', '学生姓名1', '班级1', '13823888881', '是', '');
INSERT INTO `xueshengxuanke` VALUES (52, '2025-01-15 11:06:15', '课程章节2', 'http://192.168.197.40:8080/management-system/upload/xueshengxuanke_kechengtupian2.jpg', '教师工号2', '教师姓名2', '', '', '2025-01-15 11:06:15', '选课备注2', '学号2', '学生姓名2', '班级2', '13823888882', '是', '');
INSERT INTO `xueshengxuanke` VALUES (53, '2025-01-15 11:06:15', '课程章节3', 'http://192.168.197.40:8080/management-system/upload/xueshengxuanke_kechengtupian3.jpg', '教师工号3', '教师姓名3', '', '', '2025-01-15 11:06:15', '选课备注3', '学号3', '学生姓名3', '班级3', '13823888883', '是', '');
INSERT INTO `xueshengxuanke` VALUES (54, '2025-01-15 11:06:15', '课程章节4', 'http://192.168.197.40:8080/management-system/upload/xueshengxuanke_kechengtupian4.jpg', '教师工号4', '教师姓名4', '', '', '2025-01-15 11:06:15', '选课备注4', '学号4', '学生姓名4', '班级4', '13823888884', '是', '');
INSERT INTO `xueshengxuanke` VALUES (55, '2025-01-15 11:06:15', '课程章节5', 'http://192.168.197.40:8080/management-system/upload/xueshengxuanke_kechengtupian5.jpg', '教师工号5', '教师姓名5', '', '', '2025-01-15 11:06:15', '选课备注5', '学号5', '学生姓名5', '班级5', '13823888885', '是', '');
INSERT INTO `xueshengxuanke` VALUES (56, '2025-01-15 11:06:15', '课程章节6', 'http://192.168.197.40:8080/management-system/upload/xueshengxuanke_kechengtupian6.jpg', '教师工号6', '教师姓名6', '', '', '2025-01-15 11:06:15', '选课备注6', '学号6', '学生姓名6', '班级6', '13823888886', '是', '');
INSERT INTO `xueshengxuanke` VALUES (1618458037322, '2025-01-15 11:40:36', '课程章节1', 'http://192.168.197.40:8080/management-system/upload/kechengxinxi_kechengtupian1.jpg', '教师1', '教师姓名1', 'http://192.168.197.40:8080/management-system/upload/1618457679300.mp4', 'http://192.168.197.40:8080/management-system/upload/1618457667208.docx', '2025-01-15 11:40:33', '11111', '001', '小吴', '一班', '13456545981', '是', '这里查看回复学生的选课');

-- ----------------------------
-- Table structure for xueshengzuoye
-- ----------------------------
DROP TABLE IF EXISTS `xueshengzuoye`;
CREATE TABLE `xueshengzuoye`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zuoyemingcheng` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '作业名称',
  `kechengzhangjie` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '课程章节',
  `zuoyetupian` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '作业图片',
  `zuoyeyaoqiu` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '作业要求',
  `xueshengzuoye` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '学生作业',
  `tijiaoriqi` date NULL DEFAULT NULL COMMENT '提交日期',
  `jiaoshigonghao` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '教师工号',
  `tijiaoneirong` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '提交内容',
  `xuehao` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '学号',
  `xueshengxingming` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '学生姓名',
  `banji` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '班级',
  `sfsh` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '否' COMMENT '是否审核',
  `shhf` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '审核回复',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1618458133569 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '学生作业' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of xueshengzuoye
-- ----------------------------
INSERT INTO `xueshengzuoye` VALUES (1618458133568, '2025-01-15 11:42:12', '作业名称1', '课程章节1', 'http://localhost:8080/management-system/upload/kechengzuoye_zuoyetupian1.jpg', '作业要求1', 'http://localhost:8080/management-system/upload/1618458130620.docx', '2025-01-15', '教师1', '<p>这里进行答题</p>\n<p>可以插图</p>\n<p><img src=\"../../../upload/1618458102468.jpg\" width=\"150\" height=\"150\" /></p>\n<p>学生作业那里可以上传自己答好题的word文档之类文件</p>', '001', '小吴', '一班', '是', '收到作业');

-- ----------------------------
-- Table structure for todo_item
-- ----------------------------
DROP TABLE IF EXISTS `todo_item`;
CREATE TABLE `todo_item`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updatetime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `title` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '待办事项标题',
  `description` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '描述',
  `deadline` date NULL DEFAULT NULL COMMENT '截止日期',
  `status` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '未开始' COMMENT '状态：未开始、进行中、已完成',
  `priority` int NULL DEFAULT 1 COMMENT '优先级：1低、2中、3高',
  `user_id` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '用户ID',
  `user_table` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '用户表名',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_user_table`(`user_table` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_deadline`(`deadline` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '待办事项表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of todo_item
-- ----------------------------

SET FOREIGN_KEY_CHECKS = 1;
