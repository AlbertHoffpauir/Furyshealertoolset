-- Fury's Healer Toolset
-- Tools for healers, each one a switch on the settings page. Nothing runs until you turn it on.

FurysHealerToolset = {}
local HT = FurysHealerToolset

HT.name    = "FurysHealerToolset"
HT.title   = "Fury's Healer Toolset"
HT.version = "2026.12.24.02"

HT.defaults = {
    welcomed = false,
    alphaPending = true,        -- the Alpha test pop-up shows once, before Start here
    walkthroughPending = true,  -- Start here opens over the window the first time it opens
    moving = false,             -- the boxes can be dragged (off again at every load)
    namesAs = "account",        -- players by "account" (@name) or "character"

    -- Alerts
    alertsOn = false,
    alertLow = true,            -- low health
    lowSelf = 35, lowTank = 50, lowOther = 40,   -- % of max health
    alertCleanse = true,        -- a group member has a harmful effect you can cleanse
    cleanseNeedSkill = true,    -- only when you have a cleanse slotted
    alertDead = true,           -- a group member is dead
    alertDry = true,            -- your magicka or stamina is low
    dryPct = 20,
    alertDrop = true,           -- one of your buffs or heals over time is about to drop
    alertRange = true,          -- how many group members are out of your heal range
    heavySelf = false,          -- heavy hit coming at you
    heavyGroup = false,         -- heavy hit coming at a group member
    heavyMinMs = 1000,          -- shortest cast time that counts as a heavy hit
    heavySound = false,
    heavySoundKey = "DUEL_BOUNDARY_WARNING",
    alertsHealerOnly = false,   -- only while your group role is Healer
    alertsCombatOnly = false, alertsStay = false,
    alertsScale = 100,
    alertsX = 0, alertsY = -400,

    -- What you keep up
    keepOn = false,
    keepCombatOnly = true, keepStay = false,   -- Stay: after a fight the box stays until the next one
    keepHealerOnly = false,
    keepHots = true, keepBuffs = true, keepDebuffs = true, keepSynergies = true, keepSets = true,
    keepLapse = false, keepCasting = false, keepPotion = false, keepSynTaken = false,
    ohVerve = false, ohCure = false, ohMaelstrom = false, ohOverflow = false,   -- overheal trackers
    keepScale = 100,
    keepX = 740, keepY = 40,

    -- Group buffs
    gridOn = false,
    gridCols = {},              -- key = true for a column turned on (empty at first: the defaults)
    gridHealerOnly = false,
    gridCombatOnly = false, gridStay = false,
    gridOnlyMissing = false,   -- show only the members missing a buff (or out of range)
    gridScale = 100,
    gridX = 740, gridY = -290,

    -- Enemy debuffs
    debOn = false,
    debHealerOnly = false,
    debCombatOnly = false, debStay = false,
    debScale = 100,
    debX = -510, debY = -200,

    -- Your trackers: effects you pick on the Trackers tab
    trkOn = false,
    trkCombatOnly = false, trkStay = false,
    trkHealerOnly = false,
    trkScale = 100,
    trkLook = "rows",           -- "rows", or "narrow" for a slim column of icons and numbers
    trkX = 740, trkY = 350,
    trackers = {},              -- { side = "self"/"group"/"enemy", name, icon, missing, mine, sound, combat,
                                --   trig, trigIcon = the trigger you picked: a skill, or with trigSide
                                --   ("self"/"enemy") an effect of yours }
                                -- trkSeen: the effects of the last fight (Trackers.lua), nil at first

    -- Set timers
    setsOn = false,
    setsCombatOnly = false, setsStay = false,
    setsHealerOnly = false,
    setsScale = 100,
    setsX = -510, setsY = 0,

    -- Resources
    resOn = false,
    resCombatOnly = false, resStay = false,
    resHealerOnly = false,
    resScale = 100,
    resX = -510, resY = 100,

    -- Live numbers
    liveOn = false,
    liveTime = true, liveHps = true, liveRaw = true, liveOver = true,
    liveLook = "column",        -- "column" or "strip"
    liveCombatOnly = false, liveStay = false,
    liveHealerOnly = false,
    liveScale = 100,
    liveX = -510, liveY = 200,

    -- Fight summary
    summaryOn = false,          -- keep fights for the summary
    summaryOpen = false,        -- open the summary after a fight
    summaryBossOnly = true,
    summaryHealerOnly = false,  -- keep fights only while your group role is Healer
    summaryMinSeconds = 20,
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

-- Names of players: @account (the default) or character, from a unit tag.
function HT.Who(tag)
    if HT.SV().namesAs == "character" then return zo_strformat("<<1>>", GetUnitName(tag)) end
    local account = GetUnitDisplayName(tag)
    if account == "" then return zo_strformat("<<1>>", GetUnitName(tag)) end
    return account
end

-- The group's tags, or just "player" when you are alone.
local SOLO = { "player" }
function HT.GroupTags()
    local n = GetGroupSize()
    if n == 0 then return SOLO end
    local tags = {}
    for i = 1, n do tags[i] = GetGroupUnitTagByIndex(i) end
    return tags
end

function HT.IsTank(tag)
    return GetGroupMemberSelectedRole(tag) == LFG_ROLE_TANK
end

-- "Where are you as a healer?"
local STEPS = {
    { key = "start",   name = GetString(SI_FURYSHEALERTOOLSET_STEP_STARTING_OUT),
      text = GetString(SI_FURYSHEALERTOOLSET_STEP_STARTING_OUT_TEXT),
      on = { "alertsOn", "heavySelf", "keepOn", "keepLapse", "resOn", "summaryOn", "summaryOpen" } },
    { key = "dungeon", name = GetString(SI_FURYSHEALERTOOLSET_STEP_DUNGEONS),
      text = GetString(SI_FURYSHEALERTOOLSET_STEP_DUNGEONS_TEXT),
      on = { "gridOn", "debOn", "keepCasting" } },
    { key = "trial",   name = GetString(SI_LIBFURY_W_TRIALS),
      text = GetString(SI_FURYSHEALERTOOLSET_STEP_TRIALS_TEXT),
      on = { "heavyGroup", "setsOn", "keepPotion", "keepSynTaken", "trkOn" } },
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

-- The boxes on the game screen, by the start of their saved fields (alertsOn, alertsX, ...).
local BOXES = { "alerts", "keep", "grid", "deb", "trk", "sets", "res", "live" }

local function Fights() HT.ShowSummary() end

-- Boxes, windows, moving, when a box shows, steps, Start here, slash command, settings page and load are
-- the same in Fury's Tank, Healer and DPS Toolset: LibFury.Roles.Toolset adds them to HT.
LibFury.Roles.Toolset(HT, {
    key = "healer", role = LFG_ROLE_HEAL, short = "Healer Toolset",
    slash = "/fheal", longSlash = "/furyheal", saved = "FurysHealerToolset_SV", cards = "cards",
    welcome = SI_FURYSHEALERTOOLSET_WELCOME,
    only = "HealerOnly", onlyText = SI_FURYSHEALERTOOLSET_ONLY_HEALER_ROLE, onlyTip = SI_FURYSHEALERTOOLSET_ONLY_HEALER_ROLE_TIP,
    boxes = BOXES, places = BOXES, steps = STEPS,
    stepPicked = function()
        HT.RefreshPage("overview")
        HT.RefreshPage("learn")
    end,
    guide = { intro = GetString(SI_FURYSHEALERTOOLSET_GUIDE_INTRO), sections = HT.START_SECTIONS },
    alpha = { text = GetString(SI_FURYSHEALERTOOLSET_ALPHA_TEXT),
        url = "https://www.esoui.com/downloads/info5265-FurysHealerToolset.html#comments" },
    fight = function(from, to) return HT.Fights.Side(from, to) end,
    open = function(from, to) return HT.Fights.Open(from, to) end,
    check = function(code, account) return HT.Test.CheckText(code, account) end,
    help = { SI_FURYSHEALERTOOLSET_HELP_MAIN, SI_FURYSHEALERTOOLSET_HELP_FIGHT, SI_FURYSHEALERTOOLSET_HELP_TEST,
        SI_FURYSHEALERTOOLSET_HELP_TRACKERS, SI_FURYSHEALERTOOLSET_HELP_CARD, SI_FURYSHEALERTOOLSET_HELP_VERIFY,
        SI_FURYSHEALERTOOLSET_HELP_SKILLS, SI_FURYSHEALERTOOLSET_HELP_IDS, SI_FURYSHEALERTOOLSET_HELP_DEBUG },
    commands = {
        [""] = function() HT.ShowStart() end,
        fight = Fights, fights = Fights, summary = Fights,
        test = function() HT.Test.ShowTest() end,
        card = function() HT.Test.ShowLastCard() end,
        verify = function(rest) HT.Test.Verify(rest) end,
        trackers = function() HT.ShowPage("trackers") end,
        skills = function() HT.PrintSkills() end,
        ids = function() HT.CheckEffectIds() end,
        debug = function() HT.ToggleDebug() end,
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
