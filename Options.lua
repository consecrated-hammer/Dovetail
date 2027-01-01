local _, ns = ...
local HC = ns.HammerCore
local UI = HC.UI

local function get(key) return function() return ns.db[key] end end
local function set(key) return function(value) ns.db[key] = value; ns.Refresh() end end
local function check(panel, y, label, hint, key)
    local row, nextY = UI.Check(panel, label, hint, y, get(key), set(key))
    return nextY, row
end
local function choice(panel, y, label, hint, key, values, labels)
    local row, nextY, button = UI.Dropdown(panel, label, hint, y, values, labels, get(key), set(key))
    return nextY, row, button
end
local function slider(panel, y, label, hint, key, low, high, step)
    local row, nextY = UI.Slider(panel, label, hint, y, low, high, step, get(key), set(key),
        function(value) return value < 100 and ("%d px"):format(value) or tostring(value) end) -- the box fits five characters
    return nextY, row
end
local function questLimit(value)
    return value == 0 and "All" or tostring(value)
end

-- Greys a setting out while the one it relies on is off. The key can be a
-- function instead. Its hint still shows.
local function needs(panel, key, row, button)
    local switch, title = rawget(row, "hcCheckbox"), rawget(row, "Title")
    local controls = { switch or rawget(row, "hcSlider") or button, rawget(row, "hcValueBox") }
    if controls[1].SetMotionScriptsWhileDisabled then controls[1]:SetMotionScriptsWhileDisabled(true) end
    local function apply()
        local value
        if type(key) == "function" then value = key() else value = ns.db[key] end
        local on = value and true or false
        if title then title:SetAlpha(on and 1 or 0.4) end
        for _, control in ipairs(controls) do
            control:SetEnabled(on)
            if control ~= switch then control:SetAlpha(on and 1 or 0.4) end -- a switch dims itself
        end
    end
    UI.OnRefresh(panel, apply)
    apply()
end

local function reset(panel, y, name, keys)
    local _, nextY = UI.PageReset(panel, y, function()
        for _, key in ipairs(keys) do ns.db[key] = ns.DEFAULTS[key] end
        if name == "window" then ns.db.spot = nil end
        ns.Refresh()
    end, "Reset " .. name)
    return nextY
end

