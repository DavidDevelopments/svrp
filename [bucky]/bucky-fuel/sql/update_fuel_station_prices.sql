-- ==========================================================
-- BUCKY FUEL: Station Location & Economy Tier Valuations
-- Updates all 26 stations with distinct location-based pricing
-- and pump-scaled base starting tank capacities for unowned stations
-- ==========================================================

-- Tier 1: Metropolitan Flagship (Downtown LS Core - 4 to 6 Pumps)
UPDATE `bucky_fuel_stations` SET `sale_price` = 28000000, `current_fuel` = 75000 WHERE `station_id` = 25 AND (`owner_citizenid` IS NULL OR `owner_citizenid` = ''); -- Pillbox Hill (6 pumps)
UPDATE `bucky_fuel_stations` SET `sale_price` = 26500000, `current_fuel` = 75000 WHERE `station_id` = 16 AND (`owner_citizenid` IS NULL OR `owner_citizenid` = ''); -- Little Seoul (6 pumps)
UPDATE `bucky_fuel_stations` SET `sale_price` = 24000000, `current_fuel` = 70000 WHERE `station_id` = 23 AND (`owner_citizenid` IS NULL OR `owner_citizenid` = ''); -- Downtown Vinewood (4 pumps)
UPDATE `bucky_fuel_stations` SET `sale_price` = 22500000, `current_fuel` = 70000 WHERE `station_id` = 19 AND (`owner_citizenid` IS NULL OR `owner_citizenid` = ''); -- Strawberry (4 pumps)

-- Tier 2: Major Commercial Arteries & Freeways (4 to 8 Pumps)
UPDATE `bucky_fuel_stations` SET `sale_price` = 18500000, `current_fuel` = 100000 WHERE `station_id` = 5  AND (`owner_citizenid` IS NULL OR `owner_citizenid` = ''); -- Senora Freeway (8 pumps)
UPDATE `bucky_fuel_stations` SET `sale_price` = 17000000, `current_fuel` = 75000  WHERE `station_id` = 24 AND (`owner_citizenid` IS NULL OR `owner_citizenid` = ''); -- Tataviam Mountains (6 pumps)
UPDATE `bucky_fuel_stations` SET `sale_price` = 15500000, `current_fuel` = 60000  WHERE `station_id` = 12 AND (`owner_citizenid` IS NULL OR `owner_citizenid` = ''); -- Chumash (4 pumps)
UPDATE `bucky_fuel_stations` SET `sale_price` = 14500000, `current_fuel` = 60000  WHERE `station_id` = 15 AND (`owner_citizenid` IS NULL OR `owner_citizenid` = ''); -- Pacific Bluffs (4 pumps)

-- Tier 3: Urban Districts & Coastal Hubs (2 to 4 Pumps)
UPDATE `bucky_fuel_stations` SET `sale_price` = 12500000, `current_fuel` = 50000 WHERE `station_id` = 20 AND (`owner_citizenid` IS NULL OR `owner_citizenid` = ''); -- La Mesa (4 pumps)
UPDATE `bucky_fuel_stations` SET `sale_price` = 11500000, `current_fuel` = 45000 WHERE `station_id` = 17 AND (`owner_citizenid` IS NULL OR `owner_citizenid` = ''); -- La Puerta (4 pumps)
UPDATE `bucky_fuel_stations` SET `sale_price` = 10500000, `current_fuel` = 40000 WHERE `station_id` = 18 AND (`owner_citizenid` IS NULL OR `owner_citizenid` = ''); -- Davis (2 pumps)
UPDATE `bucky_fuel_stations` SET `sale_price` = 10000000, `current_fuel` = 40000 WHERE `station_id` = 22 AND (`owner_citizenid` IS NULL OR `owner_citizenid` = ''); -- Mirror Park (2 pumps)
UPDATE `bucky_fuel_stations` SET `sale_price` = 9500000,  `current_fuel` = 40000 WHERE `station_id` = 21 AND (`owner_citizenid` IS NULL OR `owner_citizenid` = ''); -- Murrieta Heights (2 pumps)
UPDATE `bucky_fuel_stations` SET `sale_price` = 9000000,  `current_fuel` = 40000 WHERE `station_id` = 14 AND (`owner_citizenid` IS NULL OR `owner_citizenid` = ''); -- Richman Glen (2 pumps)

-- Tier 4: County Townships & Regional Centers (2 to 4 Pumps)
UPDATE `bucky_fuel_stations` SET `sale_price` = 7500000, `current_fuel` = 50000 WHERE `station_id` = 9  AND (`owner_citizenid` IS NULL OR `owner_citizenid` = ''); -- Paleto Bay Town (4 pumps)
UPDATE `bucky_fuel_stations` SET `sale_price` = 7000000, `current_fuel` = 45000 WHERE `station_id` = 1  AND (`owner_citizenid` IS NULL OR `owner_citizenid` = ''); -- Sandy Shores North (4 pumps)
UPDATE `bucky_fuel_stations` SET `sale_price` = 6500000, `current_fuel` = 35000 WHERE `station_id` = 6  AND (`owner_citizenid` IS NULL OR `owner_citizenid` = ''); -- Grapeseed (2 pumps)
UPDATE `bucky_fuel_stations` SET `sale_price` = 6200000, `current_fuel` = 35000 WHERE `station_id` = 2  AND (`owner_citizenid` IS NULL OR `owner_citizenid` = ''); -- Harmony (2 pumps)
UPDATE `bucky_fuel_stations` SET `sale_price` = 5800000, `current_fuel` = 35000 WHERE `station_id` = 26 AND (`owner_citizenid` IS NULL OR `owner_citizenid` = ''); -- South Los Santos (2 pumps)
UPDATE `bucky_fuel_stations` SET `sale_price` = 5500000, `current_fuel` = 35000 WHERE `station_id` = 8  AND (`owner_citizenid` IS NULL OR `owner_citizenid` = ''); -- Paleto Bay North (2 pumps)

-- Tier 5: Rural Outposts & Mountain Passes (2 Pumps)
UPDATE `bucky_fuel_stations` SET `sale_price` = 4800000, `current_fuel` = 25000 WHERE `station_id` = 13 AND (`owner_citizenid` IS NULL OR `owner_citizenid` = ''); -- Banham Canyon (2 pumps)
UPDATE `bucky_fuel_stations` SET `sale_price` = 4400000, `current_fuel` = 25000 WHERE `station_id` = 10 AND (`owner_citizenid` IS NULL OR `owner_citizenid` = ''); -- Paleto South (2 pumps)
UPDATE `bucky_fuel_stations` SET `sale_price` = 4000000, `current_fuel` = 25000 WHERE `station_id` = 3  AND (`owner_citizenid` IS NULL OR `owner_citizenid` = ''); -- Grand Senora East (2 pumps)
UPDATE `bucky_fuel_stations` SET `sale_price` = 3800000, `current_fuel` = 25000 WHERE `station_id` = 4  AND (`owner_citizenid` IS NULL OR `owner_citizenid` = ''); -- Grand Senora West (2 pumps)
UPDATE `bucky_fuel_stations` SET `sale_price` = 3600000, `current_fuel` = 25000 WHERE `station_id` = 7  AND (`owner_citizenid` IS NULL OR `owner_citizenid` = ''); -- Sandy Shores South (2 pumps)
UPDATE `bucky_fuel_stations` SET `sale_price` = 3500000, `current_fuel` = 20000 WHERE `station_id` = 11 AND (`owner_citizenid` IS NULL OR `owner_citizenid` = ''); -- Cassidy Trail (2 pumps)
