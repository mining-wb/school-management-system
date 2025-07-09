-- 教育管理平台测试数据 - 修正版V2
-- 修正了列数不匹配的问题

-- 插入教师数据
INSERT INTO `jiaoshi` VALUES 
(17, '2025-01-15 12:00:00', 'T001', '123456', '张教授', '男', 'http://localhost:8080/management-system/upload/teacher1.jpg', '教授', '13800138001', 'zhang@university.edu'),
(18, '2025-01-15 12:00:00', 'T002', '123456', '李副教授', '女', 'http://localhost:8080/management-system/upload/teacher2.jpg', '副教授', '13800138002', 'li@university.edu'),
(19, '2025-01-15 12:00:00', 'T003', '123456', '王讲师', '男', 'http://localhost:8080/management-system/upload/teacher3.jpg', '讲师', '13800138003', 'wang@university.edu'),
(20, '2025-01-15 12:00:00', 'T004', '123456', '陈助教', '女', 'http://localhost:8080/management-system/upload/teacher4.jpg', '助教', '13800138004', 'chen@university.edu');

-- 插入学生数据
INSERT INTO `xuesheng` VALUES 
(27, '2025-01-15 12:00:00', 'S2021001', '123456', '张三', '男', 'http://localhost:8080/management-system/upload/student1.jpg', '13900139001', '计算机科学1班', 'zhangsan@student.edu'),
(28, '2025-01-15 12:00:00', 'S2021002', '123456', '李四', '女', 'http://localhost:8080/management-system/upload/student2.jpg', '13900139002', '计算机科学1班', 'lisi@student.edu'),
(29, '2025-01-15 12:00:00', 'S2021003', '123456', '王五', '男', 'http://localhost:8080/management-system/upload/student3.jpg', '13900139003', '计算机科学2班', 'wangwu@student.edu'),
(30, '2025-01-15 12:00:00', 'S2021004', '123456', '赵六', '女', 'http://localhost:8080/management-system/upload/student4.jpg', '13900139004', '计算机科学2班', 'zhaoliu@student.edu'),
(31, '2025-01-15 12:00:00', 'S2021005', '123456', '孙七', '男', 'http://localhost:8080/management-system/upload/student5.jpg', '13900139005', '软件工程1班', 'sunqi@student.edu'),
(32, '2025-01-15 12:00:00', 'S2021006', '123456', '周八', '女', 'http://localhost:8080/management-system/upload/student6.jpg', '13900139006', '软件工程1班', 'zhouba@student.edu');

-- 插入课程信息
INSERT INTO `kechengxinxi` VALUES 
(37, '2025-01-15 12:00:00', 'Java程序设计基础', '计算机科学1班', 'http://localhost:8080/management-system/upload/java_course.jpg', 'http://localhost:8080/management-system/upload/java_intro.mp4', '<p>本课程介绍Java程序设计的基础知识，包括面向对象编程、异常处理、集合框架等核心概念。</p><p>课程目标：</p><ul><li>掌握Java基本语法</li><li>理解面向对象编程思想</li><li>熟练使用Java标准库</li></ul>', 'http://localhost:8080/management-system/upload/java_slides.pdf', 'T001', '张教授', 'zhang@university.edu', '2025-01-15 12:00:00', 156),
(38, '2025-01-15 12:00:00', '数据结构与算法', '计算机科学1班', 'http://localhost:8080/management-system/upload/dsa_course.jpg', 'http://localhost:8080/management-system/upload/dsa_intro.mp4', '<p>本课程深入讲解数据结构与算法的核心概念，包括线性表、栈、队列、树、图等数据结构，以及排序、查找等经典算法。</p><p>课程重点：</p><ul><li>各种数据结构的实现</li><li>算法复杂度分析</li><li>实际应用案例</li></ul>', 'http://localhost:8080/management-system/upload/dsa_slides.pdf', 'T002', '李副教授', 'li@university.edu', '2025-01-15 12:00:00', 142),
(39, '2025-01-15 12:00:00', '数据库系统原理', '计算机科学2班', 'http://localhost:8080/management-system/upload/database_course.jpg', 'http://localhost:8080/management-system/upload/database_intro.mp4', '<p>本课程介绍数据库系统的基本原理，包括关系数据库理论、SQL语言、数据库设计等。</p><p>学习内容：</p><ul><li>关系数据库模型</li><li>SQL查询语言</li><li>数据库设计范式</li><li>事务管理</li></ul>', 'http://localhost:8080/management-system/upload/database_slides.pdf', 'T003', '王讲师', 'wang@university.edu', '2025-01-15 12:00:00', 98),
(40, '2025-01-15 12:00:00', '软件工程导论', '软件工程1班', 'http://localhost:8080/management-system/upload/se_course.jpg', 'http://localhost:8080/management-system/upload/se_intro.mp4', '<p>本课程介绍软件工程的基本概念和方法，包括软件生命周期、需求分析、系统设计、测试等。</p><p>课程模块：</p><ul><li>软件生命周期模型</li><li>需求工程</li><li>系统分析与设计</li><li>软件测试</li><li>项目管理</li></ul>', 'http://localhost:8080/management-system/upload/se_slides.pdf', 'T004', '陈助教', 'chen@university.edu', '2025-01-15 12:00:00', 87);

