if (GetResourceState('okokBanking') ~= "started") then return end

function AddAccountMoney(accountName, amount, reason)
    if not accountName then return false end
    if not amount or amount <= 0 then return false end
    return exports['okokBanking']:AddMoney(accountName, amount)
end

function RemoveAccountMoney(accountName, amount, reason)
    if not accountName then return false end
    if not amount or amount <= 0 then return false end
    return exports['okokBanking']:RemoveMoney(accountName, amount)
end

function GetAccountMoney(accountName)
    if not accountName then return 0 end
    local result = exports['okokBanking']:GetAccount(accountName)
    if type(result) == "table" then
        result = result.money or result.value or result.balance or 0
    end
    return tonumber(result) or 0
end

exports('GetAccountMoney', GetAccountMoney)
exports('AddAccountMoney', AddAccountMoney)
exports('RemoveAccountMoney', RemoveAccountMoney)