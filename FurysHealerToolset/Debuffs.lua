-- Fury's Healer Toolset - Enemy debuffs
-- The debuffs on the boss and on your current target, each with the enemy's name and the seconds
-- left. What shows: every Major or Minor debuff the game names (HT.EFFECTS) and every debuff you
-- put on them yourself, plus the debuffs your own bars give that are missing (a red x). No list
-- to keep up: the names come from the game. The game hides some effects other players apply, so
-- a few rows may show only your own.
--   green  from you          blue  from someone else          gold  under 3 seconds left
--   red x  a debuff of yours that is not on it

local HT = FurysHealerToolset

local NAME = "FurysHealerToolset_Debuffs"
local TICK = 250
local ROW_H, WIDTH, PAD, TIME_W = 20, 260, 6, 44
local MAX_ROWS = 16
local LOW = 3

local b
local rows = {}
local looping = false
local named, skills = nil, nil       -- skills: your bars read again when they change (nil = read now)

local function SV() return HT.SV() end

local function Build()
    local T = HT.Theme
    b = HT.MakeBox(NAME, "debX", "debY", "debScale")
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

-- The game's names of the Major and Minor debuffs it knows (localized once).
local function Named()
    if not named then
        named = {}
        for _, e in ipairs(HT.EFFECTS) do
            if e[3] then named[HT.EffectName(e[1])] = true end
        end
    end
    return named
end

local skillsAt = 0
local function Skills()
    local _, current = HT.Fight.Current()
    if current then return current end
    -- read again every 10 s: swapping one skill sends no "all bars" event
    local now = GetFrameTimeMilliseconds()
    if not skills or now - skillsAt > 10000 then skills, skillsAt = HT.Skills.Cached(), now end
    return skills
end

-- One enemy's debuffs to show: list of { name, left (s), mine }.
local function Read(tag, own, now)
    local list, seen = {}, {}
    local known = Named()
    for _, e in ipairs(LibFury.Fight.Buffs(tag)) do
        local name, ends, effectType, byMe = e.name, e.ending, e.effectType, e.byMe
        if effectType == BUFF_EFFECT_TYPE_DEBUFF and (known[name] or byMe) then
            local entry = seen[name]
            local left = ends - now
            if not entry then
                entry = { name = name, left = left, mine = byMe }
                seen[name] = entry
                list[#list + 1] = entry
            else
                if byMe then entry.mine = true end
                if left > entry.left then entry.left = left end
            end
        end
    end
    for name in pairs(own) do
        if not seen[name] then list[#list + 1] = { name = name, gone = true } end
    end
    table.sort(list, function(a, c) return a.name < c.name end)
    return list
end

local function Update()
    local T = HT.Theme
    local now = GetFrameTimeSeconds()
    local enemies = {}
    if DoesUnitExist("boss1") and not IsUnitDead("boss1") then enemies[#enemies + 1] = { "boss1", FURYSHEALERTOOLSET_DEB_BOSS } end
    if DoesUnitExist("reticleover") and IsUnitAttackable("reticleover") and not IsUnitDead("reticleover")
        and not (enemies[1] and AreUnitsEqual("reticleover", "boss1")) then
        enemies[#enemies + 1] = { "reticleover", FURYSHEALERTOOLSET_DEB_TARGET }
    end
    if (#enemies == 0 or not HT.RoleOk("debHealerOnly")) and not SV().moving then
        b.Show(false)
        return
    end
    local own = {}
    for _, row in ipairs(Skills().rows) do
        if row.kind == "debuff" then own[row.name] = true end
    end
    local n = 0
    local function Line(text, time, color, timeColor)
        if n >= MAX_ROWS then return end
        n = n + 1
        rows[n].name:SetText(text)
        T.Paint(rows[n].name, color)
        rows[n].time:SetText(time or "")
        T.Paint(rows[n].time, timeColor or color)
        rows[n].name:SetHidden(false)
        rows[n].time:SetHidden(false)
    end
    for _, enemy in ipairs(enemies) do
        Line(string.format(GetString(enemy[2]), zo_strformat(SI_UNIT_NAME, GetUnitName(enemy[1]))), nil, T.BLUE)
        local list = Read(enemy[1], own, now)
        if #list == 0 then Line(GetString(FURYSHEALERTOOLSET_DEB_NONE), nil, T.SUB) end
        for _, entry in ipairs(list) do
            if entry.gone then
                Line(entry.name, "x", T.BAD)
            else
                local color = entry.mine and T.GOOD or T.TEXT
                local time = (entry.left > 0 and entry.left < 100) and string.format("%ds", math.floor(entry.left)) or "+"
                Line(entry.name, time, color, (entry.left > 0 and entry.left < LOW) and T.GOLD or color)
            end
        end
    end
    if n == 0 and SV().moving then Line(GetString(FURYSHEALERTOOLSET_SETUP_DEBUFFS), nil, T.SUB) end
    for i = n + 1, MAX_ROWS do
        rows[i].name:SetHidden(true)
        rows[i].time:SetHidden(true)
    end
    b.win:SetHeight(PAD * 2 + math.max(n, 1) * ROW_H)
    b.Show(#enemies > 0 and HT.RoleOk("debHealerOnly"))
end

local function Refresh()
    local want = SV().debOn == true
    if want and not b then Build() end
    if b then b.Place() end
    if want and not looping then
        looping = true
        skills = nil
        EVENT_MANAGER:RegisterForUpdate(NAME, TICK, Update)
        LibFury.Fight.On(NAME, "bars", function() skills = nil end)
    elseif not want and looping then
        looping = false
        EVENT_MANAGER:UnregisterForUpdate(NAME)
        LibFury.Fight.Off(NAME, "bars")
    end
    if b then
        if want then Update() else b.Show(false) end
    end
end
HT.OnRefresh(Refresh)
