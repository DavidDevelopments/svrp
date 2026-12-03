Bridge = Bridge or {}

local adapters = {
    okokBilling = function(medic, target, amount, reason)
        TriggerEvent('okokBilling:CreateCustomInvoice', target, amount, reason, AJ.PrimaryJob(), AJ.PrimaryJob(), AJ.PrimaryJob())
        return true
    end,
    esx_billing = function(medic, target, amount, reason)
        TriggerEvent('esx_billing:sendBill', target, 'society_' .. AJ.PrimaryJob(), reason, amount)
        return true
    end,
    ['jim-payments'] = function(medic, target, amount, reason)
        TriggerClientEvent('jim-payments:client:Charge', medic, { target = target, amount = amount, reason = reason })
        return true
    end,
    ['codem-billing'] = function(medic, target, amount, reason)
        exports['codem-billing']:createBilling(medic, target, amount, reason, AJ.PrimaryJob())
        return true
    end,
}

local order = { 'okokBilling', 'codem-billing', 'jim-payments', 'esx_billing' }

local function resolve()
    for _, name in ipairs(order) do
        if GetResourceState(name) == 'started' then return adapters[name] end
    end
end

Bridge.Billing = {}

function Bridge.Billing.Send(medic, target, amount, reason)
    local adapter = resolve()
    if not adapter then return false end
    return adapter(medic, target, amount, reason) == true
end
