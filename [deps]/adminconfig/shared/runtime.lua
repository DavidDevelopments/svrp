-- Read startup convars and select a locale that is actually shipped by this resource.
function AdminConfigLanguage(fallback, available, aliases)
    local requested=GetConvar('adminconfig:language','en'):lower()
    local function pick(value)
        if type(value)~='string' then return end
        local key=value:lower()
        key=aliases and aliases[key] or key
        for _, candidate in ipairs(available or {}) do
            if candidate:lower()==key:lower() then return candidate end
        end
    end
    return pick(requested) or pick(requested:match('^[^-]+')) or pick('en') or fallback
end
function AdminConfigAccent(fallback)
    local value=GetConvar('adminconfig:accent','')
    return value:match('^%x%x%x%x%x%x$') and ('#'..value) or fallback
end

local cityTextLanguage, cityTextPack, cityTemplates
local textMemo,textMemoSize={},0
local function normalize(value)
    return value:gsub('\194\160',' '):gsub('’',"'"):gsub('‘',"'"):gsub('…','...'):gsub('%s+',' '):match('^%s*(.-)%s*$')
end
local function escapePattern(value)
    local escaped=value:gsub('([%(%)%.%%%+%-%*%?%[%]%^%$])','%%%1')
    return (escaped:gsub('%a',function(c)return '['..c:lower()..c:upper()..']' end))
