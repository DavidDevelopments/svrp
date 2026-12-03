Bridge = Bridge or {}

Bridge.InventoryOrder = { 'ox_inventory', 'qs-inventory', 'codem-inventory', 'codem-inventoryv2', 'tgiann-inventory', 'origen_inventory', 'qb-inventory', 'ps-inventory', 'lj-inventory' }

function Bridge.DetectInventory()
    for _, name in ipairs(Bridge.InventoryOrder) do
        if GetResourceState(name) == 'started' then return name end
    end
end
