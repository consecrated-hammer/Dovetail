local _, ns = ...

-- Which quests an item is for, on its own tooltip. On Forever only: that's
-- where Dovetail has a list of quest items (QuestData_Camelot.lua). Zygor's
-- guides add how many, and whether the quest is still ahead in this guide.

local Needed = {}
ns.Needed = Needed

local MOST = 3 -- quests named before "+2 more"
local WAIT = 5 -- seconds after login before reading the lists
local COLOURS = {
    name = { 0.85, 0.65, 0.40 },
    needed = { 1, 0.82, 0 },
    enough = { 0.25, 0.9, 0.35 },
    later = { 0.45, 0.72, 1 },
    passed = { 0.6, 0.6, 0.6 },
    done = { 0.6, 0.6, 0.6 },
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

-- The Zygor guide a quest you haven't started is in, and whether that's behind
-- you. Nothing if no guide has it.
local function found(id, level)
    if inGuide(id) then return "Found later in this guide", "soon" end
    local zgv = ns.Zygor()
    local guide = zgv and ns.db.itemQuestsGuide and ns.Catalogue:Guide(id)
    if not guide then return nil end
    if guide == zgv.CurrentGuide then return "Found earlier in this guide", "passed" end
    -- An event's guides are named after its vendors, so say the event. Zygor
    -- shortens its "Events Guides" folder to "EVENTS" as it loads them.
    local name = tostring(guide.title):match("^EVENTS\\([^\\]+)\\") or guide.title_short
    if type(name) ~= "string" then return nil end
    local last = tonumber(name:match("%(%d+%-(%d+)%)"))
    return "Found in " .. name .. " guide", last and last < level and "passed" or "later"
end

-- Every line for an item, in order: { text, colour }.
function Needed:Lines(item, name)
    local wanted = ns.Catalogue:Wanted(item)
    local now, done, seen = {}, {}, {}
    local ahead = { soon = {}, later = {}, passed = {} }
    local function current(id, title)
        local obj = objective(id, name)
        local have, need = obj and tonumber(obj.numFulfilled) or 0, obj and tonumber(obj.numRequired) or 0
        local full = C_QuestLog.IsComplete(id) or obj and (obj.finished or need > 0 and have >= need)
        now[#now + 1] = { "Needed: " .. title .. (need > 0 and (" %d/%d"):format(have, need) or ""), full and "enough" or "needed" }
    end
    -- The log first: it knows about quests no list does.
    for index = 1, C_QuestLog.GetNumQuestLogEntries() do
        local info = C_QuestLog.GetInfo(index)
        local id = info and not info.isHeader and info.questID
        if id and (wanted[id] ~= nil or objective(id, name)) then
            seen[id] = true
            current(id, info.title)
        end
    end
    local others = {}
    for id in pairs(wanted) do if not seen[id] then others[#others + 1] = id end end
    table.sort(others)
    local level = UnitLevel("player") or 0
    for _, id in ipairs(others) do
        local title, from = ns.Catalogue:Mine(id)
        if not title then -- another class or faction's
        elseif C_QuestLog.IsQuestFlaggedCompleted(id) then
            done[#done + 1] = { "Quest done: " .. title, "done" }
        else
            local text, place = found(id, level)
            local list, many = ahead[place or "later"], wanted[id] or 0
            local line = text and list[text]
            if not line then
                line = { text or "Later: " .. title, place == "passed" and "passed" or "later", many = 0,
                    note = not text and from and from > level and " (from level " .. from .. ")" or "" }
                list[#list + 1] = line
                if text then list[text] = line end -- one line a guide, with its quests added up
            end
            line.many = line.many + many
        end
    end
    local all = {}
    for _, list in ipairs({ now, ahead.soon, ahead.later, ahead.passed }) do
        for _, line in ipairs(list) do
            if line.many then line[1] = line[1] .. (line.many > 0 and ", " .. line.many .. " needed" or "") .. line.note end
            all[#all + 1] = line
        end
    end
    if #all == 0 and ns.db.itemQuestsDone then all = done end
    if #all > MOST then
        local rest = #all - MOST
        for index = #all, MOST + 1, -1 do all[index] = nil end
        all[MOST + 1] = { "+" .. rest .. " more", "done" }
    end
    return all
end

function Needed.Tooltip(tooltip, data)
    if not ns.db or not ns.db.itemQuests then return end
    -- Not the "currently equipped" ones beside it.
    if tooltip ~= GameTooltip and tooltip ~= ItemRefTooltip then return end
    local item = data and data.id
    if secret(item) or type(item) ~= "number" then return end
    ns.Catalogue:Read() -- in case the guides changed
    local lines = Needed:Lines(item, C_Item.GetItemNameByID(item))
    if #lines == 0 then return end
    tooltip:AddLine(" ")
    tooltip:AddLine("Dovetail", unpack(COLOURS.name))
    for _, line in ipairs(lines) do
        local colour = COLOURS[line[2]]
        tooltip:AddLine(line[1], colour[1], colour[2], colour[3], true)
    end
end

function Needed:Start()
    if not ns.Catalogue.own or not TooltipDataProcessor then return end
    TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item, Needed.Tooltip)
    C_Timer.After(WAIT, function() if ns.db.itemQuests then ns.Catalogue:Read() end end)
end
