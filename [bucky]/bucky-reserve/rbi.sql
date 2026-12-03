-- Optional: the resource creates and migrates every table below automatically
-- on startup, and seeds the reserve from Config.StartingReserve. Only import
-- this if you prefer to create the schema by hand. Safe to re-run.

CREATE TABLE IF NOT EXISTS `rbi_account` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `balance` bigint(20) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
);
-- (no seed row here: the resource inserts it with Config.StartingReserve)

CREATE TABLE IF NOT EXISTS `rbi_credit_scores` (
  `citizenid` varchar(50) NOT NULL,
  `score` int(11) NOT NULL DEFAULT 500,
  `revision_bonus` float DEFAULT 0,
  PRIMARY KEY (`citizenid`)
);

CREATE TABLE IF NOT EXISTS `rbi_loans` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `citizenid` varchar(50) NOT NULL,
  `name` varchar(50) DEFAULT NULL,
  `amount` bigint(20) NOT NULL,
  `remaining` bigint(20) NOT NULL,
  `interest_rate` float DEFAULT 0,
  `payment_type` varchar(20) DEFAULT 'daily',
  `next_payment_due` bigint(20) DEFAULT 0,
  `status` varchar(20) DEFAULT 'pending',
  `reason` text DEFAULT NULL,
  `contact_number` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
);

-- Add columns for existing installations
-- (rewritten for MariaDB/MySQL: the previous version used PostgreSQL's
-- DO $$ BEGIN ... END $$ block syntax, which MariaDB doesn't support outside
-- a stored procedure at all - ADD COLUMN IF NOT EXISTS is native MariaDB
-- 10.0.2+ / MySQL 8.0.29+ syntax and needs no procedure wrapper)
ALTER TABLE `rbi_loans` ADD COLUMN IF NOT EXISTS `reason` text DEFAULT NULL;
ALTER TABLE `rbi_loans` ADD COLUMN IF NOT EXISTS `contact_number` varchar(20) DEFAULT NULL;

CREATE TABLE IF NOT EXISTS `rbi_loan_transactions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `loan_id` int(11) NOT NULL,
  `type` varchar(50) NOT NULL,
  `amount` bigint(20) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `date` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
);

CREATE TABLE IF NOT EXISTS `rbi_credit_logs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `citizenid` varchar(50) DEFAULT NULL,
  `amount` int(11) DEFAULT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `date` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
);

CREATE TABLE IF NOT EXISTS `rbi_tax_logs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `citizenid` varchar(50) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `amount` bigint(20) DEFAULT NULL,
  `source` varchar(100) DEFAULT NULL,
  `timestamp` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
);

CREATE TABLE IF NOT EXISTS `rbi_wealth_tax_consent` (
  `citizenid` varchar(50) NOT NULL,
  `agreed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `last_tax_date` int(11) DEFAULT 0,
  PRIMARY KEY (`citizenid`)
);

