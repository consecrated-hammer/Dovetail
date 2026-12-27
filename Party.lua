local _, ns = ...

-- How the rest of a party is getting on with each quest. The game says who has
-- a quest, and its party tooltip has their counts, so nobody else needs this.

local Party = { cache = {}, hurry = 0 }
ns.Party = Party

local LINE = Enum and Enum.TooltipDataLineType or {}
local cursor, before = 0, {}

local function secret(value) return issecretvalue and issecretvalue(value) or false end

local function plain(text)
    return (text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("|T.-|t", ""):gsub("^%s+", ""):gsub("%s+$", ""))
end

-- An objective without its numbers, which is what's the same for everyone.
local function stem(text)
    text = plain(text):gsub("^%-%s*", ""):gsub("[%d,.]+%s*/%s*[%d,.]+", ""):gsub("%(?%d+%%%)?", "")
    return (text:gsub("[%s:：%-]+", " "):gsub("^ ", ""):gsub(" $", ""):lower())
end

local function count(text)
    local have, need = text:match("([%d,.]+)%s*/%s*([%d,.]+)")
    if have then
        have, need = tonumber((have:gsub("[,.]", ""))), tonumber((need:gsub("[,.]", "")))
        if have and need then return have, need, have .. "/" .. need end
    end
    local percent = tonumber(text:match("(%d+)%%"))
    if percent then return percent, 100, percent .. "%" end
end

-- Raids are too big for this, and the game only says for your own subgroup.
function Party:On() return IsInGroup() and not (IsInRaid and IsInRaid()) and true or false end