HC.Settings:NewPage({ name = "Window", description = "Where the quest list sits, and its size." }, function(panel, y)
    local row, button
    local function docks() return ns.WindowMode() ~= "own" end
    _, y = UI.Header(panel, "Placement", y)
    -- One choice kept in three settings: standalone, dockOpen and zygorHidden.
    _, y = UI.Dropdown(panel, "Quest window", "Stays open keeps it up when Zygor closes. Can dock joins Zygor while that's open.", y,
        ns.WINDOW_MODES, ns.WINDOW_LABELS, ns.WindowMode, ns.SetWindowMode)
    y, row, button = choice(panel, y, "Dock position", "Auto swaps sides when there's no room.", "side",
        { "auto", "below", "above" }, { "Auto", "Below", "Above" })
    needs(panel, docks, row, button)
    y, row = slider(panel, y, "Dock gap", "Space between the two windows.", "gap", 0, 20, 1)
    needs(panel, docks, row)
    y, row = slider(panel, y, "Own width", "Of its own window. Docked, it matches Zygor.", "width", ns.MIN_WIDTH, ns.MAX_WIDTH, 10)
    needs(panel, "standalone", row)
    y, row = check(panel, y, "Lock position", "Off lets you drag its own window by the header.", "locked")
    needs(panel, "standalone", row)
    button, y = UI.ActionButton(panel, y, "Reset position", ns.ResetSpot, "Back to where Blizzard's list was.")
    local function movable() UI.SetEnabled(button, ns.db.standalone) end
    UI.OnRefresh(panel, movable)
    movable()
    _, y = UI.Header(panel, "Size", y)
    y = slider(panel, y, "Tallest height", "Longer lists scroll.", "maxHeight", ns.MIN_HEIGHT, ns.MAX_HEIGHT, 10)
    y = check(panel, y, "Fit to quests", "Grows and shrinks, up to the tallest height.", "fitHeight")
    y = check(panel, y, "Drag to resize", "Drag the outer edge, or the corner for width too.", "dragHeight")
    _, y = UI.Header(panel, "Header", y)
    y = check(panel, y, "Filter bar", "Quick filters under the header.", "filterBar")
    y = check(panel, y, "Ready count", "Quests to hand in, before the total.", "readyCount")
    y = check(panel, y, "Quest log button", "Beside the gear. Not in combat.", "logButton")
    _, y = UI.Header(panel, "Search", y)
    y = check(panel, y, "Search button", "Finds quests by name, zone or objective.", "searchButton")
    y = check(panel, y, "Search quests not started", (ns.Catalogue.own or ns.Zygor()) and "Finds ones that aren't in your log too." or "Needs Zygor.", "searchAll")
    _, y = UI.Slider(panel, "Close empty search", "When nothing's been typed.", y, 0, 120, 5,
        get("searchIdle"), set("searchIdle"), function(value) return value == 0 and "Never" or ("%d s"):format(value) end)
    y = check(panel, y, "Search filters", "Under the search box. They only affect the search.", "searchFilters")
    local function newToo() return ns.db.searchFilters and ns.Catalogue:Any() end
    y, row, button = choice(panel, y, "Search in", "The In log and New filters.", "findWhich",
        { "all", "log", "new" }, { "All quests", "In your log", "Not picked up" })
    needs(panel, newToo, row, button)
    y, row = check(panel, y, "Search this zone", "Works with nothing typed.", "findZone")
    needs(panel, "searchFilters", row)
    y, row = check(panel, y, "Search ones you can start", ns.Catalogue.own and "Hides ones above your level, or after another quest."
        or "Hides ones after another quest.", "findReady")
    needs(panel, newToo, row)
    y, row = check(panel, y, "Search dungeon quests", ns.Catalogue.own and "Raids too. Works with nothing typed."
        or "Raids too. Only ones in your log.", "findDungeon")
    needs(panel, "searchFilters", row)
    y, row = check(panel, y, "Search completed quests", "Listed last, with a tick.", "findDone")
    needs(panel, function() return ns.Catalogue:Any() end, row)
    _, y = UI.Header(panel, "Data bars", y)
    y = choice(panel, y, "Bar text", "On Titan Panel and similar. No guide shows a quest.", "panelText", { "guide", "quest" }, { "Zygor's step", "Quest" })
    y = slider(panel, y, "Bar text length", "In letters. Counts are kept.", "panelLength", 20, 100, 5)
    y = choice(panel, y, "Bar click", "Right-click matches the minimap button.", "panelClick", { "fold", "settings" }, { "Collapse list", "Settings" })
    return reset(panel, y, "window", { "panelText", "panelLength", "panelClick",
         "standalone", "dockOpen", "zygorHidden", "side", "gap", "width", "locked", "maxHeight", "fitHeight",
        "dragHeight", "filterBar", "readyCount", "logButton", "searchButton", "searchAll", "searchIdle",
        "searchFilters", "findWhich", "findZone", "findReady", "findDungeon", "findDone" })
end)

-- When things show, on HammerCore's own Visibility page.
HC.spec.visibility = function(panel, y)
    local row
    local function place(label, hint, key)
        y = choice(panel, y, label, hint, key, { "open", "collapse", "hide" }, { "Normal", "Collapse list", "Hide list and Zygor" })
    end
    _, y = UI.Header(panel, "Quest list", y)
    y = check(panel, y, "Show quest list", "Off turns Dovetail's list off everywhere.", "enabled")
    y = check(panel, y, "Hide when empty", "No quests, no window.", "hideEmpty")
    y = check(panel, y, "Collapse in combat", "Opens again afterwards.", "foldCombat")
    _, y = UI.Header(panel, "Blizzard's list", y)
    y = check(panel, y, "Hide Blizzard's quest list", "Only while this one shows.", "hideBlizzard")
    y, row = check(panel, y, "Show in hidden places", "Brings Blizzard's back where a place hides this one.", "blizzardInstead")
    needs(panel, "hideBlizzard", row)
    _, y = UI.Header(panel, "By place", y)
    place("Dungeons", "Until you leave.", "inDungeon")
    if ns.TASKS then
        place("Mythic dungeons", "Until you leave, or start a key.", "inMythic")
        place("Mythic+", "From when the key starts.", "inKeystone")
    end
    place("Raids", "Until you leave.", "inRaid")
    if ns.TASKS then place("Delves and scenarios", "Until you leave.", "inDelve") end
    place("Battlegrounds", "Until you leave.", "inBattleground")
    if ns.TASKS then place("Arenas", "Until you leave.", "inArena") end
    return reset(panel, y, "visibility", { "enabled", "hideEmpty", "foldCombat", "hideBlizzard", "blizzardInstead", "inDungeon", "inMythic",
        "inKeystone", "inRaid", "inDelve", "inBattleground", "inArena" })
