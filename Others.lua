local _, ns = ...

-- Quietens Blizzard's quest list while the list is up, and gives it back
-- when it isn't. The tracker is managed by Edit Mode, so it is never
-- hidden or updated from here: only its quest sections go transparent and stop
-- taking clicks. Scenario, achievement and recipe tracking stay as they were.
-- World quests and bonus objectives go too, filtered out of this list or not.
-- Only a scenario keeps the bonus section.

local Others = { blizzard = false }
ns.Others = Others

local QUESTS = { "QuestObjectiveTracker", "CampaignQuestObjectiveTracker" }
-- alphas and mouse hold what to give back; owner says which section it's from.
local hooked, mouse, alphas, muted, owner = {}, {}, {}, {}, nil

local function wanted()
    local names = { QUESTS[1], QUESTS[2] }
    if ns.TASKS then names[#names + 1] = "WorldQuestObjectiveTracker" end
    if ns.Quests:HasBonus() then names[#names + 1] = "BonusObjectiveTracker" end
    return names
end

-- Item buttons inside the tracker are protected: leave those for after combat.
local function mouseOff(frame)
    if type(frame) ~= "table" or not frame.EnableMouse or not frame.IsMouseEnabled then return end
    if InCombatLockdown() and frame.IsProtected and frame:IsProtected() then
        Others.sweep = true
        return
    end
    if frame:IsMouseEnabled() then
        mouse[frame] = owner or true
        frame:EnableMouse(false)
    end
end

local function quietBlock(block)
    if type(block) ~= "table" then return end
    mouseOff(block)
    mouseOff(block.HeaderButton)
    mouseOff(block.ItemButton)
    mouseOff(block.itemButton)
    mouseOff(block.rightEdgeFrame)
    mouseOff(block.poiButton)
end

local function quietModule(name, module)
    owner = name
    if module.Header then mouseOff(module.Header.MinimizeButton) end
    for _, byTemplate in pairs(type(module.usedBlocks) == "table" and module.usedBlocks or {}) do
        if type(byTemplate) == "table" then
            for _, block in pairs(byTemplate) do quietBlock(block) end
        end
    end
    owner = nil
end

local function fade(frame, name)
    if not frame or not frame.SetAlpha then return end
    if alphas[frame] == nil then alphas[frame] = frame:GetAlpha() or 1 end
    frame:SetAlpha(0)
    if not hooked[frame] then
        hooked[frame] = true
        hooksecurefunc(frame, "SetAlpha", function(self, alpha)
            if Others.blizzard and alphas[self] ~= nil and alpha ~= 0 then
                alphas[self] = alpha
                self:SetAlpha(0)
            end
        end)
        if frame.AddBlock then
            hooksecurefunc(frame, "AddBlock", function(_, block)
                if not muted[name] then return end
                owner = name
                quietBlock(block)
                owner, Others.sweep = nil, true
            end)
        end
    end
end

-- "All Objectives": kept while collapsed, or nothing could open it again.
local function masterHeader()
    local tracker = _G.ObjectiveTrackerFrame
    local header = tracker and tracker.Header
    if not header or tracker.isCollapsed or (tracker.IsCollapsed and tracker:IsCollapsed()) then return nil end
    return header
end

-- Gives one section back. Its look returns at once; in combat, protected
-- buttons get their clicks back afterwards.
local function giveBack(name)
    muted[name] = nil
    local module = _G[name]
    if module and alphas[module] ~= nil then
        local alpha = alphas[module]
        alphas[module] = nil
        module:SetAlpha(alpha)
    end
    for frame, from in pairs(mouse) do
        if from == name then
            if InCombatLockdown() and frame.IsProtected and frame:IsProtected() then
                Others.sweep = true
            else
                mouse[frame] = nil
                frame:EnableMouse(true)
            end
        end
    end
end

local function muteBlizzard(names)
    Others.blizzard = true
    local keep = {}
    for _, name in ipairs(names) do keep[name] = true end
    for name in pairs(muted) do if not keep[name] then giveBack(name) end end
    for _, from in pairs(mouse) do
        -- Left over from a section given back mid-fight.
        if type(from) == "string" and not keep[from] then giveBack(from) end
    end
    for _, name in ipairs(names) do
        local module = _G[name]
        if module then
            muted[name] = true
            fade(module, name)
            quietModule(name, module)
        end
    end
    local header = masterHeader()
    if header then fade(header); mouseOff(header.MinimizeButton) end
end

local function restoreBlizzard()
    Others.blizzard = false
    muted = {}
    for frame, alpha in pairs(alphas) do
        alphas[frame] = nil
        frame:SetAlpha(alpha)
    end
    for frame in pairs(mouse) do
        mouse[frame] = nil
        frame:EnableMouse(true)
    end
end

-- active: the list is standing in for Blizzard's list right now.
function Others:Update(active)
    local combat = InCombatLockdown()
    if active and ns.db.hideBlizzard then
        local settled = not self.sweep or combat
        local names = wanted()
        local key, missed = table.concat(names), false
        for _, name in ipairs(names) do
            if _G[name] and alphas[_G[name]] == nil then missed = true end
        end
        if not self.blizzard or not settled or key ~= self.key or missed then
            self.sweep, self.key = combat and self.sweep or false, key
            muteBlizzard(names)
        end
    elseif self.blizzard and not combat then
        restoreBlizzard()
    end
end
