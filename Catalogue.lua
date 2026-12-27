local _, ns = ...

-- Quests that aren't in the log, for search: Dovetail's own list on Forever
-- (QuestData_Camelot.lua), and Zygor's guides wherever they're installed.
-- Nothing is read until the first search, and nothing is saved.

local Catalogue = {}
ns.Catalogue = Catalogue

local BATCH = 1e6 -- bytes of guide text a frame
local TASK = 2000 -- what a quest's line costs, in the same coin
local LEAST = 3 -- letters before looking; fewer match thousands
local MOST = 25 -- quests listed at once

-- By quest ID. Plain columns, as there can be over 20,000.
local titles, zones, xs, ys, keys = {}, {}, {}, {}, {}
local firsts, needs = {}, {} -- the list's own chains
-- By quest ID, from Zygor: true once it has said where, false if only that it's
-- one for this character. Its word beats the list's either way.
local guided, barred = {}, {}
local revision, scanned = 0, 0
local cache = {}

local function put(id, title, zone, x, y)
    titles[id] = titles[id] or title
    if zone then zones[id], xs[id], ys[id] = zone, x, y end
    keys[id] = (titles[id] .. " " .. (zones[id] or "")):lower()
end

-- ── Dovetail's list ───────────────────────────────────────────────────────

local me -- { faction, class ID, race ID }
local maps = {} -- names by map ID, as the client has them
local function mapName(id)
    if maps[id] == nil then
        local info = C_Map.GetMapInfo(id)
        maps[id] = info and info.name or false
    end
    return maps[id] or nil
end

local function has(list, id)
    return list == "" or not id or (" " .. list .. " "):find(" " .. id .. " ", 1, true) ~= nil
end

Catalogue.own = ns.QuestData ~= nil -- whether this client has one
local listAt = Catalogue.own and 1 -- nil once it's all read
-- Reads on through the list. Returns the room left.
local function readList(room)
    local data = ns.QuestData
    while listAt and room > 0 do
        local id, map, x, y, faction, classes, races, first, need, title, after = data:match(
            "^(%d+)|(%d*)|([%d.]*)|([%d.]*)|(%a*)|([%d ]*)|([%d ]*)|([%d ]*)|(%d*)|([^\n]+)\n()", listAt)
        listAt, room = after, room - TASK
        if id and (faction == "" or faction == me.faction) and has(classes, me.class) and has(races, me.race) then
            id = tonumber(id)
            put(id, title, map ~= "" and mapName(tonumber(map)) or nil, tonumber(x), tonumber(y))
            if first ~= "" then firsts[id], needs[id] = first, tonumber(need) end
        end
    end
    if not listAt then ns.QuestData = nil end
    return room
end

-- ── Zygor's guides ────────────────────────────────────────────────────────

local RACES = { "HUMAN", "ORC", "DWARF", "NIGHTELF", "UNDEAD", "SCOURGE", "TAUREN", "GNOME", "TROLL", "GOBLIN", "BLOODELF",
    "DRAENEI", "WORGEN", "PANDAREN", "NIGHTBORNE", "HIGHMOUNTAINTAUREN", "HMTAUREN", "VOIDELF", "LIGHTFORGEDDRAENEI",
    "LFDRAENEI", "ZANDALARITROLL", "ZTROLL", "KULTIRAN", "DARKIRONDWARF", "VULPERA", "MAGHARORC", "MECHAGNOME", "DRACTHYR",
    "EARTHEN", "HARANIR" }
local CLASSES = { "WARRIOR", "PALADIN", "HUNTER", "ROGUE", "PRIEST", "DEATHKNIGHT", "SHAMAN", "MAGE", "WARLOCK", "MONK",
    "DRUID", "DEMONHUNTER", "EVOKER" }
local SHORT = { UNDEAD = "SCOURGE", HMTAUREN = "HIGHMOUNTAINTAUREN", LFDRAENEI = "LIGHTFORGEDDRAENEI", ZTROLL = "ZANDALARITROLL" }

-- Every condition that's only about who the player is, and whether it's them.
local who
local function whoAmI()
    local _, race, raceID = UnitRace("player")
    local _, class, classID = UnitClass("player")
    race, class = (race or ""):upper(), (class or ""):upper()
    local faction = (UnitFactionGroup("player") or ""):upper()
    me = { faction = faction:sub(1, 1), class = classID, race = raceID }
    who = { ALLIANCE = faction == "ALLIANCE", HORDE = faction == "HORDE" }
    for _, name in ipairs(CLASSES) do who[name] = name == class end
    for _, name in ipairs(RACES) do
        local mine = (SHORT[name] or name) == race
        who[name] = mine
        for _, job in ipairs(CLASSES) do who[name .. job] = mine and job == class end
    end
end

-- "Troll Warlock or not Horde". Anything else a guide asks may change later,
-- so it doesn't rule the quest out.
local function forMe(condition)
    if not condition then return true end
    for part in (condition:gsub(",", " or ") .. " or "):gmatch("(.-) or ") do
        local negated, name = part:match("^%s*(not )%s*(.-)%s*$")
        name = (name or part):gsub("%s+", ""):upper()
        local mine = who[name]
        if mine == nil or mine ~= (negated ~= nil) then return true end
    end
    return false
end

