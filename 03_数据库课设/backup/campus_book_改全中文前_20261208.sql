-- =====================================================================
-- 校园二手书交易平台数据库 · 建库脚本
-- 适用：MySQL 8.0+（InnoDB / utf8mb4）
-- 期末课程设计配套：13 张表 + 4 视图 + 4 触发器 + 2 存储过程 + 测试数据
-- =====================================================================

DROP DATABASE IF EXISTS campus_book;
CREATE DATABASE campus_book DEFAULT CHARSET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE campus_book;

-- ---------------------------------------------------------------------
-- 一、基础信息表（学院 / 专业 / 课程 / 教材）
-- ---------------------------------------------------------------------
CREATE TABLE college (
    college_id   INT PRIMARY KEY AUTO_INCREMENT COMMENT '学院编号',
    college_name VARCHAR(50) NOT NULL UNIQUE COMMENT '学院名称'
) COMMENT '学院';

CREATE TABLE major (
    major_id    INT PRIMARY KEY AUTO_INCREMENT COMMENT '专业编号',
    major_name  VARCHAR(50) NOT NULL COMMENT '专业名称',
    college_id  INT NOT NULL COMMENT '所属学院',
    CONSTRAINT fk_major_college FOREIGN KEY (college_id) REFERENCES college(college_id)
) COMMENT '专业';

CREATE TABLE course (
    course_id   INT PRIMARY KEY AUTO_INCREMENT COMMENT '课程编号',
    course_name VARCHAR(60) NOT NULL COMMENT '课程名称',
    teacher     VARCHAR(30) COMMENT '授课教师',
    college_id  INT COMMENT '开课学院',
    CONSTRAINT fk_course_college FOREIGN KEY (college_id) REFERENCES college(college_id)
) COMMENT '课程';

CREATE TABLE book (
    book_id    INT PRIMARY KEY AUTO_INCREMENT COMMENT '教材编号',
    isbn       CHAR(13) NOT NULL UNIQUE COMMENT 'ISBN书号',
    title      VARCHAR(100) NOT NULL COMMENT '书名',
    author     VARCHAR(60) COMMENT '作者',
    publisher  VARCHAR(60) COMMENT '出版社',
    edition    VARCHAR(20) DEFAULT '第1版' COMMENT '版次',
    price_new  DECIMAL(8,2) NOT NULL CHECK (price_new >= 0) COMMENT '新书定价(元)',
    course_id  INT COMMENT '相关课程',
    CONSTRAINT fk_book_course FOREIGN KEY (course_id) REFERENCES course(course_id)
) COMMENT '教材元数据';

-- ---------------------------------------------------------------------
-- 二、用户与商品
-- ---------------------------------------------------------------------
CREATE TABLE user (
    user_id      INT PRIMARY KEY AUTO_INCREMENT COMMENT '用户编号',
    student_no   CHAR(10) NOT NULL UNIQUE COMMENT '学号',
    username     VARCHAR(30) NOT NULL UNIQUE COMMENT '登录用户名',
    password_hash CHAR(64) NOT NULL COMMENT '密码摘要(SHA-256)',
    nickname     VARCHAR(30) NOT NULL COMMENT '昵称',
    phone        CHAR(11) UNIQUE COMMENT '手机号',
    major_id     INT COMMENT '所属专业',
    role         ENUM('student','admin') NOT NULL DEFAULT 'student' COMMENT '角色:student学生/admin管理员',
    credit_score INT NOT NULL DEFAULT 100 CHECK (credit_score BETWEEN 0 AND 150) COMMENT '信用分(0-150,初始100)',
    reg_time     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '注册时间',
    status       ENUM('active','banned') NOT NULL DEFAULT 'active' COMMENT '账号状态:active正常/banned封禁',
    CONSTRAINT fk_user_major FOREIGN KEY (major_id) REFERENCES major(major_id)
) COMMENT '用户（信用分体系）';