end

local function listTab(panel, y)
    local row
    _, y = UI.Header(panel, "Show", y)
    y = choice(panel, y, "Quests", "Your whole log, or only what you track.", "show", { "all", "tracked" }, { "All quests", "Tracked quests" })
    y = check(panel, y, "Only this zone", "Pinned, focused, guide and world quests stay.", "zoneOnly")
    y = check(panel, y, "Only guide quests", "Zygor's current step. Pinned, focused and world quests stay.", "guideOnly")
    y = check(panel, y, "Hide low-level quests", "The grey ones. Pinned, focused and guide quests stay.", "hideLow")
    _, y = UI.Slider(panel, "Quest limit", "Urgent, focused and world quests can go over it.", y, 0, 35, 1,
        get("maxQuests"), set("maxQuests"), questLimit)
    _, y = UI.Header(panel, "Needs attention", y)
    y = check(panel, y, "Needs attention", "Timers, pop-ups and quest-starting items.", "attention")
    y, row = check(panel, y, "Only needs attention", "Everything else stays off the list.", "attentionOnly")
    needs(panel, "attention", row)
    _, y = UI.Header(panel, "Types", y)
    y = check(panel, y, "Daily quests", "Off keeps pinned, focused and guide quests.", "dailies")
    y = check(panel, y, "Weekly quests", "Off keeps pinned, focused and guide quests.", "weeklies")
    if ns.TASKS then
        y = check(panel, y, "World quests", "Nearby ones, and any you track.", "worldQuests")
        y = check(panel, y, "Bonus objectives", "Nearby ones. Scenarios keep Blizzard's list.", "bonusObjectives")
    end
    _, y = UI.Header(panel, "Order", y)
    y = choice(panel, y, "Sort by", "Order inside each group.", "sort", ns.SORTS, ns.SORT_LABELS)
    y = check(panel, y, "Group by zone", "Zone headings that collapse.", "groupByZone")
    y, row = check(panel, y, "Current zone first", "Needs Group by zone.", "currentZoneFirst")
    needs(panel, "groupByZone", row)
    y = check(panel, y, "Guide quests first", "After urgent, pinned and world quests.", "guideFirst")
    return reset(panel, y, "list", { "show", "zoneOnly", "guideOnly", "hideLow", "maxQuests", "attention", "attentionOnly", "dailies", "weeklies",
        "worldQuests", "bonusObjectives", "sort", "groupByZone", "currentZoneFirst", "guideFirst" })
end