-- 插入课程作业
INSERT INTO `kechengzuoye` VALUES 
(47, '2025-01-15 12:00:00', 'Java基础语法练习', 'Java程序设计基础', '计算机科学1班', 'http://localhost:8080/management-system/upload/java_hw1.jpg', '完成Java基础语法练习，包括变量、运算符、控制结构等', '<p>作业要求：</p><ol><li>编写一个计算器程序</li><li>实现基本的四则运算</li><li>添加异常处理机制</li><li>编写详细的注释</li></ol><p>提交格式：Java源文件(.java)</p>', '2025-01-20', 'http://localhost:8080/management-system/upload/java_hw1_attachment.pdf', 'T001', '张教授', 'zhang@university.edu'),
(48, '2025-01-15 12:00:00', '面向对象编程实践', 'Java程序设计基础', '计算机科学1班', 'http://localhost:8080/management-system/upload/java_hw2.jpg', '运用面向对象编程思想，设计并实现一个图书管理系统', '<p>系统功能要求：</p><ul><li>图书信息管理</li><li>读者信息管理</li><li>借还书功能</li><li>查询统计功能</li></ul><p>设计要求：</p><ul><li>使用继承和多态</li><li>实现接口</li><li>异常处理</li><li>文件操作</li></ul>', '2025-01-25', 'http://localhost:8080/management-system/upload/java_hw2_attachment.pdf', 'T001', '张教授', 'zhang@university.edu'),
(49, '2025-01-15 12:00:00', '线性表实现', '数据结构与算法', '计算机科学1班', 'http://localhost:8080/management-system/upload/dsa_hw1.jpg', '实现顺序表和链表的基本操作', '<p>实现要求：</p><ol><li>顺序表的插入、删除、查找操作</li><li>单链表的插入、删除、查找操作</li><li>双向链表的实现</li><li>性能测试和对比分析</li></ol><p>编程语言：C++或Java</p>', '2025-01-22', 'http://localhost:8080/management-system/upload/dsa_hw1_attachment.pdf', 'T002', '李副教授', 'li@university.edu'),
(50, '2025-01-15 12:00:00', '排序算法实现', '数据结构与算法', '计算机科学1班', 'http://localhost:8080/management-system/upload/dsa_hw2.jpg', '实现并比较各种排序算法', '<p>算法要求：</p><ul><li>冒泡排序</li><li>选择排序</li><li>插入排序</li><li>快速排序</li><li>归并排序</li></ul><p>分析要求：</p><ul><li>时间复杂度分析</li><li>空间复杂度分析</li><li>稳定性分析</li><li>实际性能测试</li></ul>', '2025-01-28', 'http://localhost:8080/management-system/upload/dsa_hw2_attachment.pdf', 'T002', '李副教授', 'li@university.edu'),
(51, '2025-01-15 12:00:00', '数据库设计', '数据库系统原理', '计算机科学2班', 'http://localhost:8080/management-system/upload/database_hw1.jpg', '设计一个学生信息管理系统的数据库', '<p>设计要求：</p><ol><li>分析系统需求</li><li>设计E-R图</li><li>转换为关系模式</li><li>规范化处理</li><li>创建数据库表</li><li>编写SQL查询语句</li></ol><p>提交内容：设计文档和SQL脚本</p>', '2025-01-24', 'http://localhost:8080/management-system/upload/database_hw1_attachment.pdf', 'T003', '王讲师', 'wang@university.edu'),
(52, '2025-01-15 12:00:00', '软件需求分析', '软件工程导论', '软件工程1班', 'http://localhost:8080/management-system/upload/se_hw1.jpg', '为在线购物系统进行需求分析', '<p>分析要求：</p><ul><li>功能需求分析</li><li>非功能需求分析</li><li>用户角色定义</li><li>用例图设计</li><li>需求规格说明书</li></ul><p>文档格式：Word或PDF</p>', '2025-01-26', 'http://localhost:8080/management-system/upload/se_hw1_attachment.pdf', 'T004', '陈助教', 'chen@university.edu');

