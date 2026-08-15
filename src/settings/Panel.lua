-- SolaegisAddonTemplate - LibAddonMenu-2.0 settings panel

local SAT = SolaegisAddonTemplate

local PANEL_NAME = "SolaegisAddonTemplatePanel"
local lamPanel = nil

function SAT.OpenSettings()
    if LibAddonMenu2 and LibAddonMenu2.OpenToPanel and lamPanel then
        LibAddonMenu2:OpenToPanel(lamPanel)
    else
        SAT.Chat("Open Settings > Addons > " .. SAT.DISPLAY_NAME)
    end
end

function SAT.RegisterSettingsPanel()
    if not LibAddonMenu2 then
        SAT.Chat("LibAddonMenu-2.0 not found — use /sat for status; settings UI unavailable")
        return
    end

    local LAM = LibAddonMenu2

    local panelData = {
        type = "panel",
        name = SAT.DISPLAY_NAME,
        displayName = SAT.DISPLAY_NAME,
        author = SAT.AUTHOR,
        version = SAT.VERSION,
        slashCommand = "/satsettings",
        registerForRefresh = true,
        registerForDefaults = true,
        website = SAT.WEBSITE_URL,
        feedback = SAT.FEEDBACK_URL,
        donation = SAT.OpenGoldDonationMail,
        defaultsFunc = function()
            SAT.ResetSettings()
        end,
    }

    local optionsTable = {
        {
            type = "header",
            name = "General",
            width = "full",
        },
        {
            type = "checkbox",
            name = "Enabled",
            tooltip = "Master toggle for addon features (scaffold sample setting).",
            getFunc = function()
                return SAT.db == nil or SAT.db.enabled ~= false
            end,
            setFunc = function(value)
                if SAT.db then
                    SAT.db.enabled = value
                end
            end,
            default = true,
            width = "full",
        },
        {
            type = "checkbox",
            name = "Debug logging",
            tooltip = "Show extra debug messages in chat (and LibDebugLogger when installed).",
            getFunc = function()
                return SAT.db and SAT.db.debug == true
            end,
            setFunc = function(value)
                if SAT.db then
                    SAT.db.debug = value
                end
                SAT.debug = value
            end,
            default = false,
            width = "full",
        },
    }

    SAT.AppendSupportFooter(optionsTable)

    lamPanel = LAM:RegisterAddonPanel(PANEL_NAME, panelData)
    LAM:RegisterOptionControls(PANEL_NAME, optionsTable)
end
