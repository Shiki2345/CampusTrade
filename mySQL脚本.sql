-- -----------------------------------------------------
-- 数据库初始化脚本
-- 项目: 校园二手交易平台
-- -----------------------------------------------------

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- -----------------------------------------------------
-- Table `users`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `student_id` VARCHAR(20) NOT NULL COMMENT '学号，唯一标识',
  `username` VARCHAR(50) NOT NULL COMMENT '用户昵称',
  `password` VARCHAR(255) NOT NULL COMMENT '密码 (实际项目中应存储哈希值)',
  `contact_info` VARCHAR(100) NULL COMMENT '联系方式 (微信/手机号)',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '注册时间',
  PRIMARY KEY (`id`),
  UNIQUE INDEX `student_id_UNIQUE` (`student_id` ASC)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- -----------------------------------------------------
-- Table `categories`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `categories`;
CREATE TABLE `categories` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '分类ID',
  `name` VARCHAR(50) NOT NULL COMMENT '分类名称',
  PRIMARY KEY (`id`),
  UNIQUE INDEX `name_UNIQUE` (`name` ASC)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商品分类表';

-- -----------------------------------------------------
-- Table `products`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `products`;
CREATE TABLE `products` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '商品ID',
  `seller_id` INT NOT NULL COMMENT '卖家ID',
  `category_id` INT NOT NULL COMMENT '分类ID',
  `name` VARCHAR(100) NOT NULL COMMENT '商品名称',
  `description` TEXT NULL COMMENT '商品描述',
  `price` DECIMAL(10, 2) NOT NULL COMMENT '价格',
  `status` TINYINT NOT NULL DEFAULT 0 COMMENT '商品状态 (0: 在售, 1: 交易中, 2: 已售出)',
  `image_url` VARCHAR(255) NULL COMMENT '商品图片链接',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '发布时间',
  PRIMARY KEY (`id`),
  INDEX `fk_products_users_idx` (`seller_id` ASC),
  INDEX `fk_products_categories_idx` (`category_id` ASC),
  CONSTRAINT `fk_products_users`
    FOREIGN KEY (`seller_id`)
    REFERENCES `users` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_products_categories`
    FOREIGN KEY (`category_id`)
    REFERENCES `categories` (`id`)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商品表';

-- -----------------------------------------------------
-- Table `orders`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '订单ID',
  `buyer_id` INT NOT NULL COMMENT '买家ID',
  `seller_id` INT NOT NULL COMMENT '卖家ID',
  `product_id` INT NOT NULL COMMENT '商品ID',
  `status` ENUM('待确认', '已发货', '已完成', '已取消') NOT NULL DEFAULT '待确认' COMMENT '订单状态',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  INDEX `fk_orders_buyer_idx` (`buyer_id` ASC),
  INDEX `fk_orders_seller_idx` (`seller_id` ASC),
  INDEX `fk_orders_product_idx` (`product_id` ASC),
  CONSTRAINT `fk_orders_buyer`
    FOREIGN KEY (`buyer_id`)
    REFERENCES `users` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_orders_seller`
    FOREIGN KEY (`seller_id`)
    REFERENCES `users` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_orders_product`
    FOREIGN KEY (`product_id`)
    REFERENCES `products` (`id`)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单表';

-- -----------------------------------------------------
-- Table `reviews`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `reviews`;
CREATE TABLE `reviews` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '评价ID',
  `order_id` INT NOT NULL COMMENT '订单ID',
  `reviewer_id` INT NOT NULL COMMENT '评价人ID (买家)',
  `content` TEXT NULL COMMENT '评价内容',
  `rating` TINYINT NOT NULL COMMENT '评分 (1-5)',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '评价时间',
  PRIMARY KEY (`id`),
  UNIQUE INDEX `order_id_UNIQUE` (`order_id` ASC),
  INDEX `fk_reviews_orders_idx` (`order_id` ASC),
  INDEX `fk_reviews_users_idx` (`reviewer_id` ASC),
  CONSTRAINT `fk_reviews_orders`
    FOREIGN KEY (`order_id`)
    REFERENCES `orders` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_reviews_users`
    FOREIGN KEY (`reviewer_id`)
    REFERENCES `users` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='评价表';

SET FOREIGN_KEY_CHECKS = 1;


-- -----------------------------------------------------
-- Mock Data Insertion
-- -----------------------------------------------------

-- 1. 插入用户数据
INSERT INTO `users` (`student_id`, `username`, `password`, `contact_info`) VALUES
('2021001', '快乐小狗', 'hashed_password_1', 'wechat: happy_dog'),
('2021002', '猫咪投资者', 'hashed_password_2', 'tel: 13800138002'),
('2021003', '张三', 'hashed_password_3', 'tel: 13800138003'),
('2021004', '李四', 'hashed_password_4', 'wechat: lisi_wx');

-- 2. 插入分类数据
INSERT INTO `categories` (`name`) VALUES
('书籍教材'),
('电子数码'),
('生活用品'),
('运动户外');

-- 3. 插入商品数据 (关联用户和分类)
INSERT INTO `products` (`seller_id`, `category_id`, `name`, `description`, `price`, `status`, `image_url`) VALUES
(1, 1, 'C语言程序设计（第四版）', '9成新，刚考完试，书很新，附送复习资料。交易地点：二食堂门口', 15.00, 0, 'http://example.com/images/c_lang.jpg'),
(2, 2, '罗技鼠标 G304', '用了半年，手感很好，换了新的所以出掉。', 89.00, 0, 'http://example.com/images/g304.jpg'),
(1, 2, '苹果原装充电头 20W', '几乎全新，买手机带的，自己有充电器用不上。', 50.00, 2, 'http://example.com/images/apple_charger.jpg'),
(3, 3, '全新未使用电水壶', '宿舍限电，买来发现用不了，全新转让。', 35.50, 0, 'http://example.com/images/kettle.jpg'),
(4, 1, '考研英语真题（2010-2020）', '内含详细笔记，适合考研党。', 25.00, 1, 'http://example.com/images/english_exam.jpg');

-- 4. 插入订单数据 (一个已完成，一个已发货，一个待确认)
-- 注意: product_id=3 的商品已售出, product_id=5 的商品在交易中
INSERT INTO `orders` (`buyer_id`, `seller_id`, `product_id`, `status`) VALUES
(3, 1, 3, '已完成'),  -- 张三 购买了 快乐小狗 的 充电头
(2, 4, 5, '已发货'),  -- 猫咪投资者 购买了 李四 的 考研真题
(4, 2, 2, '待确认');  -- 李四 购买了 猫咪投资者 的 鼠标

-- 5. 插入评价数据 (只能为已完成的订单)
-- 注意: 只有 order_id=1 的订单是 '已完成' 状态
INSERT INTO `reviews` (`order_id`, `reviewer_id`, `content`, `rating`) VALUES
(1, 3, '东西不错，卖家很准时，交易很愉快！', 5);
