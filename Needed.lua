local _, ns = ...

-- Which quests an item is for, on its own tooltip. On Forever only: that's
-- where Dovetail has a list of quest items (QuestData_Camelot.lua). Zygor's
-- guides add how many, and whether the quest is still ahead on their route.
-- Uses finds the quests, Verdict gives the answer, and Lines says why.

local Needed = {}
ns.Needed = Needed

local MOST = 3 -- lines under the heading, until Shift
local WAIT = 5 -- seconds after login before reading the lists
local TIMES = "\195\151" -- a multiplication sign
local COLOURS = {
    name = { 0.85, 0.65, 0.40 },
    text = { 0.9, 0.9, 0.9 },
    needed = { 1, 0.82, 0 },
    enough = { 0.25, 0.9, 0.35 },
    later = { 0.45, 0.72, 1 },
    maybe = { 1, 0.6, 0.25 },
    sell = { 1, 1, 1 },
    done = { 0.6, 0.6, 0.6 },
}
-- What a line can say, in the order they're listed.
local STATES = {
    current = { 1, "On quest", "needed" },
    ahead = { 2, "Later", "later" },
    route = { 3, "Later", "later" },
    event = { 4, "Event", "maybe" },
    other = { 5, "Other guide", "maybe" },
    unlisted = { 6, "Not in Zygor", "maybe" },
    unstarted = { 6, "Not started", "maybe" },
    again = { 7, "Repeatable", "maybe" },
    passed = { 8, "Passed", "maybe" },
    outlevelled = { 9, "Outlevelled", "maybe" },
    done = { 10, "Completed", "done" },
}

local function secret(value) return issecretvalue and issecretvalue(value) or false end

-- An item objective is the item's name and a count, either way round.
local function bare(text)
    return (text:gsub("^%s*%d+/%d+%s+", ""):gsub("%s*:?%s*%d+/%d+%s*$", ""))
end

-- The objective in a quest that asks for this item, if one does.
local function objective(id, name)
    for _, obj in ipairs(name and C_QuestLog.GetQuestObjectives(id) or {}) do
        local text = obj.text
        if not secret(text) and type(text) == "string" and bare(text) == name then return obj end
    end
end

