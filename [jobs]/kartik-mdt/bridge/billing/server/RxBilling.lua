if (GetResourceState('RxBilling') ~= "started") then return end
print("^2[MDT Bridge]^7 Detected Billing: ^5RxBilling^7")

function FinePerson(source, citizenId, fine)
    local PlayerData = GetPlayerByCitizenId(citizenId)
    if not PlayerData then return { success = false, error = "Invalid source" } end
    exports['RxBilling']:SendInvoice(source, PlayerData.source, fine, "Invoice for fine", true)
    return {success = true} 
end