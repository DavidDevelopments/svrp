Bridge = Bridge or {}

local imagePaths = {
    ox_inventory = 'nui://ox_inventory/web/images/%s.png',
    ['qb-inventory'] = 'nui://qb-inventory/html/images/%s.png',
    ['ps-inventory'] = 'nui://ps-inventory/html/images/%s.png',
    ['lj-inventory'] = 'nui://lj-inventory/html/images/%s.png',
    ['qs-inventory'] = 'nui://qs-inventory/html/images/%s.png',
    ['codem-inventory'] = 'nui://codem-inventory/html/itemimages/%s.png',
    ['codem-inventoryv2'] = 'nui://codem-inventoryv2/html/itemimages/%s.png',
    ['tgiann-inventory'] = 'nui://inventory_images/images/%s.webp',
    origen_inventory = 'nui://origen_inventory/html/images/%s.png',
}
-- same detection (and priority) as the server bridges: bridge/shared/inventory.lua
local function current()
    return Bridge.DetectInventory()
end

Bridge.Inventory = Bridge.Inventory or {}

function Bridge.Inventory.ImagePath()
    return imagePaths[current()] or ''
end

RegisterNetEvent('kartik-ambulancejob:bridge:openStash', function(id, label, slots, weight)
    local inv = current()
    if inv == 'qs-inventory' then
        exports['qs-inventory']:RegisterStash(id, slots, weight)
    elseif inv == 'codem-inventory' or inv == 'codem-inventoryv2' then
        TriggerServerEvent('codem-inventory:server:openstash', id, slots, weight, label)
    elseif inv == 'origen_inventory' then
        exports.origen_inventory:openInventory('stash', id, { label = label, slots = slots, weight = weight })
    else
        TriggerServerEvent('inventory:server:OpenInventory', 'stash', id, { maxweight = weight, slots = slots })
        TriggerEvent('inventory:client:SetCurrentStash', id)
    end
end)
