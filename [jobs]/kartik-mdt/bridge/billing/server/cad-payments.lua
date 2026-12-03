if (GetResourceState('cad-payments') ~= "started") then return end
print("^2[MDT Bridge]^7 Detected Billing: ^5cad-payments^7")

function FinePerson(source, citizenId, fine)
    local PlayerData = GetPlayerByCitizenId(citizenId)
    if not PlayerData then return { success = false, error = "Invalid source" } end
    if PlayerData.source then
        exports['cad-payments']:ChargeMoney(PlayerData.source, fine, "Invoice for fine")
        return {success = true} 
    else
        return {success = false} 
    end
end