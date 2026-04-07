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
