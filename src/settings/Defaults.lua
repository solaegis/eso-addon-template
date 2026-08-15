-- SolaegisAddonTemplate - default SavedVariables

local SAT = SolaegisAddonTemplate

SAT.defaults = {
    enabled = true,
    debug = false,
    -- Reserved for optional per-character buckets (do not wipe on reset).
    perCharacterData = {},
}

--- Reset account settings to defaults, preserving perCharacterData.
function SAT.ResetSettings()
    if not SAT.db then
        return
    end

    local preserved = SAT.db.perCharacterData
    for key, value in pairs(SAT.defaults) do
        if key ~= "perCharacterData" then
            if type(value) == "table" then
                if ZO_DeepTableCopy then
                    SAT.db[key] = ZO_DeepTableCopy(value)
                else
                    SAT.db[key] = ZO_ShallowTableCopy(value)
                end
            else
                SAT.db[key] = value
            end
        end
    end
    SAT.db.perCharacterData = preserved or {}
    SAT.Info("Settings reset to defaults")
end
