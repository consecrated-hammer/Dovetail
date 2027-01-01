local _, ns = ...
local HC = ns.HammerCore

-- The list itself. It is a child of Zygor's window, so it shares that window's
-- scale, fade and visibility, or has a place of its own when standalone. It
-- holds no protected frames and can therefore move, fold and resize in combat.

local Dock = { rows = {}, used = 0, offset = 0 }
ns.Dock = Dock

local HEADER, PAD, MIN_VIEW, CORNER, TUCK, GRIP, BAR, BARLINE, FIND = 22, 8, 60, 7, 9, 6, 15, 3, 18
local LOG_ICON = "UI-HUD-MicroMenu-Questlog-"
local MEDIA = "Interface\\AddOns\\Dovetail\\Textures\\"
local WHITE = "Interface\\Buttons\\WHITE8X8"
local FALLBACK = {
    StepBackdropColor = { 0.125, 0.125, 0.125, 1 }, SystemBarBackdropColor = { 0.231, 0.231, 0.231, 1 },
    Accent = { 0.996, 0.38, 0, 1 },
}
local STATE = { failed = { 0.85, 0.25, 0.25 }, ready = { 0.1, 0.8, 0.1 }, done = { 0.45, 0.6, 0.45 },
    open = { 0.8, 0.8, 0.8 }, alert = { 1, 0.6, 0.2 }, urgent = { 1, 0.25, 0.2 } }
-- Frame levels above the panel's: the click layer covers the rows, and the
-- small buttons and the resize edge stay reachable over it.
local COVER, SMALL, EDGE = 10, 20, 30
local TICK = "Interface\\RaidFrame\\ReadyCheck-Ready"

local function skin(name)
    local zgv = ns.Zygor()
    local read = zgv and zgv.UI and zgv.UI.SkinData
    local ok, value = pcall(function() return read and read(name) end)
    return ok and type(value) == "table" and type(value[1]) == "number" and value or FALLBACK[name]
end

local function opacity()
    local zgv = ns.Zygor()
    local profile = zgv and zgv.db and zgv.db.profile
    if not profile or not profile.opacitytoggle then return 1 end
    return tonumber(profile.opacitymain) or 1
end

local function textSize()
    if ns.db.textSize > 0 then return ns.db.textSize end
    local zgv = ns.Zygor()
    return zgv and zgv.db and zgv.db.profile and tonumber(zgv.db.profile.fontsize) or 11
end

local function setFont(fs, size, bold)
    local zgv = ns.Zygor()
    local path = zgv and (bold and zgv.FontBold or zgv.Font)
    if type(path) ~= "string" or fs:SetFont(path, size, "") == false then
        fs:SetFont(STANDARD_TEXT_FONT, size, "")
    end
end

-- ── Frame ─────────────────────────────────────────────────────────────────

local function texture(parent, layer, file)
    local t = parent:CreateTexture(nil, layer)
    t:SetTexture(file or WHITE)
    return t
end

-- ── Filter bar ────────────────────────────────────────────────────────────

local function flag(key)
    return function() return ns.db[key] end, function() ns.db[key] = not ns.db[key] end
end

local FILTERS = {
    { text = "Tracked", hint = "Only tracked quests", label = "Tracked quests",
        get = function() return ns.db.show == "tracked" end,
        flip = function() ns.db.show = ns.db.show == "tracked" and "all" or "tracked" end },
    { text = "Zone", hint = "Only quests in this zone", label = "Only this zone", key = "zoneOnly" },
    { text = "Guide", hint = "Only quests in Zygor's current step", label = "Only guide quests", key = "guideOnly", zygor = true },
    { text = "No grey", hint = "Hide low-level quests", label = "Hide low-level quests", key = "hideLow" },
    { text = "Nearest", hint = "Nearest quests first", label = "Nearest first", right = true,
        get = function() return ns.db.sort == "distance" end,
        -- Off goes back to the order it was in before.
        flip = function()
            ns.db.sort = ns.db.sort == "distance" and (ns.db.sortBefore or "tracked") or "distance"
        end },
}

-- The search's own. In log and New are two ends of one switch.
local function which(value)
    return function() return ns.db.findWhich == value end,
        function() ns.db.findWhich = ns.db.findWhich == value and "all" or value end
end
local function anyNew() return ns.Catalogue:Any() end
local FINDERS = {
    { text = "In log", hint = "Only quests you have", which = "log", when = anyNew },
    { text = "New", hint = "Only quests you haven't picked up", which = "new", when = anyNew },
    { text = "Zone", hint = "Only quests in this zone", key = "findZone" },
    { text = "Can start", hint = ns.Catalogue.own and "Hide ones that need a higher level or another quest first"
        or "Hide ones that need another quest first", key = "findReady", when = anyNew },
    { text = "Dungeon", hint = ns.Catalogue.own and "Only dungeon and raid quests" or "Only dungeon and raid quests in your log", key = "findDungeon" },
    -- This one adds rather than narrows, and it's on to begin with, so it doesn't light More.
    { text = "Done", hint = "Also show completed quests, unless New or Can start is on", label = "Completed", key = "findDone", when = anyNew, adds = true },
}
for _, list in ipairs({ FILTERS, FINDERS }) do
    for _, filter in ipairs(list) do
        filter.label = filter.label or filter.text
        if filter.which then filter.get, filter.flip = which(filter.which) end
        if filter.key then filter.get, filter.flip = flag(filter.key) end
    end
end

local function applies(filter)
    return not (filter.zygor and not ns.Zygor() or filter.when and not filter.when())
end

local KINDS = {
    { text = "Needs attention", key = "attention" },
    { text = "Daily quests", key = "dailies" },
    { text = "Weekly quests", key = "weeklies" },
    { text = "World quests", key = "worldQuests", task = true },
    { text = "Bonus objectives", key = "bonusObjectives", task = true },
}

