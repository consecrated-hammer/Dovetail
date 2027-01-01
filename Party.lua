local _, ns = ...

-- How the rest of a party is getting on with each quest. The game says who has
-- a quest, and its party tooltip has their counts, so nobody else needs this.
-- Anyone who does have it sends their own, through Share.lua.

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

-- Names as written in different places: spacing and our own realm come and go.
local function squash(name)
    name = name:gsub("%s", ""):lower()
    local own = GetRealmName and GetRealmName()
    own = own and own ~= "" and not secret(own) and "-" .. own:gsub("%s", ""):lower()
    return own and name:sub(-#own) == own and name:sub(1, -#own - 1) or name
end

-- Whose name it is, by its whole or, where allowed, a first name only one has.
local function named(text, roster, first)
    local want, found = squash(text), nil
    for _, one in ipairs(roster) do if squash(one.full) == want then return one.full end end
    if not first then return nil end
    want = want:match("^[^%-]+")
    for _, one in ipairs(roster) do
        if squash(one.name) == want then
            if found then return nil end
            found = one.full
        end
    end
    return found
end

-- Who sent a message. Forever can leave surnames off, and we may share a first name.
function Party:Sender(sender)
    local mine = UnitName("player")
    local first = not ns.TASKS and not secret(mine) and mine and squash(mine) ~= squash(sender):match("^[^%-]*")
    return named(sender, self:Roster(), first)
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
            -- The second name is a realm on Retail and a surname on Forever.
            local name, second = UnitName(unit)
            if secret(name) or secret(second) then return self.roster or {} end
            local _, class = UnitClass(unit)
            if secret(class) then class = nil end
            if name then
                local full = second and second ~= "" and (name .. (ns.TASKS and "-" or " ") .. second) or name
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
    local function person(text) return named(text, roster, true) end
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
    local on, handed, any, ask, locked = {}, {}, false, false, ns.Share:Locked()
    for _, one in ipairs(roster) do
        local has = C_QuestLog.IsUnitOnQuest and C_QuestLog.IsUnitOnQuest(one.unit, questID)
        if secret(has) then
            local was = old.people[one.full]
            has = was and was.on or false
        end
        on[one.full] = has and true or false
        -- Ready at the last look and off it now means they've handed it in,
        -- unless they've only gone offline.
        local was, online = old.people[one.full], UnitIsConnected and UnitIsConnected(one.unit)
        local left = was and was.on and was.ready and (secret(online) or online ~= false)
        handed[one.full] = not on[one.full] and was and (was.handed or left) and true or nil
        any = any or on[one.full] or handed[one.full] or false
        ask = ask or on[one.full] and (locked or not ns.Share:For(one.full, questID))
    end
    local lines = ask and progress(questID, roster) or {}
    local new, key = { people = {}, list = {}, any = any }, {}
    for _, one in ipairs(roster) do
        local was, has = old.people[one.full], lines[one.full]
        local person = { name = one.name, class = one.class, on = on[one.full], handed = handed[one.full] }
        if person.on then
            -- Their own word is best, unless messages are being held back.
            local told = ns.Share:For(one.full, questID)
            if told and not (locked and has and #has > 0) then
                person.lines, person.ready, person.behind = told.lines, told.ready, told.behind
                person.shared, person.stale = true, locked or nil
            elseif has and #has > 0 then
                person.lines, person.ready, person.behind = has, true, false
                for _, line in ipairs(has) do
                    if not line.done and not has.ready then person.ready = false end
                    if line.done == false then person.behind = true end
                end
            elseif was and was.lines then
                -- Nothing readable just now, as in a fight: the last we knew, dimmed.
                person.lines, person.ready, person.behind, person.stale = was.lines, was.ready, was.behind, true
                person.shared = was.shared
            end
        end
        new.people[one.full], new.list[#new.list + 1] = person, person
        key[#key + 1] = ("%s:%s:%s:%s:%s"):format(one.full, tostring(person.on), tostring(person.handed), tostring(person.ready), tostring(person.stale))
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

-- A finished count in the same style as ours, such as 20/20 or 100%.
local function full(obj)
    local _, need, short = count(plain(obj.text))
    if not need then return "done" end
    return short:find("%", 1, true) and "100%" or need .. "/" .. need
end

-- Those who haven't finished an objective, furthest behind first, then those
-- who have, in party order.
function Party:Standing(known, obj)
    local out, done, want = {}, {}, stem(obj.text)
    for _, person in ipairs(known.list) do
        local match
        for _, line in ipairs(person.on and person.lines or {}) do
            if not person.shared and line.stem == want and not match then match = line end
        end
        -- Wording can differ, but the same place and total is the same objective.
        local same = not match and obj.index and person.on and person.lines and person.lines[obj.index]
        if same and same.need and (same.need == obj.need or person.shared) then match = same end
        if match and match.have and not match.done then
            out[#out + 1] = { name = person.name, class = person.class, stale = person.stale, short = match.short,
                part = match.need > 0 and match.have / match.need or 0, order = #out }
        elseif person.handed or person.on and (person.ready or match and match.done) then
            -- The game drops the counts once someone's ready to hand in.
            done[#done + 1] = { name = person.name, class = person.class, stale = person.stale,
                short = match and match.done and match.short or full(obj) }
        end
    end
    table.sort(out, function(a, b)
        if a.part ~= b.part then return a.part < b.part end
        return a.order < b.order
    end)
    return out, done
end

local function painted(person)
    local colour = not person.stale and person.class and RAID_CLASS_COLORS and RAID_CLASS_COLORS[person.class]
    return colour and colour.colorStr and ("|c%s%s|r"):format(colour.colorStr, person.name) or person.name
end

-- The one line for an objective, and a shorter one if that doesn't fit.
function Party:Line(known, obj)
    local behind, done = self:Standing(known, obj)
    if not ns.db.partyDone then done = {} end
    if #behind + #done == 0 then return nil end
    local stale = false
    for _, list in ipairs({ behind, done }) do
        for _, person in ipairs(list) do stale = stale or person.stale or false end
    end
    local function say(person) return painted(person) .. " " .. person.short end
    local finished = #done .. " done"
    if #behind == 0 then
        if #done == 1 then return say(done[1]), nil, stale end
        if #done == 2 then return say(done[1]) .. " · " .. say(done[2]), finished, stale end
        return finished, nil, stale
    end
    local one = say(behind[1])
    if #behind == 1 then
        if #done == 0 then return one, nil, stale end
        return one .. " · " .. (#done == 1 and say(done[1]) or finished), #done == 1 and one .. " · " .. finished or one, stale
    end
    local many = ("%d behind · lowest %s"):format(#behind, one)
    if #behind == 2 then return one .. " · " .. say(behind[2]), many, stale end
    return many, nil, stale
end

-- What Dovetail users have said, for the tooltip: a name, then their counts.
-- With a person, only theirs.
function Party:Told(quest, only)
    local known, out = self:For(quest), {}
    local mine = known and C_QuestLog.GetQuestObjectives(quest.id) or {}
    for _, person in ipairs(known and known.list or {}) do
        if person.on and person.shared and (not only or person == only) then
            out[#out + 1] = { text = painted(person), r = 1, g = 1, b = 1 }
            for index, line in ipairs(person.lines) do
                local text = mine[index] and mine[index].text
                if text and not secret(text) then
                    local shade = line.done and 0.5 or 0.9
                    text = plain(text):gsub("%s*%(?%d+%%%)?", ""):gsub("^%d+%s*/%s*%d+%s*", ""):gsub("%s*:?%s*%d+%s*/%s*%d+", "")
                    out[#out + 1] = { text = "- " .. text .. (line.short and ": " .. line.short or ""), r = shade, g = shade, b = shade }
                end
            end
        end
    end
    return out
end

-- The game's tooltip lines, with anyone who shares speaking for themselves.
-- With a line missing, the rest could sit under the wrong name, so none count.
function Party:Tooltip(quest, lines, gaps)
    if gaps or #lines == 0 then return self:Told(quest) end
    local known, fresh, any = self:For(quest), {}, false
    for index, person in ipairs(known and known.list or {}) do
        -- The list is in roster order.
        local one = self.roster and self.roster[index]
        if one and person.on and person.shared and not person.stale then fresh[one.full], any = person, true end
    end
    if not any then return lines end
    local out, skip = {}, false
    local function tell(full)
        for _, line in ipairs(self:Told(quest, fresh[full])) do out[#out + 1] = line end
        fresh[full] = nil
    end
    for _, line in ipairs(lines) do
        local objective = line.kind and line.kind == LINE.QuestObjective
        local full = not objective and named(plain(line.text), self.roster, true)
        if full or line.kind and line.kind == LINE.QuestPlayer then
            skip = full and fresh[full] and true or false
            if skip then tell(full) end
        end
        if not skip then out[#out + 1] = line end
    end
    for _, one in ipairs(self.roster) do if fresh[one.full] then tell(one.full) end end
    return out
end

-- What someone has left, as "[7/8] [1/4]", and only what's furthest behind.
local function left(person)
    local all, least, part = "", "", nil
    for _, line in ipairs(person.lines or {}) do
        if line.short and not line.done then
            local text, done = " [" .. line.short .. "]", line.need > 0 and line.have / line.need or 0
            all = all .. text
            if not part or done < part then least, part = text, done end
        end
    end
    return all, least
end

-- For a quest that's ready to hand in while someone else is known to be short.
-- Names one or two with their counts, and a shorter one if that doesn't fit.
function Party:Waiting(known)
    local out, stale = {}, false
    for _, person in ipairs(known.list) do
        if person.on and person.behind and not person.ready then
            out[#out + 1] = person
            stale = stale or person.stale or false
        end
    end
    if #out == 0 then return nil end
    local many = "Waiting on " .. #out
    if #out > 2 then return many, nil, stale end
    local all, least = left(out[1])
    local one = "Waiting on " .. painted(out[1])
    if #out == 1 then return one .. all, one .. least, stale end
    return one .. all .. ", " .. painted(out[2]) .. left(out[2]), many, stale
end

-- For a quest that's ready to hand in with nobody known to be short: who else is done.
function Party:Finished(known)
    local out, stale = {}, false
    for _, person in ipairs(known.list) do
        if person.handed or person.on and person.ready then
            out[#out + 1] = person
            stale = stale or person.stale or false
        end
    end
    if #out == 0 then return nil end
    local many = #out .. " done"
    if #out > 2 then return many, nil, stale end
    local function say(person) return painted(person) .. (person.handed and " handed in" or " ready") end
    if #out == 1 then return say(out[1]), nil, stale end
    return say(out[1]) .. " · " .. say(out[2]), many, stale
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
    -- Once the player's off a quest, who handed it in is old news if it comes round again.
    if cursor >= #list and C_QuestLog.IsOnQuest then
        for id, known in pairs(self.cache) do
            if not C_QuestLog.IsOnQuest(id) then
                for _, person in ipairs(known.list or {}) do person.handed = nil end
            end
        end
    end
    for _ = 1, math.min(#list, self.hurry > 0 and 5 or 1) do
        cursor = cursor % #list + 1
        self.hurry = math.max(0, self.hurry - 1)
        local quest = list[cursor]
        if not quest.found and self:Read(quest.id) then changed = true end
    end
    return changed
end
