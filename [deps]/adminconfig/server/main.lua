local function findEntry(list, id)
    for i = 1, #list do if list[i].id == id then return list[i] end end
end
local function hex(value, fallback)
    local clean = type(value) == 'string' and value:gsub('^#', ''):upper() or ''
    return clean:match('^%x%x%x%x%x%x$') and clean or fallback
end
local function readActive()
    local currency = findEntry(Config.Currencies, GetConvar('adminconfig:currency', Config.Defaults.currency)) or Config.Currencies[1]
    return {
        language = (findEntry(Config.Languages, GetConvar('adminconfig:language', 'en')) or {id='en'}).id,
        currency = currency.id, serverName = GetConvar('adminconfig:serverName', Config.Defaults.serverName),
        accent = hex(GetConvar('adminconfig:accent', ''), Config.Defaults.accent),
        secondary = hex(GetConvar('adminconfig:secondary', ''), Config.Defaults.secondary),
    }
end
local active = readActive()
local pending = active
local saving = false
local lastSave = {}
local function allowed(src)
    if IsPlayerAceAllowed(src, 'adminconfig.manage') or IsPlayerAceAllowed(src, 'command') or IsPlayerAceAllowed(src, 'admin') then return true end
    local license = GetPlayerIdentifierByType(src, 'license')
    if license then for _, value in ipairs(Config.Licenses) do if value == license then return true end end end
    return false
end
-- Resource files remain writable inside FiveM's filesystem sandbox.
-- server.cfg executes this file before starting resources on a full restart.
local settingsFile = 'settings.cfg'
local function readSettingsFile()
    return LoadResourceFile(GetCurrentResourceName(), settingsFile)
end
local settingKeys = {
    'qb_locale','ox:locale','qs:locale','karma-clothing-v:locale','adminconfig:language',
    'adminconfig:currency','adminconfig:currencySymbol','adminconfig:numberLocale',
    'adminconfig:serverName','adminconfig:accent','adminconfig:secondary','sv_hostname',
}
-- A resource restart must still show preferences staged for the next full restart.
do
    local cfg=readSettingsFile()
    local block=cfg and cfg:match('# BEGIN ADMINCONFIG(.-)# END ADMINCONFIG')
    if block then
        local staged={}
        for _,key in ipairs({'language','currency','serverName','accent','secondary'}) do
            staged[key]=block:match('setr adminconfig:'..key..' "([^"\n]*)"')
        end
        if findEntry(Config.Languages,staged.language) and findEntry(Config.Currencies,staged.currency)
            and staged.serverName and hex(staged.accent) and hex(staged.secondary) then
            local different=false
            for k,v in pairs(staged)do if active[k]~=v then different=true end end
            if different then pending=staged end
        end
    end
end
local function configBlock(settings, currency)
    local lines = {'# BEGIN ADMINCONFIG', '# Saved preferences take effect on the next full server restart.'}
    local values = {
        qb_locale=settings.language, ['ox:locale']=settings.language, ['qs:locale']=settings.language,
        ['karma-clothing-v:locale']=settings.language, ['adminconfig:language']=settings.language,
        ['adminconfig:currency']=currency.id, ['adminconfig:currencySymbol']=currency.symbol,
        ['adminconfig:numberLocale']=currency.locale, ['adminconfig:serverName']=settings.serverName,
        ['adminconfig:accent']=settings.accent, ['adminconfig:secondary']=settings.secondary,
    }
    for _, key in ipairs(settingKeys) do
        if key ~= 'sv_hostname' then lines[#lines+1]=('setr %s "%s"'):format(key, values[key]) end
    end
    lines[#lines+1]=('sv_hostname "%s"'):format(settings.serverName)
    lines[#lines+1]='# END ADMINCONFIG'
    return table.concat(lines, '\n')
end
local function writeConfig(settings, currency)
    local resource = GetCurrentResourceName()
    local original = readSettingsFile()
    local text = configBlock(settings, currency) .. '\n'
    if original then
        local backedUp = SaveResourceFile(resource, settingsFile .. '.previous', original, -1)
        if not backedUp or LoadResourceFile(resource, settingsFile .. '.previous') ~= original then
            return false, 'Could not back up the saved server settings.'
        end
    end
    local saved = SaveResourceFile(resource, settingsFile, text, -1)
    if not saved or readSettingsFile() ~= text then
        if original then SaveResourceFile(resource, settingsFile, original, -1) end
        return false, 'Could not save server settings. Check the adminconfig resource folder permissions.'
    end
    return true
end
local function payload(settings)
    local currency = findEntry(Config.Currencies, settings.currency) or Config.Currencies[1]
    return { accent='#'..settings.accent, secondary='#'..settings.secondary,
        language=settings.language, currency=currency.symbol, currencyCode=currency.id,
        numberLocale=currency.locale, serverName=settings.serverName, schemaVersion=2 }
end
-- Generated only at startup. Saving preferences never changes the running city.
local saved = SaveResourceFile(GetCurrentResourceName(), 'web/runtime.json', json.encode(payload(active)), -1)
if not saved then print('[adminconfig] ERROR: Could not write the active UI settings snapshot.') end
GlobalState.adminconfig = payload(active)

RegisterNetEvent('adminconfig:request', function()
    local src=source
    if not allowed(src) then TriggerClientEvent('adminconfig:denied',src); return end
    TriggerClientEvent('adminconfig:open', src, {settings=pending,active=active,
        pendingRestart=pending~=active,languages=Config.Languages,currencies=Config.Currencies})
end)
RegisterNetEvent('adminconfig:save', function(input)
    local src=source
    if not allowed(src) or type(input)~='table' then return end
    local now=GetGameTimer()
    if saving or (lastSave[src] and now-lastSave[src]<1000) then TriggerClientEvent('adminconfig:result',src,false,'Please wait a moment before saving again.'); return end
    lastSave[src]=now
    local language=findEntry(Config.Languages,input.language)
    local currency=findEntry(Config.Currencies,input.currency)
    local name=type(input.serverName)=='string' and input.serverName:match('^%s*(.-)%s*$') or ''
    local settings={language=language and language.id,currency=currency and currency.id,
        serverName=name,accent=hex(input.accent),secondary=hex(input.secondary)}
    if not language or not currency or not settings.accent or not settings.secondary or #name<2 or #name>48
        or name:find('%c') or name:find('["\\;]') then
        TriggerClientEvent('adminconfig:result',src,false,'Check the language, currency, hex colors and server name.'); return
    end
    saving=true
    local success, ok, err=pcall(writeConfig,settings,currency)
    saving=false
    if not success or not ok then
        TriggerClientEvent('adminconfig:result',src,false,tostring(success and err or ok)); return
    end
    pending=settings
    TriggerClientEvent('adminconfig:result',src,true,'Saved for the next full server restart. The running city has not changed.')
end)
AddEventHandler('playerDropped',function() lastSave[source]=nil end)
exports('text',function(key) return Phrase(key) end)
exports('GetSettings',function() return payload(active) end)
