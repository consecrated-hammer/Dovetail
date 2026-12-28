local _, ns = ...

-- Reads the quest log into an ordered list. Never edits it except when the
-- player asks to track, untrack, share or abandon.

local Quests = { count = 0, list = {} }
ns.Quests = Quests

local FREQUENCY = Enum and Enum.QuestFrequency or {}
local DAILY, WEEKLY = FREQUENCY.Daily or 1, FREQUENCY.Weekly or 2

local function title(questID)
    return C_QuestLog.GetTitleForQuestID(questID) or ("Quest " .. questID)
end

local function level(questID, info)
    local value = C_QuestLog.GetQuestDifficultyLevel and C_QuestLog.GetQuestDifficultyLevel(questID)
    return tonumber(value) or info and tonumber(info.level) or 0
end

-- " (Elite)" and friends, from the client's own helper where it has one.
local function tag(questID)
    local overrides = _G.QuestUtilsOverrides
    return overrides and overrides.GetQuestTagText and overrides.GetQuestTagText(questID) or nil
end

-- The rows to show, then which objectives are finished, shown or not.
local function objectives(questID)
    local rows, finished = {}, {}
    if C_QuestLog.IsFailed and C_QuestLog.IsFailed(questID) then
        return { { text = _G.FAILED or "Failed", state = "failed" } }, finished
    end
    if C_QuestLog.IsComplete(questID) then
        local index = C_QuestLog.GetLogIndexForQuestID(questID)
        local text = index and GetQuestLogCompletionText and GetQuestLogCompletionText(index)
        if not text or text == "" then text = _G.QUEST_WATCH_QUEST_READY or "Ready for turn-in" end
        return { { text = text, state = "ready" } }, finished
    end
    for index, obj in ipairs(C_QuestLog.GetQuestObjectives(questID) or {}) do
        finished[index] = obj.finished and true or false
        if obj.text and obj.text ~= "" and not (obj.finished and ns.db.hideFinished) then
            local need, have = tonumber(obj.numRequired) or 0, tonumber(obj.numFulfilled) or 0
            local text = obj.text
            if obj.type == "progressbar" and GetQuestProgressBarPercent then
                have, need = GetQuestProgressBarPercent(questID) or 0, 100
                if not text:find("%", 1, true) then text = ("%s (%d%%)"):format(text, have) end
            end
            rows[#rows + 1] = { text = text, state = obj.finished and "done" or "open", index = index, need = need,
                progress = obj.finished and 1 or need > 0 and math.min(have / need, 1) or 0 }
        end
    end
    return rows, finished
end

-- Any progress at all counts, including objectives Hide finished leaves out.
local function started(quest, finished)
    if quest.complete then return true end
    for _, done in pairs(finished) do if done then return true end end
    for _, obj in ipairs(quest.objectives) do
        if obj.state == "ready" or obj.state == "failed" or (obj.progress or 0) > 0 then return true end
    end
    return false
end

-- ── World quests and bonus objectives ─────────────────────────────────────

local CRITICAL = 15 * 60

local function inScenario()
    return C_Scenario and C_Scenario.IsInScenario and C_Scenario.IsInScenario() and true or false
end

-- Blizzard's bonus section also holds a scenario's bonus steps, which aren't
-- quests. So in a scenario it stays on screen and does the whole job.
function Quests:HasBonus()
    return ns.TASKS and not (ns.db.hideBlizzard and inScenario()) or false
end

function Quests.TaskSeconds(questID)
    if ns.db.worldTime == "never" or not (C_TaskQuest and C_TaskQuest.GetQuestTimeLeftSeconds) then return nil end
    if QuestUtils_ShouldDisplayExpirationWarning and not QuestUtils_ShouldDisplayExpirationWarning(questID) then return nil end
    local left = tonumber((C_TaskQuest.GetQuestTimeLeftSeconds(questID)))
    if not left or left <= 0 or ns.db.worldTime == "soon" and left >= CRITICAL then return nil end
    return left
end

-- As Blizzard's sections do it: everything around the player, then the world
-- quests being tracked, wherever they are. One the game tracked by itself, by
-- a click on the map, only lasts outside its area while it has the focus.
local function stays(questID)
    local automatic = Enum and Enum.QuestWatchType and Enum.QuestWatchType.Automatic or 0
    return not C_QuestLog.GetQuestWatchType or C_QuestLog.GetQuestWatchType(questID) ~= automatic
        or Quests:Focused() == questID
end

