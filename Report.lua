local _, ns = ...

-- What /dovetail debug adds to HammerCore's report. No character, realm or
-- hidden quest names: people paste this in public.

local ZYGOR = { "ZygorGuidesViewer", "ZygorGuidesViewerForever", "ZygorGuidesViewerClassic" }
local OTHERS = { "EllesmereUIQuestTracker", "!KalielsTracker", "Questie", "ElvUI" }
local QUEST_LINES = 40

local function yes(value) return value and "yes" or "no" end
local function round(value) return tostring(math.floor((tonumber(value) or 0) + 0.5)) end
local function size(t) local n = 0; for _ in pairs(t) do n = n + 1 end; return n end

local function loaded(name)
    local check = C_AddOns and C_AddOns.IsAddOnLoaded
    if not (check and check(name)) then return nil end
    local version = C_AddOns.GetAddOnMetadata and C_AddOns.GetAddOnMetadata(name, "Version")
    return name .. (version and version ~= "" and " " .. version or "")
end

local function client(add)
    local version, build, _, interface = nil, nil, nil, nil
    if GetBuildInfo then version, build, _, interface = GetBuildInfo() end
    add(("Client: %s (%s), interface %s, %s"):format(tostring(version), tostring(build), tostring(interface),
        GetLocale and GetLocale() or "?"))
    local zygor, others = {}, {}
    for _, name in ipairs(ZYGOR) do zygor[#zygor + 1] = loaded(name) end
    for _, name in ipairs(OTHERS) do others[#others + 1] = loaded(name) end
    add("Zygor: " .. (zygor[1] and table.concat(zygor, ", ") or "not loaded"))
    add("Other quest or UI addons: " .. (others[1] and table.concat(others, ", ") or "none known"))
end

local function window(add)
    local Dock, _, frame = ns.Dock, ns.Zygor()
    local panel = Dock.panel
    add("Zygor window: " .. (not frame and "not found" or (frame:IsVisible() and "shown" or "hidden")
        .. (", %s x %s, scale %.2f"):format(round(frame:GetWidth()), round(frame:GetHeight()), frame:GetEffectiveScale() or 1)))
    add("Quest list: " .. (not panel and "not built" or (panel:IsVisible() and "shown" or "hidden")
        .. (", %s x %s"):format(round(panel:GetWidth()), round(panel:GetHeight()))))
    add("Docked: " .. (ns.Alone() and "no, standalone" or tostring(Dock.side or "no")) .. (not ns.Alone() and Dock.standing and ", in place of Zygor" or ""))
    add("Place: " .. (Dock:Place() or "world") .. (Dock:AutoHidden() and ", hidden here" or ""))
    if panel then
        local reason = Dock:FoldReason()
        add("Collapsed: " .. yes(Dock:Folded()) .. (reason and " (" .. reason .. ")" or ""))
    end
    add("Searching: " .. yes(ns.Quests.words))
    local on = ns.Quests.SearchFilters()
    add(("Search filters: %s%s%s%s%s"):format(on.which, on.zone and ", zone" or "", on.ready and ", can start" or "", on.dungeon and ", dungeon" or "", on.done and ", completed" or ""))
    add(("Quests known to search: %d%s"):format(ns.Catalogue:Size(), ns.Catalogue.busy and ", still reading" or ""))
    add("Data bar entry: " .. yes(ns.HammerCore.Broker.object))
    add("In combat: " .. yes(InCombatLockdown()))
    add("Blizzard quests: " .. (ns.Others.blizzard and "hidden" or "untouched"))
    add("Item buttons: " .. tostring(ns.Items.shown or 0) .. (ns.Items.pending and ", waiting for combat to end" or ""))
end

local FLAGS = { "attention", "ready", "offer", "starter", "complete", "watched", "pinned", "guide", "daily", "weekly", "task" }

local function quests(add)
    local Quests, char = ns.Quests, ns.Char()
    local list = Quests.list or {}
    add(("Quests listed: %d of %d"):format(Quests.count or 0, Quests.total or 0))
    add(("Hidden: %d, pinned: %d, folded: %d, opened: %d"):format(size(char.hidden), size(char.pinned),
        size(char.folded), size(char.opened)))
    local focus = Quests:Focused()
    add("Focused: " .. (focus and focus ~= 0 and tostring(focus) or "none"))
    local _, guide = Quests:Guide()
    local people, with = #(ns.Party.roster or {}), 0
    for _, known in pairs(ns.Party.cache) do if known.any then with = with + 1 end end
    add(("Party: %s, %d others, on %d of these quests"):format(yes(ns.Party:On()), people, with))
    local Share = ns.Share
    add(("Sharing: %s, %d others have Dovetail, last message %s"):format(yes(Share.live), Share:Others(), Share.last or "none"))
    add("Guide step quests: " .. (guide ~= "" and guide or "none"))
    for index = 1, math.min(#list, QUEST_LINES) do
        local quest, flags = list[index], {}
        for _, flag in ipairs(FLAGS) do
            if quest[flag] then flags[#flags + 1] = flag == "task" and quest.task .. " quest" or flag end
        end
        add(("  %d: %s"):format(quest.id, flags[1] and table.concat(flags, ", ") or "plain"))
    end
    if #list > QUEST_LINES then add(("  and %d more"):format(#list - QUEST_LINES)) end
end

local function settings(add)
    local keys, changed, same = {}, {}, {}
    for key in pairs(ns.DEFAULTS) do keys[#keys + 1] = key end
    table.sort(keys)
    for _, key in ipairs(keys) do
        local value, default = ns.db[key], ns.DEFAULTS[key]
        if value == default then
            same[#same + 1] = key .. "=" .. tostring(value)
        else
            changed[#changed + 1] = ("  %s=%s (default %s)"):format(key, tostring(value), tostring(default))
        end
    end
    add("Changed:" .. (changed[1] and "" or " none"))
    for _, line in ipairs(changed) do add(line) end
    add("At default: " .. table.concat(same, ", "))
    add("Asked about Ellesmere: " .. yes(ns.db.askedEllesmere))
end

-- One broken part mustn't cost the rest of the report.
function ns.Report()
    local lines = {}
    local function add(text) lines[#lines + 1] = text end
    for _, part in ipairs({ { "Game", client }, { "Window", window }, { "Quests", quests }, { "Settings", settings } }) do
        if lines[1] then add("") end
        add("[" .. part[1] .. "]")
        local ok, problem = pcall(part[2], add)
        if not ok then add("Failed: " .. tostring(problem)) end
    end
    return table.concat(lines, "\n")
end
