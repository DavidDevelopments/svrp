Bridge = Bridge or {}
if Bridge.Inventory then return end

local warned = false
local function warn()
    if warned then return end
    warned = true
    print('^1[kartik-ambulancejob] No supported inventory found, item features are disabled.^7')
end

local Inventory = { name = 'none', fallback = true }
Bridge.Inventory = Inventory

function Inventory.AddItem() warn() return false end
function Inventory.RemoveItem() warn() return false end
function Inventory.GetItems() warn() return {} end
function Inventory.GetItemCount() warn() return 0 end
function Inventory.SetMetadata() warn() end
function Inventory.CanCarry() warn() return false end
function Inventory.RegisterStash() warn() end
function Inventory.OpenStash() warn() end
function Inventory.GetStashItemCount() warn() return 0 end
function Inventory.RemoveStashItem() warn() return false end
function Inventory.AddStashItem() warn() return false end
function Inventory.ClearInventory() warn() end
function Inventory.GetItemLabel(item) return item end
function Inventory.ItemExists() return false end

function Inventory.RegisterUsableItem(item, cb)
    warn()
    if Bridge.Framework and Bridge.Framework.CreateUsableItem then
        pcall(Bridge.Framework.CreateUsableItem, item, cb)
    end
end
