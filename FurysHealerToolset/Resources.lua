-- Fury's Healer Toolset - Resources
-- Your magicka, stamina and ultimate as bars, and the horn: with a War Horn (or a morph) slotted,
-- whether it is ready, and when someone else's Major Force is already up (so two horns don't
-- land on top of each other).

local HT = FurysHealerToolset

local NAME = "FurysHealerToolset_Res"
local TICK = 250
local ROW_H, WIDTH, PAD, LABEL_W = 22, 300, 6, 90

local b
local lines = {}
local looping = false
local skills, skillsAt = nil, -100000

local function SV() return HT.SV() end

local function Build()
    local T = HT.Theme
    b = HT.MakeBox(NAME, "resX", "resY", "resScale")
    for i = 1, 5 do
        local y = PAD + (i - 1) * ROW_H
        local line = {}
        line.name = HT.Label(NAME .. "Name" .. i, b.box, 15, T.TEXT)
        line.name:SetAnchor(TOPLEFT, b.box, TOPLEFT, PAD, y)
        line.name:SetDimensions(i <= 3 and LABEL_W or WIDTH - PAD * 2, ROW_H)
        line.name:SetMaxLineCount(1)
        if i <= 3 then
            line.bar = HT.Bar(NAME .. "Bar" .. i, b.box, WIDTH - PAD * 2 - LABEL_W - 60, 12)
            line.bar.back:SetAnchor(TOPLEFT, b.box, TOPLEFT, PAD + LABEL_W, y + 5)
            line.value = HT.Label(NAME .. "Value" .. i, b.box, 15, T.SUB, TEXT_ALIGN_RIGHT)
            line.value:SetAnchor(TOPRIGHT, b.box, TOPRIGHT, -PAD, y)
            line.value:SetDimensions(56, ROW_H)
        end
        lines[i] = line
    end
    lines[1].name:SetText(GetString(SI_ATTRIBUTES2))
    lines[2].name:SetText(GetString(SI_ATTRIBUTES3))
    lines[3].name:SetText(GetString(FURYSHEALERTOOLSET_ULTIMATE))
    b.win:SetWidth(WIDTH)
end

local function Skills(now)
    local _, current = HT.Fight.Current()
    if current then return current end
    if not skills or now - skillsAt > 10000 then skills, skillsAt = HT.Skills.Scan(), now end
    return skills
end

-- Major Force on you from someone else: seconds left, or nil.
local function OthersForce()
    local now = GetFrameTimeSeconds()
    for index = 1, GetNumBuffs("player") do
        local name, _, ends, _, _, _, _, _, _, _, _, _, byMe = GetUnitBuffInfo("player", index)
        if not byMe and zo_strformat(SI_ABILITY_NAME, name) == "Major Force" and ends > now then return ends - now end
    end
    return nil
end

local function Update()
    local T = HT.Theme
    local now = GetFrameTimeMilliseconds()
    local mag, magMax = GetUnitPower("player", POWERTYPE_MAGICKA)
    local stam, stamMax = GetUnitPower("player", POWERTYPE_STAMINA)
    local ult = GetUnitPower("player", POWERTYPE_ULTIMATE)
    local bar = GetActiveHotbarCategory()
    local cost = GetSlotAbilityCost(8, COMBAT_MECHANIC_FLAGS_ULTIMATE, bar)
    local function Res(line, cur, max, color)
        local share = max > 0 and cur / max or 0
        line.bar.Set(share, share * 100 < SV().dryPct and T.WARN or color)
        line.value:SetText(zo_round(share * 100) .. "%")
    end
    Res(lines[1], mag, magMax, T.BLUE)
    Res(lines[2], stam, stamMax, T.GOOD)
    lines[3].bar.Set(cost > 0 and ult / cost or 0, (cost > 0 and ult >= cost) and T.GOLD or T.VIOLET)
    lines[3].value:SetText(tostring(ult))
    local n = 3
    local sk = Skills(now)
    if sk.horn then
        n = n + 1
        local hornCost = GetSlotAbilityCost(8, COMBAT_MECHANIC_FLAGS_ULTIMATE, sk.horn.bar)
        local text
        if ult >= hornCost then
            text = string.format(GetString(FURYSHEALERTOOLSET_HORN_READY), zo_strformat(SI_ABILITY_NAME, GetAbilityName(sk.horn.id)))
            T.Paint(lines[n].name, T.GOLD)
        else
            text = string.format(GetString(FURYSHEALERTOOLSET_HORN_NOT_READY), zo_strformat(SI_ABILITY_NAME, GetAbilityName(sk.horn.id)), ult, hornCost)
            T.Paint(lines[n].name, T.SUB)
        end
        lines[n].name:SetText(text)
        lines[n].name:SetHidden(false)
    end
    local force = OthersForce()
    if force then
        n = n + 1
        lines[n].name:SetText(string.format(GetString(FURYSHEALERTOOLSET_FORCE_UP), math.ceil(force)))
        T.Paint(lines[n].name, T.BLUE)
        lines[n].name:SetHidden(false)
    end
    for i = n + 1, 5 do lines[i].name:SetHidden(true) end
    b.win:SetHeight(PAD * 2 + n * ROW_H)
    b.Show(not SV().resCombatOnly or IsUnitInCombat("player"))
end

local function Refresh()
    local sv = SV()
    local want = sv.resOn == true
    if want and not b then Build() end
    if b then b.Place() end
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
