DROP DATABASE IF EXISTS estateadvance;
CREATE DATABASE estateadvance CHARACTER SET utf8;
USE estateadvance;

SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS assignmentbuilding;
DROP TABLE IF EXISTS assignmentcustomer;
DROP TABLE IF EXISTS buildingrenttype;
DROP TABLE IF EXISTS rentarea;
DROP TABLE IF EXISTS user_role;
DROP TABLE IF EXISTS transaction;
DROP TABLE IF EXISTS building;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS user;
DROP TABLE IF EXISTS role;
DROP TABLE IF EXISTS renttype;

SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE role (
  id BIGINT AUTO_INCREMENT,
  name VARCHAR(255),
  code VARCHAR(255),
  createddate DATETIME,
  modifieddate DATETIME,
  createdby VARCHAR(255),
  modifiedby VARCHAR(255),
  PRIMARY KEY(id)
);

INSERT INTO role VALUES
(1,'Quản lý','MANAGER',NULL,NULL,NULL,NULL),
(2,'Nhân viên','STAFF',NULL,NULL,NULL,NULL),
(3,'Khách hàng','USER',NULL,NULL,NULL,NULL);

CREATE TABLE user (
  id BIGINT AUTO_INCREMENT,
  username VARCHAR(255),
  password VARCHAR(255),
  fullname VARCHAR(255),
  phone VARCHAR(255),
  email VARCHAR(255),
  status INT,
  createddate DATETIME,
  modifieddate DATETIME,
  createdby VARCHAR(255),
  modifiedby VARCHAR(255),
  PRIMARY KEY(id),
  UNIQUE KEY(username)
);

INSERT INTO user VALUES
(1,'nguyenvana','$2a$10$/RUbuT9KIqk6f8enaTQiLOXzhnUkiwEJRdtzdrMXXwU7dgnLKTCYG','nguyen van a',NULL,NULL,1,NULL,NULL,NULL,NULL),
(2,'nguyenvanb','$2a$10$/RUbuT9KIqk6f8enaTQiLOXzhnUkiwEJRdtzdrMXXwU7dgnLKTCYG','nguyen van b',NULL,NULL,1,NULL,NULL,NULL,NULL),
(3,'nguyenvanc','$2a$10$/RUbuT9KIqk6f8enaTQiLOXzhnUkiwEJRdtzdrMXXwU7dgnLKTCYG','nguyen van c',NULL,NULL,1,NULL,NULL,NULL,NULL),
(4,'nguyenvand','$2a$10$/RUbuT9KIqk6f8enaTQiLOXzhnUkiwEJRdtzdrMXXwU7dgnLKTCYG','nguyen van d',NULL,NULL,1,NULL,NULL,NULL,NULL),
(5,'admin','$2a$10$/RUbuT9KIqk6f8enaTQiLOXzhnUkiwEJRdtzdrMXXwU7dgnLKTCYG','Administrator',NULL,NULL,1,NULL,NULL,NULL,NULL);

CREATE TABLE customer (
  id BIGINT AUTO_INCREMENT,
  fullname VARCHAR(255),
  phone VARCHAR(255),
  email VARCHAR(255),
  companyname VARCHAR(255),
  demand VARCHAR(255),
  status VARCHAR(255),
  is_active TINYINT(1) DEFAULT 1,
  createddate DATETIME,
  modifieddate DATETIME,
  createdby VARCHAR(255),
  modifiedby VARCHAR(255),
  PRIMARY KEY(id)
);

INSERT INTO customer(fullname,phone,email,companyname,demand) VALUES
('Luc Van Hai','0905671231','hailv@gmail.com',NULL,NULL),
('Nguyen Xuan Hong','0205671231','hongxuanng@gmail.com',NULL,NULL),
('Ta Thi Cuc','0912121231','cucthita1@gmail.com',NULL,NULL);