end
local function loadCityText()
    local language=GetConvar('adminconfig:language','en'):lower()
    if language==cityTextLanguage then return language end
    cityTextLanguage,cityTextPack,cityTemplates=language,{},{}
    textMemo,textMemoSize={},0
    if language=='en' then return language end
    local raw=LoadResourceFile('adminconfig','web/phrases/'..language..'.json')
    local ok,decoded=pcall(json.decode,raw or '{}')
    if not ok or type(decoded)~='table' then return language end
    for key,value in pairs(decoded) do
        if type(key)=='string' and type(value)=='string' then
            local source=normalize(key)
            cityTextPack[source:lower()]=value
            local parts,tokens,last={}, {},1
            for first,token,after in source:gmatch('()('..'%%[-+ #0]*%d*%.?%d*[sdfiu]'..')()') do
                parts[#parts+1]=escapePattern(source:sub(last,first-1))
                parts[#parts+1]=token:sub(-1)=='s' and '(.-)' or '([%d%.,%+%-]+)'
                tokens[#tokens+1]=token;last=after
            end
            if #tokens>0 and #tokens<=8 then
                local translatedCount=0
                value:gsub('%%[-+ #0]*%d*%.?%d*[sdfiu]',function()translatedCount=translatedCount+1 end)
                if translatedCount==#tokens then
                    parts[#parts+1]=escapePattern(source:sub(last))
                    cityTemplates[#cityTemplates+1]={pattern='^'..table.concat(parts)..'$',value=value,
                        prefix=source:sub(1,(source:find('%%') or 1)-1):lower(),weight=#source-#tokens*2}
                end
            end
        end
    end
    table.sort(cityTemplates,function(a,b)return a.weight>b.weight end)
end
function AdminConfigText(value)
    if type(value)~='string' or loadCityText()=='en' then return value end
    if textMemo[value] then return textMemo[value] end
    local core=normalize(value)
    local translated=cityTextPack[core:lower()]
    if not translated then
        local lower=core:lower()
        for _,row in ipairs(cityTemplates) do
            if row.prefix~='' and lower:sub(1,#row.prefix)==row.prefix then
                -- Match casing against the original string so names and values keep their spelling.
                local captures={core:match(row.pattern)}
                if #captures>0 then
                    local n=0
                    translated=row.value:gsub('%%[-+ #0]*%d*%.?%d*[sdfiu]',function()
                        n=n+1;return captures[n]
                    end)
                    break
                end
            end
        end
    end
    local result=translated and ((value:match('^%s*') or '')..translated..(value:match('%s*$') or '')) or value
    if textMemoSize>=4096 then textMemo,textMemoSize={},0 end
    textMemo[value]=result;textMemoSize=textMemoSize+1
    return result
end
function AdminConfigSecondary(fallback)
    local value=GetConvar('adminconfig:secondary','')
    return value:match('^%x%x%x%x%x%x$') and ('#'..value) or fallback
end

-- Localize at native display boundaries, never identifiers, coordinates, or database values.
if not IsDuplicityVersion() then
    for _, name in ipairs({'AddTextComponentString','AddTextComponentSubstringPlayerName',
        'AddTextComponentScaleform','AddTextComponentSubstringWebsite'}) do
        local original = _G[name]
        if type(original) == 'function' then
            _G[name] = function(text, ...)
                return original(AdminConfigText(text), ...)
            end
        end
    end
    local entry = AddTextEntry
    if type(entry) == 'function' then
        AddTextEntry = function(key, text) return entry(key, AdminConfigText(text)) end
    end
    -- Do not intercept chat:addMessage: players' chat and names must remain verbatim.
end

-- Locale dictionaries contain display strings; copy them so consumers retain original keys.
function AdminConfigLocaleTable(value)
    if type(value)=='string' then return AdminConfigText(value) end
    if type(value)~='table' then return value end
    local result={}
    for key,child in pairs(value) do result[key]=AdminConfigLocaleTable(child) end
    return result
end
-- Suggestions expose help text, while command names and parameter identifiers stay unchanged.
do
    local original=TriggerEvent
    TriggerEvent=function(name,...)
        if name=='chat:addSuggestion' then
            local args=table.pack(...)
            args[2]=AdminConfigText(args[2])
            if type(args[3])=='table' then
                local params={}
                for i,param in ipairs(args[3]) do
                    local row={};for key,value in pairs(param) do row[key]=value end
                    row.help=AdminConfigText(row.help);params[i]=row
                end
                args[3]=params
            end
            return original(name,table.unpack(args,1,args.n))
        end
        return original(name,...)
    end
end

if not IsDuplicityVersion() and type(CreateDui)=='function' then
    local create,destroy=CreateDui,DestroyDui
    local tracked={}
    local function snapshot()
        return json.encode({action='adminconfig:theme',
            accent=AdminConfigAccent('#00F8B9'),secondary=AdminConfigSecondary('#3FE5FC'),
            language=GetConvar('adminconfig:language','en'),currency=GetConvar('adminconfig:currencySymbol','$'),
            currencyCode=GetConvar('adminconfig:currency','USD'),numberLocale=GetConvar('adminconfig:numberLocale','en-US'),
            serverName=GetConvar('adminconfig:serverName','Dracula V7')})
    end
    CreateDui=function(url,...)
        local handle=create(url,...)
        if handle and type(url)=='string' and url:match('^https?://cfx%-nui%-') then
            local token={};tracked[handle]=token
            CreateThread(function()
                local deadline=GetGameTimer()+10000
                while tracked[handle]==token and not IsDuiAvailable(handle) and GetGameTimer()<deadline do Wait(50) end
                -- A finite handshake covers browser startup without keeping a polling thread alive.
                for _,delay in ipairs({100,500,1500}) do
                    Wait(delay)
                    if tracked[handle]~=token or not IsDuiAvailable(handle) then return end
                    SendDuiMessage(handle,snapshot())
                end
            end)
        end
        return handle
    end
    DestroyDui=function(handle,...)
        tracked[handle]=nil
        return destroy(handle,...)
    end
    AddEventHandler('onResourceStop',function(name)
        if name==GetCurrentResourceName() then tracked={} end
    end)
end

if not IsDuplicityVersion() and type(RegisterKeyMapping)=='function' then
    local register=RegisterKeyMapping
    RegisterKeyMapping=function(command,description,...)
        return register(command,AdminConfigText(description),...)
    end
end

if not IsDuplicityVersion() then
    local roles={['0:248:185']='accent',['0:255:204']='accent',['17:207:200']='accent',
        ['63:229:252']='secondary',['66:225:231']='secondary',['53:219:242']='secondary',
        ['172:214:245']='secondary',['169:215:251']='secondary'}
    local colors={}
    local function color(r,g,b)
        local role=roles[tostring(r)..':'..tostring(g)..':'..tostring(b)]
        if not role then return r,g,b end
        local hex=role=='accent' and AdminConfigAccent('#00F8B9') or AdminConfigSecondary('#3FE5FC')
        if not colors[hex] then colors[hex]={tonumber(hex:sub(2,3),16),tonumber(hex:sub(4,5),16),tonumber(hex:sub(6,7),16)} end
        return table.unpack(colors[hex])
    end
    for _,name in ipairs({'SetTextColour','SetTextColor'}) do
        local original=_G[name]
        if type(original)=='function' then
            _G[name]=function(r,g,b,a,...) local nr,ng,nb=color(r,g,b);return original(nr,ng,nb,a,...) end
        end
    end
    local rect=DrawRect
    if type(rect)=='function' then
        DrawRect=function(x,y,w,h,r,g,b,a,...)
            local nr,ng,nb=color(r,g,b);return rect(x,y,w,h,nr,ng,nb,a,...)
        end
    end
end
