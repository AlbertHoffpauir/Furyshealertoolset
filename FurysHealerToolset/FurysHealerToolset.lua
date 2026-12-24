-- Fury's Healer Toolset
-- Tools for healers, each one a switch on the settings page. Nothing runs until you turn it on.

FurysHealerToolset = {}
local HT = FurysHealerToolset

HT.name    = "FurysHealerToolset"
HT.title   = "Fury's Healer Toolset"
HT.version = "2026.12.24.03"

HT.defaults = {
    welcomed = false,
    alphaPending = true,        -- the Alpha test pop-up shows once, before Start here
    walkthroughPending = true,  -- Start here opens over the window the first time it opens
    moving = false,             -- the boxes can be dragged (off again at every load)
    namesAs = "account",        -- players by "account" (@name) or "character"

    -- Fights
    fightsOn = false,           -- keep fights
    fightsOpen = false,         -- open the fight after it ends
    fightsBossOnly = true,
    fightsHealerOnly = false,   -- keep fights only while your group role is Healer
    fightsMinSeconds = 20,
    encounterLog = false,       -- turn the game's encounter log on in group dungeons and trials
    -- More facts (information only), one switch per line: fight summary lines, and xMundus in Setup check
    xBurst = false, xFirst = false, xOffBalance = false, xEnchant = false, xReach = false,
    xSpike = false, xUlt = false, xBig = false, xStacks = false, xArmor = false,
    xMundus = false,
    fights = {},                -- newest first, up to 10

    -- Test
    cards = {},                 -- Healer Qualification Cards, newest first
    cardCount = 0,
}

-- More facts (information only): the fight summary's switches, one per line.
HT.X_REPORT = { "xBurst", "xFirst", "xOffBalance", "xEnchant", "xReach", "xSpike", "xUlt", "xBig", "xStacks", "xArmor" }
function HT.AnyFacts()
    local sv = HT.SV()
    for _, key in ipairs(HT.X_REPORT) do
        if sv[key] then return true end
    end
    return false
end

-- "Where are you as a healer?"
local STEPS = {
    { key = "start",   name = GetString(SI_LIBFURY_STEP_STARTING_OUT),
      text = GetString(SI_FURYSHEALERTOOLSET_STEP_STARTING_OUT_TEXT),
      on = { "alertsOn", "keepOn", "resOn", "fightsOn", "fightsOpen" } },
    { key = "dungeon", name = GetString(SI_LIBFURY_STEP_DUNGEONS),
      text = GetString(SI_FURYSHEALERTOOLSET_STEP_DUNGEONS_TEXT),
      on = { "gridOn", "debOn", "rhythmOn", "liveOn" } },
    { key = "trial",   name = GetString(SI_LIBFURY_W_TRIALS),
      text = GetString(SI_FURYSHEALERTOOLSET_STEP_TRIALS_TEXT),
      on = { "setsOn", "trkOn" } },
}

-- "What each part does" (/fheal guide), also the Overview of the Healer Toolset window.
HT.START_SECTIONS = {
    { title = GetString(SI_FURYSHEALERTOOLSET_GUIDE_1_TITLE), lines = {
        GetString(SI_FURYSHEALERTOOLSET_GUIDE_1_A), GetString(SI_FURYSHEALERTOOLSET_GUIDE_1_B),
            GetString(SI_FURYSHEALERTOOLSET_GUIDE_1_C) } },
    { title = GetString(SI_FURYSHEALERTOOLSET_GUIDE_2_TITLE), lines = {
        GetString(SI_FURYSHEALERTOOLSET_GUIDE_2_A), GetString(SI_FURYSHEALERTOOLSET_GUIDE_2_B),
            GetString(SI_FURYSHEALERTOOLSET_GUIDE_2_C) } },
    { title = GetString(SI_FURYSHEALERTOOLSET_GUIDE_3_TITLE), lines = {
        GetString(SI_FURYSHEALERTOOLSET_GUIDE_3_A), GetString(SI_FURYSHEALERTOOLSET_GUIDE_3_B),
            GetString(SI_FURYSHEALERTOOLSET_GUIDE_3_C) } },
    { title = GetString(SI_FURYSHEALERTOOLSET_GUIDE_4_TITLE), lines = {
        GetString(SI_FURYSHEALERTOOLSET_GUIDE_4_A), GetString(SI_FURYSHEALERTOOLSET_GUIDE_4_B) } },
    { title = GetString(SI_FURYSHEALERTOOLSET_GUIDE_5_TITLE), lines = {
        GetString(SI_FURYSHEALERTOOLSET_GUIDE_5_A) } },
    { title = GetString(SI_FURYSHEALERTOOLSET_GUIDE_6_TITLE), lines = {
        GetString(SI_FURYSHEALERTOOLSET_GUIDE_6_A), GetString(SI_FURYSHEALERTOOLSET_GUIDE_6_B),
            GetString(SI_FURYSHEALERTOOLSET_GUIDE_6_C) } },
    { title = GetString(SI_FURYSHEALERTOOLSET_GUIDE_7_TITLE), lines = {
        GetString(SI_FURYSHEALERTOOLSET_GUIDE_7_A), GetString(SI_FURYSHEALERTOOLSET_GUIDE_7_B) } },
    { title = GetString(SI_FURYSHEALERTOOLSET_GUIDE_8_TITLE), lines = {
        GetString(SI_FURYSHEALERTOOLSET_GUIDE_8_A) } },
}