-- 插入考试试卷
INSERT INTO `exampaper` VALUES 
(1001, '2025-01-15 12:00:00', 'Java程序设计期中考试', 90, 1),
(1002, '2025-01-15 12:00:00', '数据结构与算法期末考试', 120, 1),
(1003, '2025-01-15 12:00:00', '数据库系统原理期中考试', 90, 1),
(1004, '2025-01-15 12:00:00', '软件工程导论期末考试', 120, 1);

-- 插入考试题目
INSERT INTO `examquestion` VALUES 
(2001, '2025-01-15 12:00:00', 1001, 'Java程序设计期中考试', 'Java中哪个关键字用于定义常量？', '["A. const", "B. final", "C. static", "D. constant"]', 10, 'B', 'final关键字用于定义常量，一旦赋值就不能再改变。', 0, 1),
(2002, '2025-01-15 12:00:00', 1001, 'Java程序设计期中考试', '以下哪个不是Java的基本数据类型？', '["A. int", "B. String", "C. double", "D. boolean"]', 10, 'B', 'String是引用类型，不是基本数据类型。', 0, 2),
(2003, '2025-01-15 12:00:00', 1001, 'Java程序设计期中考试', 'Java中继承的关键字是什么？', '["A. extends", "B. implements", "C. inherit", "D. super"]', 10, 'A', 'extends关键字用于类的继承。', 0, 3),
(2004, '2025-01-15 12:00:00', 1002, '数据结构与算法期末考试', '以下哪种数据结构是先进先出的？', '["A. 栈", "B. 队列", "C. 堆", "D. 树"]', 10, 'B', '队列是先进先出(FIFO)的数据结构。', 0, 1),
(2005, '2025-01-15 12:00:00', 1002, '数据结构与算法期末考试', '快速排序的平均时间复杂度是多少？', '["A. O(n)", "B. O(nlogn)", "C. O(n²)", "D. O(logn)"]', 10, 'B', '快速排序的平均时间复杂度是O(nlogn)。', 0, 2),
(2006, '2025-01-15 12:00:00', 1002, '数据结构与算法期末考试', '以下哪个不是排序算法？', '["A. 冒泡排序", "B. 快速排序", "C. 二分查找", "D. 归并排序"]', 10, 'C', '二分查找是查找算法，不是排序算法。', 0, 3),
(2007, '2025-01-15 12:00:00', 1003, '数据库系统原理期中考试', 'SQL中用于查询的关键字是什么？', '["A. SELECT", "B. QUERY", "C. GET", "D. FETCH"]', 10, 'A', 'SELECT是SQL中用于查询的关键字。', 0, 1),
(2008, '2025-01-15 12:00:00', 1003, '数据库系统原理期中考试', '以下哪个是数据库的ACID特性之一？', '["A. 原子性", "B. 一致性", "C. 隔离性", "D. 以上都是"]', 10, 'D', 'ACID特性包括原子性(Atomicity)、一致性(Consistency)、隔离性(Isolation)、持久性(Durability)。', 0, 2),
(2009, '2025-01-15 12:00:00', 1004, '软件工程导论期末考试', '软件生命周期中哪个阶段最重要？', '["A. 需求分析", "B. 设计", "C. 编码", "D. 测试"]', 10, 'A', '需求分析是软件生命周期中最重要的阶段，决定了软件的成功与否。', 0, 1),
(2010, '2025-01-15 12:00:00', 1004, '软件工程导论期末考试', '以下哪个不是软件测试的类型？', '["A. 单元测试", "B. 集成测试", "C. 系统测试", "D. 硬件测试"]', 10, 'D', '硬件测试不是软件测试的类型。', 0, 2);

