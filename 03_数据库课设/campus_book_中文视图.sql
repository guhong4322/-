-- campus_book 中文字段视图（用户视图层，原表与课设代码不受影响）

-- book -> v_教材元数据
CREATE OR REPLACE VIEW `v_教材元数据` AS
SELECT
  `book_id` AS `教材编号`,
  `isbn` AS `ISBN书号`,
  `title` AS `书名`,
  `author` AS `作者`,
  `publisher` AS `出版社`,
  `edition` AS `版次`,
  `price_new` AS `新书定价(元)`,
  `course_id` AS `相关课程`
FROM `book`;

-- college -> v_学院
CREATE OR REPLACE VIEW `v_学院` AS
SELECT
  `college_id` AS `学院编号`,
  `college_name` AS `学院名称`
FROM `college`;

-- course -> v_课程
CREATE OR REPLACE VIEW `v_课程` AS
SELECT
  `course_id` AS `课程编号`,
  `course_name` AS `课程名称`,
  `teacher` AS `授课教师`,
  `college_id` AS `开课学院`
FROM `course`;

-- credit_log -> v_信用分流水（触发器自动写入）
CREATE OR REPLACE VIEW `v_信用分流水（触发器自动写入）` AS
SELECT
  `log_id` AS `流水编号`,
  `user_id` AS `所属用户ID`,
  `delta` AS `分值变动(+5/-10)`,
  `reason` AS `变动原因`,
  `ref_order_id` AS `关联订单ID`,
  `create_time` AS `发生时间`
FROM `credit_log`;

-- favorite -> v_收藏
CREATE OR REPLACE VIEW `v_收藏` AS
SELECT
  `user_id` AS `收藏用户ID`,
  `listing_id` AS `收藏的挂单ID`,
  `create_time` AS `收藏时间`
FROM `favorite`;

-- listing -> v_二手书挂单
CREATE OR REPLACE VIEW `v_二手书挂单` AS
SELECT
  `listing_id` AS `挂单编号`,
  `seller_id` AS `卖家ID`,
  `book_id` AS `教材ID`,
  `book_cond` AS `成色`,
  `price` AS `售价(元)`,
  `description` AS `商品描述`,
  `status` AS `挂单状态`,
  `audit_status` AS `审核状态`,
  `pub_time` AS `发布时间`
FROM `listing`;

-- major -> v_专业
CREATE OR REPLACE VIEW `v_专业` AS
SELECT
  `major_id` AS `专业编号`,
  `major_name` AS `专业名称`,
  `college_id` AS `所属学院`
FROM `major`;

-- message -> v_留言与议价
CREATE OR REPLACE VIEW `v_留言与议价` AS
SELECT
  `msg_id` AS `留言编号`,
  `listing_id` AS `关联挂单`,
  `sender_id` AS `留言人ID`,
  `content` AS `留言内容`,
  `offer_price` AS `议价出价(元,可空)`,
  `create_time` AS `留言时间`
FROM `message`;

-- report -> v_举报
CREATE OR REPLACE VIEW `v_举报` AS
SELECT
  `report_id` AS `举报编号`,
  `reporter_id` AS `举报人ID`,
  `listing_id` AS `被举报挂单ID`,
  `reason` AS `举报理由`,
  `status` AS `处理状态`,
  `create_time` AS `举报时间`
FROM `report`;

-- review -> v_交易互评（一单一评/人）
CREATE OR REPLACE VIEW `v_交易互评（一单一评/人）` AS
SELECT
  `review_id` AS `评价编号`,
  `order_id` AS `关联订单`,
  `reviewer_id` AS `评价人(买家)`,
  `reviewee_id` AS `被评价人(卖家)`,
  `rating` AS `评分1-5星`,
  `content` AS `评价内容`,
  `create_time` AS `评价时间`
FROM `review`;

-- sale_order -> v_订单（状态机）
CREATE OR REPLACE VIEW `v_订单（状态机）` AS
SELECT
  `order_id` AS `订单编号`,
  `listing_id` AS `关联挂单`,
  `buyer_id` AS `买家ID`,
  `amount` AS `成交金额(元)`,
  `status` AS `订单状态`,
  `create_time` AS `下单时间`,
  `complete_time` AS `完成时间`
FROM `sale_order`;

-- user -> v_用户（信用分体系）
CREATE OR REPLACE VIEW `v_用户（信用分体系）` AS
SELECT
  `user_id` AS `用户编号`,
  `student_no` AS `学号`,
  `username` AS `登录用户名`,
  `password_hash` AS `密码摘要(SHA-256)`,
  `nickname` AS `昵称`,
  `phone` AS `手机号`,
  `major_id` AS `所属专业`,
  `role` AS `角色`,
  `credit_score` AS `信用分(0-150,初始100)`,
  `reg_time` AS `注册时间`,
  `status` AS `账号状态`
FROM `user`;

-- want -> v_求购单
CREATE OR REPLACE VIEW `v_求购单` AS
SELECT
  `want_id` AS `求购编号`,
  `buyer_id` AS `求购人ID`,
  `book_id` AS `目标教材ID`,
  `max_price` AS `心理最高价(元)`,
  `status` AS `求购状态`,
  `create_time` AS `发布时间`
FROM `want`;