CREATE TABLE listing (
    listing_id   INT PRIMARY KEY AUTO_INCREMENT COMMENT '挂单编号',
    seller_id    INT NOT NULL COMMENT '卖家ID',
    book_id      INT NOT NULL COMMENT '教材ID',
    book_cond    ENUM('全新','九五新','九成新','八成新','有笔记') NOT NULL DEFAULT '九成新' COMMENT '成色',
    price        DECIMAL(8,2) NOT NULL CHECK (price > 0) COMMENT '售价(元)',
    description  VARCHAR(300) COMMENT '商品描述',
    status       ENUM('on_sale','locked','sold','removed') NOT NULL DEFAULT 'on_sale' COMMENT '挂单状态:on_sale在售/locked交易锁定/sold已售/removed已下架',
    audit_status ENUM('pending','approved','rejected') NOT NULL DEFAULT 'pending' COMMENT '审核状态:pending待审/approved通过/rejected驳回',
    pub_time     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '发布时间',
    CONSTRAINT fk_listing_seller FOREIGN KEY (seller_id) REFERENCES user(user_id),
    CONSTRAINT fk_listing_book   FOREIGN KEY (book_id)   REFERENCES book(book_id),
    INDEX idx_listing_status (status, audit_status),
    INDEX idx_listing_book (book_id)
) COMMENT '二手书挂单';

-- ---------------------------------------------------------------------
-- 三、交易与互动
-- ---------------------------------------------------------------------
CREATE TABLE sale_order (
    order_id      INT PRIMARY KEY AUTO_INCREMENT COMMENT '订单编号',
    listing_id    INT NOT NULL COMMENT '关联挂单',
    buyer_id      INT NOT NULL COMMENT '买家ID',
    amount        DECIMAL(8,2) NOT NULL COMMENT '成交金额(元)',
    status        ENUM('pending_pay','paid','shipped','completed','cancelled')
                  NOT NULL DEFAULT 'pending_pay' COMMENT '订单状态:pending_pay待付款/paid已付款/shipped已发货/completed已完成/cancelled已取消',
    create_time   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '下单时间',
    complete_time DATETIME COMMENT '完成时间',
    CONSTRAINT fk_order_listing FOREIGN KEY (listing_id) REFERENCES listing(listing_id),
    CONSTRAINT fk_order_buyer   FOREIGN KEY (buyer_id)   REFERENCES user(user_id),
    INDEX idx_order_buyer (buyer_id, status)
) COMMENT '订单（状态机）';

CREATE TABLE review (
    review_id   INT PRIMARY KEY AUTO_INCREMENT COMMENT '评价编号',
    order_id    INT NOT NULL COMMENT '关联订单',
    reviewer_id INT NOT NULL COMMENT '评价人(买家)',
    reviewee_id INT NOT NULL COMMENT '被评价人(卖家)',
    rating      TINYINT NOT NULL CHECK (rating BETWEEN 1 AND 5) COMMENT '评分1-5星',
    content     VARCHAR(200) COMMENT '评价内容',
    create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '评价时间',
    CONSTRAINT fk_review_order FOREIGN KEY (order_id) REFERENCES sale_order(order_id),
    CONSTRAINT uq_review UNIQUE (order_id, reviewer_id)
) COMMENT '交易互评（一单一评/人）';

CREATE TABLE want (
    want_id     INT PRIMARY KEY AUTO_INCREMENT COMMENT '求购编号',
    buyer_id    INT NOT NULL COMMENT '求购人ID',
    book_id     INT NOT NULL COMMENT '目标教材ID',
    max_price   DECIMAL(8,2) NOT NULL CHECK (max_price > 0) COMMENT '心理最高价(元)',
    status      ENUM('open','matched','closed') NOT NULL DEFAULT 'open' COMMENT '求购状态:open求购中/matched已匹配/closed已关闭',
    create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '发布时间',
    CONSTRAINT fk_want_buyer FOREIGN KEY (buyer_id) REFERENCES user(user_id),
    CONSTRAINT fk_want_book  FOREIGN KEY (book_id)  REFERENCES book(book_id)
) COMMENT '求购单';

