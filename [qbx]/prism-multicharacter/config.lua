Config = {}

Config.FrameWork = 'qbx' -- 'esx' | 'qb' | 'qbx'  (set this to match the customer server)
Config.IdentifierType = 'license' -- steam , discord, license
Config.Appearance = 'illenium-appearance' -- 'fivem-appearance', 'illenium-appearance', 'qb-clothing', 'skinchanger', 'crm-appearance', 'bl_appearance', 'tgiann-clothing', 'rcore_clothing', 'dx_clothing', 'karma_clothing'
Config.FreeSlots = 2 -- Free slots for each player
Config.Prefix = 'char' -- Prefix for character creation ( Only for ESX )
Config.DefaultSpawn = vec4(-1041.7906, -2745.0769, 21.3594, 331.8917) -- Default spawn for new characters
Config.LogoUrl = 'https://r2.fivemanage.com/qBYS7qJVnoSrEj9Ez5jHT/ddeev.png'
Config.UseSpawnSelector = true -- Use spawn selector for multicharacter
Config.ImageSize = 20 -- logo size for multicharacter
Config.EnableDeleteButton = true -- Enable or disable delete button
Config.UseBuckets = {
    enabled = true, -- Use buckets for multicharacter
    defaultBucket = 0, -- Default bucket for players
}

Config.CommandConfigs = {
    logout = { -- IsAllowedtoLogout checkout this function on sv_bridge.lua for adding permissions
        enabled = true, -- Enable or disable logout command
        command = 'relog', -- Command to logout
    },
    setslot = { -- IsAllowedtoSetslot checkout this function on sv_bridge.lua for adding permissions
        enabled = true, -- Enable or disable setslot command
        command ='setslot', -- Command to set slot
    }
}

Config.UsePhoneNumber = {
    enable = true,
    phone_resource = 'lb' -- gks , 'qs', 'lb', 'yseries'
}

Config.CamSettings = { -- Camera settings for multicharacter
    camCoords = vec4(912.1345, 0.7228, 111.7, 228.9722),
    camRot = vec4(0.0, 0.0, 231.9001, 0.0),
}

Config.Animations = { -- Pre defined animations for each character ( Must define coords here if u are using more character slot )
    [1] = {
        coords = vec4(-996.5760, -764.8577, 69.5091, 193.3857),
        anim = {
            dict = 'timetable@ron@ig_3_couch',
            clip = 'base',
        },
        CameraCoordOffset = vec3(0.0, 0.0, 0.0),
        FocusCoordOffset = vec3(0.0, 0.0, 0.0),
    },
    [2] = {
        coords = vec4(-994.1319, -755.7526, 69.4941, 302.6772),
        anim = {
            dict = 'mini@telescope',
            clip = 'idle',
        },
        CameraCoordOffset = vec3(-3.0, 3.0, 0.0),
        FocusCoordOffset = vec3(0.0, 0.0, 0.0),
    },
    [3] = { -- Character 1 Animation
        coords = vec4(-997.5423, -755.2741, 70.2000, 177.8425),
        anim = {
            dict = 'anim@amb@nightclub@lazlow@lo_sofa@',
            clip = 'lowsofa_base_laz',
        },
        CameraCoordOffset = vec3(0.0, 0.0, -0.5),
        FocusCoordOffset = vec3(0.0, 0.0, -0.7),
    },
    [4] = {
        coords = vec4(-999.2, -762.0, 70.0, 183.9616),
        anim = {
            dict = 'timetable@ron@ig_3_couch',
            clip = 'base',
        },
        CameraCoordOffset = vec3(0.0, 0.0, 0.0),
        FocusCoordOffset = vec3(0.0, 0.0, 0.0),
    }
}

Config.StarterItems = { -- Starter items for new characters ( Put false if u want to disable it )
    {
        name = "id_card",
        amount = 1,
    },
    {
        name = "driver_license",
        amount = 1,
    },
}

