-- =====================================================================
-- campus_book 补充测试数据（在原始建库脚本之上追加，不改动已有数据）
-- 生成时间：2026-11-25
-- 说明：
--   1. 所有新记录 ID 从各表当前最大值之后连续递增；
--   2. 密码统一 SHA2('pass123',256)；
--   3. 每笔 completed 订单对应已置 sold 的挂单，在途订单对应 locked 挂单，
--      买家与卖家不同（满足 trg_order_no_self 触发器约束）；
--   4. credit_log 只记录"订单完成"类加分，与已有数据风格一致。
-- =====================================================================
USE campus_book;

-- ---------------------------------------------------------------------
-- 基础信息：学院 +4（5~8）、专业 +6（9~14）、课程 +9（11~19）
-- ---------------------------------------------------------------------
INSERT INTO college (college_name) VALUES
('外国语学院'),('数学与统计学院'),('化学化工学院'),('生命科学学院');

INSERT INTO major (major_name, college_id) VALUES
('英语',5),('翻译',5),('信息与计算科学',6),('化学',7),('生物科学',8),('生物技术',8);

INSERT INTO course (course_name, teacher, college_id) VALUES
('大学英语','赵老师',5),('概率论与数理统计','钱老师',6),('离散数学','孙老师',1),
('计算机网络','周老师',1),('编译原理','吴老师',1),('有机化学','郑老师',7),
('生物化学','冯老师',8),('翻译理论与实践','陈老师',5),('计算机组成原理','唐老师',1);

-- ---------------------------------------------------------------------
-- 教材 +13（book_id 13~25，ISBN 均与已有不重复）
-- ---------------------------------------------------------------------
INSERT INTO book (isbn, title, author, publisher, edition, price_new, course_id) VALUES
('9787560088331','大学英语精读','董亚芬','上海外语教育出版社','第3版',42.00,11),
('9787040207380','概率论与数理统计','盛骤','高等教育出版社','第4版',38.00,12),
('9787111213829','离散数学及其应用','Kenneth Rosen','机械工业出版社','第7版',78.00,13),
('9787115427927','计算机网络','谢希仁','电子工业出版社','第7版',55.00,14),
('9787111213867','编译原理','张素琴','清华大学出版社','第2版',45.00,15),
('9787122169577','有机化学','高鸿宾','化学工业出版社','第4版',52.00,16),
('9787040261968','生物化学简明教程','罗纪盛','高等教育出版社','第4版',36.00,17),
('9787040303590','英汉翻译教程','张培基','上海外语教育出版社','第2版',32.00,18),
('9787302303101','Java语言程序设计','邵丽萍','清华大学出版社','第2版',58.00,NULL),
('9787115423827','机器学习','周志华','清华大学出版社','第1版',88.00,NULL),
('9787040396638','高等数学（下册）','同济大学','高等教育出版社','第7版',43.00,4),
('9787115441059','计算机组成原理','唐朔飞','高等教育出版社','第2版',56.00,19),
('9787302448575','人工智能导论','王万良','清华大学出版社','第2版',49.00,NULL);

-- ---------------------------------------------------------------------
-- 用户 +15（user_id 16~30，学号/用户名/手机号均唯一）
-- ---------------------------------------------------------------------
INSERT INTO user (student_no, username, password_hash, nickname, phone, major_id, credit_score, reg_time) VALUES
('2025050101','liu16', SHA2('pass123',256),'计算机小刘','13800000016',1, 105,NOW()-INTERVAL 40 DAY),
('2025050102','chen17',SHA2('pass123',256),'爱看书的小陈','13800000017',2, 110,NOW()-INTERVAL 38 DAY),
('2025050201','wang18',SHA2('pass123',256),'计网小王','13800000018',3, 100,NOW()-INTERVAL 35 DAY),
('2025050202','zhao19',SHA2('pass123',256),'认真赵','13800000019',1,  95,NOW()-INTERVAL 32 DAY),
('2025060101','qian20',SHA2('pass123',256),'统计小钱','13800000020',11,115,NOW()-INTERVAL 30 DAY),
('2025060102','sun21', SHA2('pass123',256),'数据分析孙','13800000021',3, 100,NOW()-INTERVAL 28 DAY),
('2025070101','zhou22',SHA2('pass123',256),'化学周','13800000022',12,120,NOW()-INTERVAL 25 DAY),
('2025070102','wu23',  SHA2('pass123',256),'生物吴','13800000023',13,100,NOW()-INTERVAL 22 DAY),
('2025080101','xu24',  SHA2('pass123',256),'翻译徐','13800000024',10,105,NOW()-INTERVAL 20 DAY),
('2025080102','he25',  SHA2('pass123',256),'何同学','13800000025',9, 100,NOW()-INTERVAL 18 DAY),
('2025010105','gao26', SHA2('pass123',256),'高数达人','13800000026',11,125,NOW()-INTERVAL 16 DAY),
('2025010205','lin27', SHA2('pass123',256),'组成原理林','13800000027',2, 100,NOW()-INTERVAL 14 DAY),
('2025010305','luo28', SHA2('pass123',256),'罗同学','13800000028',1, 110,NOW()-INTERVAL 12 DAY),
('2025020105','xie29', SHA2('pass123',256),'谢同学','13800000029',14,100,NOW()-INTERVAL 10 DAY),
('2025030105','tang30',SHA2('pass123',256),'唐同学','13800000030',6, 105,NOW()-INTERVAL 8 DAY);