CREATE TABLE message (
    msg_id      INT PRIMARY KEY AUTO_INCREMENT COMMENT '留言编号',
    listing_id  INT NOT NULL COMMENT '关联挂单',
    sender_id   INT NOT NULL COMMENT '留言人ID',
    content     VARCHAR(200) NOT NULL COMMENT '留言内容',
    offer_price DECIMAL(8,2) COMMENT '议价出价(元,可空)',
    create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '留言时间',
    CONSTRAINT fk_msg_listing FOREIGN KEY (listing_id) REFERENCES listing(listing_id),
    CONSTRAINT fk_msg_sender  FOREIGN KEY (sender_id)  REFERENCES user(user_id)
) COMMENT '留言与议价';

CREATE TABLE favorite (
    user_id    INT NOT NULL COMMENT '收藏用户ID',
    listing_id INT NOT NULL COMMENT '收藏的挂单ID',
    create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '收藏时间',
    PRIMARY KEY (user_id, listing_id),
    CONSTRAINT fk_fav_user FOREIGN KEY (user_id) REFERENCES user(user_id),
    CONSTRAINT fk_fav_listing FOREIGN KEY (listing_id) REFERENCES listing(listing_id)
) COMMENT '收藏';

CREATE TABLE report (
    report_id   INT PRIMARY KEY AUTO_INCREMENT COMMENT '举报编号',
    reporter_id INT NOT NULL COMMENT '举报人ID',
    listing_id  INT NOT NULL COMMENT '被举报挂单ID',
    reason      VARCHAR(200) NOT NULL COMMENT '举报理由',
    status      ENUM('pending','resolved','dismissed') NOT NULL DEFAULT 'pending' COMMENT '处理状态:pending待处理/resolved已受理下架/dismissed已驳回',
    create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '举报时间',
    CONSTRAINT fk_report_user    FOREIGN KEY (reporter_id) REFERENCES user(user_id),
    CONSTRAINT fk_report_listing FOREIGN KEY (listing_id)  REFERENCES listing(listing_id)
) COMMENT '举报';

CREATE TABLE credit_log (
    log_id       INT PRIMARY KEY AUTO_INCREMENT COMMENT '流水编号',
    user_id      INT NOT NULL COMMENT '所属用户ID',
    delta        INT NOT NULL COMMENT '分值变动(+5/-10)',
    reason       VARCHAR(100) NOT NULL COMMENT '变动原因',
    ref_order_id INT COMMENT '关联订单ID',
    create_time  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '发生时间',
    CONSTRAINT fk_credit_user FOREIGN KEY (user_id) REFERENCES user(user_id)
) COMMENT '信用分流水（触发器自动写入）';

-- ---------------------------------------------------------------------
-- 四、视图
-- ---------------------------------------------------------------------
-- 1. 在售书架：挂单 + 教材 + 卖家信用一目了然
CREATE VIEW v_on_sale_books AS
SELECT l.listing_id, b.title, b.isbn, b.author, b.price_new,
       l.book_cond, l.price, u.nickname AS seller, u.credit_score,
       c.course_name
FROM listing l
JOIN book b ON l.book_id = b.book_id
JOIN user u ON l.seller_id = u.user_id
LEFT JOIN course c ON b.course_id = c.course_id
WHERE l.status = 'on_sale' AND l.audit_status = 'approved';

-- 2. 热销教材榜：按成交量
CREATE VIEW v_hot_books AS
SELECT b.book_id, b.title, COUNT(o.order_id) AS 销量,
       ROUND(AVG(r.rating), 2) AS 平均评分
FROM book b
JOIN listing l ON l.book_id = b.book_id
JOIN sale_order o ON o.listing_id = l.listing_id AND o.status = 'completed'
LEFT JOIN review r ON r.order_id = o.order_id
GROUP BY b.book_id, b.title
ORDER BY 销量 DESC;

