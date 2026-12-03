if (GetResourceState('kartik-evidence') ~= "started") then return end

function GetEvidenceStashId(identifier)
    if identifier then
        return "kartik_evidence_"..identifier
    end
    return "unknown"
end