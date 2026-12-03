-- ==================== BUCKY FUEL DATABASE ==================== --
-- Run this SQL to create all tables and insert/update default stations

-- Create stations table
CREATE TABLE IF NOT EXISTS `bucky_fuel_stations` (
    `station_id` INT PRIMARY KEY,
    `owner_citizenid` VARCHAR(50) DEFAULT NULL,
    `owner_name` VARCHAR(100) DEFAULT NULL,
    `current_fuel` INT DEFAULT 5000,
    `total_income` DECIMAL(15,2) DEFAULT 0.00,
    `total_sales` INT DEFAULT 0,
    `total_customers` INT DEFAULT 0,
    `for_sale` TINYINT(1) DEFAULT 1,
    `sale_price` INT DEFAULT 10000000,
    `fuel_price` DECIMAL(10,2) DEFAULT 1.50,
    `purchase_date` DATETIME DEFAULT NULL,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `zero_fuel_since` DATETIME DEFAULT NULL,
    `period_sales` INT DEFAULT 0,
    `period_customers` INT DEFAULT 0,
    `level_price` INT DEFAULT 0,
    `level_tank` INT DEFAULT 0,
    `level_truck` INT DEFAULT 0,
    `protection_expires` DATETIME DEFAULT NULL,
    `protection_days` INT DEFAULT 0,
    `refueling_locked` TINYINT(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Create employees table
CREATE TABLE IF NOT EXISTS `bucky_fuel_employees` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `station_id` INT NOT NULL,
    `employee_citizenid` VARCHAR(50) NOT NULL,
    `employee_name` VARCHAR(100) NOT NULL,
    `salary` INT DEFAULT 10000,
    `hired_date` DATETIME DEFAULT CURRENT_TIMESTAMP,
    `total_deliveries` INT DEFAULT 0,
    UNIQUE KEY `unique_employee` (`station_id`, `employee_citizenid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Insert or Update all 26 fuel stations with location valuations and pump-scaled capacities
-- (Using ON DUPLICATE KEY UPDATE so it NEVER errors with Duplicate Entry 1062)
INSERT INTO `bucky_fuel_stations` (`station_id`, `sale_price`, `current_fuel`, `for_sale`) VALUES
-- Tier 4 & 5: Blaine County & Countryside
(1,  7000000,  45000, 1),
(2,  6200000,  35000, 1),
(3,  4000000,  25000, 1),
(4,  3800000,  25000, 1),
(5,  18500000, 100000, 1),
(6,  6500000,  35000, 1),
(7,  3600000,  25000, 1),
(8,  5500000,  35000, 1),
(9,  7500000,  50000, 1),
(10, 4400000,  25000, 1),
(11, 3500000,  20000, 1),
-- Tier 2, 3 & 5: Western Coast & Hills
(12, 15500000, 60000, 1),
(13, 4800000,  25000, 1),
(14, 9000000,  40000, 1),
(15, 14500000, 60000, 1),
-- Tier 1, 2, 3 & 4: Los Santos City
(16, 26500000, 75000, 1),
(17, 11500000, 45000, 1),
(18, 10500000, 40000, 1),
(19, 22500000, 70000, 1),
(20, 12500000, 50000, 1),
(21, 9500000,  40000, 1),
(22, 10000000, 40000, 1),
(23, 24000000, 70000, 1),
(24, 17000000, 75000, 1),
(25, 28000000, 75000, 1),
(26, 5800000,  35000, 1)
ON DUPLICATE KEY UPDATE
    `sale_price` = IF(`owner_citizenid` IS NULL OR `owner_citizenid` = '', VALUES(`sale_price`), `sale_price`),
    `current_fuel` = IF(`owner_citizenid` IS NULL OR `owner_citizenid` = '', VALUES(`current_fuel`), `current_fuel`);

-- Confirm success
SELECT CONCAT('Configured ', COUNT(*), ' fuel stations successfully!') AS Result FROM `bucky_fuel_stations`;