CREATE TABLE building (
  id BIGINT AUTO_INCREMENT,
  name VARCHAR(255),
  street VARCHAR(255),
  ward VARCHAR(255),
  district VARCHAR(255),
  structure VARCHAR(255),
  numberofbasement INT,
  floorarea INT,
  direction VARCHAR(255),
  level VARCHAR(255),
  rentprice INT,
  rentpricedescription TEXT,
  servicefee VARCHAR(255),
  carfee VARCHAR(255),
  motofee VARCHAR(255),
  overtimefee VARCHAR(255),
  waterfee VARCHAR(255),
  electricityfee VARCHAR(255),
  deposit VARCHAR(255),
  payment VARCHAR(255),
  renttime VARCHAR(255),
  decorationtime VARCHAR(255),
  brokeragefee DECIMAL(13,2),
  type VARCHAR(255),
  note VARCHAR(255),
  linkofbuilding VARCHAR(255),
  map VARCHAR(255),
  avatar VARCHAR(255),
  createddate DATETIME,
  modifieddate DATETIME,
  createdby VARCHAR(255),
  modifiedby VARCHAR(255),
  managername VARCHAR(255),
  managerphone VARCHAR(255),
  PRIMARY KEY(id)
);

INSERT INTO building VALUES
(1,'Nam Giao Building Tower','59 phan xích long','Phường 2','QUAN_1',NULL,2,500,NULL,NULL,15,'15 triệu/m2',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'TANG_TRET,NGUYEN_CAN',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Anh Nam-Chị Linh','0915354727'),
(2,'ACM Tower','96 cao thắng','Phường 4','QUAN_2',NULL,2,650,NULL,NULL,18,'18 triệu/m2',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'NGUYEN_CAN',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Chú Thuận','0173546263'),
(3,'Alpha 2 Building Tower','153 nguyễn đình chiểu','Phường 6','QUAN_1',NULL,1,200,NULL,NULL,20,'20 triệu/m2',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'NOI_THAT',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Cô Lý','0555532578'),
(4,'IDD 1 Building','111 Lý Chính Thắng','Phường 7','QUAN_4',NULL,1,200,NULL,NULL,12,'12 triệu/m2',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'TANG_TRET,NGUYEN_CAN,NOI_THAT',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Anh Long','017345253');

CREATE TABLE assignmentbuilding (
  id BIGINT AUTO_INCREMENT,
  staffid BIGINT,
  buildingid BIGINT,
  createddate DATETIME,
  modifieddate DATETIME,
  createdby VARCHAR(255),
  modifiedby VARCHAR(255),
  PRIMARY KEY(id)
);

INSERT INTO assignmentbuilding VALUES
(1,1,2,NULL,NULL,NULL,NULL),
(2,3,2,NULL,NULL,NULL,NULL),
(3,1,3,NULL,NULL,NULL,NULL),
(4,4,3,NULL,NULL,NULL,NULL);

CREATE TABLE assignmentcustomer (
  id BIGINT AUTO_INCREMENT,
  staffid BIGINT,
  customerid BIGINT,
  createddate DATETIME,
  modifieddate DATETIME,
  createdby VARCHAR(255),
  modifiedby VARCHAR(255),
  PRIMARY KEY(id)
);

INSERT INTO assignmentcustomer(staffid,customerid) VALUES
(2,1),(2,3),(3,1),(3,3);

CREATE TABLE rentarea (
  id BIGINT AUTO_INCREMENT,
  value INT,
  buildingid BIGINT,
  createddate DATETIME,
  modifieddate DATETIME,
  createdby VARCHAR(255),
  modifiedby VARCHAR(255),
  PRIMARY KEY(id)
);

INSERT INTO rentarea VALUES
(1,100,1,NULL,NULL,NULL,NULL),
(2,200,1,NULL,NULL,NULL,NULL),
(3,200,2,NULL,NULL,NULL,NULL),
(4,300,2,NULL,NULL,NULL,NULL),
(5,400,2,NULL,NULL,NULL,NULL),
(6,300,3,NULL,NULL,NULL,NULL),
(7,400,3,NULL,NULL,NULL,NULL),
(8,500,3,NULL,NULL,NULL,NULL),
(9,100,4,NULL,NULL,NULL,NULL),
(10,400,4,NULL,NULL,NULL,NULL),
(11,250,4,NULL,NULL,NULL,NULL);

CREATE TABLE transaction (
  id BIGINT AUTO_INCREMENT,
  code VARCHAR(255),
  note VARCHAR(255),
  customerid BIGINT,
  staffid BIGINT,
  createddate DATETIME,
  modifieddate DATETIME,
  createdby VARCHAR(255),
  modifiedby VARCHAR(255),
  PRIMARY KEY(id)
);

CREATE TABLE user_role (
  id BIGINT AUTO_INCREMENT,
  role_id BIGINT,
  user_id BIGINT,
  createddate DATETIME,
  modifieddate DATETIME,
  createdby VARCHAR(255),
  modifiedby VARCHAR(255),
  PRIMARY KEY(id)
);

INSERT INTO user_role VALUES
(1,1,1,NULL,NULL,NULL,NULL),
(2,2,2,NULL,NULL,NULL,NULL),
(3,2,3,NULL,NULL,NULL,NULL),
(4,2,4,NULL,NULL,NULL,NULL),
(5,1,5,NULL,NULL,NULL,NULL);

USE `estateadvance`;

CREATE TABLE IF NOT EXISTS `accessory` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `productcode` varchar(50) NOT NULL,
  `name` varchar(255) NOT NULL,
  `category` varchar(255) DEFAULT NULL,
  `room` varchar(255) DEFAULT NULL,
  `price` decimal(15,2) DEFAULT NULL,
  `originalprice` decimal(15,2) DEFAULT NULL,
  `shortdescription` varchar(500) DEFAULT NULL,
  `description` text,
  `image` varchar(255) DEFAULT NULL,
  `stock` int(11) DEFAULT 0,
  `unitname` varchar(100) DEFAULT NULL,
  `featured` tinyint(1) DEFAULT 0,
  `status` varchar(50) DEFAULT 'AVAILABLE',
  `buildingid` bigint(20) DEFAULT NULL,
  `createddate` datetime DEFAULT NULL,
  `modifieddate` datetime DEFAULT NULL,
  `createdby` varchar(255) DEFAULT NULL,
  `modifiedby` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_accessory_building` (`buildingid`),
  CONSTRAINT `fk_accessory_building` FOREIGN KEY (`buildingid`) REFERENCES `building` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `accessory_order` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `ordercode` varchar(100) NOT NULL,
  `customername` varchar(255) NOT NULL,
  `customerphone` varchar(50) NOT NULL,
  `customeremail` varchar(255) DEFAULT NULL,
  `deliveryaddress` varchar(255) DEFAULT NULL,
  `note` text,
  `status` varchar(50) DEFAULT 'NEW',
  `subtotal` decimal(15,2) DEFAULT NULL,
  `shippingfee` decimal(15,2) DEFAULT NULL,
  `totalamount` decimal(15,2) DEFAULT NULL,
  `buildingid` bigint(20) DEFAULT NULL,
  `createddate` datetime DEFAULT NULL,
  `modifieddate` datetime DEFAULT NULL,
  `createdby` varchar(255) DEFAULT NULL,
  `modifiedby` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_accessory_ordercode` (`ordercode`),
  KEY `fk_accessory_order_building` (`buildingid`),
  CONSTRAINT `fk_accessory_order_building` FOREIGN KEY (`buildingid`) REFERENCES `building` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `accessory_order_item` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `orderid` bigint(20) NOT NULL,
  `accessoryid` bigint(20) DEFAULT NULL,
  `accessoryname` varchar(255) NOT NULL,
  `category` varchar(255) DEFAULT NULL,
  `unitprice` decimal(15,2) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `linetotal` decimal(15,2) DEFAULT NULL,
  `createddate` datetime DEFAULT NULL,
  `modifieddate` datetime DEFAULT NULL,
  `createdby` varchar(255) DEFAULT NULL,
  `modifiedby` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_accessory_order_item_order` (`orderid`),
  KEY `fk_accessory_order_item_accessory` (`accessoryid`),
  CONSTRAINT `fk_accessory_order_item_order` FOREIGN KEY (`orderid`) REFERENCES `accessory_order` (`id`),
  CONSTRAINT `fk_accessory_order_item_accessory` FOREIGN KEY (`accessoryid`) REFERENCES `accessory` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

INSERT INTO `accessory` (`productcode`, `name`, `category`, `room`, `price`, `originalprice`, `shortdescription`, `description`, `stock`, `unitname`, `featured`, `status`, `buildingid`) VALUES
('PK-001', 'Bộ sofa tiếp khách hiện đại', 'Bàn ghế', 'Phòng khách', 18500000, 21500000, 'Combo sofa 3 chỗ và 2 ghế đơn phù hợp nhà mẫu hoặc căn hộ bàn giao hoàn thiện.', 'Thiết kế tối giản, chất liệu dễ vệ sinh, phù hợp không gian tiếp khách trong căn hộ, shophouse hoặc văn phòng đại diện.', 5, 'Bộ', 1, 'AVAILABLE', 1),
('PK-002', 'Bộ bàn ăn 6 ghế gỗ sồi', 'Bàn ghế', 'Phòng ăn', 12900000, 14900000, 'Bộ bàn ăn 6 ghế giúp hoàn thiện trải nghiệm bàn giao nhà.', 'Bề mặt phủ chống xước, tông màu trung tính, phù hợp căn hộ và nhà phố.', 8, 'Bộ', 1, 'AVAILABLE', 1),
('PK-003', 'Gói trang trí phòng khách cơ bản', 'Trang trí', 'Phòng khách', 6900000, 7900000, 'Gói tranh, đèn, thảm và decor giúp căn nhà dễ chốt hơn khi giới thiệu khách xem.', 'Phù hợp staging căn hộ, nhà phố hoặc văn phòng cho thuê.', 20, 'Gói', 1, 'AVAILABLE', 3),
('PK-004', 'Tủ lưu trữ hồ sơ mini', 'Đồ nội thất', 'Văn phòng', 4200000, 5200000, 'Tủ gọn cho văn phòng giao dịch hoặc phòng làm việc cá nhân.', 'Thiết kế khóa an toàn, lưu trữ tài liệu hoặc vật dụng bàn giao.', 10, 'Tủ', 0, 'AVAILABLE', 2),
('PK-005', 'Bộ rèm cửa cao cấp', 'Trang trí', 'Phòng ngủ', 3600000, 4500000, 'Rèm hai lớp giúp tăng tính thẩm mỹ và riêng tư khi bàn giao nhà.', 'Chất liệu chống nắng 70%, có nhiều màu trung tính.', 12, 'Bộ', 0, 'AVAILABLE', 4),
('PK-006', 'Combo đèn trang trí bàn giao Premium', 'Combo bàn giao', 'Tổng thể', 15900000, 18500000, 'Bộ đèn phòng khách, bàn ăn và phòng ngủ theo concept đồng bộ.', 'Phù hợp khách mua nhà muốn setup nhanh trước khi vào ở hoặc cho thuê.', 6, 'Combo', 1, 'AVAILABLE', NULL),
('PK-007', 'Kệ tivi treo tường', 'Đồ nội thất', 'Phòng khách', 5500000, 6200000, 'Kệ gọn đẹp, tiết kiệm diện tích cho căn hộ mẫu.', 'Thiết kế đồng bộ với sofa và tông màu sáng.', 7, 'Bộ', 0, 'AVAILABLE', 1),
('PK-008', 'Bộ bàn làm việc + ghế ergonomic', 'Bàn ghế', 'Văn phòng', 9800000, 11200000, 'Phù hợp cho căn hộ officetel hoặc văn phòng nhỏ trong tòa nhà.', 'Bàn làm việc chống xước, ghế hỗ trợ cột sống.', 4, 'Bộ', 1, 'AVAILABLE', 2);
