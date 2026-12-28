local _, ns = ...
local HC = ns.HammerCore

-- What Dovetail says on Titan Panel and other data bars: the part of Zygor's
-- step being tracked, or a quest when there's no guide. The entry itself is
-- HammerCore's, and there isn't one without a bar to show it.

local Broker = {}
ns.Broker = Broker

local function secret(value) return issecretvalue and issecretvalue(value) or false end

-- One line of plain words. Bars have their own colours.
local function plain(text)
    if secret(text) or type(text) ~= "string" then return nil end
    text = text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|cn[^:]*:", ""):gsub("|r", ""):gsub("|T.-|t", ""):gsub("|A.-|a", "")
        :gsub("|H.-|h", ""):gsub("|h", ""):gsub("|n", " "):gsub("%s+", " "):gsub("^ ", ""):gsub(" $", "")
    return text ~= "" and text ~= "?" and text or nil
end

-- Cut to a length in letters, not bytes, keeping any count on the end.
function Broker.Shorten(text, limit)
    local letters = {}
    for letter in text:gmatch("[^\128-\191][\128-\191]*") do letters[#letters + 1] = letter end
    if #letters <= limit then return text end
    local count = text:match(" %(%d+[/%d%%]*%)$") or text:match(": %d+/%d+$") or ""
    if #count + 8 > limit then count = "" end
    return table.concat(letters, "", 1, limit - #count - 3):gsub("[%s:]+$", "") .. "..." .. count
end

-- Zygor's own wording and state for a goal. Its functions are only ever read
-- through here, so a change on its side can't raise an error on ours.
local function read(goal)
    if type(goal) ~= "table" then return nil end
    local ok, status, text = pcall(function() return goal:GetStatus(), goal:GetText(true) end)
    if not ok or secret(status) or status == "hidden" then return nil end
    text = plain(text)
    return text and { text = text, status = status } or nil
end

local function steps(zgv)
    local out = { zgv.CurrentStep }
    for _, step in ipairs(type(zgv.CurrentStickies) == "table" and zgv.CurrentStickies or {}) do
        if step ~= zgv.CurrentStep then out[#out + 1] = step end
    end
    return out
end

local function goals(step) return type(step) == "table" and type(step.goals) == "table" and step.goals or {} end

-- What Zygor's arrow is for, if that's part of a step on show and not done.
-- The arrow can also lead to a corpse or a spot picked on the map.
local function arrow(zgv)
    local pointer = type(zgv.Pointer) == "table" and zgv.Pointer or {}
    local way = pointer.DestinationWaypoint or type(pointer.ArrowFrame) == "table" and pointer.ArrowFrame.waypoint
    local target = type(way) == "table" and way.goal
    if not target then return nil end
    for _, step in ipairs(steps(zgv)) do
        for _, goal in ipairs(goals(step)) do if goal == target then return goal end end
    end
end

local function open(told) return told and (told.status == "incomplete" or told.status == "passive") end

-- The goal being tracked: the arrow's, then the first with something to do,
-- then the first that's only words.
function Broker:Tracking()
    local zgv = ns.Zygor()
    if not zgv or type(zgv.CurrentStep) ~= "table" then return nil end
    local target = arrow(zgv)
    local told = read(target)
    if open(told) then return told.text, target end
    local words, spare
    for _, goal in ipairs(goals(zgv.CurrentStep)) do
        told = read(goal)
        if told and told.status == "incomplete" then return told.text, goal end
        if open(told) and not words then words, spare = told.text, goal end
    end
    return words, spare
end

-- The focused quest, or the first one tracked.
local function quest()
    local id = ns.Quests:Focused()
    if not id or id == 0 then id = C_QuestLog.GetQuestIDForQuestWatchIndex and C_QuestLog.GetQuestIDForQuestWatchIndex(1) end
    if not id or not C_QuestLog.GetLogIndexForQuestID(id) then return nil end
    return id, plain(C_QuestLog.GetTitleForQuestID(id))
end

function Broker.Quest()
    local id, title = quest()
    if not title then return nil end
    if C_QuestLog.IsComplete(id) then return "Hand in: " .. title end
    for _, obj in ipairs(C_QuestLog.GetQuestObjectives(id) or {}) do
        local text = not obj.finished and plain(obj.text)
        if text then return text end
    end
    return title
end

function Broker:Text()
    local text = ns.db.panelText == "guide" and self:Tracking() or self.Quest()
    return text and self.Shorten(text, ns.db.panelLength) or "No quest"
end

-- Once a second is plenty, and only while a bar could be showing it.
local beat = 0
function Broker:Step()
    beat = beat + 1
    if beat % 5 == 0 then self:Update() end
end

function Broker:Update()
    if HC.Broker.object then HC.Broker:SetText(self:Text()) end
end

local function guideLines(tooltip, zgv)
    local guide = type(zgv.CurrentGuide) == "table" and plain(zgv.CurrentGuide.title_short)
    local number = tonumber(zgv.CurrentStepNum)
    if guide then tooltip:AddLine(guide .. (number and ", step " .. number or ""), 0.7, 0.7, 0.7) end
    local _, tracked = Broker:Tracking()
    for _, step in ipairs(steps(zgv)) do
        tooltip:AddLine(" ")
        for _, goal in ipairs(goals(step)) do
            local told = read(goal)
            if told then
                local r, g, b = 0.9, 0.9, 0.9
                if goal == tracked then r, g, b = 1, 0.82, 0 elseif told.status == "complete" then r, g, b = 0.5, 0.5, 0.5 end
                tooltip:AddLine(told.text, r, g, b, true)
            end
        end
    end
end

function Broker.Tooltip(tooltip)
    local zgv = ns.Zygor()
    if ns.db.panelText == "guide" and zgv and type(zgv.CurrentStep) == "table" then return guideLines(tooltip, zgv) end
    local id, title = quest()
    if not title then return tooltip:AddLine("No quest focused or tracked", 0.7, 0.7, 0.7) end
    tooltip:AddLine(title, 1, 0.82, 0, true)
    for _, obj in ipairs(C_QuestLog.GetQuestObjectives(id) or {}) do
        local text, shade = plain(obj.text), obj.finished and 0.5 or 0.9
        if text then tooltip:AddLine("- " .. text, shade, shade, shade, true) end
    end
end

-- With no list to fold, a click opens settings.
local function folds() return ns.db.panelClick == "fold" and ns.Dock.active end

function Broker.Click()
    if folds() then ns.Dock:Fold("all") else HC.Settings:Toggle() end
end

function Broker.ClickLabel()
    if not folds() then return "settings" end
    return ns.Dock:Folded() and "expand the list" or "collapse the list"
end
