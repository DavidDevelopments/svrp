if (GetResourceState('kartik-banking') ~= "started") then return end

function AddAccountMoney(accountName, amount, reason)
    if not accountName then return false end
    if amount <= 0 then return false end
    return exports['kartik-banking']:AddAccountMoney(accountName, amount, reason)
end

function RemoveAccountMoney(accountName, amount, reason)
    if not accountName then return false end
    if amount <= 0 then return false end
    return exports['kartik-banking']:RemoveAccountMoney(accountName, amount, reason)
end

function GetAccountMoney(accountName)
    if not accountName then return 0 end
    local amount = exports['kartik-banking']:GetAccountMoney(accountName)
    return amount or 0
end

exports('GetAccountMoney', GetAccountMoney)
exports('AddAccountMoney', AddAccountMoney)
exports('RemoveAccountMoney', RemoveAccountMoney)