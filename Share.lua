local _, ns = ...

-- Party members with Dovetail tell each other how their quests are going, which
-- is quicker and surer than the game's tooltip. Others get that instead.
--
-- Messages start with the format's number and a letter:
--   1H  hello, please send me everything
--   1Q  quests, split by ";": 123p3/8,45%,+  (p going, r ready, x gone)
--   1B  bye, I've stopped sharing
-- "+" and "-" are done and not done, for objectives without a count.

local Share = { people = {}, sent = {}, met = {}, nextAt = 0 }
ns.Share = Share

local PREFIX, FORMAT, LONGEST = "Dovetail", "1", 255
local PACE, RETRY, REPEAT = 1, 3, 5 -- seconds between messages, failed ones and full sends

local function secret(value) return issecretvalue and issecretvalue(value) or false end

-- WoW holds addon messages back at times, such as some fights in dungeons.
function Share:Locked()
    local ask = C_ChatInfo and C_ChatInfo.InChatMessagingLockdown
    return ask and ask() == true or false
end

-- ── Sending ───────────────────────────────────────────────────────────────

local function send(text)
    if Share:Locked() then Share.last = "held back"; return false end
    local instance = IsInGroup(_G.LE_PARTY_CATEGORY_INSTANCE or 2)
    local ok, result = pcall(C_ChatInfo.SendAddonMessage, PREFIX, text, instance and "INSTANCE_CHAT" or "PARTY")
    local sent = ok and (result == nil or result == true or result == 0)
    Share.last = sent and "sent" or ok and "refused, " .. tostring(result) or "failed"
    return sent
end

local function objective(questID, obj)
    local have, need = tonumber(obj.numFulfilled) or 0, tonumber(obj.numRequired) or 0
    if obj.type == "progressbar" and GetQuestProgressBarPercent then
        return obj.finished and "100%" or ("%d%%"):format(math.min(99, GetQuestProgressBarPercent(questID) or 0))
    end
    if need <= 0 or obj.finished and have < need then return obj.finished and "+" or "-" end
    return ("%d/%d"):format(have, need)
end

