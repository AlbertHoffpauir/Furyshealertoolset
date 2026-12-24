-- Fury's Healer Toolset - Live numbers.
-- A small box with your healing as the fight goes, from the same count as the Fights tab. After the
-- fight it keeps the last numbers until the next one starts.

local HT = FurysHealerToolset

local NAME = "FurysHealerToolset_Live"
local TICK = 500
local ROW_H, PAD, GAP = 20, 8, 18
local VALUE_W, VALUE_GAP = 48, 6
local FIRST_MS = 1000   -- "per second" is not read over less than this

local LINES = {
    { key = "liveTime", text = SI_FURYSHEALERTOOLSET_LIVE_TIME, value = function(f) return LibFury.Clock(f.ms) end },
    { key = "liveHps", text = SI_FURYSHEALERTOOLSET_LIVE_HPS, value = function(f) return HT.Theme.Short(zo_round(f.hps)) end },
    { key = "liveRaw", text = SI_FURYSHEALERTOOLSET_LIVE_RAW, value = function(f) return HT.Theme.Short(zo_round(f.rawHps)) end },
    { key = "liveOver", text = SI_FURYSHEALERTOOLSET_KEEP_OVERHEAL, value = function(f) return zo_round(f.overPct * 100) .. "%" end },
}

local b
local rows = {}
local looping = false
local numbers = { ms = 0, hps = 0, rawHps = 0, overPct = 0 }

local function Build()
    local T = HT.Theme
    b = HT.MakeBox(NAME, "liveX", "liveY", "liveScale")
    for i, line in ipairs(LINES) do
        local row = { key = line.key, value = line.value }
        row.label = HT.Label(NAME .. "Name" .. i, b.box, 15, T.SUB)
        row.label:SetText(GetString(line.text))
        row.number = HT.Label(NAME .. "Value" .. i, b.box, 15, T.TEXT, TEXT_ALIGN_RIGHT)
        row.number:SetDimensions(VALUE_W, ROW_H)
        row.width = math.ceil(T.TextWidth(row.label, GetString(line.text))) + 2
        row.label:SetDimensions(row.width, ROW_H)
        row.label:SetMaxLineCount(1)
        rows[i] = row
    end
end

local function PlaceRow(row, x, y, labelWidth)
    row.label:ClearAnchors()
    row.label:SetAnchor(TOPLEFT, b.box, TOPLEFT, x, y)
    row.number:ClearAnchors()
    row.number:SetAnchor(TOPLEFT, b.box, TOPLEFT, x + labelWidth + VALUE_GAP, y)
end

-- Puts the lines you turned on under each other (column) or side by side (strip).
local function Layout()
    local sv = HT.SV()
    local shown, widest = {}, 0
    for _, row in ipairs(rows) do
        local on = sv[row.key] == true
        row.label:SetHidden(not on)
        row.number:SetHidden(not on)
        if on then
            shown[#shown + 1] = row
            widest = math.max(widest, row.width)
        end
    end
    b.count = #shown
    if sv.liveLook == "strip" then
        local x = PAD
        for _, row in ipairs(shown) do
            PlaceRow(row, x, PAD, row.width)
            x = x + row.width + VALUE_GAP + VALUE_W + GAP
        end
        b.win:SetDimensions(math.max(x - GAP, VALUE_W) + PAD, PAD * 2 + ROW_H)
        return
    end
    for i, row in ipairs(shown) do PlaceRow(row, PAD, PAD + (i - 1) * ROW_H, widest) end
    b.win:SetDimensions(PAD * 2 + widest + VALUE_GAP + VALUE_W, PAD * 2 + math.max(#shown, 1) * ROW_H)
end

local function Count(fight)
    local ms = GetFrameTimeMilliseconds() - fight.startMs
    local seconds = math.max(ms, FIRST_MS) / 1000
    local total = fight.healing + fight.overheal
    numbers.ms = ms
    numbers.hps = fight.healing / seconds
    numbers.rawHps = total / seconds
    numbers.overPct = total > 0 and fight.overheal / total or 0
end

local function Update()
    -- A box that cannot show does no reading and no drawing.
    if not HT.SV().moving and not HT.WhenOk("live") then
        b.Show(false)
        return
    end
    local fight = HT.Fight.Current()
    if fight then Count(fight) end
    for _, row in ipairs(rows) do row.number:SetText(row.value(numbers)) end
    b.Show(b.count > 0)
end

-- The finished fight's own numbers, so the box and the Fights tab agree.
HT.Fight.OnEnd(function(record)
    numbers.ms, numbers.hps, numbers.rawHps, numbers.overPct = record.ms, record.hps, record.rawHps, record.overPct
end)

local function Refresh()
    local want = HT.SV().liveOn == true
    if want and not b then Build() end
    if b then
        b.Place()
        Layout()
    end
    if want and not looping then
        looping = true
        EVENT_MANAGER:RegisterForUpdate(NAME, TICK, Update)
    elseif not want and looping then
        looping = false
        EVENT_MANAGER:UnregisterForUpdate(NAME)
    end
    if b then
        if want then Update() else b.Show(false) end
    end
end
HT.OnRefresh(Refresh)