local function displayTab(panel, y)
    local row, button
    _, y = UI.Header(panel, "Titles", y)
    y = choice(panel, y, "Text size", "Auto matches Zygor's.", "textSize",
        { 0, 8, 9, 10, 11, 12, 13, 14, 15, 16 },
        { "Auto", "8", "9", "10", "11", "12", "13", "14", "15", "16" })
    y = check(panel, y, "Quest level", "Level before the title.", "showLevel")
    y = check(panel, y, "Difficulty colours", "Colour titles by difficulty.", "difficultyColour")
    y = check(panel, y, "Distance", "Yards to the quest, beside its title.", "showDistance")
    y = check(panel, y, "Highlight guide quests", "Tint quests in Zygor's current step.", "guideMark")
    _, y = UI.Header(panel, "Objectives", y)
    y = check(panel, y, "Collapse objectives", "Titles only. The arrow opens one quest.", "collapseObjectives")
    y, row = check(panel, y, "Open once started", "Shows them from the first bit of progress. Needs Collapse objectives.", "openStarted")
    needs(panel, "collapseObjectives", row)
    y = check(panel, y, "Hide finished objectives", "Within unfinished quests.", "hideFinished")
    y = check(panel, y, "Progress colours", "Colour objectives by progress.", "progressColour")
    y = check(panel, y, "Progress bars", "Under objectives with something to count.", "progressBars")
    y = check(panel, y, "Completion flash", "A glow when an objective or quest is finished.", "completeFlash")
    _, y = UI.Dropdown(panel, "Completion sound", "Plays a sample when you choose one.", y,
        { "off", "quests", "all" }, { "Off", "Quests", "Quests and objectives" }, get("completeSound"), function(value)
            set("completeSound")(value)
            if value ~= "off" then ns.Dock:Sound(value) end
        end)
    if ns.TASKS then
        y, row, button = choice(panel, y, "World quest timer", "Time left. Needs World quests.", "worldTime",
            { "soon", "always", "never" }, { "Last 15 minutes", "Always", "Never" })
        needs(panel, "worldQuests", row, button)
    end
    _, y = UI.Header(panel, "Party", y)
    y = check(panel, y, "Party dots", "A dot each, filled once they're done.", "partyDots")
    y = choice(panel, y, "Party progress", "How they're going. Automatic trims it in bigger parties.", "partyProgress",
        { "auto", "always", "tooltip", "off" }, { "Automatic", "Always", "Tooltip only", "Off" })
    y, row = check(panel, y, "Show finished members", "Like 20/20, while you've still got some to go. Needs Party progress.", "partyDone")
    needs(panel, function() return ns.db.partyProgress == "auto" or ns.db.partyProgress == "always" end, row)
    y = check(panel, y, "Waiting on", "Who isn't done when you are.", "partyWaiting")
    y = check(panel, y, "Share progress", "Swaps it with others who have Dovetail.", "partyShare")
    _, y = UI.Header(panel, "Icons", y)
    y = check(panel, y, "Quest icons", "Click one to focus its quest.", "icons")
    y, row = slider(panel, y, "Icon size", "20 matches Blizzard's list. Needs Quest icons.", "iconSize", 12, 32, 1)
    needs(panel, "icons", row)
    return reset(panel, y, "display", { "textSize", "showLevel", "difficultyColour", "showDistance", "guideMark", "collapseObjectives", "openStarted", "hideFinished",
        "progressColour", "progressBars", "completeFlash", "completeSound", "worldTime", "partyDots", "partyProgress", "partyDone", "partyWaiting", "partyShare", "icons", "iconSize" })
end

local function controlsTab(panel, y)
    local row, button
    _, y = UI.Header(panel, "Mouse", y)
    y = choice(panel, y, "Left-click", "What clicking a quest does.", "leftClick",
        { "focus", "log", "fold" }, { "Focus", "Open quest log", "Collapse" })
    y = choice(panel, y, "Right-click", "Shift-right-click does the other.", "rightClick",
        { "log", "menu" }, { "Open quest log", "Quest menu" })
    y = check(panel, y, "Wowhead link", "In the quest menu, ready to copy.", "wowhead")
    y = check(panel, y, "Tooltips", "Details on hover.", "tooltips")
    y, row = check(panel, y, "Rewards in tooltips", "Gold, XP and items. Needs Tooltips.", "tooltipRewards")
    needs(panel, "tooltips", row)
    if ns.Catalogue.own then
        _, y = UI.Header(panel, "Item tooltips", y)
        y = check(panel, y, "Quests for an item", "Which ones need it, now or later.", "itemQuests")
        y, row = check(panel, y, "Zygor guide", "Which guide the quest is in.", "itemQuestsGuide")
        needs(panel, "itemQuests", row)
        y, row = check(panel, y, "Finished quests", "When nothing else needs the item.", "itemQuestsDone")
        needs(panel, "itemQuests", row)
        y, row = check(panel, y, "Auction hint", "When its quests are done and it isn't soulbound.", "itemQuestsAuction")
        needs(panel, "itemQuestsDone", row)
        y, row = check(panel, y, "Shift for more", "Quest names, and any left out.", "itemQuestsShift")
        needs(panel, "itemQuests", row)
    end
    _, y = UI.Header(panel, "Quest items", y)
    y = check(panel, y, "Item buttons", "Usable quest items beside the list.", "items")
    y, row, button = choice(panel, y, "Item side", "Which side of the list they sit on. Needs Item buttons.", "itemSide",
        { "auto", "left", "right" }, { "Auto", "Left", "Right" })
    needs(panel, "items", row, button)
    y, row = slider(panel, y, "Item size", "Needs Item buttons.", "itemSize", 16, 48, 1)
    needs(panel, "items", row)
    return reset(panel, y, "controls", { "leftClick", "rightClick", "wowhead", "tooltips", "tooltipRewards", "itemQuests", "itemQuestsGuide", "itemQuestsDone", "itemQuestsAuction", "itemQuestsShift", "items", "itemSide", "itemSize", "hideClick" })
