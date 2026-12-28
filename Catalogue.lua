local _, ns = ...

-- Quests that aren't in the log, for search: Dovetail's own list on Forever
-- (QuestData_Camelot.lua), and Zygor's guides wherever they're installed.
-- Nothing is read until a search or an item tooltip needs it, and nothing is saved.

local Catalogue = {}
ns.Catalogue = Catalogue

local BATCH = 1e6 -- bytes of guide text a frame
local TASK = 2000 -- what a quest's line costs, in the same coin
local LEAST = 3 -- letters before looking; fewer match thousands
local MOST, WIDE = 25, 100 -- quests listed at once, and within a zone or dungeons

-- By quest ID. Plain columns, as there can be over 20,000.
local titles, zones, xs, ys, keys = {}, {}, {}, {}, {}
local firsts, needs = {}, {} -- the list's own chains
local levels, dungeons = {}, {} -- the lowest level that can start it, and where it goes, from the list
-- By quest ID, from Zygor: true once it has said where, false if only that it's
-- one for this character. Its word beats the list's either way.
local guided, barred = {}, {}
local starts, uses = {}, {} -- by quest ID, the Zygor guides that pick it up, and that get an item for it
local others = {} -- quests in the list for another class, race or faction
local ours = {} -- and those it names this class for
local wanted = {} -- by item ID, from Zygor: how many each quest needs, by quest ID
local revision, scanned = 0, 0
local cache = {}

