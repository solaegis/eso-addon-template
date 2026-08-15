-- SolaegisAddonTemplate - Core namespace, helpers, and branding constants

SolaegisAddonTemplate = SolaegisAddonTemplate or {}
local SAT = SolaegisAddonTemplate

SAT.NAME = "SolaegisAddonTemplate"
SAT.DISPLAY_NAME = "Solaegis Addon Template"
SAT.VERSION = "@project-version@"
SAT.AUTHOR = "solaegis"

SAT.WEBSITE_URL = "https://github.com/solaegis/eso-addon-template"
SAT.FEEDBACK_URL = "https://github.com/solaegis/eso-addon-template/issues"
SAT.DONATION_URL = "https://www.buymeacoffee.com/lewisvavasw"
SAT.DONATION_ACCOUNT = "@solaegis"
SAT.DONATION_GOLD_DEFAULT = 5000

SAT.SV_NAME = "SolaegisAddonTemplateSettings"
SAT.SV_VERSION = 1

SAT.db = nil
SAT.defaults = nil
SAT.debug = false

------------------------------------------------------------
-- Optional LibDebugLogger
------------------------------------------------------------

local logger = nil
if LibDebugLogger and LibDebugLogger.Create then
    logger = LibDebugLogger.Create(SAT.NAME)
end

local function chatPrefix()
    return "|c7EC8E3[SAT]|r "
end

local function printToChat(message)
    d(chatPrefix() .. tostring(message))
end

------------------------------------------------------------
-- Logging
------------------------------------------------------------

--- Debug category log (silent unless LibDebugLogger or SAT.debug).
--- @param category string
--- @param ... any message parts, or a single function for lazy evaluation
function SAT.DebugPrint(category, ...)
    if not logger and not SAT.debug then
        return
    end

    local args = { ... }
    local parts = {}

    if #args == 1 and type(args[1]) == "function" then
        local ok, result = pcall(args[1])
        if ok then
            parts[1] = tostring(result)
        else
            parts[1] = "Error in debug function: " .. tostring(result)
        end
    else
        for i, v in ipairs(args) do
            parts[i] = tostring(v)
        end
    end

    local message = table.concat(parts, " ")
    if logger then
        logger:Debug(string.format("[%s] %s", category or "CORE", message))
    elseif SAT.debug then
        printToChat(string.format("|cAAAAAA[%s] %s|r", category or "CORE", message))
    end
end

function SAT.Info(message)
    local text = tostring(message)
    if logger then
        logger:Info(text)
    end
    printToChat(text)
end

function SAT.Warn(message)
    local text = tostring(message)
    if logger then
        logger:Warn(text)
    end
    printToChat("|cE6B800" .. text .. "|r")
end

function SAT.Error(message)
    local text = tostring(message)
    if logger then
        logger:Error(text)
    end
    printToChat("|cFF6666" .. text .. "|r")
end

--- Chat helper used by SupportFooter and Commands (always visible).
function SAT.Chat(message)
    printToChat(message)
end

--- Debug line gated by settings.debug (and always via DebugPrint when logger present).
function SAT.Debug(message)
    SAT.DebugPrint("DEBUG", tostring(message))
    if SAT.db and SAT.db.debug then
        printToChat("|cAAAAAA" .. tostring(message) .. "|r")
    end
end

------------------------------------------------------------
-- SafeCall helpers (ESO API wrappers)
------------------------------------------------------------

--- Call func with pcall; return first result or nil on failure.
function SAT.SafeCall(func, ...)
    local success, result = SAT.SafeCallMulti(func, ...)
    if success then
        return result
    end
    return nil
end

--- Call func with pcall preserving multiple return values.
--- Returns success, then the function returns (or error message on failure).
function SAT.SafeCallMulti(func, ...)
    if not func or type(func) ~= "function" then
        local errorMsg = string.format("SafeCallMulti: function is nil or not a function (type=%s)", type(func))
        SAT.DebugPrint("SAFECALL", errorMsg)
        return false, errorMsg
    end

    local function capture(ok, ...)
        return ok, select("#", ...), { ... }
    end

    local pcallOk, count, results = capture(pcall(func, ...))
    if not pcallOk then
        local errorMsg = results[1]
        SAT.DebugPrint("SAFECALL", function()
            return string.format("Error in SafeCallMulti: %s", tostring(errorMsg))
        end)
        return false, errorMsg
    end

    return true, unpack(results, 1, count)
end

------------------------------------------------------------
-- Settings accessors
------------------------------------------------------------

function SAT.GetSettings()
    return SAT.db
end

function SAT.IsDebugEnabled()
    return SAT.db ~= nil and SAT.db.debug == true
end