end

-- Hidden quests, each with a button to bring it back.
local function hiddenTab(panel, y)
    local rows, height = {}, UI.CELL_H
    _, y = UI.Header(panel, "Shortcut", y)
    y = choice(panel, y, "Hide a quest", "Only quests that need attention.", "hideClick",
        { "ctrl", "alt", "off" }, { "Ctrl-click", "Alt-click", "Off" })
    _, y = UI.Header(panel, "Hidden on this character", y)
    local empty = UI.Text(panel, "", y)
    local all = UI.ActionButton(panel, y, "Unhide all", function() ns.Quests:Unhide() end)
    local function build(index)
        local row = CreateFrame("Frame", nil, panel)
        row:SetSize(UI.CONTENT_WIDTH, height)
        row:SetPoint("TOPLEFT", UI.PAD, y - (index - 1) * (height + 4))
        UI.Stripe(row, { stripe = index, columns = 1, left = true }, height)
        row.button = UI.Button(row, 80, 22)
        row.button:SetPoint("RIGHT", -UI.CELL_INSET, 0)
        row.button:SetText("Unhide")
        row.button:SetScript("OnClick", function() ns.Quests:Unhide(row.id) end)
        row.name = UI.FontString(row)
        row.name:SetPoint("LEFT", UI.CELL_INSET, 0)
        row.name:SetPoint("RIGHT", row.button, "LEFT", -12, 0)
        row.name:SetJustifyH("LEFT")
        row.name:SetWordWrap(false)
        rows[index] = row
        return row
    end
    local function render()
        local list, key = ns.Quests:Hidden(), ns.db.hideClick
        for index, quest in ipairs(list) do
            local row = rows[index] or build(index)
            row.id = quest.id
            row.name:SetText(quest.title)
            row:Show()
        end
        for index = #list + 1, #rows do rows[index]:Hide() end
        empty:SetText(key == "off" and "Nothing hidden."
            or ("Nothing hidden. %s-click a quest that needs attention to hide it."):format(key == "alt" and "Alt" or "Ctrl"))
        empty:SetShown(#list == 0)
        all:SetShown(#list > 1)
        local bottom = y - math.max(#list, 1) * (height + 4)
        all:ClearAllPoints()
        all:SetPoint("TOPLEFT", UI.PAD, bottom - 10)
        if panel.hcSetBottom then panel.hcSetBottom(bottom - 48) end
        return bottom - 48
    end
    UI.OnRefresh(panel, render)
    local function refresh() if panel.hcRefreshAll then panel.hcRefreshAll() end end
    local function export() ns.HiddenChanged = refresh end
    -- A theme's own copy of this page takes over when it comes back.
    panel.hcRestore = export
    export()
    panel.hiddenRows = rows
    return render()
end

HC.Settings:NewPage({ name = "Quests", description = "What the list shows and how it looks.", tabs = {
    { name = "List", build = listTab },
    { name = "Display", build = displayTab },
    { name = "Controls", build = controlsTab },
    { name = "Hidden", build = hiddenTab },
} })
