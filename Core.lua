local addonName, ns = ...
local HC = ns.HammerCore

-- Dovetail: docks a quest list to Zygor's guide window. HammerCore supplies settings, commands and the minimap button.

ns.DEFAULTS = {
    enabled = true,
    side = "auto",            -- auto | below | above
    gap = 0,
    maxHeight = 320,
    fixedHeight = false,      -- true keeps that height however short the list is
    dragHeight = true,
    zygorHidden = "hide",     -- hide | stay
    hideEmpty = true,
    show = "all",             -- tracked | all
    zoneOnly = true,
    guideOnly = false,
    hideLow = false,
    filterBar = true,
    guideMark = true,         -- tint the quests in Zygor's current step
    guideFirst = false,
    foldCombat = false,
    foldDungeon = false,
    foldRaid = false,
    maxQuests = 0,            -- 0 shows every quest
    groupByZone = true,
    currentZoneFirst = true,
    sort = "distance",        -- tracked | level | name | distance
    readyCount = true,        -- in the header, before the number shown
    showLevel = true,
    difficultyColour = true,
    progressColour = true,
    hideFinished = false,
    textSize = 0,             -- 0 follows Zygor
    icons = true,
    iconSize = 16,            -- 20 matches Blizzard's list
    attention = true,         -- timers, pop-ups and quest-starting items
    worldQuests = true,       -- Retail: tracked ones and those around the player
    worldTime = "soon",       -- soon | always | never
    bonusObjectives = true,   -- Retail: those around the player
    leftClick = "focus",      -- focus | log | fold
    rightClick = "log",       -- log | menu; Shift does the other
    tooltips = true,
    items = true,
    itemSize = 26,
    itemSide = "auto",        -- auto | left | right
    hideBlizzard = true,
}

-- World quests and bonus objectives exist on Retail only, and its TOC says so.
ns.TASKS = C_AddOns and C_AddOns.GetAddOnMetadata
    and C_AddOns.GetAddOnMetadata(addonName, "X-Dovetail-World-Quests") == "1" or false

ns.MIN_HEIGHT, ns.MAX_HEIGHT = 120, 800

local WHATS_NEW = {
    { version = "0.1.0", date = "2026-12-23", items = {
        { title = "One window", text = "Your quest list joins onto Zygor's guide window. Drag the outer edge or corner to resize it." },
        { title = "Filter bar", text = "Switch between tracked quests, this zone, guide quests and no grey ones, or sort by nearest." },
        { title = "Needs attention", text = "Timed quests, pop-ups and items that start a quest go to the top." },
        { title = "World quests", text = "On Retail, world quests and bonus objectives join the list as you reach them." },
    } },
}

local tips = {
    "One window. A thousand errands.",
    "The only thing holding your dungeon group together is the loot table.",
    "Measure twice, pull once.",
    "The quest list is now load-bearing. Try not to lean on it.",
    "Just one more quest. A lie we've been telling ourselves since 2004.",
    "Forty-three boars down and not one of them had a liver. How were they even alive?",
    "Your quest log is full. So is your bank. At least one of them looks organised.",
    "Grey quests. Because unfinished business has no level requirement.",
    "Sanded smooth, so you won't get splinters from your dailies.",
    "The escort NPC is on the move. Slower than you run, faster than you walk. As is tradition.",
    "Fits together so neatly it could have been designed by a gnome. It wasn't.",
    "The quest is directly beneath you. Good luck finding the entrance.",
    "Somewhere, a yellow question mark is waiting for you. It's fine. It has time.",
    "No nails, no screws, no second quest window.",
    "Precision joinery. Questionable pathfinding.",
    "The drop rate is starting to feel personal.",
    "You have discovered the area. Finding the entrance is another quest entirely.",
    "An elite quest with five strangers. What could possibly go wrong?",
    "That exclamation mark wasn't there five minutes ago.",
    "Built to fit. Unlike anything in your bags.",
    "The recommended group size is a suggestion. Apparently, so was the survival rate.",
}

