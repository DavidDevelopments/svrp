-- Optional: the resource creates this table automatically on startup.
-- Safe to re-run - it never drops or overwrites existing ledger data.
CREATE TABLE IF NOT EXISTS `rbi_tax_logs` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `citizenid` VARCHAR(50) DEFAULT NULL,
  `name` VARCHAR(100) DEFAULT NULL,
  `amount` BIGINT DEFAULT 0,
  `source` VARCHAR(100) DEFAULT NULL,
  `timestamp` INT(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  INDEX `idx_citizenid` (`citizenid`),
  INDEX `idx_timestamp` (`timestamp`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
