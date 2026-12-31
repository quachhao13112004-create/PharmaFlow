-- PharmaFlow | Database MySQL cho bản cài mới
-- Lược đồ theo MySQL 8.4.9 của dự án, đã tích hợp phần vị trí kho.
-- Tạo database trống cùng tên kết nối mặc định của ứng dụng.
-- Chạy toàn bộ file một lần và dừng ngay nếu có lỗi.

CREATE DATABASE `pharmaflow2`
  CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `pharmaflow2`;
SET NAMES utf8mb4;

-- 1. Tài khoản, phân quyền và xác thực

CREATE TABLE `roles` (
  `role_id` bigint NOT NULL AUTO_INCREMENT,
  `role_name` varchar(50) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`role_id`),
  UNIQUE KEY `uq_role_name` (`role_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `users` (
  `user_id` bigint NOT NULL AUTO_INCREMENT,
  `role_id` bigint NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `email` varchar(150) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `status` enum('HOAT_DONG','NGUNG_HOAT_DONG') NOT NULL DEFAULT 'HOAT_DONG',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `uq_user_email` (`email`),
  UNIQUE KEY `uq_user_username` (`username`),
  KEY `idx_user_role` (`role_id`),
  KEY `idx_user_status` (`status`),
  CONSTRAINT `fk_user_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `staff_profiles` (
  `staff_id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `employee_code` varchar(50) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`staff_id`),
  UNIQUE KEY `uq_staff_user` (`user_id`),
  UNIQUE KEY `uq_staff_employee_code` (`employee_code`),
  CONSTRAINT `fk_staff_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `customer_profiles` (
  `customer_id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `province_city` varchar(100) DEFAULT NULL,
  `district` varchar(100) DEFAULT NULL,
  `ward` varchar(100) DEFAULT NULL,
  `detailed_address` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`customer_id`),
  UNIQUE KEY `uq_customer_user` (`user_id`),
  CONSTRAINT `fk_customer_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `verification_tokens` (
  `token_id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `token_hash` varchar(64) NOT NULL,
  `token_type` enum('XAC_THUC_EMAIL','DAT_LAI_MAT_KHAU') NOT NULL,
  `expires_at` datetime NOT NULL,
  `used_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`token_id`),
  KEY `idx_vt_user` (`user_id`),
  KEY `idx_vt_hash` (`token_hash`),
  CONSTRAINT `fk_vt_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- 2. Danh mục và nhà cung cấp

CREATE TABLE `categories` (
  `category_id` bigint NOT NULL AUTO_INCREMENT,
  `category_name` varchar(150) NOT NULL,
  `description` varchar(500) DEFAULT NULL,
  `status` enum('HOAT_DONG','NGUNG_HOAT_DONG') NOT NULL DEFAULT 'HOAT_DONG',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`category_id`),
  UNIQUE KEY `uq_category_name` (`category_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `products` (
  `product_id` bigint NOT NULL AUTO_INCREMENT,
  `category_id` bigint NOT NULL,
  `product_name` varchar(200) NOT NULL,
  `sku` varchar(100) NOT NULL,
  `barcode` varchar(100) DEFAULT NULL,
  `active_ingredient` varchar(255) DEFAULT NULL,
  `strength` varchar(100) DEFAULT NULL,
  `dosage_form` varchar(100) DEFAULT NULL,
  `manufacturer` varchar(200) DEFAULT NULL,
  `registration_number` varchar(100) DEFAULT NULL,
  `short_description` varchar(500) DEFAULT NULL,
  `indication` text,
  `usage_instruction` text,
  `warnings` text,
  `contraindications` text,
  `product_type` enum('KHONG_KE_DON','KE_DON','HAN_CHE') NOT NULL,
  `selling_unit` varchar(100) NOT NULL,
  `selling_price` decimal(15,2) NOT NULL,
  `online_sale_allowed` tinyint(1) NOT NULL DEFAULT '0',
  `status` enum('HOAT_DONG','NGUNG_HOAT_DONG') NOT NULL DEFAULT 'HOAT_DONG',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`product_id`),
  UNIQUE KEY `uq_product_sku` (`sku`),
  UNIQUE KEY `uq_product_barcode` (`barcode`),
  KEY `idx_product_category` (`category_id`),
  KEY `idx_product_type` (`product_type`),
  KEY `idx_product_status` (`status`),
  KEY `idx_product_name` (`product_name`),
  CONSTRAINT `fk_product_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`),
  CONSTRAINT `chk_product_price` CHECK ((`selling_price` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `product_catalog_details` (
  `product_id` bigint NOT NULL,
  `image_path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `catalog_visible` tinyint(1) NOT NULL DEFAULT '1',
  `health_care` tinyint(1) NOT NULL DEFAULT '0',
  `mother_baby` tinyint(1) NOT NULL DEFAULT '0',
  `source_url` varchar(1000) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price_source_url` varchar(1000) COLLATE utf8mb4_unicode_ci NOT NULL,
  `verified_at` date NOT NULL,
  `promotion_label` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `promotion_source_url` varchar(1000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `promotion_from` date DEFAULT NULL,
  `promotion_until` date DEFAULT NULL,
  PRIMARY KEY (`product_id`),
  CONSTRAINT `fk_catalog_details_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
  CONSTRAINT `chk_catalog_health` CHECK ((`health_care` in (0,1))),
  CONSTRAINT `chk_catalog_mother_baby` CHECK ((`mother_baby` in (0,1))),
  CONSTRAINT `chk_catalog_promotion_dates` CHECK (((`promotion_until` is null) or (`promotion_from` is null) or (`promotion_until` >= `promotion_from`))),
  CONSTRAINT `chk_catalog_visibility` CHECK ((`catalog_visible` in (0,1)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `suppliers` (
  `supplier_id` bigint NOT NULL AUTO_INCREMENT,
  `supplier_name` varchar(200) NOT NULL,
  `contact_person` varchar(150) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `tax_business_info` varchar(255) DEFAULT NULL,
  `status` enum('HOAT_DONG','NGUNG_HOAT_DONG') NOT NULL DEFAULT 'HOAT_DONG',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`supplier_id`),
  KEY `idx_supplier_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `supplier_products` (
  `supplier_id` bigint NOT NULL,
  `product_id` bigint NOT NULL,
  `supplier_product_code` varchar(100) DEFAULT NULL,
  `last_cost_price` decimal(15,2) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`supplier_id`,`product_id`),
  KEY `fk_supplier_product_product` (`product_id`),
  CONSTRAINT `fk_supplier_product_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
  CONSTRAINT `fk_supplier_product_supplier` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`),
  CONSTRAINT `chk_supplier_product_cost` CHECK (((`last_cost_price` is null) or (`last_cost_price` >= 0)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- 3. Vị trí kho

CREATE TABLE `storage_zones` (
  `zone_id` bigint NOT NULL AUTO_INCREMENT,
  `zone_code` varchar(50) NOT NULL,
  `zone_name` varchar(150) NOT NULL,
  `status` enum('HOAT_DONG','NGUNG_HOAT_DONG') NOT NULL DEFAULT 'HOAT_DONG',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`zone_id`),
  UNIQUE KEY `uq_zone_code` (`zone_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `storage_racks` (
  `rack_id` bigint NOT NULL AUTO_INCREMENT,
  `zone_id` bigint NOT NULL,
  `rack_code` varchar(50) NOT NULL,
  `rack_name` varchar(150) NOT NULL,
  `status` enum('HOAT_DONG','NGUNG_HOAT_DONG') NOT NULL DEFAULT 'HOAT_DONG',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`rack_id`),
  UNIQUE KEY `uq_rack_code_per_zone` (`zone_id`,`rack_code`),
  KEY `idx_rack_zone` (`zone_id`),
  CONSTRAINT `fk_rack_zone` FOREIGN KEY (`zone_id`) REFERENCES `storage_zones` (`zone_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `storage_bins` (
  `bin_id` bigint NOT NULL AUTO_INCREMENT,
  `rack_id` bigint NOT NULL,
  `bin_code` varchar(50) NOT NULL,
  `status` enum('HOAT_DONG','NGUNG_HOAT_DONG') NOT NULL DEFAULT 'HOAT_DONG',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`bin_id`),
  UNIQUE KEY `uq_bin_code_per_rack` (`rack_id`,`bin_code`),
  KEY `idx_bin_rack` (`rack_id`),
  CONSTRAINT `fk_bin_rack` FOREIGN KEY (`rack_id`) REFERENCES `storage_racks` (`rack_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- 4. Đặt mua, nhập hàng và tồn kho theo lô

CREATE TABLE `purchase_orders` (
  `purchase_order_id` bigint NOT NULL AUTO_INCREMENT,
  `supplier_id` bigint NOT NULL,
  `created_by` bigint NOT NULL,
  `order_date` date NOT NULL,
  `expected_delivery_date` date DEFAULT NULL,
  `status` enum('BAN_NHAP','DA_DAT_HANG','DA_NHAN_MOT_PHAN','DA_NHAN_DU','DA_HUY') NOT NULL DEFAULT 'BAN_NHAP',
  `source_type` enum('THU_CONG','TON_KHO_THAP','GOI_Y_AI') NOT NULL DEFAULT 'THU_CONG',
  `total_amount` decimal(15,2) NOT NULL DEFAULT '0.00',
  `note` varchar(500) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`purchase_order_id`),
  KEY `fk_purchase_order_creator` (`created_by`),
  KEY `idx_purchase_order_supplier` (`supplier_id`),
  KEY `idx_purchase_order_status` (`status`),
  KEY `idx_purchase_order_date` (`order_date`),
  CONSTRAINT `fk_purchase_order_creator` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`),
  CONSTRAINT `fk_purchase_order_supplier` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`),
  CONSTRAINT `chk_purchase_order_total` CHECK ((`total_amount` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `purchase_order_items` (
  `purchase_order_item_id` bigint NOT NULL AUTO_INCREMENT,
  `purchase_order_id` bigint NOT NULL,
  `product_id` bigint NOT NULL,
  `ordered_quantity` int NOT NULL,
  `received_quantity` int NOT NULL DEFAULT '0',
  `unit_cost` decimal(15,2) DEFAULT NULL,
  `subtotal` decimal(15,2) DEFAULT NULL,
  PRIMARY KEY (`purchase_order_item_id`),
  UNIQUE KEY `uq_purchase_order_product` (`purchase_order_id`,`product_id`),
  KEY `fk_purchase_order_item_product` (`product_id`),
  CONSTRAINT `fk_purchase_order_item_order` FOREIGN KEY (`purchase_order_id`) REFERENCES `purchase_orders` (`purchase_order_id`),
  CONSTRAINT `fk_purchase_order_item_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
  CONSTRAINT `chk_po_ordered_quantity` CHECK ((`ordered_quantity` > 0)),
  CONSTRAINT `chk_po_received_quantity` CHECK (((`received_quantity` >= 0) and (`received_quantity` <= `ordered_quantity`))),
  CONSTRAINT `chk_po_subtotal` CHECK (((`subtotal` is null) or (`subtotal` >= 0))),
  CONSTRAINT `chk_po_unit_cost` CHECK (((`unit_cost` is null) or (`unit_cost` >= 0)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `goods_receipts` (
  `goods_receipt_id` bigint NOT NULL AUTO_INCREMENT,
  `supplier_id` bigint NOT NULL,
  `purchase_order_id` bigint DEFAULT NULL,
  `received_by` bigint NOT NULL,
  `receipt_date` date NOT NULL,
  `invoice_number` varchar(100) DEFAULT NULL,
  `note` varchar(500) DEFAULT NULL,
  `status` enum('BAN_NHAP','DA_XAC_NHAN','CHAP_NHAN_MOT_PHAN','DA_HUY') NOT NULL DEFAULT 'BAN_NHAP',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`goods_receipt_id`),
  KEY `fk_goods_receipt_user` (`received_by`),
  KEY `idx_goods_receipt_supplier` (`supplier_id`),
  KEY `idx_goods_receipt_po` (`purchase_order_id`),
  KEY `idx_goods_receipt_date` (`receipt_date`),
  CONSTRAINT `fk_goods_receipt_purchase_order` FOREIGN KEY (`purchase_order_id`) REFERENCES `purchase_orders` (`purchase_order_id`),
  CONSTRAINT `fk_goods_receipt_supplier` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`),
  CONSTRAINT `fk_goods_receipt_user` FOREIGN KEY (`received_by`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `inventory_batches` (
  `batch_id` bigint NOT NULL AUTO_INCREMENT,
  `product_id` bigint NOT NULL,
  `supplier_id` bigint DEFAULT NULL,
  `source_goods_receipt_id` bigint DEFAULT NULL,
  `batch_number` varchar(100) NOT NULL,
  `expiry_date` date NOT NULL,
  `on_hand_quantity` int NOT NULL DEFAULT '0',
  `reserved_quantity` int NOT NULL DEFAULT '0',
  `cost_price` decimal(15,2) DEFAULT NULL,
  `storage_location` varchar(150) DEFAULT NULL,
  `status` enum('CO_SAN','SAP_HET_HAN','HET_HAN','BI_KHOA','HET_HANG') NOT NULL DEFAULT 'CO_SAN',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`batch_id`),
  UNIQUE KEY `uq_product_batch` (`product_id`,`batch_number`),
  KEY `fk_batch_supplier` (`supplier_id`),
  KEY `fk_batch_goods_receipt` (`source_goods_receipt_id`),
  KEY `idx_batch_product` (`product_id`),
  KEY `idx_batch_expiry` (`expiry_date`),
  KEY `idx_batch_status` (`status`),
  CONSTRAINT `fk_batch_goods_receipt` FOREIGN KEY (`source_goods_receipt_id`) REFERENCES `goods_receipts` (`goods_receipt_id`),
  CONSTRAINT `fk_batch_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
  CONSTRAINT `fk_batch_supplier` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`),
  CONSTRAINT `chk_batch_cost` CHECK (((`cost_price` is null) or (`cost_price` >= 0))),
  CONSTRAINT `chk_batch_on_hand` CHECK ((`on_hand_quantity` >= 0)),
  CONSTRAINT `chk_batch_reserved` CHECK ((`reserved_quantity` >= 0)),
  CONSTRAINT `chk_batch_reserved_on_hand` CHECK ((`reserved_quantity` <= `on_hand_quantity`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `goods_receipt_items` (
  `goods_receipt_item_id` bigint NOT NULL AUTO_INCREMENT,
  `goods_receipt_id` bigint NOT NULL,
  `purchase_order_item_id` bigint DEFAULT NULL,
  `product_id` bigint NOT NULL,
  `batch_id` bigint DEFAULT NULL,
  `bin_id` bigint DEFAULT NULL,
  `batch_number` varchar(100) NOT NULL,
  `expiry_date` date NOT NULL,
  `quantity` int NOT NULL,
  `cost_price` decimal(15,2) NOT NULL,
  `inspection_result` enum('CHO_KIEM_TRA','CHAP_NHAN','TU_CHOI') NOT NULL DEFAULT 'CHO_KIEM_TRA',
  `rejection_reason` varchar(500) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`goods_receipt_item_id`),
  KEY `fk_receipt_item_receipt` (`goods_receipt_id`),
  KEY `fk_receipt_item_po_item` (`purchase_order_item_id`),
  KEY `fk_receipt_item_product` (`product_id`),
  KEY `fk_receipt_item_batch` (`batch_id`),
  KEY `idx_gri_bin` (`bin_id`),
  CONSTRAINT `fk_gri_bin` FOREIGN KEY (`bin_id`) REFERENCES `storage_bins` (`bin_id`),
  CONSTRAINT `fk_receipt_item_batch` FOREIGN KEY (`batch_id`) REFERENCES `inventory_batches` (`batch_id`),
  CONSTRAINT `fk_receipt_item_po_item` FOREIGN KEY (`purchase_order_item_id`) REFERENCES `purchase_order_items` (`purchase_order_item_id`),
  CONSTRAINT `fk_receipt_item_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
  CONSTRAINT `fk_receipt_item_receipt` FOREIGN KEY (`goods_receipt_id`) REFERENCES `goods_receipts` (`goods_receipt_id`),
  CONSTRAINT `chk_receipt_cost` CHECK ((`cost_price` >= 0)),
  CONSTRAINT `chk_receipt_quantity` CHECK ((`quantity` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `inventory_batch_locations` (
  `batch_location_id` bigint NOT NULL AUTO_INCREMENT,
  `batch_id` bigint NOT NULL,
  `bin_id` bigint NOT NULL,
  `on_hand_quantity` int NOT NULL DEFAULT '0',
  `reserved_quantity` int NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`batch_location_id`),
  UNIQUE KEY `uq_batch_bin` (`batch_id`,`bin_id`),
  KEY `idx_ibl_bin` (`bin_id`),
  KEY `idx_ibl_batch` (`batch_id`),
  CONSTRAINT `fk_ibl_batch` FOREIGN KEY (`batch_id`) REFERENCES `inventory_batches` (`batch_id`),
  CONSTRAINT `fk_ibl_bin` FOREIGN KEY (`bin_id`) REFERENCES `storage_bins` (`bin_id`),
  CONSTRAINT `chk_ibl_on_hand` CHECK ((`on_hand_quantity` >= 0)),
  CONSTRAINT `chk_ibl_reserved` CHECK ((`reserved_quantity` >= 0)),
  CONSTRAINT `chk_ibl_reserved_le_on_hand` CHECK ((`reserved_quantity` <= `on_hand_quantity`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `inventory_adjustments` (
  `adjustment_id` bigint NOT NULL AUTO_INCREMENT,
  `batch_id` bigint NOT NULL,
  `bin_id` bigint DEFAULT NULL,
  `performed_by` bigint NOT NULL,
  `quantity_change` int NOT NULL,
  `quantity_before` int NOT NULL,
  `quantity_after` int NOT NULL,
  `reason` enum('HU_HONG','THAT_LAC','HET_HAN','DIEU_CHINH_KIEM_DEM','DIEU_CHINH_DU_LIEU','KHAC') NOT NULL,
  `note` varchar(500) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`adjustment_id`),
  KEY `fk_adjustment_batch` (`batch_id`),
  KEY `fk_adjustment_user` (`performed_by`),
  KEY `idx_adj_bin` (`bin_id`),
  CONSTRAINT `fk_adj_bin` FOREIGN KEY (`bin_id`) REFERENCES `storage_bins` (`bin_id`),
  CONSTRAINT `fk_adjustment_batch` FOREIGN KEY (`batch_id`) REFERENCES `inventory_batches` (`batch_id`),
  CONSTRAINT `fk_adjustment_user` FOREIGN KEY (`performed_by`) REFERENCES `users` (`user_id`),
  CONSTRAINT `chk_adjustment_after` CHECK ((`quantity_after` >= 0)),
  CONSTRAINT `chk_adjustment_before` CHECK ((`quantity_before` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `inventory_movements` (
  `movement_id` bigint NOT NULL AUTO_INCREMENT,
  `batch_id` bigint NOT NULL,
  `from_bin_id` bigint DEFAULT NULL,
  `to_bin_id` bigint DEFAULT NULL,
  `performed_by` bigint DEFAULT NULL,
  `movement_type` enum('NHAP_KHO','BAN_TAI_QUAY','GIU_HANG_ONLINE','GIAI_PHONG_GIU_HANG','BAN_ONLINE','DIEU_CHINH','DIEU_CHINH_KIEM_KE','KHOA','MO_KHOA','CHUYEN_VI_TRI') NOT NULL,
  `on_hand_change` int NOT NULL DEFAULT '0',
  `reserved_change` int NOT NULL DEFAULT '0',
  `on_hand_before` int NOT NULL,
  `on_hand_after` int NOT NULL,
  `reserved_before` int NOT NULL,
  `reserved_after` int NOT NULL,
  `reference_type` varchar(50) DEFAULT NULL,
  `reference_id` bigint DEFAULT NULL,
  `reason` varchar(500) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`movement_id`),
  KEY `fk_inventory_movement_user` (`performed_by`),
  KEY `idx_inventory_movement_batch` (`batch_id`),
  KEY `idx_inventory_movement_type` (`movement_type`),
  KEY `idx_inventory_movement_reference` (`reference_type`,`reference_id`),
  KEY `idx_inventory_movement_created` (`created_at`),
  KEY `idx_mv_from_bin` (`from_bin_id`),
  KEY `idx_mv_to_bin` (`to_bin_id`),
  CONSTRAINT `fk_inventory_movement_batch` FOREIGN KEY (`batch_id`) REFERENCES `inventory_batches` (`batch_id`),
  CONSTRAINT `fk_inventory_movement_user` FOREIGN KEY (`performed_by`) REFERENCES `users` (`user_id`),
  CONSTRAINT `fk_mv_from_bin` FOREIGN KEY (`from_bin_id`) REFERENCES `storage_bins` (`bin_id`),
  CONSTRAINT `fk_mv_to_bin` FOREIGN KEY (`to_bin_id`) REFERENCES `storage_bins` (`bin_id`),
  CONSTRAINT `chk_movement_on_hand_after` CHECK ((`on_hand_after` >= 0)),
  CONSTRAINT `chk_movement_on_hand_before` CHECK ((`on_hand_before` >= 0)),
  CONSTRAINT `chk_movement_reserved_after` CHECK ((`reserved_after` >= 0)),
  CONSTRAINT `chk_movement_reserved_before` CHECK ((`reserved_before` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `inventory_alert_settings` (
  `setting_id` bigint NOT NULL AUTO_INCREMENT,
  `product_id` bigint DEFAULT NULL,
  `minimum_stock_level` int NOT NULL DEFAULT '10',
  `near_expiry_warning_days` int NOT NULL DEFAULT '90',
  `updated_by` bigint DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`setting_id`),
  UNIQUE KEY `uq_alert_setting_product` (`product_id`),
  KEY `fk_alert_setting_user` (`updated_by`),
  CONSTRAINT `fk_alert_setting_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
  CONSTRAINT `fk_alert_setting_user` FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`),
  CONSTRAINT `chk_minimum_stock_level` CHECK ((`minimum_stock_level` >= 0)),
  CONSTRAINT `chk_near_expiry_days` CHECK ((`near_expiry_warning_days` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- 5. Kiểm kê tồn kho

CREATE TABLE `stocktakes` (
  `stocktake_id` bigint NOT NULL AUTO_INCREMENT,
  `created_by` bigint NOT NULL,
  `scope_type` enum('TOAN_KHO','ZONE','RACK','BIN') NOT NULL DEFAULT 'TOAN_KHO',
  `scope_id` bigint DEFAULT NULL,
  `status` enum('BAN_NHAP','DANG_KIEM_KE','HOAN_TAT') NOT NULL DEFAULT 'BAN_NHAP',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `completed_at` datetime DEFAULT NULL,
  PRIMARY KEY (`stocktake_id`),
  KEY `fk_stocktake_creator` (`created_by`),
  CONSTRAINT `fk_stocktake_creator` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `stocktake_items` (
  `stocktake_item_id` bigint NOT NULL AUTO_INCREMENT,
  `stocktake_id` bigint NOT NULL,
  `batch_id` bigint NOT NULL,
  `bin_id` bigint NOT NULL,
  `system_quantity` int NOT NULL,
  `actual_quantity` int DEFAULT NULL,
  `difference_quantity` int DEFAULT NULL,
  PRIMARY KEY (`stocktake_item_id`),
  UNIQUE KEY `uq_stocktake_batch_bin` (`stocktake_id`,`batch_id`,`bin_id`),
  KEY `fk_stocktake_item_batch` (`batch_id`),
  KEY `idx_sti_bin` (`bin_id`),
  CONSTRAINT `fk_sti_bin` FOREIGN KEY (`bin_id`) REFERENCES `storage_bins` (`bin_id`),
  CONSTRAINT `fk_stocktake_item_batch` FOREIGN KEY (`batch_id`) REFERENCES `inventory_batches` (`batch_id`),
  CONSTRAINT `fk_stocktake_item_stocktake` FOREIGN KEY (`stocktake_id`) REFERENCES `stocktakes` (`stocktake_id`),
  CONSTRAINT `chk_stocktake_actual_quantity` CHECK (((`actual_quantity` is null) or (`actual_quantity` >= 0))),
  CONSTRAINT `chk_stocktake_system_quantity` CHECK ((`system_quantity` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- 6. Bán hàng tại quầy và đơn thuốc

CREATE TABLE `prescriptions` (
  `prescription_id` bigint NOT NULL AUTO_INCREMENT,
  `healthcare_facility` varchar(200) NOT NULL,
  `prescriber` varchar(200) NOT NULL,
  `validated_by` bigint DEFAULT NULL,
  `validated_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`prescription_id`),
  KEY `fk_prescription_validator` (`validated_by`),
  CONSTRAINT `fk_prescription_validator` FOREIGN KEY (`validated_by`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `sale_transactions` (
  `sale_transaction_id` bigint NOT NULL AUTO_INCREMENT,
  `staff_id` bigint NOT NULL,
  `prescription_id` bigint DEFAULT NULL,
  `payment_method` enum('TIEN_MAT','CHUYEN_KHOAN','THE') NOT NULL,
  `total_amount` decimal(15,2) NOT NULL,
  `status` enum('CHO_XU_LY','HOAN_TAT','THAT_BAI','DA_HUY') NOT NULL DEFAULT 'CHO_XU_LY',
  `sale_datetime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`sale_transaction_id`),
  KEY `fk_sale_prescription` (`prescription_id`),
  KEY `idx_sale_staff` (`staff_id`),
  KEY `idx_sale_status` (`status`),
  KEY `idx_sale_datetime` (`sale_datetime`),
  CONSTRAINT `fk_sale_prescription` FOREIGN KEY (`prescription_id`) REFERENCES `prescriptions` (`prescription_id`),
  CONSTRAINT `fk_sale_staff` FOREIGN KEY (`staff_id`) REFERENCES `staff_profiles` (`staff_id`),
  CONSTRAINT `chk_sale_total` CHECK ((`total_amount` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `sale_items` (
  `sale_item_id` bigint NOT NULL AUTO_INCREMENT,
  `sale_transaction_id` bigint NOT NULL,
  `product_id` bigint NOT NULL,
  `quantity` int NOT NULL,
  `unit_price` decimal(15,2) NOT NULL,
  `subtotal` decimal(15,2) NOT NULL,
  PRIMARY KEY (`sale_item_id`),
  KEY `fk_sale_item_sale` (`sale_transaction_id`),
  KEY `fk_sale_item_product` (`product_id`),
  CONSTRAINT `fk_sale_item_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
  CONSTRAINT `fk_sale_item_sale` FOREIGN KEY (`sale_transaction_id`) REFERENCES `sale_transactions` (`sale_transaction_id`),
  CONSTRAINT `chk_sale_item_price` CHECK ((`unit_price` >= 0)),
  CONSTRAINT `chk_sale_item_quantity` CHECK ((`quantity` > 0)),
  CONSTRAINT `chk_sale_item_subtotal` CHECK ((`subtotal` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `sale_item_batch_allocations` (
  `allocation_id` bigint NOT NULL AUTO_INCREMENT,
  `sale_item_id` bigint NOT NULL,
  `batch_id` bigint NOT NULL,
  `quantity` int NOT NULL,
  PRIMARY KEY (`allocation_id`),
  UNIQUE KEY `uq_sale_item_batch` (`sale_item_id`,`batch_id`),
  KEY `fk_sale_batch_allocation_batch` (`batch_id`),
  CONSTRAINT `fk_sale_batch_allocation_batch` FOREIGN KEY (`batch_id`) REFERENCES `inventory_batches` (`batch_id`),
  CONSTRAINT `fk_sale_batch_allocation_item` FOREIGN KEY (`sale_item_id`) REFERENCES `sale_items` (`sale_item_id`),
  CONSTRAINT `chk_sale_allocation_quantity` CHECK ((`quantity` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `receipts` (
  `receipt_id` bigint NOT NULL AUTO_INCREMENT,
  `sale_transaction_id` bigint NOT NULL,
  `issued_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`receipt_id`),
  UNIQUE KEY `uq_receipt_sale` (`sale_transaction_id`),
  CONSTRAINT `fk_receipt_sale` FOREIGN KEY (`sale_transaction_id`) REFERENCES `sale_transactions` (`sale_transaction_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- 7. Giỏ hàng, đặt hàng trực tuyến, thanh toán và giữ tồn

CREATE TABLE `carts` (
  `cart_id` bigint NOT NULL AUTO_INCREMENT,
  `customer_id` bigint NOT NULL,
  `status` enum('DANG_HOAT_DONG','DA_CHUYEN_THANH_DON','DA_XOA') NOT NULL DEFAULT 'DANG_HOAT_DONG',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`cart_id`),
  KEY `fk_cart_customer` (`customer_id`),
  CONSTRAINT `fk_cart_customer` FOREIGN KEY (`customer_id`) REFERENCES `customer_profiles` (`customer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `cart_items` (
  `cart_item_id` bigint NOT NULL AUTO_INCREMENT,
  `cart_id` bigint NOT NULL,
  `product_id` bigint NOT NULL,
  `quantity` int NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`cart_item_id`),
  UNIQUE KEY `uq_cart_product` (`cart_id`,`product_id`),
  KEY `fk_cart_item_product` (`product_id`),
  CONSTRAINT `fk_cart_item_cart` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`cart_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_cart_item_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
  CONSTRAINT `chk_cart_quantity` CHECK ((`quantity` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `online_orders` (
  `online_order_id` bigint NOT NULL AUTO_INCREMENT,
  `customer_id` bigint NOT NULL,
  `customer_name` varchar(150) NOT NULL,
  `customer_phone` varchar(30) NOT NULL,
  `province_city` varchar(100) NOT NULL,
  `district` varchar(100) NOT NULL,
  `ward` varchar(100) NOT NULL,
  `detailed_address` varchar(255) NOT NULL,
  `payment_method` enum('THANH_TOAN_KHI_NHAN_HANG','THANH_TOAN_TRUC_TUYEN') NOT NULL,
  `payment_status` enum('CHO_THANH_TOAN','DA_THANH_TOAN','THAT_BAI','KHONG_YEU_CAU') NOT NULL DEFAULT 'CHO_THANH_TOAN',
  `total_amount` decimal(15,2) NOT NULL,
  `order_status` enum('CHO_XU_LY','DA_XAC_NHAN','DANG_CHUAN_BI','SAN_SANG','DANG_GIAO','HOAN_TAT','DA_HUY','TU_CHOI') NOT NULL DEFAULT 'CHO_XU_LY',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`online_order_id`),
  KEY `idx_online_order_customer` (`customer_id`),
  KEY `idx_online_order_status` (`order_status`),
  KEY `idx_online_order_created` (`created_at`),
  CONSTRAINT `fk_online_order_customer` FOREIGN KEY (`customer_id`) REFERENCES `customer_profiles` (`customer_id`),
  CONSTRAINT `chk_online_order_total` CHECK ((`total_amount` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `online_order_items` (
  `online_order_item_id` bigint NOT NULL AUTO_INCREMENT,
  `online_order_id` bigint NOT NULL,
  `product_id` bigint NOT NULL,
  `quantity` int NOT NULL,
  `selling_unit` varchar(100) NOT NULL,
  `unit_price` decimal(15,2) NOT NULL,
  `subtotal` decimal(15,2) NOT NULL,
  PRIMARY KEY (`online_order_item_id`),
  KEY `fk_online_order_item_order` (`online_order_id`),
  KEY `fk_online_order_item_product` (`product_id`),
  CONSTRAINT `fk_online_order_item_order` FOREIGN KEY (`online_order_id`) REFERENCES `online_orders` (`online_order_id`),
  CONSTRAINT `fk_online_order_item_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
  CONSTRAINT `chk_online_order_item_price` CHECK ((`unit_price` >= 0)),
  CONSTRAINT `chk_online_order_item_quantity` CHECK ((`quantity` > 0)),
  CONSTRAINT `chk_online_order_item_subtotal` CHECK ((`subtotal` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `online_payments` (
  `payment_id` bigint NOT NULL AUTO_INCREMENT,
  `online_order_id` bigint NOT NULL,
  `provider` varchar(100) DEFAULT NULL,
  `transaction_reference` varchar(150) DEFAULT NULL,
  `amount` decimal(15,2) NOT NULL,
  `payment_status` enum('CHO_XU_LY','THANH_CONG','THAT_BAI') NOT NULL DEFAULT 'CHO_XU_LY',
  `paid_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`payment_id`),
  KEY `idx_online_payment_order` (`online_order_id`),
  CONSTRAINT `fk_online_payment_order` FOREIGN KEY (`online_order_id`) REFERENCES `online_orders` (`online_order_id`),
  CONSTRAINT `chk_online_payment_amount` CHECK ((`amount` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `inventory_reservations` (
  `reservation_id` bigint NOT NULL AUTO_INCREMENT,
  `online_order_id` bigint NOT NULL,
  `online_order_item_id` bigint NOT NULL,
  `batch_id` bigint NOT NULL,
  `bin_id` bigint DEFAULT NULL,
  `reserved_quantity` int NOT NULL,
  `status` enum('DANG_GIU','DA_GIAI_PHONG','DA_HOAN_TAT') NOT NULL DEFAULT 'DANG_GIU',
  `reserved_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `released_at` datetime DEFAULT NULL,
  PRIMARY KEY (`reservation_id`),
  KEY `fk_reservation_order_item` (`online_order_item_id`),
  KEY `idx_reservation_order` (`online_order_id`),
  KEY `idx_reservation_batch` (`batch_id`),
  KEY `idx_reservation_status` (`status`),
  KEY `idx_res_bin` (`bin_id`),
  CONSTRAINT `fk_res_bin` FOREIGN KEY (`bin_id`) REFERENCES `storage_bins` (`bin_id`),
  CONSTRAINT `fk_reservation_batch` FOREIGN KEY (`batch_id`) REFERENCES `inventory_batches` (`batch_id`),
  CONSTRAINT `fk_reservation_order` FOREIGN KEY (`online_order_id`) REFERENCES `online_orders` (`online_order_id`),
  CONSTRAINT `fk_reservation_order_item` FOREIGN KEY (`online_order_item_id`) REFERENCES `online_order_items` (`online_order_item_id`),
  CONSTRAINT `chk_reservation_quantity` CHECK ((`reserved_quantity` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- 8. Dữ liệu khởi tạo
-- ID vai trò được giữ theo quy ước của UserDAO.
-- Danh mục và sản phẩm lấy từ bản SQL của dự án ngày 02/11/2026.
START TRANSACTION;

INSERT INTO `roles` (`role_id`, `role_name`, `description`)
VALUES
  (1,'CHU_QUAN_QUAN_TRI','Chủ nhà thuốc hoặc quản trị viên'),
  (2,'NHAN_VIEN','Nhân viên phụ trách bán hàng tại quầy và nghiệp vụ vận hành'),
  (3,'NHAN_VIEN_GIAO_HANG','Nhân viên giao hàng'),
  (4,'KHACH_HANG','Khách hàng mua thuốc trực tuyến');

INSERT INTO `categories` (`category_id`, `category_name`, `description`, `status`, `created_at`, `updated_at`)
VALUES
  (1,'Giảm đau và hạ sốt','Thuốc dùng để giảm đau và hạ sốt','HOAT_DONG','2026-10-02 02:04:52','2026-10-02 02:04:52'),
  (2,'Cảm lạnh và cúm','Thuốc dùng cho cảm lạnh, cúm, ho và các triệu chứng liên quan','HOAT_DONG','2026-10-02 02:04:52','2026-10-02 02:04:52'),
  (3,'Tiêu hóa','Thuốc dùng cho hệ tiêu hóa và các bệnh lý dạ dày','HOAT_DONG','2026-10-02 02:04:52','2026-10-02 02:04:52'),
  (4,'Vitamin và thực phẩm bổ sung','Các sản phẩm bổ sung vitamin và khoáng chất','HOAT_DONG','2026-10-02 02:04:52','2026-10-02 02:04:52'),
  (5,'Kháng sinh','Thuốc kháng sinh kê đơn','HOAT_DONG','2026-10-02 02:04:52','2026-10-02 02:04:52'),
  (6,'Dị ứng','Thuốc dùng để giảm các triệu chứng dị ứng','HOAT_DONG','2026-10-02 02:04:52','2026-10-02 02:04:52'),
  (7,'Da liễu','Sản phẩm dùng cho các vấn đề về da','HOAT_DONG','2026-10-02 02:04:52','2026-10-02 02:04:52'),
  (8,'Danh mục ngừng hoạt động','Danh mục dùng để kiểm thử trạng thái ngừng hoạt động','NGUNG_HOAT_DONG','2026-10-02 02:04:52','2026-10-02 02:04:52');

INSERT INTO `products` (`product_id`, `category_id`, `product_name`, `sku`, `barcode`, `active_ingredient`, `strength`, `dosage_form`, `manufacturer`, `registration_number`, `short_description`, `indication`, `usage_instruction`, `warnings`, `contraindications`, `product_type`, `selling_unit`, `selling_price`, `online_sale_allowed`, `status`, `created_at`, `updated_at`)
VALUES
  (1,1,'Paracetamol 500mg','PARA500','893000000001','Paracetamol','500mg','Viên nén','PharmaTest Vietnam','REG-PARA-001','Thuốc giảm đau, hạ sốt thông dụng chứa paracetamol 500mg.','Dùng để giảm tạm thời các cơn đau nhẹ đến vừa như đau đầu, đau răng, đau cơ và hạ sốt.','Dùng theo hướng dẫn trên nhãn hoặc theo chỉ dẫn của dược sĩ/bác sĩ. Uống với nước và không vượt quá liều khuyến cáo hằng ngày.','Tránh dùng đồng thời với các sản phẩm khác có chứa paracetamol. Thận trọng ở người có vấn đề về gan hoặc thường xuyên sử dụng rượu bia.','Không dùng cho người mẫn cảm với paracetamol hoặc bất kỳ thành phần nào của sản phẩm.','KHONG_KE_DON','Hộp',25000.00,1,'HOAT_DONG','2026-10-02 02:04:52','2026-10-02 05:31:46'),
  (2,1,'Ibuprofen 200mg','IBU200','893000000002','Ibuprofen','200mg','Viên nén','Health Pharma','REG-IBU-002','Thuốc chống viêm không steroid dùng để giảm đau và hạ sốt.','Dùng để giảm tạm thời đau nhẹ đến vừa, viêm và sốt.','Dùng theo hướng dẫn trên nhãn hoặc của nhân viên y tế. Thường dùng cùng thức ăn hoặc sau bữa ăn để giảm khó chịu ở dạ dày.','Có thể gây kích ứng dạ dày. Thận trọng ở người có tiền sử loét dạ dày, bệnh thận, bệnh tim mạch hoặc hen.','Không dùng cho người mẫn cảm với ibuprofen hoặc các NSAID khác, hoặc một số trường hợp đang xuất huyết tiêu hóa.','KHONG_KE_DON','Hộp',35000.00,1,'HOAT_DONG','2026-10-02 02:04:52','2026-10-02 05:31:46'),
  (3,2,'Thuốc cảm cúm tổng hợp','COLD001','893000000003','Paracetamol + Chlorpheniramine','500mg + 2mg','Viên nén','MediCare','REG-COLD-003','Thuốc phối hợp giúp giảm tạm thời các triệu chứng cảm lạnh và cúm.','Dùng để giảm các triệu chứng như sốt, đau đầu, sổ mũi và các triệu chứng cảm lạnh thông thường khác.','Dùng theo hướng dẫn trên bao bì. Uống với nước và tuân thủ liều cũng như khoảng cách giữa các lần dùng.','Có thể gây buồn ngủ tùy thành phần. Tránh dùng cùng thuốc khác chứa paracetamol nếu chưa có tư vấn chuyên môn.','Không dùng cho người mẫn cảm với bất kỳ thành phần nào của sản phẩm.','KHONG_KE_DON','Hộp',45000.00,0,'NGUNG_HOAT_DONG','2026-10-02 02:04:52','2026-10-26 10:02:07'),
  (4,3,'Omeprazole 20mg','OME20','893000000004','Omeprazole','20mg','Viên nang','Gastro Pharma','REG-OME-004','Thuốc làm giảm acid dạ dày, thường dùng cho các bệnh lý tiêu hóa liên quan đến tăng tiết acid.','Dùng trong các tình trạng liên quan đến tăng acid dạ dày như trào ngược acid và một số triệu chứng dạ dày.','Dùng theo chỉ định hoặc hướng dẫn trên nhãn. Thường được dùng trước bữa ăn.','Nếu cần dùng kéo dài hoặc lặp lại, nên trao đổi với nhân viên y tế. Các triệu chứng bụng kéo dài cần được thăm khám.','Không dùng cho người mẫn cảm với omeprazole hoặc các thuốc liên quan.','KHONG_KE_DON','Hộp',55000.00,1,'HOAT_DONG','2026-10-02 02:04:52','2026-10-02 05:31:46'),
  (5,4,'Vitamin C 500mg','VITC500','893000000005','Ascorbic Acid','500mg','Viên nén','VitaHealth','REG-VITC-005','Sản phẩm bổ sung vitamin C chứa acid ascorbic 500mg.','Dùng để bổ sung vitamin C khi khẩu phần ăn không đáp ứng đủ hoặc khi cần bổ sung thêm.','Dùng theo hướng dẫn trên nhãn sản phẩm. Có thể dùng cùng hoặc sau bữa ăn.','Dùng quá mức có thể gây khó chịu đường tiêu hóa. Người có nguy cơ sỏi thận hoặc một số bệnh lý nên tham khảo ý kiến nhân viên y tế.','Không dùng cho người mẫn cảm với bất kỳ thành phần nào của sản phẩm.','KHONG_KE_DON','Chai',70000.00,1,'HOAT_DONG','2026-10-02 02:04:52','2026-10-02 05:31:46'),
  (6,4,'Calcium D3','CALD3','893000000006','Calcium Carbonate + Vitamin D3','500mg + 400IU','Viên nén','VitaHealth','REG-CAL-006','Sản phẩm bổ sung canxi và vitamin D3, hỗ trợ sức khỏe xương và khoáng chất.','Dùng để bổ sung canxi và vitamin D khi khẩu phần ăn không đủ hoặc khi được khuyến nghị bổ sung.','Dùng theo hướng dẫn trên nhãn hoặc khuyến nghị của nhân viên y tế, ưu tiên dùng cùng bữa ăn khi phù hợp.','Không vượt quá liều khuyến cáo. Người mắc bệnh thận, sỏi thận hoặc tăng canxi máu nên tham khảo ý kiến chuyên môn trước khi dùng.','Không dùng cho người tăng canxi máu hoặc mẫn cảm với bất kỳ thành phần nào của sản phẩm.','KHONG_KE_DON','Chai',125000.00,1,'HOAT_DONG','2026-10-02 02:04:52','2026-10-02 05:31:46'),
  (7,5,'Amoxicillin 500mg','AMOX500','893000000007','Amoxicillin','500mg','Viên nang','Antibiotic Pharma','REG-AMOX-007','Thuốc kháng sinh kê đơn chứa amoxicillin 500mg.','Dùng điều trị các nhiễm khuẩn nhạy cảm khi được nhân viên y tế có chuyên môn kê đơn.','Thuốc kê đơn. Chỉ sử dụng theo đơn của bác sĩ và hoàn thành liệu trình được kê, trừ khi có chỉ định khác từ nhân viên y tế.','Không tự ý sử dụng kháng sinh. Dùng sai có thể góp phần gây kháng kháng sinh. Cần đi khám nếu xuất hiện phản ứng dị ứng.','Không dùng cho người mẫn cảm với amoxicillin, penicillin hoặc các kháng sinh beta-lactam liên quan.','KE_DON','Hộp',95000.00,0,'HOAT_DONG','2026-10-02 02:04:52','2026-10-02 05:31:46'),
  (8,5,'Cefuroxime 500mg','CEFU500','893000000008','Cefuroxime','500mg','Viên nén','Antibiotic Pharma','REG-CEFU-008','Thuốc kháng sinh cephalosporin kê đơn chứa cefuroxime 500mg.','Dùng điều trị các nhiễm khuẩn nhạy cảm khi được nhân viên y tế kê đơn.','Thuốc kê đơn. Chỉ sử dụng theo đơn và tuân thủ thời gian điều trị đã được kê.','Chỉ sử dụng dưới sự giám sát chuyên môn. Hãy thông báo cho người kê đơn nếu từng có phản ứng nặng với penicillin hoặc kháng sinh cephalosporin.','Không dùng cho người mẫn cảm với cefuroxime hoặc kháng sinh cephalosporin.','KE_DON','Hộp',180000.00,0,'HOAT_DONG','2026-10-02 02:04:52','2026-10-02 05:31:46'),
  (9,6,'Cetirizine 10mg','CET10','893000000009','Cetirizine','10mg','Viên nén','AllergyCare','REG-CET-009','Thuốc kháng histamin chứa cetirizine 10mg dùng cho các triệu chứng dị ứng thông thường.','Dùng để giảm các triệu chứng dị ứng như hắt hơi, sổ mũi, ngứa/chảy nước mắt và một số biểu hiện dị ứng trên da.','Dùng theo hướng dẫn trên bao bì hoặc tư vấn của nhân viên y tế. Uống với nước và tuân thủ liều khuyến cáo hằng ngày.','Có thể gây buồn ngủ ở một số người. Thận trọng khi lái xe hoặc vận hành máy móc cho đến khi biết thuốc ảnh hưởng đến bạn như thế nào.','Không dùng cho người mẫn cảm với cetirizine hoặc bất kỳ thành phần nào của sản phẩm.','KHONG_KE_DON','Hộp',40000.00,1,'HOAT_DONG','2026-10-02 02:04:52','2026-10-02 05:31:46'),
  (10,7,'Hydrocortisone Cream 1%','HYDRO1','893000000010','Hydrocortisone','1%','Kem bôi','DermCare','REG-HYD-010','Kem hydrocortisone bôi ngoài da dùng để giảm tạm thời các triệu chứng viêm da nhẹ.','Dùng ngoài da cho một số tình trạng viêm nhẹ hoặc ngứa da khi phù hợp.','Bôi một lớp mỏng lên vùng da bị ảnh hưởng theo hướng dẫn trên nhãn hoặc của nhân viên y tế. Chỉ dùng ngoài da.','Tránh tiếp xúc với mắt và tránh sử dụng kéo dài hoặc trên diện rộng nếu chưa có tư vấn chuyên môn. Không bôi lên vùng da nhiễm trùng hoặc tổn thương nặng nếu chưa được chỉ định.','Không dùng cho người mẫn cảm với hydrocortisone hoặc bất kỳ thành phần nào của kem.','KHONG_KE_DON','Tuýp',65000.00,1,'HOAT_DONG','2026-10-02 02:04:52','2026-10-02 05:31:46'),
  (11,1,'Thuốc giảm đau hạn chế','REST001','893000000011','Test Restricted Ingredient','10mg','Viên nén','Controlled Pharma','REG-REST-011','Thuốc hạn chế dùng để minh họa cách hệ thống PharmaFlow xử lý sản phẩm được kiểm soát.','Đây là sản phẩm minh họa dùng để kiểm thử việc xử lý thuốc hạn chế trong hệ thống.','Chỉ sử dụng theo các yêu cầu chuyên môn và quy định áp dụng.','Sản phẩm hạn chế. Không được bán qua luồng mua hàng trực tuyến thông thường.','Tham khảo thông tin sản phẩm được phê duyệt và yêu cầu chuyên môn trước khi sử dụng.','HAN_CHE','Hộp',150000.00,0,'NGUNG_HOAT_DONG','2026-10-02 02:04:52','2026-10-11 23:05:59'),
  (12,2,'Thuốc cảm đã ngừng kinh doanh','DISC001','893000000012','Test Ingredient','100mg','Viên nén','Old Pharma','REG-DISC-012','Thuốc cảm minh họa đã ngừng kinh doanh, được giữ lại để kiểm thử lịch sử và sản phẩm ngừng hoạt động.','Dữ liệu kiểm thử đại diện cho một thuốc cảm trước đây từng được kinh doanh.','Sản phẩm này đã ngừng hoạt động và không được cung cấp.','Sản phẩm đã ngừng kinh doanh/ngừng hoạt động. Không được hiển thị là có thể mua.','Không áp dụng cho bán hàng thông thường vì sản phẩm đang ngừng hoạt động.','KHONG_KE_DON','Hộp',30000.00,0,'NGUNG_HOAT_DONG','2026-10-02 02:04:52','2026-10-26 10:02:07'),
  (13,6,'kiểm thử','TEST01','893000000013','Test Ingredient','100mg','Viên nén','Old Pharma','REG-DISC-012','Sản phẩm kiểm thử dùng để phát triển và xác nhận các chức năng quản lý sản phẩm của PharmaFlow.','Chỉ là dữ liệu kiểm thử phát triển.','Không dùng cho mục đích sử dụng thuốc thực tế.','Chỉ là bản ghi kiểm thử.','Không dùng cho mục đích sử dụng thuốc thực tế.','KHONG_KE_DON','Hộp',120000.00,0,'NGUNG_HOAT_DONG','2026-10-02 04:32:32','2026-10-26 10:02:07'),
  (14,2,'Bepamin 500mg/2mg','BEPAMIN500',NULL,'Paracetamol + Clorpheniramin maleat','500mg + 2mg','Viên nén','Công ty Liên doanh Meyer-BPC','VD-34412-20','Bepamin của Meyer-BPC, hộp 25 vỉ x 20 viên nén. Mỗi viên chứa paracetamol 500mg và clorpheniramin maleat 2mg.','Giảm sốt và các triệu chứng cảm cúm.','Dùng theo tờ hướng dẫn sử dụng của nhà sản xuất và tư vấn của nhân viên y tế.',NULL,NULL,'KHONG_KE_DON','Hộp',45000.00,1,'HOAT_DONG','2026-10-26 10:02:07','2026-10-26 10:02:07'),
  (15,2,'Cozz DHG','COZZDHG',NULL,'Eucalyptol + Menthol + Tinh dầu tần + Tinh dầu gừng','100mg + 0,5mg + 0,18mg + 0,5mg','Viên nang mềm','Công ty Cổ phần Dược Hậu Giang',NULL,'Cozz của DHG Pharma, hộp 10 vỉ x 10 viên nang mềm, chứa eucalyptol, menthol, tinh dầu tần và tinh dầu gừng.','Giảm ho, sổ mũi và cảm do lạnh; làm dịu họng.','Dùng theo tờ hướng dẫn sử dụng của nhà sản xuất và tư vấn của nhân viên y tế.','Cần đọc kỹ phần chống chỉ định và thận trọng trong tờ hướng dẫn sử dụng.','Không dùng cho trẻ dưới 30 tháng tuổi, phụ nữ có thai hoặc đang cho con bú; xem đầy đủ chống chỉ định trên nhãn.','KHONG_KE_DON','Hộp',30000.00,1,'HOAT_DONG','2026-10-26 10:02:07','2026-10-26 10:02:07'),
  (16,6,'Corityne 10mg','CORITYNE10',NULL,'Loratadin','10mg','Viên nén','Công ty Liên doanh Meyer-BPC','VD-29428-18','Corityne của Meyer-BPC chứa loratadin 10mg, hộp 3 vỉ x 10 viên nén.','Giảm triệu chứng viêm mũi dị ứng và mề đay.','Dùng theo tờ hướng dẫn sử dụng của nhà sản xuất và tư vấn của nhân viên y tế.',NULL,NULL,'KHONG_KE_DON','Hộp',120000.00,1,'HOAT_DONG','2026-10-26 10:02:07','2026-10-26 10:02:07'),
  (17,1,'Hapacol 150','HAPACOL150',NULL,'Paracetamol','150mg/gói','Thuốc bột pha uống','Công ty Cổ phần Dược Hậu Giang','893100040923','Hapacol 150. Hộp 24 Gói x 0.9g. Thành phần: Paracetamol.','Giảm đau và hạ sốt; dạng bột dành cho trẻ em theo hướng dẫn của thuốc.','Đọc tờ hướng dẫn kèm bao bì; dùng đúng dạng thuốc và hỏi dược sĩ về cách dùng phù hợp. Không tự thay đổi liều điều trị.','Không phối hợp nhiều thuốc cùng chứa paracetamol; quá liều có thể gây tổn thương gan. Hỏi dược sĩ để chọn đúng hàm lượng và liều dùng.','Không dùng khi dị ứng với hoạt chất hoặc thành phần tá dược. Các chống chỉ định khác: xem tờ hướng dẫn sử dụng của đúng sản phẩm.','KHONG_KE_DON','Hộp',38600.00,1,'HOAT_DONG','2026-10-28 09:23:24','2026-10-28 09:23:24'),
  (18,1,'Hapacol 250','HAPACOL250',NULL,'Paracetamol','250mg/gói','Thuốc bột pha uống','Công ty Cổ phần Dược Hậu Giang','893100041023','Hapacol 250. Hộp 24 Gói x 1g. Thành phần: Paracetamol.','Giảm đau và hạ sốt; chọn hàm lượng cho trẻ theo cân nặng và hướng dẫn của thuốc.','Đọc tờ hướng dẫn kèm bao bì; dùng đúng dạng thuốc và hỏi dược sĩ về cách dùng phù hợp. Không tự thay đổi liều điều trị.','Không phối hợp nhiều thuốc cùng chứa paracetamol; quá liều có thể gây tổn thương gan. Hỏi dược sĩ để chọn đúng hàm lượng và liều dùng.','Không dùng khi dị ứng với hoạt chất hoặc thành phần tá dược. Các chống chỉ định khác: xem tờ hướng dẫn sử dụng của đúng sản phẩm.','KHONG_KE_DON','Hộp',47000.00,1,'HOAT_DONG','2026-10-28 09:23:24','2026-10-28 09:23:24'),
  (19,2,'Hapacol 150 Flu','HAPACOL150FLU',NULL,'Paracetamol + Clorpheniramin maleat','150mg + 1mg/gói','Thuốc bột sủi bọt','Công ty Cổ phần Dược Hậu Giang','893100626724','Hapacol 150 Flu. Hộp 24 gói. Thành phần: Paracetamol + Clorpheniramin maleat.','Giảm sốt, đau nhức, sổ mũi trong các triệu chứng cảm.','Đọc tờ hướng dẫn kèm bao bì; dùng đúng dạng thuốc và hỏi dược sĩ về cách dùng phù hợp. Không tự thay đổi liều điều trị.','Không phối hợp nhiều thuốc cùng chứa paracetamol; quá liều có thể gây tổn thương gan. Hỏi dược sĩ để chọn đúng hàm lượng và liều dùng.','Không dùng khi dị ứng với hoạt chất hoặc thành phần tá dược. Các chống chỉ định khác: xem tờ hướng dẫn sử dụng của đúng sản phẩm.','KHONG_KE_DON','Gói',1696.00,1,'HOAT_DONG','2026-10-28 09:23:24','2026-10-28 09:23:24'),
  (20,2,'Hapacol 250 Flu','HAPACOL250FLU',NULL,'Paracetamol + Clorpheniramin maleat','250mg + 1mg/gói','Cốm sủi bọt','Công ty Cổ phần Dược Hậu Giang','893100263000','Hapacol 250 Flu. Hộp 24 Gói. Thành phần: Paracetamol + Clorpheniramin maleat.','Giảm các biểu hiện cảm sốt, sổ mũi và đau nhức.','Đọc tờ hướng dẫn kèm bao bì; dùng đúng dạng thuốc và hỏi dược sĩ về cách dùng phù hợp. Không tự thay đổi liều điều trị.','Không phối hợp nhiều thuốc cùng chứa paracetamol; quá liều có thể gây tổn thương gan. Hỏi dược sĩ để chọn đúng hàm lượng và liều dùng.','Không dùng khi dị ứng với hoạt chất hoặc thành phần tá dược. Các chống chỉ định khác: xem tờ hướng dẫn sử dụng của đúng sản phẩm.','KHONG_KE_DON','Gói',2146.00,1,'HOAT_DONG','2026-10-28 09:23:24','2026-10-28 09:23:24'),
  (21,2,'Hapacol 325 Flu','HAPACOL325FLU',NULL,'Paracetamol + Clorpheniramin maleat','325mg + 2mg/gói','Cốm sủi bọt','CÔNG TY CỔ PHẦN DƯỢC HẬU GIANG','893100140324','Hapacol 325 Flu. Hộp 24 Gói x 1.5g. Thành phần: Paracetamol + Clorpheniramin maleat.','Điều trị triệu chứng sốt, đau đầu và sổ mũi do cảm.','Đọc tờ hướng dẫn kèm bao bì; dùng đúng dạng thuốc và hỏi dược sĩ về cách dùng phù hợp. Không tự thay đổi liều điều trị.','Không phối hợp nhiều thuốc cùng chứa paracetamol; quá liều có thể gây tổn thương gan. Hỏi dược sĩ để chọn đúng hàm lượng và liều dùng.','Không dùng khi dị ứng với hoạt chất hoặc thành phần tá dược. Các chống chỉ định khác: xem tờ hướng dẫn sử dụng của đúng sản phẩm.','KHONG_KE_DON','Hộp',52800.00,1,'HOAT_DONG','2026-10-28 09:23:24','2026-10-28 09:23:24'),
  (22,1,'Hapacol 650 Extra','HAPACOL650EXTRA',NULL,'Paracetamol + Cafein','650mg + 65mg/viên','Viên nén','CÔNG TY CỔ PHẦN DƯỢC HẬU GIANG','893100263100','Hapacol 650 Extra. Hộp 10 vỉ x 10 viên. Thành phần: Paracetamol + Cafein.','Giảm các cơn đau như đau đầu, đau răng và đau cơ.','Đọc tờ hướng dẫn kèm bao bì; dùng đúng dạng thuốc và hỏi dược sĩ về cách dùng phù hợp. Không tự thay đổi liều điều trị.','Không phối hợp nhiều thuốc cùng chứa paracetamol; quá liều có thể gây tổn thương gan. Hỏi dược sĩ để chọn đúng hàm lượng và liều dùng.','Không dùng khi dị ứng với hoạt chất hoặc thành phần tá dược. Các chống chỉ định khác: xem tờ hướng dẫn sử dụng của đúng sản phẩm.','KHONG_KE_DON','Viên',714.00,1,'HOAT_DONG','2026-10-28 09:23:24','2026-10-28 09:23:24'),
  (23,3,'Hamett 3g','HAMETT3',NULL,'Diosmectit','3g/gói','Bột pha hỗn dịch uống','Công ty Cổ phần Dược Hậu Giang','VD-20555-14','Hamett 3g. Hộp 24 gói. Thành phần: Diosmectit.','Điều trị triệu chứng tiêu chảy; phối hợp bù nước và điện giải theo hướng dẫn.','Đọc tờ hướng dẫn kèm bao bì; dùng đúng dạng thuốc và hỏi dược sĩ về cách dùng phù hợp. Không tự thay đổi liều điều trị.','Tiêu chảy cần bù nước và điện giải. Trường hợp nặng, kéo dài hoặc có dấu hiệu mất nước cần được khám và hướng dẫn điều trị.','Không dùng khi dị ứng với hoạt chất hoặc thành phần tá dược. Các chống chỉ định khác: xem tờ hướng dẫn sử dụng của đúng sản phẩm.','KHONG_KE_DON','Gói',2300.00,1,'HOAT_DONG','2026-10-28 09:23:24','2026-10-28 09:23:24'),
  (24,4,'Berocca 10 viên','BEROCCA10',NULL,'Vitamin nhóm B + Vitamin C + Calci + Magnesi + Kẽm','Vitamin C 500mg; Calci 100mg; Magnesi 100mg; Kẽm 10mg','Viên nén sủi bọt','BAYER','899100177223','Berocca 10 viên. Tuýp 10 Viên. Thành phần: Vitamin nhóm B + Vitamin C + Calci + Magnesi + Kẽm.','Bổ sung vitamin và khoáng chất khi thiếu hụt hoặc có nhu cầu tăng.','Đọc tờ hướng dẫn kèm bao bì; dùng đúng dạng thuốc và hỏi dược sĩ về cách dùng phù hợp. Không tự thay đổi liều điều trị.','Đọc đầy đủ thận trọng và tương tác trong tờ hướng dẫn. Hỏi nhân viên y tế trước khi dùng cho trẻ em, người mang thai hoặc đang cho con bú.','Không dùng khi dị ứng với hoạt chất hoặc thành phần tá dược. Các chống chỉ định khác: xem tờ hướng dẫn sử dụng của đúng sản phẩm.','KHONG_KE_DON','Tuýp',75000.00,1,'HOAT_DONG','2026-10-28 09:23:24','2026-10-28 09:23:24'),
  (25,4,'Farzincol 10mg','FARZINCOL10',NULL,'Kẽm gluconat (tương đương kẽm nguyên tố)','70mg (tương đương kẽm 10mg)/viên','Viên nén','CÔNG TY CỔ PHẦN DƯỢC PHẨM DƯỢC LIỆU PHARMEDIC','893110881724','Farzincol 10mg. Hộp 10 vỉ x 10 viên. Thành phần: Kẽm gluconat (tương đương kẽm nguyên tố).','Điều trị và phòng tình trạng thiếu kẽm theo chỉ định chuyên môn.','Thuốc kê đơn: sử dụng theo đơn của bác sĩ và tờ hướng dẫn kèm bao bì; không tự điều trị.','Đọc đầy đủ thận trọng và tương tác trong tờ hướng dẫn. Hỏi nhân viên y tế trước khi dùng cho trẻ em, người mang thai hoặc đang cho con bú.','Không dùng khi dị ứng với hoạt chất hoặc thành phần tá dược. Các chống chỉ định khác: xem tờ hướng dẫn sử dụng của đúng sản phẩm.','KE_DON','Hộp',65000.00,0,'HOAT_DONG','2026-10-28 09:23:24','2026-10-28 09:23:24'),
  (26,1,'Efferalgan 500mg','EFFERALGAN500',NULL,'Paracetamol','500mg/viên','Viên nén sủi bọt','UPSA SAS','300100011324','Efferalgan 500mg. Hộp 4 Vỉ x 4 Viên. Thành phần: Paracetamol.','Điều trị các triệu chứng đau và sốt.','Đọc tờ hướng dẫn kèm bao bì; dùng đúng dạng thuốc và hỏi dược sĩ về cách dùng phù hợp. Không tự thay đổi liều điều trị.','Không phối hợp nhiều thuốc cùng chứa paracetamol; quá liều có thể gây tổn thương gan. Hỏi dược sĩ để chọn đúng hàm lượng và liều dùng.','Không dùng khi dị ứng với hoạt chất hoặc thành phần tá dược. Các chống chỉ định khác: xem tờ hướng dẫn sử dụng của đúng sản phẩm.','KHONG_KE_DON','Hộp',51990.00,1,'HOAT_DONG','2026-10-28 09:23:24','2026-10-28 09:23:24'),
  (27,6,'Clorpheniramin 4mg DHG','CLORPHENIRAMIN4DHG',NULL,'Clorpheniramin maleat','4mg/viên','Viên nén','Công ty Cổ phần Dược Hậu Giang','VD-21132-14','Clorpheniramin 4mg DHG. Hộp 10 Vỉ x 20 Viên. Thành phần: Clorpheniramin maleat.','Giảm biểu hiện viêm mũi dị ứng, chảy nước mũi và một số triệu chứng dị ứng.','Đọc tờ hướng dẫn kèm bao bì; dùng đúng dạng thuốc và hỏi dược sĩ về cách dùng phù hợp. Không tự thay đổi liều điều trị.','Đọc đầy đủ thận trọng và tương tác trong tờ hướng dẫn. Hỏi nhân viên y tế trước khi dùng cho trẻ em, người mang thai hoặc đang cho con bú.','Không dùng khi dị ứng với hoạt chất hoặc thành phần tá dược. Các chống chỉ định khác: xem tờ hướng dẫn sử dụng của đúng sản phẩm.','KHONG_KE_DON','Viên',104.00,1,'HOAT_DONG','2026-10-28 09:23:24','2026-10-28 09:23:24'),
  (28,3,'Smecta 3g','SMECTA3',NULL,'Diosmectit','3g/gói','Bột pha hỗn dịch uống','BEAUFOUR IPSEN INDUSTRIE','VN-19485-15','Smecta 3g. Hộp 30 Gói x 3g. Thành phần: Diosmectit.','Điều trị triệu chứng tiêu chảy và bảo vệ niêm mạc đường tiêu hóa theo hướng dẫn.','Đọc tờ hướng dẫn kèm bao bì; dùng đúng dạng thuốc và hỏi dược sĩ về cách dùng phù hợp. Không tự thay đổi liều điều trị.','Tiêu chảy cần bù nước và điện giải. Trường hợp nặng, kéo dài hoặc có dấu hiệu mất nước cần được khám và hướng dẫn điều trị.','Không dùng khi dị ứng với hoạt chất hoặc thành phần tá dược. Các chống chỉ định khác: xem tờ hướng dẫn sử dụng của đúng sản phẩm.','KHONG_KE_DON','Gói',5633.00,1,'HOAT_DONG','2026-10-28 09:23:24','2026-10-28 09:23:24'),
  (29,3,'Kremil-S','KREMILS',NULL,'Nhôm hydroxyd + Magnesi hydroxyd + Simethicon','178mg + 233mg + 30mg/viên','Viên nén nhai','Công ty TNHH United International Pharma','893100353323','Kremil-S. Hộp 10 Vỉ x 10 Viên. Thành phần: Nhôm hydroxyd + Magnesi hydroxyd + Simethicon.','Giảm triệu chứng tăng acid dạ dày, nóng rát và đầy hơi.','Đọc tờ hướng dẫn kèm bao bì; dùng đúng dạng thuốc và hỏi dược sĩ về cách dùng phù hợp. Không tự thay đổi liều điều trị.','Đọc đầy đủ thận trọng và tương tác trong tờ hướng dẫn. Hỏi nhân viên y tế trước khi dùng cho trẻ em, người mang thai hoặc đang cho con bú.','Không dùng khi dị ứng với hoạt chất hoặc thành phần tá dược. Các chống chỉ định khác: xem tờ hướng dẫn sử dụng của đúng sản phẩm.','KHONG_KE_DON','Viên',1200.00,1,'HOAT_DONG','2026-10-28 09:23:24','2026-10-28 09:23:24'),
  (30,2,'Eugica','EUGICA',NULL,'Eucalyptol + Tinh dầu tần + Tinh dầu gừng + Menthol','100mg + 0,18mg + 0,5mg + 0,5mg/viên','Viên nang mềm','Công ty Cổ phần Dược Hậu Giang','893100512124','Eugica. Hộp 10 Vỉ x 10 Viên. Thành phần: Eucalyptol + Tinh dầu tần + Tinh dầu gừng + Menthol.','Giảm ho, long đờm và các triệu chứng cảm, sổ mũi theo hướng dẫn.','Đọc tờ hướng dẫn kèm bao bì; dùng đúng dạng thuốc và hỏi dược sĩ về cách dùng phù hợp. Không tự thay đổi liều điều trị.','Đọc đầy đủ thận trọng và tương tác trong tờ hướng dẫn. Hỏi nhân viên y tế trước khi dùng cho trẻ em, người mang thai hoặc đang cho con bú.','Không dùng khi dị ứng với hoạt chất hoặc thành phần tá dược. Các chống chỉ định khác: xem tờ hướng dẫn sử dụng của đúng sản phẩm.','KHONG_KE_DON','Viên',730.00,1,'HOAT_DONG','2026-10-28 09:23:24','2026-10-28 09:23:24'),
  (31,7,'Canesten Cream 1% 20g','CANESTEN20',NULL,'Clotrimazol','10mg/g (1%); tuýp 20g','Kem bôi da','Encube Ethicals Private Ltd','890100002524','Canesten Cream 1% 20g. Tuýp X 20g. Thành phần: Clotrimazol.','Điều trị nhiễm nấm ngoài da do các tác nhân nhạy cảm.','Đọc tờ hướng dẫn kèm bao bì; dùng đúng dạng thuốc và hỏi dược sĩ về cách dùng phù hợp. Không tự thay đổi liều điều trị.','Đọc đầy đủ thận trọng và tương tác trong tờ hướng dẫn. Hỏi nhân viên y tế trước khi dùng cho trẻ em, người mang thai hoặc đang cho con bú.','Không dùng khi dị ứng với hoạt chất hoặc thành phần tá dược. Các chống chỉ định khác: xem tờ hướng dẫn sử dụng của đúng sản phẩm.','KHONG_KE_DON','Tuýp',59000.00,1,'HOAT_DONG','2026-10-28 09:23:24','2026-10-28 09:23:24'),
  (32,7,'Differin Cream 0.1% 30g','DIFFERIN30',NULL,'Adapalen','0,1%; tuýp 30g','Kem bôi da','LABORATOIRES GALDERMA','VN-19652-16','Differin Cream 0.1% 30g. Tuýp X 30g. Thành phần: Adapalen.','Điều trị tại chỗ mụn trứng cá theo đơn của bác sĩ.','Thuốc kê đơn: sử dụng theo đơn của bác sĩ và tờ hướng dẫn kèm bao bì; không tự điều trị.','Chỉ dùng ngoài da theo đơn; tránh mắt và niêm mạc. Không dùng trong thai kỳ; đọc đầy đủ chống chỉ định trong tờ hướng dẫn.','Không dùng khi dị ứng với hoạt chất hoặc thành phần tá dược. Các chống chỉ định khác: xem tờ hướng dẫn sử dụng của đúng sản phẩm.','KE_DON','Tuýp',172000.00,0,'HOAT_DONG','2026-10-28 09:23:24','2026-10-28 09:23:24'),
  (33,3,'Gaviscon 10ml','GAVISCON10',NULL,'Natri alginat + Natri bicarbonat + Calci carbonat','500mg + 267mg + 160mg/10ml','Hỗn dịch uống','Reckitt Benckiser Healthcare','500100136224','Gaviscon 10ml. Hộp 24 Gói X 10ml. Thành phần: Natri alginat + Natri bicarbonat + Calci carbonat.','Giảm các triệu chứng trào ngược dạ dày - thực quản như ợ nóng và ợ chua.','Đọc tờ hướng dẫn kèm bao bì; dùng đúng dạng thuốc và hỏi dược sĩ về cách dùng phù hợp. Không tự thay đổi liều điều trị.','Đọc đầy đủ thận trọng và tương tác trong tờ hướng dẫn. Hỏi nhân viên y tế trước khi dùng cho trẻ em, người mang thai hoặc đang cho con bú.','Không dùng khi dị ứng với hoạt chất hoặc thành phần tá dược. Các chống chỉ định khác: xem tờ hướng dẫn sử dụng của đúng sản phẩm.','KHONG_KE_DON','Gói',8000.00,1,'HOAT_DONG','2026-10-28 09:23:24','2026-10-28 09:23:24'),
  (34,3,'Gaviscon Dual Action 10ml','GAVISCONDUAL10',NULL,'Natri alginat + Natri bicarbonat + Calci carbonat','500mg + 213mg + 325mg/10ml','Hỗn dịch uống','RECKITT BENCKISER HEALTHCARE (UK) LIMITED','500100792324','Gaviscon Dual Action 10ml. Hộp 24 Gói X 10ml. Thành phần: Natri alginat + Natri bicarbonat + Calci carbonat.','Giảm ợ nóng, ợ chua và khó tiêu liên quan trào ngược dạ dày - thực quản.','Đọc tờ hướng dẫn kèm bao bì; dùng đúng dạng thuốc và hỏi dược sĩ về cách dùng phù hợp. Không tự thay đổi liều điều trị.','Đọc đầy đủ thận trọng và tương tác trong tờ hướng dẫn. Hỏi nhân viên y tế trước khi dùng cho trẻ em, người mang thai hoặc đang cho con bú.','Không dùng khi dị ứng với hoạt chất hoặc thành phần tá dược. Các chống chỉ định khác: xem tờ hướng dẫn sử dụng của đúng sản phẩm.','KHONG_KE_DON','Gói',10000.00,1,'HOAT_DONG','2026-10-28 09:23:24','2026-10-28 09:23:24'),
  (35,5,'Dorithricin','DORITHRICIN20',NULL,'Tyrothricin + Benzalkonium clorid + Benzocain','0,5mg + 1mg + 1,5mg/viên','Viên nén ngậm','MEDICE ARZNEIMITTEL PUTTER GMBH & CO.KG','400100014224','Dorithricin. Hộp 2 Vỉ x 10 Viên. Thành phần: Tyrothricin + Benzalkonium clorid + Benzocain.','Điều trị triệu chứng nhiễm khuẩn miệng - họng, đau họng và nuốt khó.','Đọc tờ hướng dẫn kèm bao bì; dùng đúng dạng thuốc và hỏi dược sĩ về cách dùng phù hợp. Không tự thay đổi liều điều trị.','Đọc đầy đủ thận trọng và tương tác trong tờ hướng dẫn. Hỏi nhân viên y tế trước khi dùng cho trẻ em, người mang thai hoặc đang cho con bú.','Không dùng khi dị ứng với hoạt chất hoặc thành phần tá dược. Các chống chỉ định khác: xem tờ hướng dẫn sử dụng của đúng sản phẩm.','KHONG_KE_DON','Hộp',72000.00,1,'HOAT_DONG','2026-10-28 09:23:24','2026-10-28 09:23:24'),
  (36,2,'Rhinex 0.05% 15ml','RHINEX005',NULL,'Naphazolin nitrat','0,05% (7,5mg/15ml)','Dung dịch nhỏ mũi','CÔNG TY CỔ PHẦN DƯỢC PHẨM TW 25','893100631124','Rhinex 0.05% 15ml. Chai x 15ml. Thành phần: Naphazolin nitrat.','Giảm sung huyết mũi trong viêm mũi, viêm xoang và cảm lạnh theo hướng dẫn.','Đọc tờ hướng dẫn kèm bao bì; dùng đúng dạng thuốc và hỏi dược sĩ về cách dùng phù hợp. Không tự thay đổi liều điều trị.','Không tự dùng kéo dài. Chai thuốc và hàm lượng phải phù hợp với độ tuổi; hỏi dược sĩ trước khi dùng cho trẻ.','Không dùng khi dị ứng với hoạt chất hoặc thành phần tá dược. Các chống chỉ định khác: xem tờ hướng dẫn sử dụng của đúng sản phẩm.','KHONG_KE_DON','Chai',6000.00,1,'HOAT_DONG','2026-10-28 09:23:24','2026-10-28 09:23:24');

INSERT INTO `product_catalog_details` (`product_id`, `image_path`, `catalog_visible`, `health_care`, `mother_baby`, `source_url`, `price_source_url`, `verified_at`, `promotion_label`, `promotion_source_url`, `promotion_from`, `promotion_until`)
VALUES
  (17,'/images/products/HAPACOL150.png',1,0,1,'https://nhathuoclongchau.com.vn/thuoc/hapacol-150-3531.html','https://nhathuoclongchau.com.vn/thuoc/hapacol-150-3531.html','2026-10-28',NULL,NULL,NULL,NULL),
  (18,'/images/products/HAPACOL250.png',1,0,1,'https://nhathuoclongchau.com.vn/thuoc/hapacol-250mg-3530.html','https://nhathuoclongchau.com.vn/thuoc/hapacol-250mg-3530.html','2026-10-28',NULL,NULL,NULL,NULL),
  (19,'/images/products/HAPACOL150FLU.jpg',1,0,1,'https://nhathuoclongchau.com.vn/thuoc/hapacol-flu-150mg-3522.html','https://nhathuoclongchau.com.vn/thuoc/hapacol-flu-150mg-3522.html','2026-10-28',NULL,NULL,NULL,NULL),
  (20,'/images/products/HAPACOL250FLU.jpg',1,0,1,'https://nhathuoclongchau.com.vn/thuoc/hapacol-flu-250mg-3521.html','https://nhathuoclongchau.com.vn/thuoc/hapacol-flu-250mg-3521.html','2026-10-28',NULL,NULL,NULL,NULL),
  (21,'/images/products/HAPACOL325FLU.png',1,0,1,'https://nhathuoclongchau.com.vn/thuoc/hapacol-325mg-flu-dhg-24-goi-20664.html','https://nhathuoclongchau.com.vn/thuoc/hapacol-325mg-flu-dhg-24-goi-20664.html','2026-10-28',NULL,NULL,NULL,NULL),
  (22,'/images/products/HAPACOL650EXTRA.png',1,0,0,'https://nhathuoclongchau.com.vn/thuoc/hapacol-650-extra-dhg-10x10-28113.html','https://nhathuoclongchau.com.vn/thuoc/hapacol-650-extra-dhg-10x10-28113.html','2026-10-28',NULL,NULL,NULL,NULL),
  (23,'/images/products/HAMETT3.jpg',1,0,0,'https://nhathuoclongchau.com.vn/thuoc/hamett-3g-3533.html','https://nhathuoclongchau.com.vn/thuoc/hamett-3g-3533.html','2026-10-28',NULL,NULL,NULL,NULL),
  (24,'/images/products/BEROCCA10.jpg',1,1,0,'https://nhathuoclongchau.com.vn/thuoc/berocca-1515.html','https://nhathuoclongchau.com.vn/thuoc/berocca-1515.html','2026-10-28',NULL,NULL,NULL,NULL),
  (25,'/images/products/FARZINCOL10.png',1,1,1,'https://nhathuoclongchau.com.vn/thuoc/farzincol-10mg-3786.html','https://www.pharmacity.vn/thuoc-bo-sung-kem-farzincol-10mg.html','2026-10-28',NULL,NULL,NULL,NULL),
  (26,'/images/products/EFFERALGAN500.jpg',1,0,0,'https://nhathuoclongchau.com.vn/thuoc/efferalgan-500mg-1620.html','https://nhathuoclongchau.com.vn/thuoc/efferalgan-500mg-1620.html','2026-10-28',NULL,NULL,NULL,NULL),
  (27,'/images/products/CLORPHENIRAMIN4DHG.png',1,0,0,'https://nhathuoclongchau.com.vn/thuoc/clorpheniramin-4-200v-4228.html','https://nhathuoclongchau.com.vn/thuoc/clorpheniramin-4-200v-4228.html','2026-10-28',NULL,NULL,NULL,NULL),
  (28,'/images/products/SMECTA3.png',1,0,0,'https://nhathuoclongchau.com.vn/thuoc/smecta-2236.html','https://nhathuoclongchau.com.vn/thuoc/smecta-2236.html','2026-10-28',NULL,NULL,NULL,NULL),
  (29,'/images/products/KREMILS.jpg',1,0,0,'https://nhathuoclongchau.com.vn/thuoc/kremils-s-3315.html','https://nhathuoclongchau.com.vn/thuoc/kremils-s-3315.html','2026-10-28',NULL,NULL,NULL,NULL),
  (30,'/images/products/EUGICA.jpg',1,0,0,'https://nhathuoclongchau.com.vn/thuoc/eugica-vien-uong-dieu-tri-ho-cam-cum-490.html','https://nhathuoclongchau.com.vn/thuoc/eugica-vien-uong-dieu-tri-ho-cam-cum-490.html','2026-10-28',NULL,NULL,NULL,NULL),
  (31,'/images/products/CANESTEN20.jpg',1,0,0,'https://nhathuoclongchau.com.vn/thuoc/canesten-cream-4398.html','https://nhathuoclongchau.com.vn/thuoc/canesten-cream-4398.html','2026-10-28',NULL,NULL,NULL,NULL),
  (32,'/images/products/DIFFERIN30.png',1,0,0,'https://nhathuoclongchau.com.vn/thuoc/differin-0130mg-17372.html','https://www.pharmacity.vn/differin-cream-01-30g.html','2026-10-28',NULL,NULL,NULL,NULL),
  (33,'/images/products/GAVISCON10.jpg',1,0,0,'https://nhathuoclongchau.com.vn/thuoc/gaviscon-927-3656.html','https://nhathuoclongchau.com.vn/thuoc/gaviscon-927-3656.html','2026-10-28',NULL,NULL,NULL,NULL),
  (34,'/images/products/GAVISCONDUAL10.jpg',1,0,0,'https://nhathuoclongchau.com.vn/thuoc/gaviscon-dual-action-24-goi-x-10ml-17619.html','https://nhathuoclongchau.com.vn/thuoc/gaviscon-dual-action-24-goi-x-10ml-17619.html','2026-10-28',NULL,NULL,NULL,NULL),
  (35,'/images/products/DORITHRICIN20.png',1,0,0,'https://nhathuoclongchau.com.vn/thuoc/dorithricin-3952.html','https://nhathuoclongchau.com.vn/thuoc/dorithricin-3952.html','2026-10-28',NULL,NULL,NULL,NULL),
  (36,'/images/products/RHINEX005.jpg',1,0,0,'https://nhathuoclongchau.com.vn/thuoc/rhinex-005-2410.html','https://nhathuoclongchau.com.vn/thuoc/rhinex-005-2410.html','2026-10-28',NULL,NULL,NULL,NULL);

-- Ngưỡng chung theo mặc định của InventoryAlertDAO.
INSERT INTO `inventory_alert_settings` (`minimum_stock_level`, `near_expiry_warning_days`)
VALUES (10, 90);

-- Vị trí tạm theo quy ước của migration kho. Quản trị viên có thể tạo vị trí thực tế trên web.
INSERT INTO `storage_zones` (`zone_id`, `zone_code`, `zone_name`)
VALUES (1, 'TMP', 'Khu vực tạm — đối soát vị trí cũ');

INSERT INTO `storage_racks` (`rack_id`, `zone_id`, `rack_code`, `rack_name`)
VALUES (1, 1, 'UNASSIGNED', 'Chưa gán kệ');

INSERT INTO `storage_bins` (`bin_id`, `rack_id`, `bin_code`)
VALUES (1, 1, 'BIN-UNKNOWN');

COMMIT;