-- ---------------------------------------------------------------------
-- 挂单 +36（listing_id 21~56）
--   21~38 在售过审（18 条，书架展示）  39~42 待审（4 条，管理后台演示）
--   43~52 已售（10 条，对应 completed 订单）
--   53~56 锁定（4 条，对应在途订单）
-- ---------------------------------------------------------------------
INSERT INTO listing (seller_id, book_id, book_cond, price, description, status, audit_status, pub_time) VALUES
-- 21~38 在售过审
(16,13,'九成新',22.00,'大学英语精读，无笔记','on_sale','approved',NOW()-INTERVAL 20 DAY),
(17,14,'九五新',20.00,'概率论第4版，几乎没翻过','on_sale','approved',NOW()-INTERVAL 19 DAY),
(18,15,'八成新',38.00,'离散数学，封面有折痕','on_sale','approved',NOW()-INTERVAL 18 DAY),
(19,16,'九成新',28.00,'谢希仁计网，配套习题全','on_sale','approved',NOW()-INTERVAL 17 DAY),
(20,17,'九五新',25.00,'编译原理，重点已标','on_sale','approved',NOW()-INTERVAL 16 DAY),
(21,18,'八成新',26.00,'有机化学，轻微笔记','on_sale','approved',NOW()-INTERVAL 15 DAY),
(22,19,'全新',18.00,'生物化学简明教程，未拆封','on_sale','approved',NOW()-INTERVAL 14 DAY),
(23,20,'九成新',16.00,'英汉翻译教程，考研可用','on_sale','approved',NOW()-INTERVAL 13 DAY),
(24,21,'九成新',30.00,'Java程序设计，代码清晰','on_sale','approved',NOW()-INTERVAL 12 DAY),
(25,22,'九五新',45.00,'周志华机器学习，西瓜书','on_sale','approved',NOW()-INTERVAL 11 DAY),
(26,23,'八成新',20.00,'高数下册，前几页有笔记','on_sale','approved',NOW()-INTERVAL 10 DAY),
(27,24,'九成新',28.00,'唐朔飞组成原理，课设参考','on_sale','approved',NOW()-INTERVAL 9 DAY),
(28,25,'九五新',25.00,'人工智能导论，很新','on_sale','approved',NOW()-INTERVAL 8 DAY),
(29,1, '九成新',26.00,'数据结构C语言版，无划线','on_sale','approved',NOW()-INTERVAL 7 DAY),
(30,2, '八成新',30.00,'数据库系统概论，划重点多','on_sale','approved',NOW()-INTERVAL 6 DAY),
(16,10,'九成新',18.00,'C程序设计，基础教材','on_sale','approved',NOW()-INTERVAL 5 DAY),
(17,12,'九五新',32.00,'算法图解，彩色印刷','on_sale','approved',NOW()-INTERVAL 5 DAY),
(18,11,'八成新',35.00,'深度学习入门，鱼书','on_sale','approved',NOW()-INTERVAL 4 DAY),
-- 39~42 待审
(19,7, '九成新',20.00,'会计学基础，考初级可用','on_sale','pending',NOW()-INTERVAL 3 DAY),
(20,8, '九五新',38.00,'中国文学史，四卷合售','on_sale','pending',NOW()-INTERVAL 2 DAY),
(21,5, '八成新',16.00,'线性代数，便宜出','on_sale','pending',NOW()-INTERVAL 2 DAY),
(22,9, '九成新',24.00,'大学物理，带习题册','on_sale','pending',NOW()-INTERVAL 1 DAY),
-- 43~52 已售（对应订单 11~20）
(23,3, '九五新',45.00,'操作系统导论，已成交','sold','approved',NOW()-INTERVAL 25 DAY),
(24,4, '八成新',22.00,'高数上册，已出','sold','approved',NOW()-INTERVAL 24 DAY),
(25,6, '九成新',36.00,'管理学原理，已出','sold','approved',NOW()-INTERVAL 23 DAY),
(26,14,'九五新',19.00,'概率论，已成交','sold','approved',NOW()-INTERVAL 22 DAY),
(27,16,'八成新',30.00,'计网，已成交','sold','approved',NOW()-INTERVAL 21 DAY),
(28,22,'九五新',48.00,'西瓜书，已成交','sold','approved',NOW()-INTERVAL 20 DAY),
(29,1, '八成新',26.00,'数据结构，已成交','sold','approved',NOW()-INTERVAL 19 DAY),
(30,2, '九成新',30.00,'数据库概论，已成交','sold','approved',NOW()-INTERVAL 18 DAY),
(16,10,'九成新',18.00,'C程序设计，已成交','sold','approved',NOW()-INTERVAL 17 DAY),
(17,12,'九五新',32.00,'算法图解，已成交','sold','approved',NOW()-INTERVAL 16 DAY),
-- 53~56 锁定（对应在途订单 21~24）
(18,15,'八成新',38.00,'离散数学，交易锁定中','locked','approved',NOW()-INTERVAL 15 DAY),
(19,17,'九五新',25.00,'编译原理，交易锁定中','locked','approved',NOW()-INTERVAL 14 DAY),
(20,18,'八成新',26.00,'有机化学，交易锁定中','locked','approved',NOW()-INTERVAL 13 DAY),
(21,19,'全新',18.00,'生物化学，交易锁定中','locked','approved',NOW()-INTERVAL 12 DAY);

