--- @param isDoubleLocked boolean True if the handcuffs are double-locked (requires higher difficulty)
--- @param callback function Call this with true/false representing success/failure
function StartHandcuffEscapeMinigame(isDoubleLocked, callback)
    local difficulty = {'easy', 'medium', 'hard'}
    if isDoubleLocked then
        difficulty = {'medium', 'hard', 'expert'}
    end

    local success = UI.SkillCheck(difficulty, {'w', 'a', 's', 'd'})
    callback(success)
end

function StartBreakFreeMinigame(isZiptie, callback)
    local cfg = Config.Cuffs and Config.Cuffs.BreakFreeMinigame or {}
    local success = UI.SkillCheck(cfg.Difficulty or {'easy', 'medium', 'medium'}, cfg.Keys or {'w', 'a', 's', 'd'})
    callback(success)
end