Config.Nationalities = {
    { value = "afghan", label = "Afghan" },
    { value = "albanian", label = "Albanian" },
    { value = "algerian", label = "Algerian" },
    { value = "american", label = "American" },
    { value = "andorran", label = "Andorran" },
    { value = "angolan", label = "Angolan" },
    { value = "argentine", label = "Argentine" },
    { value = "armenian", label = "Armenian" },
    { value = "australian", label = "Australian" },
    { value = "austrian", label = "Austrian" },
    { value = "azerbaijani", label = "Azerbaijani" },
    { value = "bahamian", label = "Bahamian" },
    { value = "bahraini", label = "Bahraini" },
    { value = "bangladeshi", label = "Bangladeshi" },
    { value = "barbadian", label = "Barbadian" },
    { value = "belarusian", label = "Belarusian" },
    { value = "belgian", label = "Belgian" },
    { value = "belizean", label = "Belizean" },
    { value = "beninese", label = "Beninese" },
    { value = "bhutanese", label = "Bhutanese" },
    { value = "bolivian", label = "Bolivian" },
    { value = "bosnian", label = "Bosnian" },
    { value = "brazilian", label = "Brazilian" },
    { value = "british", label = "British" },
    { value = "bruneian", label = "Bruneian" },
    { value = "bulgarian", label = "Bulgarian" },
    { value = "burkinabe", label = "Burkinabe" },
    { value = "burmese", label = "Burmese" },
    { value = "burundian", label = "Burundian" },
    { value = "cambodian", label = "Cambodian" },
    { value = "cameroonian", label = "Cameroonian" },
    { value = "canadian", label = "Canadian" },
    { value = "cape_verdean", label = "Cape Verdean" },
    { value = "chadian", label = "Chadian" },
    { value = "chilean", label = "Chilean" },
    { value = "chinese", label = "Chinese" },
    { value = "colombian", label = "Colombian" },
    { value = "comoran", label = "Comoran" },
    { value = "congolese", label = "Congolese" },
    { value = "costa_rican", label = "Costa Rican" },
    { value = "croatian", label = "Croatian" },
    { value = "cuban", label = "Cuban" },
    { value = "cypriot", label = "Cypriot" },
    { value = "czech", label = "Czech" },
    { value = "danish", label = "Danish" },
    { value = "djiboutian", label = "Djiboutian" },
    { value = "dominican", label = "Dominican" },
    { value = "dutch", label = "Dutch" },
    { value = "ecuadorian", label = "Ecuadorian" },
    { value = "egyptian", label = "Egyptian" },
    { value = "emirati", label = "Emirati" },
    { value = "equatorial_guinean", label = "Equatorial Guinean" },
    { value = "eritrean", label = "Eritrean" },
    { value = "estonian", label = "Estonian" },
    { value = "ethiopian", label = "Ethiopian" },
    { value = "fijian", label = "Fijian" },
    { value = "filipino", label = "Filipino" },
    { value = "finnish", label = "Finnish" },
    { value = "french", label = "French" },
    { value = "gabonese", label = "Gabonese" },
    { value = "gambian", label = "Gambian" },
    { value = "georgian", label = "Georgian" },
    { value = "german", label = "German" },
    { value = "ghanaian", label = "Ghanaian" },
    { value = "greek", label = "Greek" },
    { value = "grenadian", label = "Grenadian" },
    { value = "guatemalan", label = "Guatemalan" },
    { value = "guinean", label = "Guinean" },
    { value = "guyanese", label = "Guyanese" },
    { value = "haitian", label = "Haitian" },
    { value = "honduran", label = "Honduran" },
    { value = "hungarian", label = "Hungarian" },
    { value = "icelandic", label = "Icelandic" },
    { value = "indian", label = "Indian" },
    { value = "indonesian", label = "Indonesian" },
    { value = "iranian", label = "Iranian" },
    { value = "iraqi", label = "Iraqi" },
    { value = "irish", label = "Irish" },
    { value = "israeli", label = "Israeli" },
    { value = "italian", label = "Italian" },
    { value = "ivorian", label = "Ivorian" },
    { value = "jamaican", label = "Jamaican" },
    { value = "japanese", label = "Japanese" },
    { value = "jordanian", label = "Jordanian" },
    { value = "kazakh", label = "Kazakh" },
    { value = "kenyan", label = "Kenyan" },
    { value = "korean", label = "Korean" },
    { value = "kuwaiti", label = "Kuwaiti" },
    { value = "kyrgyz", label = "Kyrgyz" },
    { value = "laotian", label = "Laotian" },
    { value = "latvian", label = "Latvian" },
    { value = "lebanese", label = "Lebanese" },
    { value = "liberian", label = "Liberian" },
    { value = "libyan", label = "Libyan" },
    { value = "liechtensteiner", label = "Liechtensteiner" },
    { value = "lithuanian", label = "Lithuanian" },
    { value = "luxembourgish", label = "Luxembourgish" },
    { value = "macedonian", label = "Macedonian" },
    { value = "malagasy", label = "Malagasy" },
    { value = "malawian", label = "Malawian" },
    { value = "malaysian", label = "Malaysian" },
    { value = "maldivian", label = "Maldivian" },
    { value = "malian", label = "Malian" },
    { value = "maltese", label = "Maltese" },
    { value = "mauritanian", label = "Mauritanian" },
    { value = "mauritian", label = "Mauritian" },
    { value = "mexican", label = "Mexican" },
    { value = "moldovan", label = "Moldovan" },
    { value = "monacan", label = "Monacan" },
    { value = "mongolian", label = "Mongolian" },
    { value = "moroccan", label = "Moroccan" },
    { value = "mozambican", label = "Mozambican" },
    { value = "namibian", label = "Namibian" },
    { value = "nepalese", label = "Nepalese" },
    { value = "new_zealander", label = "New Zealander" },
    { value = "nicaraguan", label = "Nicaraguan" },
    { value = "nigerian", label = "Nigerian" },
    { value = "norwegian", label = "Norwegian" },
    { value = "omani", label = "Omani" },
    { value = "pakistani", label = "Pakistani" },
    { value = "panamanian", label = "Panamanian" },
    { value = "papua_new_guinean", label = "Papua New Guinean" },
    { value = "paraguayan", label = "Paraguayan" },
    { value = "peruvian", label = "Peruvian" },
    { value = "polish", label = "Polish" },
    { value = "portuguese", label = "Portuguese" },
    { value = "qatari", label = "Qatari" },
    { value = "romanian", label = "Romanian" },
    { value = "russian", label = "Russian" },
    { value = "rwandan", label = "Rwandan" },
    { value = "salvadoran", label = "Salvadoran" },
    { value = "samoan", label = "Samoan" },
    { value = "saudi", label = "Saudi" },
    { value = "senegalese", label = "Senegalese" },
    { value = "serbian", label = "Serbian" },
    { value = "seychellois", label = "Seychellois" },
    { value = "sierra_leonean", label = "Sierra Leonean" },
    { value = "singaporean", label = "Singaporean" },
    { value = "slovak", label = "Slovak" },
    { value = "slovenian", label = "Slovenian" },
    { value = "somali", label = "Somali" },
    { value = "south_african", label = "South African" },
    { value = "spanish", label = "Spanish" },
    { value = "sri_lankan", label = "Sri Lankan" },
    { value = "sudanese", label = "Sudanese" },
    { value = "surinamese", label = "Surinamese" },
    { value = "swazi", label = "Swazi" },
    { value = "swedish", label = "Swedish" },
    { value = "swiss", label = "Swiss" },
    { value = "syrian", label = "Syrian" },
    { value = "taiwanese", label = "Taiwanese" },
    { value = "tajik", label = "Tajik" },
    { value = "tanzanian", label = "Tanzanian" },
    { value = "thai", label = "Thai" },
    { value = "togolese", label = "Togolese" },
    { value = "tongan", label = "Tongan" },
    { value = "trinidadian", label = "Trinidadian" },
    { value = "tunisian", label = "Tunisian" },
    { value = "turkish", label = "Turkish" },
    { value = "turkmen", label = "Turkmen" },
    { value = "ugandan", label = "Ugandan" },
    { value = "ukrainian", label = "Ukrainian" },
    { value = "uruguayan", label = "Uruguayan" },
    { value = "uzbek", label = "Uzbek" },
    { value = "venezuelan", label = "Venezuelan" },
    { value = "vietnamese", label = "Vietnamese" },
    { value = "yemeni", label = "Yemeni" },
    { value = "zambian", label = "Zambian" },
    { value = "zimbabwean", label = "Zimbabwean" },
}

