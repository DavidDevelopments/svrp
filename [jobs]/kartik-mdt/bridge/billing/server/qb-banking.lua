if (GetResourceState('qb-banking') ~= "started") then return end
print("^2[MDT Bridge]^7 Detected Billing: ^5qb-banking^7")

function FinePerson(source, citizenId, fine)
     local officer = GetPlayerData(source) -- Assuming this returns the officer/player object
    if not officer then return { success = false, error = "Invalid officer source" } end
    local PlayerData = GetPlayerByCitizenId(citizenId)
    if not PlayerData then return { success = false, error = "Invalid source" } end
    local societyName = officer.jobData.name
    if PlayerData.source then
        removeBankMoney(citizenId, fine)
        exports['qb-banking']:AddMoney(societyName, fine, 'Fines')
        return {success = true} 
    else
        return {success = false} 
    end
end