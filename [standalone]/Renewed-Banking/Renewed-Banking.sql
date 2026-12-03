CREATE TABLE IF NOT EXISTS `bank_accounts_new` (
  `id` varchar(50) NOT NULL,
  `amount` int(11) DEFAULT 0,
  `transactions` longtext DEFAULT '[]',
  `auth` longtext DEFAULT '[]',
  `isFrozen` int(11) DEFAULT 0,
  `creator` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
);

CREATE TABLE IF NOT EXISTS `player_transactions` (
  `id` varchar(50) NOT NULL,
  `isFrozen` int(11) DEFAULT 0,
  `transactions` longtext DEFAULT '[]',
  PRIMARY KEY (`id`)
);

CREATE TABLE IF NOT EXISTS `bank_credit` (
  `cid` varchar(60) NOT NULL,
  `score` int(11) NOT NULL DEFAULT 600,
  `history` longtext DEFAULT '[]',
  `created` int(11) NOT NULL,
  PRIMARY KEY (`cid`)
);

CREATE TABLE IF NOT EXISTS `bank_loans` (
  `id` varchar(20) NOT NULL,
  `cid` varchar(60) NOT NULL,
  `principal` int(11) NOT NULL,
  `total` int(11) NOT NULL,
  `remaining` int(11) NOT NULL,
  `rate` decimal(6,4) NOT NULL,
  `installments` int(11) NOT NULL,
  `paid` int(11) NOT NULL DEFAULT 0,
  `installment` int(11) NOT NULL,
  `next_due` int(11) NOT NULL,
  `missed` int(11) NOT NULL DEFAULT 0,
  `status` varchar(12) NOT NULL DEFAULT 'active',
  `created` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `cid` (`cid`)
);

CREATE TABLE IF NOT EXISTS `bank_cards` (
  `number` varchar(16) NOT NULL,
  `cid` varchar(60) NOT NULL,
  `holder` varchar(100) NOT NULL,
  `type` varchar(8) NOT NULL,
  `account` varchar(60) NOT NULL,
  `pin` varchar(20) NOT NULL,
  `status` varchar(10) NOT NULL DEFAULT 'active',
  `credit_limit` int(11) NOT NULL DEFAULT 0,
  `balance` int(11) NOT NULL DEFAULT 0,
  `apr` decimal(6,4) NOT NULL DEFAULT 0,
  `min_due` int(11) NOT NULL DEFAULT 0,
  `due_date` int(11) NOT NULL DEFAULT 0,
  `next_statement` int(11) NOT NULL DEFAULT 0,
  `transactions` longtext DEFAULT '[]',
  `created` int(11) NOT NULL,
  PRIMARY KEY (`number`),
  KEY `cid` (`cid`)
);
