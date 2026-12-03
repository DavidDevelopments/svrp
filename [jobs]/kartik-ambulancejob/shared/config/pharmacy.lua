--[[ Pharmacy stock and prescriptions ]]
Config = Config or {}

-- Over the counter medication sold at pharmacies without a prescription
Config.Pharmacy = {
    otc = {
        { item = 'paracetamol', price = 25 },
        { item = 'ibuprofen', price = 25 },
        { item = 'antihistamine', price = 40 },
        { item = 'cough_syrup', price = 35 },
        { item = 'electrolytes', price = 15 },
        { item = 'glucose_gel', price = 30 },
        { item = 'melatonin', price = 20 },
        { item = 'aspirin', price = 15 },
        { item = 'thermal_blanket', price = 40 },
        { item = 'bandage', price = 20 },
        { item = 'ice_pack', price = 15 },
        { item = 'first_aid_kit', price = 250 },
    },
}

Config.Prescriptions = {
    maxQuantity = 10,
    maxRefills = 5,
    maxDays = 60,       -- how long a prescription stays valid
    defaultDays = 14,
    maxItems = 6,       -- medications on one prescription
    paperItem = 'prescription', -- paper handed over on issue, use it to read the prescription (false = none)
    account = 'bank',
    toSociety = true,
    priceMultiplier = 1.0, -- prescription price per unit = medication fee x this
}