-- 插入考试记录
INSERT INTO `examrecord` VALUES 
(3001, '2025-01-15 12:00:00', 27, '张三', 1001, 'Java程序设计期中考试', 2001, 'Java中哪个关键字用于定义常量？', '["A. const", "B. final", "C. static", "D. constant"]', 10, 'B', 'final关键字用于定义常量，一旦赋值就不能再改变。', 0, 10, 'B'),
(3002, '2025-01-15 12:00:00', 27, '张三', 1001, 'Java程序设计期中考试', 2002, '以下哪个不是Java的基本数据类型？', '["A. int", "B. String", "C. double", "D. boolean"]', 10, 'B', 'String是引用类型，不是基本数据类型。', 0, 10, 'B'),
(3003, '2025-01-15 12:00:00', 28, '李四', 1002, '数据结构与算法期末考试', 2004, '以下哪种数据结构是先进先出的？', '["A. 栈", "B. 队列", "C. 堆", "D. 树"]', 10, 'B', '队列是先进先出(FIFO)的数据结构。', 0, 10, 'B'),
(3004, '2025-01-15 12:00:00', 28, '李四', 1002, '数据结构与算法期末考试', 2005, '快速排序的平均时间复杂度是多少？', '["A. O(n)", "B. O(nlogn)", "C. O(n²)", "D. O(logn)"]', 10, 'B', '快速排序的平均时间复杂度是O(nlogn)。', 0, 10, 'B'),
(3005, '2025-01-15 12:00:00', 29, '王五', 1003, '数据库系统原理期中考试', 2007, 'SQL中用于查询的关键字是什么？', '["A. SELECT", "B. QUERY", "C. GET", "D. FETCH"]', 10, 'A', 'SELECT是SQL中用于查询的关键字。', 0, 10, 'A'),
(3006, '2025-01-15 12:00:00', 30, '赵六', 1004, '软件工程导论期末考试', 2009, '软件生命周期中哪个阶段最重要？', '["A. 需求分析", "B. 设计", "C. 编码", "D. 测试"]', 10, 'A', '需求分析是软件生命周期中最重要的阶段，决定了软件的成功与否。', 0, 10, 'A');

