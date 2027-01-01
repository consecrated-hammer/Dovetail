local addonName, ns = ...
local HC = ns.HammerCore

-- Dovetail: docks a quest list to Zygor's guide window, or gives it one of its own. HammerCore supplies settings, commands and the minimap button.

ns.DEFAULTS = {
    enabled = true,
    standalone = false,       -- its own window, with or without Zygor
    dockOpen = true,          -- standalone, but docked while Zygor's window is open
    width = 300,              -- standalone only, as is locked
    locked = false,
    side = "auto",            -- auto | below | above
    gap = 0,
    maxHeight = 320,
    fitHeight = true,         -- grow and shrink with the quests, up to maxHeight
    dragHeight = true,
    zygorHidden = "hide",     -- hide | stay
    hideEmpty = true,
    show = "all",             -- tracked | all
    zoneOnly = true,
    guideOnly = false,
    hideLow = false,
    attentionOnly = false,
    dailies = true,
    weeklies = true,
    filterBar = true,
    guideMark = true,         -- tint the quests in Zygor's current step
    guideFirst = false,
    foldCombat = false,
    -- What happens in each place: open | collapse | hide (Zygor's window too).
    inDungeon = "open",
    inMythic = "open",        -- Retail, as are Mythic+, delves and arenas
    inKeystone = "open",
    inRaid = "open",
    inDelve = "open",
    inBattleground = "open",
    inArena = "open",
    blizzardInstead = false,  -- Blizzard's quests come back while a place hides this list
    maxQuests = 0,            -- 0 shows every quest
    groupByZone = true,
    currentZoneFirst = true,
    sort = "distance",        -- tracked | level | name | distance
    readyCount = true,        -- in the header, before the number shown
    logButton = true,         -- opens the quest log, beside the gear
    searchButton = true,
    searchAll = true, -- quests that aren't in the log too
    searchIdle = 30, -- seconds before an empty search box closes; 0 never
    searchFilters = true, -- the row under the search box, which these are on
    findWhich = "all",    -- all | log | new
    findZone = false,
    findReady = false,    -- hides quests that can't be started yet
    findDungeon = false,  -- raids too
    findDone = true,      -- completed quests as well, below the rest
    showLevel = true,
    difficultyColour = true,
    showDistance = false,     -- yards, beside the title
    partyDots = true,         -- who's on each quest, and who's done
    partyProgress = "auto",   -- auto | always | tooltip | off
    partyDone = true,         -- who's finished, as well as who's behind
    partyWaiting = true,      -- says when you're done and someone else isn't
    partyShare = true,        -- swaps progress with others who have Dovetail
    progressColour = true,
    progressBars = true,
    completeFlash = true,     -- a glow as an objective or quest is finished
    completeSound = "off",    -- off | quests | all (objectives too)
    hideFinished = false,
    collapseObjectives = false, -- titles only; a quest's arrow opens it
    openStarted = false,      -- except quests with some progress
    textSize = 0,             -- 0 follows Zygor
    icons = true,
    iconSize = 16,            -- 20 matches Blizzard's list
    attention = true,         -- timers, pop-ups and quest-starting items
    worldQuests = true,       -- Retail: tracked ones and those around the player
    worldTime = "soon",       -- soon | always | never
    bonusObjectives = true,   -- Retail: those around the player
    leftClick = "focus",      -- focus | log | fold
    rightClick = "log",       -- log | menu; Shift does the other
    hideClick = "ctrl",       -- ctrl | alt | off; hides a quest that needs attention
    tooltips = true,
    tooltipRewards = true,
    wowhead = true,           -- a link in the quest menu
    itemQuests = true,        -- on item tooltips; Forever
    itemQuestsGuide = true,
    itemQuestsDone = true,
    itemQuestsAuction = true,
    itemQuestsShift = true,
    items = true,
    itemSize = 26,
    itemSide = "auto",        -- auto | left | right
    hideBlizzard = true,
    panelText = "guide",      -- guide | quest; on Titan Panel and other data bars
    panelLength = 40,
    panelClick = "fold",      -- fold | settings
}

-- World quests and bonus objectives exist on Retail only, and its TOC says so.
ns.TASKS = C_AddOns and C_AddOns.GetAddOnMetadata
    and C_AddOns.GetAddOnMetadata(addonName, "X-Dovetail-World-Quests") == "1" or false

ns.MIN_HEIGHT, ns.MAX_HEIGHT = 120, 800
ns.MIN_WIDTH, ns.MAX_WIDTH = 200, 600

local WHATS_NEW = {
    { version = "1.7.0", date = "2027-01-01", items = {
        { title = "20/20, show-off", text = "Party progress now shows who's finished each objective, like Thrall 20/20, even after they've handed the quest in.", page = "Quests" },
    } },
    { version = "1.6.0", date = "2026-12-31", items = {
        { title = "A nicer bit of joinery", text = "Dovetail's settings come in twelve themes, from leafy Ivy to gnomish Cog. Pick one from Theme at the bottom of the window, or go Random for a new look every time. Your quest tracker looks the same as ever.", kind = "new" },
        { title = "Home colours", text = "Your window starts in your race's own theme, such as Moonwell for night elves or Zephyr for Skyborne. Any theme you pick replaces it.", client = "forever", kind = "new" },
        { title = "Fashionably late for Winter Veil", text = "Settings dress up in snow until 2 January, then your own theme comes back by itself. Bah humbug? Turn off Seasonal themes on Visibility.", kind = "new", page = "Visibility" },
    } },
    { version = "1.5.0", date = "2026-12-28", items = {
        { title = "How long's the wait?", text = "Finished before your party? Waiting on now shows how far along they are, like [7/8]." },
        { title = "Lost Supplies, found", text = "On WoW Forever, item tooltips know about over 100 more items for quests you can repeat, and say Repeatable.", page = "Quests" },
    } },
    { version = "1.4.0", date = "2026-12-28", items = {
        { title = "Is this for a quest?", text = "On WoW Forever, hover over an item to see whether to keep it, and which quest it's for. Zygor adds how many, and whether it's coming up on your route. Quest all done? It says so, and whether the item can go on the auction house. Hold Shift for the details.", page = "Quests" },
    } },
    { version = "1.3.0", date = "2026-12-28", items = {
        { title = "Progress bars", text = "Objectives with something to count have a thin bar that fills as you go." },
        { title = "A flash for finishing", text = "Objectives and quests glow as you complete them. There's an optional sound too, under Quests, Display in settings." },
        { title = "Search", text = "Click the magnifying glass in the header to find a quest by name or zone. On Forever that includes ones you haven't picked up yet, and where they start. On Retail, Zygor adds those." },
        { title = "Search filters", text = "Under the search box, narrow things down to quests you have, new ones, this zone, ones you can start now, or dungeons. Try Zone and Can start with nothing typed for everything you could do right here. Quests you've completed are at the bottom with a tick." },
        { title = "Open once started", text = "Collapsed quests can open by themselves once you make some progress. Turn on Collapse objectives, then Open once started, under Quests, Display in settings." },
        { title = "Better tooltips", text = "Hover over a quest for its gold, XP and items." },
        { title = "Party progress", text = "In a party, a dot for each person shows who's on a quest, and fills in when they're done. See who's behind on each objective, and who you're waiting on. Nobody else needs Dovetail, but anyone who has it shares theirs with you as it happens." },
        { title = "Wowhead links", text = "Right-click menus have a Wowhead link, ready to copy." },
        { title = "Titan Panel and data bars", text = "Dovetail can sit on Titan Panel and other data bars, showing what Zygor is tracking right now. Hover for the whole step, or click to collapse your quest list.", page = "Window" },
        { title = "Distance", text = "Titles can show how far away a quest is. Turn it on under Quests, Display in settings." },
    } },
    { version = "1.2.0", date = "2026-12-27", items = {
        { title = "Standalone window", text = "Your quest list can have its own window in place of Blizzard's, with Zygor closed or not installed. Choose it under Quest window in settings, or type /dt standalone, then drag the header to move it. It can dock whenever Zygor opens." },
        { title = "Tidier settings", text = "Settings that belong together now sit together, and Quest window is one choice instead of three switches. Yours are all kept." },
    } },
    { version = "1.1.0", date = "2026-12-24", items = {
        { title = "Hide Zygor by place", text = "Dungeons, raids and battlegrounds can each collapse the quest list or hide Zygor's window, and it comes back when you leave. Retail also has Mythic, Mythic+, delves and arenas." },
        { title = "Visibility page", text = "Everything about when the list shows or collapses is now on Visibility in settings." },
    } },
    { version = "1.0.0", date = "2026-12-23", items = {
        { title = "One window", text = "Your quest list joins onto Zygor's guide window. Drag the outer edge or corner to resize it, or click the ! beside the gear for your quest log." },
        { title = "Filter bar", text = "Switch between tracked quests, this zone, guide quests and no grey ones, or sort by nearest. More has switches for urgent, daily, weekly and world quests, and can collapse objectives to leave just the titles." },
        { title = "Needs attention", text = "Timed quests, pop-ups and items that start a quest go to the top. Ctrl-click one to hide it, and get it back from the Hidden tab in settings." },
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
    broker = {
        text = true,
        tooltip = function(tooltip) ns.Broker.Tooltip(tooltip) end,
        leftClick = function() ns.Broker.Click() end,
        leftClickLabel = function() return ns.Broker.ClickLabel() end,
    },
    -- Painted window themes; the player picks in the settings footer.
    skins = { default = "ivy" },
    whatsNew = WHATS_NEW,
    about = {
        note = "WORKBENCH NOTES",
        tips = tips,
        action = "Check the joint",
        credit = "Works with Zygor Guides. Not made by or affiliated with Zygor.",
    },
})
ns.Print = HC.Print

-- Folds, pins and hidden quests belong to the character: quest IDs mean little elsewhere.
function ns.Char()
    local db = ns.db
    if type(db.chars) ~= "table" then db.chars = {} end
    local key = (UnitName("player") or "?") .. "-" .. (GetRealmName and GetRealmName() or "?")
    local char = db.chars[key]
    if type(char) ~= "table" then char = {}; db.chars[key] = char end
    if type(char.folded) ~= "table" then char.folded = {} end
    if type(char.opened) ~= "table" then char.opened = {} end
    if type(char.pinned) ~= "table" then char.pinned = {} end
    if type(char.hidden) ~= "table" then char.hidden = {} end -- by quest, its title
    return char
end

function ns.Zygor()
    local zgv = _G.ZGV or _G.ZygorGuidesViewer
    local frame = type(zgv) == "table" and zgv.Frame
    if type(frame) ~= "table" or not frame.GetBottom then return nil end
    return zgv, frame
end

-- Whether the list is in its own window right now, not just allowed one.
function ns.Alone()
    if not ns.db.standalone then return false end
    local _, frame = ns.Zygor()
    return not (ns.db.dockOpen and frame and frame:IsVisible())
end

function ns.SetStandalone(on)
    ns.db.standalone = on
    ns.Refresh()
    if on and ns.ready then ns.Setup:Ask() end
end

function ns.ResetSpot()
    ns.db.spot = nil
    ns.Refresh()
end

-- Three settings shown as the one choice they add up to. Only the ones a
-- choice is about change, so the others are as they were on switching back.
ns.WINDOW_MODES = { "zygor", "stay", "closed", "own" }
ns.WINDOW_LABELS = { "Docked to Zygor", "Docked, stays open", "Own window, can dock", "Own window only" }

function ns.WindowMode()
    if ns.db.standalone then return ns.db.dockOpen and "closed" or "own" end
    return ns.db.zygorHidden == "stay" and "stay" or "zygor"
end

function ns.SetWindowMode(mode)
    local alone = mode == "closed" or mode == "own"
    if alone then ns.db.dockOpen = mode == "closed" else ns.db.zygorHidden = mode == "stay" and "stay" or "hide" end
    ns.SetStandalone(alone)
end

ns.SORTS = { "tracked", "level", "name", "distance" }
ns.SORT_LABELS = { "Tracked order", "Level", "Name", "Nearest" }

function ns.Refresh()
    -- Wherever Nearest is chosen, its filter can hand back the order before it.
    if ns.db.sort ~= "distance" then ns.db.sortBefore = ns.db.sort end
    if ns.Dock and ns.ready then ns.Dock:Check(true); ns.Broker:Update() end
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

HC.Commands:Add({
    name = "search", args = "[words]", section = "Quests", help = "Search your quests, or close the search",
    run = function(args)
        if not (ns.Dock and ns.Dock.active) then return HC.Print("the quest list isn't showing") end
        ns.Dock:Search(args ~= "" or not ns.Dock.searching, args)
    end,
})

HC.Commands:Add({
    name = "standalone", section = "Quests", help = "Switch between Zygor's window and its own",
    run = function()
        ns.SetStandalone(not ns.db.standalone)
        HC.Print(ns.db.standalone and "quest list has its own window" .. (ns.db.dockOpen and " while Zygor is closed" or "") or "quest list joins Zygor's window")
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
        ns.db.otherLists, ns.db.hideEllesmere, ns.db.dragWidth, ns.db.fixedHeight = nil, nil, nil, nil
        -- 1.0.0 could only collapse, and had one switch for every dungeon.
        if ns.db.foldDungeon then
            for _, key in ipairs({ "inDungeon", "inMythic", "inKeystone" }) do ns.db[key] = ns.db[key] or "collapse" end
        end
        if ns.db.foldRaid then ns.db.inRaid = ns.db.inRaid or "collapse" end
        ns.db.foldDungeon, ns.db.foldRaid = nil, nil
        -- Early 1.3.0 builds had a switch for the tooltip alone.
        if ns.db.tooltipParty == false then ns.db.partyProgress = "off" end
        ns.db.tooltipParty = nil
        for key, value in pairs(ns.DEFAULTS) do
            if type(ns.db[key]) ~= type(value) then ns.db[key] = value end
        end
        HC:Start()
        self:UnregisterEvent("ADDON_LOADED")
    elseif event == "PLAYER_LOGIN" then
        ns.ready = true
        ns.Share:Start()
        ns.Dock:Start()
        ns.Needed:Start()
        C_Timer.After(3, function() ns.Setup:Ask() end)
    end
end)
ns.loader = frame
