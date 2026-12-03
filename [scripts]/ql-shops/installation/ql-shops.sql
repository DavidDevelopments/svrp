-- =====================================================
-- QL SHOPS - DATABASE SCHEMA (Fresh Install)
-- Compatible with MySQL / MariaDB
-- =====================================================

-- =====================================================
-- 1. PURCHASE HISTORY
-- =====================================================
CREATE TABLE IF NOT EXISTS `ql_shop_history` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `citizenid` VARCHAR(50) NOT NULL,
    `item_name` VARCHAR(100) NOT NULL,
    `item_label` VARCHAR(100) NOT NULL,
    `item_icon` VARCHAR(100) DEFAULT 'shopping_bag',
    `count` INT(11) NOT NULL DEFAULT 1,
    `price` INT(11) NOT NULL DEFAULT 0,
    `date` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    INDEX `idx_citizenid` (`citizenid`),
    INDEX `idx_date` (`date` DESC)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================
-- 2. SHOP OWNERSHIP
-- =====================================================
CREATE TABLE IF NOT EXISTS `ql_shop_owners` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `shop_id` VARCHAR(50) NOT NULL,
    `citizenid` VARCHAR(50) NOT NULL,
    `owner_name` VARCHAR(100) NOT NULL,
    `ownership_type` ENUM('lifetime', 'rental') NOT NULL DEFAULT 'rental',
    `rental_expires` DATETIME NULL DEFAULT NULL,
    `balance` INT(11) NOT NULL DEFAULT 0,
    `custom_name` VARCHAR(100) NULL DEFAULT NULL,
    `shop_level` INT(11) NOT NULL DEFAULT 1,
    `total_sales_count` INT(11) NOT NULL DEFAULT 0,
    `original_price` INT(11) NOT NULL DEFAULT 0,
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `unique_shop` (`shop_id`),
    KEY `citizenid` (`citizenid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================
-- 3. SHOP EMPLOYEES
-- =====================================================
CREATE TABLE IF NOT EXISTS `ql_shop_employees` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `shop_id` VARCHAR(50) NOT NULL,
    `citizenid` VARCHAR(50) NOT NULL,
    `name` VARCHAR(100) NOT NULL DEFAULT 'Unknown',
    `grade` INT(11) NOT NULL DEFAULT 1,
    `role` VARCHAR(50) NOT NULL DEFAULT 'employee',
    `hired_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `unique_employee` (`shop_id`, `citizenid`),
    KEY `citizenid` (`citizenid`),
    CONSTRAINT `fk_shop_employees` FOREIGN KEY (`shop_id`)
        REFERENCES `ql_shop_owners` (`shop_id`)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================
-- 4. SHOP STOCK
-- =====================================================
CREATE TABLE IF NOT EXISTS `ql_shop_stock` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `shop_id` VARCHAR(50) NOT NULL,
    `item_name` VARCHAR(50) NOT NULL,
    `quantity` INT(11) NOT NULL DEFAULT 100,
    `max_quantity` INT(11) NOT NULL DEFAULT 100,
    `price_override` INT(11) NULL DEFAULT NULL,
    `last_updated` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `unique_stock` (`shop_id`, `item_name`),
    CONSTRAINT `fk_shop_stock` FOREIGN KEY (`shop_id`)
        REFERENCES `ql_shop_owners` (`shop_id`)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================
-- 5. SHOP ACTIVITY LOG
-- =====================================================
CREATE TABLE IF NOT EXISTS `ql_shop_activity` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `shop_id` VARCHAR(50) NOT NULL,
    `type` VARCHAR(50) NOT NULL,
    `message` TEXT NOT NULL,
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    KEY `shop_id` (`shop_id`),
    KEY `created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================
-- 6. SHOP ORDERS (boss menu order history)
-- =====================================================
CREATE TABLE IF NOT EXISTS `ql_shop_orders` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `shop_id` VARCHAR(50) NOT NULL,
    `customer_citizenid` VARCHAR(50) NOT NULL,
    `customer_name` VARCHAR(100) NOT NULL DEFAULT 'Unknown',
    `items` TEXT NOT NULL,
    `total` INT(11) NOT NULL DEFAULT 0,
    `payment_type` VARCHAR(10) NOT NULL DEFAULT 'cash',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    INDEX `idx_shop` (`shop_id`),
    INDEX `idx_date` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================
-- 7. SHOP FUND TRANSACTIONS
-- =====================================================
CREATE TABLE IF NOT EXISTS `ql_shop_fund_transactions` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `shop_id` VARCHAR(50) NOT NULL,
    `type` VARCHAR(20) NOT NULL,
    `amount` INT(11) NOT NULL DEFAULT 0,
    `note` VARCHAR(255) DEFAULT NULL,
    `citizenid` VARCHAR(50) DEFAULT NULL,
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    INDEX `idx_shop` (`shop_id`),
    INDEX `idx_date` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================
-- 8. SHOP INVOICES
-- =====================================================
CREATE TABLE IF NOT EXISTS `ql_shop_invoices` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `shop_id` VARCHAR(50) NOT NULL,
    `shop_label` VARCHAR(100) NOT NULL,
    `customer_citizenid` VARCHAR(50) NOT NULL,
    `customer_name` VARCHAR(100) NOT NULL DEFAULT 'Unknown',
    `items` TEXT NOT NULL,
    `total` INT(11) NOT NULL DEFAULT 0,
    `payment_type` VARCHAR(10) NOT NULL DEFAULT 'cash',
    `txid` VARCHAR(20) NOT NULL,
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    INDEX `idx_shop` (`shop_id`),
    INDEX `idx_customer` (`customer_citizenid`),
    INDEX `idx_date` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================
-- DONE! Run this SQL in your database.
-- =====================================================