-- ---------------------------------------------------------------------
-- 订单 +14（order_id 11~24）
--   completed：11~20 → 挂单 43~52；在途：21~24 → 挂单 53~56
--   买家与卖家均不同，满足禁止自购触发器
-- ---------------------------------------------------------------------
INSERT INTO sale_order (listing_id, buyer_id, amount, status, create_time, complete_time) VALUES
(43,29,45.00,'completed',NOW()-INTERVAL 24 DAY,NOW()-INTERVAL 22 DAY),
(44,30,22.00,'completed',NOW()-INTERVAL 23 DAY,NOW()-INTERVAL 21 DAY),
(45,16,36.00,'completed',NOW()-INTERVAL 22 DAY,NOW()-INTERVAL 20 DAY),
(46,17,19.00,'completed',NOW()-INTERVAL 21 DAY,NOW()-INTERVAL 19 DAY),
(47,18,30.00,'completed',NOW()-INTERVAL 20 DAY,NOW()-INTERVAL 18 DAY),
(48,19,48.00,'completed',NOW()-INTERVAL 19 DAY,NOW()-INTERVAL 17 DAY),
(49,20,26.00,'completed',NOW()-INTERVAL 18 DAY,NOW()-INTERVAL 16 DAY),
(50,21,30.00,'completed',NOW()-INTERVAL 17 DAY,NOW()-INTERVAL 15 DAY),
(51,22,18.00,'completed',NOW()-INTERVAL 16 DAY,NOW()-INTERVAL 14 DAY),
(52,23,32.00,'completed',NOW()-INTERVAL 15 DAY,NOW()-INTERVAL 13 DAY),
(53,24,38.00,'shipped',   NOW()-INTERVAL 14 DAY,NULL),
(54,25,25.00,'paid',      NOW()-INTERVAL 13 DAY,NULL),
(55,26,26.00,'pending_pay',NOW()-INTERVAL 12 DAY,NULL),
(56,27,18.00,'paid',      NOW()-INTERVAL 11 DAY,NULL);

-- ---------------------------------------------------------------------
-- 评价 +10（review_id 6~15，对应订单 11~20）
-- ---------------------------------------------------------------------
-- 注：原库 order_id 自增值曾跳过 11，新增订单实际为 12~25
INSERT INTO review (order_id, reviewer_id, reviewee_id, rating, content, create_time) VALUES
(12,29,23,5,'书很新，物流也快，好评！',NOW()-INTERVAL 22 DAY),
(13,30,24,4,'内容完整，有少量划线',NOW()-INTERVAL 21 DAY),
(14,16,25,5,'管理学考研必备，推荐',NOW()-INTERVAL 20 DAY),
(15,17,26,5,'概率论复习全靠它，价格实惠',NOW()-INTERVAL 19 DAY),
(16,18,27,4,'计网书没问题，发货稍慢',NOW()-INTERVAL 18 DAY),
(17,19,28,5,'西瓜书正版，性价比高',NOW()-INTERVAL 17 DAY),
(18,20,29,5,'数据结构无划线，很满意',NOW()-INTERVAL 16 DAY),
(19,21,30,4,'划重点较多，但内容齐全',NOW()-INTERVAL 15 DAY),
(20,22,16,5,'卖家细心，包装严实',NOW()-INTERVAL 14 DAY),
(21,23,17,5,'算法图解印刷清晰，好评',NOW()-INTERVAL 13 DAY);

