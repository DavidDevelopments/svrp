-- Migration Script for Bucky Fuel
-- Run these commands to update your existing database tables

-- 1. Updates for Stations Table
ALTER TABLE `bucky_fuel_stations` ADD COLUMN IF NOT EXISTS `fuel_price` DECIMAL(10,2) DEFAULT 1.50;
ALTER TABLE `bucky_fuel_stations` ADD COLUMN IF NOT EXISTS `zero_fuel_since` DATETIME DEFAULT NULL;
ALTER TABLE `bucky_fuel_stations` ADD COLUMN IF NOT EXISTS `period_sales` INT DEFAULT 0;
ALTER TABLE `bucky_fuel_stations` ADD COLUMN IF NOT EXISTS `period_customers` INT DEFAULT 0;
ALTER TABLE `bucky_fuel_stations` ADD COLUMN IF NOT EXISTS `level_price` INT DEFAULT 0;
ALTER TABLE `bucky_fuel_stations` ADD COLUMN IF NOT EXISTS `level_tank` INT DEFAULT 0;
ALTER TABLE `bucky_fuel_stations` ADD COLUMN IF NOT EXISTS `level_truck` INT DEFAULT 0;
ALTER TABLE `bucky_fuel_stations` ADD COLUMN IF NOT EXISTS `protection_expires` DATETIME DEFAULT NULL;
ALTER TABLE `bucky_fuel_stations` ADD COLUMN IF NOT EXISTS `protection_days` INT DEFAULT 0;
ALTER TABLE `bucky_fuel_stations` ADD COLUMN IF NOT EXISTS `refueling_locked` TINYINT(1) DEFAULT 0;

-- 2. Updates for Employees Table (If table already exists)
ALTER TABLE `bucky_fuel_employees` ADD COLUMN IF NOT EXISTS `salary` INT DEFAULT 10000;

-- 3. Create Employees Table (If it doesn't exist yet)
CREATE TABLE IF NOT EXISTS `bucky_fuel_employees` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `station_id` INT NOT NULL,
    `employee_citizenid` VARCHAR(50) NOT NULL,
    `employee_name` VARCHAR(100) NOT NULL,
    `hired_date` DATETIME DEFAULT CURRENT_TIMESTAMP,
    `total_deliveries` INT DEFAULT 0,
    `salary` INT DEFAULT 10000,
    UNIQUE KEY `unique_employee` (`station_id`, `employee_citizenid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
