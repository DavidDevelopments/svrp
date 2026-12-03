-- qb-core: paste into qb-core/shared/items.lua (inside QBShared.Items)
-- Copy install/images/*.png to qb-inventory/html/images/

debit_card  = { name = 'debit_card',  label = 'Debit card',  weight = 10, type = 'item', image = 'debit_card.png',  unique = true, useable = false, shouldClose = true, description = 'A Los Santos Banking debit card.' },
credit_card = { name = 'credit_card', label = 'Credit card', weight = 10, type = 'item', image = 'credit_card.png', unique = true, useable = false, shouldClose = true, description = 'A Los Santos Banking credit card.' },

-- ESX (no ox_inventory): run once in your database
-- INSERT INTO items (name, label, weight) VALUES ('debit_card', 'Debit card', 1), ('credit_card', 'Credit card', 1);