local ALERTS = { alertLow = "low", alertCleanse = "cleanse", alertDead = "dead", alertDry = "dry", alertDrop = "drop",
    alertRange = "range", heavySelf = "heavySelf", heavyGroup = "heavyGroup" }
local KEEP = { keepHots = "hots", keepBuffs = "buffs", keepDebuffs = "debuffs", keepSynergies = "synergies", keepSets = "sets",
    keepSynTaken = "took", ohVerve = "verve", ohCure = "cure", ohMaelstrom = "maelstrom", ohOverflow = "overflow" }
local LIVE = { liveTime = "time", liveHps = "hps", liveRaw = "raw", liveOver = "over" }
-- Lines of the What you keep up box that belong to another box now.
local MOVED = { { "keepLapse", "alerts", "off" }, { "keepPotion", "alerts", "potion" }, { "keepCasting", "rhythm", "casting" } }
local FIGHTS = { summaryOn = "fightsOn", summaryOpen = "fightsOpen", summaryBossOnly = "fightsBossOnly",
    summaryHealerOnly = "fightsHealerOnly", summaryMinSeconds = "fightsMinSeconds" }
local ALERTS_W, ALERTS_H = 330, 188   -- the size the Alerts box had

-- Saved settings of older versions.
local function Upgrade(sv)
    local Roles, saved = LibFury.Roles, LibFury.sv
    if sv.trkSeen and saved then
        saved.trkSeen = saved.trkSeen or sv.trkSeen
        sv.trkSeen = nil
    end
    Roles.MoveFields(sv, FIGHTS)
    if sv.alertLow ~= nil and sv.alertsX and not sv.alertsCorner then
        local scale = (sv.alertsScale or 100) / 200
        sv.alertsX, sv.alertsY, sv.alertsCorner = zo_round(sv.alertsX - ALERTS_W * scale), zo_round(sv.alertsY - ALERTS_H * scale), true
    end
    Roles.FieldsToLines(sv, "alerts", ALERTS)
    Roles.FieldsToLines(sv, "keep", KEEP)
    Roles.FieldsToLines(sv, "live", LIVE)
    for _, move in ipairs(MOVED) do
        local field, to, line = unpack(move)
        if sv[field] and sv.keepOn then Roles.LineToBox(sv, "keep", to, line, "HealerOnly") end
        sv[field] = nil
    end
    if sv.gridCols then
        sv.gridLines = {}
        for _, name in ipairs(Roles.Pieces.GRID_START) do sv.gridLines[name] = true end
        for name, on in pairs(sv.gridCols) do sv.gridLines[name] = on == true end
        sv.gridCols = nil
    end
end