local function add(list, id, guide)
    local all = list[id] or {}
    list[id] = all
    if all[#all] ~= guide then all[#all + 1] = guide end
end

local function put(id, title, zone, x, y)
    titles[id] = titles[id] or title
    if zone then zones[id], xs[id], ys[id] = zone, x, y end
    keys[id] = (titles[id] .. " " .. (zones[id] or "") .. " " .. (dungeons[id] or "")):lower()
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
local items = "\n" .. (ns.QuestItems or "")
local listAt = Catalogue.own and 1 -- nil once it's all read
-- Reads on through the list. Returns the room left.
local function readList(room)
    local data = ns.QuestData
    while listAt and room > 0 do
        local id, map, x, y, faction, classes, races, first, need, level, dungeon, title, after = data:match(
            "^(%d+)|(%d*)|([%d.]*)|([%d.]*)|(%a*)|([%d ]*)|([%d ]*)|([%d ]*)|(%d*)|(%d*)|([^|\n]*)|([^\n]+)\n()", listAt)
        listAt, room = after, room - TASK
        if id and (faction == "" or faction == me.faction) and has(classes, me.class) and has(races, me.race) then
            id = tonumber(id)
            ours[id] = classes ~= "" or nil
            levels[id], dungeons[id] = tonumber(level), dungeon ~= "" and dungeon or nil
            put(id, title, map ~= "" and mapName(tonumber(map)) or nil, tonumber(x), tonumber(y))
            if first ~= "" then firsts[id], needs[id] = first, tonumber(need) end
        elseif id then
            others[tonumber(id)] = true
        end
    end
    if not listAt then ns.QuestData = nil end
    return room
end

-- Whether Zygor says a quest isn't for this character. It only sends some races
-- to a class quest, such as Night Elf druids, so the list decides those.
local function ruledOut(id) return barred[id] and guided[id] == nil and not ours[id] or false end

-- ── Zygor's guides ────────────────────────────────────────────────────────

local RACES = { "HUMAN", "ORC", "DWARF", "NIGHTELF", "UNDEAD", "SCOURGE", "TAUREN", "GNOME", "TROLL", "GOBLIN", "BLOODELF",
    "DRAENEI", "WORGEN", "PANDAREN", "NIGHTBORNE", "HIGHMOUNTAINTAUREN", "HMTAUREN", "VOIDELF", "LIGHTFORGEDDRAENEI",
    "LFDRAENEI", "ZANDALARITROLL", "ZTROLL", "KULTIRAN", "DARKIRONDWARF", "VULPERA", "MAGHARORC", "MECHAGNOME", "DRACTHYR",
    "EARTHEN", "HARANIR", "SKYBORNE" }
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
local function read(text, at, room, guide)
    while true do
        local first, last = text:find("accept ", at, true)
        if not first then return room - (#text - at) end
        room = room - (last - at)
        at = last + 1
        local before = first == 1 and "\n" or text:sub(first - 1, first - 1)
        if before == "\n" or before == "\t" then
            local title, id, after = text:match("^([^\n|#]+)##(%d+)()", at)
            id = tonumber(id)
            if id then
                room = room - TASK
                local line = text:sub(after, (text:find("\n", after, true) or #text + 1) - 1)
                local step = text:sub(after, (text:find("\nstep", after, true) or #text + 1) - 1)
                if forMe(line:match("|only if ([^|]+)")) and forMe(step:match("\n%s*|only if ([^|\n]+)")) then
                    local zone, x, y = line:match("|goto ([^|]-)[ ,]+([%d.]+),([%d.]+)")
                    -- "Nagrand D" is Zygor's way of telling two zones apart.
                    zone = zone and zone:gsub("##%d+", ""):gsub("/%d+$", ""):gsub("%s%u$", "")
                    if zone == "" then zone = nil end
                    add(starts, id, guide)
                    if not guided[id] then
                        put(id, title:match("^%s*(.-)%s*$"), zone, tonumber(x), tonumber(y))
                        guided[id] = zone ~= nil
                    end
                else
                    barred[id] = true
                end
            end
        end
        if room <= 0 then return room, at end
    end
end

-- The quest a step picks up or hands in after this place in it. Hand-ins you
-- can repeat, like the Darkmoon Faire's, only name their quest there.
local function stepQuest(text, at)
    local rest = text:sub(at, (text:find("\nstep", at, true) or #text + 1) - 1)
    for verb, id in rest:gmatch("\n\t*(%l+) [^\n|#]+##(%d+)") do
        if verb == "accept" or verb == "turnin" then return tonumber(id) end
    end
end

-- Items a guide has you get for a quest: collect 3 Okra##732 |q 38/4
local GETS = { "collect ", "buy ", "bank " }
local function gather(text, guide)
    local count = 0
    for _, verb in ipairs(GETS) do
        local first, last = text:find(verb, 1, true)
        while first do
            local before = first == 1 and "\n" or text:sub(first - 1, first - 1)
            local stop = text:find("\n", last, true) or #text + 1
            if before == "\n" or before == "\t" then
                local line = text:sub(last + 1, stop - 1)
                local many, item = line:match("^(%d*)[^|#]*##(%d+)")
                local quest = item and (tonumber(line:match("|q (%d+)")) or stepQuest(text, stop))
                -- "buy Skinning Knife |q 382" is only a reminder, while you're there.
                local tool = verb == "buy " and many == "" and not line:find("|q %d+/")
                if quest and not tool and forMe(line:match("|only if ([^|]+)")) then
                    item, many, count = tonumber(item), tonumber(many), count + 1
                    local quests = wanted[item] or {}
                    wanted[item] = quests
                    add(uses, quest, guide)
                    quests[quest] = many and math.max(many, quests[quest] or 0) or quests[quest] or false
                end
            end
            first, last = text:find(verb, stop, true)
        end
    end
    return count * TASK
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
        if type(text) == "string" then
            if Catalogue.own and place == 1 then room = room - gather(text, guide) end
            room, on = read(text, place, room, guide)
        end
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
    table.insert(chain, 1, need == 1 and "OR" or need or "AND")
    return chain
end

-- Whether something has to be done first, and what, if it can be put shortly.
-- A chain is an ID, or { "AND" | "OR" | how many, ... }.
local function before(id)
    local zgv = ns.Zygor()
    local chain = zgv and type(zgv.Chains) == "table" and zgv.Chains[id] or listed(id)
    if not chain then return false end
    if type(chain) ~= "table" then chain = { "AND", chain } end
    local left, done, all = {}, 0, #chain - 1
    local target = chain[1] == "OR" and 1 or math.min(tonumber(chain[1]) or all, all)
    for index = 2, #chain do
        local need = tonumber(chain[index])
        if need and C_QuestLog.IsQuestFlaggedCompleted(need) then
            done = done + 1
        elseif need and titles[need] then
            left[#left + 1] = titles[need]
        end
    end
    -- One this character can't do is unknown here, so it can't hold anything up.
    if done >= target or #left == 0 then return false end
    -- "Two of these five" has no short way to say it.
    if target > 1 and target < all then return true end
    return true, table.concat(left, target == 1 and " or " or ", ")
end

-- ── Searching ─────────────────────────────────────────────────────────────

-- Reads whatever hasn't been read yet.
function Catalogue:Read()
    if not who then whoAmI() end
    if not self.busy and (listAt or scanned < #guides()) then
        self.busy = true
        C_Timer.After(0, scan)
    end
end

-- Called as a search opens.
function Catalogue:Open()
    if ns.db.searchAll then self:Read() end
end

-- The quests an item is for, by ID: how many it needs, or false if nothing says.
function Catalogue:Wanted(item)
    local out = {}
    local listed = items:match("\n" .. item .. "|([%d ]+)")
    for id in (listed or ""):gmatch("%d+") do out[tonumber(id)] = false end
    for id, many in pairs(wanted[item] or {}) do out[id] = many end
    return out
end

-- A quest's title and lowest level, if it's one this character can do.
function Catalogue:Mine(id)
    if ruledOut(id) then return nil end
    return titles[id], levels[id]
end

-- Whether it's one this character can't do.
function Catalogue:Barred(id)
    return ruledOut(id) or guided[id] == nil and others[id] or false
end

-- The Zygor guides a quest is in: the ones that pick it up, if any do.
function Catalogue:Guides(id) return starts[id] or uses[id] or {} end

-- Whether everything there is to read has been.
function Catalogue:Ready() return not self.busy and not listAt and scanned >= #guides() end

local flags = { again = ns.QuestRepeats, event = ns.QuestEvents }
-- Whether a finished quest can come round again: "again", "event" or nil.
function Catalogue:Repeats(id)
    for _, kind in ipairs({ "again", "event" }) do
        if flags[kind] and has(flags[kind], id) then return kind end
    end
    return C_QuestLog.IsRepeatableQuest and C_QuestLog.IsRepeatableQuest(id) and "again" or nil
end

-- What Zygor goes on to after a guide. It copies this out of the header a while after loading.
local function following(guide)
    return guide.next or type(guide.headerdata) == "table" and guide.headerdata.next or false
end

-- The guides Zygor goes on to after this one, by guide: 1 for the next.
local route = { links = {} }
function Catalogue:Route()
    local zgv = ns.Zygor()
    local from, list = zgv and zgv.CurrentGuide, guides()
    local same = route.from == from and route.count == #list
    -- Zygor can fill in a link after the route was first read.
    for guide, after in pairs(same and route.links or {}) do
        if following(guide) ~= after then same = false; break end
    end
    if not same then
        route = { from = from, count = #list, at = {}, links = {} }
        local guide, count = from, 0
        while type(guide) == "table" and zgv.GetGuideByTitle do
            local after = following(guide)
            route.links[guide] = after
            guide = type(after) == "string" and zgv:GetGuideByTitle(after)
            if not guide or guide == from or route.at[guide] then break end
            count = count + 1
            route.at[guide] = count
        end
    end
    return route.at
end

-- Whether there's anywhere to find quests that aren't in the log.
function Catalogue:Any()
    return ns.db.searchAll and (self.own or ns.Zygor() ~= nil)
end

-- The dungeon or raid a quest is for, or just which of those it is.
function Catalogue:Dungeon(id)
    return dungeons[id]
end

function Catalogue:Size()
    local count = 0
    for _ in pairs(titles) do count = count + 1 end
    return count
end

-- Every quest the words match: by title first, then this zone's, then by name.
local function search(words, here, filters)
    local key = table.concat(words, " ") .. (filters.zone and "|zone" or "") .. (filters.dungeon and "|dungeon" or "")
    if cache.key == key and cache.revision == revision and cache.here == here then return cache.found end
    local found, rank = {}, {}
    for id, text in pairs(keys) do
        local all, name = not ruledOut(id), nil
        if filters.zone and zones[id] ~= here or filters.dungeon and not dungeons[id] then all = false end
        for _, word in ipairs(all and words or {}) do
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

-- Whether there's enough to go on. A zone or dungeons narrow it down by themselves.
function Catalogue:Enough(words, filters)
    return filters.zone or filters.dungeon or #table.concat(words) >= LEAST
end

-- The quests to list, leaving out those in skip. Completed ones come last, in
-- a group of their own, and only when nothing asks for ones still to do.
-- filters is { which, zone, dungeon, ready, done }, from Quests.
function Catalogue:Find(words, skip, here, filters)
    local out, past, count, over = {}, {}, 0, 0
    if not ns.db.searchAll or filters.which == "log" or not self:Enough(words, filters) then return out end
    local most = (filters.zone or filters.dungeon) and WIDE or MOST
    local mine = UnitLevel("player") or 0
    local old = filters.done and filters.which == "all" and not filters.ready
    local function add(list, id, finished, high)
        local rows, _, first = {}, nil, nil
        if not finished then _, first = before(id) end
        if zones[id] then
            rows[1] = { text = ("%s %.1f, %.1f"):format(zones[id], xs[id] or 0, ys[id] or 0), state = finished and "done" or "open" }
        end
        if dungeons[id] then rows[#rows + 1] = { text = dungeons[id], state = finished and "done" or "open" } end
        if high and not finished then rows[#rows + 1] = { text = "From level " .. levels[id], state = "alert" } end
        if first then rows[#rows + 1] = { text = "After " .. first, state = "alert" } end
        -- hit keeps those lines open.
        list[#list + 1] = { id = id, title = titles[id], level = 0, zone = zones[id] or "", objectives = rows, found = true, hit = true, finished = finished }
    end
    for _, id in ipairs(search(words, here, filters)) do
        local high = (levels[id] or 0) > mine
        if not skip[id] then
            if C_QuestLog.IsQuestFlaggedCompleted(id) then
                if old then
                    over = over + 1
                    if over <= most then add(past, id, true, high) end
                end
            elseif not (filters.ready and (high or before(id))) then
                count = count + 1
                if count <= most then add(out, id, false, high) end
            end
        end
    end
    local function name(list, text, total)
        if total > most then text = ("%s (%d of %d)"):format(text, most, total) end
        for _, quest in ipairs(list) do quest.group = text end
    end
    name(out, "Not started", count)
    name(past, "Completed", over)
    for _, quest in ipairs(past) do out[#out + 1] = quest end
    return out
end