local function tasks()
    local list, seen = {}, {}
    if not ns.TASKS or not GetTaskInfo then return list end
    local bonus = Quests:HasBonus()
    local function add(questID, kind, watched)
        if not questID or seen[questID] then return end
        local inArea, _, count, name = GetTaskInfo(questID)
        if not count or not (inArea or watched and stays(questID)) then return end
        seen[questID] = true
        list[#list + 1] = { id = questID, kind = kind, watched = watched, count = count, name = name }
    end
    for _, questID in ipairs(GetTasksTable and GetTasksTable() or {}) do
        local isWorld = C_QuestLog.IsWorldQuest and C_QuestLog.IsWorldQuest(questID)
        local watched = C_QuestLog.GetQuestWatchType and C_QuestLog.GetQuestWatchType(questID) ~= nil or false
        if isWorld then add(questID, "world", watched)
        elseif not isWorld and bonus and not watched then add(questID, "bonus", false) end
    end
    for index = 1, C_QuestLog.GetNumWorldQuestWatches and C_QuestLog.GetNumWorldQuestWatches() or 0 do
        add(C_QuestLog.GetQuestIDForWorldQuestWatchIndex(index), "world", true)
    end
    return list
end

local function taskObjectives(task, threat)
    if threat and C_QuestLog.IsComplete(task.id) then return objectives(task.id) end
    local rows, done = {}, {}
    for index = 1, task.count do
        local text, kind, finished, have, need = GetQuestObjectiveInfo(task.id, index, false)
        have, need = tonumber(have) or 0, tonumber(need) or 0
        done[index] = finished and true or false
        local bar = kind == "progressbar" and not finished
        if bar then have, need = GetQuestProgressBarPercent and GetQuestProgressBarPercent(task.id) or 0, 100 end
        text = text ~= "" and text or bar and "Progress" or nil
        if text and not (finished and ns.db.hideFinished) then
            if bar and not text:find("%", 1, true) then text = ("%s (%d%%)"):format(text, have) end
            rows[#rows + 1] = { text = text, state = finished and "done" or "open", index = index, need = need,
                progress = finished and 1 or need > 0 and math.min(have / need, 1) or 0 }
        end
    end
    return rows, done
end

-- opens: Blizzard's button for it opens the map. Returns which objectives are finished.
local function addTask(quest, task)
    local threat = task.kind == "bonus" and C_QuestLog.IsThreatQuest and C_QuestLog.IsThreatQuest(task.id) or false
    quest.task, quest.watched, quest.pinned = task.kind, task.watched, false
    quest.opens = task.kind == "world" or threat
    quest.complete = threat and quest.complete
    if task.name and task.name ~= "" then quest.title = task.name end
    quest.tag, quest.level = nil, 0
    local finished
    quest.objectives, finished = taskObjectives(task, threat)
    local left = task.kind == "world" and Quests.TaskSeconds(task.id)
    if left then
        table.insert(quest.objectives, 1, { text = Quests.TimeLeft(left), state = left < CRITICAL and "alert" or "open", timer = true })
    end
    return finished
end

-- Changes when the player enters or leaves a quest's area, a clock should
-- appear or go, or bonus objectives move between this list and Blizzard's.
-- Leaving can come without an event, or with one sent before the game's own
-- answer changes, so it's watched for. Everything else comes with an event.
function Quests:TaskKey()
    if not ns.TASKS then return "" end
    local key = {}
    for _, questID in ipairs(GetTasksTable and GetTaskInfo and GetTasksTable() or {}) do
        if GetTaskInfo(questID) then key[#key + 1] = questID end
    end
    table.sort(key) -- the game's order isn't fixed
    key[#key + 1] = tostring(self:HasBonus())
    for _, quest in ipairs(self.list) do
        if quest.task == "world" and self.TaskSeconds(quest.id) then key[#key + 1] = quest.id end
    end
    return table.concat(key, ",")
end

-- Blizzard remembers the last world quest it tracked and, when the player
-- tracks the next, tracks the last again even if it was dropped from here.
-- Its own untrack function can't be used: it redraws the tracker as our code.
local dropped, lastAdded = {}, nil
function Quests:WorldWatchChanged(questID, added)
    if not questID or not added then return end
    local now = GetTime()
    if dropped[questID] and lastAdded and lastAdded.id ~= questID and lastAdded.at == now then
        dropped[questID] = nil
        C_QuestLog.RemoveWorldQuestWatch(questID)
        return
    end
    -- The two arrive in either order.
    if dropped[questID] then
        C_Timer.After(0, function()
            if dropped[questID] and lastAdded and lastAdded.id ~= questID and lastAdded.at == now then
                C_QuestLog.RemoveWorldQuestWatch(questID)
            end
            dropped[questID] = nil
        end)
        return
    end
    if C_QuestLog.IsWorldQuest and C_QuestLog.IsWorldQuest(questID) then lastAdded = { id = questID, at = now } end
end

local function sorter(a, b)
    if a.rank ~= b.rank then return a.rank < b.rank end
    if ns.db.sort == "level" and a.level ~= b.level then return a.level < b.level end
    if ns.db.sort == "distance" and a.distance ~= b.distance then return a.distance < b.distance end
    if ns.db.sort == "name" and a.title ~= b.title then return a.title < b.title end
    return a.order < b.order
end

-- Quests with something to do on the player's map, whichever zone they came from.
local function onMap()
    local found = {}
    local map = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
    for _, entry in ipairs(map and C_QuestLog.GetQuestsOnMap and C_QuestLog.GetQuestsOnMap(map) or {}) do
        if entry.questID then found[entry.questID] = true end
    end
    return found
end

-- Quests named by Zygor's current step and the sticky steps shown with it.
-- Reads plain fields only. The second value changes when the set does.
function Quests:Guide()
    local zgv = ns.Zygor()
    local found, key = {}, {}
    local function read(step)
        for _, goal in ipairs(type(step) == "table" and type(step.goals) == "table" and step.goals or {}) do
            local id = tonumber(goal.questid)
            if id and goal.status ~= "hidden" and not found[id] then
                found[id] = true
                key[#key + 1] = id
            end
        end
    end
    if zgv then
        read(zgv.CurrentStep)
        for _, step in ipairs(type(zgv.CurrentStickies) == "table" and zgv.CurrentStickies or {}) do read(step) end
    end
    return found, table.concat(key, ",")
end

-- Distances hold still while the player moves or fights, so the list doesn't
-- shuffle on the run and item buttons stay with their quests.
local distances = {}
local function distance(questID)
    local moving = InCombatLockdown() or IsPlayerMoving and IsPlayerMoving()
    if not distances[questID] or not moving then
        local squared, here
        if C_QuestLog.GetDistanceSqToQuest then squared, here = C_QuestLog.GetDistanceSqToQuest(questID) end
        distances[questID] = here and tonumber(squared) or math.huge
    end
    return distances[questID]
end

-- How far it is right now, for showing beside the title. Nil if there's no telling.
function Quests.Yards(questID)
    if not C_QuestLog.GetDistanceSqToQuest then return nil end
    local squared, here = C_QuestLog.GetDistanceSqToQuest(questID)
    squared = here and tonumber(squared)
    return squared and math.sqrt(squared) or nil
end

-- ── Finishing things ──────────────────────────────────────────────────────

-- What was finished at the last look, by quest: { complete, finished = { [index] = bool } }.
-- Only something seen unfinished and then finished counts, so a quest that
-- joins the list, or data that loads late, never does.
local before, quietUntil = {}, 0

-- After a loading screen the log fills in over a few seconds.
function Quests:StartAfresh(quiet)
    before = {}
    if quiet then quietUntil = GetTime() + 3 end
end

-- { { id = questID, index = objective, or nil for the whole quest } } for the listed quests.
local function justFinished(list, now)
    local out = {}
    if GetTime() >= quietUntil then
        for _, quest in ipairs(list) do
            local was, is = before[quest.id], now[quest.id]
            if was and is.complete and not was.complete then
                out[#out + 1] = { id = quest.id }
            elseif was and not is.complete then
                for index, done in ipairs(is.finished) do
                    if done and was.finished[index] == false then out[#out + 1] = { id = quest.id, index = index } end
                end
            end
        end
    end
    before = now
    return out
end

-- ── Needs attention ───────────────────────────────────────────────────────

-- Items in the bags that start a quest. Read when the bags change.
local starters = {}
function Quests:ScanBags()
    starters = {}
    local bags = C_Container
    if not (bags and bags.GetContainerItemQuestInfo and bags.GetContainerNumSlots) then return end
    for bag = 0, NUM_TOTAL_EQUIPPED_BAG_SLOTS or 5 do
        for slot = 1, bags.GetContainerNumSlots(bag) or 0 do
            local info = bags.GetContainerItemQuestInfo(bag, slot)
            if info and info.questID and not info.isActive then
                local link = bags.GetContainerItemLink(bag, slot)
                starters[#starters + 1] = { id = info.questID, item = bags.GetContainerItemID(bag, slot),
                    name = link and link:match("%[(.-)%]") }
            end
        end
    end
end

-- { questID = { timer = seconds, popup = "COMPLETE" | "OFFER", starter = item } }.
-- The second value changes when the set does, not as the seconds pass.
function Quests:Attention()
    local found, order, key = {}, {}, {}
    if not ns.db.attention then return found, "", order end
    local hidden = ns.Char().hidden
    local function mark(questID, field, value)
        if hidden[questID] then return end
        if not found[questID] then found[questID] = {}; order[#order + 1] = questID end
        found[questID][field] = value
        key[#key + 1] = questID .. field .. (field == "popup" and value or "")
    end
    for _, timer in ipairs(C_QuestLog.GetQuestTimers and C_QuestLog.GetQuestTimers() or {}) do
        if timer.questID and timer.questTimer then mark(timer.questID, "timer", timer.questTimer) end
    end
    -- Retail's own tracker times each watched quest this way instead.
    for index = 1, C_QuestLog.GetTimeAllowed and C_QuestLog.GetNumQuestWatches() or 0 do
        local questID = C_QuestLog.GetQuestIDForQuestWatchIndex(index)
        if questID and not (found[questID] and found[questID].timer) then
            local total, elapsed = C_QuestLog.GetTimeAllowed(questID)
            if total and elapsed and elapsed < total then mark(questID, "timer", total - elapsed) end
        end
    end
    for i = 1, GetNumAutoQuestPopUps and GetNumAutoQuestPopUps() or 0 do
        local questID, kind = GetAutoQuestPopUp(i)
        if questID then mark(questID, "popup", kind) end
    end
    for _, starter in ipairs(starters) do
        local known = found[starter.id] or C_QuestLog.GetLogIndexForQuestID(starter.id)
            or C_QuestLog.IsQuestFlaggedCompleted and C_QuestLog.IsQuestFlaggedCompleted(starter.id)
        if starter.item and not known then mark(starter.id, "starter", starter) end
    end
    return found, table.concat(key, ","), order
end

function Quests.TimeLeft(seconds)
    seconds = math.max(0, math.floor(seconds))
    if seconds >= 86400 then
        return ("Time left: %dd %dh"):format(math.floor(seconds / 86400), math.floor(seconds / 3600) % 24)
    end
    local hours, minutes = math.floor(seconds / 3600), math.floor(seconds / 60) % 60
    if hours > 0 then return ("Time left: %d:%02d:%02d"):format(hours, minutes, seconds % 60) end
    return ("Time left: %d:%02d"):format(minutes, seconds % 60)
end

-- Adds what a quest needs to its entry, and says so in its objectives.
local asked = {}
local function flagAttention(quest, need, info)
    local finish = need and need.popup == "COMPLETE"
        or info and info.isAutoComplete and quest.complete and not (info.isHidden or info.isTask or info.isBounty)
    if finish then
        quest.ready, quest.complete = true, true
        quest.objectives = { { text = _G.QUEST_WATCH_POPUP_CLICK_TO_COMPLETE or "Click to complete quest", state = "ready" } }
    elseif need and need.popup then
        quest.offer = true
        quest.objectives = { { text = _G.QUEST_WATCH_POPUP_QUEST_DISCOVERED or "Quest discovered", state = "alert" },
            { text = _G.QUEST_WATCH_POPUP_CLICK_TO_VIEW or "Click to view quest", state = "open" } }
    elseif need and need.starter then
        quest.starter = need.starter.item
        quest.objectives = { { text = "Click to use " .. (need.starter.name or "the item"), state = "alert" } }
        if not C_QuestLog.GetTitleForQuestID(quest.id) then
            quest.title = need.starter.name or quest.title
            if not asked[quest.id] and C_QuestLog.RequestLoadQuestByID then
                asked[quest.id] = true
                C_QuestLog.RequestLoadQuestByID(quest.id)
            end
        end
    end
    if need and need.timer then
        table.insert(quest.objectives, 1, { text = Quests.TimeLeft(need.timer), state = "alert", timer = true })
    end
    quest.attention = (need or finish) and true or false
end

-- ── Search ────────────────────────────────────────────────────────────────

-- What the search's own filters come to: { which = "all" | "log" | "new", zone,
-- dungeon, ready }. With the filters put away, or nothing but the log to look
-- through, the ones that would make no sense are off.
function Quests.SearchFilters()
    local db = ns.db
    if not db.searchFilters then return { which = "all", done = db.findDone } end
    local any = ns.Catalogue:Any()
    return { which = any and db.findWhich or "all", zone = db.findZone, dungeon = db.findDungeon, ready = any and db.findReady, done = db.findDone }
end

-- self.words is what to look for, or nil to leave the list as it is. It can be
-- empty, when a filter is enough to go on.
local typed
local function aim()
    local filters = Quests.SearchFilters()
    local browse = filters.which ~= "all" or filters.zone or filters.dungeon
    Quests.filters = filters
    Quests.words = typed and (#typed > 0 or browse) and typed or nil
end

-- Starts or changes a search, or ends it with nil. It looks through the whole
-- log, past the list's own filters, and the words aren't saved.
function Quests:Search(text)
    typed = text and {} or nil
    for word in (text or ""):lower():gmatch("%S+") do typed[#typed + 1] = word end
    aim()
end

-- Whether anything's been typed.
function Quests:Typed()
    return typed ~= nil and #typed > 0
end

-- The client's quest types: raids, dungeons, heroics, and raids by size.
local INSIDE = { [62] = true, [81] = true, [85] = true, [88] = true, [89] = true }
local function isDungeon(questID)
    local info = C_QuestLog.GetQuestTagInfo and C_QuestLog.GetQuestTagInfo(questID)
    return info and INSIDE[info.tagID] or ns.Catalogue:Dungeon(questID) ~= nil
end

-- Every word has to be somewhere in the title, zone or objectives. quest.hit
-- says the objectives were needed, so they have to show.
local function matches(quest)
    local name = (quest.title .. " " .. (quest.tag or "") .. " " .. (quest.task and "" or quest.zone)
        .. " " .. (ns.Catalogue:Dungeon(quest.id) or "")):lower()
    local parts, hit = {}, false
    for _, obj in ipairs(quest.objectives) do
        if not obj.timer then parts[#parts + 1] = obj.text:lower() end
    end
    local rest = table.concat(parts, "\n")
    for _, word in ipairs(Quests.words) do
        if not name:find(word, 1, true) then
            if not rest:find(word, 1, true) then return false end
            hit = true
        end
    end
    quest.hit = hit
    return true
end

-- A quest in the log has been started, so ready has nothing to say about it.
local function found(quest, here, near)
    local filters = Quests.filters
    if filters.which == "new" and quest.inLog then return false end
    if filters.zone and not (quest.task or quest.zone == here or near[quest.id]) then return false end
    if filters.dungeon and not isDungeon(quest.id) then return false end
    return matches(quest)
end

-- Applies the filters and the limit to a sorted list. Pinned, focused, urgent
-- and current guide quests pass every filter; the limit never cuts the focused
-- or urgent ones. World quests and bonus objectives pass both: they're already
-- only what's around the player or tracked. Each kind of quest has its own switch.
local function trim(list, here)
    local db, focus = ns.db, Quests:Focused()
    local searching = Quests.words ~= nil
    local near, passed = (searching and Quests.filters.zone or not searching and db.zoneOnly) and onMap(), {}
    local function passes(quest)
        if quest.attention then return true end
        if db.attention and db.attentionOnly then return false end
        if quest.task then return db[quest.task == "world" and "worldQuests" or "bonusObjectives"] end
        if quest.pinned or quest.guide or quest.id == focus then return true end
        if db.guideOnly and ns.Zygor() or quest.daily and not db.dailies or quest.weekly and not db.weeklies then return false end
        if near and not (quest.zone == here or near[quest.id]) then return false end
        return not (db.hideLow and C_QuestLog.IsQuestTrivial and C_QuestLog.IsQuestTrivial(quest.id))
    end
    local pass = searching and found or passes
    for _, quest in ipairs(list) do
        if pass(quest, here, near) then passed[#passed + 1] = quest end
    end
    list = passed
    if not searching and db.maxQuests > 0 and #list > db.maxQuests then
        local kept = {}
        for index, quest in ipairs(list) do
            if index <= db.maxQuests or quest.attention or quest.task then
                kept[#kept + 1] = quest
            elseif quest.id == focus then
                local last = kept[#kept]
                kept[(last.attention or last.task) and #kept + 1 or #kept] = quest
            end
        end
        list = kept
    end
    return list
end

-- Each quest: { id, title, tag, level, zone, pinned, watched, complete, inLog,
-- opens, objectives }, for urgent ones attention with ready, offer or starter,
-- and for world quests and bonus objectives task = "world" | "bonus". A
-- search adds ones not in the log, with found.
-- self.finished is what's been finished since the last build.
function Quests:Build()
    local db, pinned, hidden = ns.db, ns.Char().pinned, ns.Char().hidden
    local byID, order, watched = {}, {}, {}
    aim() -- a filter may have changed since the last look
    local zone
    for index = 1, (C_QuestLog.GetNumQuestLogEntries() or 0) do
        local info = C_QuestLog.GetInfo(index)
        if info then
            if info.isHeader then
                zone = info.title
            elseif info.questID and info.questID ~= 0 then
                byID[info.questID] = { info = info, zone = zone }
                order[#order + 1] = info.questID
            end
        end
    end
    local wanted, seen = {}, {}
    local function want(questID)
        if questID and not seen[questID] and not hidden[questID] then
            seen[questID] = true
            wanted[#wanted + 1] = questID
        end
    end
    local needs, _, urgent = self:Attention()
    for _, questID in ipairs(urgent) do
        if byID[questID] or not needs[questID].timer then want(questID) end
    end
    local taskByID = {}
    for _, task in ipairs(tasks()) do taskByID[task.id] = task; want(task.id) end
    for index = 1, (C_QuestLog.GetNumQuestWatches() or 0) do
        local questID = C_QuestLog.GetQuestIDForQuestWatchIndex(index)
        if questID then watched[questID] = true; want(questID) end
    end
    for _, questID in ipairs(order) do
        local info = byID[questID].info
        local finish = db.attention and info.isAutoComplete and C_QuestLog.IsComplete(questID)
        if (db.show == "all" or self.words or pinned[questID] or finish) and not (info.isHidden or info.isTask or info.isBounty) then
            want(questID)
        end
    end

    local here = GetRealZoneText and GetRealZoneText() or nil
    local guide = self:Guide()
    local list, zones, nextRank, state = {}, {}, 3, {}
    for position, questID in ipairs(wanted) do
        local known = byID[questID] or {}
        local rows, finished = objectives(questID)
        local quest = {
            id = questID, order = position, title = title(questID), tag = tag(questID),
            level = level(questID, known.info), zone = known.zone or _G.OTHER or "Other",
            pinned = pinned[questID] and true or false, watched = watched[questID] or false,
            complete = C_QuestLog.IsComplete(questID) and true or false,
            objectives = rows, guide = guide[questID] or false,
            distance = db.sort == "distance" and distance(questID) or 0, inLog = known.info and true or false,
        }
        quest.opens = quest.inLog
        local frequency = known.info and known.info.frequency
        quest.daily, quest.weekly = frequency == DAILY, frequency == WEEKLY
        if taskByID[questID] then finished = addTask(quest, taskByID[questID]) end
        quest.started = started(quest, finished)
        state[questID] = { complete = quest.complete, finished = finished }
        if db.attention then flagAttention(quest, needs[questID], known.info) end
        list[#list + 1] = quest
        if quest.attention then
            quest.rank, quest.group = -1, db.groupByZone and "Needs attention" or nil
        elseif quest.task then
            local world = quest.task == "world"
            quest.rank = world and 0.5 or 0.6
            quest.group = db.groupByZone and (world and "World quests" or "Bonus objectives") or nil
        elseif quest.pinned then
            quest.rank, quest.group = 0, db.groupByZone and "Pinned" or nil
        elseif db.guideFirst and quest.guide then
            quest.rank, quest.group = 1, db.groupByZone and "Guide step" or nil
        elseif db.groupByZone then
            if db.currentZoneFirst and quest.zone == here then
                quest.rank = 2
            else
                if not zones[quest.zone] then zones[quest.zone] = nextRank; nextRank = nextRank + 1 end
                quest.rank = zones[quest.zone]
            end
            quest.group = quest.zone
        else
            quest.rank = 2
        end
    end
    if db.sort == "distance" then
        -- Zones follow their nearest quest.
        local nearest, names = {}, {}
        for _, quest in ipairs(list) do
            if quest.rank > 2 then
                if not nearest[quest.zone] then names[#names + 1] = quest.zone end
                nearest[quest.zone] = math.min(nearest[quest.zone] or math.huge, quest.distance)
            end
        end
        table.sort(names, function(a, b)
            if nearest[a] ~= nearest[b] then return nearest[a] < nearest[b] end
            return zones[a] < zones[b]
        end)
        for index, name in ipairs(names) do nearest[name] = index + 2 end
        for _, quest in ipairs(list) do
            if quest.rank > 2 then quest.rank = nearest[quest.zone] end
        end
    end
    table.sort(list, sorter)
    -- total is the count before the filters, so the header can say what's hidden.
    self.total = #list
    list = trim(list, here)
    self.done = 0
    for _, quest in ipairs(list) do
        if quest.complete then self.done = self.done + 1 end
    end
    self.count, self.finished = #list, justFinished(list, state)
    -- Then the ones that aren't in the log. The counts are only about the log.
    if self.words then
        local skip = {}
        for questID in pairs(byID) do skip[questID] = true end
        for questID in pairs(seen) do skip[questID] = true end
        for questID in pairs(hidden) do skip[questID] = true end
        for _, quest in ipairs(ns.Catalogue:Find(self.words, skip, here, self.filters)) do list[#list + 1] = quest end
    end
    self.list = list
    return list
end

function Quests:Focused()
    return C_SuperTrack and C_SuperTrack.GetSuperTrackedQuestID and C_SuperTrack.GetSuperTrackedQuestID() or 0
end

function Quests:ToggleFocus(questID)
    if not (C_SuperTrack and C_SuperTrack.SetSuperTrackedQuestID) then return end
    C_SuperTrack.SetSuperTrackedQuestID(self:Focused() == questID and 0 or questID)
end

function Quests:SetPinned(questID, pinned)
    ns.Char().pinned[questID] = pinned and true or nil
    ns.Refresh()
end

function Quests:SetWatched(questID, on)
    if C_QuestLog.IsWorldQuest and C_QuestLog.IsWorldQuest(questID) then
        if on then
            dropped[questID] = nil
            C_QuestLog.AddWorldQuestWatch(questID, Enum.QuestWatchType.Manual)
        else
            dropped[questID] = true
            C_QuestLog.RemoveWorldQuestWatch(questID)
        end
    elseif on then
        C_QuestLog.AddQuestWatch(questID)
    else
        ns.Char().pinned[questID] = nil
        C_QuestLog.RemoveQuestWatch(questID)
    end
    ns.Refresh()
end

function Quests:CanShare(questID)
    return IsInGroup() and not InCombatLockdown() and C_QuestLog.IsPushableQuest
        and C_QuestLog.IsPushableQuest(questID) and true or false
end

function Quests:Share(questID)
    local index = C_QuestLog.GetLogIndexForQuestID(questID)
    if index and self:CanShare(questID) then QuestLogPushQuest(index) end
end

function Quests:Abandon(questID)
    local name = title(questID)
    ns.HammerCore.Dialog:Confirm({
        title = "Abandon quest", text = "Abandon " .. name .. "?", accept = "Abandon", cancel = "Keep",
        onAccept = function()
            -- The quest may have been handed in while the question was open.
            if not C_QuestLog.GetLogIndexForQuestID(questID) then return end
            C_QuestLog.SetSelectedQuest(questID)
            C_QuestLog.SetAbandonQuest()
            C_QuestLog.AbandonQuest()
            ns.Char().pinned[questID] = nil
        end,
    })
end

function Quests:Link(questID)
    local util = _G.ChatFrameUtil
    if util and util.TryInsertQuestLinkForQuestID then return util.TryInsertQuestLinkForQuestID(questID) end
    local link = GetQuestLink and GetQuestLink(questID)
    return link and ChatEdit_InsertLink and ChatEdit_InsertLink(link)
end

-- What a quest pays, as lines of text, then the items to choose one of. Nil
-- if the game hasn't loaded that yet, which asks it to.
function Quests:Rewards(questID)
    local out, picks = {}, {}
    if not HaveQuestRewardData then return out, picks end
    if not HaveQuestRewardData(questID) then
        if C_QuestLog.IsQuestTask and C_QuestLog.IsQuestTask(questID) then
            if C_TaskQuest and C_TaskQuest.RequestPreloadRewardData then C_TaskQuest.RequestPreloadRewardData(questID) end
        elseif C_QuestLog.RequestLoadQuestByID then
            C_QuestLog.RequestLoadQuestByID(questID)
        end
        return nil
    end
    local function add(name, texture, count, quality, to)
        if not name or name == "" then return end
        local colour = quality and ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[quality]
        if colour and colour.hex then name = colour.hex .. name .. "|r" end
        to = to or out
        to[#to + 1] = (texture and ("|T%s:0|t "):format(texture) or "")
            .. name .. ((tonumber(count) or 0) > 1 and (" x%d"):format(count) or "")
    end
    for index = 1, GetNumQuestLogRewards and GetNumQuestLogRewards(questID) or 0 do
        local name, texture, count, quality = GetQuestLogRewardInfo(index, questID)
        add(name, texture, count, quality)
    end
    for index = 1, GetNumQuestLogChoices and GetQuestLogChoiceInfo and GetNumQuestLogChoices(questID, true) or 0 do
        local name, texture, count, quality = GetQuestLogChoiceInfo(index, questID)
        add(name, texture, count, quality, picks)
    end
    for _, currency in ipairs(C_QuestLog.GetQuestRewardCurrencies and C_QuestLog.GetQuestRewardCurrencies(questID) or {}) do
        add(currency.name, currency.texture, currency.totalRewardAmount)
    end
    local money = GetQuestLogRewardMoney and GetQuestLogRewardMoney(questID) or 0
    if money > 0 and GetMoneyString then add(GetMoneyString(money)) end
    local xp = GetQuestLogRewardXP and GetQuestLogRewardXP(questID) or 0
    if xp > 0 and not (GameRulesUtil and GameRulesUtil.IsPlayerAtEffectiveMaxLevel and GameRulesUtil.IsPlayerAtEffectiveMaxLevel()) then add(("%d XP"):format(xp)) end
    if #picks == 1 then out[#out + 1] = table.remove(picks) end -- no choice at all
    return out, picks
end

-- How the rest of the group is doing on it, as the game's own tooltip lines.
-- The second value is true if any couldn't be read.
function Quests:Party(questID)
    local out, gaps = {}, false
    local read = C_TooltipInfo and C_TooltipInfo.GetQuestPartyProgress
    if not read or not IsInGroup() then return out end
    if QuestUtils_GetNumPartyMembersOnQuest and QuestUtils_GetNumPartyMembersOnQuest(questID) == 0 then return out end
    local data = read(questID, true, true) -- without the title or the player
    for _, line in ipairs(data and data.lines or {}) do
        local text = line.leftText
        if issecretvalue and (issecretvalue(text) or issecretvalue(line.type)) then
            gaps = true
        elseif type(text) == "string" and text:find("%S") then
            local c = line.leftColor
            out[#out + 1] = { text = text, kind = line.type, r = c and c.r or 1, g = c and c.g or 1, b = c and c.b or 1 }
        end
    end
    return out, gaps
end

function Quests:Wowhead(questID)
    ns.HammerCore.Dialog:Link({ title = "Wowhead",
        url = ("https://www.wowhead.com/%squest=%d"):format(ns.TASKS and "" or "forever/", questID) })
end

-- Hides a quest from the list until it's unhidden, taken or handed in.
-- The title is kept because an offered quest has none to look up later.
function Quests:Hide(questID, name)
    ns.Char().hidden[questID] = name or title(questID)
    ns.Print(("Hidden: %s. Unhide it in settings, under Quests, Hidden."):format(ns.Char().hidden[questID]))
    ns.Refresh()
    if ns.HiddenChanged then ns.HiddenChanged() end
end

-- No questID unhides them all.
function Quests:Unhide(questID)
    if questID then ns.Char().hidden[questID] = nil else ns.Char().hidden = {} end
    ns.Refresh()
    if ns.HiddenChanged then ns.HiddenChanged() end
end

-- { id, title }, by title.
function Quests:Hidden()
    local out = {}
    for id, name in pairs(ns.Char().hidden) do out[#out + 1] = { id = id, title = tostring(name) } end
    table.sort(out, function(a, b)
        if a.title ~= b.title then return a.title < b.title end
        return a.id < b.id
    end)
    return out
end

-- A hidden quest that's taken, dropped or handed in starts afresh. World quests
-- come and go with their area, so only handing one in counts.
function Quests:HiddenDone(questID, turnedIn)
    if not questID or not ns.Char().hidden[questID] then return end
    if not turnedIn and C_QuestLog.IsQuestTask and C_QuestLog.IsQuestTask(questID) then return end
    ns.Char().hidden[questID] = nil
    if ns.HiddenChanged then ns.HiddenChanged() end
end

-- Drops folds and pins for quests no longer in the log.
function Quests:Forget(questID)
    local char = ns.Char()
    char.pinned[questID], char.folded[questID], char.opened[questID] = nil, nil, nil
end
