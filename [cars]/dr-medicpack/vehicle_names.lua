CreateThread(function()
    local vehicles = {
        { 'nexus_medaleutian',   'NXMEDALEUT', 'Medical Aleutian' },
        { 'nexus_medballer8',    'NXMEDBALLE', 'Medical Baller 8' },
        { 'nexus_medbuffalo4',   'NXMEDBUFF4', 'Medical Buffalo 4' },
        { 'nexus_medcaracara2',  'NXMEDCARA2', 'Medical Caracara 2' },
        { 'nexus_medcastigator', 'NXMEDCASTI', 'Medical Castigator' },
        { 'nexus_meddominator9', 'NXMEDDOMIN', 'Medical Dominator 9' },
        { 'nexus_meddoradostx',  'NXMEDDOR',   'Medical Dorado STX' },
        { 'nexus_medgranger2',   'NXMEDGRANG', 'Medical Granger 2' },
        { 'nexus_medmav',        'NXMEDMAV',   'Medical Maverick' },
        { 'nexus_medniobe',      'NXMEDNIOBE', 'Medical Niobe' },
        { 'nexus_medomnisegt',   'NXMEDOMNIS', 'Medical Omnis e-GT' },
        { 'nexus_medraiden',     'NXMEDRAIDE', 'Medical Raiden' },
        { 'nexus_medrhine',      'NXMEDRHIN',  'Medical Rhine' },
        { 'nexus_medrhinehart',  'NXMEDRHINE', 'Medical Rhinehart' },
        { 'nexus_medrocotosb',   'NXMEDROCOT', 'Medical Rocoto' },
        { 'nexus_medsentinel5',  'NXMEDSENT5', 'Medical Sentinel 5' },
        { 'nexus_medtailgater2', 'NXMEDTAILG', 'Medical Tailgater 2' },
        { 'nexus_medvigero2',    'NXMEDVIGER', 'Medical Vigero 2' },
    }

    for i = 1, #vehicles do
        local model, gameName, label = vehicles[i][1], vehicles[i][2], vehicles[i][3]
        AddTextEntry(model, label)
        AddTextEntry(gameName, label)
    end
end)
