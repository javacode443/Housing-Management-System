-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: cl45266146
-- ------------------------------------------------------
-- Server version	5.7.31

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `cl45266146`
--

/*!40000 DROP DATABASE IF EXISTS `cl45266146`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `cl45266146` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `cl45266146`;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) DEFAULT NULL COMMENT '配置参数值',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'swiper1','file/swiperPicture1.jpg'),(2,'swiper2','file/swiperPicture2.jpg'),(3,'swiper3','file/swiperPicture3.jpg');
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fangdong`
--

DROP TABLE IF EXISTS `fangdong`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fangdong` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `fangdongzhanghao` varchar(200) NOT NULL COMMENT '房东账号',
  `fangdongmima` varchar(200) NOT NULL COMMENT '房东密码',
  `fangdongxingming` varchar(200) NOT NULL COMMENT '房东姓名',
  `touxiang` longtext COMMENT '头像',
  `lianxifangshi` varchar(200) NOT NULL COMMENT '联系方式',
  `shenfenzhenghao` varchar(200) NOT NULL COMMENT '身份证号',
  PRIMARY KEY (`id`),
  UNIQUE KEY `fangdongzhanghao` (`fangdongzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=1711185515575 DEFAULT CHARSET=utf8 COMMENT='房东';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fangdong`
--

LOCK TABLES `fangdong` WRITE;
/*!40000 ALTER TABLE `fangdong` DISABLE KEYS */;
INSERT INTO `fangdong` VALUES (41,'2024-03-23 09:09:53','房东账号1','123456','房东姓名1','file/fangdongTouxiang1.jpg','19819881111','441622200101010001'),(42,'2024-03-23 09:09:53','房东账号2','123456','房东姓名2','file/fangdongTouxiang2.jpg','19819881112','441622200202020002'),(43,'2024-03-23 09:09:53','房东账号3','123456','房东姓名3','file/fangdongTouxiang3.jpg','19819881113','441622200303030003'),(44,'2024-03-23 09:09:53','房东账号4','123456','房东姓名4','file/fangdongTouxiang4.jpg','19819881114','441622200404040004'),(45,'2024-03-23 09:09:53','房东账号5','123456','房东姓名5','file/fangdongTouxiang5.jpg','19819881115','441622200505050005'),(46,'2024-03-23 09:09:53','房东账号6','123456','房东姓名6','file/fangdongTouxiang6.jpg','19819881116','441622200606060006'),(1711185515574,'2024-03-23 09:18:35','房东1','123456','张三','file/1711185500895.jpeg','13548235685','110354879586584');
/*!40000 ALTER TABLE `fangdong` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fangwuhuxing`
--

DROP TABLE IF EXISTS `fangwuhuxing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fangwuhuxing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `fangwuhuxing` varchar(200) DEFAULT NULL COMMENT '房屋户型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1711185460885 DEFAULT CHARSET=utf8 COMMENT='房屋户型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fangwuhuxing`
--

LOCK TABLES `fangwuhuxing` WRITE;
/*!40000 ALTER TABLE `fangwuhuxing` DISABLE KEYS */;
INSERT INTO `fangwuhuxing` VALUES (51,'2024-03-23 09:09:53','房屋户型1'),(52,'2024-03-23 09:09:53','房屋户型2'),(53,'2024-03-23 09:09:53','房屋户型3'),(54,'2024-03-23 09:09:53','房屋户型4'),(55,'2024-03-23 09:09:53','房屋户型5'),(56,'2024-03-23 09:09:53','房屋户型6'),(1711185460884,'2024-03-23 09:17:40','大三房');
/*!40000 ALTER TABLE `fangwuhuxing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fangwuxinxi`
--

DROP TABLE IF EXISTS `fangwuxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fangwuxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `fangwumingcheng` varchar(200) NOT NULL COMMENT '房屋名称',
  `fangwutupian` longtext COMMENT '房屋图片',
  `fangwuhuxing` varchar(200) NOT NULL COMMENT '房屋户型',
  `fangwumianji` varchar(200) DEFAULT NULL COMMENT '房屋面积',
  `fangwudizhi` varchar(200) DEFAULT NULL COMMENT '房屋地址',
  `zulinjiage` double NOT NULL COMMENT '租赁价格',
  `fangwujieshao` longtext COMMENT '房屋介绍',
  `fangdongzhanghao` varchar(200) DEFAULT NULL COMMENT '房东账号',
  `fangdongxingming` varchar(200) DEFAULT NULL COMMENT '房东姓名',
  `lianxifangshi` varchar(200) DEFAULT NULL COMMENT '联系方式',
  `sfsh` varchar(200) DEFAULT NULL COMMENT '是否审核',
  `shhf` longtext COMMENT '回复内容',
  `fangwuzhuangtai` varchar(200) DEFAULT NULL COMMENT '房屋状态',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1711185572230 DEFAULT CHARSET=utf8 COMMENT='房屋信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fangwuxinxi`
--

LOCK TABLES `fangwuxinxi` WRITE;
/*!40000 ALTER TABLE `fangwuxinxi` DISABLE KEYS */;
INSERT INTO `fangwuxinxi` VALUES (61,'2024-03-23 09:09:53','房屋名称1','file/fangwuxinxiFangwutupian1.jpg,file/fangwuxinxiFangwutupian2.jpg,file/fangwuxinxiFangwutupian3.jpg','房屋户型1','房屋面积1','房屋地址1',1,'房屋介绍1','房东账号1','房东姓名1','联系方式1','是','','已租赁'),(62,'2024-03-23 09:09:53','房屋名称2','file/fangwuxinxiFangwutupian2.jpg,file/fangwuxinxiFangwutupian3.jpg,file/fangwuxinxiFangwutupian4.jpg','房屋户型2','房屋面积2','房屋地址2',2,'房屋介绍2','房东账号2','房东姓名2','联系方式2','是','','已租赁'),(63,'2024-03-23 09:09:53','房屋名称3','file/fangwuxinxiFangwutupian3.jpg,file/fangwuxinxiFangwutupian4.jpg,file/fangwuxinxiFangwutupian5.jpg','房屋户型3','房屋面积3','房屋地址3',3,'房屋介绍3','房东账号3','房东姓名3','联系方式3','是','','已租赁'),(64,'2024-03-23 09:09:53','房屋名称4','file/fangwuxinxiFangwutupian4.jpg,file/fangwuxinxiFangwutupian5.jpg,file/fangwuxinxiFangwutupian6.jpg','房屋户型4','房屋面积4','房屋地址4',4,'房屋介绍4','房东账号4','房东姓名4','联系方式4','是','','已租赁'),(65,'2024-03-23 09:09:53','房屋名称5','file/fangwuxinxiFangwutupian5.jpg,file/fangwuxinxiFangwutupian6.jpg,file/fangwuxinxiFangwutupian7.jpg','房屋户型5','房屋面积5','房屋地址5',5,'房屋介绍5','房东账号5','房东姓名5','联系方式5','是','','已租赁'),(66,'2024-03-23 09:09:53','房屋名称6','file/fangwuxinxiFangwutupian6.jpg,file/fangwuxinxiFangwutupian7.jpg,file/fangwuxinxiFangwutupian8.jpg','房屋户型6','房屋面积6','房屋地址6',6,'房屋介绍6','房东账号6','房东姓名6','联系方式6','是','','已租赁'),(1711185572229,'2024-03-23 09:19:31','金装大三房','file/1711185555239.png','大三房','150','啊塞擦声擦深V擦的',3658,'<p>啊俗称扫ICv哈皮的深V哈的哦iv好哦爱红阿斯</p>','房东1','张三','13548235685','是','审核通过','空闲');
/*!40000 ALTER TABLE `fangwuxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kanfangshenqing`
--

DROP TABLE IF EXISTS `kanfangshenqing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `kanfangshenqing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `fangwumingcheng` varchar(200) DEFAULT NULL COMMENT '房屋名称',
  `fangwuhuxing` varchar(200) DEFAULT NULL COMMENT '房屋户型',
  `fangwudizhi` varchar(200) DEFAULT NULL COMMENT '房屋地址',
  `zulinjiage` varchar(200) DEFAULT NULL COMMENT '租赁价格',
  `fangdongzhanghao` varchar(200) DEFAULT NULL COMMENT '房东账号',
  `fangdongxingming` varchar(200) DEFAULT NULL COMMENT '房东姓名',
  `lianxifangshi` varchar(200) DEFAULT NULL COMMENT '联系方式',
  `kanfangshijian` datetime DEFAULT NULL COMMENT '看房时间',
  `zuhuzhanghao` varchar(200) DEFAULT NULL COMMENT '租户账号',
  `zuhuxingming` varchar(200) DEFAULT NULL COMMENT '租户姓名',
  `dianhuahaoma` varchar(200) DEFAULT NULL COMMENT '电话号码',
  `sfsh` varchar(200) DEFAULT NULL COMMENT '是否审核',
  `shhf` longtext COMMENT '回复内容',
  `crossuserid` bigint(20) DEFAULT NULL COMMENT '跨表用户id',
  `crossrefid` bigint(20) DEFAULT NULL COMMENT '跨表主键id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1711185678283 DEFAULT CHARSET=utf8 COMMENT='看房申请';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kanfangshenqing`
--

LOCK TABLES `kanfangshenqing` WRITE;
/*!40000 ALTER TABLE `kanfangshenqing` DISABLE KEYS */;
INSERT INTO `kanfangshenqing` VALUES (71,'2024-03-23 09:09:53','房屋名称1','房屋户型1','房屋地址1','租赁价格1','房东账号1','房东姓名1','联系方式1','2024-03-23 17:09:53','租户账号1','租户姓名1','电话号码1','是','',1,1),(72,'2024-03-23 09:09:53','房屋名称2','房屋户型2','房屋地址2','租赁价格2','房东账号2','房东姓名2','联系方式2','2024-03-23 17:09:53','租户账号2','租户姓名2','电话号码2','是','',2,2),(73,'2024-03-23 09:09:53','房屋名称3','房屋户型3','房屋地址3','租赁价格3','房东账号3','房东姓名3','联系方式3','2024-03-23 17:09:53','租户账号3','租户姓名3','电话号码3','是','',3,3),(74,'2024-03-23 09:09:53','房屋名称4','房屋户型4','房屋地址4','租赁价格4','房东账号4','房东姓名4','联系方式4','2024-03-23 17:09:53','租户账号4','租户姓名4','电话号码4','是','',4,4),(75,'2024-03-23 09:09:53','房屋名称5','房屋户型5','房屋地址5','租赁价格5','房东账号5','房东姓名5','联系方式5','2024-03-23 17:09:53','租户账号5','租户姓名5','电话号码5','是','',5,5),(76,'2024-03-23 09:09:53','房屋名称6','房屋户型6','房屋地址6','租赁价格6','房东账号6','房东姓名6','联系方式6','2024-03-23 17:09:53','租户账号6','租户姓名6','电话号码6','是','',6,6),(1711185678282,'2024-03-23 09:21:18','金装大三房','大三房','啊塞擦声擦深V擦的','3658','房东1','张三','13548235685','2024-03-25 15:00:00','租户1','李四','13548235685','是','请于约定好的时间准时到达xxx地址会面',1711185643346,1711185572229);
/*!40000 ALTER TABLE `kanfangshenqing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `menu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `menujson` longtext COMMENT '菜单',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='菜单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES (1,'2024-03-23 09:09:53','[{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-album\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"租户\",\"menuJump\":\"列表\",\"tableName\":\"zuhu\"}],\"fontClass\":\"icon-user6\",\"menu\":\"用户管理\",\"unicode\":\"&#xef9c;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-news\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"房东\",\"menuJump\":\"列表\",\"tableName\":\"fangdong\"}],\"fontClass\":\"icon-common48\",\"menu\":\"房东管理\",\"unicode\":\"&#xef65;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-vipcard\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"管理员\",\"menuJump\":\"列表\",\"tableName\":\"users\"}],\"fontClass\":\"icon-common35\",\"menu\":\"管理员管理\",\"unicode\":\"&#xee8c;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-goodsnew\",\"buttons\":[\"查看\",\"删除\",\"审核\"],\"menu\":\"房屋信息\",\"menuJump\":\"列表\",\"tableName\":\"fangwuxinxi\"},{\"appFrontIcon\":\"cuIcon-clothes\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"房屋户型\",\"menuJump\":\"列表\",\"tableName\":\"fangwuhuxing\"}],\"fontClass\":\"icon-common35\",\"menu\":\"房屋信息管理\",\"unicode\":\"&#xee8c;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-album\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"看房申请\",\"menuJump\":\"列表\",\"tableName\":\"kanfangshenqing\"}],\"fontClass\":\"icon-common20\",\"menu\":\"看房申请管理\",\"unicode\":\"&#xee02;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-full\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"租赁合同\",\"menuJump\":\"列表\",\"tableName\":\"zulinhetong\"}],\"fontClass\":\"icon-common18\",\"menu\":\"租赁合同管理\",\"unicode\":\"&#xedff;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-form\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"收租信息\",\"menuJump\":\"列表\",\"tableName\":\"shouzuxinxi\"}],\"fontClass\":\"icon-common39\",\"menu\":\"收租信息管理\",\"unicode\":\"&#xeeba;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-similar\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"轮播图\",\"menuJump\":\"列表\",\"tableName\":\"config\"}],\"fontClass\":\"icon-common46\",\"menu\":\"轮播图管理\",\"unicode\":\"&#xef3d;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-circle\",\"buttons\":[\"查看\",\"申请\",\"看房申请\"],\"fontClass\":\"icon-common1\",\"menu\":\"房屋信息\",\"menuJump\":\"列表\",\"tableName\":\"fangwuxinxi\",\"unicode\":\"&#xeda3;\"}],\"fontClass\":\"icon-common1\",\"menu\":\"房屋信息\",\"unicode\":\"&#xeda3;\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"管理员\",\"tableName\":\"users\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-album\",\"buttons\":[\"查看\",\"删除\",\"修改\"],\"menu\":\"看房申请\",\"menuJump\":\"列表\",\"tableName\":\"kanfangshenqing\"}],\"fontClass\":\"icon-common20\",\"menu\":\"看房申请管理\",\"unicode\":\"&#xee02;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-full\",\"buttons\":[\"查看\"],\"menu\":\"租赁合同\",\"menuJump\":\"列表\",\"tableName\":\"zulinhetong\"}],\"fontClass\":\"icon-common18\",\"menu\":\"租赁合同管理\",\"unicode\":\"&#xedff;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-form\",\"buttons\":[\"查看\",\"支付\"],\"menu\":\"收租信息\",\"menuJump\":\"列表\",\"tableName\":\"shouzuxinxi\"}],\"fontClass\":\"icon-common39\",\"menu\":\"收租信息管理\",\"unicode\":\"&#xeeba;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-circle\",\"buttons\":[\"查看\",\"申请\",\"看房申请\"],\"fontClass\":\"icon-common1\",\"menu\":\"房屋信息\",\"menuJump\":\"列表\",\"tableName\":\"fangwuxinxi\",\"unicode\":\"&#xeda3;\"}],\"fontClass\":\"icon-common1\",\"menu\":\"房屋信息\",\"unicode\":\"&#xeda3;\"}],\"hasBackLogin\":\"否\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"是\",\"hasFrontRegister\":\"是\",\"roleName\":\"租户\",\"tableName\":\"zuhu\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-goodsnew\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"房屋信息\",\"menuJump\":\"列表\",\"tableName\":\"fangwuxinxi\"}],\"fontClass\":\"icon-common35\",\"menu\":\"房屋信息管理\",\"unicode\":\"&#xee8c;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-album\",\"buttons\":[\"查看\",\"删除\",\"审核\"],\"menu\":\"看房申请\",\"menuJump\":\"列表\",\"tableName\":\"kanfangshenqing\"}],\"fontClass\":\"icon-common20\",\"menu\":\"看房申请管理\",\"unicode\":\"&#xee02;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-full\",\"buttons\":[\"新增\",\"查看\",\"删除\",\"修改\"],\"menu\":\"租赁合同\",\"menuJump\":\"列表\",\"tableName\":\"zulinhetong\"}],\"fontClass\":\"icon-common18\",\"menu\":\"租赁合同管理\",\"unicode\":\"&#xedff;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-form\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"收租信息\",\"menuJump\":\"列表\",\"tableName\":\"shouzuxinxi\"}],\"fontClass\":\"icon-common39\",\"menu\":\"收租信息管理\",\"unicode\":\"&#xeeba;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-circle\",\"buttons\":[\"查看\",\"申请\",\"看房申请\"],\"fontClass\":\"icon-common1\",\"menu\":\"房屋信息\",\"menuJump\":\"列表\",\"tableName\":\"fangwuxinxi\",\"unicode\":\"&#xeda3;\"}],\"fontClass\":\"icon-common1\",\"menu\":\"房屋信息\",\"unicode\":\"&#xeda3;\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"是\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"房东\",\"tableName\":\"fangdong\"}]');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shouzuxinxi`
--

DROP TABLE IF EXISTS `shouzuxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shouzuxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zhangdanhao` varchar(200) DEFAULT NULL COMMENT '账单号',
  `jifeiqujian` varchar(200) DEFAULT NULL COMMENT '计费区间',
  `zujin` double DEFAULT NULL COMMENT '租金',
  `dianfei` double DEFAULT NULL COMMENT '电费',
  `shuifei` double DEFAULT NULL COMMENT '水费',
  `guanlifei` double DEFAULT NULL COMMENT '管理费',
  `yingfujine` varchar(200) DEFAULT NULL COMMENT '应付金额',
  `zuhuzhanghao` varchar(200) DEFAULT NULL COMMENT '租户账号',
  `zuhuxingming` varchar(200) DEFAULT NULL COMMENT '租户姓名',
  `dianhuahaoma` varchar(200) DEFAULT NULL COMMENT '电话号码',
  `fangdongzhanghao` varchar(200) DEFAULT NULL COMMENT '房东账号',
  `fangdongxingming` varchar(200) DEFAULT NULL COMMENT '房东姓名',
  `lianxifangshi` varchar(200) DEFAULT NULL COMMENT '联系方式',
  `ispay` varchar(200) DEFAULT NULL COMMENT '是否支付',
  PRIMARY KEY (`id`),
  UNIQUE KEY `zhangdanhao` (`zhangdanhao`)
) ENGINE=InnoDB AUTO_INCREMENT=1711185837096 DEFAULT CHARSET=utf8 COMMENT='收租信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shouzuxinxi`
--

LOCK TABLES `shouzuxinxi` WRITE;
/*!40000 ALTER TABLE `shouzuxinxi` DISABLE KEYS */;
INSERT INTO `shouzuxinxi` VALUES (91,'2024-03-23 09:09:53','1111111111','计费区间1',1,1,1,1,'应付金额1','租户账号1','租户姓名1','电话号码1','房东账号1','房东姓名1','联系方式1','未支付'),(92,'2024-03-23 09:09:53','2222222222','计费区间2',2,2,2,2,'应付金额2','租户账号2','租户姓名2','电话号码2','房东账号2','房东姓名2','联系方式2','未支付'),(93,'2024-03-23 09:09:53','3333333333','计费区间3',3,3,3,3,'应付金额3','租户账号3','租户姓名3','电话号码3','房东账号3','房东姓名3','联系方式3','未支付'),(94,'2024-03-23 09:09:53','4444444444','计费区间4',4,4,4,4,'应付金额4','租户账号4','租户姓名4','电话号码4','房东账号4','房东姓名4','联系方式4','未支付'),(95,'2024-03-23 09:09:53','5555555555','计费区间5',5,5,5,5,'应付金额5','租户账号5','租户姓名5','电话号码5','房东账号5','房东姓名5','联系方式5','未支付'),(96,'2024-03-23 09:09:53','6666666666','计费区间6',6,6,6,6,'应付金额6','租户账号6','租户姓名6','电话号码6','房东账号6','房东姓名6','联系方式6','未支付'),(1711185837095,'2024-03-23 09:23:56','1711185797159','2024年3月11号到4月11号',2500,135,66,200,'2901.00','租户1','李四','13548235685','房东1','张三','13548235685','已支付');
/*!40000 ALTER TABLE `shouzuxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token`
--

DROP TABLE IF EXISTS `token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `token` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `tablename` varchar(100) DEFAULT NULL COMMENT '表名',
  `role` varchar(100) DEFAULT NULL COMMENT '角色',
  `token` varchar(200) NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
INSERT INTO `token` VALUES (1,1,'admin','users','管理员','n6z7vzxeso0mbk64n55ji94bxfj10dor','2024-03-23 09:17:13','2024-03-23 10:19:47'),(2,1711185515574,'房东1','fangdong','管理员','8a9nwzvfvb1ldttfes28d1xlnrv3dlq9','2024-03-23 09:18:47','2024-03-23 10:21:48'),(3,1711185643346,'租户1','zuhu','租户','iv77hu35g4zj6vkgtc0pf5wxaclanea5','2024-03-23 09:20:56','2024-03-23 10:20:57');
/*!40000 ALTER TABLE `token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) NOT NULL COMMENT '用户名',
  `password` varchar(200) NOT NULL COMMENT '密码',
  `role` varchar(200) DEFAULT NULL COMMENT '角色',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='管理员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2024-03-23 09:09:53','admin','admin','管理员');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `zuhu`
--

DROP TABLE IF EXISTS `zuhu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `zuhu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zuhuzhanghao` varchar(200) NOT NULL COMMENT '租户账号',
  `zuhumima` varchar(200) NOT NULL COMMENT '租户密码',
  `zuhuxingming` varchar(200) NOT NULL COMMENT '租户姓名',
  `touxiang` longtext COMMENT '头像',
  `dianhuahaoma` varchar(200) NOT NULL COMMENT '电话号码',
  `shenfenzhenghaoma` varchar(200) NOT NULL COMMENT '身份证号码',
  PRIMARY KEY (`id`),
  UNIQUE KEY `zuhuzhanghao` (`zuhuzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=1711185643347 DEFAULT CHARSET=utf8 COMMENT='租户';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `zuhu`
--

LOCK TABLES `zuhu` WRITE;
/*!40000 ALTER TABLE `zuhu` DISABLE KEYS */;
INSERT INTO `zuhu` VALUES (31,'2024-03-23 09:09:53','租户账号1','123456','租户姓名1','file/zuhuTouxiang1.jpg','19819881111','441622200101010001'),(32,'2024-03-23 09:09:53','租户账号2','123456','租户姓名2','file/zuhuTouxiang2.jpg','19819881112','441622200202020002'),(33,'2024-03-23 09:09:53','租户账号3','123456','租户姓名3','file/zuhuTouxiang3.jpg','19819881113','441622200303030003'),(34,'2024-03-23 09:09:53','租户账号4','123456','租户姓名4','file/zuhuTouxiang4.jpg','19819881114','441622200404040004'),(35,'2024-03-23 09:09:53','租户账号5','123456','租户姓名5','file/zuhuTouxiang5.jpg','19819881115','441622200505050005'),(36,'2024-03-23 09:09:53','租户账号6','123456','租户姓名6','file/zuhuTouxiang6.jpg','19819881116','441622200606060006'),(1711185643346,'2024-03-23 09:20:43','租户1','123456','李四','file/1711185630095.jpg','13548235685','110354825785986581');
/*!40000 ALTER TABLE `zuhu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `zulinhetong`
--

DROP TABLE IF EXISTS `zulinhetong`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `zulinhetong` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `hetongbianhao` varchar(200) DEFAULT NULL COMMENT '合同编号',
  `hetongxiangqing` longtext COMMENT '合同详情',
  `zuhuzhanghao` varchar(200) DEFAULT NULL COMMENT '租户账号',
  `zuhuxingming` varchar(200) DEFAULT NULL COMMENT '租户姓名',
  `fangdongzhanghao` varchar(200) DEFAULT NULL COMMENT '房东账号',
  `fangdongxingming` varchar(200) DEFAULT NULL COMMENT '房东姓名',
  PRIMARY KEY (`id`),
  UNIQUE KEY `hetongbianhao` (`hetongbianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=1711185791653 DEFAULT CHARSET=utf8 COMMENT='租赁合同';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `zulinhetong`
--

LOCK TABLES `zulinhetong` WRITE;
/*!40000 ALTER TABLE `zulinhetong` DISABLE KEYS */;
INSERT INTO `zulinhetong` VALUES (81,'2024-03-23 09:09:53','1111111111','','租户账号1','租户姓名1','房东账号1','房东姓名1'),(82,'2024-03-23 09:09:53','2222222222','','租户账号2','租户姓名2','房东账号2','房东姓名2'),(83,'2024-03-23 09:09:53','3333333333','','租户账号3','租户姓名3','房东账号3','房东姓名3'),(84,'2024-03-23 09:09:53','4444444444','','租户账号4','租户姓名4','房东账号4','房东姓名4'),(85,'2024-03-23 09:09:53','5555555555','','租户账号5','租户姓名5','房东账号5','房东姓名5'),(86,'2024-03-23 09:09:53','6666666666','','租户账号6','租户姓名6','房东账号6','房东姓名6'),(1711185791652,'2024-03-23 09:23:10','1711185760479','file/1711185767286.png','租户1','李四','房东1','张三');
/*!40000 ALTER TABLE `zulinhetong` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-03-29 18:10:09
