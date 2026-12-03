if (GetResourceState('nass_billing') ~= "started") then return end
print("^2[MDT Bridge]^7 Detected Billing: ^5nass_billing^7")

function FinePerson(source, citizenId, fine)
    local PlayerData = GetPlayerByCitizenId(citizenId)
    if not PlayerData then return { success = false, error = "Invalid source" } end
    exports["nass_billing"]:createInvoice(source, PlayerData.source, "Fine", "Invoice for fine", fine, false, 0)
    return {success = true} 
end