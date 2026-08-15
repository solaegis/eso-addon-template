-- SolaegisAddonTemplate - slash commands

local SAT = SolaegisAddonTemplate

local function printHelp()
    SAT.Chat("Commands:")
    SAT.Chat("  /sat            — status")
    SAT.Chat("  /sat help       — this help")
    SAT.Chat("  /sat settings   — open settings (LibAddonMenu)")
    SAT.Chat("  /sat debug      — toggle debug logging")
    SAT.Chat("  /sat reset      — reset settings to defaults")
end

local function printStatus()
    SAT.Chat(
        string.format(
            "%s v%s | enabled=%s debug=%s",
            SAT.DISPLAY_NAME,
            SAT.VERSION,
            tostring(SAT.db and SAT.db.enabled ~= false),
            tostring(SAT.IsDebugEnabled())
        )
    )
end

local function handleCommand(args)
    args = zo_strformat("<<1>>", args or "") or ""
    args = string.lower(string.gsub(args, "^%s+", ""))
    args = string.gsub(args, "%s+$", "")

    if args == "" or args == "status" then
        printStatus()
        return
    end

    if args == "help" or args == "?" then
        printHelp()
        return
    end

    if args == "settings" or args == "options" then
        if SAT.OpenSettings then
            SAT.OpenSettings()
        else
            SAT.Chat("Open Settings > Addons > " .. SAT.DISPLAY_NAME)
        end
        return
    end

    if args == "debug" then
        if not SAT.db then
            return
        end
        SAT.db.debug = not SAT.db.debug
        SAT.debug = SAT.db.debug
        SAT.Chat("Debug " .. (SAT.db.debug and "ON" or "OFF"))
        return
    end

    if args == "reset" then
        SAT.ResetSettings()
        return
    end

    SAT.Chat("Unknown command. Try /sat help")
end

function SAT.RegisterCommands()
    SLASH_COMMANDS["/sat"] = handleCommand
    SLASH_COMMANDS["/solaegisaddontemplate"] = handleCommand
end
