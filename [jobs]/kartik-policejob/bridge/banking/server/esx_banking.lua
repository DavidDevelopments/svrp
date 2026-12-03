if (GetResourceState('esx_banking') ~= "started") then return end


local function GetSocietyName(accountName)
    if not accountName then return nil end

    accountName = tostring(accountName)

    if string.sub(accountName, 1, 8) == "society_" then
        return accountName
    end

    return 'society_' .. accountName
end

function AddAccountMoney(accountName, amount, reason, cb)
    if not accountName or not amount or amount <= 0 then
        if cb then cb(false) end
        return
    end

    local society = GetSocietyName(accountName)

    TriggerEvent('esx_addonaccount:getSharedAccount', society, function(account)
        if not account then
            print("[ERROR] Account not found:", society)
            if cb then cb(false) end
            return
        end

        account.addMoney(amount)

        print(("[BANKING] Added %s to %s"):format(amount, society))

        if cb then cb(true) end
    end)
end

function RemoveAccountMoney(accountName, amount, reason, cb)
    if not accountName or not amount or amount <= 0 then
        if cb then cb(false) end
        return
    end

    local society = GetSocietyName(accountName)

    TriggerEvent('esx_addonaccount:getSharedAccount', society, function(account)
        if not account then
            print("[ERROR] Account not found:", society)
            if cb then cb(false) end
            return
        end

        if (account.money or 0) < amount then
            print("[ERROR] Not enough money in:", society)
            if cb then cb(false) end
            return
        end

        account.removeMoney(amount)

        print(("[BANKING] Removed %s from %s"):format(amount, society))

        if cb then cb(true) end
    end)
end

function GetAccountMoney(accountName, cb)
    if not accountName then
        if cb then cb(0) end
        return
    end

    local society = GetSocietyName(accountName)

    TriggerEvent('esx_addonaccount:getSharedAccount', society, function(account)
        if not account then
            if cb then cb(0) end
            return
        end

        if cb then cb(account.money or 0) end
    end)
end

exports('GetAccountMoney', GetAccountMoney)
exports('AddAccountMoney', AddAccountMoney)
exports('RemoveAccountMoney', RemoveAccountMoney)