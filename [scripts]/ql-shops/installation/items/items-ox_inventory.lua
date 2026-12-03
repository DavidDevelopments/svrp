-----------------------------------------------------------
-- QL SHOPS - OX_INVENTORY ITEMS
-- Import this into ox_inventory/data/items.lua
-----------------------------------------------------------
return {

    -----------------------------------------------------------
    -- SHOP SYSTEM ITEMS
    -----------------------------------------------------------
    ['store_invoice'] = {
        label = 'Store Invoice',
        weight = 10,
        stack = false,
        consume = 0,
        close = true,
        description = 'Receipt of purchase from a store. Contains transaction details.',
        client = {
            export = 'ql-shops.useStoreInvoice'  -- Must match resource folder name!
        }
    },
}