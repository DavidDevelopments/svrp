if (GetResourceState('snipe-banking') ~= "started") then return end

function AddAccountMoney(accountName, amount, reason)
    if not accountName then return false end
    if not amount or amount <= 0 then return false end

    local success = exports['snipe-banking']:AddMoneyToAccount(accountName, amount)
    return success
end

function RemoveAccountMoney(accountName, amount, reason)
    if not accountName then return false end
    if not amount or amount <= 0 then return false end

    local success = exports['snipe-banking']:RemoveMoneyFromAccount(accountName, amount)
    return success
end

function GetAccountMoney(accountName)
    if not accountName then return 0 end
    local amount = exports['snipe-banking']:GetAccountBalance(accountName)
    return amount or 0
end

exports('GetAccountMoney', GetAccountMoney)
exports('AddAccountMoney', AddAccountMoney)
exports('RemoveAccountMoney', RemoveAccountMoney)