-- 插入学生作业
INSERT INTO `xueshengzuoye` VALUES 
(4001, '2025-01-15 12:00:00', 'Java基础语法练习', 'Java程序设计基础', 'http://localhost:8080/management-system/upload/java_hw1.jpg', '完成Java基础语法练习，包括变量、运算符、控制结构等', 'http://localhost:8080/management-system/upload/student_java_hw1.zip', '2025-01-20', 'T001', '<p>已完成计算器程序的编写，实现了基本的四则运算功能，并添加了异常处理机制。</p><p>主要功能：</p><ul><li>支持加减乘除运算</li><li>输入验证和异常处理</li><li>详细的代码注释</li></ul>', 'S2021001', '张三', '计算机科学1班', '是', '作业完成得很好，代码结构清晰，注释详细。'),
(4002, '2025-01-15 12:00:00', '面向对象编程实践', 'Java程序设计基础', 'http://localhost:8080/management-system/upload/java_hw2.jpg', '运用面向对象编程思想，设计并实现一个图书管理系统', 'http://localhost:8080/management-system/upload/student_java_hw2.zip', '2025-01-25', 'T001', '<p>图书管理系统已完成，实现了以下功能：</p><ul><li>图书信息管理（增删改查）</li><li>读者信息管理</li><li>借还书功能</li><li>查询统计功能</li></ul><p>使用了继承、多态、接口等面向对象特性。</p>', 'S2021001', '张三', '计算机科学1班', '是', '系统设计合理，功能完整，体现了良好的面向对象编程思想。'),
(4003, '2025-01-15 12:00:00', '线性表实现', '数据结构与算法', 'http://localhost:8080/management-system/upload/dsa_hw1.jpg', '实现顺序表和链表的基本操作', 'http://localhost:8080/management-system/upload/student_dsa_hw1.zip', '2025-01-22', 'T002', '<p>已完成顺序表和链表的实现：</p><ul><li>顺序表的插入、删除、查找操作</li><li>单链表的插入、删除、查找操作</li><li>双向链表的实现</li><li>性能测试和对比分析</li></ul>', 'S2021002', '李四', '计算机科学1班', '是', '实现正确，性能分析详细，代码质量较高。'),
(4004, '2025-01-15 12:00:00', '排序算法实现', '数据结构与算法', 'http://localhost:8080/management-system/upload/dsa_hw2.jpg', '实现并比较各种排序算法', 'http://localhost:8080/management-system/upload/student_dsa_hw2.zip', '2025-01-28', 'T002', '<p>已实现以下排序算法：</p><ul><li>冒泡排序</li><li>选择排序</li><li>插入排序</li><li>快速排序</li><li>归并排序</li></ul><p>并进行了详细的性能分析和对比。</p>', 'S2021002', '李四', '计算机科学1班', '是', '算法实现正确，分析深入，对比详细。'),
(4005, '2025-01-15 12:00:00', '数据库设计', '数据库系统原理', 'http://localhost:8080/management-system/upload/database_hw1.jpg', '设计一个学生信息管理系统的数据库', 'http://localhost:8080/management-system/upload/student_database_hw1.zip', '2025-01-24', 'T003', '<p>学生信息管理系统数据库设计完成：</p><ul><li>E-R图设计</li><li>关系模式转换</li><li>规范化处理</li><li>数据库表创建</li><li>SQL查询语句编写</li></ul>', 'S2021003', '王五', '计算机科学2班', '是', '设计合理，规范化处理正确，SQL语句编写规范。'),
(4006, '2025-01-15 12:00:00', '软件需求分析', '软件工程导论', 'http://localhost:8080/management-system/upload/se_hw1.jpg', '为在线购物系统进行需求分析', 'http://localhost:8080/management-system/upload/student_se_hw1.pdf', '2025-01-26', 'T004', '<p>在线购物系统需求分析完成：</p><ul><li>功能需求分析详细</li><li>非功能需求明确</li><li>用户角色定义清晰</li><li>用例图设计合理</li><li>需求规格说明书完整</li></ul>', 'S2021005', '孙七', '软件工程1班', '是', '需求分析全面，用例图设计合理，文档规范。');

-- 插入学生成绩
INSERT INTO `xueshengchengji` VALUES 
(5001, '2025-01-15 12:00:00', 'Java基础语法练习', 'http://localhost:8080/management-system/upload/java_hw1.jpg', 85, 90, 175, '优秀', '代码结构清晰，功能实现完整，注释详细，体现了良好的编程习惯。', 'S2021001', '张三', '计算机科学1班', 'T001', '张教授'),
(5002, '2025-01-15 12:00:00', '面向对象编程实践', 'http://localhost:8080/management-system/upload/java_hw2.jpg', 88, 92, 180, '优秀', '系统设计合理，功能完整，很好地运用了面向对象编程思想，代码质量高。', 'S2021001', '张三', '计算机科学1班', 'T001', '张教授'),
(5003, '2025-01-15 12:00:00', '线性表实现', 'http://localhost:8080/management-system/upload/dsa_hw1.jpg', 82, 88, 170, '良好', '实现正确，性能分析详细，代码质量较高，体现了对数据结构的深入理解。', 'S2021002', '李四', '计算机科学1班', 'T002', '李副教授'),
(5004, '2025-01-15 12:00:00', '排序算法实现', 'http://localhost:8080/management-system/upload/dsa_hw2.jpg', 85, 90, 175, '优秀', '算法实现正确，分析深入，对比详细，体现了扎实的算法基础。', 'S2021002', '李四', '计算机科学1班', 'T002', '李副教授'),
(5005, '2025-01-15 12:00:00', '数据库设计', 'http://localhost:8080/management-system/upload/database_hw1.jpg', 80, 85, 165, '良好', '设计合理，规范化处理正确，SQL语句编写规范，体现了良好的数据库设计能力。', 'S2021003', '王五', '计算机科学2班', 'T003', '王讲师'),
(5006, '2025-01-15 12:00:00', '软件需求分析', 'http://localhost:8080/management-system/upload/se_hw1.jpg', 88, 92, 180, '优秀', '需求分析全面，用例图设计合理，文档规范，体现了良好的软件工程素养。', 'S2021005', '孙七', '软件工程1班', 'T004', '陈助教');

