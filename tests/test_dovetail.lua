package.path = "./tests/hammercore/?.lua;" .. package.path
local wow = require("wow")
local NAME = "Dovetail"
local TOC = arg[1] or NAME .. "_Camelot.toc" -- Dovetail.toc for Retail

local function equal(actual, expected, label)
    if actual ~= expected then
        error(label .. ": expected " .. tostring(expected) .. ", got " .. tostring(actual), 2)
    end
end

local meta = { Version = "1.0.0" }
for line in io.lines(TOC) do
    local key, value = line:match("^## (X%-Dovetail[%w-]+): (.-)%s*$")
    if key then meta[key] = value end
end
local RETAIL = TOC == NAME .. ".toc"
wow.Install({ [NAME] = meta })
-- Retail's run has typed tooltip lines, and Forever's checks it copes without.
if RETAIL then Enum = Enum or {}; Enum.TooltipDataLineType = { QuestObjective = 8, QuestTitle = 17, QuestPlayer = 18 } end

-- ── A client with a quest log, Zygor and Blizzard's tracker ──
local combat, inGroup, focus, abandoned = false, false, 0, nil
local timers, tick = {}, nil
InCombatLockdown = function() return combat end
IsInGroup = function() return inGroup end
UnitExists = function() return false end
UnitName = function() return "Tester" end
UnitRace = function() return "Troll", "Troll", 8 end; UnitClass = function() return "Mage", "MAGE", 8 end
local myLevel = 20; UnitLevel = function() return myLevel end
UnitFactionGroup = function() return "Horde" end
GetRealmName = function() return "Realm" end
GetRealZoneText = function() return "Westfall" end
IsModifiedClick = function() return false end
STANDARD_TEXT_FONT = "font"
UIParent:SetSize(1920, 1080)
C_Timer = { After = function(_, fn) timers[#timers + 1] = fn end,
    NewTicker = function(_, fn) tick = fn end }
GetTime = function() return 10 end
local function flush() local run = timers; timers = {}; for _, fn in ipairs(run) do fn() end end
hooksecurefunc = function(object, name, fn)
    local original = object[name]
    object[name] = function(...) original(...); fn(...) end
end

local log = {
    { isHeader = true, title = "Elwynn" },
    { questID = 1, title = "Wolves", level = 5, objectives = {
        { text = "Wolves slain: 3/8", numFulfilled = 3, numRequired = 8 },
        { text = "Report", finished = true, numFulfilled = 1, numRequired = 1 } } },
    { isHeader = true, title = "Westfall" },
    { questID = 2, title = "Harvest", level = 12, complete = true },
    { questID = 3, title = "Spare", level = 11, objectives = { { text = "Oats: 0/1", numRequired = 1 } } },
    { questID = 4, title = "Hidden", level = 1, isHidden = true },
}
local watches = { 1, 2 }
local function find(id) for i, q in ipairs(log) do if q.questID == id then return i, q end end end
C_QuestLog = {
    IsQuestFlaggedCompleted = function() return false end,
    GetNumQuestLogEntries = function() return #log end,
    GetInfo = function(i) return log[i] end,
    GetNumQuestWatches = function() return #watches end,
    GetQuestIDForQuestWatchIndex = function(i) return watches[i] end,
    GetTitleForQuestID = function(id) return select(2, find(id)).title end,
    GetQuestDifficultyLevel = function(id) return select(2, find(id)).level end,
    IsComplete = function(id) return select(2, find(id)).complete end,
    IsFailed = function() return false end,
    GetQuestObjectives = function(id) return select(2, find(id)).objectives end,
    GetLogIndexForQuestID = function(id) return (find(id)) end,
    IsPushableQuest = function() return true end,
    AddQuestWatch = function(id) watches[#watches + 1] = id end,
    RemoveQuestWatch = function(id)
        for i, w in ipairs(watches) do if w == id then table.remove(watches, i) end end
    end,
    SetSelectedQuest = function(id) abandoned = id end,
    SetAbandonQuest = function() end, AbandonQuest = function() end,
}
C_SuperTrack = { GetSuperTrackedQuestID = function() return focus end,
    SetSuperTrackedQuestID = function(id) focus = id end }
GetQuestLogSpecialItemInfo = function(i)
    if log[i].questID == 1 then return "|Hitem:77:0|h[Horn]|h", 1, 0, false end
end

local master = CreateFrame("Frame", "ZygorGuidesViewerFrameMaster", UIParent)
local function zygorFrame()
    local f = CreateFrame("Frame", "ZygorGuidesViewerFrame", master)
    f:SetSize(320, 300)
    f.bottom = 500
    f.GetBottom = function(self) return self.bottom end
    f.GetTop = function(self) return self.bottom + 300 end
    f.IsVisible = function(self) return self.shown and master.shown end
    return f
end
local style = { StepBackdropColor = { 0.1, 0.1, 0.1, 1 } }
ZGV = { Font = "zygor", FontBold = "zygorb", Frame = zygorFrame(),
    db = { profile = { fontsize = 11, opacitymain = 0.6 } }, UI = { SkinData = function(k) return style[k] end } }

local function header()
    local h = CreateFrame("Frame"); h.MinimizeButton = CreateFrame("Button"); return h
end
local block = { HeaderButton = CreateFrame("Button") }
QuestObjectiveTracker = CreateFrame("Frame")
QuestObjectiveTracker.Header = header()
QuestObjectiveTracker.usedBlocks = { t = { block } }
QuestObjectiveTracker.AddBlock = function() end
ScenarioObjectiveTracker = CreateFrame("Frame")
ObjectiveTrackerFrame = CreateFrame("Frame")
ObjectiveTrackerFrame.Header = header()
ObjectiveTrackerFrame.Hide = function() error("the managed tracker must never be hidden") end

local hooked
Enum = Enum or {}; Enum.TooltipDataType = { Item = 0 }
TooltipDataProcessor = { AddTooltipPostCall = function(_, fn) hooked = fn end }

-- ── Load as the TOC does ──────────────────────────────────────────────────
local ns = wow.LoadHammerCore("Libs/HammerCore", NAME)
for line in io.lines(TOC) do
    if line:match("^[%w_]+%.lua") then
        assert(loadfile((line:gsub("%s+$", ""))))(NAME, ns)
        if RETAIL then equal(ns.QuestData, nil, "Retail has no list") end
        if not RETAIL and line:find("QuestData", 1, true) then
            local lines, whole = 0, 0
            for one in ns.QuestData:gmatch("[^\n]+") do
                lines = lines + 1
                if one:match("^%d+|%d*|[%d.]*|[%d.]*|[AH]?|[%d ]*|[%d ]*|[%d ]*|%d*|%d*|[^|]*|[^|]+$") then whole = whole + 1 end
            end
            equal(whole, lines, "every quest in the list reads"); assert(lines > 4000, "and there are plenty")
            local rows = 0
            for one in ns.QuestItems:gmatch("[^\n]+") do
                rows = rows + 1; assert(one:match("^%d+|%d[%d ]*$"), "every quest item reads: " .. one)
            end
            assert(rows > 2000, "and there are plenty")
            -- Repeatable, so missing from the game's own table of quests
            assert(("\n" .. ns.QuestItems):find("\n6172|1423\n", 1, true) and ("\n" .. ns.QuestData):find("\n1423|[^\n]*|The Lost Supplies\n"), "Lost Supplies is for a quest")
            ns.QuestItems = "731|921\n732|921 902\n733|3\n734|901 903 904 921 922\n741|913 914\n"
            ns.QuestData = table.concat({ "901|1411|10.5|20.5|H|||||10||Listed Boars", "902|1411|1|2|A|||||||Listed Alliance",
                "903|1411|1|2||5 9||||||Listed Priests", "904|||||8 9|2 8|901||||Listed Crabs", "905||||||1 2|||||Listed Humans",
                "906|||||||901 904|1|||Listed Either", "907|||||||901 902 904|2|||Listed Some", "908|1411|1|2||||||||Listed Moved",
                "909|||||||||||Listed Wrongly", "910|||||5||||||Listed Ours",
                "921|1436|5|6||||||30||Westfall Stew", "922|||||||||||Gooey Pie",
                "911|1411|3|4||||||30|Deadmines|Delving One", "912|||||||911||12|Raid|Delving Two",
                "913|||||8||||||Mage Calling", "914|||||||||||Elven Calling" }, "\n") .. "\n"
        end
    end
end
equal(ns.DEFAULTS.show, "all", "shows every quest out of the box")
equal(ns.DEFAULTS.zoneOnly, true, "in this zone only")
equal(ns.DEFAULTS.sort, "distance", "nearest first")
-- The checks below start from the plainest view.
DovetailDB = { show = "tracked", zoneOnly = false, sort = "tracked", fixedHeight = true,
    foldDungeon = true, foldRaid = true }
local fire = ns.loader.scripts.OnEvent
fire(ns.loader, "ADDON_LOADED", NAME)
fire(ns.loader, "PLAYER_LOGIN")
local S, panel = ns.Dock, ns.Dock.panel
for _, key in ipairs({ "inDungeon", "inMythic", "inKeystone", "inRaid" }) do equal(ns.db[key], "collapse", key .. " keeps 1.0.0's choice") end
equal(ns.db.inDelve, "open", "other places stay open"); equal(ns.db.foldDungeon, nil, "and the old switches go")
equal(ns.db.fixedHeight, nil, "the old fixed height goes"); equal(ns.db.fitHeight, true, "and the list fits its quests")
panel.SetParent = function(self, parent) self.parent = parent end
-- A child is visible only while Zygor's window is.
panel.IsVisible = function(self) return self.shown and (self.parent == UIParent or self.parent:IsVisible()) end

local function texts()
    local out = {}
    for i = 1, S.used do out[i] = S.rows[i].text.text end
    return table.concat(out, "|")
end
local function row(text)
    for i = 1, S.used do if S.rows[i].text.text == text then return S.rows[i] end end
    error("no row: " .. text .. " in " .. texts(), 2)
end

-- Docking and content
equal(panel.parent, ZGV.Frame, "docks to Zygor's window")
equal(panel:GetPoint(), "TOPLEFT", "sits below it")
equal(select(3, panel:GetPoint()), "BOTTOMLEFT", "touches its bottom edge")
equal(texts(), "Westfall|[12] Harvest|- Ready for turn-in|Elwynn|[5] Wolves|- Wolves slain: 3/8|- Report",
    "tracked quests, current zone first")
equal(row("[12] Harvest").text.textColour[2], 0.82, "finished quests keep their colour")

-- Other lists
equal(QuestObjectiveTracker.alpha, 0, "Blizzard's quests go transparent")
equal(block.HeaderButton.mouseEnabled, false, "and stop taking clicks")
equal(ScenarioObjectiveTracker.alpha, nil, "scenario tracking is untouched")
QuestObjectiveTracker:SetAlpha(1)
equal(QuestObjectiveTracker.alpha, 0, "and stay transparent when Blizzard resets them")
block.HeaderButton:EnableMouse(true)
QuestObjectiveTracker:AddBlock(block)
equal(block.HeaderButton.mouseEnabled, false, "a reused block is silenced again")

-- Mouse
wow.Click(row("[5] Wolves")); equal(focus, 1, "left-click focuses")
wow.Click(row("[5] Wolves")); equal(focus, 0, "and unfocuses")
wow.Click(row("Elwynn"))
equal(texts(), "Westfall|[12] Harvest|- Ready for turn-in|Elwynn (1)", "zones fold")
wow.Click(row("Elwynn (1)"))
wow.Click(row("[5] Wolves").fold)
equal(texts(), "Westfall|[12] Harvest|- Ready for turn-in|Elwynn|[5] Wolves", "quests fold")
wow.Click(row("[5] Wolves").fold)
wow.Click(panel.header); equal(panel.height, 22, "the header folds everything")
equal(ns.Items.shown, 0, "folded lists show no item buttons")
wow.Click(panel.header); assert(panel.height > 60, "and unfolds it")

-- Menu actions
S:QuestMenu(ns.Quests.list[1])
ns.Quests:SetPinned(1, true)
equal(texts():match("^[^|]+|[^|]+"), "Pinned|[5] Wolves", "pinned quests lead")
ns.Quests:SetWatched(1, false)
equal(texts(), "Westfall|[12] Harvest|- Ready for turn-in", "stop tracking also unpins")
ns.Quests:SetWatched(1, true)
equal(ns.Quests:CanShare(1), false, "no sharing alone")
inGroup = true; equal(ns.Quests:CanShare(1), true, "sharing in a group"); inGroup = false
ns.Quests:Abandon(1)
equal(abandoned, nil, "abandoning asks first")
ns.HammerCore.Dialog.current.onAccept()
equal(abandoned, 1, "then abandons that quest")

-- Settings each take effect
ns.db.show = "all"; ns.Refresh()
assert(texts():find("Spare", 1, true) and not texts():find("Hidden", 1, true), "all quests, bar hidden ones")
ns.db.show, ns.db.hideFinished, ns.db.showLevel, ns.db.groupByZone = "tracked", true, false, false; ns.Refresh()
equal(texts(), "Harvest|- Ready for turn-in|Wolves|- Wolves slain: 3/8", "list options apply")
ns.db.hideFinished, ns.db.showLevel, ns.db.groupByZone = false, true, true; ns.Refresh()

-- Zone filter and limit
C_Map = { GetBestMapForUnit = function() return 7 end, GetMapInfo = function(id) return id == 1411 and { name = "Durotar" } or nil end }
C_QuestLog.GetQuestsOnMap = function() return {} end
ns.db.zoneOnly = true; ns.Refresh()
equal(texts(), "Westfall|[12] Harvest|- Ready for turn-in", "only this zone")
equal(panel.header.count.text, "|cffffd1001|r / 1", "ready out of those shown")
local lines, addLine = {}, GameTooltip.AddLine
GameTooltip.AddLine = function(_, text) lines[#lines + 1] = text end
panel.header.scripts.OnEnter(panel.header); GameTooltip.AddLine = addLine
equal(table.concat(lines, "|"), "1 ready to hand in|1 shown|1 hidden by filters", "hovering says what's hidden")
panel.header.scripts.OnLeave(panel.header)
ns.db.readyCount = false; ns.Refresh(); equal(tostring(panel.header.count.text), "1", "or just the total"); ns.db.readyCount = true
log[4].complete = false; ns.Refresh(); equal(panel.header.count.text, "|cff9999990|r / 1", "none ready")
log[4].complete = true; ns.Refresh()
C_QuestLog.GetQuestsOnMap = function() return { { questID = 1 } } end; ns.Refresh()
assert(texts():find("Wolves", 1, true), "a quest with work here counts as here")
C_QuestLog.GetQuestsOnMap = function() return {} end
focus = 1; ns.Refresh(); assert(texts():find("Wolves", 1, true), "the focused quest stays")
focus = 0; watches = { 1 }; ns.Refresh()
equal(S.used, 0, "nothing here"); equal(panel.shown, true, "but the header stays to undo it")
watches = { 1, 2 }; ns.db.zoneOnly, ns.db.maxQuests = false, 1; ns.Refresh()
equal(texts(), "Westfall|[12] Harvest|- Ready for turn-in", "the limit keeps the first quests")
focus = 1; ns.Refresh(); assert(texts():find("Wolves", 1, true), "and never drops the focused one")
equal(ns.Quests.count, 1, "within the limit")
focus, ns.db.maxQuests = 0, 0; ns.Refresh()

-- Zygor's current step
local function goal(id, status) return { questid = id, status = status } end
equal(row("[5] Wolves").guide.shown, false, "no step, no highlight")
ZGV.CurrentStep = { goals = { goal("1", "incomplete"), goal("2", "hidden"), { text = "note" } } }
tick()
equal(row("[5] Wolves").guide.shown, true, "a new step highlights its quest by itself")
equal(row("- Report").guide.shown, true, "objectives included")
equal(row("[12] Harvest").guide.shown, false, "hidden goals don't count")
ZGV.CurrentStep.goals[1].questid = nil
ZGV.CurrentStickies = { { goals = { goal(1, "incomplete") } } }; tick()
equal(row("[5] Wolves").guide.shown, true, "sticky steps count")
ns.db.guideMark = false; ns.Refresh(); equal(row("[5] Wolves").guide.shown, false, "highlight off")
ns.db.guideMark, ns.db.guideFirst = true, true; ns.Refresh()
equal(texts():match("^[^|]+|[^|]+"), "Guide step|[5] Wolves", "guide quests can lead")
ns.db.guideFirst, ns.db.guideOnly = false, true; ns.Refresh()
equal(ns.Quests.count, 1, "only guide quests"); ns.db.guideOnly = false
ZGV.CurrentStickies, ZGV.CurrentStep = nil, nil; tick()

-- Low level
C_QuestLog.IsQuestTrivial = function(id) return id == 1 end
ns.db.hideLow = true; ns.Refresh()
assert(not texts():find("Wolves", 1, true), "grey quests hide"); ns.db.hideLow = false

-- Nearest
local far, moving = { [1] = 5, [2] = 9 }, false
IsPlayerMoving = function() return moving end
C_QuestLog.GetDistanceSqToQuest = function(id) return far[id] or 0, far[id] ~= nil end
ns.db.sort, ns.db.currentZoneFirst = "distance", false; ns.Refresh()
equal(texts():match("^[^|]+"), "Elwynn", "the zone with the nearest quest leads")
far[1], moving = 50, true; ns.Refresh()
equal(texts():match("^[^|]+"), "Elwynn", "the order holds while moving")
moving = false; S.events.scripts.OnEvent(S.events, "PLAYER_STOPPED_MOVING"); flush()
equal(texts():match("^[^|]+"), "Westfall", "and updates when you stop")
ns.db.groupByZone = false; far[1] = 1; ns.Refresh()
equal(texts():match("^[^|]+"), "[5] Wolves", "nearest first without zones")
ns.db.sort, ns.db.currentZoneFirst, ns.db.groupByZone = "tracked", true, true; ns.Refresh()

equal(row("Westfall").text.textColour[1], row("Westfall").text.textColour[3], "zone headings are neutral")

-- Filter bar
local chips = panel.bar.chips
for _, chip in ipairs(chips) do chip.dot.SetVertexColor = function(self, ...) self.vertex = { ... } end end
S:PaintBar()
equal(panel.bar.shown, true, "the filter bar shows")
equal(chips[1].dot.vertex[2], 0.85, "tracked has a green light"); equal(chips[2].dot.vertex[2], 0.32, "zone's is out")
for index, chip in ipairs(chips) do
    local before = chip.filter.get()
    wow.Click(chip); equal(chip.filter.get(), not before, "chip " .. index .. " flips")
    wow.Click(chip); equal(chip.filter.get(), before, "chip " .. index .. " flips back")
end
-- More: kinds of quest, and whatever didn't fit
local function more(text)
    local open = ns.HammerCore.Menu.Open
    local list
    ns.HammerCore.Menu.Open = function(_, items) list = items end
    wow.Click(panel.bar.more)
    ns.HammerCore.Menu.Open = open
    for _, item in ipairs(list) do if item.text == text then return item end end
end
local function lit() return panel.bar.more.dot.vertex[2] == 0.85 end
panel.bar.more.dot.SetVertexColor = chips[1].dot.SetVertexColor
ns.Refresh(); equal(lit(), false, "nothing hidden behind More")
equal(more("World quests") ~= nil, RETAIL, "world quests are Retail's"); equal(more("Bonus objectives") ~= nil, RETAIL, "bonus ones too")
for _, case in ipairs({ { "Daily quests", 1 }, { "Weekly quests", 2 } }) do
    log[2].frequency = case[2]
    more(case[1]).func(); assert(not texts():find("Wolves", 1, true), case[1] .. " can go"); equal(lit(), true, "and More lights")
    ns.db.maxQuests = 0; assert(texts():find("Harvest", 1, true), "others stay"); equal(ns.Quests.total, 2, "still counted as hidden")
    focus = 1; ns.Refresh(); assert(texts():find("Wolves", 1, true), "a focused one stays"); focus = 0
    more(case[1]).func(); assert(texts():find("Wolves", 1, true), "and come back")
end
log[2].frequency = nil
-- Collapse objectives
local open = texts()
more("Collapse objectives").func()
equal(texts(), "Westfall|[12] Harvest|Elwynn|[5] Wolves", "only titles are left"); equal(lit(), false, "nothing is hidden, so More stays unlit")
wow.Click(row("[5] Wolves").fold)
assert(texts():find("Wolves slain", 1, true), "the arrow opens one"); assert(not texts():find("Ready", 1, true), "and only that one")
wow.Click(row("Elwynn")); assert(texts():find("Elwynn (1)", 1, true), "headings still fold"); wow.Click(row("Elwynn (1)"))
more("Collapse objectives").func(); equal(texts(), open, "all come back")
more("Collapse objectives").func(); assert(not texts():find("Wolves slain", 1, true), "it starts collapsed again")
do -- Open once started
    local wolves, report, char = log[2].objectives[1], log[2].objectives[2], ns.Char()
    local function open() return texts():find("Wolves slain", 1, true) ~= nil end
    local function progress(have, done) wolves.numFulfilled, report.finished, report.numFulfilled = have, done, done and 1 or 0; ns.Refresh() end
    local function arrow() wow.Click(row("[5] Wolves").fold) end
    progress(0, false); equal(open(), false, "off, it stays shut")
    ns.db.openStarted = true; ns.Refresh(); equal(open(), false, "0 of 8 is shut")
    assert(texts():find("Ready", 1, true), "a finished quest is open")
    progress(1, false); equal(open(), true, "1 of 8 opens it")
    progress(0, true); equal(open(), true, "so does another objective")
    ns.db.hideFinished = true; ns.Refresh(); equal(open(), true, "even one that's hidden"); ns.db.hideFinished = false
    progress(1, false); arrow(); equal(open(), false, "the arrow shuts it")
    progress(2, false); equal(open(), false, "and more progress leaves it shut")
    arrow(); equal(open(), true, "until the arrow opens it"); equal(char.opened[1], nil, "with nothing left to remember")
    progress(0, false); arrow(); equal(open(), true, "the arrow opens one early")
    progress(1, false); equal(open(), true, "and it stays open"); progress(0, false)
    arrow(); equal(open(), false, "shut again"); progress(1, false); equal(open(), true, "it still opens when started")
    ns.db.openStarted = false; progress(3, true); equal(open(), false, "off again, titles only")
end
local objectives = ns.Quests.list[1].objectives
objectives[#objectives + 1] = { text = "5:00", timer = 300, state = "alert" }
S:Layout(ns.Quests.list); assert(texts():find("5:00", 1, true), "a clock stays"); assert(not texts():find("Ready", 1, true), "without the rest")
more("Collapse objectives").func(); equal(texts(), open, "back to normal")
equal(more("Only this zone"), nil, "a filter that fits isn't repeated")
local wide = S.width
S.width = 60; S:PaintBar(); equal(chips[2].shown, false, "a narrow window pushes filters off")
equal(more("Only this zone").checked, false, "into the menu")
S.width = wide; S:PaintBar(); equal(chips[2].shown, true, "until there's room")

do -- Search
    local glass, box, db, char = panel.header.search, panel.search, ns.db, ns.Char()
    local focused = false
    box.SetFocus = function() focused = true end; box.ClearFocus = function() focused = false end
    box.HasFocus = function() return focused end
    local function type_(text) box:SetText(text); box.scripts.OnTextChanged(box); flush() end
    local before = texts()
    equal(glass.shown, true, "a magnifying glass by default"); equal(box.shown, false, "with its box shut")
    db.zoneOnly, db.show, db.maxQuests = true, "tracked", 1; ns.Refresh()
    wow.Click(glass)
    focused = false; flush(); equal(focused, true, "and takes the keyboard back if it's lost on opening")
    glass.IsMouseOver = function() return true end; box.scripts.OnEvent(box); equal(focused, true, "the glass isn't elsewhere"); glass.IsMouseOver = nil
    equal(box.shown, true, "a click opens the box"); equal(focused, true, "ready to type"); equal(panel.bar.shown, false, "in the filters' place")
    type_("SPARE"); equal(texts(), "Westfall|[11] Spare|- Oats: 0/1", "finds what every filter hides, in any case")
    type_("westfall"); assert(texts():find("Harvest", 1, true) and texts():find("Spare", 1, true), "by zone, past the limit")
    assert(not texts():find("Wolves", 1, true), "and nothing else")
    db.collapseObjectives = true; char.folded["z:Westfall"] = true
    type_("oats"); equal(texts(), "Westfall|[11] Spare|- Oats: 0/1", "by objective, which opens along with its zone")
    equal(row("[11] Spare").fold.shown, false, "with no arrow to shut it")
    S:Fold("z:Westfall"); S:Fold(3); equal(char.folded["z:Westfall"], true, "folds aren't touched"); equal(char.opened[3], nil, "nor are quests")
    type_("spare"); equal(texts(), "Westfall|[11] Spare", "a title match stays collapsed")
    type_("westfall oats"); equal(ns.Quests.count, 1, "every word counts"); type_("wolves oats"); equal(ns.Quests.count, 0, "not just one")
    equal(panel.none.shown, true, "nothing found says so"); equal(panel.shown, true, "and keeps the window")
    type_("%d("); equal(ns.Quests.count, 0, "symbols are only text")
    box.IsMouseOver = function() return true end; focused = true
    box.scripts.OnEvent(box); equal(focused, true, "a click in the box keeps the keyboard")
    box.IsMouseOver = function() return false end; box.scripts.OnEvent(box); equal(focused, false, "one elsewhere gives it back")
    db.collapseObjectives, char.folded["z:Westfall"] = false, nil
    db.zoneOnly, db.show, db.maxQuests = false, "tracked", 0
    box.scripts.OnEscapePressed(box)
    equal(box.shown, false, "Escape shuts it"); equal(panel.none.shown, false, "message too"); equal(panel.bar.shown, true, "the filters return")
    equal(texts(), before, "and so does the list")

    SlashCmdList.DOVETAIL("search spare"); equal(ns.Quests.count, 1, "by command")
    wow.Click(panel.header); equal(S.searching, false, "collapsing ends it"); equal(panel.height, 22, "and collapses")
    wow.Click(glass); assert(panel.height > 22, "searching opens a collapsed list")
    wow.Click(glass); equal(panel.height, 22, "until it's done"); wow.Click(panel.header); equal(texts(), before, "open again")

    wow.Click(glass); type_("spare"); combat = true
    S.events.scripts.OnEvent(S.events, "PLAYER_REGEN_DISABLED")
    equal(focused, false, "a fight takes the keyboard back"); equal(ns.Quests.count, 1, "but keeps the search")
    combat = false; S.events.scripts.OnEvent(S.events, "PLAYER_REGEN_ENABLED")
    db.foldCombat, combat = true, true; S.events.scripts.OnEvent(S.events, "PLAYER_REGEN_DISABLED")
    equal(panel.height, 22, "unless fights collapse the list"); equal(S.searching, false, "which ends it")
    wow.Click(glass); assert(panel.height > 22, "though it can start mid-fight"); tick(); equal(S.searching, true, "and last")
    wow.Click(glass); equal(panel.height, 22, "then collapse again")
    combat = false; S.events.scripts.OnEvent(S.events, "PLAYER_REGEN_ENABLED"); db.foldCombat = false; ns.Refresh()
    db.searchButton = false; ns.Refresh(); equal(glass.shown, false, "the button is optional"); db.searchButton = true; ns.Refresh()
    equal(texts(), before, "nothing left behind")

    -- Left empty
    local now, realTime = 10, GetTime
    GetTime = function() return now end
    wow.Click(glass); now = 39; tick(); equal(box.shown, true, "an empty box waits a while")
    type_("spare"); now = 500; tick(); equal(ns.Quests.count, 1, "and for good with words in it")
    type_(""); now = 529; tick(); equal(box.shown, true, "clearing them starts the wait again")
    now = 530; tick(); equal(box.shown, false, "then it closes"); equal(focused, false, "and lets go of the keyboard")
    equal(panel.bar.shown, true, "with the filters back"); equal(texts(), before, "and the list as it was")
    db.searchIdle = 0; wow.Click(glass); now = 9999; tick(); equal(box.shown, true, "or never, if you like")
    wow.Click(glass); db.searchIdle, GetTime = 30, realTime

    -- Quests that aren't in the log
    local done = { [102] = true }
    equal(db.findDone, true, "completed quests are found to begin with"); db.findDone = false
    C_QuestLog.IsQuestFlaggedCompleted = function(id) return done[id] or false end
    wow.Click(glass); type_("listed")
    equal(texts(), RETAIL and "" or "Not started|Listed Boars|- Durotar 10.5, 20.5|Listed Crabs|- After Listed Boars|"
        .. "Listed Either|- After Listed Boars or Listed Crabs|Listed Moved|- Durotar 1.0, 2.0|Listed Some|Listed Wrongly",
        "Forever has its own list, less other factions, classes and races")
    wow.Click(glass); equal(ns.QuestData, nil, "which is let go once read")

    -- The search's own filters
    do
        local find, zone, tagged = panel.find, GetRealZoneText, {}
        local realTag = C_QuestLog.GetQuestTagInfo
        C_QuestLog.GetQuestTagInfo = function(id) return tagged[id] and { tagID = tagged[id] } or nil end
        local chip = {}
        for _, one in ipairs(find.chips) do chip[one.filter.text] = one; one.dot.SetVertexColor = function(self, ...) self.vertex = { ... } end end
        local function press(name) wow.Click(chip[name]); flush() end
        equal(find.shown, false, "no row until a search opens"); local low = S:BarRoom()
        wow.Click(glass); equal(find.shown, true, "then there is"); equal(texts(), before, "all off to begin with")
        assert(S:BarRoom() > low, "with room of its own")
        equal(chip["Zone"].shown, true, "zone always applies"); for _, name in ipairs({ "In log", "New", "Can start" }) do equal(chip[name].shown, true, name .. " too, with a list or Zygor") end
        db.searchAll = false; ns.Refresh()
        for _, name in ipairs({ "In log", "New", "Can start" }) do equal(chip[name].shown, false, name .. " needs somewhere to look") end
        db.searchAll = true; ns.Refresh()
        local saved = db.zoneOnly
        press("Zone"); equal(db.findZone, true, "a click turns one on"); equal(db.zoneOnly, saved, "the list's own is left alone")
        equal(chip["Zone"].dot.vertex[2], 0.85, "and lights it")
        assert(texts():find("Harvest", 1, true) and texts():find("Spare", 1, true), "this zone, with nothing typed")
        assert(not texts():find("Wolves", 1, true), "and nowhere else")
        type_("spare"); equal(ns.Quests.count, 1, "words narrow it"); type_("wolves"); equal(ns.Quests.count, 0, "and don't widen it")
        type_("")
        tagged[3] = 81; press("Zone"); press("Dungeon"); assert(texts():find("Spare", 1, true) and not texts():find("Harvest", 1, true), "the game says what's a dungeon quest")
        tagged[3] = 62; ns.Refresh(); assert(texts():find("Spare", 1, true), "raids count"); tagged[3] = 1; ns.Refresh()
        assert(not texts():find("Spare", 1, true), "groups don't")
        if RETAIL then equal(texts(), "", "nothing else is known on Retail"); equal(panel.none.shown, true, "and it says so") end
        if not RETAIL then
            equal(texts(), "Not started|Delving One|- Durotar 3.0, 4.0|- Deadmines|- From level 30|Delving Two|- Raid|- After Delving One", "ones to come, and what they need")
            press("Can start"); equal(texts(), "", "neither can be started")
            myLevel = 30; ns.Refresh(); assert(texts():find("Delving One", 1, true) and not texts():find("Two", 1, true), "until you're old enough")
            done[911] = true; ns.Refresh(); equal(texts(), "Not started|Delving Two|- Raid", "and have done the first"); done[911], myLevel = nil, 20
            press("Can start"); press("Dungeon"); type_("deadmines"); assert(texts():find("Delving One", 1, true), "a dungeon's name finds its quests")
            type_("listed"); press("Can start")
            equal(texts(), "Not started|Listed Boars|- Durotar 10.5, 20.5|Listed Moved|- Durotar 1.0, 2.0|Listed Wrongly", "chains hold back the rest, even one with no words for it")
            done[901] = true; ns.Refresh(); assert(texts():find("Either", 1, true), "one of two will do"); assert(not texts():find("Some", 1, true), "one of the two it needs won't")
            done[904] = true; ns.Refresh(); assert(texts():find("Some", 1, true), "both will"); done[901], done[904] = nil, nil
            press("Can start"); type_(""); press("New")
            equal(texts(), "", "New by itself waits for words"); equal(panel.none.text, "Type 3 letters, or pick Zone", "and asks for them")
            type_("spare"); equal(texts(), "", "leaving out what you have"); type_("")
            GetRealZoneText = function() return "Durotar" end
            press("Zone"); equal(texts(), "Not started|Delving One|- Durotar 3.0, 4.0|- Deadmines|- From level 30|Listed Boars|- Durotar 10.5, 20.5|Listed Moved|- Durotar 1.0, 2.0",
                "everything to pick up here")
            press("Can start"); assert(not texts():find("Delving", 1, true) and texts():find("Boars", 1, true), "that you can start"); press("Can start")
            GetRealZoneText = zone; press("Zone")
            press("In log"); equal(db.findWhich, "log", "In log takes over from New"); equal(chip["New"].dot.vertex[2], 0.32, "which goes out")
            type_("listed"); equal(texts(), "", "only what you have"); type_("spare"); equal(ns.Quests.count, 1, "is found")
            db.searchAll = false; ns.Refresh(); equal(chip["In log"].shown, false, "with nowhere else to look it's put away")
            db.findWhich = "new"; ns.Refresh(); equal(ns.Quests.count, 1, "and does nothing"); db.searchAll, db.findWhich = true, "all"
            type_("")
        else press("Dungeon") end
        -- Completed quests
        if not RETAIL then
            done[901], done[911] = true, true
            type_("listed boars"); equal(texts(), "", "left out with Done off")
            press("Done"); equal(db.findDone, true, "one click"); equal(texts(), "Completed|Listed Boars|- Durotar 10.5, 20.5", "brings them back")
            equal(S.rows[2].icon.mark.texture, "Interface\\RaidFrame\\ReadyCheck-Ready", "with a tick")
            local icons = db.icons; db.icons = false; ns.Refresh()
            assert(S.rows[2].text.text:find("ReadyCheck-Ready", 1, true), "even without icons"); db.icons = icons
            type_("delving"); equal(texts(), "Not started|Delving Two|- Raid|Completed|Delving One|- Durotar 3.0, 4.0|- Deadmines", "after the rest, without what they needed")
            press("New"); assert(not texts():find("Completed", 1, true), "New leaves them out"); press("New")
            press("Can start"); assert(not texts():find("Completed", 1, true), "so does Can start"); press("Can start")
            press("In log"); equal(texts(), "", "and In log"); press("In log")
            type_(""); equal(texts(), before, "Done alone doesn't start a search")
            db.searchFilters = false; type_("delving"); assert(texts():find("Completed", 1, true), "it works with the row hidden"); db.searchFilters = true
            done[901], done[911] = nil, nil; db.findDone = false; type_("")
        end
        -- Remembered, and closing by itself
        local now, realTime = 10, GetTime
        GetTime = function() return now end
        press("Zone"); wow.Click(glass); equal(find.shown, false, "the row goes with the box"); equal(texts(), before, "and the list is itself again")
        wow.Click(glass); equal(db.findZone, true, "a filter is remembered"); now = 100; tick(); equal(box.shown, true, "one that's showing something keeps the box open")
        box.scripts.OnEnterPressed(box); equal(box.shown, true, "as does Enter")
        press("Zone"); now = 125; tick(); equal(box.shown, true, "a click starts the wait again"); now = 131; tick(); equal(box.shown, false, "then it closes")
        GetTime = realTime
        -- A narrow window
        wow.Click(glass); local wide = S.width
        S.width = 2000; S:PaintBar(find); equal(find.more.shown, false, "no More when they all fit")
        S.width = 60; S:PaintBar(find); equal(find.more.shown, true, "or one when they don't"); equal(chip["Dungeon"].shown, false, "with the last ones in it")
        local open, list = ns.HammerCore.Menu.Open, nil
        ns.HammerCore.Menu.Open = function(_, items) list = items end; wow.Click(find.more); ns.HammerCore.Menu.Open = open
        equal(list[#list].text, "Completed", "by name"); equal(list[#list - 1].text, "Dungeon", "in order"); list[#list - 1].func(); equal(db.findDungeon, true, "and they work from there"); db.findDungeon = false
        S.width = wide
        -- The setting
        db.findZone, db.searchFilters = true, false; ns.Refresh(); equal(find.shown, false, "the row can go"); equal(texts(), before, "and its filters with it")
        db.findZone, db.searchFilters = false, true; wow.Click(glass); equal(texts(), before, "nothing left behind")
        C_QuestLog.GetQuestTagInfo = realTag; done[911], done[912] = true, true
    end

    local many = {}
    for i = 1, 40 do many[i] = ("accept Errand %02d##%d |goto Durotar 1,2"):format(i, 500 + i) end
    ZGV.registeredguides = { { missing = true }, { rawdata = table.concat({ "step",
        "accept Hidden Foes##101 |goto Orgrimmar/0 31.75,37.82 |only if Troll Mage", "step",
        "\taccept Finished Foes##102\t|goto Nagrand D 1.5,2.5", "\taccept Later Foes##103 |goto Westfall,48.30,74.30 |or",
        "accept Priest Foes##104 |goto Westfall 1,2 |only if Priest", "accept Gated Foes##105 |only if completedq(9)",
        "step", "accept Rogue Foes##106", "|only if not Mage", "step", "accept Troll Foes##107", "|only if Priest or Troll", "step",
        "talk to him to accept Fake Foes##108", "accept Spare##3 |goto Westfall 1,2",
        "step", "accept Listed Moved##908 |goto Westfall 3,4", "step", "accept Listed Wrongly##909 |only if Priest",
        "step", "accept Listed Ours##910 |goto Westfall 5,6",
        "step", "accept Mage Calling##913", "|only if NightElf Mage", "step", "accept Elven Calling##914 |only if Skyborne" }, "\n") },
        { rawdata = table.concat(many, "\n", 1, 20) .. "\n" .. ("accept "):rep(300000) .. "\n" .. table.concat(many, "\n", 21) } }
    ZGV.Chains = { [103] = { "AND", 101, 102 }, [107] = { "OR", 101, 102 }, [105] = "101" }
    wow.Click(glass); equal(ns.Catalogue.busy, true, "guides are read as a search opens")
    box:SetText("foes"); box.scripts.OnTextChanged(box); ns.Refresh(); equal(panel.none.text, "Still looking...", "and says so meanwhile")
    flush(); equal(ns.Catalogue.busy, true, "a long guide takes several frames"); for _ = 1, 4 do flush() end; equal(ns.Catalogue.busy, false, "then it's done")
    equal(texts(), "Not started|Later Foes|- Westfall 48.3, 74.3|- After Hidden Foes|Gated Foes|- After Hidden Foes|"
        .. "Hidden Foes|- Orgrimmar 31.8, 37.8|Troll Foes", "ones you could take, this zone's first")
    local found = row("Later Foes")
    equal(found.fold.shown, false, "nothing to fold"); equal(ns.Quests.count, 0, "the counts are only the log's")
    if found.icon then equal(found.icon.mark.texture, "Interface\\GossipFrame\\AvailableQuestIcon", "with a plain !") end
    S:Click(found.quest, "LeftButton"); S:Hover(103); S:Unhover(true); equal(focus, 0, "a click does nothing to it")
    type_("spare"); equal(texts(), "Westfall|[11] Spare|- Oats: 0/1", "one you have is listed once")
    type_("oes orgr"); equal(texts(), "Not started|Hidden Foes|- Orgrimmar 31.8, 37.8", "zones count")
    type_("listed moved"); equal(texts(), "Not started|Listed Moved|- Westfall 3.0, 4.0", "Zygor's place wins")
    type_("listed wrongly"); equal(texts(), "", "so does its say on who a quest is for")
    type_("listed ours"); equal(texts(), "Not started|Listed Ours|- Westfall 5.0, 6.0", "both ways")
    type_("calling"); equal(texts(), RETAIL and "" or "Not started|Mage Calling", "but the list knows which classes can, if Zygor only sends one race")
    type_("oe"); equal(texts(), "", "two letters are too few")
    type_("errand"); equal(S.rows[1].text.text, "Not started (25 of 40)", "long lists are cut, and say so")
    type_(""); db.findZone, db.findWhich = true, "new"; ns.Refresh()
    equal(texts(), "Not started|Later Foes|- Westfall 48.3, 74.3|- After Hidden Foes|Listed Moved|- Westfall 3.0, 4.0|Listed Ours|- Westfall 5.0, 6.0",
        "a zone's guide quests, with nothing typed")
    db.findReady = true; ns.Refresh(); assert(not texts():find("Later Foes", 1, true), "Zygor's chains hold one back")
    assert(texts():find("Listed Ours", 1, true), "but not the rest"); db.findZone, db.findWhich, db.findReady = false, "all", false
    done[101] = true; type_("later foes"); equal(texts(), "Not started|Later Foes|- Westfall 48.3, 74.3", "nothing left to do first")
    db.searchAll = false; ns.Refresh(); equal(texts(), "", "it's optional"); db.searchAll = true
    wow.Click(glass); equal(texts(), before, "and gone when it shuts")
    local zgv = ZGV; ZGV = nil; ZygorGuidesViewer = nil; db.standalone = true; ns.Refresh()
    equal(glass.shown, true, "Zygor or not")
    ZGV = zgv; db.standalone = false; ns.Refresh(); equal(texts(), before, "as it was")
end

local tall = panel.height
ns.db.filterBar = false; ns.Refresh()
equal(panel.bar.shown, false, "the bar can go"); equal(tall - panel.height, 17, "and takes its room")
ns.db.filterBar = true; ns.Refresh()

-- Auto-fold
local kind = "none"
IsInInstance = function() return kind ~= "none", kind end
local function event(name, ...) S.events.scripts.OnEvent(S.events, name, ...) end
ns.db.foldCombat = true
combat = true; event("PLAYER_REGEN_DISABLED")
equal(panel.height, 22, "folds in combat"); equal(ns.Items.pending, false, "item buttons hide in time")
equal(ns.Items.shown, 0, "with the list")
wow.Click(panel.header); assert(panel.height > 60, "a click still opens it")
combat = false; event("PLAYER_REGEN_ENABLED"); assert(panel.height > 60, "open again afterwards")
combat = true; event("PLAYER_REGEN_DISABLED"); equal(panel.height, 22, "the next fight folds again")
combat = false; event("PLAYER_REGEN_ENABLED"); assert(panel.height > 60, "and opens")
kind = "party"; tick(); equal(panel.height, 22, "folds in dungeons")
wow.Click(panel.header); combat = true; event("PLAYER_REGEN_DISABLED")
assert(panel.height > 60, "opening it there lasts through fights")
combat = false; event("PLAYER_REGEN_ENABLED")
kind = "raid"; tick(); equal(panel.height, 22, "folds in raids")
kind = "none"; tick(); assert(panel.height > 60, "opens on leaving")
equal(ns.Char().folded.all, nil, "your own fold is untouched")
ns.db.foldCombat = false
for _, key in ipairs({ "inDungeon", "inMythic", "inKeystone", "inRaid" }) do ns.db[key] = "open" end; ns.Refresh()

-- Hiding Zygor by place
do
    local zygor, difficulty, toggles, protected = ZGV.Frame, 1, 0, false
    GetInstanceInfo = function() return "Somewhere", kind, difficulty end
    zygor.IsProtected = function() return protected end
    ZGV.db.keys = { profile = "Default" }
    ZGV.ToggleFrame = function(self) toggles = toggles + 1; self.Frame:SetShown(not self.Frame:IsShown()) end
    local function go(where, level) kind, difficulty = where, level or 1; tick() end
    local function is(shown, why) equal(zygor:IsShown() and true or false, shown, why) end
    ns.db.inDungeon = "hide"
    go("party"); is(true, "waits for Zygor to finish loading"); ZGV.initialized = true
    tick(); is(false, "a dungeon hides Zygor"); equal(S.active, false, "and the list with it")
    equal(QuestObjectiveTracker.alpha, 0, "Blizzard's quests stay away")
    ns.db.blizzardInstead = true; ns.Refresh(); equal(QuestObjectiveTracker.alpha, 1, "unless you want them")
    ns.db.blizzardInstead = false; ns.Refresh()
    tick(); equal(toggles, 1, "once"); go("none"); is(true, "it's back outside"); equal(S.active, true, "with the list")
    equal(next(ns.db.zygorHid), nil, "nothing left to restore")

    go("party"); zygor:Show(); tick(); tick(); is(true, "opening it by hand lasts")
    zygor:Hide(); tick(); go("none"); is(false, "closing it by hand does too")
    go("party"); go("none"); is(false, "one already closed isn't opened")
    zygor:Show(); tick()

    go("party"); S.hiding, S.opened = nil, nil; tick(); is(false, "still hidden after a reload inside")
    S.hiding = nil; go("none"); is(true, "logging in outside brings it back")

    go("party"); ns.db.inDungeon = "open"; ns.Refresh(); is(true, "so does changing the setting")
    ns.db.inDungeon = "hide"; go("none")
    combat, protected = true, true; go("party"); is(true, "a protected window waits out the fight")
    combat = false; tick(); is(false, "then hides")
    combat = true; go("none"); is(false, "and waits to come back"); combat, protected = false, false; tick(); is(true, "then does")

    ns.db.inKeystone = "hide"; ns.db.inDungeon = "open"
    go("party", 23); is(true, "a Mythic dungeon has its own setting")
    go("party", 8); is(not ns.TASKS, "a started key hides it, on Retail"); go("none")
    ns.db.inKeystone = "open"
    for place, key in pairs({ raid = "inRaid", pvp = "inBattleground", scenario = "inDelve", arena = "inArena" }) do
        ns.db[key] = "hide"; go(place)
        is(not (ns.TASKS or place == "raid" or place == "pvp"), key .. " follows its setting")
        ns.db[key] = "open"; go("none"); is(true, "back after " .. place)
    end
    go("neighborhood"); is(true, "housing isn't a place to hide")
    go("none")
end

-- Blizzard's list as well
ns.db.hideBlizzard = false; ns.Refresh()
equal(QuestObjectiveTracker.alpha, 1, "Blizzard's list can stay")
ns.db.hideBlizzard = true; ns.Refresh()
equal(QuestObjectiveTracker.alpha, 0, "or go")

local builds

-- Dragging the outer edge
local cursor = 500
GetCursorPosition = function() return 0, cursor end
local grip = panel.grip
local function run(name, ...) grip.scripts[name](grip, ...) end
equal(grip:GetPoint(), "BOTTOMLEFT", "the grip is on the outer edge")
S.content = 2000; S:Fit(false); equal(panel.height, 320, "long lists stop at the maximum")
run("OnMouseDown", "LeftButton"); run("OnUpdate"); equal(ns.db.maxHeight, 320, "a click changes nothing")
cursor = 450; run("OnUpdate"); equal(ns.db.maxHeight, 370, "dragging down makes it taller")
equal(panel.height, 370, "as you drag")
cursor = 5000; run("OnUpdate"); equal(ns.db.maxHeight, 120, "and stops at the smallest size")
run("OnMouseUp"); equal(grip.scripts.OnUpdate, nil, "letting go stops it")
ns.db.maxHeight = 320
S.content = 100; S:Fit(false); local short = panel.height; assert(short < 200, "short lists shrink")
cursor = 500; run("OnMouseDown", "LeftButton"); cursor = 500 - (300 - short); run("OnUpdate")
equal(panel.height, 300, "dragging past the last quest shows the new limit"); run("OnMouseUp")
equal(ns.db.maxHeight, 300, "which is kept"); equal(panel.height, short, "and the list fits its quests again")
S.content = 2000; S:Fit(false); equal(panel.height, 300, "growing up to the limit")
ns.db.fitHeight = false; S.content = 100; S:Fit(false); equal(panel.height, 300, "or it stays that tall")
ns.db.fitHeight, ns.db.maxHeight = true, 320
ns.db.dragHeight = false; ns.Refresh(); equal(grip.shown, false, "the grip can be turned off")
ns.db.dragHeight = true; ns.Refresh()

-- The corner takes Zygor's window with it
local corner, sizing, settled = grip.corner, nil, 0
ZGV.Frame.StartSizing = function(_, side) sizing = side end
ZGV.Frame.StopMovingOrSizing = function() sizing = nil end
ZGV.ReanchorFrame = function() settled = settled + 1 end
ZGV.AlignFrame = ZGV.ReanchorFrame
cursor = 500
corner.scripts.OnMouseDown(corner, "LeftButton"); equal(sizing, "RIGHT", "the corner widens Zygor's window")
ZGV.Frame:SetWidth(400); cursor = 495; corner.scripts.OnUpdate(corner)
equal(S.rows[1].width, 400, "the list follows as you drag"); equal(ns.db.maxHeight, 320, "a wobble keeps the height")
corner.scripts.OnMouseUp(corner); equal(sizing, nil, "letting go stops it")
equal(settled, 2, "and Zygor saves its place"); ZGV.Frame:SetWidth(320); flush()
ZGV.db.profile.windowlocked = true
corner.scripts.OnMouseDown(corner, "LeftButton"); equal(sizing, nil, "a locked window keeps its width")
corner.scripts.OnMouseUp(corner); ZGV.db.profile.windowlocked = nil

-- Hovering lights the whole quest, and the click layer does the protected part
local function hover(text) S:Unhover(true); local r = row(text); r.scripts.OnEnter(r); return ns.Clicks.button end
QuestLogMicroButton = CreateFrame("Button")
ns.Refresh()
local layer = hover("- Wolves slain: 3/8")
equal(row("[5] Wolves").hover.shown, true, "the title lights with its objective")
equal(row("- Report").hover.shown, true, "and the other objective"); equal(row("[12] Harvest").hover.shown, false, "alone")
equal(layer.shown, true, "the click layer covers it"); equal(layer.points[1][2], UIParent, "without anchoring to the list")
equal(layer.attributes.type2, "macro", "right-click goes to the log"); equal(layer.attributes["shift-type2"], nil, "shift doesn't")
equal(ns.Clicks.proxy.attributes.clickbutton1, QuestLogMicroButton, "by Blizzard's button")
do
    local wolves = row("[5] Wolves") or row("[12] Harvest")
    local id, spots = wolves.quest.id, ns.Clicks.spots
    S:Unhover(true); S:Hover(id)
    for _, name in ipairs({ "icon", "fold" }) do
        ns.Clicks:Cover(wolves.quest, { x = 0, top = 50, width = 50, height = 20 }, "MEDIUM", 11,
            { [name] = { x = 1, top = 50, width = 16, height = 16, part = wolves[name] } })
        equal(spots[name].shown, true, name .. " has its own secure button")
        equal(spots[name == "icon" and "fold" or "icon"].shown, false, "and only it")
        equal(spots[name].attributes.type2, "macro", "right-click there opens the log")
        equal(spots[name].attributes.type1, nil, "left-click isn't Blizzard's")
        assert(spots[name].level == nil or spots[name].level > S.panel:GetFrameLevel() + 20, "above the " .. name)
        if name == "fold" then
            local key = ns.Char().folded[id]
            local quest = wolves.quest
            spots.fold.scripts.PostClick(spots.fold, "LeftButton"); assert(ns.Char().folded[id] ~= key, "the arrow folds")
            spots.fold.quest = quest -- no pointer here, so the refresh let go of it
            spots.fold.scripts.PostClick(spots.fold, "LeftButton"); equal(ns.Char().folded[id], key, "and unfolds")
            spots.fold.quest = quest
            spots.fold.scripts.PostClick(spots.fold, "RightButton"); equal(ns.Char().folded[id], key, "right-click doesn't")
        else
            local was = focus
            spots.icon.scripts.PostClick(spots.icon, "LeftButton"); assert(focus ~= was, "the icon focuses")
            spots.icon.quest = wolves.quest
            spots.icon.scripts.PostClick(spots.icon, "LeftButton"); equal(focus, was, "and unfocuses")
        end
    end
    S:Hover(id); S:Unhover(true); equal(spots.fold.shown, false, "gone with the pointer")
    local title
    for i = 1, S.used do if S.rows[i].isTitle and S.rows[i].quest.id == id then title = S.rows[i] end end
    local keep = { S.panel.view.GetTop, S.panel.view.GetBottom, title.fold.GetLeft, title.fold.GetTop }
    local y = 90
    S.panel.view.GetTop, S.panel.view.GetBottom = function() return 100 end, function() return 0 end
    title.fold.GetLeft, title.fold.GetTop = function() return 7 end, function() return y end
    equal(S:Spots(id).fold.x, 7, "placed over the arrow"); equal(S:Spots(id).fold.part, title.fold, "that arrow")
    y = 110; equal(S:Spots(id).fold, nil, "not once it scrolls off the top")
    y = 5; equal(S:Spots(id).fold, nil, "or the bottom")
    S.panel.view.GetTop, S.panel.view.GetBottom, title.fold.GetLeft, title.fold.GetTop = unpack(keep, 1, 4)
    local menu, opened = S.QuestMenu, nil
    S.QuestMenu = function(_, quest) opened = quest.id end
    S:Click(wolves.quest, "RightButton"); equal(opened, id, "a missed right-click still opens the menu")
    S.QuestMenu = menu
    layer = hover("- Wolves slain: 3/8")
end
equal(layer.attributes.type1, nil, "left stays ours")
layer.scripts.PostClick(layer, "LeftButton"); equal(focus, 1, "and focuses"); layer.scripts.PostClick(layer, "LeftButton")
QuestObjectiveTracker.GetExistingBlock = function(_, id) return id == 1 and block or nil end
ns.db.rightClick, ns.db.leftClick = "menu", "log"; layer = hover("[5] Wolves")
equal(layer.attributes.type2, nil, "right-click can be the menu"); equal(layer.attributes["shift-type2"], "macro", "shift swaps")
equal(layer.attributes.clickbutton1, block.HeaderButton, "left-click can open the quest")
ns.db.rightClick, ns.db.leftClick = "log", "focus"
combat = true; event("PLAYER_REGEN_DISABLED"); equal(layer.shown, false, "the layer goes when a fight starts")
hover("[5] Wolves"); equal(layer.shown, false, "and stays away"); equal(row("[5] Wolves").hover.shown, true, "hovering still works")
combat = false; event("PLAYER_REGEN_ENABLED"); equal(layer.shown, true, "back after it"); S:Unhover(true)
equal(layer.shown, false, "and gone with the pointer")

-- Icons
equal(row("[5] Wolves").icon.shown, true, "quests have icons"); equal(row("- Report").icon.shown, false, "objectives don't")
wow.Click(row("[5] Wolves").icon); equal(focus, 1, "an icon focuses"); wow.Click(row("[5] Wolves").icon)
equal(row("[5] Wolves").icon.width, 16, "a little smaller than Blizzard's")
C_Texture = { GetAtlasInfo = function() return { width = 32, height = 32 } end }; ns.db.iconSize = 30; ns.Refresh()
equal(row("[5] Wolves").icon.disc.width, 48, "or your own, overhang and all"); ns.db.iconSize, C_Texture = 16, nil
-- Titles take the game's colour for each quest, handed in or not
C_PlayerInfo = { GetContentDifficultyQuestForPlayer = function(id) return id end }
GetDifficultyColor = function(id) return { r = id / 10, g = 0.5, b = 0.5 } end
ns.Refresh(); equal(row("[5] Wolves").text.textColour[1], 0.1, "by the quest")
equal(row("[12] Harvest").text.textColour[2], 0.5, "ready ones too")
ns.db.difficultyColour = false; ns.Refresh(); equal(row("[5] Wolves").text.textColour[2], 0.82, "or plain")
ns.db.difficultyColour, C_PlayerInfo, GetDifficultyColor = true, nil, nil; ns.Refresh()
ns.db.icons = false; ns.Refresh(); equal(row("[5] Wolves").icon.shown, false, "icons off")
ns.db.icons = true; ns.Refresh()

-- Needs attention
local clocks, popups, bag = {}, {}, {}
C_QuestLog.GetQuestTimers = function() return clocks end
GetNumAutoQuestPopUps = function() return #popups end
GetAutoQuestPopUp = function(i) return popups[i][1], popups[i][2] end
C_Container = { GetContainerNumSlots = function(b) return b == 0 and #bag or 0 end,
    GetContainerItemQuestInfo = function(_, i) return { questID = bag[i], isActive = false } end,
    GetContainerItemLink = function() return "|Hitem:88:0|h[Torn Note]|h" end, GetContainerItemID = function() return 88 end }
local realTitle = C_QuestLog.GetTitleForQuestID
C_QuestLog.GetTitleForQuestID = function(id) return find(id) and realTitle(id) or id == 50 and "Lost Dog" or nil end
C_QuestLog.GetQuestDifficultyLevel = function(id) return find(id) and select(2, find(id)).level or 0 end
C_QuestLog.IsComplete = function(id) return find(id) and select(2, find(id)).complete end
C_QuestLog.GetQuestObjectives = function(id) return find(id) and select(2, find(id)).objectives end
clocks = { { questID = 3, questTimer = 272 } }; tick()
equal(texts():match("^[^|]+|[^|]+|[^|]+"), "Needs attention|[11] Spare|Time left: 4:32", "a timed quest leads, tracked or not")
builds = 0
local plain = ns.Quests.Build
ns.Quests.Build = function(...) builds = builds + 1; return plain(...) end
clocks[1].questTimer = 59; tick(); equal(builds, 0, "the clock runs without a redraw")
equal(row("Time left: 0:59").text.textColour[2], 0.25, "and reddens")
ns.db.maxQuests = 1; focus = 1; ns.Refresh(); assert(texts():find("Wolves", 1, true) and texts():find("Spare", 1, true), "the limit spares both")
ns.db.maxQuests, focus, clocks = 0, 0, {}; ns.Quests.Build = plain; tick()
assert(not texts():find("Spare", 1, true), "it leaves with its timer")
log[4].isAutoComplete = true; ns.Refresh()
assert(texts():find("Needs attention|[12] Harvest|- Click to complete quest", 1, true), "auto-complete quests ask for a click")
QuestObjectiveTracker.GetExistingBlock = function() return block end
equal(hover("[12] Harvest").attributes.clickbutton1, block.HeaderButton, "which Blizzard's button takes"); S:Unhover(true)
log[4].isAutoComplete = nil
C_QuestLog.GetQuestTimers = nil -- Retail times watched quests one by one
local realAllowed = C_QuestLog.GetTimeAllowed
C_QuestLog.GetTimeAllowed = function(id) if id == 1 then return 300, 28 elseif id == 2 then return 60, 60 end end
tick(); assert(texts():find("Needs attention|[5] Wolves|Time left: 4:32", 1, true), "Retail's timers count: " .. texts())
equal(select(2, texts():gsub("Time left", "")), 1, "not ones that ran out")
C_QuestLog.GetTimeAllowed = realAllowed; C_QuestLog.GetQuestTimers = function() return clocks end; tick()
bag = { 51 }; event("BAG_UPDATE_DELAYED"); tick()
assert(texts():find("Torn Note|- Click to use Torn Note", 1, true), "an item that starts a quest shows")
layer = hover("Torn Note"); equal(layer.attributes.type1, "item", "a click uses it"); equal(layer.attributes.item1, "item:88", "that one")
equal(layer.attributes.type2, nil, "it has no log page"); S:Unhover(true)
bag = {}; event("BAG_UPDATE_DELAYED"); tick(); assert(not texts():find("Torn Note", 1, true), "until it's used")

-- Blizzard's own pop-up block lies over its quest, and goes home after
local pop = CreateFrame("Frame"); pop.questID, pop.popUpType = 50, "OFFER"
pop:SetSize(200, 68); pop:SetPoint("TOPLEFT", QuestObjectiveTracker, "TOPLEFT", 1, 2)
pop.GetNumPoints = function(self) return #self.points end
pop.GetSize = function(self) return self.width, self.height end
QuestObjectiveTracker.usedBlocks.AutoQuestPopUpBlockTemplate = { ["50OFFER"] = pop }
popups = { { 50, "OFFER" } }; tick()
assert(texts():find("Lost Dog|- Quest discovered|- Click to view quest", 1, true), "an offered quest shows")
equal(select(2, pop:GetPoint(1)), UIParent, "its block moves by screen position"); equal(pop.mouseEnabled, true, "and takes the click")
layer = hover("Lost Dog"); equal(layer.shown, false, "with nothing over it"); S:Unhover(true)
wow.Click(panel.header); tick(); equal(select(2, pop:GetPoint(1)), QuestObjectiveTracker, "folding sends it home")
equal(pop.height, 68, "at its own size"); equal(pop.mouseEnabled, false, "and out of the way")
wow.Click(panel.header); popups = {}; QuestObjectiveTracker.usedBlocks.AutoQuestPopUpBlockTemplate = nil; tick()
clocks = { { questID = 3, questTimer = 272 } }; tick()
more("Only needs attention").func(); equal(texts(), "Needs attention|[11] Spare|Time left: 4:32|- Oats: 0/1", "only what needs attention")
equal(lit(), true, "More lights"); more("Needs attention").func()
assert(texts():find("Wolves", 1, true), "it can't hide everything"); equal(more("Only needs attention").disabled, true, "with the group off")
more("Needs attention").func(); more("Only needs attention").func(); clocks = {}; tick()
ns.db.attention = false; bag = { 51 }; event("BAG_UPDATE_DELAYED"); tick(); assert(not texts():find("Torn", 1, true), "all of it is optional")
ns.db.attention, bag = true, {}; event("BAG_UPDATE_DELAYED"); tick()

-- Ctrl-click hides one that needs attention until it's unhidden
local ctrl, alt = false, false
IsControlKeyDown = function() return ctrl end; IsAltKeyDown = function() return alt end
local hidden, said = ns.Char().hidden, nil
local realPrint = ns.Print; ns.Print = function(text) said = text end
clocks = { { questID = 3, questTimer = 272 } }; tick()
layer = hover("[11] Spare"); ctrl = true; layer.scripts.PostClick(layer, "LeftButton")
assert(not texts():find("Spare", 1, true), "it goes: " .. texts()); equal(hidden[3], "Spare", "by name")
assert(said:find("Hidden: Spare", 1, true), "and says where to find it")
ns.db.show = "all"; ns.Refresh(); assert(not texts():find("Spare", 1, true), "from every view"); ns.db.show = "tracked"
wow.Click(row("[5] Wolves")); equal(hidden[1], nil, "other quests aren't hidden"); if focus ~= 0 then focus = 0 end
ns.Quests:Unhide(3); tick(); assert(texts():find("Spare", 1, true), "and comes back")
S:Unhover(true); wow.Click(row("[11] Spare").icon); equal(hidden[3], "Spare", "its icon hides it too"); ns.Quests:Unhide(3)
wow.Click(row("[11] Spare").fold); equal(hidden[3], "Spare", "and its arrow"); ns.Quests:Unhide(3)
layer = ns.Clicks.spots.fold; layer.quest = row("[11] Spare").quest; layer.scripts.PostClick(layer, "LeftButton")
equal(hidden[3], "Spare", "covered or not"); ns.Quests:Unhide(3)
ns.db.hideClick = "off"; wow.Click(row("[11] Spare")); equal(hidden[3], nil, "unless it's off"); focus = 0
ns.db.hideClick = "alt"; wow.Click(row("[11] Spare")); equal(hidden[3], nil, "or on Alt"); focus = 0
alt = true; wow.Click(row("[11] Spare")); equal(hidden[3], "Spare", "then Alt does it"); ctrl, alt, ns.db.hideClick = false, false, "ctrl"
event("QUEST_TURNED_IN", 3); equal(hidden[3], nil, "handing it in forgets it")
clocks = {}; bag = { 51 }; event("BAG_UPDATE_DELAYED"); tick()
S:Unhover(true); ctrl = true; wow.Click(row("Torn Note")); equal(hidden[51], "Torn Note", "an item's quest hides")
event("BAG_UPDATE_DELAYED"); tick(); assert(not texts():find("Torn", 1, true), "and stays hidden")
event("QUEST_ACCEPTED", 51); equal(hidden[51], nil, "until it's taken")
ctrl, bag = false, {}; event("BAG_UPDATE_DELAYED"); tick()
pop:ClearAllPoints(); pop:SetPoint("TOPLEFT", QuestObjectiveTracker, "TOPLEFT", 1, 2)
QuestObjectiveTracker.usedBlocks.AutoQuestPopUpBlockTemplate = { ["50OFFER"] = pop }
popups = { { 50, "OFFER" } }; tick(); equal(pop.mouseEnabled, true, "Blizzard's pop-up takes clicks")
ctrl = true; event("MODIFIER_STATE_CHANGED", "LCTRL", 1); equal(pop.mouseEnabled, false, "but not a Ctrl-click")
wow.Click(row("Lost Dog")); equal(hidden[50], "Lost Dog", "which hides it"); ctrl = false; event("MODIFIER_STATE_CHANGED", "LCTRL", 0); tick()
equal(pop.mouseEnabled, false, "and its block stays out of the way"); equal(select(2, pop:GetPoint(1)), QuestObjectiveTracker, "at home")
-- Each has a button in settings
hidden[3] = "Spare"
local page = ns.HammerCore.Settings
SlashCmdList.DOVETAIL(""); page:Select("Quests", "Hidden")
local list = page.pages.Quests.bodies.Hidden.content.hiddenRows
equal(list[1].name:GetText() .. list[2].name:GetText(), "Lost DogSpare", "settings lists them")
wow.Click(list[1].button); equal(hidden[50], nil, "one at a time"); equal(hidden[3], "Spare", "leaving the rest")
equal(list[1].name:GetText(), "Spare", "the list closes up"); equal(list[2].shown, false, "with nothing left over")
ns.Quests:Unhide(); equal(next(ns.Char().hidden), nil, "or all at once"); equal(list[1].shown, false, "and it's empty")
page:Hide(); popups = {}; QuestObjectiveTracker.usedBlocks.AutoQuestPopUpBlockTemplate = nil; tick(); ns.Print = realPrint

-- Items: placed outside combat only
equal(ns.Items.shown, 1, "one quest has an item")
S:Unhover(true)
local item = ns.Items.pool[1]
equal(item.attributes.item, "item:77", "the button uses that item")
equal(item.points[1][2], UIParent, "and never anchors to the list")
combat = true
item.SetAttribute = function() error("protected call in combat") end
item.Hide = item.SetAttribute; item.SetPoint = item.SetAttribute; item.Show = item.SetAttribute
wow.Click(panel.header); wow.Click(panel.header)
equal(ns.Items.pending, true, "combat changes wait")

-- Zygor hides itself in combat: the old lists must not pop up mid-fight
ZGV.Frame:Hide(); tick()
equal(S.active, false, "the list follows Zygor")
equal(QuestObjectiveTracker.alpha, 0, "Blizzard's stay quiet in combat")
combat = false
item.SetAttribute, item.Hide, item.SetPoint, item.Show = nil, nil, nil, nil
tick()
equal(QuestObjectiveTracker.alpha, 1, "Blizzard's return after it")
equal(block.HeaderButton.mouseEnabled, true, "with their clicks")
equal(item.shown, false, "leftover item buttons hide")

-- Keep list
ns.db.zygorHidden = "stay"; tick()
equal(panel.parent, UIParent, "can outlive Zygor's window")
equal(panel.shown, true, "and stays up")
ns.db.zygorHidden = "hide"; ZGV.Frame:Show(); tick()
equal(panel.parent, ZGV.Frame, "and docks again")

-- Room, rebuilt windows, quiet ticks
ZGV.Frame.bottom = 40; tick(); equal(S.side, "above", "swaps when there's no room")
equal(panel:GetPoint(), "BOTTOMLEFT", "and sits on top")
ZGV.Frame.bottom = 300; tick(); equal(S.side, "above", "without flapping back")
ZGV.Frame = zygorFrame(); tick(); equal(panel.parent, ZGV.Frame, "follows a rebuilt window")
builds = 0
local build = ns.Quests.Build
ns.Quests.Build = function(...) builds = builds + 1; return build(...) end
tick(); tick(); equal(builds, 0, "idle ticks do no work")
for _ = 1, 5 do S.events.scripts.OnEvent(S.events, "QUEST_LOG_UPDATE") end
flush(); equal(builds, 1, "a burst of events is one redraw")
flush(); equal(builds, 1, "and it settles")

-- World quests and bonus objectives
do
    local here, watch, minutes, scenario, gone = { 50, 60 }, { 51 }, 0, false, nil
    local names = { [50] = "Race", [51] = "Boss", [60] = "Fires" }
    GetTasksTable = function() return here end
    GetTaskInfo = function(id)
        local inside = false
        for _, h in ipairs(here) do inside = inside or h == id end
        return inside, inside, 1, names[id], false
    end
    GetQuestObjectiveInfo = function(id)
        if id == 60 then return "Put out fires", "progressbar", false, 0, 1 end
        return "Win: 0/1", "monster", false, 0, 1
    end
    GetQuestProgressBarPercent = function() return 40 end
    GetTime = function() return 10 end
    C_QuestLog.IsWorldQuest = function(id) return id == 50 or id == 51 end
    C_QuestLog.GetNumWorldQuestWatches = function() return #watch end
    C_QuestLog.GetQuestIDForWorldQuestWatchIndex = function(i) return watch[i] end
    C_QuestLog.GetQuestWatchType = function(id) for _, w in ipairs(watch) do if w == id then return 1 end end end
    C_QuestLog.RemoveWorldQuestWatch = function(id) gone = id; watch = {} end
    C_TaskQuest = { GetQuestTimeLeftSeconds = function() return minutes * 60 end }
    C_Scenario = { IsInScenario = function() return scenario end }
    local wanted = C_QuestLog.GetTitleForQuestID
    C_QuestLog.GetTitleForQuestID = function(id) return names[id] or wanted(id) end
    local diff, complete = C_QuestLog.GetQuestDifficultyLevel, C_QuestLog.IsComplete
    C_QuestLog.GetQuestDifficultyLevel = function(id) return names[id] and 80 or diff(id) end
    C_QuestLog.IsComplete = function(id) return not names[id] and complete(id) end
    WorldQuestObjectiveTracker, BonusObjectiveTracker = CreateFrame("Frame"), CreateFrame("Frame")
    local title = { HeaderButton = CreateFrame("Button") }
    WorldQuestObjectiveTracker.Header, BonusObjectiveTracker.Header = {}, {}
    WorldQuestObjectiveTracker.usedBlocks = { t = { title } }
    WorldQuestObjectiveTracker.GetExistingBlock = function(_, id) return id == 51 and title or nil end
    BonusObjectiveTracker.usedBlocks = { t = { { HeaderButton = CreateFrame("Button") } } }
    local bonusButton = BonusObjectiveTracker.usedBlocks.t[1].HeaderButton
    local show, only, limit = ns.db.show, ns.db.guideOnly, ns.db.maxQuests
    ns.db.show, ns.db.guideOnly, ns.db.maxQuests = "tracked", true, 1
    ns.Refresh()
    if not RETAIL then
        assert(not texts():find("Race", 1, true), "Forever has none")
        assert(WorldQuestObjectiveTracker.alpha ~= 0, "so nothing there is touched")
    else
        equal(texts(), "World quests|Race|- Win: 0/1|Boss|- Win: 0/1|Bonus objectives|Fires|- Put out fires (40%)",
            "nearby and tracked ones pass the filters and the limit")
        equal(WorldQuestObjectiveTracker.alpha, 0, "Blizzard's world quests go")
        equal(BonusObjectiveTracker.alpha, 0, "and its bonus objectives"); equal(bonusButton.mouseEnabled, false, "clicks too")
        equal(ns.Quests.done, 0, "none count as ready")
        minutes = 30; tick(); assert(not texts():find("Time left", 1, true), "plenty of time says nothing")
        minutes = 10; tick(); assert(texts():find("Time left: 10:00", 1, true), "the last 15 minutes count down")
        minutes = 9; tick(); assert(texts():find("Time left: 9:00", 1, true), "and keep counting")
        minutes, ns.db.worldTime = 3000, "always"; ns.Refresh()
        assert(texts():find("Time left: 2d 2h", 1, true), "or always show"); ns.db.worldTime = "never"; ns.Refresh()
        assert(not texts():find("Time left", 1, true), "or never"); ns.db.worldTime = "soon"

        local over = hover("Boss")
        equal(ns.Clicks.proxy.attributes.clickbutton1, title.HeaderButton, "right-click opens the map through its own title")
        equal(ns.Clicks.proxy.attributes["shift-clickbutton1"], QuestLogMicroButton, "never with Shift, which untracks")
        equal(over.attributes["shift-clickbutton1"], title.HeaderButton, "Shift-left-click untracks")
        hover("Race"); equal(over.attributes["shift-type1"], nil, "only a tracked one")
        hover("Fires"); equal(over.shown, false, "a bonus objective opens nothing")
        focus = 0; wow.Click(row("Fires")); equal(focus, 60, "but can be focused"); focus = 0; S:Unhover(true)

        here = {}; tick()
        equal(texts(), "World quests|Boss|- Win: 0/1", "leaving the area drops them without an event")
        local kind = C_QuestLog.GetQuestWatchType
        C_QuestLog.GetQuestWatchType = function(id) return kind(id) and 0 end
        focus = 51; ns.Refresh(); assert(texts():find("Boss", 1, true), "one the game tracked stays while focused")
        focus = 0; ns.Refresh(); assert(not texts():find("Boss", 1, true), "then goes")
        C_QuestLog.GetQuestWatchType = kind
        here = { 60, 50 }; tick(); assert(texts():find("Race", 1, true) and texts():find("Fires", 1, true), "back in the area")
        builds = 0; here = { 50, 60 }; tick(); equal(builds, 0, "their order alone changes nothing")

        ns.Quests:SetWatched(51, false); equal(gone, 51, "stop tracking")
        assert(not texts():find("Boss", 1, true), "drops one that's elsewhere")
        gone = nil; event("QUEST_WATCH_LIST_CHANGED", 51, true); event("QUEST_WATCH_LIST_CHANGED", 50, true)
        flush(); equal(gone, 51, "and Blizzard can't bring it back with the next one")
        gone = nil; event("QUEST_WATCH_LIST_CHANGED", 51, true); flush(); equal(gone, nil, "but the player can")

        combat, scenario = true, true; tick()
        equal(BonusObjectiveTracker.alpha, 1, "a scenario gets Blizzard's section back, even in combat")
        assert(not texts():find("Fires", 1, true), "so this list drops it")
        equal(WorldQuestObjectiveTracker.alpha, 0, "world quests stay here")
        combat, scenario = false, false; tick()
        equal(BonusObjectiveTracker.alpha, 0, "and back again"); assert(texts():find("Fires", 1, true), "with the objective")
        more("World quests").func()
        equal(WorldQuestObjectiveTracker.alpha, 0, "filtered out, Blizzard's don't pop up instead")
        assert(not texts():find("Race", 1, true) and texts():find("Fires", 1, true), "only world quests go")
        more("Bonus objectives").func(); assert(not texts():find("Fires", 1, true), "bonus objectives have their own switch")
        equal(BonusObjectiveTracker.alpha, 0, "and stay out of Blizzard's list")
        more("World quests").func(); more("Bonus objectives").func()
        assert(texts():find("Race", 1, true) and texts():find("Fires", 1, true), "both come back")
        ns.db.hideBlizzard = false; ns.Refresh(); equal(WorldQuestObjectiveTracker.alpha, 1, "Blizzard's list has them")
        equal(title.HeaderButton.mouseEnabled, true, "with their clicks"); ns.db.hideBlizzard = true; ns.Refresh()
    end
    here, watch = {}, {}
    ns.db.show, ns.db.guideOnly, ns.db.maxQuests = show, only, limit
    ns.Refresh(); flush()
end

-- Empty, off, no Zygor
watches = {}; ns.Refresh(); equal(panel.shown, false, "an empty list hides")
watches = { 1, 2 }; ns.Refresh(); equal(panel.shown, true, "and comes back")
SlashCmdList.DOVETAIL("toggle")
equal(panel.shown, false, "the toggle turns it off")
equal(QuestObjectiveTracker.alpha, 1, "and gives Blizzard's list back")
SlashCmdList.DOVETAIL("toggle")
ZGV.Frame = nil; tick()
equal(QuestObjectiveTracker.alpha, 1, "no Zygor window, no interference")

-- How the settings get along
do
    ZGV.initialized, ZGV.ToggleFrame = true, function(self) self.Frame:SetShown(not self.Frame:IsShown()) end
    ZGV.Frame = zygorFrame(); kind = "none"; tick(); tick()
    ns.db.enabled, ns.db.inRaid, kind = false, "hide", "raid"; tick(); tick()
    equal(ZGV.Frame:IsShown(), true, "turned off, it leaves Zygor alone")
    ns.db.enabled = true; tick(); tick(); equal(ZGV.Frame:IsShown(), false, "on, a place hides it")
    ns.db.enabled = false; tick(); tick(); equal(ZGV.Frame:IsShown(), true, "and turning it off gives it back")
    ns.db.enabled, kind = true, "none"; tick(); tick()
    ns.db.zygorHidden, kind = "stay", "raid"; tick(); tick()
    equal(panel.shown, false, "a place hides a list that outlives Zygor"); equal(QuestObjectiveTracker.alpha, 0, "and Blizzard's")
    ns.db.blizzardInstead = true; tick(); equal(QuestObjectiveTracker.alpha, 1, "or brings that back")
    ns.db.blizzardInstead, ns.db.zygorHidden, ns.db.inRaid, kind = false, "hide", "open", "none"; tick(); tick()
    equal(panel.shown, true, "back outside"); equal(QuestObjectiveTracker.alpha, 0, "in Blizzard's place")

    local build = ns.Quests.Build
    ns.Quests.Build = function(self) self.total, self.done, self.count = 0, 0, 0; return {} end
    ns.Refresh(); tick()
    equal(panel.shown, false, "nothing to list"); equal(QuestObjectiveTracker.alpha, 1, "so Blizzard's list is back")
    ns.Quests.Build = build; ns.Refresh(); tick()
    equal(panel.shown, true, "until there is"); equal(QuestObjectiveTracker.alpha, 0, "and it makes way again")

    -- The header's menu
    local Menu, old, opened, sort = ns.HammerCore.Menu, ns.HammerCore.Menu.Open, nil, ns.db.sort
    Menu.Open = function(_, items) opened = items end
    local function item(text)
        for _, entry in ipairs(opened) do if entry.text == text and not entry.title then return entry end end
    end
    local function pick(text) assert(item(text), "the menu has " .. text).func() end
    S:HeaderMenu(); equal(item("Lock position"), nil, "docked, there's nothing to lock")
    pick("Sort by..."); pick("Name"); equal(ns.db.sort, "name", "it sorts")
    chips[5].scripts.OnClick(chips[5]); equal(ns.db.sort, "distance", "nearest takes over")
    chips[5].scripts.OnClick(chips[5]); equal(ns.db.sort, "name", "and hands back")
    S:HeaderMenu(); pick("Sort by..."); pick("Level"); S:HeaderMenu(); pick("Sort by..."); pick("Nearest")
    chips[5].scripts.OnClick(chips[5]); equal(ns.db.sort, "level", "wherever nearest was chosen")
    S:HeaderMenu(); pick("Quest window..."); pick("Own window only"); equal(ns.WindowMode(), "own", "it picks the window")
    S:HeaderMenu(); pick("Lock position"); equal(ns.db.locked, true, "which can be locked"); ns.db.locked = false
    ns.db.filterBar = false; S:HeaderMenu(); pick("More filters...")
    assert(item("Only guide quests") and item("Hide low-level quests"), "every filter is there without the bar")
    ns.db.filterBar, Menu.Open, ns.db.sort, ns.db.sortBefore, ns.db.dockOpen = true, old, sort, nil, true
    ns.SetWindowMode("zygor"); tick()
end

-- Standalone: its own window, with no Zygor at all
do
    local zgv, get = ZGV, GetCursorPosition
    local x, y, left, top, moves = 100, 500, 1500, 800, 0
    ZGV = nil
    GetCursorPosition = function() return x, y end
    panel.GetLeft, panel.GetTop = function() return left end, function() return top end
    panel.StartMoving = function() moves = moves + 1 end
    panel.StopMovingOrSizing, panel.SetUserPlaced = function() end, function() end
    local function drag(name) panel.header.scripts[name](panel.header, "LeftButton") end
    tick(); equal(panel.shown, false, "off, it stays out of the way without Zygor")
    SlashCmdList.DOVETAIL("standalone")
    equal(panel.shown, true, "on, it needs no Zygor"); equal(panel.parent, UIParent, "in its own window")
    equal(QuestObjectiveTracker.alpha, 0, "in place of Blizzard's quests")
    equal(panel.width, 300, "at its own width"); equal(S.side, "below", "growing down")
    equal(chips[3].shown, false, "no guide filter without Zygor")
    local Menu, old, opened = ns.HammerCore.Menu, ns.HammerCore.Menu.Open, nil
    Menu.Open = function(_, items) opened = items end
    S:HeaderMenu()
    for _, entry in ipairs(opened) do if entry.text == "Quest window..." then entry.func() break end end
    equal(opened[2].disabled, true, "nor docking to it"); equal(opened[3].disabled, true, "either way")
    assert(not opened[4].disabled and not opened[5].disabled, "its own window is fine"); Menu.Open = old
    ns.db.guideOnly = true; ns.Refresh(); assert(S.used > 0, "and an old one can't empty the list"); ns.db.guideOnly = false
    tick(); builds = 0; tick(); equal(builds, 0, "idle ticks do no work")

    drag("OnDragStart"); equal(moves, 1, "the header moves it")
    left, top = 200, 700
    panel.ClearAllPoints = function() error("re-anchored under the pointer") end
    tick(); panel.ClearAllPoints = nil
    drag("OnDragStop"); flush()
    equal(ns.db.spot.x, 200, "its place is kept"); equal(ns.db.spot.y, 700 - 1080, "from the top")
    equal(select(4, panel:GetPoint()), 200, "and used"); equal(S.room, 700, "with the room under it")
    ns.db.locked = true; drag("OnDragStart"); equal(moves, 1, "unless it's locked"); ns.db.locked = false

    corner.scripts.OnMouseDown(corner, "LeftButton"); x = 180; corner.scripts.OnUpdate(corner)
    equal(ns.db.width, 380, "the corner widens it"); equal(panel.width, 380, "as you drag")
    x = 5000; corner.scripts.OnUpdate(corner); equal(ns.db.width, ns.MAX_WIDTH, "to a limit")
    corner.scripts.OnMouseUp(corner); equal(S.widening, nil, "letting go stops it"); flush()

    kind, ns.db.inRaid = "raid", "hide"; tick()
    equal(panel.shown, false, "a place can hide it"); equal(QuestObjectiveTracker.alpha, 0, "and Blizzard's quests")
    ns.db.blizzardInstead = true; tick(); equal(QuestObjectiveTracker.alpha, 1, "or bring those back")
    kind, ns.db.inRaid, ns.db.blizzardInstead = "none", "open", false; tick()
    equal(panel.shown, true, "it's back outside")

    ZGV = zgv; ZGV.Frame = zygorFrame()
    local at = ns.db.spot
    tick(); equal(panel.parent, ZGV.Frame, "it docks when Zygor opens")
    drag("OnDragStart"); equal(moves, 1, "and the header doesn't move it there")
    ZGV.Frame:Hide(); tick(); equal(panel.parent, UIParent, "and goes back when Zygor closes")
    equal(ns.db.spot, at, "to the same place"); equal(panel.shown, true, "still showing")
    drag("OnDragStart"); ZGV.Frame:Show(); tick()
    equal(S.moving, nil, "Zygor opening ends a drag"); equal(panel.parent, ZGV.Frame, "and docks"); flush()
    ZGV.initialized, ZGV.ToggleFrame = true, function(self) self.Frame:SetShown(not self.Frame:IsShown()) end
    kind, ns.db.inRaid = "raid", "hide"; tick(); tick()
    equal(panel.shown, false, "a place that hides Zygor doesn't leave the list behind")
    kind, ns.db.inRaid = "none", "open"; tick(); tick(); equal(panel.parent, ZGV.Frame, "docked again outside")
    ns.db.dockOpen = false; tick()
    equal(panel.parent, UIParent, "an open Zygor window is left alone")
    ZGV.Frame:Hide(); tick(); equal(panel.shown, true, "and so is a closed one")
    ZGV.Frame:Show(); SlashCmdList.DOVETAIL("standalone")
    equal(panel.parent, ZGV.Frame, "off, it docks again"); equal(chips[3].shown, true, "with the guide filter")
    panel.GetLeft, panel.GetTop, GetCursorPosition = nil, nil, get
    ns.db.width, ns.db.spot, ns.db.dockOpen = 300, nil, true
end

-- Ellesmere's tracker: asked once, and only when it's running
local on, state, saved, reloads = false, 2, 0, 0
Enum = Enum or {}; Enum.AddOnEnableState = { None = 0, Some = 1, All = 2 }
C_AddOns.IsAddOnLoaded = function(name) return name == "EllesmereUIQuestTracker" and on end
C_AddOns.DisableAddOn = function() state = 0 end
C_AddOns.GetAddOnEnableState = function() return state end
C_AddOns.SaveAddOns = function() saved = saved + 1 end
ReloadUI = function() reloads = reloads + 1 end
ZGV.Frame = zygorFrame()
local Dialog = ns.HammerCore.Dialog
Dialog:Dismiss(); Dialog.current = nil
ns.Setup:Ask(); equal(Dialog.current, nil, "nothing to ask without it")
on = true; ns.Setup:Ask(); assert(Dialog.current, "asks when it's running")
equal(Dialog.frame.title:GetText(), "Dovetail: Two quest lists", "saying who's asking")
assert(Dialog.frame.text:GetText():find("^Dovetail"), "twice"); equal(Dialog.frame.logo.shown, true, "with its icon")
equal(ns.db.askedEllesmere, true, "and remembers asking")
Dialog.current.onAccept(); equal(state, 0, "yes turns it off"); equal(saved, 1, "saves"); equal(reloads, 1, "and reloads")
Dialog:Dismiss(); Dialog.current = nil; ns.Setup:Ask(); equal(Dialog.current, nil, "only once")

-- Settings window
SlashCmdList.DOVETAIL("")
panel.header.gear.scripts.OnClick(panel.header.gear)
equal(ns.HammerCore.Settings:IsShown(), true, "the gear opens settings")
do
    local log, Clicks = panel.header.log, ns.Clicks
    log.GetLeft, log.GetTop, log.IsVisible = function() return 100 end, function() return 200 end, function() return true end
    ns.Refresh(); equal(log.shown, true, "the quest log button is on by default")
    log.scripts.OnEnter(log)
    equal(Clicks.log.shown, true, "a secure button covers it"); equal(Clicks.log.attributes.type1, "click", "and clicks")
    equal(Clicks.log.attributes.clickbutton1, QuestLogMicroButton, "Blizzard's quest log button")
    equal(Clicks.log.points[1][2], UIParent, "without anchoring to the list")
    log.scripts.OnLeave(log); equal(Clicks.log.shown, true, "covering it isn't leaving it")
    S.fighting, ns.Items.lastCall = true, true; S:Check(); ns.Items.lastCall = false
    equal(Clicks.log.shown, false, "gone as a fight starts")
    S.fighting = false; S:Check(); equal(Clicks.log.shown, true, "back after it")
    Clicks.log.scripts.OnLeave(Clicks.log); equal(Clicks.log.shown, false, "and gone with the pointer")
    ns.db.logButton = false; ns.Refresh(); equal(log.shown, false, "the setting hides it"); ns.db.logButton = true; ns.Refresh()
end
SlashCmdList.DOVETAIL("")
equal(ns.HammerCore.Settings:IsShown(), true, "the bare command opens settings")
local Settings = ns.HammerCore.Settings
for _, page in ipairs({ "Quests", "Window", "Visibility" }) do Settings:Select(page) end
do
    local names = {}
    for index = 1, 3 do names[index] = Settings:Ordered()[index].name end
    equal(table.concat(names, ", "), "Window, Quests, Visibility", "pages in order")
end
local _, problem = next(ns.HammerCore.Settings.errors)
equal(problem, nil, "every settings page builds")
local function setting(page, tab, label) return assert(Settings.pages[page].bodies[tab].hcRows[label], label) end
ns.db.maxHeight = 447; Settings:Select("Window")
equal(setting("Window", "Window", "Tallest height").hcValueBox:GetText(), "447", "a height fits its box")
-- One choice for three settings, and each is read back as it was saved
assert(setting("Window", "Window", "Quest window"), "one window choice")
ns.db.dockOpen, ns.db.zygorHidden = false, "stay"
for _, case in ipairs({ { "zygor", false, false, "hide" }, { "closed", true, true, "hide" }, { "stay", false, true, "stay" }, { "own", true, false, "stay" } }) do
    ns.SetWindowMode(case[1])
    equal(ns.WindowMode(), case[1], "the window choice sticks")
    equal(ns.db.standalone, case[2], case[1] .. " standalone"); equal(ns.db.dockOpen, case[3], case[1] .. " docking")
    equal(ns.db.zygorHidden, case[4], case[1] .. " closing")
end
ns.db.dockOpen = true; ns.SetWindowMode("zygor")
equal(Settings.pages.Visibility.bodies.Visibility.hcRows["Mythic+"] ~= nil, ns.TASKS, "Mythic+ is offered on Retail only")
assert(setting("Visibility", "Visibility", "Raids"), "raids on both")
for _, on in ipairs({ true, false }) do
    ns.db.standalone = on; Settings:Select("Window")
    equal(setting("Window", "Window", "Own width").hcSlider.enabled, on, "width is for its own window")
    equal(setting("Window", "Window", "Lock position").hcCheckbox.enabled, on, "so is the lock")
    equal(setting("Window", "Window", "Dock gap").hcSlider.enabled, true, "the gap matters while it can dock")
    ns.db.dockOpen = false; Settings:Select("Window")
    equal(setting("Window", "Window", "Dock gap").hcSlider.enabled, not on, "and not once it can't")
    ns.db.dockOpen = true
end
for _, case in ipairs({ { "groupByZone", "Quests", "List", "Current zone first", "hcCheckbox" },
    { "attention", "Quests", "List", "Only needs attention", "hcCheckbox" },
    { "icons", "Quests", "Display", "Icon size", "hcSlider" },
    { "items", "Quests", "Controls", "Item size", "hcSlider" } }) do
    local key, page, tab, label, control = unpack(case)
    for _, on in ipairs({ false, true }) do
        ns.db[key] = on; Settings:Select(page, tab)
        equal(setting(page, tab, label)[control].enabled, on, label .. " follows " .. key)
    end
end
-- The debug report carries the settings and what's listed, and no names
ns.db.attention, ns.db.leftClick, ns.Char().hidden[3] = true, "log", "Spare"; ns.Refresh()
local report = ns.HammerCore.DiagnosticReport()
assert(report:find("  leftClick=log (default focus)", 1, true), "changed settings stand out: " .. report)
assert(report:find("iconSize=16", 1, true) or report:find("  iconSize=", 1, true), "the rest are there")
for key in pairs(ns.DEFAULTS) do assert(report:find(key .. "=", 1, true), key .. " is in the report") end
assert(report:find("  1: ", 1, true) and report:find("Hidden: 1", 1, true), "quests by number")
for _, name in ipairs({ "Tester", "Realm", "Spare", "Wolves" }) do assert(not report:find(name, 1, true), "no names: " .. name) end
assert(not report:find("Failed", 1, true) and not report:find("failed", 1, true), report)
local guide = ns.Quests.Guide; ns.Quests.Guide = function() error("broken") end
report = ns.HammerCore.DiagnosticReport(); ns.Quests.Guide = guide
assert(report:find("Failed: ", 1, true) and report:find("leftClick=", 1, true), "one broken part leaves the rest")
if os.getenv("SHOW") then io.stderr:write(report, "\n") end
ns.db.leftClick = "focus"; ns.Quests:Unhide()
-- The short command is listed with the core ones
equal(ns.HammerCore.Commands:Sections()[1].entries[2].usage, "/dt", "/dt is listed under the full command")
 equal(_G.SLASH_DOVETAIL2, "/dt", "and it works")
-- Bars, glows, sounds, distance, rewards, party and links
do
    local clock, played, realTime = 1000, {}, GetTime
    GetTime = function() return clock end
    SOUNDKIT = { IG_QUEST_LIST_COMPLETE = 878, UI_QUEST_ROLLING_FORWARD_01 = 43936 }
    PlaySound = function(id) played[#played + 1] = id end
    local function heard() local out = table.concat(played, ","); played = {}; return out end
    ns.db.show, ns.db.zoneOnly, ns.db.sort, ns.db.maxQuests = "all", false, "level", 0
    Settings:Hide()
    local wolves, report, spare = log[2].objectives[1], log[2].objectives[2], log[5].objectives[1]
    local function pulse() S.panel.pulse.scripts.OnUpdate(S.panel.pulse) end
    event("PLAYER_ENTERING_WORLD"); ns.Refresh()

    -- Bars
    local slain, filled = row("- Wolves slain: 3/8"), nil
    equal(slain.track.shown, true, "a count has a bar"); equal(slain.fill.width, slain.track.width * 3 / 8, "filled as far as it's got")
    equal(row("- Report").track.shown, false, "a finished one has none"); equal(row("- Oats: 0/1").track.shown, false, "nor one of one")
    filled = slain.height; ns.db.progressBars = false; ns.Refresh()
    slain = row("- Wolves slain: 3/8")
    equal(slain.track.shown, false, "or none at all"); equal(slain.height, filled - 5, "without a gap"); ns.db.progressBars = true
    wolves.numFulfilled = 0; ns.Refresh(); equal(row("- Wolves slain: 3/8").fill.shown, false, "nothing done, nothing filled")
    wolves.type, GetQuestProgressBarPercent = "progressbar", function() return 50 end
    wolves.text = "Fires out (50%)"; ns.Refresh(); slain = row("- Fires out (50%)")
    equal(slain.fill.width, slain.track.width / 2, "a percentage works too, already in the text or not")
    wolves.type, wolves.text, wolves.numFulfilled = nil, "Wolves slain: 3/8", 3

    -- Finishing things
    report.finished = false; ns.Refresh(); report.finished = true; ns.db.completeSound = "all"; ns.Refresh()
    equal(row("- Report").flash.shown, false, "nothing's news just after a loading screen"); equal(heard(), "", "or heard")
    clock = 1010; report.finished = false; ns.Refresh(); report.finished = true; ns.Refresh()
    equal(row("- Report").flash.shown, true, "a finished objective glows"); equal(heard(), "43936", "with a sound")
    equal(row("[5] Wolves").flash.shown, false, "not its title"); equal(row("- Wolves slain: 3/8").flash.shown, false, "nor the others")
    clock = 1010.15; pulse(); assert(row("- Report").flash.alpha > 0.99, "it brightens")
    ns.Refresh(); equal(row("- Report").flash.shown, true, "a redraw keeps it"); equal(heard(), "", "without a repeat")
    clock = 1012; pulse(); equal(row("- Report").flash.shown, false, "and fades"); equal(S.panel.pulse.scripts.OnUpdate, nil, "then rests")
    ns.db.hideFinished = true; report.finished = false; ns.Refresh(); report.finished = true; ns.Refresh()
    equal(row("[5] Wolves").flash.shown, true, "the title glows for one that's hidden"); ns.db.hideFinished = false; played = {}
    clock = 1020; ns.Refresh(); pulse()
    log[5].complete = true; ns.Refresh()
    equal(row("[11] Spare").flash.shown, true, "a finished quest glows"); equal(row("- Ready for turn-in").flash.shown, true, "all of it")
    equal(heard(), "878", "with a sound of its own")
    clock = 1030; pulse(); log[5].complete = nil; ns.Refresh(); equal(row("- Oats: 0/1").flash.shown, false, "going back isn't finishing")
    equal(row("[11] Spare").flash.shown, false, "for either")
    ns.db.completeSound, ns.db.completeFlash = "quests", false
    report.finished = false; ns.Refresh(); report.finished = true; ns.Refresh(); equal(heard(), "", "sounds can be for quests only")
    equal(row("- Report").flash.shown, false, "and the glow is optional")
    log[5].complete = true; ns.Refresh(); equal(heard(), "878", "each on its own"); log[5].complete = nil
    ns.db.completeSound, ns.db.completeFlash = "off", true; clock = 1040
    ns.db.enabled = false; ns.Refresh(); report.finished = false; ns.db.enabled = true; ns.Refresh()
    ns.db.enabled = false; ns.Refresh(); report.finished = true; ns.db.enabled = true; ns.Refresh()
    equal(row("- Report").flash.shown, false, "what's finished while the list is off is old news"); equal(heard(), "", "and silent")
    S:Sound("quests"); S:Sound("quests"); equal(heard(), "878", "a burst is one sound")

    -- Distance
    local away = 95 * 95
    C_QuestLog.GetDistanceSqToQuest = function(id) if id == 1 then return away, true end end
    ns.Refresh(); equal(row("[5] Wolves").yards.shown, false, "distance is off by default")
    ns.db.showDistance = true; ns.Refresh(); local spot = row("[5] Wolves")
    equal(spot.yards:GetText(), "95 yd", "yards beside the title"); equal(row("[11] Spare").yards:GetText(), "", "blank if there's no telling")
    equal(row("- Report").yards.shown, false, "titles only")
    local wide = spot.text.width; away = 1240 * 1240; tick()
    equal(row("[5] Wolves").yards:GetText(), "1.2k yd", "it follows the player"); equal(spot.text.width, wide, "with the title left alone")
    ns.db.showDistance = false; ns.Refresh(); assert(row("[5] Wolves").text.width > wide, "and gives the space back")
    C_QuestLog.GetDistanceSqToQuest = nil

    -- Tooltips
    local loaded, asked, add, said = false, 0, GameTooltip.AddLine, {}
    GameTooltip.AddLine = function(_, text) said[#said + 1] = text end
    local function shown() local out = table.concat(said, "|"); said = {}; return out end
    HaveQuestRewardData = function() return loaded end
    C_QuestLog.RequestLoadQuestByID = function() asked = asked + 1 end
    GetNumQuestLogRewards = function() return 1 end
    GetQuestLogRewardInfo = function() return "Bread", nil, 5, 1 end
    GetNumQuestLogChoices = function() return 2 end
    GetQuestLogChoiceInfo = function(i) return i == 1 and "Axe" or "Bow", nil, 1, 2 end
    GetQuestLogRewardMoney = function() return 100 end; GetMoneyString = function() return "1s" end
    GetQuestLogRewardXP = function() return 250 end
    hover("[5] Wolves"); assert(not shown():find("Bread", 1, true), "rewards wait for the game"); equal(asked, 1, "which is asked")
    ns.Clicks.button.IsMouseOver = function() return true end
    tick(); equal(shown(), "", "once"); loaded = true; tick()
    assert(shown():find("Rewards|Bread x5|1s|250 XP|Choose one|Axe|Bow", 1, true), "then they fill in"); tick(); equal(shown(), "", "once")
    ns.db.tooltipRewards = false; hover("[5] Wolves"); assert(not shown():find("Bread", 1, true), "or not at all")
    ns.db.tooltipRewards = true
    C_TooltipInfo = { GetQuestPartyProgress = function() return { lines = { { leftText = " " }, { leftText = "Friend" }, { leftText = "- Wolves slain: 1/8" } } } end }
    hover("[5] Wolves"); assert(not shown():find("Friend", 1, true), "no party, no progress")
    inGroup = true; hover("[5] Wolves"); assert(shown():find("Party progress|Friend|- Wolves slain: 1/8|Rewards", 1, true), "the party's progress")
    issecretvalue = function(text) return text == "Friend" end
    hover("[5] Wolves"); assert(not shown():find("Friend", 1, true), "never a secret one"); issecretvalue = nil
    C_TooltipInfo.GetQuestPartyProgress = function() end; hover("[5] Wolves"); assert(not shown():find("Party", 1, true), "nothing to say, nothing said")
    ns.Clicks.button.IsMouseOver = nil; S:Unhover(true); inGroup, GameTooltip.AddLine, C_TooltipInfo = false, add, nil

    -- The party's progress in the list
    do
        local Party, two = ns.Party, string.char(194, 183)
        local people, onQuest, said, raid = {}, {}, {}, false
        local realName, realClass, oldWatches, oldFold = UnitName, UnitClass, watches, ns.db.collapseObjectives
        UnitExists = function(unit) return people[tonumber(unit:match("^party(%d)$"))] ~= nil end
        UnitName = function(unit) local p = people[tonumber((unit or ""):match("^party(%d)$"))]; if p then return p[1], p[3] end return realName(unit) end
        UnitClass = function(unit) local p = people[tonumber((unit or ""):match("^party(%d)$"))]; if p then return p[2], p[2] end return realClass(unit) end
        IsInRaid = function() return raid end
        RAID_CLASS_COLORS = { DRUID = { r = 1, g = 0.5, b = 0, colorStr = "ffff8000" }, MAGE = { r = 0, g = 0.8, b = 1, colorStr = "ff00ccff" } }
        C_QuestLog.IsUnitOnQuest = function(unit, id) local p = people[tonumber(unit:match("%d"))]; return onQuest[id] and onQuest[id][p[1]] or false end
        C_TooltipInfo = { GetQuestPartyProgress = function(id, bare, others)
            assert(bare and others, "only the others, without the title")
            return said[id] and { lines = said[id] }
        end }
        -- What each person's part of the tooltip looks like.
        local function has(id, name, ...)
            onQuest[id], said[id] = onQuest[id] or {}, said[id] or {}
            onQuest[id][name:match("^[^- ]+")] = true
            table.insert(said[id], { leftText = name, type = RETAIL and 18 or nil })
            for _, text in ipairs({ ... }) do table.insert(said[id], { leftText = "- " .. text, type = RETAIL and 8 or nil }) end
        end
        local function reset(...) people, onQuest, said = { ... }, {}, {} end
        local function read() Party:Changed(); for _ = 1, 6 do tick() end S:Render() end
        local function strip() return (texts():gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")) end
        local function sees(text, label) assert(strip():find(text, 1, true), label .. ": " .. strip()) end
        local function misses(text, label) assert(not strip():find(text, 1, true), label .. ": " .. strip()) end
        local function dots(text)
            local out, r = {}, row(text)
            for i, dot in ipairs(r.dots) do out[i] = not dot.shown and "" or dot.alpha3 == 0.3 and "grey" or dot.texture:find("Ring", 1, true) and "ring" or "full" end
            return table.concat(out, " ")
        end
        local BO = RETAIL and "Bo-Far" or "Bo Far" -- a realm on one, a surname on the other
        local wide, acquired = 0, getmetatable(S.rows[1].text).__index
        getmetatable(S.rows[1].text).__index = function(t, k) if k == "GetUnboundedStringWidth" then return function() return wide end end return acquired(t, k) end
        for _, r in ipairs(S.rows) do for _, dot in ipairs(r.dots) do dot.SetVertexColor = function(self, _, _, _, a) self.alpha3 = a end end end
        watches = { 1, 2 }; ns.db.collapseObjectives = false
        local A, B, C, D = { "Ann", "DRUID" }, { "Bo", "MAGE", "Far" }, { "Cy", "MAGE" }, { "Di", "DRUID" }

        reset(A); has(1, "Ann", "Wolves slain: 1/8", "Report"); S:Render()
        equal(dots("[5] Wolves"), "   ", "alone, no dots"); misses("Ann", "or names")
        inGroup = true; read()
        equal(dots("[5] Wolves"), "ring   ", "one other, still going"); equal(dots("[12] Harvest"), "   ", "none where nobody has it")
        sees("- Wolves slain: 3/8|Ann 1/8|- Report", "one line, under its objective")
        raid = true; tick(); S:Render(); misses("Ann", "not in raids"); equal(next(Party.cache), nil, "which forgets it all"); raid = false

        -- Two behind, then a window too narrow for both
        reset(A, B); has(1, "Ann", "Wolves slain: 4/8", "Report"); has(1, BO, "Wolves slain: 2/8", "Report"); read()
        sees("Bo 2/8 " .. two .. " Ann 4/8|", "two, furthest behind first")
        wide = 9999
        S:Render(); sees("2 behind " .. two .. " lowest Bo 2/8|", "or a count when they don't fit")
        wide = 0

        -- Done, not on it, and the same places throughout
        reset(A, B, C); has(1, BO, "Wolves slain: 8/8", "Report: 1/1"); has(1, "Cy", "Wolves slain: 5/8", "Report: 0/1"); read()
        equal(dots("[5] Wolves"), "grey full ring ", "a place each, in party order")

        reset(A); has(1, "Ann", "Wolves slain: 8/8", "Report"); read(); equal(dots("[5] Wolves"), "ring   ", "no count, so not assumed done")
        said[1][3].leftColor = { r = 0.5, g = 0.5, b = 0.5 }; read(); equal(dots("[5] Wolves"), "full   ", "until the game greys it out")

        -- Finished already, while the player isn't
        reset(A); has(1, "Ann", "Wolves slain: 8/8", "Report: 1/1"); read()
        sees("- Wolves slain: 3/8|Ann 8/8|", "someone who's done"); sees("- Report|Ann 1/1", "on one we've done too")
        ns.db.partyDone = false; S:Render(); misses("Ann", "optional"); ns.db.partyDone = true
        reset(A); has(1, "Ann", "Ready for turn-in"); read(); sees("- Wolves slain: 3/8|Ann 8/8|", "even once the game drops their counts")
        reset(A, B); has(1, "Ann", "Wolves slain: 8/8"); has(1, BO, "Wolves slain: 2/8"); read()
        sees("Bo 2/8 " .. two .. " Ann 8/8|", "after anyone behind"); wide = 9999; S:Render(); sees("Bo 2/8 " .. two .. " 1 done|", "or shorter"); wide = 0
        reset(A, B); has(1, "Ann", "Wolves slain: 8/8"); has(1, BO, "Ready for turn-in"); read()
        sees("Ann 8/8 " .. two .. " Bo 8/8|", "both done"); wide = 9999; S:Render(); sees("|2 done|", "or how many"); wide = 0
        reset(A, B, C); for _, name in ipairs({ "Ann", BO, "Cy" }) do has(1, name, "Wolves slain: 8/8") end
        ns.db.partyProgress = "always"; read(); sees("|3 done|", "a crowd is counted")
        reset(A, B, C); has(1, "Ann", "Wolves slain: 8/8"); has(1, BO, "Wolves slain: 8/8"); has(1, "Cy", "Wolves slain: 1/8")
        read(); sees("Cy 1/8 " .. two .. " 2 done|", "beside the one behind"); ns.db.partyProgress = "auto"

        -- Handed in isn't the same as never having had it
        do
            local online, mine, realOnline = true, true, UnitIsConnected
            UnitIsConnected = function() return online end
            reset(A); has(1, "Ann", "Ready for turn-in"); has(2, "Ann", "Ready for turn-in"); read()
            sees("- Ready for turn-in|Ann ready|", "both ready")
            onQuest, said = {}, {}; read()
            sees("- Wolves slain: 3/8|Ann 8/8|", "still there once it's handed in"); equal(dots("[5] Wolves"), "full   ", "and still a full dot")
            sees("- Ready for turn-in|Ann handed in|", "and says so when we're ready")
            ns.db.partyDone = false; S:Render(); misses("Ann", "optional too"); ns.db.partyDone = true
            C_QuestLog.IsOnQuest = function() return mine end; read(); sees("Ann 8/8", "while we're on it")
            mine = false; read(); read(); misses("Ann", "but not the next time round"); C_QuestLog.IsOnQuest = nil
            inGroup = false; tick(); inGroup = true
            has(1, "Ann", "Wolves slain: 2/8"); read(); onQuest, said = {}, {}; read(); misses("Ann", "dropped before it was done")
            has(1, "Ann", "Ready for turn-in"); read(); online, onQuest, said = false, {}, {}; read(); misses("Ann", "offline isn't handed in")
            online = true; read(); misses("Ann", "nor is coming back"); UnitIsConnected = realOnline
        end

        -- Four others: Automatic picks its quests
        reset(A, B, C, D); for i, name in ipairs({ "Ann", BO, "Cy", "Di" }) do has(1, name, "Wolves slain: " .. i .. "/8") end
        focus, Party.latest = 0, nil; read(); misses("behind", "a full party keeps to its dots"); equal(dots("[5] Wolves"), "ring ring ring ring", "all four")
        focus = 1; S:Render(); sees("4 behind " .. two .. " lowest Ann 1/8|", "but not for the focused quest"); focus = 0
        local wolves = select(2, find(1)).objectives[1]
        wolves.numFulfilled = 4; S:Render(); sees("4 behind", "or the one just progressed"); wolves.numFulfilled = 3; Party.latest = nil
        ns.db.partyProgress = "always"; S:Render(); sees("4 behind", "always means always")
        for _, mode in ipairs({ "tooltip", "off" }) do ns.db.partyProgress = mode; S:Render(); misses("behind", mode) end
        ns.db.partyProgress = "auto"; ns.db.partyDots = false; S:Render(); equal(dots("[5] Wolves"), "   ", "dots are optional"); ns.db.partyDots = true

        -- Waiting on
        reset(A, B); has(2, "Ann", "Oats: 1/6"); has(2, BO, "Oats: 6/6"); read()
        sees("- Ready for turn-in|Waiting on Ann [1/6]", "says who isn't done, and how far along they are"); equal(dots("[12] Harvest"), "ring full  ", "beside the dots")
        said[2] = nil; onQuest[2] = nil; has(2, "Ann", "Oats: 1/6"); has(2, BO, "Oats: 2/6"); read()
        sees("Waiting on Ann [1/6], Bo [2/6]|", "both, with their counts"); wide = 9999; S:Render(); sees("Waiting on 2|", "or how many, if that's too long"); wide = 0
        reset(A); has(2, "Ann", "Oats: 5/6", "Hay: 6/6", "Corn: 1/4", "Bales: 50%"); read()
        sees("Waiting on Ann [5/6] [1/4] [50%]|", "everything they have left"); wide = 9999; S:Render(); sees("Waiting on Ann [1/4]|", "or what's furthest behind"); wide = 0
        reset(A, B, C); for _, name in ipairs({ "Ann", BO, "Cy" }) do has(2, name, "Oats: 1/6") end; read(); sees("Waiting on 3|", "a crowd is only counted")
        reset(A, B); has(2, "Ann", "Oats: 1/6"); has(2, BO, "Oats: 2/6"); read()
        ns.db.partyWaiting = false; S:Render(); misses("Waiting", "optional"); ns.db.partyWaiting = true

        -- A fight that hides the numbers, one way or another
        reset(A); has(1, "Ann", "Wolves slain: 1/8", "Report"); read()
        issecretvalue = function(text) return type(text) == "string" and text:find("1/8", 1, true) ~= nil end
        read(); sees("Ann 1/8", "the last known numbers stay"); equal(Party.cache[1].people.Ann.stale, true, "marked as old")
        issecretvalue = function(text) return text == "Ann" end; read(); sees("Ann 1/8", "even if names are hidden")
        issecretvalue = nil; said[1] = nil; read(); sees("Ann 1/8", "or there's nothing at all")
        S.events.scripts.OnEvent(S.events, "GROUP_ROSTER_UPDATE"); S:Render(); sees("Ann 1/8", "or someone else drops out")
        has(1, "Ann", "Wolves slain: 2/8"); read(); sees("Ann 2/8", "until there's news"); equal(Party.cache[1].people.Ann.stale, nil, "which is current")

        -- An unreadable name can't hand its numbers to the person before
        reset(A, B); has(1, "Ann", "Wolves slain: 7/8"); has(1, "Hidden", "Wolves slain: 1/8")
        issecretvalue = function(text) return text == "Hidden" end; read(); misses("Ann 1/8", "never the wrong person"); misses("Bo 1/8", "nor another"); issecretvalue = nil

        inGroup = false; tick(); S:Render(); misses("Ann", "gone with the party"); equal(next(Party.cache), nil, "and forgotten")

        -- Sharing with others who have Dovetail
        do
            local Share, now, realTime = ns.Share, 100, GetTime
            local out, result, locked, instance = {}, 0, false, false
            GetTime = function() return now end
            local oldChat = C_ChatInfo
            C_ChatInfo = { RegisterAddonMessagePrefix = function() return 0 end, InChatMessagingLockdown = function() return locked end,
                SendAddonMessage = function(prefix, text, channel)
                    assert(prefix == "Dovetail" and #text <= 255 and not text:find("|", 1, true), "a message the game takes")
                    if result == 0 then out[#out + 1] = { text, channel } end
                    return result
                end }
            IsInGroup = function(kind) if kind == 2 then return instance end return inGroup end
            local online = {}
            UnitIsConnected = function(unit) return online[unit] ~= false end
            local MINE = "Ann-Realm"
            local function event(name, ...) Share.frame.scripts.OnEvent(Share.frame, name, ...) end
            local function hear(text, from, channel) event("CHAT_MSG_ADDON", "Dovetail", text, channel or "PARTY", from or MINE) end
            local function wait(seconds) for _ = 1, seconds * 5 do now = now + 0.2; tick() end S:Render() end
            local function sent() local t = {}; for i, m in ipairs(out) do t[i] = m[1] end out = {}; return table.concat(t, " ") end
            local objs = select(2, find(1)).objectives

            Share:Start(); reset(A); has(1, "Ann", "Wolves slain: 1/8", "Report"); wait(3)
            equal(sent(), "", "nothing while alone")
            inGroup = true; event("GROUP_ROSTER_UPDATE"); wait(8); equal(sent(), "1H", "only a hello if nobody has it")
            hear("1H"); wait(8)
            local first = sent(); assert(first:find("^1Q") and first:find("1p3/8,1/1", 1, true) and first:find("2r", 1, true), "then all of it: " .. first)
            wait(8); equal(sent(), "", "once")
            objs[1].numFulfilled = 5; event("QUEST_LOG_UPDATE"); wait(2); equal(sent(), "1Q1p5/8,1/1", "then only what's new")
            objs[1].numFulfilled = 3; result = 3; event("QUEST_LOG_UPDATE"); wait(4); result = 0; equal(sent(), "", "a refused message")
            wait(4); equal(sent(), "1Q1p3/8,1/1", "goes later")
            locked = true; objs[1].numFulfilled = 4; event("QUEST_LOG_UPDATE"); wait(6); equal(sent(), "", "none while WoW holds them back")
            locked = false; wait(4); equal(sent(), "1Q1p4/8,1/1", "and it catches up"); objs[1].numFulfilled = 3; event("QUEST_LOG_UPDATE"); wait(2); sent()

            -- Theirs beats the tooltip
            sees("Ann 1/8", "the game's count until they say")
            hear("1Q1p6/8,0/1"); wait(2); sees("Ann 6/8", "then their own"); sees("- Report|Ann 0/1", "with what the game doesn't count")
            sent(); hear("1Q1p7/8,1/1"); wait(1); sees("Ann 7/8", "as it happens"); sees("Ann 1/1", "and done is done")
            equal(dots("[5] Wolves"), "ring   ", "still going"); hear("1Q1r8/8,1/1"); wait(1); equal(dots("[5] Wolves"), "full   ", "until they're ready")
            hear("1Q1x"); wait(1); sees("Ann 1/8", "without it, the game's again")
            hear("1Q1p6/8,0/1"); locked = true; wait(1); sees("Ann 1/8", "held back, the game's is newer")
            said[1] = nil; wait(1); sees("Ann 6/8", "or theirs, if that's all there is"); equal(Party.cache[1].people.Ann.stale, true, "marked as old"); locked = false; wait(1)
            equal(Party.cache[1].people.Ann.stale, nil, "until it isn't")
            local told = {}; for i, line in ipairs(Party:Told({ id = 1 })) do told[i] = line.text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "") end
            equal(table.concat(told, "|"), "Ann|- Wolves slain: 6/8|- Report: 0/1", "and the tooltip has it")
            local function tip(gaps, ...)
                local lines = {}
                for i, text in ipairs({ ... }) do lines[i] = { text = text } end
                local got = {}
                for i, line in ipairs(Party:Tooltip({ id = 1 }, lines, gaps)) do got[i] = line.text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "") end
                return table.concat(got, "|")
            end
            local ANN = "Ann|- Wolves slain: 6/8|- Report: 0/1"
            equal(tip(false, "Ann", "- Wolves slain: 1/8", "- Report"), ANN, "over the game's older count")
            equal(tip(false), ANN, "or when the game has none")
            equal(tip(true, "- Wolves slain: 1/8"), ANN, "or can't be read in full")
            do
                people[2] = { "Bob", "MAGE" }; onQuest[1].Bob = true
                Party:Read(1)
                equal(tip(false, "Bob", "- Wolves slain: 2/8", "Ann", "- Wolves slain: 1/8"), "Bob|- Wolves slain: 2/8|" .. ANN, "everyone else keeps the game's")
                equal(tip(false, "Ann", "- Wolves slain: 1/8", "Bob", "- Wolves slain: 2/8"), ANN .. "|Bob|- Wolves slain: 2/8", "in either order")
                equal(tip(false, "Bob", "- Wolves slain: 2/8"), "Bob|- Wolves slain: 2/8|" .. ANN, "and nobody's left out")
                people[2], onQuest[1].Bob = nil, nil; Party:Read(1)
            end

            -- Nonsense, strangers and other channels
            for _, bad in ipairs({ "1Q1p9", "1Q1p1/0", "1Q1p2/8,", "1Q1p200%", "1Q1z2/8", "2Q1p2/8", "1Q", "", "1Q1p1/99999999999", "1Q1p" .. ("2/8,"):rep(80) }) do hear(bad) end
            hear("1Q1p2/8,0/1", "Stranger"); hear("1Q1p2/8,0/1", nil, "WHISPER"); hear("1Q1p2/8,0/1", nil, "RAID")
            issecretvalue = function(v) return v == "1Q1p2/8,0/1" end; hear("1Q1p2/8,0/1"); issecretvalue = nil
            wait(1); sees("Ann 6/8", "none of it counts")

            -- What we send is what they'd read
            Share.people.Ann = nil; hear("1H"); wait(7); local all = sent()
            for text in all:gmatch("%S+") do hear(text) end
            wait(1); equal(Share:For("Ann", 1).lines[1].short, "3/8", "there and back"); equal(Share:For("Ann", 2).ready, true, "ready too")

            -- A long log takes several messages, all of it getting through
            local realLog, realInfo, realObjectives = C_QuestLog.GetNumQuestLogEntries, C_QuestLog.GetInfo, C_QuestLog.GetQuestObjectives
            C_QuestLog.GetNumQuestLogEntries = function() return 35 end
            C_QuestLog.GetInfo = function(i) return { questID = 70000 + i, title = "Q" } end
            C_QuestLog.GetQuestObjectives = function() return { { text = "A", numFulfilled = 10, numRequired = 100 }, { text = "B", numFulfilled = 1, numRequired = 20 }, { text = "C", numFulfilled = 0, numRequired = 0 } } end
            local realComplete = C_QuestLog.IsComplete; C_QuestLog.IsComplete = function() return false end
            for _ = 1, 12 * 5 do now = now + 0.2; event("QUEST_LOG_UPDATE"); Share:Step() end
            local messages, quests = #out, 0
            for text in sent():gmatch("%S+") do for _ in text:gmatch("7%d%d%d%dp10/100,1/20,%-") do quests = quests + 1 end end
            equal(quests, 35, "every quest once"); assert(messages > 2 and messages < 6, "in a few messages: " .. messages)
            C_QuestLog.GetNumQuestLogEntries, C_QuestLog.GetInfo, C_QuestLog.GetQuestObjectives, C_QuestLog.IsComplete = realLog, realInfo, realObjectives, realComplete
            for _ = 1, 5 * 5 do now = now + 0.2; event("QUEST_LOG_UPDATE"); Share:Step() end
            assert(sent():find("70001x", 1, true), "dropped quests are said to be")

            -- Names: two people, same first name
            local D2 = { "Ann", "MAGE", "Far" }; local ANN2 = RETAIL and "Ann-Far" or "Ann Far"
            reset(A, D2); onQuest[1] = { Ann = true }; event("GROUP_ROSTER_UPDATE"); wait(3)
            hear("1Q1p5/8,0/1", RETAIL and "Ann-Far" or "Ann Far-Realm"); hear("1Q1p2/8,0/1", RETAIL and "Ann-Elsewhere" or "Bob")
            equal(Share:For(ANN2, 1).lines[1].short, "5/8", "the right one"); assert(Share:For("Ann", 1).lines[1].short ~= "5/8", "not the other")
            if not RETAIL then
                reset(D2); event("GROUP_ROSTER_UPDATE"); wait(3); hear("1Q1p4/8,0/1", "Ann-Realm")
                equal(Share:For(ANN2, 1).lines[1].short, "4/8", "a surname can be left off")
            end

            -- Leaving, dropping out, instances, raids and the setting
            reset(A); onQuest[1] = { Ann = true }; event("GROUP_ROSTER_UPDATE"); wait(2); equal(Share.people[ANN2], nil, "gone with them")
            hear("1Q1p6/8,0/1"); wait(8); sent()
            hear("1B"); equal(Share:Others(), 0, "bye"); hear("1Q1p6/8,0/1"); equal(Share:Others(), 1, "and back")
            online.party1 = false; event("UNIT_CONNECTION"); wait(1); equal(Share:Others(), 0, "offline"); online = {}; event("UNIT_CONNECTION"); wait(3)
            assert(sent():find("1H", 1, true), "asked again on return"); hear("1H"); wait(8); sent()
            instance = true; objs[1].numFulfilled = 6; event("QUEST_LOG_UPDATE"); wait(2); equal(out[1][2], "INSTANCE_CHAT", "a dungeon finder group"); instance = false; sent()
            event("PLAYER_ENTERING_WORLD"); wait(8); assert(sent():find("^1H 1Q"), "a loading screen starts over")
            assert(ns.Report and Share.last == "sent", "for the report")
            ns.db.partyShare = false; wait(1); equal(sent(), "1B", "off says so"); wait(5); hear("1Q1p6/8,0/1"); equal(sent(), "", "then nothing"); equal(Share:Others(), 0, "either way")
            ns.db.partyShare = true; wait(1); equal(sent(), "1H", "on again"); hear("1H"); wait(7); sent()
            raid = true; objs[1].numFulfilled = 3; event("QUEST_LOG_UPDATE"); wait(3); equal(sent(), "", "never in raids"); raid = false
            inGroup = false; wait(1); equal(next(Share.people), nil, "forgotten with the party")
            GetTime, C_ChatInfo, UnitIsConnected, Share.ready = realTime, oldChat, nil, nil
            IsInGroup = function() return inGroup end
        end
        UnitName, UnitClass, watches, ns.db.collapseObjectives = realName, realClass, oldWatches, oldFold
        getmetatable(S.rows[1].text).__index = acquired
        C_TooltipInfo, IsInRaid, RAID_CLASS_COLORS, C_QuestLog.IsUnitOnQuest = nil, nil, nil, nil
        S:Render()
    end

    -- Wowhead
    local Menu, old, opened = ns.HammerCore.Menu, ns.HammerCore.Menu.Open, nil
    Menu.Open = function(_, items) opened = items end
    local function entry(quest) S:QuestMenu(quest); for i, item in ipairs(opened) do if item.text == "Wowhead link" then return item, i end end end
    local quest = row("[5] Wolves").quest
    entry(quest).func()
    equal(Dialog.current.url, "https://www.wowhead.com/" .. (RETAIL and "" or "forever/") .. "quest=1", "a link for this game")
    Dialog:Dismiss(); Dialog.current = nil
    assert(entry({ id = 9, title = "Offered", attention = true }) and entry({ id = 9, title = "World", task = "world" }), "on every kind of quest")
    ns.db.wowhead = false; equal(entry(quest), nil, "optional"); equal(opened[#opened].text, "Abandon", "with the rest in place"); ns.db.wowhead = true
    Menu.Open, GetTime = old, realTime
end
-- ── Titan Panel and other data bars ──
do
    local B = ns.Broker
    equal(ns.HammerCore.Broker.object, nil, "no bar, no entry"); B:Update()
    local entry
    LibStub = { GetLibrary = function() return { NewDataObject = function(_, _, data) entry = data; return data end } end }
    ns.HammerCore.Broker:Create()
    equal(entry.type, "data source", "bars show its text")
    local function told(text, status, more)
        local g = more or {}
        g.GetStatus = function() return status end; g.GetText = function() return text end
        return g
    end
    local function text() for _ = 1, 5 do B:Step() end; return entry.text end
    local function hover()
        local out = {}
        entry.OnTooltipShow({ AddLine = function(_, line) out[#out + 1] = line end })
        return table.concat(out, "|")
    end
    ns.db.panelText, ns.db.panelLength = "guide", 40
    local talk, kill = told("Talk to |cffaaffaaBob|r", "passive"), told("Kill |cffffaaaaBoars|r |cffaaaaaa(3/8)|r", "incomplete")
    local done, gone = told("Accept Boars", "complete"), told("Secret way", "hidden")
    ZGV.CurrentStep = { goals = { gone, done, talk, kill } }
    ZGV.CurrentGuide, ZGV.CurrentStepNum = { title_short = "Westfall" }, 12
    equal(text(), "Kill Boars (3/8)", "the first thing left to do, in plain text")
    ZGV.Pointer = { DestinationWaypoint = { goal = talk } }
    equal(text(), "Talk to Bob", "Zygor's arrow comes first")
    equal(hover(), "Dovetail|Westfall, step 12| |Accept Boars|Talk to Bob|Kill Boars (3/8)| |Click: "
        .. B.ClickLabel() .. "|Right-click: menu", "the whole step on hover")
    ZGV.Pointer.DestinationWaypoint.goal = done; equal(text(), "Kill Boars (3/8)", "not once it's done")
    ZGV.Pointer.DestinationWaypoint.goal = told("Old step", "incomplete"); equal(text(), "Kill Boars (3/8)", "nor another step's")
    ZGV.Pointer.DestinationWaypoint = { title = "Corpse" }; equal(text(), "Kill Boars (3/8)", "nor a corpse")
    local sticky = told("Collect hides", "incomplete")
    ZGV.CurrentStickies = { { goals = { sticky } } }; ZGV.Pointer.DestinationWaypoint = { goal = sticky }
    equal(text(), "Collect hides", "a sticky step's goal can be tracked")
    ZGV.CurrentStickies, ZGV.Pointer = nil, nil
    ZGV.CurrentStep.goals = { talk }; equal(text(), "Talk to Bob", "words will do on their own")
    kill.GetText = function() error("changed") end
    ZGV.CurrentStep.goals = { kill, talk }; equal(text(), "Talk to Bob", "an error in Zygor is passed over"); hover()

    -- Nothing from a guide: the focused quest, or the first tracked.
    ZGV.CurrentStep, ZGV.CurrentGuide, ZGV.CurrentStepNum = nil, nil, nil
    focus, watches = 1, { 2 }
    equal(text(), "Wolves slain: 3/8", "the focused quest's next objective")
    assert(hover():find("Dovetail|Wolves|- Wolves slain: 3/8|- Report", 1, true), "and all of them on hover")
    focus = 0; equal(text(), "Hand in: Harvest", "a finished quest says so")
    watches = {}; equal(text(), "No quest", "nothing at all"); hover(); watches = { 1, 2 }

    ns.db.panelText = "quest"; ZGV.CurrentStep = { goals = { talk } }
    ns.Refresh(); equal(entry.text, "Wolves slain: 3/8", "a quest can be chosen over the guide, right away")
    ns.db.panelText, ZGV.CurrentStep = "guide", nil

    equal(B.Shorten("Kill Boars (3/8)", 20), "Kill Boars (3/8)", "short enough")
    equal(B.Shorten("Kill Enormous Angry Boars (3/8)", 20), "Kill Enormo... (3/8)", "cut, keeping the count")
    equal(B.Shorten("Escort the Very Slow Caravan (45%)", 20), "Escort the... (45%)", "or a percentage")
    equal(B.Shorten(("\195\169"):rep(25), 20), ("\195\169"):rep(17) .. "...", "letters aren't split")

    local folded = ns.Dock:Folded()
    assert(ns.Dock.active, "the list is showing")
    entry.OnClick(nil, "LeftButton"); equal(ns.Dock:Folded(), not folded, "a click folds the list")
    entry.OnClick(nil, "LeftButton"); equal(ns.Dock:Folded(), folded, "and opens it")
    ns.db.panelClick = "settings"; equal(B.ClickLabel(), "settings", "or opens settings"); ns.db.panelClick = "fold"
    LibStub = nil
end

-- Which quests an item is for, on its tooltip
do
    local N, C, db = ns.Needed, ns.Catalogue, ns.db
    if RETAIL then
        equal(C.own, false, "Forever only"); equal(hooked, nil, "so Retail's tooltips are left alone")
    else
        assert(hooked, "item tooltips are watched")
        local names = { [731] = "Pepper", [732] = "Okra", [733] = "Oats", [734] = "Salt", [735] = "Wolf Fang", [736] = "Sage", [737] = "Rope", [738] = "Skinning Knife", [739] = "Wand" }
        C_Item = C_Item or {}; C_Item.GetItemNameByID = function(id) return names[id] end
        local done, realDone, realGuides = {}, C_QuestLog.IsQuestFlaggedCompleted, ZGV.registeredguides
        C_QuestLog.IsQuestFlaggedCompleted = function(id) return done[id] or false end
        local shift, bind, bound, realGet = false, 1, false, ZGV.GetGuideByTitle
        IsShiftKeyDown = function() return shift end
        C_Item.GetItemInfo = function() return "x", nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, bind end
        C_Item.GetItemLocation = function(guid) return { guid } end; C_Item.IsBound = function() return bound end
        ZGV.GetGuideByTitle = function(_, title) for _, guide in ipairs(ZGV.registeredguides) do if guide.title == title then return guide end end end
        local tints = {}
        local function tip(id, on, guid)
            on = on or GameTooltip
            local said, single, double = {}, on.AddLine, on.AddDoubleLine
            on.AddLine = function(_, text) said[#said + 1] = text end
            on.AddDoubleLine = function(_, left, right, _, _, _, r, g, b)
                said[#said + 1] = left:gsub("|cff%x%x%x%x%x%x(.-)|r", "%1") .. " > " .. right; tints[#said] = ("%.2f %.2f %.2f"):format(r, g, b)
            end
            hooked(on, { id = id, guid = guid, dataInstanceID = 77 }); on.AddLine, on.AddDoubleLine = single, double
            return (table.concat(said, "|"):gsub("\195\151", "x"))
        end
        local function H(verdict, more) return " |Dovetail" .. (more and " (Shift for more)" or "") .. " > " .. verdict .. "|" end
        local function add(guide) table.insert(ZGV.registeredguides, guide); tip(732); for _ = 1, 4 do flush() end; equal(C.busy, false, "a new guide is read") return guide end
        local L = "    "
        equal(tip(741), H("Optional") .. "Mage Calling > Not in Zygor", "one Zygor only sends another race to")
        -- Listed, but in no guide
        equal(tip(732), H("Optional", true) .. "Westfall Stew > Not in Zygor", "a quest to come, less the other faction's")
        shift = true; equal(tip(732), H("Optional") .. "Westfall Stew (from level 30) > Not in Zygor", "Shift adds the level"); shift = false
        myLevel = 30; equal(tip(732), H("Optional") .. "Westfall Stew > Not in Zygor", "with nothing to add once it's high enough")
        do -- The game can't say these are completed, so they'd always look new
            local repeats = C.Repeats; C.Repeats = function(_, id) return id == 921 and "again" or nil end
            equal(tip(732), H("Optional") .. "Westfall Stew > Repeatable", "one you can do again"); C.Repeats = repeats
        end
        local zygor = ns.Zygor; ns.Zygor = function() end
        equal(tip(732), H("Optional") .. "Westfall Stew > Not started", "without Zygor, it isn't mentioned"); ns.Zygor = zygor
        -- Zygor's counts, in a guide that isn't on the route
        local wet = add({ title = "LEVELING\\Wetlands (27-31)", title_short = "Wetlands (27-31)", rawdata = "step\ncollect 3 Okra##732 |q 921/4 |goto Westfall/0 1,2\n"
            .. "\tcollect 2 Okra##732 |q 921/4\ncollect 2 Salt##734 |q 921/2\ncollect 4 Salt##734 |q 922/2\ncollect 9 Okra##732 |n\nbuy Rope##737 |q 922/1\nbuy Skinning Knife##738 |q 922\n|tip collect 5 Sage##736 |q 922/1\ncollect 8 Pepper##731 |q 104/1"
            .. "\ncollect 4 Wand##739 |q 922/1 |only if Priest" })
        local W = "Zygor: Wetlands (27-31) > "
        equal(tip(732), H("Optional", true) .. W .. "Other guide x3", "how many, the most it ever asks for")
        equal(tip(737), H("Optional", true) .. W .. "Other guide", "Zygor can be the only one to know, and may not say how many")
        equal(tip(738), "", "a tool to pick up isn't for the quest"); equal(tip(739), "", "nor is another class's line")
        equal(tip(736), "", "words in a tip don't count")
        myLevel = 32; equal(tip(732), H("Optional", true) .. W .. "Outlevelled x3", "below your level"); myLevel = 30
        db.itemQuestsGuide = false; equal(tip(732), H("Optional") .. "Westfall Stew > Other guide x3", "the quest, if guides are off"); db.itemQuestsGuide = true
        -- On the route, however it's reached
        local loch = add({ title = "LEVELING\\Loch", title_short = "Loch", rawdata = "step\ncollect 6 Okra##732 |q 921/4", next = "LEVELING\\Wetlands (27-31)", steps = {} })
        ZGV.CurrentGuide = loch; ZGV.CurrentStepNum = 1
        equal(tip(732), H("Keep for later", true) .. W .. "Later x6", "coming up beats already passed"); equal(tints[2], "0.45 0.72 1.00", "in blue")
        wet.next = "LEVELING\\Loch"; equal(tip(732), H("Keep for later", true) .. W .. "Later x6", "a route in a circle ends")
        loch.next = nil
        equal(tip(732), H("Optional", true) .. W .. "Other guide x6", "another guide beats steps already behind you")
        myLevel = 32; equal(tip(732), H("Optional", true) .. "Zygor: Current guide > Passed x6", "unless it's outlevelled"); myLevel = 30
        loch.headerdata = { next = "LEVELING\\Wetlands (27-31)" }
        equal(tip(732), H("Keep for later", true) .. W .. "Later x6", "read from the header until Zygor has")
        loch.steps = { { goals = { { questid = 921 } } }, {}, { goals = { {}, { questid = 921 } } } }; ZGV.CurrentStepNum = 2
        equal(tip(732), H("Keep for later", true) .. "Zygor: Current guide > Later x6", "still ahead in this one")
        ZGV.CurrentGuide, ZGV.CurrentStepNum = nil, nil
        -- Events, whose hand-ins name their quest further down the step
        add({ title = "EVENTS\\Darkmoon Faire\\Elwynn Forest\\Yebb", title_short = "Yebb",
            rawdata = "step\ncollect 5 Small Furry Paw##5134 |goto The Barrens 50,21 |n\ntalk Yebb##14829\n\taccept Small Furry Paws##7899 |goto Elwynn Forest 40,69 |or\n"
            .. "accept Something Else##7898\nstep\ncollect 4 Rope Ladder##5135 |n\n\nstep\naccept Not This One##7897" })
        equal(tip(5134), H("Optional", true) .. "Zygor: Darkmoon Faire > Event x5", "by event, not vendor"); equal(tip(5135), "", "but not from the next step")
        shift = true; equal(tip(5134), H("Optional") .. "Zygor: Darkmoon Faire > Event|" .. L .. "Small Furry Paws > x5", "Shift names the quest"); shift = false
        done[7899] = true; local repeats = C.Repeats
        C.Repeats = function(_, id) return id == 7899 and "again" or nil end
        equal(tip(5134), H("Optional") .. "Small Furry Paws > Repeatable x5", "done, but there's always another")
        C.Repeats = function(_, id) return id == 7899 and "event" or nil end
        equal(tip(5134), H("Optional") .. "Small Furry Paws > Event x5", "or it's back next time"); 
        C.Repeats = function(_, id) return id == 921 and "again" or nil end
        equal(tip(732), H("Optional", true) .. W .. "Other guide x6", "a guide says more than that it repeats"); C.Repeats = repeats
        equal(C:Repeats(7899), "again", "which the list knows"); equal(C:Repeats(921), nil, "and most aren't"); table.remove(ZGV.registeredguides)
        -- In the log
        equal(tip(733), H("Keep") .. "Spare > On quest 0/1", "one you're on, with its count"); equal(tints[2], "1.00 0.82 0.00", "in yellow")
        local spare = select(2, find(3)); local was = spare.objectives
        spare.objectives = { { text = "0/4 Wolf Fang", numFulfilled = 0, numRequired = 4 }, { text = "Wolf Fang Necklace: 0/1", numRequired = 1 } }
        equal(tip(735), H("Keep") .. "Spare > On quest 0/4", "even if no list knows it"); equal(tip(733), H("Keep") .. "Spare > On quest", "or it isn't an objective")
        spare.objectives = { { text = "Oats: 2/2", numFulfilled = 2, numRequired = 2 } }
        equal(tip(733), H("Keep") .. "Spare > On quest 2/2", "still Keep with enough"); equal(tints[2] .. tints[3], "1.00 0.82 0.000.25 0.90 0.35", "and only the count is green")
        spare.objectives = was
        -- Nothing half-read
        C.busy = true; equal(tip(732), "", "no answer until it's all read"); equal(tip(733), H("Keep") .. "Spare > On quest 0/1", "but the log can't be wrong"); C.busy = false
        -- Order, and how many
        equal(tip(734), H("Optional", true) .. W .. "Other guide|Listed Boars > Not in Zygor|Listed Crabs > Not in Zygor", "one line a guide, with no total")
        shift = true; equal(tip(734), H("Optional") .. W .. "Other guide|" .. L .. "Westfall Stew > x2|" .. L .. "Gooey Pie > x4|Listed Boars > Not in Zygor|Listed Crabs > Not in Zygor", "each count on Shift"); shift = false
        db.itemQuestsGuide = false; equal(tip(734), H("Optional", true) .. "Westfall Stew > Other guide x2|Gooey Pie > Other guide x4|Listed Boars > Not in Zygor", "three at most")
        shift = true; equal(tip(734), H("Optional") .. "Westfall Stew > Other guide x2|Gooey Pie > Other guide x4|Listed Boars > Not in Zygor|Listed Crabs > Not in Zygor", "the rest on Shift")
        db.itemQuestsShift = false; equal(tip(734), H("Optional") .. "Westfall Stew > Other guide x2|Gooey Pie > Other guide x4|Listed Boars > Not in Zygor", "which can be off")
        db.itemQuestsShift, db.itemQuestsGuide, shift = true, true, false
        -- Finished
        done[901], done[904], done[921] = true, true, true
        equal(tip(734), H("Optional", true) .. W .. "Other guide x4", "finished ones give way")
        equal(tip(732), H("Quests done") .. "Westfall Stew > Completed", "unless they're all there is")
        bind = 0; equal(tip(732), H("Auctionable") .. "Westfall Stew > Completed", "and it can be sold if it doesn't bind"); equal(tip(734), H("Optional", true) .. W .. "Other guide x4", "but not while something wants it")
        db.itemQuestsAuction = false; equal(tip(732), H("Quests done") .. "Westfall Stew > Completed", "which can be off"); db.itemQuestsAuction = true
        bind = 2; equal(tip(732), H("Quests done") .. "Westfall Stew > Completed", "bind on equip needs a look at the item itself")
        equal(tip(732, nil, "Item-1"), H("Auctionable") .. "Westfall Stew > Completed", "not worn yet"); bound = true
        equal(tip(732, nil, "Item-1"), H("Quests done") .. "Westfall Stew > Completed", "or it has been"); bind = nil
        equal(tip(732), H("Quests done") .. "Westfall Stew > Completed", "nor if the game hasn't said"); bind = 1
        db.itemQuestsDone = false; equal(tip(732), "", "finished ones can be off"); db.itemQuestsDone = true
        db.itemQuests = false; equal(tip(734), "", "as can the lot"); db.itemQuests = true
        equal(tip(5), "", "nothing to say about the rest"); equal(tip(732, CreateFrame("GameTooltip")), "", "or in comparison tooltips")
        issecretvalue = function(v) return v == 732 end; equal(tip(732), "", "a secret item is left alone"); issecretvalue = nil
        -- Shift redraws the tooltip that's up, and nothing else
        local drawn, isShown, on = 0, GameTooltip.IsShown, true
        local function event(name, ...) N.keys.scripts.OnEvent(N.keys, name, ...) end
        GameTooltip.IsShown = function() return on end
        GameTooltip.HasDataInstanceID = function(_, id) return id == 77 end; GameTooltip.RefreshDataNextUpdate = function() drawn = drawn + 1 end
        tip(734); event("MODIFIER_STATE_CHANGED", "LCTRL", 1); equal(drawn, 0, "not for Ctrl"); event("MODIFIER_STATE_CHANGED", "LSHIFT", 1); equal(drawn, 1, "Shift opens it up")
        shift = true; db.itemQuestsGuide = false; tip(734); event("MODIFIER_STATE_CHANGED", "LSHIFT", 0); equal(drawn, 2, "and letting go puts it back"); shift = false; db.itemQuestsGuide = true
        tip(5); event("MODIFIER_STATE_CHANGED", "LSHIFT", 1); equal(drawn, 2, "not for an item with nothing to say")
        tip(734); on = false; event("MODIFIER_STATE_CHANGED", "LSHIFT", 1); equal(drawn, 2, "or once it's gone")
        GameTooltip.IsShown = isShown; IsShiftKeyDown = nil; ZGV.GetGuideByTitle = realGet; table.remove(ZGV.registeredguides)
        myLevel = 20; C_QuestLog.IsQuestFlaggedCompleted, ZGV.registeredguides = realDone, realGuides
    end
end

-- Every default is still on a page
local source = assert(io.open("Options.lua")):read("*a")
for key in pairs(ns.DEFAULTS) do assert(source:find('"' .. key .. '"', 1, true), key .. " has no setting") end

local function files(toc)
    local out = {}
    for line in io.lines(toc) do if line:match("^[^#%s]") then out[#out + 1] = (line:gsub("%s+$", "")) end end
    return table.concat(out, "\n")
end
equal(files(NAME .. ".toc"), files(NAME .. "_Camelot.toc"), "both clients load the same files")

-- Changing the theme rebuilds the pages, and the ones in use follow changes.
do
    local HC = ns.HammerCore
    HC.Skin.Choose("ivy")
    HC.Settings:Show()
    local function everyPage(label)
        for _, spec in ipairs(HC.Settings.order) do
            HC.Settings:Show(spec.name)
            for _, tab in ipairs(HC.Settings.pages[spec.name].tabs or {}) do HC.Settings:Show(spec.name, tab) end
        end
        equal(next(HC.Settings.errors), nil, "every page builds in " .. label)
    end
    everyPage("ivy")
    local window, export = HC.Settings.window, ns.HiddenChanged
    HC.Skin.Choose("forge"); everyPage("forge")
    equal(HC.Settings.window ~= window, true, "settings are rebuilt")
    equal(ns.HiddenChanged ~= export, true, "the new page follows hidden quests")
    HC.Skin.Choose("ivy")
    equal(HC.Settings.window, window, "changing back returns the first settings")
    equal(ns.HiddenChanged, export, "whose page follows them again")
    HC.Settings:Hide()
end

io.write("dovetail tests passed: " .. TOC .. "\n")
