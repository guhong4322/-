-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: campus_book
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `campus_book`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `campus_book` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `campus_book`;

--
-- Table structure for table `book`
--

DROP TABLE IF EXISTS `book`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `book` (
  `book_id` int NOT NULL AUTO_INCREMENT COMMENT '教材编号',
  `isbn` char(13) NOT NULL COMMENT 'ISBN书号',
  `title` varchar(100) NOT NULL COMMENT '书名',
  `author` varchar(60) DEFAULT NULL COMMENT '作者',
  `publisher` varchar(60) DEFAULT NULL COMMENT '出版社',
  `edition` varchar(20) DEFAULT '第1版' COMMENT '版次',
  `price_new` decimal(8,2) NOT NULL COMMENT '新书定价(元)',
  `course_id` int DEFAULT NULL COMMENT '相关课程',
  PRIMARY KEY (`book_id`),
  UNIQUE KEY `isbn` (`isbn`),
  KEY `fk_book_course` (`course_id`),
  CONSTRAINT `fk_book_course` FOREIGN KEY (`course_id`) REFERENCES `course` (`course_id`),
  CONSTRAINT `book_chk_1` CHECK ((`price_new` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='教材元数据';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `book`
--

LOCK TABLES `book` WRITE;
/*!40000 ALTER TABLE `book` DISABLE KEYS */;
INSERT INTO `book` VALUES (1,'9787111213828','数据结构（C语言版）','严蔚敏','清华大学出版社','第2版',49.00,1),(2,'9787111558422','数据库系统概论','王珊','高等教育出版社','第6版',59.00,2),(3,'9787111634326','操作系统导论','Remzi','人民邮电出版社','第1版',89.00,3),(4,'9787040396614','高等数学（上册）','同济大学','高等教育出版社','第7版',45.00,4),(5,'9787040396621','线性代数','同济大学','高等教育出版社','第6版',39.00,5),(6,'9787111703510','管理学原理','罗宾斯','机械工业出版社','第13版',79.00,6),(7,'9787542965789','会计学基础','葛家澍','立信会计出版社','第5版',42.00,7),(8,'9787040501698','中国文学史','袁行霈','高等教育出版社','第3版',68.00,8),(9,'9787040396782','大学物理学','赵凯华','高等教育出版社','第4版',55.00,9),(10,'9787302481447','C程序设计','谭浩强','清华大学出版社','第5版',36.00,10),(11,'9787115546081','深度学习入门','斋藤康毅','人民邮电出版社','第1版',69.00,NULL),(12,'9787121362217','算法图解','巴尔加罗','人民邮电出版社','第1版',59.00,1),(13,'9787560088331','大学英语精读','董亚芬','上海外语教育出版社','第3版',42.00,11),(14,'9787040207380','概率论与数理统计','盛骤','高等教育出版社','第4版',38.00,12),(15,'9787111213829','离散数学及其应用','Kenneth Rosen','机械工业出版社','第7版',78.00,13),(16,'9787115427927','计算机网络','谢希仁','电子工业出版社','第7版',55.00,14),(17,'9787111213867','编译原理','张素琴','清华大学出版社','第2版',45.00,15),(18,'9787122169577','有机化学','高鸿宾','化学工业出版社','第4版',52.00,16),(19,'9787040261968','生物化学简明教程','罗纪盛','高等教育出版社','第4版',36.00,17),(20,'9787040303590','英汉翻译教程','张培基','上海外语教育出版社','第2版',32.00,18),(21,'9787302303101','Java语言程序设计','邵丽萍','清华大学出版社','第2版',58.00,NULL),(22,'9787115423827','机器学习','周志华','清华大学出版社','第1版',88.00,NULL),(23,'9787040396638','高等数学（下册）','同济大学','高等教育出版社','第7版',43.00,4),(24,'9787115441059','计算机组成原理','唐朔飞','高等教育出版社','第2版',56.00,19),(25,'9787302448575','人工智能导论','王万良','清华大学出版社','第2版',49.00,NULL);
/*!40000 ALTER TABLE `book` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `college`
--

DROP TABLE IF EXISTS `college`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `college` (
  `college_id` int NOT NULL AUTO_INCREMENT COMMENT '学院编号',
  `college_name` varchar(50) NOT NULL COMMENT '学院名称',
  PRIMARY KEY (`college_id`),
  UNIQUE KEY `college_name` (`college_name`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='学院';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `college`
--

LOCK TABLES `college` WRITE;
/*!40000 ALTER TABLE `college` DISABLE KEYS */;
INSERT INTO `college` VALUES (7,'化学化工学院'),(5,'外国语学院'),(6,'数学与统计学院'),(2,'文学院'),(4,'物理学院'),(8,'生命科学学院'),(3,'经济与管理学院'),(1,'计算机与信息工程学院');
/*!40000 ALTER TABLE `college` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `course`
--

DROP TABLE IF EXISTS `course`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `course` (
  `course_id` int NOT NULL AUTO_INCREMENT COMMENT '课程编号',
  `course_name` varchar(60) NOT NULL COMMENT '课程名称',
  `teacher` varchar(30) DEFAULT NULL COMMENT '授课教师',
  `college_id` int DEFAULT NULL COMMENT '开课学院',
  PRIMARY KEY (`course_id`),
  KEY `fk_course_college` (`college_id`),
  CONSTRAINT `fk_course_college` FOREIGN KEY (`college_id`) REFERENCES `college` (`college_id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='课程';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `course`
--

LOCK TABLES `course` WRITE;
/*!40000 ALTER TABLE `course` DISABLE KEYS */;
INSERT INTO `course` VALUES (1,'数据结构','王教授',1),(2,'数据库原理','李教授',1),(3,'操作系统','刘教授',1),(4,'高等数学','陈老师',4),(5,'线性代数','孙老师',4),(6,'管理学原理','周教授',3),(7,'会计学基础','吴老师',3),(8,'古代文学史','郑教授',2),(9,'大学物理','冯老师',4),(10,'C语言程序设计','王老师',1),(11,'大学英语','赵老师',5),(12,'概率论与数理统计','钱老师',6),(13,'离散数学','孙老师',1),(14,'计算机网络','周老师',1),(15,'编译原理','吴老师',1),(16,'有机化学','郑老师',7),(17,'生物化学','冯老师',8),(18,'翻译理论与实践','陈老师',5),(19,'计算机组成原理','唐老师',1);
/*!40000 ALTER TABLE `course` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `credit_log`
--

DROP TABLE IF EXISTS `credit_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `credit_log` (
  `log_id` int NOT NULL AUTO_INCREMENT COMMENT '流水编号',
  `user_id` int NOT NULL COMMENT '所属用户ID',
  `delta` int NOT NULL COMMENT '分值变动(+5/-10)',
  `reason` varchar(100) NOT NULL COMMENT '变动原因',
  `ref_order_id` int DEFAULT NULL COMMENT '关联订单ID',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '发生时间',
  PRIMARY KEY (`log_id`),
  KEY `fk_credit_user` (`user_id`),
  CONSTRAINT `fk_credit_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='信用分流水（触发器自动写入）';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `credit_log`
--

LOCK TABLES `credit_log` WRITE;
/*!40000 ALTER TABLE `credit_log` DISABLE KEYS */;
INSERT INTO `credit_log` VALUES (1,5,5,'订单 #1 完成',1,'2026-09-17 09:20:22'),(2,2,5,'订单 #2 完成',2,'2026-09-17 09:20:22'),(3,1,5,'订单 #3 完成',3,'2026-09-17 09:20:22'),(4,15,5,'订单 #7 完成',7,'2026-09-17 09:20:22'),(5,4,5,'订单 #10 完成',10,'2026-09-17 09:20:22'),(6,23,5,'订单 #12 完成',12,'2026-11-03 20:31:44'),(7,24,5,'订单 #13 完成',13,'2026-11-04 20:31:44'),(8,25,5,'订单 #14 完成',14,'2026-11-05 20:31:44'),(9,26,5,'订单 #15 完成',15,'2026-11-06 20:31:44'),(10,27,5,'订单 #16 完成',16,'2026-11-07 20:31:44'),(11,28,5,'订单 #17 完成',17,'2026-11-08 20:31:44'),(12,29,5,'订单 #18 完成',18,'2026-11-09 20:31:44'),(13,30,5,'订单 #19 完成',19,'2026-11-10 20:31:44'),(14,16,5,'订单 #20 完成',20,'2026-11-11 20:31:44'),(15,17,5,'订单 #21 完成',21,'2026-11-12 20:31:44'),(19,1,5,'订单 #27 完成',27,'2026-11-25 22:23:27');
/*!40000 ALTER TABLE `credit_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `favorite`
--

DROP TABLE IF EXISTS `favorite`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `favorite` (
  `user_id` int NOT NULL COMMENT '收藏用户ID',
  `listing_id` int NOT NULL COMMENT '收藏的挂单ID',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '收藏时间',
  PRIMARY KEY (`user_id`,`listing_id`),
  KEY `fk_fav_listing` (`listing_id`),
  CONSTRAINT `fk_fav_listing` FOREIGN KEY (`listing_id`) REFERENCES `listing` (`listing_id`),
  CONSTRAINT `fk_fav_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='收藏';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `favorite`
--

LOCK TABLES `favorite` WRITE;
/*!40000 ALTER TABLE `favorite` DISABLE KEYS */;
INSERT INTO `favorite` VALUES (2,2,'2026-09-17 09:20:22'),(2,14,'2026-09-17 09:20:22'),(5,18,'2026-09-17 09:20:22'),(6,16,'2026-09-17 09:20:22'),(8,9,'2026-09-17 09:20:22'),(11,4,'2026-09-17 09:20:22'),(13,2,'2026-09-17 09:20:22'),(13,17,'2026-09-17 09:20:22'),(16,24,'2026-11-13 20:31:44'),(17,31,'2026-11-14 20:31:44'),(18,32,'2026-11-15 20:31:44'),(19,33,'2026-11-16 20:31:44'),(20,34,'2026-11-17 20:31:44'),(21,35,'2026-11-18 20:31:44'),(22,36,'2026-11-19 20:31:44'),(23,37,'2026-11-20 20:31:44'),(29,21,'2026-11-07 20:31:44'),(29,25,'2026-11-08 20:31:44'),(30,22,'2026-11-10 20:31:44'),(30,28,'2026-11-11 20:31:44'),(31,17,'2026-11-25 22:22:41');
/*!40000 ALTER TABLE `favorite` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `listing`
--

DROP TABLE IF EXISTS `listing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `listing` (
  `listing_id` int NOT NULL AUTO_INCREMENT COMMENT '挂单编号',
  `seller_id` int NOT NULL COMMENT '卖家ID',
  `book_id` int NOT NULL COMMENT '教材ID',
  `book_cond` enum('全新','九五新','九成新','八成新','有笔记') NOT NULL DEFAULT '九成新' COMMENT '成色',
  `price` decimal(8,2) NOT NULL COMMENT '售价(元)',
  `description` varchar(300) DEFAULT NULL COMMENT '商品描述',
  `status` enum('on_sale','locked','sold','removed') NOT NULL DEFAULT 'on_sale' COMMENT '挂单状态:on_sale在售/locked交易锁定/sold已售/removed已下架',
  `audit_status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending' COMMENT '审核状态:pending待审/approved通过/rejected驳回',
  `pub_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '发布时间',
  PRIMARY KEY (`listing_id`),
  KEY `fk_listing_seller` (`seller_id`),
  KEY `idx_listing_status` (`status`,`audit_status`),
  KEY `idx_listing_book` (`book_id`),
  CONSTRAINT `fk_listing_book` FOREIGN KEY (`book_id`) REFERENCES `book` (`book_id`),
  CONSTRAINT `fk_listing_seller` FOREIGN KEY (`seller_id`) REFERENCES `user` (`user_id`),
  CONSTRAINT `listing_chk_1` CHECK ((`price` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='二手书挂单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `listing`
--

LOCK TABLES `listing` WRITE;
/*!40000 ALTER TABLE `listing` DISABLE KEYS */;
INSERT INTO `listing` VALUES (1,1,1,'九成新',25.00,'数据结构教材，无笔记划线','sold','approved','2026-09-17 09:20:22'),(2,2,2,'九五新',35.00,'数据库原理，老师划重点少','locked','approved','2026-09-17 09:20:22'),(3,3,3,'八成新',50.00,'操作系统导论，封面轻微磨损','on_sale','approved','2026-09-17 09:20:22'),(4,4,1,'有笔记',15.00,'有铅笔笔记，字迹工整可参考','sold','approved','2026-09-17 09:20:22'),(5,5,4,'九成新',20.00,'高数上册，附赠草稿本','on_sale','approved','2026-09-17 09:20:22'),(6,6,8,'九五新',45.00,'中国文学史第一卷','on_sale','approved','2026-09-17 09:20:22'),(7,7,8,'八成新',30.00,'文学史，有少量荧光笔','on_sale','approved','2026-09-17 09:20:22'),(8,8,6,'九成新',40.00,'管理学原理，考研可用','on_sale','approved','2026-09-17 09:20:22'),(9,9,7,'全新',32.00,'会计学基础，全新未拆','locked','approved','2026-09-17 09:20:22'),(10,10,9,'九成新',28.00,'大学物理，配习题册','on_sale','approved','2026-09-17 09:20:22'),(11,11,5,'九成新',18.00,'线代，期末复习神器','on_sale','approved','2026-09-17 09:20:22'),(12,12,2,'九五新',38.00,'数据库概论，包正版','locked','approved','2026-09-17 09:20:22'),(13,12,10,'九成新',15.00,'C语言程序设计，谭浩强','on_sale','approved','2026-09-17 09:20:22'),(14,13,11,'九五新',45.00,'深度学习入门，鱼书','locked','approved','2026-09-17 09:20:22'),(15,14,6,'八成新',35.00,'管理学，有笔记','on_sale','pending','2026-09-17 09:20:22'),(16,15,9,'有笔记',22.00,'大学物理，笔记超全','sold','approved','2026-09-17 09:20:22'),(17,1,12,'九五新',40.00,'算法图解，图解入门','sold','approved','2026-09-17 09:20:22'),(18,3,12,'九成新',35.00,'算法图解，九成新','on_sale','approved','2026-09-17 09:20:22'),(19,2,3,'九成新',48.00,'操作系统导论转手','sold','approved','2026-09-17 09:20:22'),(20,5,5,'九五新',20.00,'线性代数，无笔记','sold','approved','2026-09-17 09:20:22'),(21,16,13,'九成新',22.00,'大学英语精读，无笔记','on_sale','approved','2026-11-05 20:31:20'),(22,17,14,'九五新',20.00,'概率论第4版，几乎没翻过','on_sale','approved','2026-11-06 20:31:20'),(23,18,15,'八成新',38.00,'离散数学，封面有折痕','on_sale','approved','2026-11-07 20:31:20'),(24,19,16,'九成新',28.00,'谢希仁计网，配套习题全','on_sale','approved','2026-11-08 20:31:20'),(25,20,17,'九五新',25.00,'编译原理，重点已标','on_sale','approved','2026-11-09 20:31:20'),(26,21,18,'八成新',26.00,'有机化学，轻微笔记','on_sale','approved','2026-11-10 20:31:20'),(27,22,19,'全新',18.00,'生物化学简明教程，未拆封','on_sale','approved','2026-11-11 20:31:20'),(28,23,20,'九成新',16.00,'英汉翻译教程，考研可用','on_sale','approved','2026-11-12 20:31:20'),(29,24,21,'九成新',30.00,'Java程序设计，代码清晰','on_sale','approved','2026-11-13 20:31:20'),(30,25,22,'九五新',45.00,'周志华机器学习，西瓜书','on_sale','approved','2026-11-14 20:31:20'),(31,26,23,'八成新',20.00,'高数下册，前几页有笔记','on_sale','approved','2026-11-15 20:31:20'),(32,27,24,'九成新',28.00,'唐朔飞组成原理，课设参考','on_sale','approved','2026-11-16 20:31:20'),(33,28,25,'九五新',25.00,'人工智能导论，很新','on_sale','approved','2026-11-17 20:31:20'),(34,29,1,'九成新',26.00,'数据结构C语言版，无划线','on_sale','approved','2026-11-18 20:31:20'),(35,30,2,'八成新',30.00,'数据库系统概论，划重点多','on_sale','approved','2026-11-19 20:31:20'),(36,16,10,'九成新',18.00,'C程序设计，基础教材','on_sale','approved','2026-11-20 20:31:20'),(37,17,12,'九五新',32.00,'算法图解，彩色印刷','on_sale','approved','2026-11-20 20:31:20'),(38,18,11,'八成新',35.00,'深度学习入门，鱼书','on_sale','approved','2026-11-21 20:31:20'),(39,19,7,'九成新',20.00,'会计学基础，考初级可用','on_sale','pending','2026-11-22 20:31:20'),(40,20,8,'九五新',38.00,'中国文学史，四卷合售','on_sale','pending','2026-11-23 20:31:20'),(41,21,5,'八成新',16.00,'线性代数，便宜出','on_sale','pending','2026-11-23 20:31:20'),(42,22,9,'九成新',24.00,'大学物理，带习题册','on_sale','pending','2026-11-24 20:31:20'),(43,23,3,'九五新',45.00,'操作系统导论，已成交','sold','approved','2026-10-31 20:31:20'),(44,24,4,'八成新',22.00,'高数上册，已出','sold','approved','2026-11-01 20:31:20'),(45,25,6,'九成新',36.00,'管理学原理，已出','sold','approved','2026-11-02 20:31:20'),(46,26,14,'九五新',19.00,'概率论，已成交','sold','approved','2026-11-03 20:31:20'),(47,27,16,'八成新',30.00,'计网，已成交','sold','approved','2026-11-04 20:31:20'),(48,28,22,'九五新',48.00,'西瓜书，已成交','sold','approved','2026-11-05 20:31:20'),(49,29,1,'八成新',26.00,'数据结构，已成交','sold','approved','2026-11-06 20:31:20'),(50,30,2,'九成新',30.00,'数据库概论，已成交','sold','approved','2026-11-07 20:31:20'),(51,16,10,'九成新',18.00,'C程序设计，已成交','sold','approved','2026-11-08 20:31:20'),(52,17,12,'九五新',32.00,'算法图解，已成交','sold','approved','2026-11-09 20:31:20'),(53,18,15,'八成新',38.00,'离散数学，交易锁定中','locked','approved','2026-11-10 20:31:20'),(54,19,17,'九五新',25.00,'编译原理，交易锁定中','locked','approved','2026-11-11 20:31:20'),(55,20,18,'八成新',26.00,'有机化学，交易锁定中','locked','approved','2026-11-12 20:31:20'),(56,21,19,'全新',18.00,'生物化学，交易锁定中','locked','approved','2026-11-13 20:31:20');
/*!40000 ALTER TABLE `listing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `major`
--

DROP TABLE IF EXISTS `major`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `major` (
  `major_id` int NOT NULL AUTO_INCREMENT COMMENT '专业编号',
  `major_name` varchar(50) NOT NULL COMMENT '专业名称',
  `college_id` int NOT NULL COMMENT '所属学院',
  PRIMARY KEY (`major_id`),
  KEY `fk_major_college` (`college_id`),
  CONSTRAINT `fk_major_college` FOREIGN KEY (`college_id`) REFERENCES `college` (`college_id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='专业';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `major`
--

LOCK TABLES `major` WRITE;
/*!40000 ALTER TABLE `major` DISABLE KEYS */;
INSERT INTO `major` VALUES (1,'软件工程',1),(2,'计算机科学',1),(3,'数据科学',1),(4,'汉语言文学',2),(5,'工商管理',3),(6,'会计学',3),(7,'物理学',4),(8,'应用物理',4),(9,'英语',5),(10,'翻译',5),(11,'信息与计算科学',6),(12,'化学',7),(13,'生物科学',8),(14,'生物技术',8);
/*!40000 ALTER TABLE `major` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `message`
--

DROP TABLE IF EXISTS `message`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `message` (
  `msg_id` int NOT NULL AUTO_INCREMENT COMMENT '留言编号',
  `listing_id` int NOT NULL COMMENT '关联挂单',
  `sender_id` int NOT NULL COMMENT '留言人ID',
  `content` varchar(200) NOT NULL COMMENT '留言内容',
  `offer_price` decimal(8,2) DEFAULT NULL COMMENT '议价出价(元,可空)',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '留言时间',
  PRIMARY KEY (`msg_id`),
  KEY `fk_msg_listing` (`listing_id`),
  KEY `fk_msg_sender` (`sender_id`),
  CONSTRAINT `fk_msg_listing` FOREIGN KEY (`listing_id`) REFERENCES `listing` (`listing_id`),
  CONSTRAINT `fk_msg_sender` FOREIGN KEY (`sender_id`) REFERENCES `user` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='留言与议价';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `message`
--

LOCK TABLES `message` WRITE;
/*!40000 ALTER TABLE `message` DISABLE KEYS */;
INSERT INTO `message` VALUES (1,1,2,'同学，20 收吗？',20.00,'2026-09-17 09:20:22'),(2,1,1,'最低 23，包邮',NULL,'2026-09-17 09:20:22'),(3,2,13,'书里有划线吗？',NULL,'2026-09-17 09:20:22'),(4,14,1,'45 出吗？',45.00,'2026-09-17 09:20:22'),(5,9,6,'全新未拆？能看下实物图吗',NULL,'2026-09-17 09:20:22'),(6,21,29,'这本书还在吗？',NULL,'2026-11-07 20:31:44'),(7,21,16,'在的，可以小刀',NULL,'2026-11-07 20:31:44'),(8,22,30,'25 出吗？',25.00,'2026-11-10 20:31:44'),(9,23,17,'能便宜点吗？',40.00,'2026-11-11 20:31:44'),(10,24,18,'有笔记吗？',NULL,'2026-11-12 20:31:44'),(11,25,19,'包邮吗？',NULL,'2026-11-13 20:31:44'),(12,26,20,'全新未拆？能拍实物图吗',NULL,'2026-11-15 20:31:44'),(13,28,21,'28 收可以吗？',28.00,'2026-11-16 20:31:44'),(14,30,22,'高数下册几成新？',NULL,'2026-11-19 20:31:44'),(15,31,23,'西瓜书还有吗？',NULL,'2026-11-20 20:31:44');
/*!40000 ALTER TABLE `message` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `report`
--

DROP TABLE IF EXISTS `report`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `report` (
  `report_id` int NOT NULL AUTO_INCREMENT COMMENT '举报编号',
  `reporter_id` int NOT NULL COMMENT '举报人ID',
  `listing_id` int NOT NULL COMMENT '被举报挂单ID',
  `reason` varchar(200) NOT NULL COMMENT '举报理由',
  `status` enum('pending','resolved','dismissed') NOT NULL DEFAULT 'pending' COMMENT '处理状态:pending待处理/resolved已受理下架/dismissed已驳回',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '举报时间',
  PRIMARY KEY (`report_id`),
  KEY `fk_report_user` (`reporter_id`),
  KEY `fk_report_listing` (`listing_id`),
  CONSTRAINT `fk_report_listing` FOREIGN KEY (`listing_id`) REFERENCES `listing` (`listing_id`),
  CONSTRAINT `fk_report_user` FOREIGN KEY (`reporter_id`) REFERENCES `user` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='举报';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `report`
--

LOCK TABLES `report` WRITE;
/*!40000 ALTER TABLE `report` DISABLE KEYS */;
INSERT INTO `report` VALUES (1,5,15,'疑似盗版影印书','pending','2026-09-17 09:20:22'),(2,29,39,'图片与实物不符，疑似盗版','pending','2026-11-16 20:31:44'),(3,30,15,'描述严重夸大，书页缺损','dismissed','2026-11-18 20:31:44'),(4,16,14,'价格明显虚高，疑为刷单','dismissed','2026-11-20 20:31:44');
/*!40000 ALTER TABLE `report` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_report_resolve` AFTER UPDATE ON `report` FOR EACH ROW BEGIN
    IF NEW.status = 'resolved' AND OLD.status = 'pending' THEN
        UPDATE listing SET status = 'removed' WHERE listing_id = NEW.listing_id;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `review`
--

DROP TABLE IF EXISTS `review`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `review` (
  `review_id` int NOT NULL AUTO_INCREMENT COMMENT '评价编号',
  `order_id` int NOT NULL COMMENT '关联订单',
  `reviewer_id` int NOT NULL COMMENT '评价人(买家)',
  `reviewee_id` int NOT NULL COMMENT '被评价人(卖家)',
  `rating` tinyint NOT NULL COMMENT '评分1-5星',
  `content` varchar(200) DEFAULT NULL COMMENT '评价内容',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '评价时间',
  PRIMARY KEY (`review_id`),
  UNIQUE KEY `uq_review` (`order_id`,`reviewer_id`),
  CONSTRAINT `fk_review_order` FOREIGN KEY (`order_id`) REFERENCES `sale_order` (`order_id`),
  CONSTRAINT `review_chk_1` CHECK ((`rating` between 1 and 5))
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='交易互评（一单一评/人）';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `review`
--

LOCK TABLES `review` WRITE;
/*!40000 ALTER TABLE `review` DISABLE KEYS */;
INSERT INTO `review` VALUES (1,1,2,5,5,'书很干净，卖家还送了草稿本，好评！','2026-09-17 09:20:22'),(2,2,4,2,4,'物流慢了点，书没问题','2026-09-17 09:20:22'),(3,3,5,1,5,'正品，价格实惠','2026-09-17 09:20:22'),(4,7,8,15,5,'笔记超级详细，救了我期末','2026-09-17 09:20:22'),(5,10,11,4,3,'笔记比想象中少一些','2026-09-17 09:20:22'),(16,12,29,23,5,'书很新，物流也快，好评！','2026-11-03 20:31:44'),(17,13,30,24,4,'内容完整，有少量划线','2026-11-04 20:31:44'),(18,14,16,25,5,'管理学考研必备，推荐','2026-11-05 20:31:44'),(19,15,17,26,5,'概率论复习全靠它，价格实惠','2026-11-06 20:31:44'),(20,16,18,27,4,'计网书没问题，发货稍慢','2026-11-07 20:31:44'),(21,17,19,28,5,'西瓜书正版，性价比高','2026-11-08 20:31:44'),(22,18,20,29,5,'数据结构无划线，很满意','2026-11-09 20:31:44'),(23,19,21,30,4,'划重点较多，但内容齐全','2026-11-10 20:31:44'),(24,20,22,16,5,'卖家细心，包装严实','2026-11-11 20:31:44'),(25,21,23,17,5,'算法图解印刷清晰，好评','2026-11-12 20:31:44'),(26,27,31,1,5,'','2026-11-25 22:23:30');
/*!40000 ALTER TABLE `review` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sale_order`
--

DROP TABLE IF EXISTS `sale_order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sale_order` (
  `order_id` int NOT NULL AUTO_INCREMENT COMMENT '订单编号',
  `listing_id` int NOT NULL COMMENT '关联挂单',
  `buyer_id` int NOT NULL COMMENT '买家ID',
  `amount` decimal(8,2) NOT NULL COMMENT '成交金额(元)',
  `status` enum('pending_pay','paid','shipped','completed','cancelled') NOT NULL DEFAULT 'pending_pay' COMMENT '订单状态:pending_pay待付款/paid已付款/shipped已发货/completed已完成/cancelled已取消',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '下单时间',
  `complete_time` datetime DEFAULT NULL COMMENT '完成时间',
  PRIMARY KEY (`order_id`),
  KEY `fk_order_listing` (`listing_id`),
  KEY `idx_order_buyer` (`buyer_id`,`status`),
  CONSTRAINT `fk_order_buyer` FOREIGN KEY (`buyer_id`) REFERENCES `user` (`user_id`),
  CONSTRAINT `fk_order_listing` FOREIGN KEY (`listing_id`) REFERENCES `listing` (`listing_id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='订单（状态机）';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sale_order`
--

LOCK TABLES `sale_order` WRITE;
/*!40000 ALTER TABLE `sale_order` DISABLE KEYS */;
INSERT INTO `sale_order` VALUES (1,20,2,20.00,'completed','2026-09-17 09:20:22','2026-09-14 09:20:22'),(2,19,4,48.00,'completed','2026-09-17 09:20:22','2026-09-12 09:20:22'),(3,1,5,25.00,'completed','2026-09-17 09:20:22','2026-09-16 09:20:22'),(4,2,13,35.00,'shipped','2026-09-17 09:20:22',NULL),(5,12,3,38.00,'pending_pay','2026-09-17 09:20:22',NULL),(6,14,1,45.00,'pending_pay','2026-09-17 09:20:22',NULL),(7,16,8,22.00,'completed','2026-09-17 09:20:22','2026-09-15 09:20:22'),(8,9,6,32.00,'paid','2026-09-17 09:20:22',NULL),(9,17,2,40.00,'cancelled','2026-09-17 09:20:22',NULL),(10,4,11,15.00,'completed','2026-09-17 09:20:22','2026-09-10 09:20:22'),(12,43,29,45.00,'completed','2026-11-01 20:31:20','2026-11-03 20:31:20'),(13,44,30,22.00,'completed','2026-11-02 20:31:20','2026-11-04 20:31:20'),(14,45,16,36.00,'completed','2026-11-03 20:31:20','2026-11-05 20:31:20'),(15,46,17,19.00,'completed','2026-11-04 20:31:20','2026-11-06 20:31:20'),(16,47,18,30.00,'completed','2026-11-05 20:31:20','2026-11-07 20:31:20'),(17,48,19,48.00,'completed','2026-11-06 20:31:20','2026-11-08 20:31:20'),(18,49,20,26.00,'completed','2026-11-07 20:31:20','2026-11-09 20:31:20'),(19,50,21,30.00,'completed','2026-11-08 20:31:20','2026-11-10 20:31:20'),(20,51,22,18.00,'completed','2026-11-09 20:31:20','2026-11-11 20:31:20'),(21,52,23,32.00,'completed','2026-11-10 20:31:20','2026-11-12 20:31:20'),(22,53,24,38.00,'shipped','2026-11-11 20:31:20',NULL),(23,54,25,25.00,'paid','2026-11-12 20:31:20',NULL),(24,55,26,26.00,'pending_pay','2026-11-13 20:31:20',NULL),(25,56,27,18.00,'paid','2026-11-14 20:31:20',NULL),(27,17,31,40.00,'completed','2026-11-25 22:22:48','2026-11-25 22:23:27');
/*!40000 ALTER TABLE `sale_order` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_order_no_self` BEFORE INSERT ON `sale_order` FOR EACH ROW BEGIN
    DECLARE v_seller INT;
    SELECT seller_id INTO v_seller FROM listing WHERE listing_id = NEW.listing_id;
    IF v_seller = NEW.buyer_id THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = '不能购买自己发布的挂单';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_order_flow` BEFORE UPDATE ON `sale_order` FOR EACH ROW BEGIN
    IF NOT (
           (OLD.status = 'pending_pay' AND NEW.status IN ('paid','cancelled'))
        OR (OLD.status = 'paid'       AND NEW.status IN ('shipped','cancelled'))
        OR (OLD.status = 'shipped'    AND NEW.status = 'completed')
        OR (OLD.status = NEW.status)
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = '非法的订单状态流转';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_order_after` AFTER UPDATE ON `sale_order` FOR EACH ROW BEGIN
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
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `user_id` int NOT NULL AUTO_INCREMENT COMMENT '用户编号',
  `student_no` char(10) NOT NULL COMMENT '学号',
  `username` varchar(30) NOT NULL COMMENT '登录用户名',
  `password_hash` char(64) NOT NULL COMMENT '密码摘要(SHA-256)',
  `nickname` varchar(30) NOT NULL COMMENT '昵称',
  `phone` char(11) DEFAULT NULL COMMENT '手机号',
  `major_id` int DEFAULT NULL COMMENT '所属专业',
  `role` enum('student','admin') NOT NULL DEFAULT 'student' COMMENT '角色:student学生/admin管理员',
  `credit_score` int NOT NULL DEFAULT '100' COMMENT '信用分(0-150,初始100)',
  `reg_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '注册时间',
  `status` enum('active','banned') NOT NULL DEFAULT 'active' COMMENT '账号状态:active正常/banned封禁',
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `student_no` (`student_no`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `phone` (`phone`),
  KEY `fk_user_major` (`major_id`),
  CONSTRAINT `fk_user_major` FOREIGN KEY (`major_id`) REFERENCES `major` (`major_id`),
  CONSTRAINT `user_chk_1` CHECK ((`credit_score` between 0 and 150))
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='用户（信用分体系）';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'2025010101','zhang01','9b8769a4a742959a2d0298c36fb70623f2dfacda8436237df08d8dfd5b37374c','书虫小张','13800000001',1,'student',115,'2026-09-17 09:20:22','active'),(2,'2025010102','li02','9b8769a4a742959a2d0298c36fb70623f2dfacda8436237df08d8dfd5b37374c','学妹小李','13800000002',1,'student',100,'2026-09-17 09:20:22','active'),(3,'2025010201','wang03','9b8769a4a742959a2d0298c36fb70623f2dfacda8436237df08d8dfd5b37374c','码农田','13800000003',2,'student',95,'2026-09-17 09:20:22','active'),(4,'2025010202','zhao04','9b8769a4a742959a2d0298c36fb70623f2dfacda8436237df08d8dfd5b37374c','赵同学','13800000004',2,'student',120,'2026-09-17 09:20:22','active'),(5,'2025010301','sun05','9b8769a4a742959a2d0298c36fb70623f2dfacda8436237df08d8dfd5b37374c','数据挖掘机','13800000005',3,'student',105,'2026-09-17 09:20:22','active'),(6,'2025020101','zhou06','9b8769a4a742959a2d0298c36fb70623f2dfacda8436237df08d8dfd5b37374c','文学青年','13800000006',4,'student',100,'2026-09-17 09:20:22','active'),(7,'2025020102','wu07','9b8769a4a742959a2d0298c36fb70623f2dfacda8436237df08d8dfd5b37374c','夜读书','13800000007',4,'student',90,'2026-09-17 09:20:22','active'),(8,'2025030101','zheng08','9b8769a4a742959a2d0298c36fb70623f2dfacda8436237df08d8dfd5b37374c','管院小郑','13800000008',5,'student',100,'2026-09-17 09:20:22','active'),(9,'2025030102','feng09','9b8769a4a742959a2d0298c36fb70623f2dfacda8436237df08d8dfd5b37374c','会计小冯','13800000009',6,'student',115,'2026-09-17 09:20:22','active'),(10,'2025040101','chen10','9b8769a4a742959a2d0298c36fb70623f2dfacda8436237df08d8dfd5b37374c','物理陈','13800000010',7,'student',100,'2026-09-17 09:20:22','active'),(11,'2025040102','chu11','9b8769a4a742959a2d0298c36fb70623f2dfacda8436237df08d8dfd5b37374c','褚同学','13800000011',8,'student',100,'2026-09-17 09:20:22','active'),(12,'2025010103','wei12','9b8769a4a742959a2d0298c36fb70623f2dfacda8436237df08d8dfd5b37374c','二手书大王','13800000012',1,'student',130,'2026-09-17 09:20:22','active'),(13,'2025010203','jiang13','9b8769a4a742959a2d0298c36fb70623f2dfacda8436237df08d8dfd5b37374c','算法小江','13800000013',2,'student',100,'2026-09-17 09:20:22','active'),(14,'2025030103','han14','9b8769a4a742959a2d0298c36fb70623f2dfacda8436237df08d8dfd5b37374c','经管小韩','13800000014',5,'student',100,'2026-09-17 09:20:22','active'),(15,'2025020103','yang15','9b8769a4a742959a2d0298c36fb70623f2dfacda8436237df08d8dfd5b37374c','诗词雅舍','13800000015',4,'student',100,'2026-09-17 09:20:22','active'),(16,'2025050101','liu16','9b8769a4a742959a2d0298c36fb70623f2dfacda8436237df08d8dfd5b37374c','计算机小刘','13800000016',1,'student',105,'2026-10-16 20:31:20','active'),(17,'2025050102','chen17','9b8769a4a742959a2d0298c36fb70623f2dfacda8436237df08d8dfd5b37374c','爱看书的小陈','13800000017',2,'student',110,'2026-10-18 20:31:20','active'),(18,'2025050201','wang18','9b8769a4a742959a2d0298c36fb70623f2dfacda8436237df08d8dfd5b37374c','计网小王','13800000018',3,'student',100,'2026-10-21 20:31:20','active'),(19,'2025050202','zhao19','9b8769a4a742959a2d0298c36fb70623f2dfacda8436237df08d8dfd5b37374c','认真赵','13800000019',1,'student',95,'2026-10-24 20:31:20','active'),(20,'2025060101','qian20','9b8769a4a742959a2d0298c36fb70623f2dfacda8436237df08d8dfd5b37374c','统计小钱','13800000020',11,'student',115,'2026-10-26 20:31:20','active'),(21,'2025060102','sun21','9b8769a4a742959a2d0298c36fb70623f2dfacda8436237df08d8dfd5b37374c','数据分析孙','13800000021',3,'student',100,'2026-10-28 20:31:20','active'),(22,'2025070101','zhou22','9b8769a4a742959a2d0298c36fb70623f2dfacda8436237df08d8dfd5b37374c','化学周','13800000022',12,'student',120,'2026-10-31 20:31:20','active'),(23,'2025070102','wu23','9b8769a4a742959a2d0298c36fb70623f2dfacda8436237df08d8dfd5b37374c','生物吴','13800000023',13,'student',100,'2026-11-03 20:31:20','active'),(24,'2025080101','xu24','9b8769a4a742959a2d0298c36fb70623f2dfacda8436237df08d8dfd5b37374c','翻译徐','13800000024',10,'student',105,'2026-11-05 20:31:20','active'),(25,'2025080102','he25','9b8769a4a742959a2d0298c36fb70623f2dfacda8436237df08d8dfd5b37374c','何同学','13800000025',9,'student',100,'2026-11-07 20:31:20','active'),(26,'2025010105','gao26','9b8769a4a742959a2d0298c36fb70623f2dfacda8436237df08d8dfd5b37374c','高数达人','13800000026',11,'student',125,'2026-11-09 20:31:20','active'),(27,'2025010205','lin27','9b8769a4a742959a2d0298c36fb70623f2dfacda8436237df08d8dfd5b37374c','组成原理林','13800000027',2,'student',100,'2026-11-11 20:31:20','active'),(28,'2025010305','luo28','9b8769a4a742959a2d0298c36fb70623f2dfacda8436237df08d8dfd5b37374c','罗同学','13800000028',1,'student',110,'2026-11-13 20:31:20','active'),(29,'2025020105','xie29','9b8769a4a742959a2d0298c36fb70623f2dfacda8436237df08d8dfd5b37374c','谢同学','13800000029',14,'student',100,'2026-11-15 20:31:20','active'),(30,'2025030105','tang30','9b8769a4a742959a2d0298c36fb70623f2dfacda8436237df08d8dfd5b37374c','唐同学','13800000030',6,'student',105,'2026-11-17 20:31:20','active'),(31,'20250345','王五','8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92','1','18337396727',1,'student',100,'2026-11-25 22:22:11','active');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_college_stats`
--

DROP TABLE IF EXISTS `v_college_stats`;
/*!50001 DROP VIEW IF EXISTS `v_college_stats`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_college_stats` AS SELECT 
 1 AS `college_name`,
 1 AS `成交单数`,
 1 AS `交易总额`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_hot_books`
--

DROP TABLE IF EXISTS `v_hot_books`;
/*!50001 DROP VIEW IF EXISTS `v_hot_books`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_hot_books` AS SELECT 
 1 AS `book_id`,
 1 AS `title`,
 1 AS `销量`,
 1 AS `平均评分`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_on_sale_books`
--

DROP TABLE IF EXISTS `v_on_sale_books`;
/*!50001 DROP VIEW IF EXISTS `v_on_sale_books`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_on_sale_books` AS SELECT 
 1 AS `listing_id`,
 1 AS `title`,
 1 AS `isbn`,
 1 AS `author`,
 1 AS `price_new`,
 1 AS `book_cond`,
 1 AS `price`,
 1 AS `seller`,
 1 AS `credit_score`,
 1 AS `course_name`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_user_summary`
--

DROP TABLE IF EXISTS `v_user_summary`;
/*!50001 DROP VIEW IF EXISTS `v_user_summary`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_user_summary` AS SELECT 
 1 AS `user_id`,
 1 AS `nickname`,
 1 AS `credit_score`,
 1 AS `累计卖出`,
 1 AS `平均获评`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_专业`
--

DROP TABLE IF EXISTS `v_专业`;
/*!50001 DROP VIEW IF EXISTS `v_专业`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_专业` AS SELECT 
 1 AS `专业编号`,
 1 AS `专业名称`,
 1 AS `所属学院`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_举报`
--

DROP TABLE IF EXISTS `v_举报`;
/*!50001 DROP VIEW IF EXISTS `v_举报`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_举报` AS SELECT 
 1 AS `举报编号`,
 1 AS `举报人ID`,
 1 AS `被举报挂单ID`,
 1 AS `举报理由`,
 1 AS `处理状态`,
 1 AS `举报时间`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_二手书挂单`
--

DROP TABLE IF EXISTS `v_二手书挂单`;
/*!50001 DROP VIEW IF EXISTS `v_二手书挂单`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_二手书挂单` AS SELECT 
 1 AS `挂单编号`,
 1 AS `卖家ID`,
 1 AS `教材ID`,
 1 AS `成色`,
 1 AS `售价(元)`,
 1 AS `商品描述`,
 1 AS `挂单状态`,
 1 AS `审核状态`,
 1 AS `发布时间`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_交易互评（一单一评/人）`
--

DROP TABLE IF EXISTS `v_交易互评（一单一评/人）`;
/*!50001 DROP VIEW IF EXISTS `v_交易互评（一单一评/人）`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_交易互评（一单一评/人）` AS SELECT 
 1 AS `评价编号`,
 1 AS `关联订单`,
 1 AS `评价人(买家)`,
 1 AS `被评价人(卖家)`,
 1 AS `评分1-5星`,
 1 AS `评价内容`,
 1 AS `评价时间`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_信用分流水（触发器自动写入）`
--

DROP TABLE IF EXISTS `v_信用分流水（触发器自动写入）`;
/*!50001 DROP VIEW IF EXISTS `v_信用分流水（触发器自动写入）`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_信用分流水（触发器自动写入）` AS SELECT 
 1 AS `流水编号`,
 1 AS `所属用户ID`,
 1 AS `分值变动(+5/-10)`,
 1 AS `变动原因`,
 1 AS `关联订单ID`,
 1 AS `发生时间`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_学院`
--

DROP TABLE IF EXISTS `v_学院`;
/*!50001 DROP VIEW IF EXISTS `v_学院`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_学院` AS SELECT 
 1 AS `学院编号`,
 1 AS `学院名称`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_收藏`
--

DROP TABLE IF EXISTS `v_收藏`;
/*!50001 DROP VIEW IF EXISTS `v_收藏`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_收藏` AS SELECT 
 1 AS `收藏用户ID`,
 1 AS `收藏的挂单ID`,
 1 AS `收藏时间`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_教材元数据`
--

DROP TABLE IF EXISTS `v_教材元数据`;
/*!50001 DROP VIEW IF EXISTS `v_教材元数据`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_教材元数据` AS SELECT 
 1 AS `教材编号`,
 1 AS `ISBN书号`,
 1 AS `书名`,
 1 AS `作者`,
 1 AS `出版社`,
 1 AS `版次`,
 1 AS `新书定价(元)`,
 1 AS `相关课程`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_求购单`
--

DROP TABLE IF EXISTS `v_求购单`;
/*!50001 DROP VIEW IF EXISTS `v_求购单`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_求购单` AS SELECT 
 1 AS `求购编号`,
 1 AS `求购人ID`,
 1 AS `目标教材ID`,
 1 AS `心理最高价(元)`,
 1 AS `求购状态`,
 1 AS `发布时间`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_用户（信用分体系）`
--

DROP TABLE IF EXISTS `v_用户（信用分体系）`;
/*!50001 DROP VIEW IF EXISTS `v_用户（信用分体系）`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_用户（信用分体系）` AS SELECT 
 1 AS `用户编号`,
 1 AS `学号`,
 1 AS `登录用户名`,
 1 AS `密码摘要(SHA-256)`,
 1 AS `昵称`,
 1 AS `手机号`,
 1 AS `所属专业`,
 1 AS `角色`,
 1 AS `信用分(0-150,初始100)`,
 1 AS `注册时间`,
 1 AS `账号状态`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_留言与议价`
--

DROP TABLE IF EXISTS `v_留言与议价`;
/*!50001 DROP VIEW IF EXISTS `v_留言与议价`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_留言与议价` AS SELECT 
 1 AS `留言编号`,
 1 AS `关联挂单`,
 1 AS `留言人ID`,
 1 AS `留言内容`,
 1 AS `议价出价(元,可空)`,
 1 AS `留言时间`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_订单（状态机）`
--

DROP TABLE IF EXISTS `v_订单（状态机）`;
/*!50001 DROP VIEW IF EXISTS `v_订单（状态机）`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_订单（状态机）` AS SELECT 
 1 AS `订单编号`,
 1 AS `关联挂单`,
 1 AS `买家ID`,
 1 AS `成交金额(元)`,
 1 AS `订单状态`,
 1 AS `下单时间`,
 1 AS `完成时间`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_课程`
--

DROP TABLE IF EXISTS `v_课程`;
/*!50001 DROP VIEW IF EXISTS `v_课程`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_课程` AS SELECT 
 1 AS `课程编号`,
 1 AS `课程名称`,
 1 AS `授课教师`,
 1 AS `开课学院`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `want`
--

DROP TABLE IF EXISTS `want`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `want` (
  `want_id` int NOT NULL AUTO_INCREMENT COMMENT '求购编号',
  `buyer_id` int NOT NULL COMMENT '求购人ID',
  `book_id` int NOT NULL COMMENT '目标教材ID',
  `max_price` decimal(8,2) NOT NULL COMMENT '心理最高价(元)',
  `status` enum('open','matched','closed') NOT NULL DEFAULT 'open' COMMENT '求购状态:open求购中/matched已匹配/closed已关闭',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '发布时间',
  PRIMARY KEY (`want_id`),
  KEY `fk_want_buyer` (`buyer_id`),
  KEY `fk_want_book` (`book_id`),
  CONSTRAINT `fk_want_book` FOREIGN KEY (`book_id`) REFERENCES `book` (`book_id`),
  CONSTRAINT `fk_want_buyer` FOREIGN KEY (`buyer_id`) REFERENCES `user` (`user_id`),
  CONSTRAINT `want_chk_1` CHECK ((`max_price` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='求购单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `want`
--

LOCK TABLES `want` WRITE;
/*!40000 ALTER TABLE `want` DISABLE KEYS */;
INSERT INTO `want` VALUES (1,2,3,50.00,'open','2026-09-17 09:20:22'),(2,13,1,22.00,'open','2026-09-17 09:20:22'),(3,8,7,30.00,'open','2026-09-17 09:20:22'),(4,6,9,25.00,'open','2026-09-17 09:20:22'),(5,11,10,18.00,'open','2026-09-17 09:20:22'),(6,16,2,30.00,'open','2026-11-10 20:31:44'),(7,17,3,40.00,'open','2026-11-11 20:31:44'),(8,18,16,35.00,'open','2026-11-12 20:31:44'),(9,19,22,50.00,'open','2026-11-13 20:31:44'),(10,20,24,35.00,'matched','2026-11-14 20:31:44'),(11,21,25,30.00,'open','2026-11-15 20:31:44'),(12,22,10,22.00,'closed','2026-11-16 20:31:44'),(13,23,12,38.00,'open','2026-11-17 20:31:44');
/*!40000 ALTER TABLE `want` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'campus_book'
--

--
-- Dumping routines for database 'campus_book'
--
/*!50003 DROP PROCEDURE IF EXISTS `sp_match_want` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_match_want`(IN p_book_id INT, IN p_price DECIMAL(8,2), OUT p_matched INT)
BEGIN
    UPDATE want SET status = 'matched'
     WHERE book_id = p_book_id AND status = 'open' AND max_price >= p_price;
    SET p_matched = ROW_COUNT();
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_place_order` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_place_order`(IN p_listing_id INT, IN p_buyer_id INT)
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
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Current Database: `campus_book`
--

USE `campus_book`;

--
-- Final view structure for view `v_college_stats`
--

/*!50001 DROP VIEW IF EXISTS `v_college_stats`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_college_stats` AS select `col`.`college_name` AS `college_name`,count(`o`.`order_id`) AS `成交单数`,ifnull(sum(`o`.`amount`),0) AS `交易总额` from (((`college` `col` join `major` `m` on((`m`.`college_id` = `col`.`college_id`))) join `user` `u` on((`u`.`major_id` = `m`.`major_id`))) join `sale_order` `o` on(((`o`.`buyer_id` = `u`.`user_id`) and (`o`.`status` = 'completed')))) group by `col`.`college_id`,`col`.`college_name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_hot_books`
--

/*!50001 DROP VIEW IF EXISTS `v_hot_books`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_hot_books` AS select `b`.`book_id` AS `book_id`,`b`.`title` AS `title`,count(`o`.`order_id`) AS `销量`,round(avg(`r`.`rating`),2) AS `平均评分` from (((`book` `b` join `listing` `l` on((`l`.`book_id` = `b`.`book_id`))) join `sale_order` `o` on(((`o`.`listing_id` = `l`.`listing_id`) and (`o`.`status` = 'completed')))) left join `review` `r` on((`r`.`order_id` = `o`.`order_id`))) group by `b`.`book_id`,`b`.`title` order by `销量` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_on_sale_books`
--

/*!50001 DROP VIEW IF EXISTS `v_on_sale_books`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_on_sale_books` AS select `l`.`listing_id` AS `listing_id`,`b`.`title` AS `title`,`b`.`isbn` AS `isbn`,`b`.`author` AS `author`,`b`.`price_new` AS `price_new`,`l`.`book_cond` AS `book_cond`,`l`.`price` AS `price`,`u`.`nickname` AS `seller`,`u`.`credit_score` AS `credit_score`,`c`.`course_name` AS `course_name` from (((`listing` `l` join `book` `b` on((`l`.`book_id` = `b`.`book_id`))) join `user` `u` on((`l`.`seller_id` = `u`.`user_id`))) left join `course` `c` on((`b`.`course_id` = `c`.`course_id`))) where ((`l`.`status` = 'on_sale') and (`l`.`audit_status` = 'approved')) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_user_summary`
--

/*!50001 DROP VIEW IF EXISTS `v_user_summary`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_user_summary` AS select `u`.`user_id` AS `user_id`,`u`.`nickname` AS `nickname`,`u`.`credit_score` AS `credit_score`,(select count(0) from (`sale_order` `o` join `listing` `l` on((`o`.`listing_id` = `l`.`listing_id`))) where ((`l`.`seller_id` = `u`.`user_id`) and (`o`.`status` = 'completed'))) AS `累计卖出`,(select round(avg(`r`.`rating`),2) from `review` `r` where (`r`.`reviewee_id` = `u`.`user_id`)) AS `平均获评` from `user` `u` where (`u`.`role` = 'student') */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_专业`
--

/*!50001 DROP VIEW IF EXISTS `v_专业`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_专业` AS select `major`.`major_id` AS `专业编号`,`major`.`major_name` AS `专业名称`,`major`.`college_id` AS `所属学院` from `major` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_举报`
--

/*!50001 DROP VIEW IF EXISTS `v_举报`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_举报` AS select `report`.`report_id` AS `举报编号`,`report`.`reporter_id` AS `举报人ID`,`report`.`listing_id` AS `被举报挂单ID`,`report`.`reason` AS `举报理由`,`report`.`status` AS `处理状态`,`report`.`create_time` AS `举报时间` from `report` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_二手书挂单`
--

/*!50001 DROP VIEW IF EXISTS `v_二手书挂单`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_二手书挂单` AS select `listing`.`listing_id` AS `挂单编号`,`listing`.`seller_id` AS `卖家ID`,`listing`.`book_id` AS `教材ID`,`listing`.`book_cond` AS `成色`,`listing`.`price` AS `售价(元)`,`listing`.`description` AS `商品描述`,`listing`.`status` AS `挂单状态`,`listing`.`audit_status` AS `审核状态`,`listing`.`pub_time` AS `发布时间` from `listing` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_交易互评（一单一评/人）`
--

/*!50001 DROP VIEW IF EXISTS `v_交易互评（一单一评/人）`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_交易互评（一单一评/人）` AS select `review`.`review_id` AS `评价编号`,`review`.`order_id` AS `关联订单`,`review`.`reviewer_id` AS `评价人(买家)`,`review`.`reviewee_id` AS `被评价人(卖家)`,`review`.`rating` AS `评分1-5星`,`review`.`content` AS `评价内容`,`review`.`create_time` AS `评价时间` from `review` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_信用分流水（触发器自动写入）`
--

/*!50001 DROP VIEW IF EXISTS `v_信用分流水（触发器自动写入）`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_信用分流水（触发器自动写入）` AS select `credit_log`.`log_id` AS `流水编号`,`credit_log`.`user_id` AS `所属用户ID`,`credit_log`.`delta` AS `分值变动(+5/-10)`,`credit_log`.`reason` AS `变动原因`,`credit_log`.`ref_order_id` AS `关联订单ID`,`credit_log`.`create_time` AS `发生时间` from `credit_log` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_学院`
--

/*!50001 DROP VIEW IF EXISTS `v_学院`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_学院` AS select `college`.`college_id` AS `学院编号`,`college`.`college_name` AS `学院名称` from `college` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_收藏`
--

/*!50001 DROP VIEW IF EXISTS `v_收藏`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_收藏` AS select `favorite`.`user_id` AS `收藏用户ID`,`favorite`.`listing_id` AS `收藏的挂单ID`,`favorite`.`create_time` AS `收藏时间` from `favorite` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_教材元数据`
--

/*!50001 DROP VIEW IF EXISTS `v_教材元数据`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_教材元数据` AS select `book`.`book_id` AS `教材编号`,`book`.`isbn` AS `ISBN书号`,`book`.`title` AS `书名`,`book`.`author` AS `作者`,`book`.`publisher` AS `出版社`,`book`.`edition` AS `版次`,`book`.`price_new` AS `新书定价(元)`,`book`.`course_id` AS `相关课程` from `book` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_求购单`
--

/*!50001 DROP VIEW IF EXISTS `v_求购单`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_求购单` AS select `want`.`want_id` AS `求购编号`,`want`.`buyer_id` AS `求购人ID`,`want`.`book_id` AS `目标教材ID`,`want`.`max_price` AS `心理最高价(元)`,`want`.`status` AS `求购状态`,`want`.`create_time` AS `发布时间` from `want` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_用户（信用分体系）`
--

/*!50001 DROP VIEW IF EXISTS `v_用户（信用分体系）`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_用户（信用分体系）` AS select `user`.`user_id` AS `用户编号`,`user`.`student_no` AS `学号`,`user`.`username` AS `登录用户名`,`user`.`password_hash` AS `密码摘要(SHA-256)`,`user`.`nickname` AS `昵称`,`user`.`phone` AS `手机号`,`user`.`major_id` AS `所属专业`,`user`.`role` AS `角色`,`user`.`credit_score` AS `信用分(0-150,初始100)`,`user`.`reg_time` AS `注册时间`,`user`.`status` AS `账号状态` from `user` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_留言与议价`
--

/*!50001 DROP VIEW IF EXISTS `v_留言与议价`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_留言与议价` AS select `message`.`msg_id` AS `留言编号`,`message`.`listing_id` AS `关联挂单`,`message`.`sender_id` AS `留言人ID`,`message`.`content` AS `留言内容`,`message`.`offer_price` AS `议价出价(元,可空)`,`message`.`create_time` AS `留言时间` from `message` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_订单（状态机）`
--

/*!50001 DROP VIEW IF EXISTS `v_订单（状态机）`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_订单（状态机）` AS select `sale_order`.`order_id` AS `订单编号`,`sale_order`.`listing_id` AS `关联挂单`,`sale_order`.`buyer_id` AS `买家ID`,`sale_order`.`amount` AS `成交金额(元)`,`sale_order`.`status` AS `订单状态`,`sale_order`.`create_time` AS `下单时间`,`sale_order`.`complete_time` AS `完成时间` from `sale_order` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_课程`
--

/*!50001 DROP VIEW IF EXISTS `v_课程`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_课程` AS select `course`.`course_id` AS `课程编号`,`course`.`course_name` AS `课程名称`,`course`.`teacher` AS `授课教师`,`course`.`college_id` AS `开课学院` from `course` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-29 20:39:52