-- 插入学生选课
INSERT INTO `xueshengxuanke` VALUES 
(6001, '2025-01-15 12:00:00', 'Java程序设计基础', 'http://localhost:8080/management-system/upload/java_course.jpg', 'T001', '张教授', 'http://localhost:8080/management-system/upload/java_intro.mp4', 'http://localhost:8080/management-system/upload/java_slides.pdf', '2025-01-15 12:00:00', '对Java编程很感兴趣，希望深入学习面向对象编程。', 'S2021001', '张三', '计算机科学1班', '13900139001', '是', '选课申请已通过，欢迎学习Java程序设计！'),
(6002, '2025-01-15 12:00:00', '数据结构与算法', 'http://localhost:8080/management-system/upload/dsa_course.jpg', 'T002', '李副教授', 'http://localhost:8080/management-system/upload/dsa_intro.mp4', 'http://localhost:8080/management-system/upload/dsa_slides.pdf', '2025-01-15 12:00:00', '希望提高算法能力，为后续学习打下基础。', 'S2021002', '李四', '计算机科学1班', '13900139002', '是', '选课申请已通过，数据结构是计算机科学的重要基础！'),
(6003, '2025-01-15 12:00:00', '数据库系统原理', 'http://localhost:8080/management-system/upload/database_course.jpg', 'T003', '王讲师', 'http://localhost:8080/management-system/upload/database_intro.mp4', 'http://localhost:8080/management-system/upload/database_slides.pdf', '2025-01-15 12:00:00', '对数据库技术很感兴趣，希望掌握数据库设计和应用。', 'S2021003', '王五', '计算机科学2班', '13900139003', '是', '选课申请已通过，数据库是信息系统的核心！'),
(6004, '2025-01-15 12:00:00', '软件工程导论', 'http://localhost:8080/management-system/upload/se_course.jpg', 'T004', '陈助教', 'http://localhost:8080/management-system/upload/se_intro.mp4', 'http://localhost:8080/management-system/upload/se_slides.pdf', '2025-01-15 12:00:00', '希望了解软件开发的完整流程，提高项目管理能力。', 'S2021005', '孙七', '软件工程1班', '13900139005', '是', '选课申请已通过，软件工程是软件开发的重要指导！');

-- 插入角色数据（修正列数）
INSERT INTO `role` VALUES 
(5, 'STUDENT', '学生', '学生角色，可以选课、提交作业、参加考试', 1, 1, 5, '2025-01-15 12:00:00', '2025-01-15 12:00:00'),
(4, 'TEACHER', '教师', '教师角色，可以发布课程、作业、考试', 1, 1, 4, '2025-01-15 12:00:00', '2025-01-15 12:00:00'),
(6, 'GUEST', '助教', '助教角色，协助教师管理课程', 1, 1, 6, '2025-01-15 12:00:00', '2025-01-15 12:00:00');

