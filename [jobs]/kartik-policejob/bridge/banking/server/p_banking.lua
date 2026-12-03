if (GetResourceState('p_banking') ~= "started") then return end

function AddAccountMoney(accountName, amount, reason)
    if not accountName then return false end
    if amount <= 0 then return false end
    return exports['p_banking']:addAccountMoney(accountName, amount, reason)
end

function RemoveAccountMoney(accountName, amount, reason)
    if not accountName then return false end
    if amount <= 0 then return false end
    return exports['p_banking']:removeAccountMoney(accountName, amount, reason)
end

function GetAccountMoney(accountName)
    if not accountName then return 0 end
    local amount = exports['p_banking']:getAccountMoney(accountName)
    return amount or 0
end

exports('GetAccountMoney', GetAccountMoney)
exports('AddAccountMoney', AddAccountMoney)
exports('RemoveAccountMoney', RemoveAccountMoney)