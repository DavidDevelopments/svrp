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