-- 插入权限数据（修正列数）
INSERT INTO `permission` VALUES 
(55, 0, 'user:manage', '用户管理', '用户信息的增删改查', 1, '/system/user', 'el-icon-user', 1, 1, '2025-01-15 12:00:00', '2025-01-15 12:00:00'),
(56, 0, 'role:manage', '角色管理', '角色的增删改查', 1, '/system/role', 'el-icon-s-check', 2, 1, '2025-01-15 12:00:00', '2025-01-15 12:00:00'),
(57, 0, 'permission:manage', '权限管理', '权限的增删改查', 1, '/system/permission', 'el-icon-key', 3, 1, '2025-01-15 12:00:00', '2025-01-15 12:00:00'),
(58, 0, 'course:manage', '课程管理', '课程信息的增删改查', 1, '/course', 'el-icon-reading', 4, 1, '2025-01-15 12:00:00', '2025-01-15 12:00:00'),
(59, 0, 'homework:manage', '作业管理', '作业的发布和管理', 1, '/homework', 'el-icon-edit-outline', 5, 1, '2025-01-15 12:00:00', '2025-01-15 12:00:00'),
(60, 0, 'exam:manage', '考试管理', '考试的创建和管理', 1, '/exam', 'el-icon-document', 6, 1, '2025-01-15 12:00:00', '2025-01-15 12:00:00'),
(61, 0, 'grade:manage', '成绩管理', '学生成绩的管理', 1, '/grade', 'el-icon-trophy', 7, 1, '2025-01-15 12:00:00', '2025-01-15 12:00:00'),
(62, 0, 'course:select', '选课管理', '学生选课管理', 1, '/course-select', 'el-icon-plus', 8, 1, '2025-01-15 12:00:00', '2025-01-15 12:00:00'),
(63, 0, 'system:config', '系统设置', '系统参数配置', 1, '/system/config', 'el-icon-setting', 9, 1, '2025-01-15 12:00:00', '2025-01-15 12:00:00'),
(64, 0, 'data:statistics', '数据统计', '数据统计分析', 1, '/statistics', 'el-icon-data-analysis', 10, 1, '2025-01-15 12:00:00', '2025-01-15 12:00:00');

-- 插入角色权限关联（修正列数）
INSERT INTO `role_permission` VALUES 
(161, 4, 58, '2025-01-15 12:00:00'),
(162, 4, 59, '2025-01-15 12:00:00'),
(163, 4, 60, '2025-01-15 12:00:00'),
(164, 4, 61, '2025-01-15 12:00:00'),
(165, 4, 55, '2025-01-15 12:00:00'),
(166, 4, 56, '2025-01-15 12:00:00'),
(167, 4, 57, '2025-01-15 12:00:00'),
(168, 4, 63, '2025-01-15 12:00:00'),
(169, 4, 64, '2025-01-15 12:00:00'),
(170, 5, 58, '2025-01-15 12:00:00'),
(171, 5, 59, '2025-01-15 12:00:00'),
(172, 5, 60, '2025-01-15 12:00:00'),
(173, 5, 61, '2025-01-15 12:00:00'),
(174, 5, 62, '2025-01-15 12:00:00'),
(175, 5, 55, '2025-01-15 12:00:00'),
(176, 5, 56, '2025-01-15 12:00:00'),
(177, 5, 57, '2025-01-15 12:00:00'),
(178, 5, 63, '2025-01-15 12:00:00'),
(179, 5, 64, '2025-01-15 12:00:00');

-- 插入用户角色关联
INSERT INTO `user_role` VALUES 
(33, 17, 'jiaoshi', 4, '2025-01-15 12:00:00'),
(34, 18, 'jiaoshi', 4, '2025-01-15 12:00:00'),
(35, 19, 'jiaoshi', 4, '2025-01-15 12:00:00'),
(36, 20, 'jiaoshi', 6, '2025-01-15 12:00:00'),
(37, 27, 'xuesheng', 5, '2025-01-15 12:00:00'),
(38, 28, 'xuesheng', 5, '2025-01-15 12:00:00'),
(39, 29, 'xuesheng', 5, '2025-01-15 12:00:00'),
(40, 30, 'xuesheng', 5, '2025-01-15 12:00:00'),
(41, 31, 'xuesheng', 5, '2025-01-15 12:00:00'),
(42, 32, 'xuesheng', 5, '2025-01-15 12:00:00');

