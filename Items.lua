local _, ns = ...

-- Clickable quest items beside the list. Using one is protected, so these are
-- secure buttons on their own layer, placed by screen position: anchoring them
-- to the list would lock the list itself in combat. Anything they need waits
-- until combat ends; in combat they stay where they were and keep working.

local Items = { pool = {}, shown = 0 }
ns.Items = Items

local function layer()
    if not Items.layer then
        Items.layer = CreateFrame("Frame", nil, UIParent)
        Items.layer:SetFrameStrata("MEDIUM")
        Items.layer:SetSize(1, 1)
        Items.layer:SetPoint("BOTTOMLEFT")
    end
    return Items.layer
end

local function button(index)
    local b = Items.pool[index]
    if b then return b end
    b = CreateFrame("Button", nil, layer(), "SecureActionButtonTemplate")
    b:RegisterForClicks("AnyUp")
    b:SetAttribute("useOnKeyDown", false)
    b:SetAttribute("type", "item")
    b.icon = b:CreateTexture(nil, "ARTWORK")
    b.icon:SetAllPoints()
    b.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    b.cooldown = CreateFrame("Cooldown", nil, b, "CooldownFrameTemplate")
    b.cooldown:SetAllPoints()
    b.count = b:CreateFontString(nil, "OVERLAY", "NumberFontNormalSmall")
    b.count:SetPoint("BOTTOMRIGHT", -1, 1)
    b:SetScript("OnEnter", function(self)
        if not ns.db.tooltips or not self.link then return end
        GameTooltip:SetOwner(self, "ANCHOR_LEFT")
        GameTooltip:SetHyperlink(self.link)
        GameTooltip:Show()
    end)
    b:SetScript("OnLeave", function() GameTooltip:Hide() end)
    Items.pool[index] = b
    return b
end

local function questItem(quest)
    local index = C_QuestLog.GetLogIndexForQuestID(quest.id)
    if not index or not GetQuestLogSpecialItemInfo then return nil end
    local link, texture, charges, showComplete = GetQuestLogSpecialItemInfo(index)
    if link and (not quest.complete or showComplete) then return link, texture, charges end
end

function Items:Cooldowns()
    if not GetQuestLogSpecialItemCooldown or not CooldownFrame_Set then return end
    for i = 1, self.shown do
        local b = self.pool[i]
        local index = C_QuestLog.GetLogIndexForQuestID(b.questID)
        if index then
            local start, duration, enable = GetQuestLogSpecialItemCooldown(index)
            if start then CooldownFrame_Set(b.cooldown, start, duration, enable) end
        end
    end
end

-- rows: the title rows on screen. Returns without touching anything in combat.
-- Items.lastCall is set while PLAYER_REGEN_DISABLED runs: the client still
-- accepts these changes there, though it already reports the lockdown.
function Items:Place(rows, panel)
    if InCombatLockdown() and not self.lastCall then
        self.pending = true
        if self.layer then self.layer:SetAlpha(panel:IsVisible() and panel:GetEffectiveAlpha() or 0) end
        return
    end
    self.pending = false
    local used = 0
    if ns.db.items and panel:IsVisible() then
        layer():SetAlpha(1)
        local ui = UIParent:GetEffectiveScale()
        local scale = panel:GetEffectiveScale() / ui
        local size = ns.db.itemSize * scale
        local left, right = (panel:GetLeft() or 0) * scale, (panel:GetRight() or 0) * scale
        local onLeft = ns.db.itemSide == "left"
            or ns.db.itemSide == "auto" and left >= UIParent:GetWidth() - right
        local x = onLeft and left - size - 4 or right + 4
        local limit
        for _, row in ipairs(rows) do
            local link, texture, charges = questItem(row.quest)
            local top = link and row:GetTop()
            if top then
                top = top * scale
                -- Short quests sit close together: keep their buttons apart.
                if limit and top > limit then top = limit end
                limit = top - size - 2
                used = used + 1
                local b = button(used)
                b.questID, b.link = row.quest.id, link
                b:SetAttribute("item", link:match("item:%d+"))
                b.icon:SetTexture(texture)
                b.count:SetText(charges and charges > 1 and charges or "")
                b:SetSize(size, size)
                b:ClearAllPoints()
                b:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", x, top)
                b:Show()
            end
        end
    end
    for i = used + 1, #self.pool do self.pool[i]:Hide() end
    self.shown = used
    self:Cooldowns()
end