HC:Init({
    name = "Dovetail",
    command = "dovetail", aliases = { "dt" },
    savedVariable = "DovetailDB",
    icon = "Interface\\AddOns\\Dovetail\\Textures\\Dovetail",
    db = function() return ns.db end,
    toggle = {
        run = function()
            ns.db.enabled = not ns.db.enabled
            ns.Refresh()
            HC.Print("quest list " .. (ns.db.enabled and "on" or "off"))
        end,
        help = "Turn the quest list on or off",
    },
    diagnostics = function() return ns.Report() end,
    status = function() return ns.Report() end,
    whatsNew = WHATS_NEW,
    about = {
        note = "WORKBENCH NOTES",
        tips = tips,
        action = "Check the joint",
        credit = "Works with Zygor Guides. Not made by or affiliated with Zygor.",
    },
})
ns.Print = HC.Print

-- Folds and pins belong to the character: quest IDs mean little elsewhere.
function ns.Char()
    local db = ns.db
    if type(db.chars) ~= "table" then db.chars = {} end
    local key = (UnitName("player") or "?") .. "-" .. (GetRealmName and GetRealmName() or "?")
    local char = db.chars[key]
    if type(char) ~= "table" then char = {}; db.chars[key] = char end
    if type(char.folded) ~= "table" then char.folded = {} end
    if type(char.pinned) ~= "table" then char.pinned = {} end
    return char
end

function ns.Zygor()
    local zgv = _G.ZGV or _G.ZygorGuidesViewer
    local frame = type(zgv) == "table" and zgv.Frame
    if type(frame) ~= "table" or not frame.GetBottom then return nil end
    return zgv, frame
end

function ns.Report()
    local _, frame = ns.Zygor()
    local panel = ns.Dock and ns.Dock.panel
    return table.concat({
        "Enabled: " .. (ns.db.enabled and "yes" or "no"),
        "Zygor window: " .. (not frame and "not found" or frame:IsVisible() and "shown" or "hidden"),
        "Quest list: " .. (panel and panel:IsVisible() and "shown" or "hidden"),
        "Docked: " .. tostring(ns.Dock and ns.Dock.side or "no"),
        "Quests listed: " .. tostring(ns.Quests and ns.Quests.count or 0),
        "Blizzard quests: " .. (ns.Others and ns.Others.blizzard and "hidden" or "untouched"),
    }, "\n")
end

function ns.Refresh()
    if ns.Dock and ns.ready then ns.Dock:Check(true) end
end

HC.Commands:Add({
    name = "collapse", section = "Quests", help = "Collapse or expand the quest list",
    run = function() ns.Dock:Fold("all") end,
})
HC.Commands:Add({
    name = "all", section = "Quests", help = "Switch between tracked and all quests",
    run = function()
        ns.db.show = ns.db.show == "all" and "tracked" or "all"
        ns.Refresh()
        HC.Print(ns.db.show == "all" and "showing all quests" or "showing tracked quests")
    end,
})

local frame = CreateFrame("Frame")
frame:RegisterEvent("ADDON_LOADED")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function(self, event, loaded)
    if event == "ADDON_LOADED" then
        if loaded ~= addonName then return end
        if type(DovetailDB) ~= "table" then DovetailDB = {} end
        ns.db = DovetailDB
        -- dev3 had one choice covering Ellesmere's list too.
        if ns.db.otherLists ~= nil then ns.db.hideBlizzard = ns.db.otherLists == "hide" end
        ns.db.otherLists, ns.db.hideEllesmere, ns.db.dragWidth = nil, nil, nil
        for key, value in pairs(ns.DEFAULTS) do
            if type(ns.db[key]) ~= type(value) then ns.db[key] = value end
        end
        HC:Start()
        self:UnregisterEvent("ADDON_LOADED")
    elseif event == "PLAYER_LOGIN" then
        ns.ready = true
        ns.Dock:Start()
        C_Timer.After(3, function() ns.Setup:Ask() end)
    end
end)
ns.loader = frame
