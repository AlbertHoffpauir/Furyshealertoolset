-- Fury's Healer Toolset - Battle Box (drawn by LibFury's Live.lua): your healing as the fight goes, from the
-- same count as the Fights tab. After the fight it keeps the last numbers until the next one starts.

local HT = FurysHealerToolset

local FIRST_MS = 1000            -- "per second" is not read over less than this
local numbers = { ms = 0, hps = 0, rawHps = 0, overPct = 0 }

local function PerSecond(field)
    return function(now) return HT.Theme.Short(zo_round(now[field])) end
end

local LINES = {
    { "liveTime", SI_LIBFURY_LIVE_TIME, SI_LIBFURY_LIVE_TIME_TIP, function(now) return LibFury.Clock(now.ms) end },
    { "liveHps", SI_FURYSHEALERTOOLSET_LIVE_HPS, SI_FURYSHEALERTOOLSET_LIVE_HPS_TIP, PerSecond("hps") },
    { "liveRaw", SI_FURYSHEALERTOOLSET_LIVE_RAW, SI_FURYSHEALERTOOLSET_LIVE_RAW_TIP, PerSecond("rawHps") },
    { "liveOver", SI_FURYSHEALERTOOLSET_KEEP_OVERHEAL, SI_FURYSHEALERTOOLSET_LIVE_OVER_TIP,
        function(now) return zo_round(now.overPct * 100) .. "%" end },
}

local function Read()
    local fight = HT.Fight.Current()
    if not fight then return end
    local ms = GetFrameTimeMilliseconds() - fight.startMs
    local seconds = math.max(ms, FIRST_MS) / 1000
    local total = fight.healing + fight.overheal
    numbers.ms = ms
    numbers.hps = fight.healing / seconds
    numbers.rawHps = total / seconds
    numbers.overPct = total > 0 and fight.overheal / total or 0
end

-- The finished fight's own numbers, so the box and the Fights tab agree.
HT.Fight.OnEnd(function(record)
    numbers.ms, numbers.hps, numbers.rawHps, numbers.overPct = record.ms, record.hps, record.rawHps, record.overPct
end)

LibFury.Roles.BattleBox(HT, SI_FURYSHEALERTOOLSET_LIVE_TIP, LINES, numbers, Read)