-- 3. 各学院交易统计
CREATE VIEW v_college_stats AS
SELECT col.college_name,
       COUNT(o.order_id) AS 成交单数,
       IFNULL(SUM(o.amount), 0) AS 交易总额
FROM college col
JOIN major m ON m.college_id = col.college_id
JOIN user u ON u.major_id = m.major_id
JOIN sale_order o ON o.buyer_id = u.user_id AND o.status = 'completed'
GROUP BY col.college_id, col.college_name;

-- 4. 用户信用总览：信用分 + 成交量 + 平均获评
CREATE VIEW v_user_summary AS
SELECT u.user_id, u.nickname, u.credit_score,
       (SELECT COUNT(*) FROM sale_order o
         JOIN listing l ON o.listing_id = l.listing_id
         WHERE l.seller_id = u.user_id AND o.status = 'completed') AS 累计卖出,
       (SELECT ROUND(AVG(r.rating),2) FROM review r
         WHERE r.reviewee_id = u.user_id) AS 平均获评
FROM user u WHERE u.role = 'student';

-- ---------------------------------------------------------------------
-- 五、触发器
-- ---------------------------------------------------------------------
DELIMITER $$

-- 1. 禁止购买自己挂的单
CREATE TRIGGER trg_order_no_self BEFORE INSERT ON sale_order
FOR EACH ROW
BEGIN
    DECLARE v_seller INT;
    SELECT seller_id INTO v_seller FROM listing WHERE listing_id = NEW.listing_id;
    IF v_seller = NEW.buyer_id THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = '不能购买自己发布的挂单';
    END IF;
END$$