-- Everything the bar has no room for: a switch for each kind of quest, and the
-- filters a narrow window pushed off the end, or all of them without the bar.
local function moreItems()
    local items = { { text = "Show", title = true } }
    for _, kind in ipairs(KINDS) do
        if not kind.task or ns.TASKS then
            local get, flip = flag(kind.key)
            items[#items + 1] = { text = kind.text, checked = get(), func = function() flip(); ns.Refresh() end }
        end
    end
    items[#items + 1] = { separator = true }
    local get, flip = flag("attentionOnly")
    items[#items + 1] = { text = "Only needs attention", checked = ns.db.attention and get(), disabled = not ns.db.attention,
        func = function() flip(); ns.Refresh() end }
    for _, chip in ipairs(Dock.panel.bar.chips) do
        local filter = chip.filter
        if (chip.pushed or not ns.db.filterBar) and applies(filter) then
            items[#items + 1] = { text = filter.label, checked = filter.get(), func = function() filter.flip(); ns.Refresh() end }
        end
    end
    items[#items + 1] = { separator = true }
    local collapsed, collapse = flag("collapseObjectives")
    items[#items + 1] = { text = "Collapse objectives", checked = collapsed(), func = function() collapse(); ns.Refresh() end }
    return items
end

-- Lit when something in its menu is holding quests back.
local function moreOn()
    if ns.db.attention and ns.db.attentionOnly then return true end
    for _, kind in ipairs(KINDS) do
        if (not kind.task or ns.TASKS) and not ns.db[kind.key] then return true end
    end
    for _, chip in ipairs(Dock.panel.bar.chips) do
        if chip.pushed and chip.filter.get() then return true end
    end
    return false
end

-- The search's More has only what a narrow window pushed off.
local function moreFinders()
    local items = {}
    for _, chip in ipairs(Dock.panel.find.chips) do
        local filter = chip.filter
        if chip.pushed then
            items[#items + 1] = { text = filter.label, checked = filter.get(), func = function() Dock:Find(filter) end }
        end
    end
    return items
end
local function moreFindersOn()
    for _, chip in ipairs(Dock.panel.find.chips) do
        if chip.pushed and not chip.filter.adds and chip.filter.get() then return true end
    end
    return false
end

local function buildBar(panel, filters, down, flip, items, lit)
    local bar = CreateFrame("Frame", nil, panel)
    bar:SetPoint("TOPLEFT", panel.header, "BOTTOMLEFT", 0, -down)
    bar:SetPoint("TOPRIGHT", panel.header, "BOTTOMRIGHT", 0, -down)
    bar:SetHeight(BAR)
    local function add(filter)
        local chip = CreateFrame("Button", nil, bar)
        chip:SetHeight(BAR)
        chip.text = chip:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
        chip.dot = texture(chip, "ARTWORK", MEDIA .. "Dot")
        chip.dot:SetSize(6, 6)
        chip.dot:SetPoint("LEFT", 3, 0)
        chip.text:SetPoint("LEFT", chip.dot, "RIGHT", 3, 0)
        chip.filter = filter
        chip:SetScript("OnClick", function(self)
            if filter.open then return HC.Menu:Open(items(), self) end
            flip(filter)
        end)
        chip:SetScript("OnEnter", function(self)
            self.text:SetTextColor(1, 1, 1)
            if not ns.db.tooltips then return end
            GameTooltip:SetOwner(self, "ANCHOR_TOP")
            GameTooltip:SetText(filter.hint, 1, 1, 1)
            GameTooltip:Show()
        end)
        chip:SetScript("OnLeave", function() GameTooltip:Hide(); Dock:PaintBar(bar) end)
        return chip
    end
    bar.chips = {}
    for index, filter in ipairs(filters) do bar.chips[index] = add(filter) end
    bar.more = add({ text = "More", hint = "More filters", open = true, get = lit })
    return bar
end

-- The search box, which takes the filter bar's place while it's open.
local function buildSearch(panel)
    local box = CreateFrame("EditBox", nil, panel)
    box:SetPoint("TOPLEFT", panel.header, "BOTTOMLEFT", PAD - 3, -2)
    box:SetPoint("TOPRIGHT", panel.header, "BOTTOMRIGHT", 3 - PAD, -2)
    box:SetHeight(FIND)
    box:SetAutoFocus(false)
    box:SetMaxLetters(60)
    box:SetTextInsets(5, 5, 0, 0)
    box.back = texture(box, "BACKGROUND")
    box.back:SetAllPoints()
    box.back:SetVertexColor(0, 0, 0, 0.45)
    box.hint = box:CreateFontString(nil, "ARTWORK", "GameFontDisableSmall")
    box.hint:SetPoint("LEFT", 6, 0)
    box.hint:SetText("Search quests")
    box:SetScript("OnTextChanged", function(self)
        local text = self:GetText() or ""
        self.hint:SetShown(text == "")
        if not Dock.searching then return end
        Dock.typed = GetTime()
        ns.Quests:Search(text)
        Dock.offset = 0
        Dock:Queue()
    end)
    box:SetScript("OnEscapePressed", function() Dock:Search(false) end)
    box:SetScript("OnEnterPressed", function(self)
        if ns.Quests.words then self:ClearFocus() else Dock:Search(false) end
    end)
    -- Lit while it has the keyboard.
    box.line = texture(box, "BORDER")
    box.line:SetPoint("BOTTOMLEFT")
    box.line:SetPoint("BOTTOMRIGHT")
    box.line:SetHeight(1)
    box.line:Hide()
    -- A click anywhere else gives the keyboard back, so movement keys move.
    box:SetScript("OnEditFocusGained", function(self)
        self:RegisterEvent("GLOBAL_MOUSE_DOWN")
        local c = skin("Accent")
        self.line:SetVertexColor(c[1], c[2], c[3], 1)
        self.line:Show()
    end)
    box:SetScript("OnEditFocusLost", function(self) self:UnregisterEvent("GLOBAL_MOUSE_DOWN"); self.line:Hide() end)
    box:SetScript("OnEvent", function(self)
        if not self:IsMouseOver() and not panel.header.search:IsMouseOver() then self:ClearFocus() end
    end)
    box:Hide()
    return box
end

local function paintDot(chip)
    local on = chip.filter.get()
    -- A green light for on. Zygor's accent colour reads as a warning here.
    if on then
        chip.text:SetTextColor(0.9, 0.9, 0.9)
        chip.dot:SetVertexColor(0.3, 0.85, 0.35, 1)
    else
        chip.text:SetTextColor(0.55, 0.55, 0.55)
        chip.dot:SetVertexColor(0.32, 0.32, 0.32, 1)
    end
end

-- The filters sit on the left and the sort on the right. Filters that don't fit
-- a narrow Zygor window move into the More menu, which a search only has then.
function Dock:PaintBar(bar)
    bar = bar or self.panel.bar
    local x = PAD - 3
    local edge = (self.width or 0) - 3
    local chips, more = bar.chips, bar.more
    local spare = bar == self.panel.find
    local all = x
    local function paintChip(chip)
        setFont(chip.text, math.max(7, math.min(10, textSize() - 2)), false)
        chip.text:SetText(chip.filter.text)
        paintDot(chip)
        chip.width = math.ceil(chip.text:GetStringWidth() or 0) + 14
        chip:SetWidth(chip.width)
        chip:ClearAllPoints()
    end
    paintChip(more)
    for _, chip in ipairs(chips) do
        paintChip(chip)
        if chip.filter.right then
            chip:SetPoint("RIGHT", 3 - PAD, 0)
            edge = edge - chip.width - 6
        elseif applies(chip.filter) then
            all = all + chip.width + 2
        end
    end
    local full, fits = false, spare and all <= edge
    for _, chip in ipairs(chips) do
        if not applies(chip.filter) then
            chip.pushed = false
            chip:Hide()
        elseif not chip.filter.right then
            full = full or not fits and x + chip.width + 2 + more.width > edge
            chip.pushed = full
            chip:SetPoint("LEFT", x, 0)
            chip:SetShown(not full)
            if not full then x = x + chip.width + 2 end
        end
    end
    more:SetPoint("LEFT", x, 0)
    more:SetShown(not fits)
    paintDot(more)
end

local function build(parent)
    local panel = CreateFrame("Frame", "DovetailFrame", parent)
    panel:SetClampedToScreen(true)
    panel:SetMovable(true)
    panel:EnableMouse(true)
    panel:Hide()

    -- Behind Zygor's window, filling the notches its rounded corners leave.
    panel.tuck = CreateFrame("Frame", nil, panel)
    panel.tuck:SetPoint("BOTTOMLEFT", panel, "TOPLEFT")
    panel.tuck:SetPoint("BOTTOMRIGHT", panel, "TOPRIGHT")
    panel.tuck:SetHeight(TUCK)
    panel.tuck.fill = texture(panel.tuck, "BACKGROUND")
    panel.tuck.fill:SetAllPoints()

    panel.pulse = CreateFrame("Frame", nil, panel) -- drives the glows, only while there are any

    panel.back = texture(panel, "BACKGROUND")
    panel.back:SetPoint("TOPLEFT")
    panel.back:SetPoint("BOTTOMRIGHT", 0, CORNER)
    panel.cornerLeft = texture(panel, "BACKGROUND", MEDIA .. "Corner")
    panel.cornerLeft:SetSize(CORNER, CORNER)
    panel.cornerLeft:SetPoint("BOTTOMLEFT")
    panel.cornerRight = texture(panel, "BACKGROUND", MEDIA .. "Corner")
    panel.cornerRight:SetSize(CORNER, CORNER)
    panel.cornerRight:SetPoint("BOTTOMRIGHT")
    panel.cornerRight:SetTexCoord(1, 0, 0, 1)
    panel.foot = texture(panel, "BACKGROUND")
    panel.foot:SetPoint("BOTTOMLEFT", CORNER, 0)
    panel.foot:SetPoint("TOPRIGHT", panel, "BOTTOMRIGHT", -CORNER, CORNER)

    local header = CreateFrame("Button", nil, panel)
    header:SetPoint("TOPLEFT")
    header:SetPoint("TOPRIGHT")
    header:SetHeight(HEADER)
    header:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    -- Stops short of the rounded corners when the list is folded.
    header.back = texture(header, "BORDER")
    header.back:SetPoint("TOPLEFT")
    header.arrow = texture(header, "ARTWORK", MEDIA .. "Chevron")
    header.arrow:SetSize(14, 14)
    header.arrow:SetPoint("LEFT", PAD - 3, 0)
    header.label = header:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    header.label:SetPoint("LEFT", header.arrow, "RIGHT", 4, 0)
    header.count = header:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    header.gear = CreateFrame("Button", nil, header)
    header.gear:SetSize(14, 14)
    header.gear.icon = texture(header.gear, "ARTWORK", MEDIA .. "Gear")
    header.gear.icon:SetAllPoints()
    header.gear.icon:SetVertexColor(0.6, 0.6, 0.6)
    header.gear:SetScript("OnClick", function() HC.Settings:Show() end)
    header.gear:SetScript("OnEnter", function(self)
        local c = skin("Accent")
        self.icon:SetVertexColor(c[1], c[2], c[3])
        if not ns.db.tooltips then return end
        GameTooltip:SetOwner(self, "ANCHOR_TOP")
        GameTooltip:SetText("Settings", 1, 1, 1)
        GameTooltip:Show()
    end)
    header.gear:SetScript("OnLeave", function(self)
        self.icon:SetVertexColor(0.6, 0.6, 0.6)
        GameTooltip:Hide()
    end)
    -- Blizzard's own quest log icon, which has a lot of empty space around it.
    header.log = CreateFrame("Button", nil, header)
    header.log:SetSize(10, 14)
    header.log:SetPoint("RIGHT", header.gear, "LEFT", -8, 0)
    header.log.icon = texture(header.log, "ARTWORK")
    header.log.icon:SetSize(16, 20)
    header.log.icon:SetPoint("CENTER")
    header.log.icon:SetAtlas(LOG_ICON .. "Up")
    -- The secure button over it takes the click, except in combat.
    header.log:SetScript("OnClick", function() Dock:LogClick() end)
    header.log:SetScript("OnEnter", function() Dock:LogHover(true) end)
    header.log:SetScript("OnLeave", function()
        if not (ns.Clicks.log and ns.Clicks.log:IsShown()) then Dock:LogHover(false) end
    end)
    header.search = CreateFrame("Button", nil, header)
    header.search:SetSize(12, 14)
    header.search.icon = texture(header.search, "ARTWORK")
    header.search.icon:SetSize(12, 12)
    header.search.icon:SetPoint("CENTER")
    header.search.icon:SetAtlas("common-search-magnifyingglass")
    header.search:SetScript("OnClick", function() GameTooltip:Hide(); Dock:Search(not Dock.searching) end)
    header.search:SetScript("OnEnter", function(self)
        self.over = true
        Dock:PaintSearch()
        if not ns.db.tooltips then return end
        GameTooltip:SetOwner(self, "ANCHOR_TOP")
        GameTooltip:SetText(Dock.searching and "Close search" or "Search quests", 1, 1, 1)
        GameTooltip:Show()
    end)
    header.search:SetScript("OnLeave", function(self) self.over = false; Dock:PaintSearch(); GameTooltip:Hide() end)
    header:SetScript("OnClick", function(_, mouse)
        if mouse == "RightButton" then Dock:HeaderMenu() else Dock:Fold("all") end
    end)
    header:RegisterForDrag("LeftButton")
    header:SetScript("OnDragStart", function() Dock:StartMove() end)
    header:SetScript("OnDragStop", function() Dock:StopMove() end)
    header:SetScript("OnHide", function() Dock:StopMove() end)
    header:SetScript("OnEnter", function(self)
        self.label:SetTextColor(unpack(skin("Accent")))
        if not ns.db.tooltips then return end
        local Quests = ns.Quests
        local hidden = (Quests.total or 0) - Quests.count
        GameTooltip:SetOwner(self, "ANCHOR_TOP")
        GameTooltip:SetText(self.label:GetText() or "Quests", 1, 1, 1)
        GameTooltip:AddLine(("%d ready to hand in"):format(Quests.done or 0), 1, 0.82, 0)
        GameTooltip:AddLine(("%d shown"):format(Quests.count), 0.8, 0.8, 0.8)
        if hidden > 0 then GameTooltip:AddLine((Quests.words and "%d don't match" or "%d hidden by filters"):format(hidden), 0.6, 0.6, 0.6) end
        if ns.Alone() and not ns.db.locked then GameTooltip:AddLine("Drag to move", 0.5, 0.5, 0.5) end
        GameTooltip:Show()
    end)
    header:SetScript("OnLeave", function(self) self.label:SetTextColor(1, 1, 1); GameTooltip:Hide() end)
    panel.header = header

    panel.bar = buildBar(panel, FILTERS, 1, function(filter) filter.flip(); ns.Refresh() end, moreItems, moreOn)
    panel.search = buildSearch(panel)
    panel.find = buildBar(panel, FINDERS, FIND + 3, function(filter) Dock:Find(filter) end, moreFinders, moreFindersOn)
    panel.find:Hide()
    panel.none = panel:CreateFontString(nil, "ARTWORK", "GameFontDisableSmall")
    panel.none:SetText("No quests match")
    panel.none:Hide()

    local view = CreateFrame("ScrollFrame", nil, panel)
    view:SetPoint("BOTTOMRIGHT", 0, 4)
    view:EnableMouseWheel(true)
    view:SetScript("OnMouseWheel", function(_, delta) Dock:Wheel(delta) end)
    local child = CreateFrame("Frame", nil, view)
    child:SetSize(1, 1)
    view:SetScrollChild(child)
    panel.view, panel.child = view, child
    panel.thumb = texture(panel, "OVERLAY")
    panel.thumb:SetWidth(3)
    panel.thumb:SetColorTexture(0.4, 0.4, 0.4, 1)

    -- The edge furthest from Zygor drags to set the maximum height.
    local grip = CreateFrame("Frame", nil, panel)
    grip:SetHeight(GRIP)
    grip:EnableMouse(true)
    grip.line = texture(grip, "OVERLAY")
    grip.line:SetPoint("LEFT", CORNER, 0)
    grip.line:SetPoint("RIGHT", -CORNER, 0)
    grip.line:SetHeight(2)
    grip.line:Hide()
    -- Diagonal lines in the outer corner say so.
    grip.corner = CreateFrame("Frame", nil, grip)
    grip.corner:SetSize(11, 11)
    grip.corner:EnableMouse(true)
    grip.corner.lines = texture(grip.corner, "OVERLAY", MEDIA .. "Grip")
    grip.corner.lines:SetAllPoints()
    grip.corner.lines:SetVertexColor(0.6, 0.6, 0.6)
    local function light(on)
        local c = on and skin("Accent") or { 0.6, 0.6, 0.6 }
        grip.line:SetVertexColor(c[1], c[2], c[3], 1)
        grip.line:SetShown(on)
        grip.corner.lines:SetVertexColor(c[1], c[2], c[3])
    end
    local function release(self)
        local dragged = grip.from and grip.moved
        grip.from = nil
        Dock:StopWidth()
        -- Back to the quests' own height, with the new one as its limit.
        if dragged then Dock:Fit(Dock:Folded()); Dock:Scroll(Dock.offset) end
        self:SetScript("OnUpdate", nil)
        light(false)
    end
    for _, handle in ipairs({ grip, grip.corner }) do
        handle:SetScript("OnEnter", function() light(true) end)
        handle:SetScript("OnLeave", function() if not grip.from then light(false) end end)
        handle:SetScript("OnMouseDown", function(self, mouse)
            if mouse ~= "LeftButton" then return end
            grip.from, grip.height, grip.moved = select(2, GetCursorPosition()), panel:GetHeight(), false
            grip.base = Dock:InnerEdge()
            -- A sideways drag wobbles: the corner wants a clearer move up or down.
            grip.slack = self == grip.corner and 8 or 3
            if self == grip.corner then Dock:StartWidth() end
            self:SetScript("OnUpdate", function() Dock:Drag() end)
        end)
        handle:SetScript("OnMouseUp", release)
        handle:SetScript("OnHide", release)
    end
    panel.grip = grip

    -- Zygor's window was hidden and came back: text measured while hidden may
    -- be wrong, so lay the list out again.
    panel:SetScript("OnShow", function() Dock:Queue() end)
    Dock.panel = panel
    return panel
end

local function paint(folded, below)
    local panel, alpha = Dock.panel, opacity()
    local step, bar = skin("StepBackdropColor"), skin("SystemBarBackdropColor")
    local foot = folded and bar or step
    panel.back:SetVertexColor(foot[1], foot[2], foot[3], alpha)
    panel.foot:SetVertexColor(foot[1], foot[2], foot[3], alpha)
    panel.cornerLeft:SetVertexColor(foot[1], foot[2], foot[3], alpha)
    panel.cornerRight:SetVertexColor(foot[1], foot[2], foot[3], alpha)
    panel.header.back:SetVertexColor(bar[1], bar[2], bar[3], alpha)
    panel.header.back:SetPoint("BOTTOMRIGHT", 0, 0)
    panel.header.back:SetShown(not folded)
    panel.tuck.fill:SetVertexColor(bar[1], bar[2], bar[3], 1)
    -- See-through windows would show the tucked strip as a darker band.
    panel.tuck:SetShown(below and ns.db.gap == 0 and alpha >= 1)
    panel.header.arrow:SetRotation(folded and math.pi / 2 or 0)
    setFont(panel.header.label, textSize(), true)
    setFont(panel.header.count, textSize(), false)
    setFont(panel.search, math.max(8, textSize() - 1), false)
    setFont(panel.search.hint, math.max(8, textSize() - 1), false)
    setFont(panel.none, math.max(7, textSize() - 1), false)
end

-- ── Rows ──────────────────────────────────────────────────────────────────

local function rewardLines(quest)
    local rewards, picks = ns.Quests:Rewards(quest.id)
    -- Still loading: the ticker draws the tooltip again once it's here.
    if not rewards then Dock.awaiting = quest.id; return end
    if #rewards > 0 then GameTooltip:AddLine(_G.QUEST_REWARDS or "Rewards", 1, 0.82, 0) end
    for _, text in ipairs(rewards) do GameTooltip:AddLine(text, 1, 1, 1) end
    if #picks > 0 then GameTooltip:AddLine("Choose one", 1, 0.82, 0) end
    for _, text in ipairs(picks) do GameTooltip:AddLine(text, 1, 1, 1) end
end

local function partyLines(quest)
    local lines = ns.Party:Tooltip(quest, ns.Quests:Party(quest.id))
    if #lines > 0 then GameTooltip:AddLine("Party progress", 1, 0.82, 0) end
    for _, line in ipairs(lines) do GameTooltip:AddLine(line.text, line.r, line.g, line.b, true) end
end

local function tooltip(quest)
    Dock.awaiting = nil
    if not ns.db.tooltips then return end
    local panel, owner = Dock.panel, nil
    for i = 1, Dock.used do
        local row = Dock.rows[i]
        if row.isTitle and row.quest.id == quest.id and row.y >= Dock.offset - 2 then owner = row end
    end
    local left = (panel:GetLeft() or 0) * panel:GetEffectiveScale()
    GameTooltip:SetOwner(owner or panel,
        left > UIParent:GetWidth() * UIParent:GetEffectiveScale() / 2 and "ANCHOR_LEFT" or "ANCHOR_RIGHT")
    GameTooltip:SetText(quest.title, 1, 0.82, 0)
    if quest.finished then GameTooltip:AddLine("Completed", 0.4, 0.85, 0.4) end
    local index = C_QuestLog.GetLogIndexForQuestID(quest.id)
    local _, summary = nil, nil
    if index and GetQuestLogQuestText then _, summary = GetQuestLogQuestText(index) end
    if quest.task then summary = nil end
    if summary and summary ~= "" then GameTooltip:AddLine(summary, 0.9, 0.9, 0.9, true) end
    for _, obj in ipairs(quest.objectives) do
        -- The seconds only run in the list.
        if not obj.timer then
            local c = STATE[obj.state]
            GameTooltip:AddLine("- " .. obj.text, c[1], c[2], c[3], true)
        end
    end
    if ns.db.partyProgress ~= "off" then partyLines(quest) end
    if ns.db.tooltipRewards then rewardLines(quest) end
    if quest.task and not quest.opens or quest.found and ns.db.wowhead then
        GameTooltip:AddLine("Right-click for options", 0.5, 0.5, 0.5)
    elseif quest.offer and not ns.db.hideBlizzard then
        GameTooltip:AddLine("Click it in Blizzard's list", 0.5, 0.5, 0.5)
    elseif quest.opens then
        local log, place = ns.db.rightClick == "log", quest.task and "the map" or "the quest log"
        GameTooltip:AddLine("Right-click for " .. (log and place or "options"), 0.5, 0.5, 0.5)
        GameTooltip:AddLine("Shift-right-click for " .. (log and "options" or "the quest log"), 0.5, 0.5, 0.5)
    end
    if quest.attention and ns.db.hideClick ~= "off" then
        GameTooltip:AddLine((ns.db.hideClick == "alt" and "Alt" or "Ctrl") .. "-click to hide", 0.5, 0.5, 0.5)
    end
    GameTooltip:Show()
end

-- A quest's rows light up together and share one tooltip.
local function highlight()
    for i = 1, Dock.used do
        local row = Dock.rows[i]
        if row.quest then row.hover:SetShown(row.quest.id == Dock.hovered) end
    end
end

local function hoveredQuest()
    if not Dock.hovered then return nil end
    for i = 1, Dock.used do
        local quest = Dock.rows[i].quest
        if quest and quest.id == Dock.hovered then return quest end
    end
end

-- The visible part of a quest's rows, in screen units.
function Dock:Area(questID)
    local top, bottom
    if not self.active or not self.panel:IsVisible() or self:Folded() then return nil end
    for i = 1, self.used do
        local row = self.rows[i]
        if row.quest and row.quest.id == questID then
            top = top or row.y
            bottom = row.y + row.height
        end
    end
    local view = self.panel.view
    local left, edge = view:GetLeft(), view:GetTop()
    if not top or not left or not edge then return nil end
    top = math.max(top - self.offset, 0)
    bottom = math.min(bottom - self.offset, self.viewHeight or 0)
    if bottom - top < 2 then return nil end
    local scale = self.panel:GetEffectiveScale() / UIParent:GetEffectiveScale()
    return { x = left * scale, top = (edge - top) * scale, width = self.width * scale, height = (bottom - top) * scale }
end

-- Where a quest's icon and fold arrow are, in screen units, if fully in sight.
-- They sit above the click layer for their own left-clicks, so each needs a
-- secure button of its own for right-click to open the log.
function Dock:Spots(questID)
    local spots, view = {}, self.panel.view
    local high, low = view:GetTop(), view:GetBottom()
    for i = 1, self.used do
        local row = self.rows[i]
        if row.isTitle and row.quest.id == questID and high and low then
            local scale = self.panel:GetEffectiveScale() / UIParent:GetEffectiveScale()
            for _, name in ipairs({ "icon", "fold" }) do
                local part = row[name]
                local x, top = part:GetLeft(), part:GetTop()
                if part:IsShown() and x and top and top <= high + 1 and top - part:GetHeight() >= low - 1 then
                    spots[name] = { x = x * scale, top = top * scale, part = part,
                        width = part:GetWidth() * scale, height = part:GetHeight() * scale }
                end
            end
        end
    end
    return spots
end

function Dock:Cover()
    local quest = hoveredQuest()
    ns.Clicks:Cover(quest, quest and self:Area(quest.id), self.panel:GetFrameStrata(), self.panel:GetFrameLevel() + COVER,
        quest and self:Spots(quest.id))
end

function Dock:Hover(questID)
    if self.hovered == questID then return end
    self.hovered = questID
    highlight()
    local quest = hoveredQuest()
    if quest then tooltip(quest) end
    self:Cover()
end

-- Showing the click layer takes the pointer off the row under it; that isn't
-- leaving the quest. The layer itself passes certain.
function Dock:Unhover(certain)
    if not self.hovered then return end
    if not certain and ns.Clicks:Shown() and ns.Clicks.button:IsMouseOver() then return end
    self.hovered = nil
    highlight()
    GameTooltip:Hide()
    ns.Clicks:Hide()
end

local function notInCombat()
    if InCombatLockdown() and UIErrorsFrame then
        UIErrorsFrame:AddMessage(_G.ERR_NOT_IN_COMBAT or "You can't do that while in combat", 1, 0.3, 0.3)
    end
end

-- ── Quest log button ──────────────────────────────────────────────────────

function Dock:LogHover(on)
    local button = self.panel.header.log
    if on == (self.overLog or false) then return on and self:CheckLog() end
    self.overLog = on
    button.icon:SetAtlas(LOG_ICON .. (on and "Mouseover" or "Up"))
    if on and ns.db.tooltips then
        GameTooltip:SetOwner(button, "ANCHOR_TOP")
        GameTooltip:SetText("Open quest log", 1, 1, 1)
        if self.fighting then GameTooltip:AddLine("Not in combat", 0.6, 0.6, 0.6) end
        GameTooltip:Show()
    elseif not on then
        GameTooltip:Hide()
    end
    self:CheckLog()
end

function Dock:LogClick() notInCombat() end

-- Dims it in combat, and keeps the secure button on it only while it's wanted.
function Dock:CheckLog()
    if not self.panel then return end
    local button = self.panel.header.log
    button:SetAlpha(self.fighting and 0.35 or 1)
    local x, top = button:GetLeft(), button:GetTop()
    if not self.overLog or self.fighting or not button:IsVisible() or not x or not top then
        return ns.Clicks:HideLog()
    end
    local scale = self.panel:GetEffectiveScale() / UIParent:GetEffectiveScale()
    ns.Clicks:CoverLog({ x = x * scale, top = top * scale, width = button:GetWidth() * scale, height = button:GetHeight() * scale },
        self.panel:GetFrameStrata(), self.panel:GetFrameLevel() + COVER)
end

-- Hides a quest that needs attention if the click asks for that. True if so.
function Dock:HideClick(quest)
    if not quest.attention or not ns.Clicks:Hiding() then return false end
    self:Unhover(true)
    ns.Quests:Hide(quest.id, quest.title)
    return true
end

-- Clicks that need no help from Blizzard's buttons (see Clicks.lua), and the
-- ones that would but can't have it in combat.
function Dock:Click(quest, mouse)
    if mouse == "RightButton" then
        local shift = IsShiftKeyDown and IsShiftKeyDown() and true or false
        if not (quest.inLog or quest.task) then return (quest.attention or quest.found and ns.db.wowhead) and self:QuestMenu(quest) end
        if not quest.opens or (ns.db.rightClick == "menu") ~= shift then return self:QuestMenu(quest) end
        if InCombatLockdown() then return notInCombat() end
        -- The click layer wasn't there to open the log: never do nothing.
        return self:QuestMenu(quest)
    end
    if self:HideClick(quest) then return end
    if quest.starter then return notInCombat() end
    if not (quest.inLog or quest.task) then return end
    if IsModifiedClick and IsModifiedClick("CHATLINK") and ns.Quests:Link(quest.id) then return end
    if IsModifiedClick and IsModifiedClick("QUESTWATCHTOGGLE") then
        if quest.task == "bonus" then return end
        return ns.Quests:SetWatched(quest.id, not quest.watched)
    end
    local action = ns.db.leftClick
    if quest.ready or action == "log" and quest.opens then return notInCombat() end
    if action == "fold" then self:Fold(quest.id) else ns.Quests:ToggleFocus(quest.id) end
end

local function rowClick(row, mouse)
    if row.group then return Dock:Fold("z:" .. row.group) end
    if row.quest then Dock:Click(row.quest, mouse) end
end

local function enter(row)
    if row.quest then Dock:Hover(row.quest.id) else row.hover:Show() end
end

local function leave(row)
    if row.quest then Dock:Unhover() else row.hover:Hide() end
end

-- ── Quest icons ───────────────────────────────────────────────────────────

local function atlas(name)
    return C_Texture and C_Texture.GetAtlasInfo and C_Texture.GetAtlasInfo(name)
end

local function buildIcon(row)
    local icon = CreateFrame("Button", nil, row)
    icon:SetPoint("TOPLEFT", 5, -2)
    icon:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    icon.disc = icon:CreateTexture(nil, "ARTWORK", nil, 0)
    icon.disc:SetPoint("CENTER")
    icon.mark = icon:CreateTexture(nil, "ARTWORK", nil, 1)
    icon.mark:SetPoint("CENTER")
    icon.glow = icon:CreateTexture(nil, "OVERLAY")
    icon.glow:SetPoint("CENTER")
    icon.glow:SetBlendMode("ADD")
    icon.glow:Hide()
    icon:SetScript("OnClick", function(_, mouse)
        if mouse == "RightButton" then return Dock:Click(row.quest, mouse) end
        if not Dock:HideClick(row.quest) then ns.Quests:ToggleFocus(row.quest.id) end
    end)
    icon:SetScript("OnEnter", function(self) self.glow:Show(); enter(row) end)
    icon:SetScript("OnLeave", function(self) self.glow:Hide(); leave(row) end)
    return icon
end

-- The centre of a world quest's or bonus objective's disc, as on the map.
local function taskMark(quest)
    if quest.task == "bonus" then return "Bonus-Objective-Star" end
    local info = C_QuestLog.GetQuestTagInfo and C_QuestLog.GetQuestTagInfo(quest.id)
    local pick = QuestUtil and QuestUtil.GetWorldQuestAtlasInfo
    return info and pick and pick(quest.id, info, false) or "Worldquest-icon"
end

-- The game's own quest discs: "?" ready, "..." in progress, brighter when
-- focused, and a plain "!" for a quest not taken yet, or a tick for a completed one.
local function paintIcon(row, quest, focused, size)
    local icon = row.icon
    icon:SetSize(size, size)
    icon:EnableMouse(quest.inLog or quest.task and true or false)
    if quest.finished then
        icon.disc:Hide()
        icon.mark:SetTexCoord(0, 1, 0, 1)
        icon.mark:SetTexture(TICK)
        icon.mark:SetSize(size * 0.8, size * 0.8)
        icon.glow:SetTexture(nil)
        return icon:Show()
    end
    local new = quest.offer or quest.starter or quest.found
    local disc = focused and "UI-QuestPoi-QuestNumber-SuperTracked" or "UI-QuestPoi-QuestNumber"
    local mark = quest.task and taskMark(quest) or quest.complete and "UI-QuestIcon-TurnIn-Normal"
        or focused and "Quest-In-Progress-Icon-Brown" or "Quest-In-Progress-Icon-yellow"
    local plate, shape = atlas(disc), atlas(mark)
    if not new and plate and shape and (plate.width or 0) > 0 then
        -- Blizzard's art overhangs its 20 px button, so scale from that.
        local scale = size / 20
        -- World quest art comes in several sizes: keep it inside the disc.
        local fit = quest.task and math.min(scale, size * 0.8 / math.max(shape.width, shape.height, 1)) or scale
        icon.disc:SetSize(plate.width * scale, plate.height * scale)
        icon.glow:SetSize(plate.width * scale, plate.height * scale)
        icon.disc:SetAtlas(disc)
        icon.disc:Show()
        icon.mark:SetAtlas(mark)
        icon.mark:SetSize(shape.width * fit, shape.height * fit)
        icon.glow:SetAtlas("UI-QuestPoi-InnerGlow")
    else
        icon.disc:Hide()
        icon.mark:SetTexCoord(0, 1, 0, 1)
        icon.mark:SetTexture("Interface\\GossipFrame\\" .. (new and "AvailableQuestIcon" or "ActiveQuestIcon"))
        icon.mark:SetSize(size, size)
        icon.glow:SetTexture(nil)
    end
    icon:Show()
end

local function acquire()
    Dock.used = Dock.used + 1
    local row = Dock.rows[Dock.used]
    if not row then
        row = CreateFrame("Button", nil, Dock.panel.child)
        row:RegisterForClicks("LeftButtonUp", "RightButtonUp")
        row.hover = texture(row, "BACKGROUND")
        row.hover:SetAllPoints()
        row.hover:SetVertexColor(1, 1, 1, 0.06)
        row.hover:Hide()
        row.guide = texture(row, "BACKGROUND")
        row.guide:SetAllPoints()
        row.flash = texture(row, "BORDER")
        row.flash:SetAllPoints()
        row.flash:SetBlendMode("ADD")
        row.track = texture(row, "ARTWORK")
        row.track:SetHeight(BARLINE)
        row.track:SetVertexColor(1, 1, 1, 0.12)
        row.fill = texture(row, "OVERLAY")
        row.fill:SetPoint("TOPLEFT", row.track)
        row.fill:SetHeight(BARLINE)
        row.focus = texture(row, "ARTWORK")
        row.focus:SetPoint("TOPLEFT", 0, -1)
        row.focus:SetPoint("BOTTOMLEFT", 0, 1)
        row.focus:SetWidth(3)
        row.text = row:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
        row.text:SetJustifyH("LEFT")
        row.text:SetJustifyV("TOP")
        row.yards = row:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
        row.yards:SetJustifyH("RIGHT")
        row.yards:SetWordWrap(false)
        row.yards:SetTextColor(0.6, 0.6, 0.6)
        row.dots = {}
        for i = 1, 4 do row.dots[i] = texture(row, "ARTWORK", MEDIA .. "Dot") end
        row.fold = CreateFrame("Button", nil, row)
        row.fold:SetSize(16, 16)
        row.fold:SetPoint("TOPRIGHT", -4, 0)
        row.fold.arrow = texture(row.fold, "ARTWORK", MEDIA .. "Chevron")
        row.fold.arrow:SetSize(12, 12)
        row.fold.arrow:SetPoint("CENTER")
        row.fold.arrow:SetVertexColor(0.55, 0.55, 0.55)
        row.fold:SetScript("OnClick", function()
            if row.quest and Dock:HideClick(row.quest) then return end
            Dock:Fold(row.group and ("z:" .. row.group) or row.quest.id)
        end)
        row:SetScript("OnClick", rowClick)
        row:SetScript("OnEnter", enter)
        row:SetScript("OnLeave", leave)
        row.fold:SetScript("OnEnter", function() enter(row) end)
        row.fold:SetScript("OnLeave", function() leave(row) end)
        row.icon = buildIcon(row)
        Dock.rows[Dock.used] = row
    end
    row.quest, row.group, row.isTitle, row.glow = nil, nil, false, nil
    local level = Dock.panel:GetFrameLevel() + SMALL
    row.fold:SetFrameLevel(level)
    row.icon:SetFrameLevel(level)
    row.icon:Hide()
    row.hover:Hide()
    row.focus:Hide()
    row.guide:Hide()
    row.flash:Hide()
    row.track:Hide()
    row.fill:Hide()
    row.yards:Hide()
    row.fold:Hide()
    row.text:SetWordWrap(true)
    row.text:SetAlpha(1)
    for _, dot in ipairs(row.dots) do dot:Hide() end
    return row
end

-- icon: the size of the quest icon this row has to fit, if it has one.
-- yards: whether it has a distance. Its space never changes, so a title doesn't
-- rewrap as the player walks.
-- dots: how many party dots to leave room for.
local DOT, STEP = 7, 9
local function place(row, text, indent, y, size, bold, foldable, folded, icon, yards, dots)
    local width = Dock.width
    local top, right = -math.max(2, icon and math.floor((icon + 4 - size) / 2) or 0), foldable and 24 or PAD
    setFont(row.text, size, bold)
    row.text:ClearAllPoints()
    row.text:SetPoint("TOPLEFT", indent, top)
    if yards then
        right = 24 -- in one column, arrow or not
        setFont(row.yards, math.max(7, size - 1), false)
        row.yards:ClearAllPoints()
        row.yards:SetPoint("TOPRIGHT", -right, top - 1)
        row.yards:SetWidth(size * 4)
        row.yards:Show()
        right = right + size * 4 + 4
    end
    if dots then
        right = math.max(right, 24)
        for i = 1, dots do
            row.dots[i]:ClearAllPoints()
            row.dots[i]:SetPoint("TOPRIGHT", -right - (dots - i) * STEP, top - math.max(0, math.floor((size - DOT) / 2)) - 1)
        end
        right = right + dots * STEP + 3
    end
    row.text:SetWidth(math.max(20, width - indent - right))
    row.text:SetText(text)
    local height = math.ceil(math.max(row.text:GetStringHeight() or 0, size)) + 4
    if icon then height = math.max(height + 1, icon + 4) end
    row.y, row.height = y, height
    row:ClearAllPoints()
    row:SetPoint("TOPLEFT", 0, -y)
    row:SetSize(width, height)
    row.fold:SetShown(foldable)
    row.fold.arrow:SetRotation(folded and math.pi / 2 or 0)
    row:Show()
    return y + height
end

-- As Blizzard's list does it: by the quest's own difficulty, ready or not.
-- Green for ready would pass for an easy quest.
local function titleColour(quest)
    if quest.finished then return 0.6, 0.6, 0.6 end
    if ns.db.difficultyColour and not quest.task then
        local rate = C_PlayerInfo and C_PlayerInfo.GetContentDifficultyQuestForPlayer
        local c
        if quest.inLog and rate and GetDifficultyColor then
            c = GetDifficultyColor(rate(quest.id))
        elseif quest.level > 0 and GetQuestDifficultyColor then
            c = GetQuestDifficultyColor(quest.level)
        end
        if c then return c.r, c.g, c.b end
    end
    return 1, 0.82, 0
end

local function objectiveColour(obj)
    local c = STATE[obj.state]
    if obj.state == "open" and ns.db.progressColour and (obj.progress or 0) > 0 then
        local p = obj.progress
        return 1 - 0.5 * p, 0.65 + 0.2 * p, 0.3
    end
    return c[1], c[2], c[3]
end

-- A thin bar under an objective with something to count. Returns where the next row goes.
local function addBar(row, obj, indent, y)
    if not ns.db.progressBars or obj.state ~= "open" or (obj.need or 0) <= 1 then return y end
    local width, c = math.max(20, Dock.width - indent - PAD), skin("Accent")
    row.track:ClearAllPoints()
    row.track:SetPoint("BOTTOMLEFT", indent, 2)
    row.track:SetWidth(width)
    row.track:Show()
    local filled = width * math.max(0, math.min(1, obj.progress or 0))
    if filled > 0 then
        row.fill:SetWidth(filled)
        row.fill:SetVertexColor(c[1], c[2], c[3], 0.9)
        row.fill:Show()
    end
    row.height = row.height + BARLINE + 2
    row:SetHeight(row.height)
    return y + BARLINE + 2
end

local function markGuide(row, quest)
    if not (quest.guide and ns.db.guideMark) then return end
    local c = skin("Accent")
    row.guide:SetVertexColor(c[1], c[2], c[3], 0.14)
    row.guide:Show()
end

-- One per person in party order: filled when they're done, a ring while they're
-- on it, and faint grey if they don't have it.
local function paintDots(row, known)
    for i, person in ipairs(known.list) do
        local dot = row.dots[i]
        local on = person.on or person.handed
        local c = on and person.class and RAID_CLASS_COLORS and RAID_CLASS_COLORS[person.class]
        dot:SetTexture(MEDIA .. (person.on and not person.ready and "Ring" or "Dot"))
        dot:SetSize(DOT, DOT)
        dot:SetVertexColor(c and c.r or 0.6, c and c.g or 0.6, c and c.b or 0.6, not on and 0.3 or person.stale and 0.55 or 1)
        dot:Show()
    end
end

-- One line about the party, never wrapped. Shorter is for when it doesn't fit.
local function partyRow(quest, text, shorter, stale, indent, y, size)
    local row = acquire()
    row.quest = quest
    row.text:SetWordWrap(false)
    local room, wide = Dock.width - indent - PAD, row.text.GetUnboundedStringWidth or row.text.GetStringWidth
    y = place(row, text, indent, y, size, false, false)
    if shorter and wide(row.text) > room then row.text:SetText(shorter) end
    row.text:SetTextColor(0.65, 0.65, 0.65)
    row.text:SetAlpha(stale and 0.6 or 1)
    markGuide(row, quest)
    return y
end

local function paintYards(row)
    local yards = ns.Quests.Yards(row.quest.id)
    local text = not yards and "" or yards >= 1000 and ("%.1fk yd"):format(yards / 1000) or ("%d yd"):format(yards)
    if row.yards:GetText() ~= text then row.yards:SetText(text) end
end

-- Follows the player, for the titles in sight. The order waits, as ever.
function Dock:PaintYards()
    if not ns.db.showDistance or self:Folded() then return end
    for i = 1, self.used do
        local row = self.rows[i]
        if row.isTitle and row.y + row.height > self.offset and row.y < self.offset + (self.viewHeight or 0) then paintYards(row) end
    end
end

-- ── Finishing things ──────────────────────────────────────────────────────

-- When each quest's glow began: { all = time, [objective] = time }. Kept by
-- quest, not by row, because finishing something redraws the list.
local glows, GLOW, RISE = {}, 1.5, 0.15

local function pulse(frame)
    local now, left = GetTime(), false
    for questID, glow in pairs(glows) do
        for part, at in pairs(glow) do
            if now - at >= GLOW then glow[part] = nil else left = true end
        end
        if not next(glow) then glows[questID] = nil end
    end
    for i = 1, Dock.used do
        local row = Dock.rows[i]
        local age = row.glow and now - row.glow
        if age and age < GLOW then
            row.flash:SetAlpha(age < RISE and age / RISE or 1 - (age - RISE) / (GLOW - RISE))
        elseif age then
            row.glow = nil
            row.flash:Hide()
        end
    end
    if not left then frame:SetScript("OnUpdate", nil) end
end

local function startGlow(row, at)
    if not at then return end
    local c = skin("Accent")
    row.glow = math.max(row.glow or 0, at)
    row.flash:SetVertexColor(c[1], c[2], c[3], 0.55)
    row.flash:SetAlpha(0)
    row.flash:Show()
end

-- A finished quest lights all its rows, and a finished objective lights its
-- own, or the title if that row isn't drawn.
local function glowTitle(row, quest, shut)
    local glow = glows[quest.id]
    if not glow then return end
    startGlow(row, glow.all)
    for index, at in pairs(glow) do
        local drawn = index == "all"
        for _, obj in ipairs(quest.objectives) do drawn = drawn or not shut and obj.index == index end
        if not drawn then startGlow(row, at) end
    end
end

local SOUNDS = { quests = "IG_QUEST_LIST_COMPLETE", all = "UI_QUEST_ROLLING_FORWARD_01" }
local played = {}

-- kind: "quests" for a whole quest, "all" for an objective. One a second at most.
function Dock:Sound(kind)
    local now, sound = GetTime(), SOUNDKIT and SOUNDKIT[SOUNDS[kind]]
    if not sound or played[kind] and math.abs(now - played[kind]) < 1 then return end
    played[kind] = now
    PlaySound(sound)
end

function Dock:Celebrate(finished)
    local quest = false
    for _, item in ipairs(finished) do
        quest = quest or not item.index
        if ns.db.completeFlash then
            glows[item.id] = glows[item.id] or {}
            glows[item.id][item.index or "all"] = GetTime()
            self.panel.pulse:SetScript("OnUpdate", pulse)
        end
    end
    if #finished == 0 or ns.db.completeSound == "off" then return end
    if quest then self:Sound("quests") elseif ns.db.completeSound == "all" then self:Sound("all") end
end

-- Whether a quest's objectives are folded away. With objectives collapsed,
-- char.opened holds only what the player changed: true opened, false closed.
local function isShut(quest)
    local char = ns.Char()
    if ns.Quests.words and quest.hit then return false end
    if not ns.db.collapseObjectives then return char.folded[quest.id] end
    local open = char.opened[quest.id]
    if open == nil then open = ns.db.openStarted and quest.started end
    return not open
end

function Dock:Layout(quests)
    local folded, focus = ns.Char().folded, ns.Quests:Focused()
    local size, y, group = textSize(), 0, nil
    local icon = ns.db.icons and ns.db.iconSize or nil
    local indent = icon and icon + 11 or PAD
    self.used, self.timers = 0, {}
    -- With objectives collapsed, a quest's arrow opens just that one. Turning
    -- the setting off forgets which were open.
    local collapse, char = ns.db.collapseObjectives, ns.Char()
    -- A search opens every zone, without changing which are folded.
    local function zoneShut(name) return not ns.Quests.words and folded["z:" .. name] end
    if not collapse and next(char.opened) then char.opened = {} end
    local counts = {}
    for _, quest in ipairs(quests) do
        if quest.group then counts[quest.group] = (counts[quest.group] or 0) + 1 end
    end
    for _, quest in ipairs(quests) do
        if quest.group and quest.group ~= group then
            group = quest.group
            local shut = zoneShut(group)
            local row = acquire()
            row.group = group
            y = place(row, shut and ("%s (%d)"):format(group, counts[group]) or group, PAD, y + (y > 0 and 4 or 0), size, true, not ns.Quests.words, shut)
            row.text:SetTextColor(0.9, 0.9, 0.9)
        end
        if not (quest.group and zoneShut(quest.group)) then
            local row = acquire()
            row.quest, row.isTitle = quest, true
            local text = quest.title .. (quest.tag and quest.tag ~= "" and (" " .. quest.tag) or "")
            if ns.db.showLevel and quest.level > 0 then text = ("[%d] %s"):format(quest.level, text) end
            if quest.finished and not icon then text = ("|T%s:0|t %s"):format(TICK, text) end
            local shut = isShut(quest)
            local party = ns.Party:For(quest)
            local dots = party and ns.db.partyDots
            local lines = party and ns.Party:Lines(quest, focus)
            y = place(row, text, indent, y, size, false, #quest.objectives > 0 and not (ns.Quests.words and quest.hit), shut, icon, ns.db.showDistance, dots and #party.list)
            if dots then paintDots(row, party) end
            row.text:SetTextColor(titleColour(quest))
            if ns.db.showDistance then paintYards(row) end
            glowTitle(row, quest, shut)
            markGuide(row, quest)
            if icon then
                paintIcon(row, quest, focus == quest.id, icon)
            elseif focus == quest.id then
                local c = skin("Accent")
                row.focus:SetVertexColor(c[1], c[2], c[3], 1)
                row.focus:Show()
            end
            for _, obj in ipairs(quest.objectives) do
                -- A clock still shows when it was the setting that collapsed it.
                if not shut or collapse and obj.timer then
                    row = acquire()
                    row.quest = quest
                    local inset, glow = icon and indent or PAD + 8, glows[quest.id]
                    y = place(row, obj.timer and obj.text or "- " .. obj.text, inset, y, math.max(7, size - 1), false, false)
                    y = addBar(row, obj, inset, y)
                    row.text:SetTextColor(objectiveColour(obj))
                    if glow then
                        startGlow(row, glow.all)
                        startGlow(row, obj.index and glow[obj.index])
                    end
                    if obj.timer then self.timers[quest.id] = row end
                    markGuide(row, quest)
                    if lines and obj.index then
                        local said, shorter, stale = ns.Party:Line(party, obj)
                        if said then y = partyRow(quest, said, shorter, stale, inset + 8, y, math.max(7, size - 2)) end
                    end
                end
            end
            if party and quest.complete and not shut then
                local said, shorter, stale = ns.Party:Waiting(party)
                if said and not ns.db.partyWaiting then
                    said = nil
                elseif not said and lines and ns.db.partyDone then
                    said, shorter, stale = ns.Party:Finished(party)
                end
                if said then y = partyRow(quest, said, shorter, stale, icon and indent or PAD + 8, y, math.max(7, size - 1)) end
            end
        end
    end
    for i = self.used + 1, #self.rows do self.rows[i]:Hide() end
    self.panel.child:SetSize(self.width, math.max(1, y))
    self.content = y
    if self.hovered and not hoveredQuest() then self:Unhover(true) end
    highlight()
end

-- Runs the clocks without laying the list out again.
function Dock:PaintTimers(needs)
    for questID, row in pairs(self.timers or {}) do
        local left = needs[questID] and needs[questID].timer or ns.Quests.TaskSeconds(questID)
        if left then
            row.text:SetText(ns.Quests.TimeLeft(left))
            row.text:SetTextColor(unpack(left < 60 and STATE.urgent or left < 900 and STATE.alert or row.quest.task and STATE.open or STATE.alert))
        end
    end
end

function Dock:Wheel(delta)
    self:Scroll(self.offset - delta * 36)
end

function Dock:Scroll(offset)
    local panel = self.panel
    local range = math.max(0, (self.content or 0) - (self.viewHeight or 0))
    self.offset = math.max(0, math.min(range, offset))
    panel.view:SetVerticalScroll(self.offset)
    local show = range > 0 and not self:Folded()
    panel.thumb:SetShown(show)
    if show then
        local height = math.max(16, self.viewHeight * self.viewHeight / self.content)
        panel.thumb:SetHeight(height)
        panel.thumb:ClearAllPoints()
        panel.thumb:SetPoint("TOPRIGHT", panel.view, "TOPRIGHT", 0,
            -(self.viewHeight - height) * self.offset / range)
    end
    self:PlaceItems()
end

-- Everything placed by screen position: item buttons, the click layer and
-- Blizzard's pop-ups.
function Dock:Popups()
    ns.Clicks:Popups(function(questID) return self:Area(questID) end,
        self.panel:GetFrameStrata(), self.panel:GetFrameLevel() + COVER)
end

function Dock:Clear()
    self:Unhover(true)
    ns.Items:Place({}, self.panel)
    self:Popups()
end

-- Title rows whose top is inside the visible part of the list.
function Dock:PlaceItems()
    local rows = {}
    if not self:Folded() then
        for i = 1, self.used do
            local row = self.rows[i]
            if row.isTitle then
                local y = row.y
                if y >= self.offset - 2 and y < self.offset + (self.viewHeight or 0) - 8 then rows[#rows + 1] = row end
            end
        end
    end
    ns.Items:Place(rows, self.panel)
    self:Popups()
    if self.hovered then self:Cover() end
end

-- ── Docking ───────────────────────────────────────────────────────────────

-- Free space under and over Zygor's window, in that window's own units.
local function space(frame)
    local bottom, top = frame:GetBottom(), frame:GetTop()
    if not bottom or not top then return nil end
    local screen = UIParent:GetHeight() * UIParent:GetEffectiveScale() / frame:GetEffectiveScale()
    return bottom - ns.db.gap, screen - top - ns.db.gap
end

function Dock:PickSide(below, above)
    if ns.db.side ~= "auto" then return ns.db.side end
    -- Zygor's window grows with every step: only swap when this side is full.
    local current = self.side or "below"
    local here, there = below, above
    if current == "above" then here, there = above, below end
    if here < HEADER + MIN_VIEW and there > here then return current == "below" and "above" or "below" end
    return current
end

-- ── Standalone ────────────────────────────────────────────────────────────

-- Where its top left corner is, down and across from the screen's. Until it's
-- moved it takes the place of Blizzard's list, lined up on the right.
local function spot()
    local at = ns.db.spot
    if type(at) == "table" and type(at.x) == "number" and type(at.y) == "number" then return at.x, at.y end
    local wide, high = UIParent:GetWidth(), UIParent:GetHeight()
    local tracker = _G.ObjectiveTrackerFrame
    local right, top = tracker and tracker:GetRight(), tracker and tracker:GetTop()
    if right and top then
        local scale = tracker:GetEffectiveScale() / UIParent:GetEffectiveScale()
        right, top = right * scale, top * scale
    end
    if not right or not top or right > wide or right < ns.db.width or top > high or top < ns.MIN_HEIGHT then
        right, top = wide - 90, high - 260
    end
    return right - ns.db.width, top - high
end

function Dock:Stand()
    local panel = self.panel
    if panel:GetParent() ~= UIParent then panel:SetParent(UIParent) end
    panel:SetScale(1)
    panel:SetFrameStrata("LOW")
    panel:SetFrameLevel(5)
    panel.tuck:SetFrameLevel(4)
    self.side, self.standing, self.width = "below", true, ns.db.width
    local x, y = spot()
    self.room = UIParent:GetHeight() + y
    -- The pointer has it: anchoring it now would pull it away.
    if self.moving then return true end
    panel:ClearAllPoints()
    panel:SetPoint("TOPLEFT", UIParent, "TOPLEFT", x, y)
    panel:SetWidth(self.width)
    return true
end

function Dock:KeepSpot()
    local left, top = self.panel:GetLeft(), self.panel:GetTop()
    if left and top then ns.db.spot = { x = left, y = top - UIParent:GetHeight() } end
end

function Dock:StartMove()
    if not ns.Alone() or ns.db.locked then return end
    self.moving = true
    self:Unhover(true)
    self.panel:StartMoving()
end

function Dock:StopMove()
    if not self.moving then return end
    self.moving = nil
    self.panel:StopMovingOrSizing()
    -- Its place is saved here, not in the client's layout cache.
    self.panel:SetUserPlaced(false)
    self:KeepSpot()
    self:Queue()
end

function Dock:Dock(frame)
    if ns.Alone() then return self:Stand() end
    local panel = self.panel
    local below, above = space(frame)
    if not below then return false end
    self.side = self:PickSide(below, above)
    self.room = self.side == "below" and below or above
    local stand = not frame:IsVisible()
    local parent = stand and UIParent or frame
    if panel:GetParent() ~= parent then panel:SetParent(parent) end
    panel:SetScale(stand and frame:GetEffectiveScale() / UIParent:GetEffectiveScale() or 1)
    panel:SetFrameStrata(frame:GetFrameStrata())
    local level = frame:GetFrameLevel()
    panel:SetFrameLevel(level)
    panel.tuck:SetFrameLevel(math.max(0, level - 1))
    panel:ClearAllPoints()
    -- Zygor hidden but the list staying: take the window's own place.
    if stand and self.side == "below" then
        panel:SetPoint("TOPLEFT", frame, "TOPLEFT")
        panel:SetPoint("TOPRIGHT", frame, "TOPRIGHT")
        self.room = self.room + frame:GetHeight()
    elseif self.side == "below" then
        panel:SetPoint("TOPLEFT", frame, "BOTTOMLEFT", 0, -ns.db.gap)
        panel:SetPoint("TOPRIGHT", frame, "BOTTOMRIGHT", 0, -ns.db.gap)
    else
        local edge = stand and "BOTTOM" or "TOP"
        panel:SetPoint("BOTTOMLEFT", frame, edge .. "LEFT", 0, stand and 0 or ns.db.gap)
        panel:SetPoint("BOTTOMRIGHT", frame, edge .. "RIGHT", 0, stand and 0 or ns.db.gap)
        if stand then self.room = self.room + frame:GetHeight() end
    end
    self.width = frame:GetWidth()
    self.standing = stand
    return true
end

-- The setting for where the player is, or nil out in the world.
local PLACES = { party = "inDungeon", raid = "inRaid", pvp = "inBattleground" }
if ns.TASKS then PLACES.scenario, PLACES.arena = "inDelve", "inArena" end
local MYTHIC = { [23] = "inMythic", [8] = "inKeystone" } -- it's 8 once the key starts

function Dock:Place()
    local _, kind = nil, nil
    if IsInInstance then _, kind = IsInInstance() end
    if kind == "party" and ns.TASKS and GetInstanceInfo then
        return MYTHIC[select(3, GetInstanceInfo())] or PLACES.party
    end
    return PLACES[kind]
end

-- Hides Zygor's window where the settings say to, and brings it back after.
-- It goes through Zygor's own toggle, so its action bar follows. Zygor saves
-- being hidden, so what was hidden from here is saved too, by Zygor profile:
-- logging out in a dungeon mustn't lose the window for good. Opening it by hand
-- lasts for the visit, and a window that was already closed stays closed.
function Dock:AutoHide()
    local zgv, frame = ns.Zygor()
    if not zgv or not zgv.initialized or not zgv.ToggleFrame then return end
    if type(ns.db.zygorHid) ~= "table" then ns.db.zygorHid = {} end
    local hid, keys = ns.db.zygorHid, zgv.db and zgv.db.keys
    local profile = keys and keys.profile or "?"
    local place = ns.db.enabled and self:Place()
    if not place or ns.db[place] ~= "hide" then place = nil end
    if place ~= self.hiding then self.hiding, self.opened = place, nil end
    local shown = frame:IsShown()
    if hid[profile] and shown then hid[profile], self.opened = nil, true end
    local hide = place and shown and not self.opened
    local show = not place and hid[profile]
    if not hide and not show then return end
    -- Zygor's action bar can make the window protected. The next check retries.
    if InCombatLockdown() and frame:IsProtected() then return end
    hid[profile] = hide and true or nil
    zgv:ToggleFrame()
end

-- Whether a place is what's keeping the window away.
function Dock:AutoHidden()
    if ns.Alone() then
        local place = self:Place()
        return place and ns.db[place] == "hide" or false
    end
    local _, frame = ns.Zygor()
    return self.hiding and frame and not frame:IsShown() and true or false
end

-- Why the list is folding itself right now, if it is. A place outranks a
-- fight, so opening the list in a dungeon lasts for the whole visit.
function Dock:FoldReason()
    local place = self:Place()
    if place and ns.db[place] == "collapse" then return place end
    if ns.db.foldCombat and self.fighting then return "combat" end
    return nil
end

function Dock:Folded()
    local reason = self:FoldReason()
    if reason ~= self.reason then self.reason, self.override = reason, nil end
    if self.searching then return false end
    if reason then return self.override == nil or self.override end
    return ns.Char().folded.all and true or false
end

-- What the filter bar or the search box takes up.
function Dock:BarRoom()
    local bar = BAR + 2
    if self.searching then return FIND + 3 + (ns.db.searchFilters and bar or 0) end
    return ns.db.filterBar and bar or 0
end

-- Space under the rows: enough to keep them clear of the resize corner.
function Dock:Foot()
    return ns.db.dragHeight and self.side == "below" and 10 or 4
end

-- As tall as its quests, up to the height set and the room on screen. While
-- that's being dragged, or with Fit to quests off, it's the full height.
function Dock:Fit(folded)
    if folded then
        self.viewHeight = 0
        self.panel:SetHeight(HEADER)
        return
    end
    local frame = HEADER + 3 + self:Foot() + self:BarRoom()
    local most = math.max(MIN_VIEW, math.min(ns.db.maxHeight, self.room) - frame)
    local fit = math.max(self.content, 14)
    local grip = self.panel.grip
    local full = not ns.db.fitHeight or grip.from and grip.moved
    self.viewHeight = full and most or math.min(most, fit)
    self.panel:SetHeight(frame + self.viewHeight)
end

-- The edge against Zygor's window. It moves mid-drag when a new width rewraps
-- the guide's text.
function Dock:InnerEdge()
    return (self.side == "below" and self.panel:GetTop() or self.side ~= "below" and self.panel:GetBottom()) or 0
end

-- The width is Zygor's, so the corner starts and ends a resize exactly as that
-- window's own handle does, and respects its lock and limits.
function Dock:StartWidth()
    if ns.Alone() then
        -- From here on it grows to the right, wherever it was lined up.
        self:KeepSpot()
        self.widening = { from = (GetCursorPosition()), width = self.width }
        return
    end
    local zgv, frame = ns.Zygor()
    local profile = zgv and zgv.db and zgv.db.profile
    if not frame or not frame.StartSizing or not frame:IsVisible() then return end
    if not profile or profile.windowlocked or InCombatLockdown() and frame:IsProtected() then return end
    self.sizing = frame
    frame:StartSizing("RIGHT")
end

function Dock:StopWidth()
    self.widening = nil
    local frame = self.sizing
    if not frame then return end
    self.sizing = nil
    frame:StopMovingOrSizing()
    local zgv = ns.Zygor()
    if zgv and zgv.Frame == frame and zgv.ReanchorFrame and zgv.AlignFrame then
        zgv:ReanchorFrame()
        zgv:AlignFrame()
    end
    self:Queue()
end

function Dock:Drag()
    local grip = self.panel.grip
    if not grip.from then return end
    local width = self.sizing and self.sizing:GetWidth() or self.width
    if self.widening then
        width = self.widening.width + (GetCursorPosition() - self.widening.from) / self.panel:GetEffectiveScale()
        width = math.floor(math.max(ns.MIN_WIDTH, math.min(ns.MAX_WIDTH, width)) + 0.5)
    end
    if math.abs(width - self.width) > 0.5 then
        self.width = width
        if self.widening then
            ns.db.width = width
            self:Stand()
        end
        self:Layout(ns.Quests.list)
        self:Fit(false)
        if ns.db.filterBar then self:PaintBar() end
        self:PaintBar(self.panel.find)
        self:Scroll(self.offset)
    end
    local moved = (select(2, GetCursorPosition()) - grip.from) / self.panel:GetEffectiveScale()
    -- A plain click must not turn the current height into the maximum.
    if not grip.moved and math.abs(moved) < grip.slack then return end
    grip.moved = true
    moved = moved - (self:InnerEdge() - grip.base)
    if self.side == "below" then moved = -moved end
    local height = math.floor(math.max(ns.MIN_HEIGHT, math.min(ns.MAX_HEIGHT, grip.height + moved)) + 0.5)
    ns.db.maxHeight = height
    self:Fit(false)
    self:Scroll(self.offset)
end

function Dock:Render()
    self.queued = false
    local _, frame = ns.Zygor()
    if not self.active or not (frame or ns.Alone()) then return end
    local quests = ns.Quests:Build()
    local panel = self.panel
    self:Celebrate(ns.Quests.finished or {})
    local total = ns.Quests.total
    -- A filter that hides everything keeps the header, so it can be undone.
    local empty = total == 0 and ns.db.hideEmpty and not self.searching
    if empty ~= self.empty then
        self.empty = empty
        self:Replace()
    end
    if empty then
        panel:Hide()
        self:Clear()
        return
    end
    if not self:Dock(frame) then return end
    local folded = self:Folded()
    paint(folded, self.side == "below" and not self.standing)
    panel.header.label:SetText(ns.db.show == "all" and "All quests" or "Quests")
    -- Both numbers follow the filters; the header's tooltip says what they hide.
    local done = ns.Quests.done
    panel.header.count:SetText(not ns.db.readyCount and ns.Quests.count
        or ("|cff%s%d|r / %d"):format(done > 0 and "ffd100" or "999999", done, ns.Quests.count))
    panel.header.log:SetShown(ns.db.logButton)
    local beside, gap = ns.db.logButton and panel.header.log or panel.header.gear, ns.db.logButton and -8 or -4
    panel.header.search:SetShown(ns.db.searchButton)
    if ns.db.searchButton then
        panel.header.search:ClearAllPoints()
        panel.header.search:SetPoint("RIGHT", beside, "LEFT", -7, 0)
        beside, gap = panel.header.search, -7
    end
    self:PaintSearch()
    panel.header.count:ClearAllPoints()
    panel.header.count:SetPoint("RIGHT", beside, "LEFT", gap, 0)
    ns.Party:Note(quests)
    self:Layout(quests)
    self:Fit(folded)
    panel.view:SetShown(not folded)
    panel.search:SetShown(self.searching or false)
    local short = ns.Quests.words and ns.Quests.filters.which == "new" and not ns.Catalogue:Enough(ns.Quests.words, ns.Quests.filters)
    panel.none:SetText(short and "Type 3 letters, or pick Zone" or ns.Catalogue.busy and "Still looking..." or "No quests match")
    panel.none:SetShown(ns.Quests.words and #quests == 0 or false)
    panel.none:SetPoint("TOPLEFT", panel.view, "TOPLEFT", PAD, -1)
    local bar = ns.db.filterBar and not folded and not self.searching
    panel.bar:SetShown(bar)
    if bar then self:PaintBar() end
    local find = self.searching and ns.db.searchFilters and not folded or false
    panel.find:SetShown(find)
    if find then self:PaintBar(panel.find) end
    panel.view:ClearAllPoints()
    panel.view:SetPoint("TOPLEFT", panel.header, "BOTTOMLEFT", 0, -3 - (folded and 0 or self:BarRoom()))
    panel.view:SetPoint("BOTTOMRIGHT", 0, self:Foot())
    local edge = self.side == "below" and "BOTTOM" or "TOP"
    panel.grip:ClearAllPoints()
    panel.grip:SetPoint(edge .. "LEFT")
    panel.grip:SetPoint(edge .. "RIGHT")
    panel.grip:SetFrameLevel(panel:GetFrameLevel() + EDGE)
    local drag = ns.db.dragHeight and not folded
    panel.grip:SetShown(drag)
    local corner, up = panel.grip.corner, edge == "TOP"
    corner:SetFrameLevel(panel:GetFrameLevel() + EDGE + 1)
    corner:ClearAllPoints()
    corner:SetPoint(edge .. "RIGHT", panel, edge .. "RIGHT", -1, up and -1 or 1)
    corner.lines:SetTexCoord(0, 1, up and 1 or 0, up and 0 or 1)
    -- Docked above, that corner is the header's.
    panel.header.gear:SetPoint("RIGHT", drag and up and -14 or -5, 0)
    -- Showing runs OnShow, which would queue a second pass for nothing.
    local again = self.queued
    panel:Show()
    self.queued = again
    self:Scroll(self.offset)
end

function Dock:Queue()
    if self.queued or not ns.ready then return end
    self.queued = true
    C_Timer.After(0.05, function()
        if self.queued then self:Render() end
    end)
end

-- Runs a few times a second. Zygor rebuilds its window on a skin change and
-- resizes it with every step, so watching is sturdier than hooking it.
-- Blizzard's quests make way for a list that's up, not one with nothing in it.
-- A place that hides the window is for a clear screen, so they stay away there.
function Dock:Replace()
    ns.Others:Update(self.active and not self.empty
        or not self.active and ns.db.enabled and not ns.db.blizzardInstead and self:AutoHidden())
end

function Dock:Check(force)
    self:AutoHide()
    -- A fight or place that collapses the list ends a search begun before it.
    local why = self:FoldReason()
    if self.searching and why and why ~= self.reason then self:StopSearch() end
    -- Nor does an empty box wait forever, unless its filters are showing something.
    if ns.Quests.words and #ns.Quests.list > 0 then self.typed = GetTime() end
    local wait = ns.db.searchIdle
    if self.searching and wait > 0 and not ns.Quests:Typed() and GetTime() - self.typed >= wait then
        self:StopSearch()
        force = true
    end
    local _, frame = ns.Zygor()
    local shown = frame and frame:IsVisible() and true or false
    local alone = ns.Alone()
    local up = frame and (shown or ns.db.zygorHidden == "stay" and not self:AutoHidden())
    if alone then up = not self:AutoHidden() end
    local active = ns.db.enabled and up and true or false
    if not self.panel and (alone or frame) then build(alone and UIParent or frame) end
    -- Zygor opened mid-drag.
    if not alone then self:StopMove(); self.widening = nil end
    if active ~= self.active then
        self.active = active
        force = true
        -- What's finished while the list is away is old news.
        ns.Quests:StartAfresh()
        if not active and self.panel then self:StopSearch(); self.panel:Hide(); self:Clear() end
    end
    self:CheckLog()
    self:Replace()
    if not active then
        -- Buttons that couldn't be hidden during a fight.
        if ns.Items.pending and self.panel and not InCombatLockdown() then self:Clear() end
        if self.panel then self:Popups() end
        return
    end
    if ns.Items.lastCall then self:Unhover(true) end
    local needs, urgent = ns.Quests:Attention()
    local seen = self.seen or {}
    self.seen = seen
    if ns.Party:Step() then force = true end
    -- Standalone, its bottom edge is its own doing and says nothing new.
    local at = alone and self.panel or frame
    local values = { at, alone or shown, not alone and at:GetBottom() or 0, at:GetTop() or 0, at:GetLeft() or 0,
        at:GetWidth(), at:GetEffectiveScale(), opacity(), textSize(), self:FoldReason() or "",
        select(2, ns.Quests:Guide()), urgent, ns.Quests:TaskKey() }
    for i, value in ipairs(values) do
        local old = seen[i]
        if type(value) == "number" and type(old) == "number" then
            if math.abs(value - old) > 0.1 then force = true end
        elseif value ~= old then
            force = true
        end
        seen[i] = value
    end
    if force then self:Render()
    elseif ns.Items.pending and not InCombatLockdown() then self:PlaceItems()
    else self:Popups() end
    self:PaintTimers(needs)
    self:PaintYards()
    if not self.hovered then return end
    if self.awaiting == self.hovered and HaveQuestRewardData(self.awaiting) then
        local quest = hoveredQuest()
        if quest then tooltip(quest) end
    end
    -- Something else came between the pointer and the layer.
    if ns.Clicks:Shown() and not ns.Clicks.button:IsMouseOver() then self:Unhover(true) else self:Cover() end
end

-- ── Actions ───────────────────────────────────────────────────────────────

function Dock:PaintSearch()
    local button = self.panel.header.search
    local c = (self.searching or button.over) and skin("Accent") or { 0.6, 0.6, 0.6 }
    button.icon:SetVertexColor(c[1], c[2], c[3])
end

-- Forgets the search without drawing the list again.
function Dock:StopSearch()
    if not self.searching then return end
    self.searching, self.offset = false, 0
    ns.Quests:Search(nil)
    self.panel.search:SetText("")
    self.panel.search:ClearFocus()
end

-- Flips one of the search's filters.
function Dock:Find(filter)
    filter.flip()
    self.typed, self.offset = GetTime(), 0
    ns.Refresh()
end

-- Opens the search box, with words in it if given, or closes it.
function Dock:Search(on, text)
    if not self.active or not self.panel then return end
    if not on then
        self:StopSearch()
        return ns.Refresh()
    end
    text = text or ""
    self.searching, self.offset, self.typed = true, 0, GetTime()
    -- So Check knows the list was already collapsed when this began.
    self.reason = self:FoldReason()
    self.panel.search:SetText(text)
    ns.Quests:Search(text)
    ns.Catalogue:Open()
    ns.Refresh()
    if text ~= "" then return end
    local box = self.panel.search
    box:SetFocus()
    -- Something can take the keyboard as the box opens, such as chat closing
    -- after a command, so ask again once that's over.
    C_Timer.After(0, function()
        if self.searching and not self.fighting and not box:HasFocus() then box:SetFocus() end
    end)
end

function Dock:Fold(key)
    local folded = ns.Char().folded
    if self.searching and key == "all" then
        self:StopSearch()
        if self:Folded() then return ns.Refresh() end
    elseif ns.Quests.words then
        -- A search keeps zones and matching objectives open.
        if type(key) ~= "number" then return end
        for _, quest in ipairs(ns.Quests.list) do if quest.id == key and quest.hit then return end end
    end
    if key == "all" and self:FoldReason() then
        -- Only until the fight or visit ends.
        self.override = not self:Folded()
    else
        -- Quests are keyed by number, headings by name.
        if ns.db.collapseObjectives and type(key) == "number" then
            local quest = { id = key }
            for _, listed in ipairs(ns.Quests.list) do if listed.id == key then quest = listed end end
            local open, auto = isShut(quest), ns.db.openStarted and quest.started or false
            -- Back to what the setting would do is no choice at all, so a quest
            -- closed again before it's started still opens later.
            if open == auto then ns.Char().opened[key] = nil else ns.Char().opened[key] = open end
        else
            folded[key] = not folded[key] or nil
        end
    end
    ns.Refresh()
end

-- A menu of one setting's choices.
local function choices(title, values, labels, current, pick, off)
    return function()
        local items = { { text = title, title = true } }
        for index, value in ipairs(values) do
            items[#items + 1] = { text = labels[index], checked = current() == value, disabled = off and off(value), func = function() pick(value) end }
        end
        HC.Menu:Open(items, nil, 230)
    end
end

-- Named as they are in settings.
function Dock:HeaderMenu()
    local function put(key, value) return function() ns.db[key] = value; ns.Refresh() end end
    local function switch(text, key) return { text = text, checked = ns.db[key], func = put(key, not ns.db[key]) } end
    local items = {
        { text = "Quests", title = true },
        { text = "All quests", checked = ns.db.show == "all", func = put("show", "all") },
        { text = "Tracked quests", checked = ns.db.show == "tracked", func = put("show", "tracked") },
        switch("Only this zone", "zoneOnly"),
        { text = "More filters...", func = function() HC.Menu:Open(moreItems()) end },
        { text = "Sort by...", func = choices("Sort by", ns.SORTS, ns.SORT_LABELS, function() return ns.db.sort end,
            function(value) put("sort", value)() end) },
        { separator = true },
        { text = "Quest window...", func = choices("Quest window", ns.WINDOW_MODES, ns.WINDOW_LABELS, ns.WindowMode, ns.SetWindowMode,
            -- With no Zygor to dock to, the list and this menu would vanish.
            function(mode) return (mode == "zygor" or mode == "stay") and not ns.Zygor() end) },
    }
    if ns.db.standalone then
        items[#items + 1] = switch("Lock position", "locked")
        items[#items + 1] = { text = "Reset position", func = ns.ResetSpot }
    end
    items[#items + 1] = switch("Hide Blizzard's quest list", "hideBlizzard")
    items[#items + 1] = { separator = true }
    items[#items + 1] = { text = "Settings", func = function() HC.Settings:Show() end }
    HC.Menu:Open(items, nil, 200)
end

function Dock:QuestMenu(quest)
    local Quests, id = ns.Quests, quest.id
    local hide = quest.attention and { text = "Hide", func = function() Quests:Hide(id, quest.title) end } or nil
    local link = ns.db.wowhead and { text = "Wowhead link", func = function() Quests:Wowhead(id) end } or nil
    if not (quest.inLog or quest.task) then
        local items = { { text = quest.title, title = true } }
        items[#items + 1] = link
        items[#items + 1] = hide
        return HC.Menu:Open(items)
    end
    if quest.task then
        local items = {
            { text = quest.title, title = true },
            { text = Quests:Focused() == id and "Unfocus" or "Focus", func = function() Quests:ToggleFocus(id) end },
        }
        if quest.task == "world" then
            items[3] = { text = quest.watched and "Stop tracking" or "Track",
                func = function() Quests:SetWatched(id, not quest.watched) end }
        end
        items[#items + 1] = link
        items[#items + 1] = hide
        return HC.Menu:Open(items)
    end
    local items = {
        { text = quest.title, title = true },
        { text = Quests:Focused() == id and "Unfocus" or "Focus", func = function() Quests:ToggleFocus(id) end },
        { text = quest.pinned and "Unpin" or "Pin", func = function() Quests:SetPinned(id, not quest.pinned) end },
        { text = quest.watched and "Stop tracking" or "Track", func = function() Quests:SetWatched(id, not quest.watched) end },
        { text = "Share", disabled = not Quests:CanShare(id), func = function() Quests:Share(id) end },
    }
    items[#items + 1] = link
    items[#items + 1] = hide
    items[#items + 1] = { separator = true }
    items[#items + 1] = { text = "Abandon", func = function() Quests:Abandon(id) end }
    HC.Menu:Open(items)
end

-- ── Events ────────────────────────────────────────────────────────────────

local EVENTS = { "QUEST_LOG_UPDATE", "QUEST_WATCH_LIST_CHANGED", "QUEST_ACCEPTED", "QUEST_REMOVED",
    "SUPER_TRACKING_CHANGED", "ZONE_CHANGED_NEW_AREA", "PLAYER_ENTERING_WORLD", "PLAYER_LEVEL_UP",
    "PLAYER_REGEN_ENABLED", "PLAYER_REGEN_DISABLED", "PLAYER_STOPPED_MOVING", "BAG_UPDATE_COOLDOWN", "BAG_UPDATE_DELAYED",
    "QUEST_DATA_LOAD_RESULT", "QUEST_TURNED_IN", "SCENARIO_UPDATE", "GROUP_ROSTER_UPDATE", "UNIT_QUEST_LOG_CHANGED",
    "MODIFIER_STATE_CHANGED" }
-- After these, an item that starts a quest may have come or gone.
local BAGS = { BAG_UPDATE_DELAYED = true, PLAYER_ENTERING_WORLD = true, QUEST_ACCEPTED = true, QUEST_REMOVED = true }

function Dock:Start()
    if self.events then return end
    local events = CreateFrame("Frame")
    self.events = events
    for _, event in ipairs(EVENTS) do pcall(events.RegisterEvent, events, event) end
    events:SetScript("OnEvent", function(_, event, questID, added)
        if event == "MODIFIER_STATE_CHANGED" then
            if self.active then self:Popups() end
            return
        end
        -- The ticker reads the party's progress, and redraws only for news. What's
        -- known is kept, since the roster also changes mid-fight.
        if event == "GROUP_ROSTER_UPDATE" or event == "UNIT_QUEST_LOG_CHANGED" then return ns.Party:Changed() end
        if event == "QUEST_WATCH_LIST_CHANGED" then ns.Quests:WorldWatchChanged(questID, added) end
        if event == "BAG_UPDATE_COOLDOWN" then return ns.Items:Cooldowns() end
        if BAGS[event] then ns.Quests:ScanBags() end
        if event == "PLAYER_ENTERING_WORLD" then ns.Quests:StartAfresh(true) end
        -- The next check notices if that changed anything.
        if event == "BAG_UPDATE_DELAYED" then return end
        if event == "PLAYER_REGEN_ENABLED" then self.fighting = false; return self:Check() end
        if event == "PLAYER_REGEN_DISABLED" then
            self.fighting, ns.Items.lastCall = true, true
            if self.searching then self.panel.search:ClearFocus() end -- the keys are for fighting now
            self:Check()
            ns.Items.lastCall = false
            return
        end
        if event == "PLAYER_STOPPED_MOVING" and ns.db.sort ~= "distance" then return end
        if event == "QUEST_REMOVED" and questID then ns.Quests:Forget(questID) end
        if event == "QUEST_ACCEPTED" or event == "QUEST_REMOVED" or event == "QUEST_TURNED_IN" then
            -- Older clients put the log index before the quest when one is accepted.
            local id = event == "QUEST_ACCEPTED" and type(added) == "number" and added or questID
            ns.Quests:HiddenDone(id, event == "QUEST_TURNED_IN")
        end
        if self.active then self:Queue() end
    end)
    self.fighting = InCombatLockdown() and true or false
    ns.Quests:ScanBags()
    ns.Quests:StartAfresh(true)
    self.ticker = C_Timer.NewTicker(0.2, function() ns.Share:Step(); ns.Broker:Step(); self:Check() end)
    self:Check(true)
end
