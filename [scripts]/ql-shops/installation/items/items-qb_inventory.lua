-----------------------------------------------------------
-- QL SHOPS - QB-INVENTORY / QBCORE ITEMS
-- Add these items to qb-core/shared/items.lua
-----------------------------------------------------------

-- Copy and paste these items into your QBCore.Shared.Items table

-----------------------------------------------------------
-- SHOP SYSTEM ITEMS
-----------------------------------------------------------
QBShared.Items = {
['store_invoice'] = {
    name = 'store_invoice',
    label = 'Store Invoice',
    weight = 10,
    type = 'item',
    image = 'store_invoice.png',
    unique = false,
    useable = true,
    shouldClose = true,
    combinable = nil,
    description = 'Receipt of purchase from a store. Contains transaction details.'
},
}
