function Notify(msg, type)
    if Config.Notify == 'ox' then
        if type == nil then type = 'inform' end
        lib.notify({ description = msg, type = type })
    elseif Config.Notify == 'qb' then
        TriggerEvent('QBCore:Notify', msg, type)
    end
end

function ShowTextUI(msg)
    lib.showTextUI(msg)
end

function HideTextUI()
    lib.hideTextUI()
end

function PlayEmote(identity)
    local card = Config.Identities[identity]
    if not card or not card.emote then return end
    if Config.Emotes == 'scully_emotemenu' then
        exports.scully_emotemenu:playEmoteByCommand(card.emote)
    elseif Config.Emotes == 'rpemotes' then
        exports["rpemotes"]:EmoteCommandStart(card.emote)
    elseif Config.Emotes == 'dpemotes' then
        ExecuteCommand('e '..card.emote)
    end
end

function CancelEmote()
    if Config.Emotes == 'scully_emotemenu' then
        exports.scully_emotemenu:cancelEmote()
    elseif Config.Emotes == 'rpemotes' then
        exports["rpemotes"]:EmoteCancel(true)
    elseif Config.Emotes == 'dpemotes' then
        ExecuteCommand('e c')
    end
end

function DisableControls()
    CreateThread(function()
        while LocalPlayer.state.cad_identity do
            Wait(8)
            DisablePlayerFiring(PlayerId(), true)
            DisableControlAction(0, 199, true) -- Disable pause menu
            DisableControlAction(0, 200, true) -- Disable pause menu
            if IsControlJustPressed(0, 202) or IsControlJustPressed(0, 177) then
                exports['cad-identity']:closeIdentity()
            end
        end
    end)
end

RegisterNetEvent('cad-identity:onIdentityOpen', function(identityInfo, identity, playEmote)
    if playEmote then PlayEmote(identity) end
    DisableControls()
end)

RegisterNetEvent('cad-identity:onIdentityClose', function(identityInfo, identity, playEmote)
    CancelEmote()
end)

CreateThread(function()
    for _, data in pairs(Config.Blips) do
        local blip = AddBlipForCoord(data.coords.x, data.coords.y, data.coords.z)
		SetBlipAsShortRange(blip, true)
		SetBlipSprite(blip, data.sprite)
		SetBlipColour(blip, data.color)
		SetBlipScale(blip, 0.7)
		SetBlipDisplay(blip, 6)
		BeginTextCommandSetBlipName('STRING')
		AddTextComponentSubstringPlayerName(data.label)
		EndTextCommandSetBlipName(blip)
    end
end)

CreateThread(function()
    local function hasAccess(data)
        if data.jobs then
            return lib.table.contains(data.jobs, GetJob()) or false
        end
        if data.license then
            return HasLicense(data.license) or false
        end
        return true
    end
    if Config.Target == 'ox' then
        local options = {}
        for card, _data in pairs(Config.Identities) do
            if _data.showInList then
                options[#options+1] = {
                    label = _data.label,
                    icon = _data.icon,
                    canInteract = function()
                        return hasAccess(_data)
                    end,
                    onSelect = function()
                        CollectIdentity(card)
                    end
                }
            end
        end
        for _, data in pairs(Config.IdentityCollection) do
            exports.ox_target:addSphereZone({
                coords = vec3(data.coords.x, data.coords.y, data.coords.z),
                radius = data.distance or 2,
                debug = Config.Debug,
                options = options
            })
        end
    elseif Config.Target == 'qb' then
        local options = {}
        for card, _data in pairs(Config.Identities) do
            if _data.showInList then
                options[#options+1] = {
                    num = 1,
                    icon = _data.icon,
                    label = _data.label,
                    action = function()
                        CollectIdentity(card)
                    end,
                    canInteract = function()
                        return hasAccess(_data)
                    end
                }
            end
        end
        for index, data in pairs(Config.IdentityCollection) do
            exports['qb-target']:AddCircleZone("identitycollection"..index, vec3(data.coords.x, data.coords.y, data.coords.z), 2.0, {
                name = "identitycollection"..index,
                debugPoly = Config.Debug,
            }, {
                options = options,
                distance = data.distance,
            })
        end
    else
        for _, data in pairs(Config.IdentityCollection) do
            local point = lib.points.new({
                coords = vec3(data.coords.x, data.coords.y, data.coords.z),
                distance = data.distance,
            })
            function point:onEnter()
                ShowTextUI(Config.Language.collect_idcard)
            end
            function point:onExit()
                HideTextUI()
            end
            function point:nearby()
                if IsControlJustReleased(0, 46) then
                    local options = {}
                    for card, _data in pairs(Config.Identities) do
                        if hasAccess(_data) and _data.showInList then
                            options[#options+1] = {
                                title = _data.label,
                                icon = _data.icon,
                                onSelect = function()
                                    CollectIdentity(card)
                                end
                            }
                        end
                    end
                    lib.registerContext({
                        id = 'collect_idcard',
                        title = 'Get Identification',
                        options = options
                    })
                    lib.showContext('collect_idcard')
                end
            end
        end
    end
end)