-- 2. 订单状态机校验（非法流转直接拒绝）
CREATE TRIGGER trg_order_flow BEFORE UPDATE ON sale_order
FOR EACH ROW
BEGIN
    IF NOT (
           (OLD.status = 'pending_pay' AND NEW.status IN ('paid','cancelled'))
        OR (OLD.status = 'paid'       AND NEW.status IN ('shipped','cancelled'))
        OR (OLD.status = 'shipped'    AND NEW.status = 'completed')
        OR (OLD.status = NEW.status)
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = '非法的订单状态流转';
    END IF;
END$$

-- 3. 订单完成：挂单置 sold + 卖家信用 +5 并写流水；订单取消：锁定挂单回架
CREATE TRIGGER trg_order_after AFTER UPDATE ON sale_order
FOR EACH ROW
BEGIN
    DECLARE v_seller INT;
    SELECT seller_id INTO v_seller FROM listing WHERE listing_id = NEW.listing_id;

    IF NEW.status = 'completed' AND OLD.status <> 'completed' THEN
        UPDATE listing SET status = 'sold' WHERE listing_id = NEW.listing_id;
        UPDATE user SET credit_score = credit_score + 5
         WHERE user_id = v_seller AND credit_score <= 145;
        INSERT INTO credit_log(user_id, delta, reason, ref_order_id)
        VALUES (v_seller, 5, CONCAT('订单 #', NEW.order_id, ' 完成'), NEW.order_id);
    END IF;

    IF NEW.status = 'cancelled' AND OLD.status IN ('pending_pay','paid') THEN
        UPDATE listing SET status = 'on_sale'
         WHERE listing_id = NEW.listing_id AND status = 'locked';
    END IF;
END$$

-- 4. 举报处理联动：举报被受理 → 挂单下架
CREATE TRIGGER trg_report_resolve AFTER UPDATE ON report
FOR EACH ROW
BEGIN
    IF NEW.status = 'resolved' AND OLD.status = 'pending' THEN
        UPDATE listing SET status = 'removed' WHERE listing_id = NEW.listing_id;
    END IF;
END$$

DELIMITER ;

-- ---------------------------------------------------------------------
-- 六、存储过程
-- ---------------------------------------------------------------------
DELIMITER $$

-- 1. 下单（事务）：校验在售+过审 → 锁定挂单 → 生成订单
CREATE PROCEDURE sp_place_order(IN p_listing_id INT, IN p_buyer_id INT)
BEGIN
    DECLARE v_status  VARCHAR(10);
    DECLARE v_audit   VARCHAR(10);
    DECLARE v_price   DECIMAL(8,2);
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;
    SELECT status, audit_status, price INTO v_status, v_audit, v_price
      FROM listing WHERE listing_id = p_listing_id FOR UPDATE;

    IF v_status <> 'on_sale' OR v_audit <> 'approved' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = '挂单不可购买（未过审/已下架/已被锁定）';
    END IF;

    UPDATE listing SET status = 'locked' WHERE listing_id = p_listing_id;
    INSERT INTO sale_order(listing_id, buyer_id, amount) VALUES (p_listing_id, p_buyer_id, v_price);
    COMMIT;
END$$

-- 2. 求购匹配：新书挂单价格 <= 求购心理价 时自动置 matched
CREATE PROCEDURE sp_match_want(IN p_book_id INT, IN p_price DECIMAL(8,2), OUT p_matched INT)
BEGIN
    UPDATE want SET status = 'matched'
     WHERE book_id = p_book_id AND status = 'open' AND max_price >= p_price;
    SET p_matched = ROW_COUNT();
END$$

DELIMITER ;

-- ---------------------------------------------------------------------
-- 七、测试数据
-- ---------------------------------------------------------------------
INSERT INTO college (college_name) VALUES
('计算机与信息工程学院'),('文学院'),('经济与管理学院'),('物理学院');

INSERT INTO major (major_name, college_id) VALUES
('软件工程',1),('计算机科学',1),('数据科学',1),
('汉语言文学',2),('工商管理',3),('会计学',3),
('物理学',4),('应用物理',4);

INSERT INTO user (student_no, username, password_hash, nickname, phone, major_id, credit_score) VALUES
('2025010101','zhang01',SHA2('pass123',256),'书虫小张','13800000001',1,110),
('2025010102','li02',   SHA2('pass123',256),'学妹小李','13800000002',1,100),
('2025010201','wang03', SHA2('pass123',256),'码农田','13800000003',2,95),
('2025010202','zhao04', SHA2('pass123',256),'赵同学','13800000004',2,120),
('2025010301','sun05',  SHA2('pass123',256),'数据挖掘机','13800000005',3,105),
('2025020101','zhou06', SHA2('pass123',256),'文学青年','13800000006',4,100),
('2025020102','wu07',   SHA2('pass123',256),'夜读书','13800000007',4,90),
('2025030101','zheng08',SHA2('pass123',256),'管院小郑','13800000008',5,100),
('2025030102','feng09', SHA2('pass123',256),'会计小冯','13800000009',6,115),
('2025040101','chen10', SHA2('pass123',256),'物理陈','13800000010',7,100),
('2025040102','chu11',  SHA2('pass123',256),'褚同学','13800000011',8,100),
('2025010103','wei12',  SHA2('pass123',256),'二手书大王','13800000012',1,130),
('2025010203','jiang13',SHA2('pass123',256),'算法小江','13800000013',2,100),
('2025030103','han14',  SHA2('pass123',256),'经管小韩','13800000014',5,100),
('2025020103','yang15', SHA2('pass123',256),'诗词雅舍','13800000015',4,100);

INSERT INTO course (course_name, teacher, college_id) VALUES
('数据结构','王教授',1),('数据库原理','李教授',1),('操作系统','刘教授',1),
('高等数学','陈老师',4),('线性代数','孙老师',4),
('管理学原理','周教授',3),('会计学基础','吴老师',3),
('古代文学史','郑教授',2),('大学物理','冯老师',4),('C语言程序设计','王老师',1);

INSERT INTO book (isbn, title, author, publisher, edition, price_new, course_id) VALUES
('9787111213828','数据结构（C语言版）','严蔚敏','清华大学出版社','第2版',49.00,1),
('9787111558422','数据库系统概论','王珊','高等教育出版社','第6版',59.00,2),
('9787111634326','操作系统导论','Remzi','人民邮电出版社','第1版',89.00,3),
('9787040396614','高等数学（上册）','同济大学','高等教育出版社','第7版',45.00,4),
('9787040396621','线性代数','同济大学','高等教育出版社','第6版',39.00,5),
('9787111703510','管理学原理','罗宾斯','机械工业出版社','第13版',79.00,6),
('9787542965789','会计学基础','葛家澍','立信会计出版社','第5版',42.00,7),
('9787040501698','中国文学史','袁行霈','高等教育出版社','第3版',68.00,8),
('9787040396782','大学物理学','赵凯华','高等教育出版社','第4版',55.00,9),
('9787302481447','C程序设计','谭浩强','清华大学出版社','第5版',36.00,10),
('9787115546081','深度学习入门','斋藤康毅','人民邮电出版社','第1版',69.00,NULL),
('9787121362217','算法图解','巴尔加罗','人民邮电出版社','第1版',59.00,1);

INSERT INTO listing (seller_id, book_id, book_cond, price, description, status, audit_status) VALUES
(1, 1, '九成新', 25.00, '数据结构教材，无笔记划线', 'sold','approved'),
(2, 2, '九五新', 35.00, '数据库原理，老师划重点少', 'locked','approved'),
(3, 3, '八成新', 50.00, '操作系统导论，封面轻微磨损', 'on_sale','approved'),
(4, 1, '有笔记', 15.00, '有铅笔笔记，字迹工整可参考', 'sold','approved'),
(5, 4, '九成新', 20.00, '高数上册，附赠草稿本', 'on_sale','approved'),
(6, 8, '九五新', 45.00, '中国文学史第一卷', 'on_sale','approved'),
(7, 8, '八成新', 30.00, '文学史，有少量荧光笔', 'on_sale','approved'),
(8, 6, '九成新', 40.00, '管理学原理，考研可用', 'on_sale','approved'),
(9, 7, '全新',   32.00, '会计学基础，全新未拆', 'locked','approved'),
(10,9, '九成新', 28.00, '大学物理，配习题册', 'on_sale','approved'),
(11,5, '九成新', 18.00, '线代，期末复习神器', 'on_sale','approved'),
(12,2, '九五新', 38.00, '数据库概论，包正版', 'locked','approved'),
(12,10,'九成新', 15.00, 'C语言程序设计，谭浩强', 'on_sale','approved'),
(13,11,'九五新', 45.00, '深度学习入门，鱼书', 'locked','approved'),
(14,6, '八成新', 35.00, '管理学，有笔记', 'on_sale','pending'),
(15,9, '有笔记', 22.00, '大学物理，笔记超全', 'sold','approved'),
(1, 12,'九五新', 40.00, '算法图解，图解入门', 'on_sale','approved'),
(3, 12,'九成新', 35.00, '算法图解，九成新', 'on_sale','approved'),
(2, 3, '九成新', 48.00, '操作系统导论转手', 'sold','approved'),
(5, 5, '九五新', 20.00, '线性代数，无笔记', 'sold','approved');

INSERT INTO sale_order (listing_id, buyer_id, amount, status, complete_time) VALUES
(20, 2, 20.00, 'completed', NOW() - INTERVAL 3 DAY),   -- 学妹小李买线代
(19, 4, 48.00, 'completed', NOW() - INTERVAL 5 DAY),   -- 赵同学买操作系统
(1,  5, 25.00, 'completed', NOW() - INTERVAL 1 DAY),   -- 数据挖掘机买数据结构
(2, 13,35.00, 'shipped',    NULL),                     -- 算法小江买数据库（发货中）
(12,3, 38.00, 'pending_pay',NULL),                     -- 码农田买数据库概论
(14,1, 45.00, 'pending_pay',NULL),                     -- 书虫小张买鱼书
(16,8, 22.00, 'completed',  NOW() - INTERVAL 2 DAY),   -- 管院小郑买物理笔记
(9, 6, 32.00, 'paid',       NULL),                     -- 文学青年买会计书
(17,2, 40.00, 'cancelled',  NULL),                     -- 已取消，挂单仍在架
(4, 11,15.00, 'completed',  NOW() - INTERVAL 7 DAY);   -- 褚同学买有笔记数据结构

INSERT INTO review (order_id, reviewer_id, reviewee_id, rating, content) VALUES
(1, 2, 5,  5, '书很干净，卖家还送了草稿本，好评！'),
(2, 4, 2,  4, '物流慢了点，书没问题'),
(3, 5, 1,  5, '正品，价格实惠'),
(7, 8, 15, 5, '笔记超级详细，救了我期末'),
(10,11,4,  3, '笔记比想象中少一些');

INSERT INTO want (buyer_id, book_id, max_price, status) VALUES
(2, 3, 50.00, 'open'),
(13,1, 22.00, 'open'),
(8, 7, 30.00, 'open'),
(6, 9, 25.00, 'open'),
(11,10,18.00, 'open');

INSERT INTO message (listing_id, sender_id, content, offer_price) VALUES
(1, 2, '同学，20 收吗？', 20.00),
(1, 1, '最低 23，包邮', NULL),
(2, 13, '书里有划线吗？', NULL),
(14,1, '45 出吗？', 45.00),
(9, 6, '全新未拆？能看下实物图吗', NULL);

INSERT INTO favorite (user_id, listing_id) VALUES
(2,2),(2,14),(13,2),(13,17),(8,9),(5,18),(11,4),(6,16);

INSERT INTO report (reporter_id, listing_id, reason, status) VALUES
(5, 15, '疑似盗版影印书', 'pending');

INSERT INTO credit_log (user_id, delta, reason, ref_order_id) VALUES
(5,  5, '订单 #1 完成', 1),
(2,  5, '订单 #2 完成', 2),
(1,  5, '订单 #3 完成', 3),
(15, 5, '订单 #7 完成', 7),
(4,  5, '订单 #10 完成', 10);

-- ---------------------------------------------------------------------
-- 八、示例查询（课设说明书可直接引用）
-- ---------------------------------------------------------------------
-- Q1  在售书架（视图）
SELECT * FROM v_on_sale_books ORDER BY price;
-- Q2  热销教材榜（视图）
SELECT * FROM v_hot_books LIMIT 5;
-- Q3  各学院交易统计（视图）
SELECT * FROM v_college_stats;
-- Q4  用户信用总览（视图）
SELECT * FROM v_user_summary ORDER BY credit_score DESC;
-- Q5  某书的全部在售挂单（按价格升序）
SELECT l.listing_id, u.nickname, l.book_cond, l.price
  FROM listing l JOIN user u ON l.seller_id = u.user_id
 WHERE l.book_id = 2 AND l.status = 'on_sale'
 ORDER BY l.price;
-- Q6  每位卖家发布的挂单数与平均定价
SELECT u.nickname, COUNT(*) AS cnt, ROUND(AVG(l.price),2) AS avg_price
  FROM listing l JOIN user u ON l.seller_id = u.user_id
 GROUP BY u.user_id, u.nickname HAVING cnt >= 1;
-- Q7  买过 2 单以上的买家及其消费总额
SELECT u.nickname, COUNT(*) AS orders, SUM(o.amount) AS total
  FROM sale_order o JOIN user u ON o.buyer_id = u.user_id
 WHERE o.status = 'completed'
 GROUP BY u.user_id HAVING orders >= 2;
-- Q8  从未成交过的挂单（一直无人下单）
SELECT l.listing_id, b.title, l.price
  FROM listing l JOIN book b ON l.book_id = b.book_id
 WHERE l.listing_id NOT IN (SELECT listing_id FROM sale_order);
-- Q9  调用存储过程下单（事务）
-- CALL sp_place_order(14, 1);
-- Q10 调用求购匹配（假设 3 号挂单以 48 元成交前匹配求购）
-- CALL sp_match_want(3, 48.00, @m); SELECT @m AS matched_cnt;