-- Guide text has a line per task: accept Hidden Enemies##5726 |goto Orgrimmar/0 31.75,37.82
-- Reads on from a place in it. Returns the room left, and where to go on from
-- if that ran out first.
local function read(text, at, room)
    while true do
        local first, last = text:find("accept ", at, true)
        if not first then return room - (#text - at) end
        room = room - (last - at)
        at = last + 1
        local before = first == 1 and "\n" or text:sub(first - 1, first - 1)
        if before == "\n" or before == "\t" then
            local title, id, after = text:match("^([^\n|#]+)##(%d+)()", at)
            id = tonumber(id)
            if id and not guided[id] then
                room = room - TASK
                local line = text:sub(after, (text:find("\n", after, true) or #text + 1) - 1)
                local step = text:sub(after, (text:find("\nstep", after, true) or #text + 1) - 1)
                if forMe(line:match("|only if ([^|]+)")) and forMe(step:match("\n%s*|only if ([^|\n]+)")) then
                    local zone, x, y = line:match("|goto ([^|]-)[ ,]+([%d.]+),([%d.]+)")
                    -- "Nagrand D" is Zygor's way of telling two zones apart.
                    zone = zone and zone:gsub("##%d+", ""):gsub("/%d+$", ""):gsub("%s%u$", "")
                    if zone == "" then zone = nil end
                    put(id, title:match("^%s*(.-)%s*$"), zone, tonumber(x), tonumber(y))
                    guided[id] = zone ~= nil
                else
                    barred[id] = true
                end
            end
        end
        if room <= 0 then return room, at end
    end
end

local function guides()
    local zgv = ns.Zygor()
    local list = zgv and zgv.registeredguides
    return type(list) == "table" and list or {}
end

local place = 1 -- in the guide after the last one finished
local function scan()
    local list, room = guides(), readList(BATCH)
    while scanned < #list and room > 0 do
        local guide, on = list[scanned + 1], nil
        local text = type(guide) == "table" and guide.rawdata
        if type(text) == "string" then room, on = read(text, place, room) end
        place = on or 1
        if not on then scanned = scanned + 1 end
    end
    revision = revision + 1
    if listAt or scanned < #list then return C_Timer.After(0, scan) end
    Catalogue.busy = false
    if ns.Quests.words then ns.Dock:Queue() end
end

-- The list's chain, in Zygor's form.
local function listed(id)
    if not firsts[id] then return nil end
    local chain, need = {}, needs[id]
    for first in firsts[id]:gmatch("%d+") do chain[#chain + 1] = tonumber(first) end
    -- "Two of these five" has no short way to say it.
    if need and need > 1 and need < #chain then return nil end
    table.insert(chain, 1, need == 1 and "OR" or "AND")
    return chain
end

-- What has to be done first, if it's known: an ID, or { "AND" | "OR", ... }.
local function before(id)
    local zgv = ns.Zygor()
    local chain = zgv and type(zgv.Chains) == "table" and zgv.Chains[id] or listed(id)
    if not chain then return nil end
    if type(chain) ~= "table" then chain = { "AND", chain } end
    local left = {}
    for index = 2, #chain do
        local need = tonumber(chain[index])
        if need and C_QuestLog.IsQuestFlaggedCompleted(need) then
            if chain[1] == "OR" then return nil end
        elseif need and titles[need] then
            left[#left + 1] = titles[need]
        end
    end
    return #left > 0 and table.concat(left, chain[1] == "OR" and " or " or ", ") or nil
end

-- ── Searching ─────────────────────────────────────────────────────────────

-- Called as a search opens: reads whatever hasn't been read yet.
function Catalogue:Open()
    if not ns.db.searchAll then return end
    if not who then whoAmI() end
    if not self.busy and (listAt or scanned < #guides()) then
        self.busy = true
        C_Timer.After(0, scan)
    end
end

function Catalogue:Size()
    local count = 0
    for _ in pairs(titles) do count = count + 1 end
    return count
end

-- Every quest the words match: by title first, then this zone's, then by name.
local function search(words, here)
    local key = table.concat(words, " ")
    if cache.key == key and cache.revision == revision and cache.here == here then return cache.found end
    local found, rank = {}, {}
    for id, text in pairs(keys) do
        local all, name = not (barred[id] and guided[id] == nil), nil
        for _, word in ipairs(words) do
            if not text:find(word, 1, true) then all = false; break end
        end
        if all then
            name = titles[id]:lower()
            local score = zones[id] == here and 0 or 1
            for _, word in ipairs(words) do
                if not name:find(word, 1, true) then score = score + 2; break end
            end
            found[#found + 1], rank[id] = id, score
        end
    end
    table.sort(found, function(a, b)
        if rank[a] ~= rank[b] then return rank[a] < rank[b] end
        if titles[a] ~= titles[b] then return titles[a] < titles[b] end
        return a < b
    end)
    cache = { key = key, revision = revision, here = here, found = found }
    return found
end

-- The quests to list, leaving out finished ones and those in skip.
function Catalogue:Find(words, skip, here)
    local out, count = {}, 0
    if not ns.db.searchAll or not words or #table.concat(words) < LEAST then return out end
    for _, id in ipairs(search(words, here)) do
        if not skip[id] and not C_QuestLog.IsQuestFlaggedCompleted(id) then
            count = count + 1
            if count <= MOST then
                local rows, first = {}, before(id)
                if zones[id] then
                    rows[1] = { text = ("%s %.1f, %.1f"):format(zones[id], xs[id] or 0, ys[id] or 0), state = "open" }
                end
                if first then rows[#rows + 1] = { text = "After " .. first, state = "alert" } end
                -- hit keeps those lines open.
                out[count] = { id = id, title = titles[id], level = 0, zone = zones[id] or "", objectives = rows, found = true, hit = true }
            end
        end
    end
    local name = count > MOST and ("Not started (%d of %d)"):format(MOST, count) or "Not started"
    for _, quest in ipairs(out) do quest.group = name end
    return out
end
