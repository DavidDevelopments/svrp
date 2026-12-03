Config.BodyScanner = {
    Enabled = true,
    Item = 'body_scanner',
    Perm = 'detection',
    Prop = 'kpj_bodyscanner',
    PropBone = 57005,
    PropOffset = vector3(0.10, 0.02, -0.01),
    PropRot = vector3(-90.0, 0.0, 0.0),
    Anim = { dict = 'cellphone@', clip = 'cellphone_text_read_base' },
    Screen = { Txd = 'kpj_bodyscanner', Txn = 'kpj_bodyscanner_screen' },
    Fallback = {
        Prop = 'prop_cs_tablet',
        PropBone = 28422,
        PropOffset = vector3(0.0, -0.03, 0.0),
        PropRot = vector3(20.0, -90.0, 0.0),
        Anim = { dict = 'amb@code_human_in_bus_passenger_idles@female@tablet@base', clip = 'base' },
    },
    Range = 3.0,
    ScanMs = 1800,
    CooldownMs = 4000,
    ResultMs = 12000,
    ThermalControl = 74,
    PutAwayControl = 194,

    CashItems = { 'money', 'cash', 'black_money', 'markedbills' },
    AmmoPrefix = 'ammo',
    DrugItems = {
        'weed_bud', 'weed_joint', 'weed_brick', 'cocaine_bag', 'coke_brick', 'meth_bag', 'meth',
        'crack_baggy', 'oxy', 'heroin', 'lsd',
    },

    NPC = { Weapon = 0.08, Drugs = 0.15, Cash = 0.35, Ammo = 0.05 },
}
