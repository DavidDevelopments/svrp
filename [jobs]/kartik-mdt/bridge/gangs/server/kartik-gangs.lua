local RES = 'kartik-gangs'

function IsGangIntelAvailable()
    return Config.GangIntel ~= nil and Config.GangIntel.Enabled ~= false and GetResourceState(RES) == 'started'
end

function CanUseGangIntel(src)
    if not IsGangIntelAvailable() then return false end
    local ok, res = pcall(HasPermission, src, Config.GangIntel.Permission or 'view_citizen')
    return ok and res == true
end

local allowed = CanUseGangIntel

local function call(name, ...)
    local ok, res = pcall(function(...)
        local api = exports[RES]
        return api[name](api, ...)
    end, ...)
    if not ok then
        print(('^1[MDT Bridge]^7 kartik-gangs export %s failed: %s'):format(name, tostring(res)))
        return nil
    end
    return res
end

local function idOf(data)
    return tonumber(type(data) == 'table' and (data.id or data.gangId) or data)
end

function GetCitizenGangIntel(src, citizenid)
    if not citizenid or not allowed(src) then return nil end
    local g = call('GetGangByCid', citizenid)
    if not g then return nil end
    return { id = g.id, name = g.name, color = g.color, logo = g.logo, rank = g.rank, isLeader = g.isLeader }
end

lib.callback.register('kartik-mdt:server:fetchGangIntelList', function(source)
    if not allowed(source) then return false end
    return call('GetGangIntelList') or {}
end)

lib.callback.register('kartik-mdt:server:fetchGangIntel', function(source, data)
    if not allowed(source) then return false end
    local id = idOf(data)
    return id and call('GetGangIntel', id) or false
end)

lib.callback.register('kartik-mdt:server:startGangRaid', function(source, data)
    if not allowed(source) then return { ok = false, msg = 'You do not have access to gang intel.' } end
    if type(source) ~= 'number' then return { ok = false, msg = 'Raids can only be started in-game.' } end
    local id = idOf(data)
    if not id then return { ok = false, msg = 'Unknown gang.' } end
    return call('StartGangRaid', source, id) or { ok = false, msg = 'kartik-gangs did not respond.' }
end)
