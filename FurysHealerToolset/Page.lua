-- Fury's Healer Toolset - what the Healer Toolset window (/fheal) has of its own; the window itself is LibFury's
-- (Page.lua there), the same for every role.

local HT = FurysHealerToolset

local SCAN_MS = 10000      -- out of a fight your bars are read again this often
local KIND = {
    hot = SI_FURYSHEALERTOOLSET_KIND_HOT, buff = SI_FURYSHEALERTOOLSET_KIND_BUFF, debuff = SI_FURYSHEALERTOOLSET_KIND_DEBUFF,
    synergy = SI_FURYSHEALERTOOLSET_KIND_SYNERGY, set = SI_FURYSHEALERTOOLSET_KIND_SET,
}
local STATS = {
    STAT_MAGICKA_MAX, STAT_MAGICKA_REGEN_COMBAT, STAT_SPELL_POWER, STAT_HEALING_DONE,
    STAT_STAMINA_MAX, STAT_STAMINA_REGEN_COMBAT,
}

local scan, scanAt
local function Skills()
    local _, inFight = HT.Fight.Current()
    if inFight then return inFight end
    local now = GetFrameTimeMilliseconds()
    if not scan or now - scanAt > SCAN_MS then scan, scanAt = HT.Skills.Cached(), now end
    return scan
end

-- Your stats, and what your bars, passives and gear give the group.
local function Own(lines, line)
    lines.Add(GetString(SI_LIBFURY_YOUR_STATS), "title")
    for _, stat in ipairs(STATS) do
        local name = zo_strformat("<<1>>", GetString("SI_DERIVEDSTATS", stat))
        if stat == STAT_HEALING_DONE then
            -- The plain stat reads 0; the character sheet's Healing Done is an advanced stat (a percent).
            local _, _, percent = GetAdvancedStatValue(ADVANCED_STAT_DISPLAY_TYPE_HEALING_DONE)
            lines.Add(string.format(line, name, zo_strformat(SI_STAT_VALUE_PERCENT, percent)))
        else
            lines.Add(string.format(line, name, HT.Theme.Num(GetPlayerStat(stat))))
        end
    end
    lines.Add(GetString(SI_FURYSHEALERTOOLSET_PAGE_GIVES), "title")
    local rows = Skills().rows
    if #rows == 0 then lines.Add(GetString(SI_FURYSHEALERTOOLSET_NOTHING_FOUND_ON_BARS), "sub") end
    for _, row in ipairs(rows) do lines.Add(string.format(line, row.name, GetString(KIND[row.kind]))) end
end

local function LastFight(lines)
    local f = HT.SV().fights[1]
    if not f then return false end
    local T = HT.Theme
    lines.Add(string.format(GetString(SI_LIBFURY_TRK_FIGHT_HEAD), f.boss or f.zone, LibFury.Clock(f.ms), T.DateTime(f.time)), "sub")
    lines.Add(string.format(GetString(SI_FURYSHEALERTOOLSET_CPM_LINE), zo_round(f.cpm)))
    lines.Add(string.format(GetString(SI_FURYSHEALERTOOLSET_HEALING_LINE), T.Short(f.healing), T.Short(f.hps)))
    lines.Add(string.format(GetString(SI_FURYSHEALERTOOLSET_OVERHEAL_LINE), zo_round((f.overPct or 0) * 100) .. "%"))
    lines.Add(string.format(GetString(SI_FURYSHEALERTOOLSET_DEATHS_N), #f.deaths), #f.deaths > 0 and "bad" or nil)
    return true
end

LibFury.Roles.Page(HT, { own = Own, last = LastFight, parts = {
    { "alertsOn", SI_LIBFURY_ALERTS }, { "liveOn", SI_LIBFURY_LIVE_TITLE }, { "debOn", SI_LIBFURY_BOX_DEBUFFS },
    { "summaryOn", SI_LIBFURY_FIGHTS }, { "gridOn", SI_FURYSHEALERTOOLSET_GRID_TITLE }, { "resOn", SI_FURYSHEALERTOOLSET_HORN },
    { "setsOn", SI_LIBFURY_BOX_SETS }, { "keepOn", SI_LIBFURY_KEEP_TITLE }, { "trkOn", SI_LIBFURY_TRK_TITLE },
} })
