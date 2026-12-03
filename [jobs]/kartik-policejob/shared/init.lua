lib.locale()

function detectCore(coreName)
    local resourceCount = GetNumResources()
    for i = 0, resourceCount - 1 do
        local resourceName = GetResourceByFindIndex(i)
        if resourceName == coreName and GetResourceState(resourceName) == "started" then
            print("^2[PoliceJob Bridge]^7 Detected Framework: ^5" .. coreName .. "^7")
            return true
        end
    end
    return false
end

function cleanPlate(plate)
    if not plate then return nil end
    return string.gsub(plate, "%s+", ""):upper()
end

OwnershipCache = {}
PlateCache = {}

