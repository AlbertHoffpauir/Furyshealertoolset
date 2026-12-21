-- Fury's Healer Toolset - one reader for the fight
-- Everything else asks here: your casts and heals, overheal, what you keep up, your group's
-- health, and deaths. It only listens while a feature that needs it is on (or a test runs).
--
-- A fight starts when you enter combat and ends after 3 seconds out of combat. Then it becomes a
-- record (for the fight summary and the test):
--   casts       your skill presses (light and heavy attacks don't count); per minute
--   healing     healing done and overheal (the game's own overflow number)
--   early       early recasts: a heal over time or buff of yours cast again with over a third
--               of its time left
--   rows        what you kept up (Skills.lua), as a share of the fight
--   synergies   synergy skills you cast
--   deaths      for each death: the last 5 seconds of the player's health and your heals on them
--   resources   your lowest magicka and stamina, and time spent dry (2% or less)
--   overheal    the overheal trackers (Ink-Scribe's Verve, Spell Power Cure, Maligalig's
--               Maelstrom, Enlivening Overflow)

local HT = FurysHealerToolset
local FI = {}
HT.Fight = FI

local NAME = "FurysHealerToolset_Fight"
local TICK = 200            -- ms between samples
local UPTIME_EVERY = 3      -- uptime is read every 3rd sample (600 ms)
local OUT_GRACE = 3000      -- out of combat this long ends the fight
local REVIEW_MS = 5000      -- a death review looks back this far
local KEEP_MS = 6000        -- health and heals are kept this long
local WINDOW_MS = 5000      -- report: raw healing and activity in 5 second windows
local FULL = 0.99           -- report: main resource counts as full at 99%
local MAX_SKILLS = 12       -- report: skills listed in healing by skill
local DRY = 0.02
local MAX_FIGHTS = 10
local VERVE_TOTAL = 100000  -- Ink-Scribe's Verve: heal or overheal this much for a Crux (Albert 2026-12-20, in game)
local CURE_MS = 5000        -- Spell Power Cure: Major Courage for 5 seconds
local MAELSTROM_CD = 10000  -- Maligalig's Maelstrom: once every 10 seconds
local OVERFLOW_MS = 6000    -- Enlivening Overflow: recovery for 6 seconds

local HEALS = { ACTION_RESULT_HEAL, ACTION_RESULT_CRITICAL_HEAL, ACTION_RESULT_HOT_TICK, ACTION_RESULT_HOT_TICK_CRITICAL }
local DIRECT = { [ACTION_RESULT_HEAL] = true, [ACTION_RESULT_CRITICAL_HEAL] = true }

local listening = false
local F           -- the fight now (nil out of a fight)
local sk          -- what your skills and sets give (Skills.Scan), read at the fight's start
local outToken = 0
local endListeners = {}

local function Clean(name) return zo_strformat("<<1>>", name) end

-- The skill scan only while a fight runs; between fights Alerts and Resources rescan on their own.
function FI.Current() return F, F and sk or nil end
function FI.OnEnd(fn) endListeners[#endListeners + 1] = fn end

-- The enemy to read your debuffs on: the first living boss, or a hostile enemy under the crosshair.
local BOSS_TAGS = {}
for i = 1, BOSS_RANK_ITERATION_END do BOSS_TAGS[i] = "boss" .. i end
function HT.TargetUnit()
    for _, tag in ipairs(BOSS_TAGS) do
        if DoesUnitExist(tag) and not IsUnitDead(tag) then return tag end
    end
    if DoesUnitExist("reticleover") and not IsUnitPlayer("reticleover") and not IsUnitDead("reticleover")
        and GetUnitReaction("reticleover") == UNIT_REACTION_HOSTILE then
        return "reticleover"
    end
    return nil
end

------------------------------------------------------------------------------
-- Uptime: share of the fight a row was up, judged against the most a limited set effect can be.
------------------------------------------------------------------------------
function FI.Rows(fight, skills)
    local list = {}
    if not fight or not skills or fight.samples == 0 then return list end
    for _, row in ipairs(skills.rows) do
        local share = (fight.up[row.key] or 0) / fight.samples
        -- A set's "once every N seconds" limit only when no slotted skill also gives this effect.
        local limit = not row.fromSkill and skills.limits[row.name] or nil
        if limit then share = math.min(1, share / (limit.dur / limit.cd)) end
        -- A class passive's effect that never showed this fight (it may only reach others) is left out.
        if not (row.passive and share == 0) then list[#list + 1] = { key = row.key, name = row.name, kind = row.kind, pct = share, limited = limit ~= nil } end
    end
    table.sort(list, function(a, b)
        if a.pct ~= b.pct then return a.pct > b.pct end
        return a.name < b.name
    end)
    return list
end

------------------------------------------------------------------------------
-- Events
------------------------------------------------------------------------------
local function Overheal(o, now, target, overflow, direct, amount)
    o.verve = o.verve + amount
    while o.verve >= VERVE_TOTAL do
        o.verve = o.verve - VERVE_TOTAL
        o.crux = o.crux + 1
    end
    if overflow <= 0 then return end
    if now - (o.cureAt[target] or -CURE_MS) >= CURE_MS then o.cure = o.cure + 1 end
    o.cureAt[target] = now
    if now - (o.flowAt[target] or -OVERFLOW_MS) >= OVERFLOW_MS then o.flow = o.flow + 1 end
    o.flowAt[target] = now
    if direct and now - o.maelAt >= MAELSTROM_CD then
        o.maelAt = now
        o.mael = o.mael + 1
    end
end

local healNames = {}         -- raw ability name -> its formatted name (formatted once)
local function OnHeal(_, result, isError, abilityName, _, _, _, _, targetName, _, hitValue, _, _, _, _, _, _, overflow)
    if isError or not F then return end
    overflow = overflow or 0
    local now = GetFrameTimeMilliseconds()
    F.healing = F.healing + hitValue
    F.overheal = F.overheal + overflow
    -- Report: raw healing (overheal included) by skill and by 5 second window.
    local raw = hitValue + overflow
    local skill = healNames[abilityName]
    if not skill then
        skill = zo_strformat(SI_ABILITY_NAME, abilityName)
        healNames[abilityName] = skill
    end
    if skill ~= "" then F.rawBy[skill] = (F.rawBy[skill] or 0) + raw end
    local window = math.floor((now - F.startMs) / WINDOW_MS) + 1
    F.rawWin[window] = (F.rawWin[window] or 0) + raw
    local target = Clean(targetName)
    local list = F.heals[target]
    if not list then
        list = {}
        F.heals[target] = list
    end
    list[#list + 1] = { t = now, v = hitValue }
    while #list > 0 and now - list[1].t > KEEP_MS do table.remove(list, 1) end
    Overheal(F.oh, now, target, overflow, DIRECT[result] == true, hitValue + overflow)
end

local function OnSlotUsed(_, slot)
    if not F then return end
    local now = GetFrameTimeMilliseconds()
    if slot == 1 then F.lightAt = now return end   -- a light attack
    if slot < 3 or slot > 8 then return end
    local id = HT.Skills.SlotAbility(slot, GetActiveHotbarCategory())
    if not id or id == 0 then return end
    -- A light attack since your last skill: this cast was woven.
    if F.lightAt > F.castAt then F.woven = F.woven + 1 end
    F.castAt = now
    F.casts = F.casts + 1
    -- Report: casts and the longest gap between two casts, by skill; windows with a cast.
    local name = zo_strformat(SI_ABILITY_NAME, GetAbilityName(id))
    local by = F.castBy[name]
    if not by then
        by = { n = 0, at = now, gap = 0 }
        F.castBy[name] = by
    end
    if by.n > 0 and now - by.at > by.gap then by.gap = now - by.at end
    by.n, by.at = by.n + 1, now
    F.activeWin[math.floor((now - F.startMs) / WINDOW_MS) + 1] = true
    if HT.Skills.Cast(sk, id, now) then F.early = F.early + 1 end
    for _, row in ipairs(sk.byAbility[id] or {}) do
        if row.kind == "synergy" then F.syn[row.name] = (F.syn[row.name] or 0) + 1 end
    end
end

local function Review(tag, now)
    local key = Clean(GetUnitName(tag))
    local lines = {}
    local health = F.health[key] or {}
    for _, s in ipairs(health) do
        if now - s.t <= REVIEW_MS then lines[#lines + 1] = { t = s.t - now, hp = s.hp } end
    end
    local lastHeal
    for _, h in ipairs(F.heals[key] or {}) do
        if now - h.t <= REVIEW_MS then lines[#lines + 1] = { t = h.t - now, heal = h.v } end
        lastHeal = h.t
    end
    table.sort(lines, function(a, b) return a.t < b.t end)
    return {
        who = HT.Who(tag), at = now - F.startMs, lines = lines,
        healAgo = lastHeal and (now - lastHeal) or nil,
        inRange = tag == "player" or IsUnitInGroupSupportRange(tag),
    }
end

local function OnDeath(_, tag, isDead)
    if not F or not isDead then return end
    if tag ~= "player" and not string.find(tag, "^group%d") then return end
    if tag ~= "player" and AreUnitsEqual(tag, "player") then tag = "player" end
    for _, d in ipairs(F.deaths) do
        if d.tag == tag and F.startMs + d.at > GetFrameTimeMilliseconds() - 2000 then return end
    end
    local d = Review(tag, GetFrameTimeMilliseconds())
    d.tag = tag
    F.deaths[#F.deaths + 1] = d
end

-- Report: your group buffs (the Group buffs box's columns) on each member, boss time only.
local function Members()
    local cols = {}
    for _, buff in ipairs(HT.GRID_BUFFS) do
        if HT.GridColOn(buff) then cols[#cols + 1] = HT.EffectName(buff.name) end
    end
    if #cols == 0 then return end
    F.cols = cols
    for _, tag in ipairs(HT.GroupTags()) do
        local who = HT.Who(tag)
        local m = F.members[who]
        if not m then
            m = { samples = 0, far = 0, has = {}, mine = {} }
            F.members[who] = m
        end
        m.samples = m.samples + 1
        if tag ~= "player" and not IsUnitInGroupSupportRange(tag) then
            m.far = m.far + 1
        else
            local has = {}
            for index = 1, GetNumBuffs(tag) do
                local name, _, _, _, _, _, _, _, _, _, _, _, byMe = GetUnitBuffInfo(tag, index)
                name = zo_strformat(SI_ABILITY_NAME, name)
                if byMe then has[name] = "me" elseif not has[name] then has[name] = "other" end
            end
            for _, col in ipairs(cols) do
                if has[col] then m.has[col] = (m.has[col] or 0) + 1 end
                if has[col] == "me" then m.mine[col] = (m.mine[col] or 0) + 1 end
            end
        end
    end
end

local function Sample()
    if not F then return end
    local now = GetFrameTimeMilliseconds()
    F.ticks = F.ticks + 1
    for _, tag in ipairs(HT.GroupTags()) do
        local cur, max = GetUnitPower(tag, POWERTYPE_HEALTH)
        local key = Clean(GetUnitName(tag))
        local list = F.health[key]
        if not list then
            list = {}
            F.health[key] = list
        end
        list[#list + 1] = { t = now, hp = max > 0 and cur / max or 0 }
        while #list > 0 and now - list[1].t > KEEP_MS do table.remove(list, 1) end
    end
    local mainMax, mainShare = -1, 1
    for _, power in ipairs({ POWERTYPE_MAGICKA, POWERTYPE_STAMINA }) do
        local cur, max = GetUnitPower("player", power)
        local share = max > 0 and cur / max or 1
        if share < F.low[power] then F.low[power] = share end
        if max > mainMax then mainMax, mainShare = max, share end
    end
    -- Time dry counts your main resource only (the bigger pool, as the test does).
    if mainShare <= DRY then F.dryMs = F.dryMs + TICK end
    if mainShare >= FULL then F.fullMs = F.fullMs + TICK end
    if GetActiveHotbarCategory() == HOTBAR_CATEGORY_BACKUP then F.backTicks = F.backTicks + 1 end
    if not F.boss then
        for _, tag in ipairs(BOSS_TAGS) do
            if DoesUnitExist(tag) then
                F.boss = Clean(GetUnitName(tag))
                break
            end
        end
    end
    if F.ticks % UPTIME_EVERY == 0 then
        local up = HT.Skills.Up(sk, now, HT.TargetUnit())
        F.nowUp = up                  -- what is up right now (the lapse warning reads it)
        if DoesUnitExist("boss1") and (HT.SV().summaryOn or HT.Test.Running()) then Members() end
        F.samples = F.samples + 1
        for key in pairs(up) do F.up[key] = (F.up[key] or 0) + 1 end
    end
end

------------------------------------------------------------------------------
-- Start and end of a fight
------------------------------------------------------------------------------
local function Start()
    sk = HT.Skills.Scan()
    local now = GetFrameTimeMilliseconds()
    F = {
        startMs = now, time = os.time(), zone = zo_strformat("<<1>>", GetUnitZone("player")),
        casts = 0, woven = 0, lightAt = 0, castAt = 0, early = 0, healing = 0, overheal = 0, syn = {}, heals = {}, health = {}, deaths = {},
        ticks = 0, samples = 0, up = {}, dryMs = 0, fullMs = 0, backTicks = 0,
        rawBy = {}, rawWin = {}, castBy = {}, activeWin = {}, members = {},
        low = { [POWERTYPE_MAGICKA] = 1, [POWERTYPE_STAMINA] = 1 },
        oh = { verve = 0, crux = 0, cure = 0, cureAt = {}, flow = 0, flowAt = {}, mael = 0, maelAt = -MAELSTROM_CD },
    }
    EVENT_MANAGER:RegisterForUpdate(NAME, TICK, Sample)
end

-- The fight as a record to keep (no live tables in it).
local function Record(fight, skills, ms)
    local minutes = ms / 60000
    local syn = {}
    for name, n in pairs(fight.syn) do syn[#syn + 1] = { name = name, casts = n } end
    table.sort(syn, function(a, b) return a.name < b.name end)
    local deaths = {}
    for _, d in ipairs(fight.deaths) do
        deaths[#deaths + 1] = { who = d.who, at = d.at, lines = d.lines, healAgo = d.healAgo, inRange = d.inRange }
    end
    local total = fight.healing + fight.overheal
    -- Report numbers.
    local windows = math.max(1, math.ceil(ms / WINDOW_MS))
    local active, dips, dipMs = 0, 0, 0
    local perWindow = total / windows
    for w = 1, windows do
        if fight.activeWin[w] then active = active + 1 end
        -- A dip: a whole window under half your average raw healing.
        if w < windows and (fight.rawWin[w] or 0) < perWindow / 2 then
            dips = dips + 1
            dipMs = dipMs + WINDOW_MS
        end
    end
    local bySkill = {}
    for name, raw in pairs(fight.rawBy) do
        local by = fight.castBy[name]
        bySkill[#bySkill + 1] = { name = name, share = total > 0 and raw / total or 0, casts = by and by.n or 0, gap = by and by.gap or 0 }
    end
    for name, by in pairs(fight.castBy) do
        if not fight.rawBy[name] then bySkill[#bySkill + 1] = { name = name, share = 0, casts = by.n, gap = by.gap } end
    end
    table.sort(bySkill, function(a, b)
        if a.share ~= b.share then return a.share > b.share end
        return a.name < b.name
    end)
    while #bySkill > MAX_SKILLS do table.remove(bySkill) end
    local members = {}
    for who, m in pairs(fight.members) do
        local buffs = {}
        for _, col in ipairs(fight.cols or {}) do
            buffs[#buffs + 1] = { name = col, pct = m.samples > 0 and (m.has[col] or 0) / m.samples or 0,
                                  mine = m.samples > 0 and (m.mine[col] or 0) / m.samples or 0 }
        end
        members[#members + 1] = { who = who, far = m.samples > 0 and m.far / m.samples or 0, buffs = buffs }
    end
    table.sort(members, function(a, b) return a.who < b.who end)
    return {
        time = fight.time, zone = fight.zone, boss = fight.boss, ms = ms,
        casts = fight.casts, woven = fight.woven, cpm = minutes > 0 and fight.casts / minutes or 0, early = fight.early,
        healing = fight.healing, overheal = fight.overheal, hps = ms > 0 and fight.healing * 1000 / ms or 0,
        overPct = total > 0 and fight.overheal / total or 0,
        rows = FI.Rows(fight, skills), syn = syn, deaths = deaths,
        lowMag = fight.low[POWERTYPE_MAGICKA], lowStam = fight.low[POWERTYPE_STAMINA], dryMs = fight.dryMs,
        crux = fight.oh.crux, cure = fight.oh.cure, mael = fight.oh.mael, flow = fight.oh.flow,
        rawHps = ms > 0 and total * 1000 / ms or 0, active = active / windows, dips = dips, dipMs = dipMs,
        fullMs = fight.fullMs, back = fight.ticks > 0 and fight.backTicks / fight.ticks or 0,
        skills = bySkill, members = members,
    }
end

local function Finish(grace)
    if not F then return end
    EVENT_MANAGER:UnregisterForUpdate(NAME)
    local fight, skills = F, sk
    F = nil
    local ms = GetFrameTimeMilliseconds() - fight.startMs - (grace or 0)
    if ms < 3000 then return end
    local record = Record(fight, skills, ms)
    local sv = HT.SV()
    if sv.summaryOn and (fight.boss or not sv.summaryBossOnly) and ms >= sv.summaryMinSeconds * 1000
        and HT.RoleOk("summaryHealerOnly") then
        table.insert(sv.fights, 1, record)
        while #sv.fights > MAX_FIGHTS do table.remove(sv.fights) end
        record.kept = true
    end
    for _, fn in ipairs(endListeners) do fn(record, fight, skills) end
end

local function OnCombat(_, inCombat)
    outToken = outToken + 1
    if inCombat then
        if not F then Start() end
        return
    end
    local token = outToken
    zo_callLater(function()
        if token == outToken and not IsUnitInCombat("player") then Finish(OUT_GRACE) end
    end, OUT_GRACE)
end

-- For the test: end the fight now (its record goes to the listeners).
function FI.EndNow()
    outToken = outToken + 1
    Finish()
    -- Still fighting (the test passed mid-fight): the boxes start a fresh fight right away.
    if listening and IsUnitInCombat("player") then Start() end
end

-- Bars or gear changed mid-fight: a new scan, keeping the timers of rows that are still there.
local function Rescan()
    if not F then return end
    local old = sk
    sk = HT.Skills.Scan()
    if old then
        for _, row in ipairs(sk.rows) do
            local before = old.byKey[row.key]
            if before then row.untilMs = before.untilMs end
        end
    end
end

local function Listen(on)
    if on == listening then return end
    listening = on
    if on then
        EVENT_MANAGER:RegisterForEvent(NAME, EVENT_PLAYER_COMBAT_STATE, OnCombat)
        EVENT_MANAGER:RegisterForEvent(NAME, EVENT_ACTION_SLOT_ABILITY_USED, OnSlotUsed)
        EVENT_MANAGER:RegisterForEvent(NAME, EVENT_UNIT_DEATH_STATE_CHANGED, OnDeath)
        EVENT_MANAGER:RegisterForEvent(NAME, EVENT_ACTION_SLOTS_ALL_HOTBARS_UPDATED, Rescan)
        for i, result in ipairs(HEALS) do
            local name = NAME .. "Heal" .. i
            EVENT_MANAGER:RegisterForEvent(name, EVENT_COMBAT_EVENT, OnHeal)
            EVENT_MANAGER:AddFilterForEvent(name, EVENT_COMBAT_EVENT, REGISTER_FILTER_COMBAT_RESULT, result,
                REGISTER_FILTER_SOURCE_COMBAT_UNIT_TYPE, COMBAT_UNIT_TYPE_PLAYER)
        end
        if IsUnitInCombat("player") and not F then Start() end
    else
        EVENT_MANAGER:UnregisterForEvent(NAME, EVENT_PLAYER_COMBAT_STATE)
        EVENT_MANAGER:UnregisterForEvent(NAME, EVENT_ACTION_SLOT_ABILITY_USED)
        EVENT_MANAGER:UnregisterForEvent(NAME, EVENT_UNIT_DEATH_STATE_CHANGED)
        EVENT_MANAGER:UnregisterForEvent(NAME, EVENT_ACTION_SLOTS_ALL_HOTBARS_UPDATED)
        for i in ipairs(HEALS) do EVENT_MANAGER:UnregisterForEvent(NAME .. "Heal" .. i, EVENT_COMBAT_EVENT) end
        EVENT_MANAGER:UnregisterForUpdate(NAME)
        F, sk = nil, nil
        outToken = outToken + 1
    end
end

function FI.Refresh()
    local sv = HT.SV()
    Listen((sv.keepOn or sv.summaryOn or sv.alertsOn or HT.Test.Running()) == true)
end
HT.OnRefresh(FI.Refresh)

------------------------------------------------------------------------------
-- /fheal debug: a chat line for each heavy-hit warning, cleanse alert and death review.
------------------------------------------------------------------------------
local debugOn = false
function HT.Debug() return debugOn end
function HT.ToggleDebug()
    debugOn = not debugOn
    HT.Msg(debugOn and GetString(FURYSHEALERTOOLSET_DEBUG_ON) or GetString(FURYSHEALERTOOLSET_DEBUG_OFF))
end