lib.callback.register('cad-identity:requestDetails', function(defaultIdentity)
    local nationalities = {
        'Afghan','Albanian','Algerian','American','Andorran','Angolan','Antiguan','Argentinean','Armenian','Aruban',
        'Australian','Austrian','Azerbaijani','Bahamian','Bahraini','Bangladeshi','Barbadian','Barbudans','Belarusian','Belgian',
        'Belizean','Beninese','Bermudian','Bhutanese','Bolivian','Bosnian','Brazilian','British','Bruneian','Bulgarian',
        'Burkinabe','Burmese','Burundian','Cambodian','Cameroonian','Canadian','Cape Verdean','Caymanian','Central African','Chadian',
        'Chilean','Chinese','Colombian','Comoran','Congolese','Costa Rican','Croatian','Cuban','Curaçaoan','Cypriot',
        'Czech','Danish','Djiboutian','Dominican','Dutch','East Timorese','Ecuadorean','Egyptian','Emirian','Equatorial Guinean',
        'Eritrean','Estonian','Ethiopian','Fijian','Filipino','Finnish','French','Gabonese','Gambian','Georgian',
        'German','Ghanaian','Greek','Grenadian','Guatemalan','Guinea-Bissauan','Guinean','Guyanese','Haitian','Herzegovinian',
        'Honduran','Hungarian','I-Kiribati','Icelander','Indian','Indonesian','Iranian','Iraqi','Irish','Israeli',
        'Italian','Ivorian','Jamaican','Japanese','Jordanian','Kazakhstani','Kenyan','Kittian and Nevisian','Kuwaiti','Kyrgyzstani',
        'Laotian','Latvian','Lebanese','Liberian','Libyan','Liechtensteiner','Lithuanian','Luxembourger','Macedonian','Malagasy',
        'Malawian','Malaysian','Maldivan','Malian','Maltese','Marshallese','Mauritanian','Mauritian','Mexican','Micronesian',
        'Moldovan','Monacan','Mongolian','Montenegrin','Moroccan','Mosotho','Motswana','Mozambican','Namibian','Nauruan',
        'Nepalese','New Zealander','Nicaraguan','Nigerian','Niuean','Ni-Vanuatu','Northern Mariana Islander','North Korean','Northern Irish','Norwegian',
        'Omani','Pakistani','Palauan','Palestinian','Panamanian','Papua New Guinean','Paraguayan','Peruvian','Polish','Portuguese',
        'Qatari','Romanian','Russian','Rwandan','Saint Lucian','Salvadoran','Samoan','San Marinese','Sao Tomean','Saudi',
        'Scottish','Senegalese','Serbian','Seychellois','Sierra Leonean','Singaporean','Slovakian','Slovenian','Solomon Islander','Somali',
        'South African','South Korean','South Sudanese','Spanish','Sri Lankan','Sudanese','Surinamer','Swazi','Swedish','Swiss',
        'Syrian','Taiwanese','Tajikistani','Tanzanian','Thai','Togolese','Tongan','Trinbagonian','Tunisian','Turkish',
        'Turkmenistani','Tuvaluan','Ugandan','Ukrainian','Uruguayan','Uzbekistani','Venezuelan','Vietnamese','Vincentian and Grenadinian','Wallisian',
        'Welsh','Yemenite','Zambian','Zimbabwean'
    }

    local function optionsFromList(list)
        local options = {}
        for _, value in ipairs(list) do
            options[#options + 1] = { label = value, value = value }
        end
        return options
    end

    local identityOptions = {}
    for itemName, card in pairs(Config.Identities) do
        identityOptions[#identityOptions + 1] = {
            label = card.label or itemName,
            value = itemName,
            description = ('Creates item: %s'):format(itemName)
        }
    end

    table.sort(identityOptions, function(a, b) return a.label < b.label end)

    local chosenIdentity = defaultIdentity
    if not chosenIdentity or not Config.Identities[chosenIdentity] then
        local cardInput = lib.inputDialog('Create Identity', {
            {
                type = 'select',
                label = 'Which document do you want to create?',
                description = 'Choose the card style/item. You do not need to remember item names.',
                options = identityOptions,
                searchable = true,
                required = true
            }
        }, { allowCancel = true, size = 'sm' })
        if not cardInput then return false end
        chosenIdentity = cardInput[1]
    end

    local cardConfig = Config.Identities[chosenIdentity] or {}
    local title = ('Create %s'):format(cardConfig.label or chosenIdentity)
    local inputRows = {
        { type = 'input', label = 'Person\'s first name', placeholder = 'John', required = true },
        { type = 'input', label = 'Person\'s last name', placeholder = 'Doe', required = true },
        { type = 'select', label = 'Sex shown on document', options = { { label = 'Male', value = 'M' }, { label = 'Female', value = 'F' }, { label = 'Other / Unspecified', value = 'O' } }, required = true },
        { type = 'input', label = 'Date of birth', description = 'Use the same date format your server uses, for example 01/05/1995.', placeholder = 'DD/MM/YYYY', required = true },
        { type = 'select', label = 'Nationality', description = 'Used on cards that display nationality, including Resident Visa.', options = optionsFromList(nationalities), searchable = true, default = 'Canadian' },
        { type = 'number', label = 'Height', description = 'Centimeters. Leave as-is if the card does not show height.', min = 120, max = 230, default = 170, step = 1 },
        { type = 'input', label = 'Photo URL', description = 'Optional. Leave blank to use the default profile image.', placeholder = 'https://...' },
        { type = 'input', label = 'Citizen ID / Document number', description = 'Optional. Used by ID cards and some licenses.', placeholder = 'AX12345' },
        { type = 'input', label = 'Issued date', placeholder = 'DD/MM/YYYY' },
        { type = 'input', label = 'Expiry date', placeholder = 'DD/MM/YYYY' },
    }

    if chosenIdentity == 'visa' then
        inputRows[#inputRows + 1] = { type = 'select', label = 'Resident type', options = {
            { label = 'Temporary Resident', value = 'Temporary Resident' },
            { label = 'Permanent Resident', value = 'Permanent Resident' },
            { label = 'Work Permit Holder', value = 'Work Permit Holder' },
            { label = 'Student Resident', value = 'Student Resident' },
            { label = 'Visitor Resident', value = 'Visitor Resident' },
        }, default = 'Temporary Resident' }
        inputRows[#inputRows + 1] = { type = 'input', label = 'Visa ID', description = 'Optional. Leave blank to use the citizen/document number.', placeholder = 'VSA-123456' }
    end

    if chosenIdentity == 'drivinglicense' then
        inputRows[#inputRows + 1] = { type = 'input', label = 'Driver license number', placeholder = 'DL-123456' }
        inputRows[#inputRows + 1] = { type = 'select', label = 'Driving license class', options = {
            { label = 'LMV', value = 'LMV' }, { label = 'MCWG', value = 'MCWG' }, { label = 'HMV', value = 'HMV' }
        } }
    elseif chosenIdentity == 'flyinglicense' then
        inputRows[#inputRows + 1] = { type = 'input', label = 'Pilot license number', placeholder = 'P-123456' }
        inputRows[#inputRows + 1] = { type = 'select', label = 'Pilot license class', options = {
            { label = 'PPL', value = 'PPL' }, { label = 'SPL', value = 'SPL' }, { label = 'CPL', value = 'CPL' }, { label = 'ATPL', value = 'ATPL' }
        } }
    elseif chosenIdentity == 'businesslicense' then
        inputRows[#inputRows + 1] = { type = 'input', label = 'Business license number', placeholder = 'BL-123456' }
    elseif chosenIdentity == 'weaponlicense' then
        inputRows[#inputRows + 1] = { type = 'select', label = 'Weapon license class', options = {
            { label = 'Class A', value = 'Class A' }, { label = 'Class B', value = 'Class B' }, { label = 'Class C', value = 'Class C' }
        } }
    elseif chosenIdentity == 'barlicense' or chosenIdentity == 'medicallicense' or chosenIdentity == 'medialicense' or chosenIdentity == 'coplicense' then
        inputRows[#inputRows + 1] = { type = 'input', label = 'Job title / designation', placeholder = 'Doctor, Reporter, Officer, Lawyer...' }
    elseif chosenIdentity == 'customidcard' then
        inputRows[#inputRows + 1] = { type = 'input', label = 'Custom card background URL', description = 'Only needed for custom cards.', placeholder = 'https://...' }
    end

    inputRows[#inputRows + 1] = { type = 'input', label = 'Inventory item label', description = 'Optional. This is the item name players see in inventory.', placeholder = cardConfig.label or 'Identity Card' }
    inputRows[#inputRows + 1] = { type = 'input', label = 'Inventory item image URL', description = 'Optional. Leave blank to use the normal item image.', placeholder = 'https://...' }

    local input = lib.inputDialog(title, inputRows, { allowCancel = true, size = 'md' })
    if not input then return false end

    local index = 1
    local function nextValue()
        local value = input[index]
        index = index + 1
        return value
    end

    local identity = {
        identityType = chosenIdentity,
        firstname = nextValue(),
        lastname = nextValue(),
        sex = nextValue(),
        dob = nextValue(),
        nationality = nextValue(),
        height = nextValue(),
        photo = nextValue(),
        citizenid = nextValue(),
        issued = nextValue(),
        expiry = nextValue(),
    }

    if chosenIdentity == 'visa' then
        identity.residentType = nextValue()
        identity.visaId = nextValue() or identity.citizenid
    elseif chosenIdentity == 'drivinglicense' then
        identity.driverNo = nextValue()
        identity.licenseType = nextValue()
    elseif chosenIdentity == 'flyinglicense' then
        identity.pilotNo = nextValue()
        identity.licenseType = nextValue()
    elseif chosenIdentity == 'businesslicense' then
        identity.businessNo = nextValue()
    elseif chosenIdentity == 'weaponlicense' then
        identity.weaponType = nextValue()
    elseif chosenIdentity == 'barlicense' or chosenIdentity == 'medicallicense' or chosenIdentity == 'medialicense' or chosenIdentity == 'coplicense' then
        identity.designation = nextValue()
    elseif chosenIdentity == 'customidcard' then
        identity.backgroundImage = nextValue()
    end

    identity.itemLabel = nextValue()
    identity.itemImage = nextValue()

    for key, value in pairs(identity) do
        if not value or value == '' then
            identity[key] = nil
        end
    end

    return identity
end)

RegisterCommand('identity_position', function()
   exports['cad-identity']:toggleEditMode() 
end, false)