local _, ns = ...
local HC = ns.HammerCore

-- Asks once whether to turn off Ellesmere's quest tracker, so there's only one
-- list to look at. The list works the same either way.

local Setup = {}
ns.Setup = Setup

local TARGET = "EllesmereUIQuestTracker"

local function running()
    if not (C_AddOns and C_AddOns.IsAddOnLoaded and C_AddOns.IsAddOnLoaded(TARGET)) then return false end
    -- Loaded but switched off in its own settings: nothing to ask about.
    local module = _G[TARGET]
    local ok, on = pcall(function() return module.Cfg("enabled") end)
    return not (ok and on == false)
end

local function retry(text, again)
    HC.Dialog:Confirm({ title = "Dovetail", text = text, accept = "Retry", cancel = "Not now",
        onAccept = function() C_Timer.After(0, again) end })
end

local function reload()
    -- Still here a moment later: the reload didn't happen.
    C_Timer.After(3, function() retry("Ellesmere's quest tracker is off. Reload the UI to finish.", reload) end)
    pcall(ReloadUI)
end

local function turnOff()
    local ok, off = pcall(function()
        local none = Enum.AddOnEnableState.None
        C_AddOns.DisableAddOn(TARGET)
        if C_AddOns.GetAddOnEnableState(TARGET) ~= none then return false end
        C_AddOns.SaveAddOns()
        return true
    end)
    if ok and off then reload() else retry("Couldn't turn off Ellesmere's quest tracker.", turnOff) end
end

function Setup:Ask()
    if ns.db.askedEllesmere or not ns.db.enabled or not (ns.db.standalone or ns.Zygor()) or not running() then return end
    if InCombatLockdown() or HC.Dialog:IsShown() then
        C_Timer.After(5, function() self:Ask() end)
        return
    end
    ns.db.askedEllesmere = true
    HC.Dialog:Confirm({
        title = "Two quest lists",
        text = "Dovetail shows your quests " .. (ns.db.standalone and "in its own window" or "on Zygor's window") .. ". Turn off Ellesmere's quest tracker, so you only have one list?"
            .. "\n\nThis applies to all your characters and reloads the UI.",
        accept = "Turn off", cancel = "Keep both", onAccept = turnOff,
    })
end
