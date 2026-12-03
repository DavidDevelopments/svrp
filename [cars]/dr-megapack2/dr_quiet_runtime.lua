-- Dracula quiet startup: routine script output is suppressed; diagnostics remain visible.
-- Loaded before resource scripts on both client and server. Does not change HTTP or gameplay.
if not rawget(_G, '__drQuietRuntime') then
    _G.__drQuietRuntime = true
    local terms = {'error', 'fail', 'exception', 'invalid', 'traceback', 'not found',
        'missing', 'unable', 'cannot', 'could not', 'timed out', 'timeout',
        'denied', 'refused', 'fatal', 'corrupt', 'does not exist', 'not started'}
    local function diagnostic(...)
        for i = 1, select('#', ...) do
            local value = select(i, ...)
            if type(value) == 'string' then
                value = value:lower()
                if value:find('[debug', 1, true) or value:find('/status]', 1, true) then return false end
                for j = 1, #terms do
                    if value:find(terms[j], 1, true) then return true end
                end
            end
        end
        return false
    end
    local originalPrint = print
    print = function(...)
        if diagnostic(...) then return originalPrint(...) end
    end
    if Citizen and Citizen.Trace then
        local originalTrace = Citizen.Trace
        Citizen.Trace = function(...)
            if diagnostic(...) then return originalTrace(...) end
        end
    end
end
