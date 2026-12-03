local resourceName
for _, name in ipairs({ 'fd_banking', 'fd-banking' }) do
    if GetResourceState(name) == "started" then
        resourceName = name
        break
    end
end
if not resourceName then return end
print("^2[MDT Bridge]^7 Detected Billing: ^5" .. resourceName .. "^7")

function FinePerson(source, citizenId, fine)
    local PlayerData = GetPlayerByCitizenId(citizenId)
    if not PlayerData or not PlayerData.source then return { success = false, error = "Invalid source" } end
    local ok, result = pcall(function()
        return exports[resourceName]:issueInvoice(source, PlayerData.source, fine, "Invoice for fine", true)
    end)
    if not ok then
        print("^1[MDT Bridge]^7 " .. resourceName .. " issueInvoice failed: " .. tostring(result))
        return { success = false }
    end
    return { success = result ~= false }
end