-- The others, in party order. A name that can't be read keeps the last list.
function Party:Roster()
    local out = {}
    if not self:On() then self.roster = out; return out end
    for index = 1, 4 do
        local unit = "party" .. index
        if UnitExists(unit) then
            local name, realm = UnitName(unit)
            if secret(name) or secret(realm) then return self.roster or {} end
            local _, class = UnitClass(unit)
            if secret(class) then class = nil end
            if name then
                local full = realm and realm ~= "" and (name .. "-" .. realm) or name
                out[#out + 1] = { unit = unit, name = name, full = full, class = class }
            end
        end
    end
    self.roster = out
    return out
end

-- Their objectives out of the tooltip: { [full name] = lines }. An unreadable
-- line spoils that person's lot, because half a count is worse than an old one.
local function progress(questID, roster)
    local read = C_TooltipInfo and C_TooltipInfo.GetQuestPartyProgress
    local data, out, who, lost = read and read(questID, true, true), {}, nil, false
    local function person(text)
        for _, one in ipairs(roster) do if text == one.full then return one.full end end
        for _, one in ipairs(roster) do if text:match("^[^%-]+") == one.name then return one.full end end
    end
    for _, line in ipairs(data and data.lines or {}) do
        local text, kind = line.leftText, line.type
        if secret(text) or secret(kind) then
            -- It may have been the next person's name, so nothing after it is anyone's.
            if who then out[who] = nil end
            who, lost = nil, true
        elseif type(text) == "string" and text:find("%S") then
            local clean = plain(text)
            local name = not (kind and kind == LINE.QuestObjective) and person(clean)
            if name or kind and kind == LINE.QuestPlayer then
                who = name or nil
                if who then out[who] = {} end
            elseif who then
                local have, need, short = count(clean)
                local c, done = line.leftColor, nil
                if have then
                    done = have >= need
                elseif clean:find(_G.QUEST_WATCH_QUEST_READY or "Ready for turn-in", 1, true) then
                    out[who].ready = true
                elseif c and not secret(c.r) and math.abs(c.r - c.g) < 0.02 and math.abs(c.g - c.b) < 0.02 and c.r < 0.75 then
                    done = true -- the game greys out what's finished
                end
                table.insert(out[who], { stem = stem(clean), have = have, need = need, short = short, done = done })
            end
        end
    end
    return out, lost
end

-- Reads one quest again. True if anything changed.
function Party:Read(questID)
    local roster, old = self:Roster(), self.cache[questID] or { people = {} }
    local on, any = {}, false
    for _, one in ipairs(roster) do
        local has = C_QuestLog.IsUnitOnQuest and C_QuestLog.IsUnitOnQuest(one.unit, questID)
        if secret(has) then
            local was = old.people[one.full]
            has = was and was.on or false
        end
        on[one.full] = has and true or false
        any = any or on[one.full]
    end
    local lines = any and progress(questID, roster) or {}
    local new, key = { people = {}, list = {}, any = any }, {}
    for _, one in ipairs(roster) do
        local was, has = old.people[one.full], lines[one.full]
        local person = { name = one.name, class = one.class, on = on[one.full] }
        if person.on then
            if has and #has > 0 then
                person.lines, person.ready, person.behind = has, true, false
                for _, line in ipairs(has) do
                    if not line.done and not has.ready then person.ready = false end
                    if line.done == false then person.behind = true end
                end
            elseif was and was.lines then
                -- Nothing readable just now, as in a fight: the last we knew, dimmed.
                person.lines, person.ready, person.behind, person.stale = was.lines, was.ready, was.behind, true
            end
        end
        new.people[one.full], new.list[#new.list + 1] = person, person
        key[#key + 1] = ("%s:%s:%s:%s"):format(one.full, tostring(person.on), tostring(person.ready), tostring(person.stale))
        for _, line in ipairs(person.lines or {}) do key[#key + 1] = line.stem .. (line.short or tostring(line.done)) end
    end
    new.key = table.concat(key, "|")
    self.cache[questID] = new
    return new.key ~= old.key
end

-- What's known about a listed quest, or nil if nobody else is on it.
function Party:For(quest)
    if quest.found or not self:On() then return nil end
    if not self.cache[quest.id] then self:Read(quest.id) end
    local known = self.cache[quest.id]
    return known.any and known or nil
end

-- Those who haven't finished an objective, furthest behind first.
function Party:Behind(known, obj)
    local out, want = {}, stem(obj.text)
    for _, person in ipairs(known.list) do
        local match
        for _, line in ipairs(person.on and person.lines or {}) do
            if line.stem == want and not match then match = line end
        end
        -- Wording can differ, but the same place and total is the same objective.
        local same = not match and obj.index and person.on and person.lines and person.lines[obj.index]
        if same and same.need and same.need == obj.need then match = same end
        if match and match.have and not match.done then
            out[#out + 1] = { name = person.name, class = person.class, stale = person.stale, short = match.short,
                part = match.need > 0 and match.have / match.need or 0, order = #out }
        end
    end
    table.sort(out, function(a, b)
        if a.part ~= b.part then return a.part < b.part end
        return a.order < b.order
    end)
    return out
end

local function painted(person)
    local colour = not person.stale and person.class and RAID_CLASS_COLORS and RAID_CLASS_COLORS[person.class]
    return colour and colour.colorStr and ("|c%s%s|r"):format(colour.colorStr, person.name) or person.name
end

-- The one line for an objective, and a shorter one if that doesn't fit.
function Party:Line(known, obj)
    local behind = self:Behind(known, obj)
    if #behind == 0 then return nil end
    local first, stale = behind[1], false
    for _, person in ipairs(behind) do stale = stale or person.stale end
    local one = painted(first) .. " " .. first.short
    if #behind == 1 then return one, nil, stale end
    local many = ("%d behind · lowest %s"):format(#behind, one)
    if #behind == 2 then return one .. " · " .. painted(behind[2]) .. " " .. behind[2].short, many, stale end
    return many, nil, stale
end

-- For a quest that's ready to hand in while someone else is known to be short.
function Party:Waiting(known)
    local out, stale = {}, false
    for _, person in ipairs(known.list) do
        if person.on and person.behind and not person.ready then
            out[#out + 1] = person
            stale = stale or person.stale or false
        end
    end
    if #out == 0 then return nil end
    return "Waiting on " .. (#out == 1 and painted(out[1]) or #out), stale
end

-- With three or more others, Automatic keeps the lines to the focused quest and
-- the last one you got somewhere with. Everything else still has its dots.
function Party:Lines(quest, focus)
    local mode = ns.db.partyProgress
    if mode == "always" then return true end
    return mode == "auto" and (#(self.roster or {}) < 3 or quest.id == focus or quest.id == self.latest)
end

-- Notices which quest the player last got somewhere with.
function Party:Note(quests)
    for _, quest in ipairs(quests) do
        if not quest.found then
            local sum = quest.complete and math.huge or 0
            for _, obj in ipairs(quest.objectives) do sum = sum + (obj.progress or 0) end
            if before[quest.id] and sum > before[quest.id] then self.latest = quest.id end
            before[quest.id] = sum
        end
    end
end

-- Someone joined, left or got somewhere, so go round the whole list quickly.
function Party:Changed() self.hurry = #(ns.Quests.list or {}) end

function Party:Forget()
    self.cache, self.roster, self.hurry, self.latest = {}, nil, 0, nil
end

-- Reads a quest or few at a time, so a long list never costs one big frame.
-- True if the list needs drawing again.
function Party:Step()
    if not self:On() or not (ns.db.partyDots or ns.db.partyWaiting or ns.db.partyProgress == "auto" or ns.db.partyProgress == "always") then
        local had = next(self.cache) ~= nil
        if had then self:Forget() end
        return had
    end
    local list, changed = ns.Quests.list or {}, false
    for _ = 1, math.min(#list, self.hurry > 0 and 5 or 1) do
        cursor = cursor % #list + 1
        self.hurry = math.max(0, self.hurry - 1)
        local quest = list[cursor]
        if not quest.found and self:Read(quest.id) then changed = true end
    end
    return changed
end
