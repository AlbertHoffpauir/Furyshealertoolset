-- Fury's Healer Toolset - Set timers
-- One line for each set you wear whose bonus has a cooldown ("once every N seconds"): ready, or
-- the seconds until it can fire again, counted from the last time the game showed it fire (an
-- effect or a combat event of yours with the set's own name). No set list: what you wear and the
-- game's own set text decide what shows. The cooldown is read from English set text; on other
-- game clients a line shows how long ago the set last fired instead.

local HT = FurysHealerToolset

local NAME = "FurysHealerToolset_Sets"
local TICK = 250
local ROW_H, WIDTH, PAD, TIME_W = 20, 260, 6, 70
local MAX_ROWS = 8
local RESCAN = 10000

local b
local rows = {}
local looping = false
local worn, wornAt = {}, -100000     -- list of { name, cd (s or nil) }
local byName = {}                     -- set name -> its entry
local fired = {}                      -- set name -> game time (s) it last fired

local function SV() return HT.SV() end

local function Build()
    local T = HT.Theme
    b = HT.MakeBox(NAME, "setsX", "setsY", "setsScale")
    for i = 1, MAX_ROWS do
        local row = {}
        row.name = HT.Label(NAME .. "Name" .. i, b.box, 15, T.TEXT)
        row.name:SetAnchor(TOPLEFT, b.box, TOPLEFT, PAD, PAD + (i - 1) * ROW_H)
        row.name:SetDimensions(WIDTH - PAD * 2 - TIME_W, ROW_H)
        row.name:SetMaxLineCount(1)
        row.time = HT.Label(NAME .. "Time" .. i, b.box, 15, T.TEXT, TEXT_ALIGN_RIGHT)
        row.time:SetAnchor(TOPRIGHT, b.box, TOPRIGHT, -PAD, PAD + (i - 1) * ROW_H)
        row.time:SetDimensions(TIME_W, ROW_H)
        rows[i] = row
    end
    b.win:SetWidth(WIDTH)
end

local function Scan()
    local sk = HT.Skills.Scan()
    worn, byName = {}, {}
    for _, set in ipairs(sk.timedSets) do
        worn[#worn + 1] = set
        byName[set.name] = set
    end
end

local function Seen(name)
    if not name or name == "" then return end
    name = zo_strformat("<<1>>", name)
    if byName[name] then fired[name] = GetFrameTimeSeconds() end
end

local function OnCombat(_, _, _, abilityName)
    Seen(abilityName)
end

local function OnEffect(_, changeType, _, effectName, _, _, _, _, _, _, _, _, _, _, _, _, sourceType)
    if changeType == EFFECT_RESULT_GAINED and sourceType == COMBAT_UNIT_TYPE_PLAYER then Seen(effectName) end
end

local function Update()
    local T = HT.Theme
    local nowMs = GetFrameTimeMilliseconds()
    if nowMs - wornAt > RESCAN and not IsUnitInCombat("player") then
        wornAt = nowMs
        Scan()
    end
    local now = GetFrameTimeSeconds()
    local n = 0
    for _, set in ipairs(worn) do
        if n < MAX_ROWS then
            n = n + 1
            local at = fired[set.name]
            local text, color
            if set.cd then
                local left = at and (at + set.cd - now) or 0
                if left > 0 then
                    text, color = string.format(GetString(FURYSHEALERTOOLSET_SETS_IN), math.ceil(left)), T.SUB
                else
                    text, color = GetString(FURYSHEALERTOOLSET_SETS_READY), T.GOOD
                end
            elseif at then
                text, color = string.format(GetString(FURYSHEALERTOOLSET_SETS_AGO), math.floor(now - at)), T.TEXT
            else
                text, color = GetString(FURYSHEALERTOOLSET_SETS_NOT_SEEN), T.SUB
            end
            rows[n].name:SetText(set.name)
            rows[n].time:SetText(text)
            T.Paint(rows[n].name, T.TEXT)
            T.Paint(rows[n].time, color)
            rows[n].name:SetHidden(false)
            rows[n].time:SetHidden(false)
        end
    end
    if n == 0 and SV().moving then
        n = 1
        rows[1].name:SetText(GetString(FURYSHEALERTOOLSET_SETS_TITLE))
        rows[1].time:SetText("")
        T.Paint(rows[1].name, T.SUB)
        rows[1].name:SetHidden(false)
    end
    for i = n + 1, MAX_ROWS do
        rows[i].name:SetHidden(true)
        rows[i].time:SetHidden(true)
    end
    b.win:SetHeight(PAD * 2 + math.max(n, 1) * ROW_H)
    b.Show(#worn > 0 and (not SV().setsCombatOnly or IsUnitInCombat("player")) and HT.RoleOk("setsHealerOnly"))
end

local function Refresh()
    local want = SV().setsOn == true
    if want and not b then Build() end
    if b then b.Place() end
    if want and not looping then
        looping = true
        wornAt = -RESCAN
        EVENT_MANAGER:RegisterForUpdate(NAME, TICK, Update)
        EVENT_MANAGER:RegisterForEvent(NAME, EVENT_COMBAT_EVENT, OnCombat)
        EVENT_MANAGER:AddFilterForEvent(NAME, EVENT_COMBAT_EVENT, REGISTER_FILTER_SOURCE_COMBAT_UNIT_TYPE, COMBAT_UNIT_TYPE_PLAYER)
        EVENT_MANAGER:RegisterForEvent(NAME, EVENT_EFFECT_CHANGED, OnEffect)
        EVENT_MANAGER:AddFilterForEvent(NAME, EVENT_EFFECT_CHANGED, REGISTER_FILTER_UNIT_TAG, "player")
    elseif not want and looping then
        looping = false
        EVENT_MANAGER:UnregisterForUpdate(NAME)
        EVENT_MANAGER:UnregisterForEvent(NAME, EVENT_COMBAT_EVENT)
        EVENT_MANAGER:UnregisterForEvent(NAME, EVENT_EFFECT_CHANGED)
    end
    if b then
        if want then Update() else b.Show(false) end
    end
end
HT.OnRefresh(Refresh)