-- Boxes, windows, moving, when a box shows, steps, Start here, slash command, settings page and load are
-- the same in Fury's Tank, Healer and DPS Toolset: LibFury.Roles.Toolset adds them to HT.
LibFury.Roles.Toolset(HT, {
    key = "healer", role = LFG_ROLE_HEAL, short = "Healer Toolset",
    slash = "/fheal", longSlash = "/furyheal", saved = "FurysHealerToolset_SV", cards = "cards",
    only = "HealerOnly", test = SI_FURYSHEALERTOOLSET_HEALER_TEST, testTip = SI_FURYSHEALERTOOLSET_HEALER_TEST_TIP,
    fightsTip = SI_FURYSHEALERTOOLSET_FIGHT_SUMMARY_TIP,
    steps = STEPS, upgrade = Upgrade,
    stepPicked = function() HT.RefreshPage() end,
    guide = { intro = GetString(SI_FURYSHEALERTOOLSET_GUIDE_INTRO), sections = HT.START_SECTIONS },
    alpha = { text = GetString(SI_FURYSHEALERTOOLSET_ALPHA_TEXT),
        url = "https://www.esoui.com/downloads/info5265-FurysHealerToolset.html#comments" },
    fight = function(from, to) return HT.Fights.Side(from, to) end,
    open = function(from, to) return HT.Fights.Open(from, to) end,
    check = function(code, account) return HT.Test.CheckText(code, account) end,
    help = { SI_FURYSHEALERTOOLSET_HELP_TEST, SI_FURYSHEALERTOOLSET_HELP_SKILLS, SI_FURYSHEALERTOOLSET_HELP_IDS },
    commands = {
        summary = function() HT.ShowSummary() end,
        test = function() HT.Test.ShowTest() end,
        card = function() HT.Test.ShowLastCard() end,
        verify = function(rest) HT.Test.Verify(rest) end,
        skills = function() HT.Skills.Print(HT.Msg) end,
        ids = function() HT.Skills.PrintIds(HT.Msg) end,
    },
    -- The "Before the pull" tile in Fury's Command Center (an optional addon), shared with Tank Toolset
    -- through LibFury: food, mundus, empty skill and champion slots, only while you queue or are grouped
    -- in a dungeon or trial.
    activated = function()
        if FurysCommandCenter then LibFury.Ready:Tile(FurysCommandCenter, HT.Theme.MENU_NAME) end
    end,
})

-- Encounter log: with the switch on, the game's encounter log turns on in group dungeons and
-- trials (for players who upload their logs) and back off when you leave, if this turned it on.
-- HT.SV().logByUs remembers (over /reloadui) that this turned the log on.
local function LogOff()
    if HT.SV().logByUs then
        HT.SV().logByUs = nil
        if IsEncounterLogEnabled() then
            SetEncounterLogEnabled(false)
            HT.Msg(GetString(SI_FURYSHEALERTOOLSET_ENCLOG_OFF))
        end
    end
end

-- The log is turned on once per dungeon or trial you enter (the zone is remembered), so turning it off
-- yourself inside sticks until you leave; it was turned on again on every settings refresh and every
-- loading screen.
local logListening, logZone = nil, nil   -- nil: the first refresh always acts
local function EncounterLog()
    if not HT.SV().encounterLog then return end
    -- A group dungeon (it has a difficulty) or a trial; not delves or public dungeons.
    local instance = GetCurrentZoneDungeonDifficulty() ~= DUNGEON_DIFFICULTY_NONE or IsPlayerInRaid()
    if instance then
        local zone = GetZoneId(GetUnitZoneIndex("player"))
        if zone == logZone then return end
        logZone = zone
        if not IsEncounterLogEnabled() then
            SetEncounterLogEnabled(true)
            HT.SV().logByUs = true
            HT.Msg(GetString(SI_FURYSHEALERTOOLSET_ENCLOG_ON))
        end
    else
        logZone = nil
        LogOff()
    end
end

-- Listen for zone changes only while the switch is on; turning it on acts right away, turning it
-- off turns the log back off if this turned it on. Only when the switch changes, not on every refresh.
HT.OnRefresh(function()
    local on = HT.SV().encounterLog == true
    if on == logListening then return end
    logListening = on
    if on then
        EVENT_MANAGER:RegisterForEvent(HT.name .. "Log", EVENT_PLAYER_ACTIVATED, EncounterLog)
        EncounterLog()
    else
        EVENT_MANAGER:UnregisterForEvent(HT.name .. "Log", EVENT_PLAYER_ACTIVATED)
        logZone = nil
        LogOff()
    end
end)