-- 插入公告数据
INSERT INTO `news` VALUES 
(7001, '2025-01-15 12:00:00', '2025年春季学期选课通知', '关于2025年春季学期选课的相关通知', 'http://localhost:8080/management-system/upload/news_spring2025.jpg', '<p>各位同学：</p><p>2025年春季学期选课将于2025年1月20日开始，请各位同学及时登录系统进行选课。</p><p>选课时间：2025年1月20日-2025年1月25日</p><p>注意事项：</p><ul><li>请仔细阅读课程介绍</li><li>注意课程时间冲突</li><li>及时确认选课结果</li></ul>'),
(7002, '2025-01-15 12:00:00', '期末考试安排通知', '2025年春季学期期末考试安排', 'http://localhost:8080/management-system/upload/news_exam2025.jpg', '<p>各位同学：</p><p>2025年春季学期期末考试将于2025年1月30日开始，具体安排如下：</p><p>考试时间：2025年1月30日-2025年2月5日</p><p>考试科目：</p><ul><li>Java程序设计基础</li><li>数据结构与算法</li><li>数据库系统原理</li><li>软件工程导论</li></ul><p>请各位同学认真复习，按时参加考试。</p>'),
(7003, '2025-01-15 12:00:00', '教师培训通知', '关于教师教学技能培训的通知', 'http://localhost:8080/management-system/upload/news_teacher_training.jpg', '<p>各位教师：</p><p>为提高教学质量，学校将于2025年1月25日举办教师教学技能培训。</p><p>培训内容：</p><ul><li>现代教学方法</li><li>在线教学平台使用</li><li>课程设计技巧</li><li>学生评价方法</li></ul><p>培训时间：2025年1月25日 9:00-17:00</p><p>培训地点：教学楼A101</p><p>请各位教师准时参加。</p>');

-- 插入收藏数据（修正列数）
INSERT INTO `storeup` VALUES 
(8001, '2025-01-15 12:00:00', 27, 37, 'kechengxinxi', 'Java程序设计基础', 'http://localhost:8080/management-system/upload/java_course.jpg'),
(8002, '2025-01-15 12:00:00', 28, 38, 'kechengxinxi', '数据结构与算法', 'http://localhost:8080/management-system/upload/dsa_course.jpg'),
(8003, '2025-01-15 12:00:00', 29, 39, 'kechengxinxi', '数据库系统原理', 'http://localhost:8080/management-system/upload/database_course.jpg'),
(8004, '2025-01-15 12:00:00', 30, 40, 'kechengxinxi', '软件工程导论', 'http://localhost:8080/management-system/upload/se_course.jpg');

-- 插入课程讨论
INSERT INTO `discusskechengxinxi` VALUES 
(9001, '2025-01-15 12:00:00', 37, 27, '张三', '这门Java课程讲解得很清楚，老师很有耐心，收获很大！', '谢谢你的评价，继续加油！'),
(9002, '2025-01-15 12:00:00', 38, 28, '李四', '数据结构与算法课程很有挑战性，但学完后感觉编程能力提升了很多。', '很高兴看到你的进步，数据结构确实是编程的重要基础。'),
(9003, '2025-01-15 12:00:00', 39, 29, '王五', '数据库课程很实用，学会了SQL查询，对以后的工作很有帮助。', '数据库确实是信息系统的核心，掌握好SQL很重要。'),
(9004, '2025-01-15 12:00:00', 40, 30, '赵六', '软件工程课程让我了解了软件开发的完整流程，对项目管理有了新的认识。', '软件工程是软件开发的重要指导，希望你能在实践中运用。');

-- 插入作业讨论
INSERT INTO `discusskechengzuoye` VALUES 
(10001, '2025-01-15 12:00:00', 47, 27, '张三', 'Java基础语法练习很有帮助，通过实践加深了对概念的理解。', '实践是最好的学习方法，继续保持！'),
(10002, '2025-01-15 12:00:00', 48, 27, '张三', '面向对象编程实践让我真正理解了继承、多态等概念，收获很大。', '面向对象是Java的核心，掌握好这些概念很重要。'),
(10003, '2025-01-15 12:00:00', 49, 28, '李四', '线性表实现作业很有挑战性，但完成后对数据结构有了更深的理解。', '数据结构是算法的基础，你的理解很到位。'),
(10004, '2025-01-15 12:00:00', 50, 28, '李四', '排序算法实现让我学会了如何分析算法复杂度，对算法设计有了新的认识。', '算法复杂度分析是算法设计的重要部分，掌握得很好。');

-- 数据导入完成提示
SELECT '测试数据导入完成！' AS message; 