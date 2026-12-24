-- Fury's Healer Toolset - settings page (Settings > Addons > Fury's Healer Toolset).
-- One box per feature; inside each, what it shows, then when it shows, then its look.

local HT = FurysHealerToolset

local Switch, Slider, Choice = HT.Switch, HT.Slider, HT.Choice
local Box, Off, When, Look = HT.OptionBox, HT.Off, HT.When, HT.Look

-- Heavy-hit sound: which one, and a button to hear it.
local function SoundPick(disabled)
    local names, keys = HT.HeavySoundChoices()
    local pick = Choice("heavySoundKey", GetString(SI_LIBFURY_W_SOUND), GetString(SI_LIBFURY_W_WHICH_GAME_SOUND_PLAYS_PICKING_ONE),
        names, keys, disabled)
    pick.setFunc = function(value)
        HT.SV().heavySoundKey = value
        HT.PlayHeavySound(value)
    end
    return pick
end

local function SoundTest()
    return HT.Option("heavySoundTest", { type = "button", name = GetString(SI_LIBFURY_W_TEST), width = "half",
        tooltip = GetString(SI_LIBFURY_W_PLAYS_THE_CHOSEN_SOUND_ONCE_SO), func = function() HT.PlayHeavySound() end })
end

local function TrackerLook()
    return Choice("trkLook", GetString(SI_FURYSHEALERTOOLSET_TRK_LOOK), GetString(SI_FURYSHEALERTOOLSET_TRK_LOOK_TIP),
        { GetString(SI_FURYSHEALERTOOLSET_TRK_LOOK_ROWS), GetString(SI_FURYSHEALERTOOLSET_TRK_LOOK_NARROW) }, { "rows", "narrow" },
        Off("trkOn"))
end

local function LiveLook()
    return Choice("liveLook", GetString(SI_FURYSHEALERTOOLSET_TRK_LOOK), GetString(SI_FURYSHEALERTOOLSET_LIVE_LOOK_TIP),
        { GetString(SI_FURYSHEALERTOOLSET_LIVE_LOOK_COLUMN), GetString(SI_FURYSHEALERTOOLSET_LIVE_LOOK_STRIP) }, { "column", "strip" },
        Off("liveOn"))
end

-- More facts (information only): one switch per line. Fight summary lines need the summary on;
-- the mundus line shows in Setup check.
local FACTS = {
    { "xBurst", "BURST" }, { "xFirst", "FIRST" }, { "xOffBalance", "OB" }, { "xEnchant", "ENCH" },
    { "xStacks", "STACKS" }, { "xArmor", "ARMOR" }, { "xReach", "REACH" }, { "xSpike", "SPIKE" },
    { "xUlt", "ULT" }, { "xBig", "BIG" }, { "xMundus", "MUNDUS" },
}
HT.FACTS = FACTS
local function FactSwitches()
    local list = {}
    for _, f in ipairs(FACTS) do
        list[#list + 1] = Switch(f[1], GetString(_G["SI_FURYSHEALERTOOLSET_XS_" .. f[2]]),
            GetString(_G["SI_FURYSHEALERTOOLSET_XS_" .. f[2] .. "_TIP"]),
            f[1] ~= "xMundus" and Off("summaryOn") or nil)
    end
    return list
end

