package.path = "./tests/hammercore/?.lua;" .. package.path
local wow = require("wow")
local NAME = "Dovetail"
local TOC = arg[1] or NAME .. "_Camelot.toc" -- Dovetail.toc for Retail

local function equal(actual, expected, label)
    if actual ~= expected then
        error(label .. ": expected " .. tostring(expected) .. ", got " .. tostring(actual), 2)
    end
end

local meta = { Version = "0.1.0" }
for line in io.lines(TOC) do
    local key, value = line:match("^## (X%-Dovetail[%w-]+): (.-)%s*$")
    if key then meta[key] = value end
end
local RETAIL = TOC == NAME .. ".toc"
wow.Install({ [NAME] = meta })

-- ── A client with a quest log, Zygor and Blizzard's tracker ──
local combat, inGroup, focus, abandoned = false, false, 0, nil
local timers, tick = {}, nil
InCombatLockdown = function() return combat end
IsInGroup = function() return inGroup end
UnitName = function() return "Tester" end
GetRealmName = function() return "Realm" end
GetRealZoneText = function() return "Westfall" end
IsModifiedClick = function() return false end
STANDARD_TEXT_FONT = "font"
UIParent:SetSize(1920, 1080)
C_Timer = { After = function(_, fn) timers[#timers + 1] = fn end,
    NewTicker = function(_, fn) tick = fn end }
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

-- ── Load as the TOC does ──────────────────────────────────────────────────
local ns = wow.LoadHammerCore("Libs/HammerCore", NAME)
for line in io.lines(TOC) do
    if line:match("^%w+%.lua") then assert(loadfile((line:gsub("%s+$", ""))))(NAME, ns) end
end
equal(ns.DEFAULTS.show, "all", "shows every quest out of the box")
equal(ns.DEFAULTS.zoneOnly, true, "in this zone only")
equal(ns.DEFAULTS.sort, "distance", "nearest first")
-- The checks below start from the plainest view.
DovetailDB = { show = "tracked", zoneOnly = false, sort = "tracked" }
local fire = ns.loader.scripts.OnEvent
fire(ns.loader, "ADDON_LOADED", NAME)
fire(ns.loader, "PLAYER_LOGIN")
local S, panel = ns.Dock, ns.Dock.panel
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
C_Map = { GetBestMapForUnit = function() return 7 end }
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
local tall = panel.height
ns.db.filterBar = false; ns.Refresh()
equal(panel.bar.shown, false, "the bar can go"); equal(tall - panel.height, 17, "and takes its room")
ns.db.filterBar = true; ns.Refresh()

-- Auto-fold
local kind = "none"
IsInInstance = function() return kind ~= "none", kind end
local function event(name, ...) S.events.scripts.OnEvent(S.events, name, ...) end
ns.db.foldCombat, ns.db.foldDungeon, ns.db.foldRaid = true, true, true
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
ns.db.foldCombat, ns.db.foldDungeon, ns.db.foldRaid = false, false, false; ns.Refresh()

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
equal(ns.db.fixedHeight, false, "a long list isn't fixed")
S.content = 100; S:Fit(false); local short = panel.height; assert(short < 200, "short lists shrink")
cursor = 500; run("OnMouseDown", "LeftButton"); cursor = 500 - (300 - short); run("OnUpdate"); run("OnMouseUp")
equal(panel.height, 300, "dragging past the last quest leaves blank space"); equal(ns.db.fixedHeight, true, "and keeps it")
S.content = 2000; S:Fit(false); equal(panel.height, 300, "at the same height for a long list")
S.content = 100; S:Fit(false); cursor = 500; run("OnMouseDown", "LeftButton"); cursor = 2000; run("OnUpdate"); run("OnMouseUp")
equal(ns.db.fixedHeight, false, "dragging back up frees it"); ns.db.maxHeight = 320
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
ns.db.attention = false; bag = { 51 }; event("BAG_UPDATE_DELAYED"); tick(); assert(not texts():find("Torn", 1, true), "all of it is optional")
ns.db.attention, bag = true, {}; event("BAG_UPDATE_DELAYED"); tick()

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
        ns.db.worldQuests = false; ns.Refresh()
        equal(WorldQuestObjectiveTracker.alpha, 1, "switched off, Blizzard keeps them")
        equal(title.HeaderButton.mouseEnabled, true, "with their clicks")
        assert(not texts():find("Race", 1, true), "and this list doesn't")
        ns.db.worldQuests = true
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
equal(ns.db.askedEllesmere, true, "and remembers asking")
Dialog.current.onAccept(); equal(state, 0, "yes turns it off"); equal(saved, 1, "saves"); equal(reloads, 1, "and reloads")
Dialog:Dismiss(); Dialog.current = nil; ns.Setup:Ask(); equal(Dialog.current, nil, "only once")

-- Settings window
SlashCmdList.DOVETAIL("")
panel.header.gear.scripts.OnClick(panel.header.gear)
equal(ns.HammerCore.Settings:IsShown(), true, "the gear opens settings")
SlashCmdList.DOVETAIL("")
equal(ns.HammerCore.Settings:IsShown(), true, "the bare command opens settings")
local Settings = ns.HammerCore.Settings
for _, page in ipairs({ "Window", "Quests" }) do Settings:Select(page) end
local _, problem = next(ns.HammerCore.Settings.errors)
equal(problem, nil, "every settings page builds")
local function setting(page, tab, label) return assert(Settings.pages[page].bodies[tab].hcRows[label], label) end
ns.db.maxHeight = 447; Settings:Select("Window")
equal(setting("Window", "Window", "Height").hcValueBox:GetText(), "447", "a height fits its box")
local with = setting("Window", "Window", "Hide with Zygor").hcCheckbox
ns.db.zygorHidden = "hide"; Settings:Select("Window"); equal(with:GetChecked(), true, "hides with Zygor")
with.scripts.OnClick(with); equal(ns.db.zygorHidden, "stay", "off keeps the list")
with.scripts.OnClick(with); equal(ns.db.zygorHidden, "hide", "on hides it")
for _, case in ipairs({ { "groupByZone", "Quests", "List", "Current zone first", "hcCheckbox" },
    { "icons", "Quests", "Display", "Icon size", "hcSlider" },
    { "items", "Quests", "Clicks and items", "Item size", "hcSlider" } }) do
    local key, page, tab, label, control = unpack(case)
    for _, on in ipairs({ false, true }) do
        ns.db[key] = on; Settings:Select(page, tab)
        equal(setting(page, tab, label)[control].enabled, on, label .. " follows " .. key)
    end
end
-- The short command is listed with the core ones
equal(ns.HammerCore.Commands:Sections()[1].entries[2].usage, "/dt", "/dt is listed under the full command")
 equal(_G.SLASH_DOVETAIL2, "/dt", "and it works")
-- Every default is still on a page
local source = assert(io.open("Options.lua")):read("*a")
for key in pairs(ns.DEFAULTS) do assert(source:find('"' .. key .. '"', 1, true), key .. " has no setting") end

local function files(toc)
    local out = {}
    for line in io.lines(toc) do if line:match("^[^#%s]") then out[#out + 1] = (line:gsub("%s+$", "")) end end
    return table.concat(out, "\n")
end
equal(files(NAME .. ".toc"), files(NAME .. "_Camelot.toc"), "both clients load the same files")

io.write("dovetail tests passed: " .. TOC .. "\n")