-- Quests from the current step on, kept until the step changes.
local coming = {}
local function inGuide(id)
    local zgv = ns.Zygor()
    local guide = zgv and zgv.CurrentGuide
    if type(guide) ~= "table" or type(guide.steps) ~= "table" then return false end
    local from = tonumber(zgv.CurrentStepNum) or 1
    if coming.guide ~= guide or coming.from ~= from or coming.count ~= #guide.steps then
        coming = { guide = guide, from = from, count = #guide.steps, quests = {} }
        for index = from, #guide.steps do
            local step = guide.steps[index]
            for _, goal in ipairs(type(step) == "table" and type(step.goals) == "table" and step.goals or {}) do
                local quest = type(goal) == "table" and tonumber(goal.questid)
                if quest then coming.quests[quest] = true end
            end
        end
    end
    return coming.quests[id] == true
end

-- An event's guides are named after its vendors, so say the event. Zygor
-- shortens its "Events Guides" folder to "EVENTS" as it loads them.
local function eventOf(guide) return tostring(guide.title):match("^EVENTS\\([^\\]+)\\") end

-- Where a quest you haven't started is: its state, the guide's name, and how
-- far along Zygor's route. The best place wins if several guides have it.
local function placed(id, level)
    local zgv = ns.Zygor()
    if not zgv then return "unstarted" end
    if inGuide(id) then return "ahead", "Current guide" end
    local route, state, name, far = ns.Catalogue:Route(), "unlisted", nil, nil
    for _, guide in ipairs(ns.Catalogue:Guides(id)) do
        local title, event = guide.title_short, eventOf(guide)
        local last = type(title) == "string" and tonumber(title:match("%(%d+%-(%d+)%)"))
        local this = route[guide] and "route" or guide == zgv.CurrentGuide and "passed" or event and "event"
            or last and last < level and "outlevelled" or "other"
        if this == "passed" then title = "Current guide" else title = event or title end
        if type(title) == "string" and (not name or STATES[this][1] < STATES[state][1] or this == "route" and state == "route" and route[guide] < far) then
            state, name, far = this, title, route[guide]
        end
    end
    return state, name, far
end

-- Every quest an item is for: { id, title, state, guide, far, many | have and need, full, from }.
function Needed:Uses(item, name)
    local wanted, out, seen = ns.Catalogue:Wanted(item), {}, {}
    -- The log first: it knows about quests no list does.
    for index = 1, C_QuestLog.GetNumQuestLogEntries() do
        local info = C_QuestLog.GetInfo(index)
        local id = info and not info.isHeader and info.questID
        if id and (wanted[id] ~= nil or objective(id, name)) then
            local obj = objective(id, name)
            local have, need = obj and tonumber(obj.numFulfilled) or 0, obj and tonumber(obj.numRequired) or 0
            seen[id] = true
            out[#out + 1] = { id = id, title = info.title, state = "current", have = have, need = need,
                full = (C_QuestLog.IsComplete(id) or obj and (obj.finished or need > 0 and have >= need)) and true or false }
        end
    end
    -- The rest only once it's all been read: half of it would give the wrong answer.
    if not ns.Catalogue:Ready() then return out end
    local level = UnitLevel("player") or 0
    for id, many in pairs(wanted) do
        if not seen[id] and not ns.Catalogue:Barred(id) then
            local title, from = ns.Catalogue:Mine(id)
            local use = { id = id, title = title or C_QuestLog.GetTitleForQuestID(id) or "Quest " .. id, many = many or nil,
                from = from and from > level and from or nil }
            if C_QuestLog.IsQuestFlaggedCompleted(id) then
                local again = ns.Catalogue:Repeats(id)
                use.state = again or "done"
            else
                use.state, use.guide, use.far = placed(id, level)
                -- The game never marks some of these as completed, so say what they are.
                if not use.guide then use.state = ns.Catalogue:Repeats(id) or use.state end
            end
            out[#out + 1] = use
        end
    end
    table.sort(out, function(a, b)
        local one, two = STATES[a.state][1], STATES[b.state][1]
        if one ~= two then return one < two end
        if a.far ~= b.far then return (a.far or 0) < (b.far or 0) end
        if one == 1 and a.full ~= b.full then return not a.full end
        return a.id < b.id
    end)
    return out
end

-- Whether it could go on the auction house. Most quest items can't.
local function sellable(item, guid)
    local bind = select(14, C_Item.GetItemInfo(item))
    if bind == 0 then return true end
    if bind ~= 2 or not guid or secret(guid) or not C_Item.GetItemLocation then return false end
    local where = C_Item.GetItemLocation(guid) -- bind on equip: has this one been?
    return where and not C_Item.IsBound(where) or false
end

-- The answer, from every use there is: its words and colour. It never says an
-- item is safe to sell to a vendor, as quests aren't all that items are for.
function Needed:Verdict(uses, item, guid)
    local first = uses[1].state -- they're sorted
    if first == "current" then return "Keep", "needed" end
    if first == "ahead" or first == "route" then return "Keep for later", "later" end
    if first ~= "done" then return "Optional", "maybe" end
    if ns.db.itemQuestsAuction and sellable(item, guid) then return "Auctionable", "sell" end
    return "Quests done", "done"
end

local function times(text, many) return many and text .. " " .. TIMES .. many or text end

local function named(use)
    return use.from and ("%s (from level %d)"):format(use.title, use.from) or use.title
end

-- The lines under it: { left, right, colour, faint }, and whether Shift has more.
function Needed:Lines(uses, all)
    local lines, rows, more = {}, {}, false
    local only = uses[1].state == "done"
    for _, use in ipairs(uses) do
        local state = STATES[use.state]
        local key = use.guide and ns.db.itemQuestsGuide and use.guide .. "|" .. use.state
        local row = key and rows[key]
        if use.state == "done" and not only and not all then
            more = true
        elseif row then
            row.quests[#row.quests + 1] = use
        else
            row = { left = key and "Zygor: " .. use.guide or use.title, right = state[2], colour = state[3], quests = { use }, guide = key and true }
            if use.state == "current" then
                row.right = use.need > 0 and ("%s %d/%d"):format(state[2], use.have, use.need) or state[2]
                row.colour = use.full and "enough" or state[3]
            elseif use.from and not key then
                more = true
                if all then row.left = named(use) end
            end
            rows[#rows + 1] = row
            if key then rows[key] = row end
        end
    end
    for index, row in ipairs(rows) do
        if row.guide then more = true end
        if index > MOST and not all then more = true; break end
        -- Quests in one guide aren't added up: you may never do them all.
        local many = #row.quests == 1 and not (all and row.guide) and row.quests[1].state ~= "done" and row.quests[1].many or nil
        lines[#lines + 1] = { row.left, times(row.right, many), row.colour }
        for _, use in ipairs(all and row.guide and row.quests or {}) do
            lines[#lines + 1] = { "    " .. named(use), use.many and TIMES .. use.many or " ", row.colour, true }
        end
    end
    return lines, more
end

local shown = {} -- by tooltip, the item data Shift would add to

function Needed.Tooltip(tooltip, data)
    if not ns.db or not ns.db.itemQuests then return end
    -- Not the "currently equipped" ones beside it.
    if tooltip ~= GameTooltip and tooltip ~= ItemRefTooltip then return end
    shown[tooltip] = nil
    local item = data and data.id
    if secret(item) or type(item) ~= "number" then return end
    ns.Catalogue:Read() -- in case the guides changed
    local uses = Needed:Uses(item, C_Item.GetItemNameByID(item))
    if #uses == 0 or uses[1].state == "done" and not ns.db.itemQuestsDone then return end
    local all = ns.db.itemQuestsShift and IsShiftKeyDown() or false
    local verdict, tint = Needed:Verdict(uses, item, data.guid)
    local lines, more = Needed:Lines(uses, all)
    more = more and ns.db.itemQuestsShift
    shown[tooltip] = (more or all) and data.dataInstanceID or nil
    local function add(left, right, one, two)
        tooltip:AddDoubleLine(left, right, one[1], one[2], one[3], two[1], two[2], two[3])
    end
    tooltip:AddLine(" ")
    add("Dovetail" .. (more and not all and " |cff808080(Shift for more)|r" or ""), verdict, COLOURS.name, COLOURS[tint])
    for _, line in ipairs(lines) do
        add(line[1], line[2], (line[4] or line[3] == "done") and COLOURS.done or COLOURS.text, COLOURS[line[3]])
    end
end

-- Shift pressed or let go: draw the tooltip again if it's still that item.
function Needed.Shift(_, _, key)
    if key ~= "LSHIFT" and key ~= "RSHIFT" then return end
    for tooltip, instance in pairs(shown) do
        if tooltip:IsShown() and tooltip.RefreshDataNextUpdate and tooltip:HasDataInstanceID(instance) then tooltip:RefreshDataNextUpdate() end
    end
end

function Needed:Start()
    if not ns.Catalogue.own or not TooltipDataProcessor then return end
    TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item, Needed.Tooltip)
    self.keys = CreateFrame("Frame")
    self.keys:RegisterEvent("MODIFIER_STATE_CHANGED")
    self.keys:SetScript("OnEvent", Needed.Shift)
    C_Timer.After(WAIT, function() if ns.db.itemQuests then ns.Catalogue:Read() end end)
end
