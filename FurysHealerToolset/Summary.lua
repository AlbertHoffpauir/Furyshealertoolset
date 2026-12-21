-- Fury's Healer Toolset - Fight summary (/fheal fight)
-- Your last fights (up to 10, boss fights only unless you pick all), one at a time:
--   your casting   casts per minute, early recasts, healing done and per second, overheal
--   deaths         for each death the last 5 seconds: the player's health and your heals on
--                  them, when your last heal landed, and whether they were in your heal range.
--                  The game tells addons only the hits on you, so other players' hits aren't in it.
--   kept up        what you kept up, as a share of the fight
--   synergies      the synergies you cast (the game doesn't tell addons who took them)
--   overheal       the overheal trackers you turned on
--   resources      your lowest magicka and stamina, and time spent dry

local HT = FurysHealerToolset

local NAME = "FurysHealerToolset_Summary"
local win, shown = nil, 1

local function Clock(ms)
    local s = math.floor(math.max(ms, 0) / 1000)
    return string.format("%d:%02d", math.floor(s / 60), s % 60)
end

local function Seconds(ms)
    return string.format(GetString(FURYSHEALERTOOLSET_SECONDS_SHORT), tostring(zo_round(ms / 100) / 10))
end

local function Pct(share) return zo_round((share or 0) * 100) .. "%" end

local KIND = {
    hot = FURYSHEALERTOOLSET_KIND_HOT, buff = FURYSHEALERTOOLSET_KIND_BUFF, debuff = FURYSHEALERTOOLSET_KIND_DEBUFF,
    synergy = FURYSHEALERTOOLSET_KIND_SYNERGY, set = FURYSHEALERTOOLSET_KIND_SET,
}

local Fill

local function Build()
    local T = HT.Theme
    win = HT.NewWindow(NAME, 640, 720, GetString(FURYSHEALERTOOLSET_FIGHT_SUMMARY), 60)
    win.prev = T.Button(NAME .. "Prev", win, GetString(FURYSHEALERTOOLSET_OLDER), function() shown = shown + 1; Fill() end,
        GetString(FURYSHEALERTOOLSET_OLDER_TIP))
    win.prev:SetAnchor(BOTTOMLEFT, win, BOTTOMLEFT, 20, -16)
    win.next = T.Button(NAME .. "Next", win, GetString(FURYSHEALERTOOLSET_NEWER), function() shown = shown - 1; Fill() end,
        GetString(FURYSHEALERTOOLSET_NEWER_TIP))
    win.next:SetAnchor(LEFT, win.prev, RIGHT, 10, 0)
    win.count = HT.Label(NAME .. "Count", win, 16, T.SUB, TEXT_ALIGN_RIGHT)
    win.count:SetAnchor(BOTTOMRIGHT, win, BOTTOMRIGHT, -24, -20)
end

Fill = function()
    local fights = HT.SV().fights
    shown = zo_clamp(shown, 1, math.max(#fights, 1))
    local L = HT.Lines(win)
    local f = fights[shown]
    win.prev:SetEnabled(shown < #fights)
    win.next:SetEnabled(shown > 1)
    win.count:SetText(#fights > 0 and string.format(GetString(FURYSHEALERTOOLSET_FIGHT_N_OF), shown, #fights) or "")
    if not f then
        L.Add(HT.SV().summaryOn and GetString(FURYSHEALERTOOLSET_NO_FIGHTS_YET) or GetString(FURYSHEALERTOOLSET_SUMMARY_OFF), "sub")
        L.Done()
        return
    end
    L.Add(string.format(GetString(FURYSHEALERTOOLSET_FIGHT_HEAD), f.boss or f.zone, Clock(f.ms), HT.Theme.DateTime(f.time)), "sub")

    L.Add(GetString(FURYSHEALERTOOLSET_YOUR_CASTING), "title")
    L.Add(string.format(GetString(FURYSHEALERTOOLSET_CPM_LINE), zo_round(f.cpm)))
    L.Add(string.format(GetString(FURYSHEALERTOOLSET_EARLY_LINE), f.early))
    L.Add(string.format(GetString(FURYSHEALERTOOLSET_HEALING_LINE), HT.Theme.Short(f.healing), HT.Theme.Short(f.hps)))
    L.Add(string.format(GetString(FURYSHEALERTOOLSET_OVERHEAL_LINE), Pct(f.overPct)))
    if f.skills then
        -- Report (2026.12.20.13): raw healing, activity, weaving, back bar.
        L.Add(string.format(GetString(FURYSHEALERTOOLSET_REP_RAW), HT.Theme.Short(f.rawHps)))
        L.Add(string.format(GetString(FURYSHEALERTOOLSET_REP_ACTIVE), Pct(f.active)))
        if f.dips > 0 then L.Add(string.format(GetString(FURYSHEALERTOOLSET_REP_DIPS), f.dips, Seconds(f.dipMs)), "warn") end
        L.Add(string.format(GetString(FURYSHEALERTOOLSET_REP_WOVEN), Pct(f.casts > 0 and f.woven / f.casts or 0)))
        L.Add(string.format(GetString(FURYSHEALERTOOLSET_REP_BACK), Pct(f.back)))
        L.Add(GetString(FURYSHEALERTOOLSET_REP_DEPENDS), "sub")
    end

    L.Add(string.format(GetString(FURYSHEALERTOOLSET_DEATHS_N), #f.deaths), "title")
    for _, d in ipairs(f.deaths) do
        L.Add(string.format(GetString(FURYSHEALERTOOLSET_DIED_AT), d.who, Clock(d.at)), "bad", 10)
        if not d.inRange then L.Add(GetString(FURYSHEALERTOOLSET_WAS_OUT_OF_RANGE), "warn") end
        for _, line in ipairs(d.lines) do
            if line.heal then
                L.Add(string.format(GetString(FURYSHEALERTOOLSET_REVIEW_HEAL), Seconds(line.t), HT.Theme.Num(line.heal)), "good")
            else
                L.Add(string.format(GetString(FURYSHEALERTOOLSET_REVIEW_HEALTH), Seconds(line.t), Pct(line.hp)), "sub")
            end
        end
        if d.healAgo then
            L.Add(string.format(GetString(FURYSHEALERTOOLSET_LAST_HEAL_AGO), Seconds(d.healAgo)))
        else
            L.Add(GetString(FURYSHEALERTOOLSET_NO_HEAL_ON_THEM))
        end
    end

    L.Add(GetString(FURYSHEALERTOOLSET_WHAT_YOU_KEPT_UP), "title")
    if #f.rows == 0 then L.Add(GetString(FURYSHEALERTOOLSET_NOTHING_FOUND_ON_BARS), "sub") end
    for _, r in ipairs(f.rows) do
        L.Add(string.format(GetString(FURYSHEALERTOOLSET_ROW_LINE), r.name, GetString(KIND[r.kind]), Pct(r.pct)),
            r.pct >= 0.8 and "good" or (r.pct < 0.5 and "warn" or nil))
    end

    if f.skills and #f.skills > 0 then
        L.Add(GetString(FURYSHEALERTOOLSET_REP_BY_SKILL), "title")
        for _, k in ipairs(f.skills) do
            L.Add(string.format(GetString(FURYSHEALERTOOLSET_REP_SKILL_LINE), k.name, k.casts, Pct(k.share),
                k.casts > 1 and Seconds(k.gap) or "-"))
        end
    end

    if f.members and #f.members > 0 then
        L.Add(GetString(FURYSHEALERTOOLSET_REP_MEMBERS), "title")
        for _, m in ipairs(f.members) do
            local parts = {}
            for _, b in ipairs(m.buffs) do
                parts[#parts + 1] = string.format(GetString(FURYSHEALERTOOLSET_REP_MEMBER_BUFF), b.name, Pct(b.pct), Pct(b.mine))
            end
            L.Add(m.who .. ": " .. table.concat(parts, "; "), nil)
            if m.far >= 0.2 then L.Add(string.format(GetString(FURYSHEALERTOOLSET_REP_FAR), m.who, Pct(m.far)), "warn") end
        end
    end

    L.Add(GetString(FURYSHEALERTOOLSET_SYNERGIES_YOU_GAVE), "title")
    if #f.syn == 0 then L.Add(GetString(FURYSHEALERTOOLSET_NO_SYNERGIES), "sub") end
    for _, s in ipairs(f.syn) do
        L.Add(string.format(GetString(FURYSHEALERTOOLSET_SYN_LINE), s.name, s.casts))
    end
    if #f.syn > 0 then L.Add(GetString(FURYSHEALERTOOLSET_SYN_WHO_NOTE), "sub") end

    local sv = HT.SV()
    if sv.ohVerve or sv.ohCure or sv.ohMaelstrom or sv.ohOverflow then
        L.Add(GetString(FURYSHEALERTOOLSET_KEEP_OVERHEAL), "title")
        if sv.ohVerve then L.Add(string.format(GetString(FURYSHEALERTOOLSET_OH_VERVE_LINE), f.crux)) end
        if sv.ohCure then L.Add(string.format(GetString(FURYSHEALERTOOLSET_OH_CURE_LINE), f.cure)) end
        if sv.ohMaelstrom then L.Add(string.format(GetString(FURYSHEALERTOOLSET_OH_MAEL_LINE), f.mael)) end
        if sv.ohOverflow then L.Add(string.format(GetString(FURYSHEALERTOOLSET_OH_FLOW_LINE), f.flow)) end
    end

    local x = f.extra
    if x then
        -- More facts (information only): each line only when its own switch was on for that fight.
        local on = x.on or {}
        local function On(key) return x.on == nil or on[key] end
        L.Add(GetString(FURYSHEALERTOOLSET_X_TITLE), "title")
        L.Add(GetString(FURYSHEALERTOOLSET_X_NOTE), "sub")
        if On("xBurst") then L.Add(string.format(GetString(FURYSHEALERTOOLSET_X_BURST), Pct(x.burst))) end
        if On("xFirst") and #x.first > 0 then
            L.Add(GetString(FURYSHEALERTOOLSET_X_FIRST))
            for _, r in ipairs(x.first) do
                L.Add(string.format(GetString(FURYSHEALERTOOLSET_X_FIRST_LINE), r.name,
                    r.at and Seconds(r.at) or GetString(FURYSHEALERTOOLSET_X_NOT_UP)), "sub", 2)
            end
        end
        local onEnemy = On("xOffBalance") or On("xEnchant") or On("xStacks") or On("xArmor")
        if onEnemy and not x.target then
            L.Add(GetString(FURYSHEALERTOOLSET_X_NO_TARGET), "sub")
        elseif onEnemy then
            if On("xOffBalance") then
                if x.obFirst then
                    L.Add(string.format(GetString(FURYSHEALERTOOLSET_X_OB), Pct(x.ob), Pct(x.obMine), Seconds(x.obFirst)))
                else
                    L.Add(GetString(FURYSHEALERTOOLSET_X_OB_NONE))
                end
            end
            if On("xEnchant") then
                for _, e in ipairs(x.ench) do L.Add(string.format(GetString(FURYSHEALERTOOLSET_X_ENCH), e.name, Pct(e.pct))) end
                if #x.ench == 0 and x.hadEnchants then L.Add(GetString(FURYSHEALERTOOLSET_X_ENCH_NONE)) end
            end
            if On("xStacks") and x.stacks then
                if #x.stacks == 0 then L.Add(GetString(FURYSHEALERTOOLSET_X_STACKS_NONE)) end
                for _, st in ipairs(x.stacks) do
                    local parts = {}
                    for _, part in ipairs(st.parts) do
                        parts[#parts + 1] = string.format(GetString(FURYSHEALERTOOLSET_X_STACK_PART), part.n, Pct(part.pct))
                    end
                    L.Add(string.format(GetString(FURYSHEALERTOOLSET_X_STACKS), st.name, table.concat(parts, ", ")))
                end
            end
            if On("xArmor") and x.armorOf then
                L.Add(string.format(GetString(FURYSHEALERTOOLSET_X_ARMOR), HT.Theme.Num(zo_round(x.armorAvg)),
                    HT.Theme.Num(x.armorMax), HT.Theme.Num(x.armorOf)))
            end
        end
        if On("xReach") then
            if #x.reach == 0 then L.Add(GetString(FURYSHEALERTOOLSET_X_REACH_NONE)) end
            for _, r in ipairs(x.reach) do
                L.Add(string.format(GetString(FURYSHEALERTOOLSET_X_REACH), r.name, tostring(zo_round(r.avg * 10) / 10), r.casts))
            end
        end
        if On("xSpike") then
            if x.spikes > 0 then
                L.Add(string.format(GetString(FURYSHEALERTOOLSET_X_SPIKE), x.spikes, Pct(x.spikeAvg), Pct(x.spikeLow)))
            else
                L.Add(GetString(FURYSHEALERTOOLSET_X_SPIKE_NONE))
            end
        end
        if On("xUlt") then L.Add(string.format(GetString(FURYSHEALERTOOLSET_X_ULT), tostring(zo_round(x.ultPm)), x.ults)) end
        if On("xBig") and x.bigN > 0 then
            for _, b in ipairs(x.big) do
                L.Add(string.format(GetString(FURYSHEALERTOOLSET_X_BIG), x.bigN, b.name, b.n))
            end
        end
    end

    L.Add(GetString(FURYSHEALERTOOLSET_RESOURCES), "title")
    L.Add(string.format(GetString(FURYSHEALERTOOLSET_LOWEST_LINE), Pct(f.lowMag), Pct(f.lowStam)))
    L.Add(string.format(GetString(FURYSHEALERTOOLSET_DRY_LINE), Seconds(f.dryMs)))
    if f.fullMs then L.Add(string.format(GetString(FURYSHEALERTOOLSET_REP_FULL), Seconds(f.fullMs))) end
    L.Done()
end

function HT.ShowSummary(index)
    if not win then Build() end
    shown = index or 1
    Fill()
    HT.ShowWindow(win)
end

HT.Fight.OnEnd(function(record)
    local sv = HT.SV()
    if record.kept and sv.summaryOpen and not HT.Test.Running() then HT.ShowSummary(1) end
    if win and not win:IsHidden() then Fill() end
end)