-- The whole log, whatever this player's filters hide.
local function log()
    local out, order = {}, {}
    for index = 1, (C_QuestLog.GetNumQuestLogEntries() or 0) do
        local info = C_QuestLog.GetInfo(index)
        local id = info and not info.isHeader and info.questID
        if id and id ~= 0 and not out[id] and (info.isTask or not info.isHidden) then
            local parts = {}
            for i, obj in ipairs(C_QuestLog.GetQuestObjectives(id) or {}) do parts[i] = objective(id, obj) end
            out[id] = (C_QuestLog.IsComplete(id) and "r" or "p") .. table.concat(parts, ",")
            order[#order + 1] = id
        end
    end
    return out, order
end

-- As much news as fits in one message, and whether that was all of it.
local function news()
    local now, order = log()
    for id in pairs(Share.sent) do if not now[id] then now[id] = "x"; table.insert(order, 1, id) end end
    local parts, told, size = {}, {}, 2
    for _, id in ipairs(order) do
        if now[id] ~= Share.sent[id] then
            local part = id .. now[id]
            if size + #part + 1 <= LONGEST then
                parts[#parts + 1], told[id], size = part, now[id], size + #part + 1
            elseif #parts > 0 then
                return parts, told, false
            end
        end
    end
    return parts, told, true
end

-- Someone else in the party has it, so there's a point in sending.
function Share:Others()
    local count = 0
    for _, one in ipairs(ns.Party.roster or {}) do if self.people[one.full] then count = count + 1 end end
    return count
end

local function meet()
    local met = {}
    for _, one in ipairs(ns.Party:Roster()) do
        met[one.full] = true
        if not Share.met[one.full] then Share.hello = true end
        -- They may come back without it, or on another character.
        local online = UnitIsConnected and UnitIsConnected(one.unit)
        if not secret(online) and online == false then Share.people[one.full], met[one.full] = nil, nil end
    end
    for full in pairs(Share.people) do if not met[full] then Share.people[full] = nil end end
    Share.met = met
end

function Share:Stop()
    self.live, self.people, self.sent, self.met = false, {}, {}, {}
    self.hello, self.all, self.dirty, self.fullAt = nil, nil, nil, nil
end

-- Called all the time, whether or not the list is showing. What failed to go
-- out still counts as news, so it goes with the next try.
function Share:Step()
    if not self.ready then return end
    local now = GetTime()
    if not (ns.db.partyShare and ns.Party:On()) then
        if self.live then
            if ns.Party:On() and self:Others() > 0 then send(FORMAT .. "B") end
            self:Stop()
            ns.Party:Changed()
        end
        return
    end
    if not self.live then self.live, self.check, self.hello, self.dirty = true, true, true, true end
    if self.check then self.check = nil; meet() end
    if now < self.nextAt then return end
    if self.hello then
        local sent = send(FORMAT .. "H")
        self.nextAt = now + (sent and PACE or RETRY)
        if sent then self.hello = nil end
        return
    end
    if self:Others() == 0 then return end
    if self.all and now - (self.fullAt or -REPEAT) >= REPEAT then
        self.all, self.fullAt, self.sent, self.dirty = nil, now, {}, true
    end
    if not self.dirty then return end
    local parts, told, whole = news()
    if #parts == 0 then self.dirty = nil; return end
    local sent = send(FORMAT .. "Q" .. table.concat(parts, ";"))
    self.nextAt = now + (sent and PACE or RETRY)
    if not sent then return end
    for id, state in pairs(told) do self.sent[id] = state ~= "x" and state or nil end
    if whole then self.dirty = nil end
end

-- ── Receiving ─────────────────────────────────────────────────────────────

local function read(text)
    if text == "+" then return { stem = "", done = true } end
    if text == "-" then return { stem = "", done = false } end
    local percent = tonumber(text:match("^(%d%d?%d?)%%$"))
    if percent and percent <= 100 then return { stem = "", have = percent, need = 100, short = text, done = percent == 100 } end
    local have, need = text:match("^(%d+)/(%d+)$")
    if not have or #have > 9 or #need > 9 then return nil end
    have, need = tonumber(have), tonumber(need)
    if need == 0 then return nil end
    return { stem = "", have = have, need = need, short = text, done = have >= need }
end

-- One quest's entry, or nil if any of it makes no sense.
local function entry(text)
    local id, state, rest = text:match("^(%d+)([prx])([%d/%%,+-]*)$")
    if not id or #id > 8 then return nil end
    if state == "x" then return tonumber(id) end
    local lines, behind = {}, false
    if rest ~= "" then
        for part in (rest .. ","):gmatch("([^,]*),") do
            local line = read(part)
            if not line then return nil end
            lines[#lines + 1] = line
            behind = behind or not line.done
        end
    end
    return tonumber(id), { lines = lines, ready = state == "r", behind = state == "p" and behind }
end

function Share:Receive(prefix, text, channel, sender)
    if secret(prefix) or prefix ~= PREFIX or not self.live then return end
    if secret(text) or secret(channel) or secret(sender) then return end
    if channel ~= "PARTY" and channel ~= "INSTANCE_CHAT" then return end
    if type(text) ~= "string" or type(sender) ~= "string" or #text > LONGEST then return end
    local kind, rest = text:match("^" .. FORMAT .. "([HQB])(.*)$")
    local who = kind and ns.Party:Sender(sender)
    if not who then return end
    if kind == "B" then
        self.people[who] = nil
        return ns.Party:Changed()
    end
    -- The first word from someone new means they have nothing of ours yet.
    if kind == "H" or not self.people[who] then self.all = true end
    local quests = self.people[who] or {}
    self.people[who] = quests
    if kind == "H" then return end
    for part in rest:gmatch("[^;]+") do
        local id, state = entry(part)
        if id then quests[id] = state end
    end
    ns.Party:Changed()
end

-- What someone said about a quest, or nil.
function Share:For(full, questID)
    local quests = self.live and self.people[full]
    return quests and quests[questID] or nil
end

local EVENTS = { "CHAT_MSG_ADDON", "GROUP_ROSTER_UPDATE", "PLAYER_ENTERING_WORLD", "PLAYER_REGEN_ENABLED", "UNIT_CONNECTION",
    "QUEST_LOG_UPDATE", "QUEST_ACCEPTED", "QUEST_REMOVED", "QUEST_TURNED_IN", "QUEST_DATA_LOAD_RESULT" }

function Share:Start()
    if self.ready or not (C_ChatInfo and C_ChatInfo.SendAddonMessage and C_ChatInfo.RegisterAddonMessagePrefix) then return end
    if not pcall(C_ChatInfo.RegisterAddonMessagePrefix, PREFIX) then return end
    local frame = CreateFrame("Frame")
    self.frame, self.ready = frame, true
    for _, event in ipairs(EVENTS) do pcall(frame.RegisterEvent, frame, event) end
    frame:SetScript("OnEvent", function(_, event, ...)
        if event == "CHAT_MSG_ADDON" then return self:Receive(...) end
        if event == "GROUP_ROSTER_UPDATE" or event == "UNIT_CONNECTION" then self.check = true; return end
        if event == "PLAYER_REGEN_ENABLED" then self.nextAt = math.min(self.nextAt, GetTime() + PACE) end
        -- Messages can go astray behind a loading screen.
        if event == "PLAYER_ENTERING_WORLD" and self.live then self.check, self.hello, self.all = true, true, true end
        self.dirty = true
    end)
end
