local _, ns = ...

-- Opening the quest log, finishing a pop-up quest and using an item all have to
-- run as Blizzard's own code: called from an addon they break the map or are
-- refused. So one secure button lies over the quest under the pointer and
-- presses Blizzard's buttons, and Blizzard's pop-up blocks are laid, unseen,
-- over their quests here. Both are placed by screen position. Anchoring them
-- to the list would lock the list in combat.

local Clicks = {}
ns.Clicks = Clicks

local PROXY = "DovetailLogButton"
local POPUP = "AutoQuestPopUpBlockTemplate"
local MODULES = { "QuestObjectiveTracker", "CampaignQuestObjectiveTracker" }
local saved, hooked = {}, {}

local TASKS = { world = { "WorldQuestObjectiveTracker" }, bonus = { "BonusObjectiveTracker" } }

-- Blizzard's own title button for a quest its tracker lists.
local function blizzardButton(questID, task)
    for _, name in ipairs(TASKS[task] or MODULES) do
        local module = _G[name]
        local block = module and module.GetExistingBlock and module:GetExistingBlock(questID)
        if type(block) == "table" and block.HeaderButton then return block.HeaderButton end
    end
end

-- Pressing the title of a finished auto-complete quest finishes it, so those
-- open the log through the menu bar instead.
local function logButton(quest)
    return not quest.ready and blizzardButton(quest.id, quest.task) or _G.QuestLogMicroButton
end

local function modifier()
    if IsAltKeyDown and IsAltKeyDown() or IsControlKeyDown and IsControlKeyDown() then return nil end
    return IsShiftKeyDown and IsShiftKeyDown() and "shift-" or ""
end

local function overlay()
    if Clicks.button then return Clicks.button end
    local proxy = CreateFrame("Button", PROXY, UIParent, "SecureActionButtonTemplate")
    proxy:RegisterForClicks("AnyUp")
    proxy:SetAttribute("useOnKeyDown", false)
    proxy:SetAttribute("type1", "click")
    proxy:SetSize(1, 1)
    proxy:EnableMouse(false)
    local b = CreateFrame("Button", nil, UIParent, "SecureActionButtonTemplate")
    b:Hide()
    b:RegisterForClicks("AnyUp")
    b:SetAttribute("useOnKeyDown", false)
    b:EnableMouseWheel(true)
    b:SetScript("OnMouseWheel", function(_, delta) ns.Dock:Wheel(delta) end)
    b:SetScript("OnEnter", function(self) if self.quest then ns.Dock:Hover(self.quest.id) end end)
    b:SetScript("OnLeave", function() ns.Dock:Unhover(true) end)
    -- Whatever isn't a protected action is an ordinary click on the list.
    b:SetScript("PostClick", function(self, mouse)
        local prefix = modifier()
        local which = mouse == "RightButton" and "type2" or "type1"
        if prefix and self:GetAttribute(prefix .. which) then return end
        if self.quest then ns.Dock:Click(self.quest, mouse) end
    end)
    Clicks.proxy, Clicks.button = proxy, b
    return b
end

-- What a plain left-click has to do through Blizzard: kind, value.
local function leftAction(quest)
    if quest.starter then return "item", "item:" .. quest.starter end
    if quest.ready then return "click", blizzardButton(quest.id) or _G.QuestLogMicroButton end
    if quest.opens and ns.db.leftClick == "log" then return "click", logButton(quest) end
end

function Clicks:Shown()
    return self.button and self.button:IsShown() and true or false
end

function Clicks:Hide()
    if not self:Shown() or InCombatLockdown() and not ns.Items.lastCall then return end
    self.button.quest = nil
    self.button:Hide()
end

