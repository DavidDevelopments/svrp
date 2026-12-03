local radioResource = nil
if GetResourceState('cs_walkietalkie') == "started" then
    radioResource = 'cs_walkietalkie'
elseif GetResourceState('zerio-radio') == "started" then
    radioResource = 'zerio-radio'
elseif GetResourceState('mm_radio') == "started" then
    radioResource = 'mm_radio'
elseif GetResourceState('scully_radio') == "started" then
    radioResource = 'scully_radio'
elseif GetResourceState('stRadio') == "started" then
    radioResource = 'stRadio'
elseif GetResourceState('pma-voice') == "started" then
    radioResource = 'pma-voice'
end

if radioResource then
    print("^2[MDT Bridge]^7 Detected Radio: ^5" .. radioResource .. "^7")
end

local function joinRadio(radioNumber)
    radioNumber = tonumber(radioNumber)
    if not radioNumber or radioNumber < 0 then return end

    if GetResourceState('cs_walkietalkie') == "started" then
        exports["cs_walkietalkie"]:joinRadio(radioNumber)
    elseif GetResourceState('zerio-radio') == "started" then
        exports["zerio-radio"]:ChangeChannel(radioNumber)
    elseif GetResourceState('mm_radio') == "started" then
        exports["mm_radio"]:JoinRadio(radioNumber)
    elseif GetResourceState('scully_radio') == "started" then
        TriggerEvent("scully_radio:joinChannel", radioNumber)
    elseif GetResourceState('stRadio') == "started" then
        exports['stRadio']:setnoRangeChannel(radioNumber)
    else
        if GetResourceState('pma-voice') == "started" then
            exports['pma-voice']:setRadioChannel(radioNumber)
            exports['pma-voice']:setVoiceProperty('radioEnabled', true)
        else
            print("No radio resource found to join the channel.")
        end
    end
end

local function leaveRadio()
    if GetResourceState('cs_walkietalkie') == "started" then
        exports["cs_walkietalkie"]:joinRadio(0)
    elseif GetResourceState('zerio-radio') == "started" then
        exports["zerio-radio"]:ChangeChannel(0)
    elseif GetResourceState('mm_radio') == "started" then
        exports["mm_radio"]:LeaveRadio()
    elseif GetResourceState('scully_radio') == "started" then
        TriggerEvent("scully_radio:leaveChannel")
    elseif GetResourceState('stRadio') == "started" then
        exports['stRadio']:setnoRangeChannel(0)
    else
        if GetResourceState('pma-voice') == "started" then
            exports['pma-voice']:setRadioChannel(0)
            exports['pma-voice']:setVoiceProperty('radioEnabled', false)
        else
            print("No radio resource found to leave the channel.")
        end
    end
end

local function getRadio()
    if GetResourceState('cs_walkietalkie') == "started" then
        return exports["cs_walkietalkie"]:getRadioChannel() or 0
    elseif GetResourceState('zerio-radio') == "started" then
        return exports["zerio-radio"]:GetPlayerRadioChannel() or 0
    elseif GetResourceState('mm_radio') == "started" then
        return exports["mm_radio"]:GetChannel() or 0
    elseif GetResourceState('scully_radio') == "started" then
        -- This usually requires a callback or state variable, pma-voice fallback is safer
        return exports['pma-voice']:getRadioChannel(GetPlayerServerId(PlayerId())) or 0
    elseif GetResourceState('stRadio') == "started" then
        return exports['stRadio']:getChannel() or 0
    else
        if GetResourceState('pma-voice') == "started" then
            return exports['pma-voice']:getRadioChannel(GetPlayerServerId(PlayerId())) or 0
        end
    end
    return 0
end

exports('getRadio', getRadio)

RegisterNetEvent("kartik-mdt:client:updateRadioChannel", function(radioNumber, isJoin)
    if isJoin then
        joinRadio(radioNumber)
    else
        leaveRadio()
    end
end)