Config.Customization = {
    texts = {
        title_1 = 'IDENTITY',
        title_2 = 'CREATOR',
        creation_description = 'Please fill in the following information to the government.',
        input_firstName = 'First Name',
        firstName_placeholder = 'Enter a first name...',
        input_lastName = 'Last Name',
        secondName_placeholder = 'Enter a second name...',
        input_gender = 'Gender',
        gender_placeholder = 'Enter a gender...',
        male = 'Male',
        female = 'Female',
        input_dob = 'Date of Birth',
        nationality = 'Nationality',
        search_nationality = 'Search nationality...',
        nationality_label = 'Select nationality...',
        nationality_error = 'No nationality found.',
        charactercount_header = 'CHARACTER',
        charactercount_description = 'Lorem ipsum dolor sit amet consectetur. Dolor integer a sit senectus vestibulum et tempor consequat odio.',
        char_details_header = 'DETAILS',
        details_sex = 'SEX',
        details_cash = 'CASH',
        details_bank = 'BANK',
        details_age = 'AGE',
        details_job = 'JOB',
        details_phone = 'PHONE',
        delete_title = 'DELETE',
        delete_subtitle = 'CHARACTER',
        delete_description = 'Lorem ipsum dolor sit amet consectetur. Quisque pellentesque elementum amet netus.',
        currency = '$'
    },
    theme = {
        primaryColor = '#BEEE11'
    }
}