function HT.SettingsPage()
    local alertsOff, keepOff = Off("alertsOn"), Off("keepOn")
    local function HeavyOff()
        local sv = HT.SV()
        return not sv.alertsOn or not (sv.heavySelf or sv.heavyGroup)
    end

    local gridCols = {}
    for _, buff in ipairs(HT.GRID_BUFFS) do
        gridCols[#gridCols + 1] = { type = "checkbox", name = HT.EffectName(buff.name),
            tooltip = string.format(GetString(SI_FURYSHEALERTOOLSET_GRID_COL_TIP), HT.EffectName(buff.name)),
            getFunc = function() return HT.GridColOn(buff) end,
            setFunc = function(value)
                HT.SV().gridCols[buff.name] = value
                HT.RefreshAll()
            end,
            default = buff.on == true, disabled = Off("gridOn") }
    end
    HT.gridColOptions = gridCols

    local move, reset = HT.PlaceButtons()
    return {
        { type = "description", text = GetString(SI_FURYSHEALERTOOLSET_SETTINGS_INTRO) },
        { type = "button", name = GetString(SI_FURYSHEALERTOOLSET_START_HERE), width = "half",
          tooltip = GetString(SI_FURYSHEALERTOOLSET_START_HERE_TIP), func = function() HT.ShowWalkthrough() end },
        { type = "button", name = GetString(SI_FURYSHEALERTOOLSET_FIGHT_SUMMARY), width = "half",
          tooltip = GetString(SI_FURYSHEALERTOOLSET_FIGHT_SUMMARY_TIP), func = function() HT.ShowSummary() end },
        move, reset,
        { type = "button", name = GetString(SI_FURYSHEALERTOOLSET_HEALER_TEST), width = "half",
          tooltip = GetString(SI_FURYSHEALERTOOLSET_HEALER_TEST_TIP), func = function() HT.Test.ShowTest() end },

        Box(GetString(SI_FURYSHEALERTOOLSET_WHERE_ARE_YOU), GetString(SI_FURYSHEALERTOOLSET_WHERE_ARE_YOU_TIP), {
            HT.StepButtons(),
        }, nil, true),

        Box(GetString(SI_FURYSHEALERTOOLSET_ALERTS), GetString(SI_FURYSHEALERTOOLSET_ALERTS_TIP), {
            { heading = GetString(SI_FURYSHEALERTOOLSET_WHAT_IT_SHOWS),
              Switch("alertsOn", GetString(SI_FURYSHEALERTOOLSET_SHOW_ALERTS), GetString(SI_FURYSHEALERTOOLSET_SHOW_ALERTS_TIP)),
              Switch("alertLow", GetString(SI_FURYSHEALERTOOLSET_ALERT_LOW), GetString(SI_FURYSHEALERTOOLSET_ALERT_LOW_TIP), alertsOff),
              Slider("lowSelf", GetString(SI_FURYSHEALERTOOLSET_LOW_SELF), GetString(SI_FURYSHEALERTOOLSET_LOW_SELF_TIP), 10, 90, 5,
                  alertsOff),
              Slider("lowTank", GetString(SI_FURYSHEALERTOOLSET_LOW_TANK), GetString(SI_FURYSHEALERTOOLSET_LOW_TANK_TIP), 10, 90, 5,
                  alertsOff),
              Slider("lowOther", GetString(SI_FURYSHEALERTOOLSET_LOW_OTHER), GetString(SI_FURYSHEALERTOOLSET_LOW_OTHER_TIP), 10, 90, 5,
                  alertsOff),
              Switch("alertCleanse", GetString(SI_FURYSHEALERTOOLSET_ALERT_CLEANSE), GetString(SI_FURYSHEALERTOOLSET_ALERT_CLEANSE_TIP),
                  alertsOff),
              Switch("cleanseNeedSkill", GetString(SI_FURYSHEALERTOOLSET_CLEANSE_NEED_SKILL),
                  GetString(SI_FURYSHEALERTOOLSET_CLEANSE_NEED_SKILL_TIP), alertsOff),
              Switch("alertDead", GetString(SI_FURYSHEALERTOOLSET_ALERT_DEAD), GetString(SI_FURYSHEALERTOOLSET_ALERT_DEAD_TIP), alertsOff),
              Switch("alertDry", GetString(SI_FURYSHEALERTOOLSET_ALERT_DRY), GetString(SI_FURYSHEALERTOOLSET_ALERT_DRY_TIP), alertsOff),
              Slider("dryPct", GetString(SI_FURYSHEALERTOOLSET_DRY_PCT), GetString(SI_FURYSHEALERTOOLSET_DRY_PCT_TIP), 5, 50, 5, alertsOff),
              Switch("alertDrop", GetString(SI_FURYSHEALERTOOLSET_ALERT_DROP), GetString(SI_FURYSHEALERTOOLSET_ALERT_DROP_TIP), alertsOff),
              Switch("alertRange", GetString(SI_FURYSHEALERTOOLSET_ALERT_RANGE), GetString(SI_FURYSHEALERTOOLSET_ALERT_RANGE_TIP),
                  alertsOff) },
            { heading = GetString(SI_FURYSHEALERTOOLSET_HEAVY_HITS),
              { type = "description", text = GetString(SI_FURYSHEALERTOOLSET_HEAVY_INTRO) },
              Switch("heavySelf", GetString(SI_FURYSHEALERTOOLSET_HEAVY_SELF), GetString(SI_FURYSHEALERTOOLSET_HEAVY_SELF_TIP), alertsOff),
              Switch("heavyGroup", GetString(SI_FURYSHEALERTOOLSET_HEAVY_GROUP), GetString(SI_FURYSHEALERTOOLSET_HEAVY_GROUP_TIP),
                  alertsOff),
              Slider("heavyMinMs", GetString(SI_FURYSHEALERTOOLSET_HEAVY_MIN), GetString(SI_FURYSHEALERTOOLSET_HEAVY_MIN_TIP), 500, 3000,
                  100, HeavyOff),
              Switch("heavySound", GetString(SI_FURYSHEALERTOOLSET_HEAVY_SOUND), GetString(SI_FURYSHEALERTOOLSET_HEAVY_SOUND_TIP), HeavyOff),
              SoundPick(function() return HeavyOff() or not HT.SV().heavySound end),
              SoundTest() },
            When("alerts"),
            Look("alerts"),
        }, "alertsOn"),

        Box(GetString(SI_LIBFURY_W_CHARACTERS), GetString(SI_LIBFURY_CHAR_BOX_TIP), { HT.chars.Controls() }),

        Box(GetString(SI_FURYSHEALERTOOLSET_KEEP_TITLE), GetString(SI_FURYSHEALERTOOLSET_KEEP_TIP), {
            { heading = GetString(SI_FURYSHEALERTOOLSET_WHAT_IT_SHOWS),
              Switch("keepOn", GetString(SI_FURYSHEALERTOOLSET_SHOW_KEEP), GetString(SI_FURYSHEALERTOOLSET_SHOW_KEEP_TIP)),
              Switch("keepHots", GetString(SI_FURYSHEALERTOOLSET_KEEP_HOTS), GetString(SI_FURYSHEALERTOOLSET_KEEP_HOTS_TIP), keepOff),
              Switch("keepBuffs", GetString(SI_FURYSHEALERTOOLSET_KEEP_BUFFS), GetString(SI_FURYSHEALERTOOLSET_KEEP_BUFFS_TIP), keepOff),
              Switch("keepDebuffs", GetString(SI_FURYSHEALERTOOLSET_KEEP_DEBUFFS), GetString(SI_FURYSHEALERTOOLSET_KEEP_DEBUFFS_TIP),
                  keepOff),
              Switch("keepSynergies", GetString(SI_FURYSHEALERTOOLSET_KEEP_SYNERGIES), GetString(SI_FURYSHEALERTOOLSET_KEEP_SYNERGIES_TIP),
                  keepOff),
              Switch("keepSets", GetString(SI_FURYSHEALERTOOLSET_KEEP_SETS), GetString(SI_FURYSHEALERTOOLSET_KEEP_SETS_TIP), keepOff),
              Switch("keepLapse", GetString(SI_FURYSHEALERTOOLSET_KEEP_LAPSE), GetString(SI_FURYSHEALERTOOLSET_KEEP_LAPSE_TIP), keepOff),
              Switch("keepCasting", GetString(SI_FURYSHEALERTOOLSET_KEEP_CASTING_SWITCH), GetString(SI_FURYSHEALERTOOLSET_KEEP_CASTING_TIP),
                  keepOff),
              Switch("keepPotion", GetString(SI_FURYSHEALERTOOLSET_KEEP_POTION), GetString(SI_FURYSHEALERTOOLSET_KEEP_POTION_TIP), keepOff),
              Switch("keepSynTaken", GetString(SI_FURYSHEALERTOOLSET_KEEP_SYN_TAKEN), GetString(SI_FURYSHEALERTOOLSET_KEEP_SYN_TAKEN_TIP),
                  keepOff) },
            { heading = GetString(SI_FURYSHEALERTOOLSET_KEEP_OVERHEAL),
              { type = "description", text = GetString(SI_FURYSHEALERTOOLSET_OVERHEAL_INTRO) },
              Switch("ohVerve", GetString(SI_FURYSHEALERTOOLSET_VERVE), GetString(SI_FURYSHEALERTOOLSET_VERVE_TIP), keepOff),
              Switch("ohCure", HT.SetName(HT.SET_SPELL_POWER_CURE), GetString(SI_FURYSHEALERTOOLSET_CURE_TIP), keepOff),
              Switch("ohMaelstrom", HT.SetName(HT.SET_MALIGALIG), GetString(SI_FURYSHEALERTOOLSET_MAELSTROM_TIP), keepOff),
              Switch("ohOverflow", GetString(SI_FURYSHEALERTOOLSET_OVERFLOW), GetString(SI_FURYSHEALERTOOLSET_OVERFLOW_TIP), keepOff) },
            When("keep"),
            Look("keep"),
        }, "keepOn"),

        Box(GetString(SI_FURYSHEALERTOOLSET_GRID_TITLE), GetString(SI_FURYSHEALERTOOLSET_GRID_TIP), {
            { heading = GetString(SI_FURYSHEALERTOOLSET_WHAT_IT_SHOWS),
              Switch("gridOn", GetString(SI_FURYSHEALERTOOLSET_SHOW_GRID), GetString(SI_FURYSHEALERTOOLSET_SHOW_GRID_TIP)),
              Switch("gridOnlyMissing", GetString(SI_FURYSHEALERTOOLSET_GRID_ONLY_MISSING),
                  GetString(SI_FURYSHEALERTOOLSET_GRID_ONLY_MISSING_TIP), Off("gridOn")) },
            { heading = GetString(SI_FURYSHEALERTOOLSET_GRID_COLUMNS), unpack(gridCols) },
            When("grid"),
            Look("grid"),
        }, "gridOn"),

        Box(GetString(SI_FURYSHEALERTOOLSET_SETUP_DEBUFFS), GetString(SI_FURYSHEALERTOOLSET_DEB_TIP), {
            { heading = GetString(SI_FURYSHEALERTOOLSET_WHAT_IT_SHOWS),
              Switch("debOn", GetString(SI_FURYSHEALERTOOLSET_SHOW_DEB), GetString(SI_FURYSHEALERTOOLSET_SHOW_DEB_TIP)) },
            When("deb"),
            Look("deb"),
        }, "debOn"),

        Box(GetString(SI_FURYSHEALERTOOLSET_TRK_TITLE), GetString(SI_FURYSHEALERTOOLSET_TRK_TIP), {
            { heading = GetString(SI_FURYSHEALERTOOLSET_WHAT_IT_SHOWS),
              Switch("trkOn", GetString(SI_FURYSHEALERTOOLSET_TRK_SHOW), GetString(SI_FURYSHEALERTOOLSET_TRK_SHOW_TIP)),
              { type = "button", name = GetString(SI_FURYSHEALERTOOLSET_TRK_PICK), tooltip = GetString(SI_FURYSHEALERTOOLSET_TRK_PICK_TIP),
                func = function() HT.ShowPage("trackers") end, width = "half" } },
            When("trk"),
            Look("trk", TrackerLook()),
        }, "trkOn"),

        Box(GetString(SI_FURYSHEALERTOOLSET_LIVE_TITLE), GetString(SI_FURYSHEALERTOOLSET_LIVE_TIP), {
            { heading = GetString(SI_FURYSHEALERTOOLSET_WHAT_IT_SHOWS),
              Switch("liveOn", GetString(SI_FURYSHEALERTOOLSET_LIVE_SHOW), GetString(SI_FURYSHEALERTOOLSET_LIVE_SHOW_TIP)),
              Switch("liveTime", GetString(SI_FURYSHEALERTOOLSET_LIVE_TIME), GetString(SI_FURYSHEALERTOOLSET_LIVE_TIME_TIP), Off("liveOn")),
              Switch("liveHps", GetString(SI_FURYSHEALERTOOLSET_LIVE_HPS), GetString(SI_FURYSHEALERTOOLSET_LIVE_HPS_TIP), Off("liveOn")),
              Switch("liveRaw", GetString(SI_FURYSHEALERTOOLSET_LIVE_RAW), GetString(SI_FURYSHEALERTOOLSET_LIVE_RAW_TIP), Off("liveOn")),
              Switch("liveOver", GetString(SI_FURYSHEALERTOOLSET_KEEP_OVERHEAL), GetString(SI_FURYSHEALERTOOLSET_LIVE_OVER_TIP),
                  Off("liveOn")) },
            When("live"),
            Look("live", LiveLook()),
        }, "liveOn"),

        Box(GetString(SI_FURYSHEALERTOOLSET_HORN), GetString(SI_FURYSHEALERTOOLSET_SHOW_HORN_TIP), {
            { heading = GetString(SI_FURYSHEALERTOOLSET_WHAT_IT_SHOWS),
              Switch("resOn", GetString(SI_FURYSHEALERTOOLSET_SHOW_HORN), GetString(SI_FURYSHEALERTOOLSET_SHOW_HORN_TIP)) },
            When("res"),
            Look("res"),
        }, "resOn"),

        Box(GetString(SI_FURYSHEALERTOOLSET_SETS_TITLE), GetString(SI_FURYSHEALERTOOLSET_SETS_TIP), {
            { heading = GetString(SI_FURYSHEALERTOOLSET_WHAT_IT_SHOWS),
              Switch("setsOn", GetString(SI_FURYSHEALERTOOLSET_SHOW_SETS), GetString(SI_FURYSHEALERTOOLSET_SHOW_SETS_TIP)) },
            When("sets"),
            Look("sets"),
        }, "setsOn"),

        Box(GetString(SI_FURYSHEALERTOOLSET_FIGHT_SUMMARY), GetString(SI_FURYSHEALERTOOLSET_FIGHT_SUMMARY_TIP), {
            { heading = GetString(SI_FURYSHEALERTOOLSET_WHAT_IT_SHOWS),
              Switch("summaryOn", GetString(SI_FURYSHEALERTOOLSET_KEEP_FIGHTS), GetString(SI_FURYSHEALERTOOLSET_KEEP_FIGHTS_TIP)),
              Switch("summaryBossOnly", GetString(SI_FURYSHEALERTOOLSET_BOSS_ONLY), GetString(SI_FURYSHEALERTOOLSET_BOSS_ONLY_TIP),
                  Off("summaryOn")),
              Switch("summaryHealerOnly", GetString(SI_FURYSHEALERTOOLSET_ONLY_HEALER_ROLE),
                  GetString(SI_FURYSHEALERTOOLSET_SUMMARY_HEALER_ONLY_TIP), Off("summaryOn")),
              Slider("summaryMinSeconds", GetString(SI_FURYSHEALERTOOLSET_MIN_SECONDS), GetString(SI_FURYSHEALERTOOLSET_MIN_SECONDS_TIP), 5,
                  120, 5, Off("summaryOn")) },
            { heading = GetString(SI_FURYSHEALERTOOLSET_X_HEADING), unpack(FactSwitches()) },
            { heading = GetString(SI_LIBFURY_TOOL_WHEN),
              Switch("summaryOpen", GetString(SI_FURYSHEALERTOOLSET_OPEN_AFTER), GetString(SI_FURYSHEALERTOOLSET_OPEN_AFTER_TIP),
                  Off("summaryOn")),
              Switch("encounterLog", GetString(SI_FURYSHEALERTOOLSET_LOG_SWITCH), GetString(SI_FURYSHEALERTOOLSET_LOG_SWITCH_TIP)) },
            { heading = GetString(SI_FURYSHEALERTOOLSET_PLAYERS),
              Choice("namesAs", GetString(SI_FURYSHEALERTOOLSET_SHOW_PLAYERS_AS), GetString(SI_FURYSHEALERTOOLSET_SHOW_PLAYERS_AS_TIP),
                  { GetString(SI_FURYSHEALERTOOLSET_ACCOUNT), GetString(SI_FURYSHEALERTOOLSET_CHARACTER) }, { "account", "character" }),
              { type = "button", name = GetString(SI_LIBFURY_W_DELETE_ALL_FIGHTS),
                  tooltip = GetString(SI_FURYSHEALERTOOLSET_DELETE_FIGHTS_TIP),
                isDangerous = true, warning = GetString(SI_FURYSHEALERTOOLSET_DELETE_FIGHTS_TIP),
                func = function() HT.SV().fights = {} end, width = "half" } },
        }, "summaryOn"),

        Box(GetString(SI_FURYSHEALERTOOLSET_PLACES), GetString(SI_FURYSHEALERTOOLSET_PLACES_TIP), { { HT.PlaceButtons() } }),
    }
end