-- ---------------------------------------------------------------------
-- 求购 +8（want_id 6~13）
-- ---------------------------------------------------------------------
INSERT INTO want (buyer_id, book_id, max_price, status, create_time) VALUES
(16,2, 30.00,'open',   NOW()-INTERVAL 15 DAY),
(17,3, 40.00,'open',   NOW()-INTERVAL 14 DAY),
(18,16,35.00,'open',   NOW()-INTERVAL 13 DAY),
(19,22,50.00,'open',   NOW()-INTERVAL 12 DAY),
(20,24,35.00,'matched',NOW()-INTERVAL 11 DAY),
(21,25,30.00,'open',   NOW()-INTERVAL 10 DAY),
(22,10,22.00,'closed', NOW()-INTERVAL 9 DAY),
(23,12,38.00,'open',   NOW()-INTERVAL 8 DAY);

-- ---------------------------------------------------------------------
-- 留言议价 +10（msg_id 6~15）
-- ---------------------------------------------------------------------
INSERT INTO message (listing_id, sender_id, content, offer_price, create_time) VALUES
(21,29,'这本书还在吗？',NULL,NOW()-INTERVAL 18 DAY),
(21,16,'在的，可以小刀',NULL,NOW()-INTERVAL 18 DAY),
(22,30,'25 出吗？',25.00,NOW()-INTERVAL 15 DAY),
(23,17,'能便宜点吗？',40.00,NOW()-INTERVAL 14 DAY),
(24,18,'有笔记吗？',NULL,NOW()-INTERVAL 13 DAY),
(25,19,'包邮吗？',NULL,NOW()-INTERVAL 12 DAY),
(26,20,'全新未拆？能拍实物图吗',NULL,NOW()-INTERVAL 10 DAY),
(28,21,'28 收可以吗？',28.00,NOW()-INTERVAL 9 DAY),
(30,22,'高数下册几成新？',NULL,NOW()-INTERVAL 6 DAY),
(31,23,'西瓜书还有吗？',NULL,NOW()-INTERVAL 5 DAY);

-- ---------------------------------------------------------------------
-- 收藏 +12
-- ---------------------------------------------------------------------
INSERT INTO favorite (user_id, listing_id, create_time) VALUES
(29,21,NOW()-INTERVAL 18 DAY),(29,25,NOW()-INTERVAL 17 DAY),
(30,22,NOW()-INTERVAL 15 DAY),(30,28,NOW()-INTERVAL 14 DAY),
(16,24,NOW()-INTERVAL 12 DAY),(17,31,NOW()-INTERVAL 11 DAY),
(18,32,NOW()-INTERVAL 10 DAY),(19,33,NOW()-INTERVAL 9 DAY),
(20,34,NOW()-INTERVAL 8 DAY), (21,35,NOW()-INTERVAL 7 DAY),
(22,36,NOW()-INTERVAL 6 DAY), (23,37,NOW()-INTERVAL 5 DAY);

-- ---------------------------------------------------------------------
-- 举报 +3（report_id 2~4）
-- ---------------------------------------------------------------------
INSERT INTO report (reporter_id, listing_id, reason, status, create_time) VALUES
(29,39,'图片与实物不符，疑似盗版', 'pending',  NOW()-INTERVAL 9 DAY),
(30,15,'描述严重夸大，书页缺损',   'dismissed',NOW()-INTERVAL 7 DAY),
(16,14,'价格明显虚高，疑为刷单',   'dismissed',NOW()-INTERVAL 5 DAY);

-- ---------------------------------------------------------------------
-- 信用流水 +10（log_id 6~15，与订单 11~20 完成对应）
-- ---------------------------------------------------------------------
INSERT INTO credit_log (user_id, delta, reason, ref_order_id, create_time) VALUES
(23,5,'订单 #12 完成',12,NOW()-INTERVAL 22 DAY),
(24,5,'订单 #13 完成',13,NOW()-INTERVAL 21 DAY),
(25,5,'订单 #14 完成',14,NOW()-INTERVAL 20 DAY),
(26,5,'订单 #15 完成',15,NOW()-INTERVAL 19 DAY),
(27,5,'订单 #16 完成',16,NOW()-INTERVAL 18 DAY),
(28,5,'订单 #17 完成',17,NOW()-INTERVAL 17 DAY),
(29,5,'订单 #18 完成',18,NOW()-INTERVAL 16 DAY),
(30,5,'订单 #19 完成',19,NOW()-INTERVAL 15 DAY),
(16,5,'订单 #20 完成',20,NOW()-INTERVAL 14 DAY),
(17,5,'订单 #21 完成',21,NOW()-INTERVAL 13 DAY);
