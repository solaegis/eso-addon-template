-- SolaegisAddonTemplate - SavedVariables initializer helpers

local SAT = SolaegisAddonTemplate

--- Ensure the current character has a bucket under account-wide perCharacterData.
--- Product addons can store character-specific fields here; do not put these in Defaults.
function SAT.EnsureCharacterData()
    if not SAT.db then
        return nil
    end
    if not SAT.db.perCharacterData then
        SAT.db.perCharacterData = {}
    end

    local characterId = tostring(GetCurrentCharacterId())
    if not SAT.db.perCharacterData[characterId] then
        SAT.db.perCharacterData[characterId] = {
            _initialized = true,
        }
    end

    SAT.charData = SAT.db.perCharacterData[characterId]
    return SAT.charData
end
