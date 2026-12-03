if (GetResourceState('Renewed-Banking') ~= "started") then return end

function AddAccountMoney(accountName, amount, reason)
    if not accountName then return false end
    if amount <= 0 then return false end
    return exports['Renewed-Banking']:addAccountMoney(accountName, amount, reason or "Transaction")
end

function RemoveAccountMoney(accountName, amount, reason)
    if not accountName then return false end
    if amount <= 0 then return false end
    return exports['Renewed-Banking']:removeAccountMoney(accountName, amount, reason or "Transaction")
end

function GetAccountMoney(accountName)
    if not accountName then return 0 end
    local amount = exports['Renewed-Banking']:getAccountMoney(accountName)
    return amount or 0
end

exports('GetAccountMoney', GetAccountMoney)
exports('AddAccountMoney', AddAccountMoney)
exports('RemoveAccountMoney', RemoveAccountMoney)