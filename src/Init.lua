-- SolaegisAddonTemplate - initialization

local SAT = SolaegisAddonTemplate

local ADDON_NAME = SAT.NAME
local loaded = false

local function onAddOnLoaded(_, name)
    if name ~= ADDON_NAME then
        return
    end
    if loaded then
        return
    end
    loaded = true
    EVENT_MANAGER:UnregisterForEvent(ADDON_NAME, EVENT_ADD_ON_LOADED)

    local defaults = SAT.defaults or {}

    -- Namespace by server so NA / EU / PTS account settings do not overwrite each other.
    SAT.db = ZO_SavedVars:NewAccountWide(SAT.SV_NAME, SAT.SV_VERSION, GetWorldName(), defaults)
    SAT.debug = SAT.db.debug == true

    if SAT.EnsureCharacterData then
        SAT.EnsureCharacterData()
    end

    SAT.RegisterCommands()
    SAT.RegisterSettingsPanel()

    SAT.Info(string.format("%s v%s loaded — /sat help", SAT.DISPLAY_NAME, SAT.VERSION))
end

EVENT_MANAGER:RegisterForEvent(ADDON_NAME, EVENT_ADD_ON_LOADED, onAddOnLoaded)