-- area: { x, top, width, height } in screen units, or nil when out of sight.
function Clicks:Cover(quest, area, strata, level)
    if InCombatLockdown() then return end
    if not quest or not area or saved[quest.id] then return self:Hide() end
    local kind, value = leftAction(quest)
    if not value then kind = nil end
    if not kind and not quest.opens then return self:Hide() end
    local b = overlay()
    b:SetAttribute("type1", kind)
    b:SetAttribute("item1", kind == "item" and value or nil)
    b:SetAttribute("clickbutton1", kind == "click" and value or nil)
    -- Shift-clicking a tracked world quest's title is Blizzard's own untrack.
    local drop = quest.task == "world" and quest.watched and blizzardButton(quest.id, "world") or nil
    b:SetAttribute("shift-type1", drop and "click" or nil)
    b:SetAttribute("shift-clickbutton1", drop)
    local log = quest.opens and logButton(quest) or nil
    self.proxy:SetAttribute("clickbutton1", log)
    -- With Shift down that title would untrack the quest instead of opening it.
    self.proxy:SetAttribute("shift-clickbutton1", log and _G.QuestLogMicroButton or nil)
    local plain = ns.db.rightClick == "log"
    for prefix, on in pairs({ [""] = plain, ["shift-"] = not plain }) do
        on = on and log
        b:SetAttribute(prefix .. "type2", on and "macro" or nil)
        b:SetAttribute(prefix .. "macrotext2", on and ("/click " .. PROXY .. " LeftButton") or nil)
    end
    b.quest = quest
    b:SetFrameStrata(strata)
    b:SetFrameLevel(level)
    b:ClearAllPoints()
    b:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", area.x, area.top)
    b:SetSize(area.width, area.height)
    b:Show()
end

-- ── Blizzard's pop-ups ────────────────────────────────────────────────────

local function near(a, b) return math.abs((a or 0) - b) < 0.5 end

local function release(block)
    local old = saved[block]
    if not old or InCombatLockdown() and block:IsProtected() then return end
    saved[block] = nil
    if saved[old.questID] == block then saved[old.questID] = nil end
    -- Blizzard may have laid it out again since; then its place is right already.
    if select(2, block:GetPoint(1)) == UIParent then
        block:ClearAllPoints()
        for _, point in ipairs(old.points) do block:SetPoint(unpack(point)) end
    end
    block:SetSize(old.width, old.height)
    block:SetFrameStrata(old.strata)
    block:SetFrameLevel(old.level)
end

local function lay(block, area, strata, level)
    local scale = block:GetEffectiveScale() / UIParent:GetEffectiveScale()
    local x, top, width, height = area.x / scale, area.top / scale, area.width / scale, area.height / scale
    local _, anchor, _, px, py = block:GetPoint(1)
    local w, h = block:GetSize()
    if not (saved[block] and anchor == UIParent and near(px, x) and near(py, top) and near(w, width) and near(h, height)) then
        local old = saved[block]
        if not old then
            -- Its own figure: the frame may still be sliding open.
            old = { width = w, height = tonumber(block.height) or h, strata = block:GetFrameStrata(), level = block:GetFrameLevel() }
        end
        if anchor ~= UIParent then
            old.points = {}
            for i = 1, block:GetNumPoints() do old.points[i] = { block:GetPoint(i) } end
        end
        if old.questID and saved[old.questID] == block then saved[old.questID] = nil end
        old.questID, old.points = block.questID, old.points or {}
        saved[block], saved[block.questID] = old, block
        block:ClearAllPoints()
        block:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", x, top)
        block:SetSize(width, height)
    end
    block:SetFrameStrata(strata)
    block:SetFrameLevel(level)
    if not hooked[block] then
        hooked[block] = true
        block:HookScript("OnEnter", function(self) if saved[self] then ns.Dock:Hover(self.questID) end end)
        block:HookScript("OnLeave", function(self) if saved[self] then ns.Dock:Unhover(true) end end)
    end
end

-- Runs on every check: Blizzard puts its blocks back whenever it redraws.
-- areaFor(questID) gives the quest's place in the list, or nil.
function Clicks:Popups(areaFor, strata, level)
    local muted, current = ns.Others.blizzard, {}
    for _, name in ipairs(MODULES) do
        local module = _G[name]
        local used = module and type(module.usedBlocks) == "table" and module.usedBlocks[POPUP]
        for _, block in pairs(type(used) == "table" and used or {}) do
            if type(block) == "table" and block.questID and not (InCombatLockdown() and block:IsProtected()) then
                current[block] = true
                local area = muted and ns.db.attention and areaFor(block.questID)
                if area then lay(block, area, strata, level) else release(block) end
                if muted then
                    -- Not in this list: leave Blizzard's own pop-up on screen.
                    block:SetIgnoreParentAlpha(not ns.db.attention)
                    block:EnableMouse(area and true or not ns.db.attention)
                else
                    block:SetIgnoreParentAlpha(false)
                end
            end
        end
    end
    for key in pairs(saved) do
        if type(key) == "table" and not current[key] then release(key) end
    end
end
