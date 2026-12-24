-- Fury's Healer Toolset - settings page (Settings > Addons > Fury's Healer Toolset).
-- One box per feature; inside each, what it shows, then when it shows, then its look.

local HT = FurysHealerToolset

local Switch, Slider, Choice, Off = HT.Switch, HT.Slider, HT.Choice, HT.Off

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

-- What the alerts box shows, and the warnings before a heavy hit.
local function AlertsBox()
    local off = Off("alertsOn")
    local function HeavyOff()
        local sv = HT.SV()
        return not sv.alertsOn or not (sv.heavySelf or sv.heavyGroup)
    end
    return HT.PartBox("alerts", SI_LIBFURY_ALERTS, SI_FURYSHEALERTOOLSET_SHOW_ALERTS_TIP, {
        Switch("alertLow", GetString(SI_FURYSHEALERTOOLSET_ALERT_LOW), GetString(SI_FURYSHEALERTOOLSET_ALERT_LOW_TIP), off),
        Slider("lowSelf", GetString(SI_FURYSHEALERTOOLSET_LOW_SELF), GetString(SI_FURYSHEALERTOOLSET_LOW_SELF_TIP), 10, 90, 5, off),
        Slider("lowTank", GetString(SI_FURYSHEALERTOOLSET_LOW_TANK), GetString(SI_FURYSHEALERTOOLSET_LOW_TANK_TIP), 10, 90, 5, off),
        Slider("lowOther", GetString(SI_FURYSHEALERTOOLSET_LOW_OTHER), GetString(SI_FURYSHEALERTOOLSET_LOW_OTHER_TIP), 10, 90, 5, off),
        Switch("alertCleanse", GetString(SI_FURYSHEALERTOOLSET_ALERT_CLEANSE), GetString(SI_FURYSHEALERTOOLSET_ALERT_CLEANSE_TIP), off),
        Switch("cleanseNeedSkill", GetString(SI_FURYSHEALERTOOLSET_CLEANSE_NEED_SKILL),
            GetString(SI_FURYSHEALERTOOLSET_CLEANSE_NEED_SKILL_TIP), off),
        Switch("alertDead", GetString(SI_FURYSHEALERTOOLSET_ALERT_DEAD), GetString(SI_FURYSHEALERTOOLSET_ALERT_DEAD_TIP), off),
        Switch("alertDry", GetString(SI_LIBFURY_RUNNING_DRY), GetString(SI_FURYSHEALERTOOLSET_ALERT_DRY_TIP), off),
        Slider("dryPct", GetString(SI_LIBFURY_DRY_PCT), GetString(SI_FURYSHEALERTOOLSET_DRY_PCT_TIP), 5, 50, 5, off),
        Switch("alertDrop", GetString(SI_FURYSHEALERTOOLSET_ALERT_DROP), GetString(SI_FURYSHEALERTOOLSET_ALERT_DROP_TIP), off),
        Switch("alertRange", GetString(SI_FURYSHEALERTOOLSET_ALERT_RANGE), GetString(SI_FURYSHEALERTOOLSET_ALERT_RANGE_TIP), off),
    }, { heading = GetString(SI_FURYSHEALERTOOLSET_HEAVY_HITS),
        { type = "description", text = GetString(SI_FURYSHEALERTOOLSET_HEAVY_INTRO) },
        Switch("heavySelf", GetString(SI_FURYSHEALERTOOLSET_HEAVY_SELF), GetString(SI_FURYSHEALERTOOLSET_HEAVY_SELF_TIP), off),
        Switch("heavyGroup", GetString(SI_FURYSHEALERTOOLSET_HEAVY_GROUP), GetString(SI_FURYSHEALERTOOLSET_HEAVY_GROUP_TIP), off),
        Slider("heavyMinMs", GetString(SI_FURYSHEALERTOOLSET_HEAVY_MIN), GetString(SI_FURYSHEALERTOOLSET_HEAVY_MIN_TIP), 500, 3000, 100,
            HeavyOff),
        Switch("heavySound", GetString(SI_FURYSHEALERTOOLSET_HEAVY_SOUND), GetString(SI_FURYSHEALERTOOLSET_HEAVY_SOUND_TIP), HeavyOff),
        SoundPick(function() return HeavyOff() or not HT.SV().heavySound end),
        SoundTest() })
end

local function KeepBox()
    local off = Off("keepOn")
    return HT.PartBox("keep", SI_LIBFURY_KEEP_TITLE, SI_FURYSHEALERTOOLSET_SHOW_KEEP_TIP, {
        Switch("keepHots", GetString(SI_FURYSHEALERTOOLSET_KEEP_HOTS), GetString(SI_FURYSHEALERTOOLSET_KEEP_HOTS_TIP), off),
        Switch("keepBuffs", GetString(SI_FURYSHEALERTOOLSET_KEEP_BUFFS), GetString(SI_FURYSHEALERTOOLSET_KEEP_BUFFS_TIP), off),
        Switch("keepDebuffs", GetString(SI_LIBFURY_BOX_DEBUFFS), GetString(SI_FURYSHEALERTOOLSET_KEEP_DEBUFFS_TIP), off),
        Switch("keepSynergies", GetString(SI_LIBFURY_SYNERGIES), GetString(SI_FURYSHEALERTOOLSET_KEEP_SYNERGIES_TIP), off),
        Switch("keepSets", GetString(SI_FURYSHEALERTOOLSET_KEEP_SETS), GetString(SI_FURYSHEALERTOOLSET_KEEP_SETS_TIP), off),
        Switch("keepLapse", GetString(SI_FURYSHEALERTOOLSET_KEEP_LAPSE), GetString(SI_FURYSHEALERTOOLSET_KEEP_LAPSE_TIP), off),
        Switch("keepCasting", GetString(SI_FURYSHEALERTOOLSET_KEEP_CASTING_SWITCH), GetString(SI_FURYSHEALERTOOLSET_KEEP_CASTING_TIP), off),
        Switch("keepPotion", GetString(SI_LIBFURY_POTION_READY), GetString(SI_FURYSHEALERTOOLSET_KEEP_POTION_TIP), off),
        Switch("keepSynTaken", GetString(SI_FURYSHEALERTOOLSET_KEEP_SYN_TAKEN), GetString(SI_FURYSHEALERTOOLSET_KEEP_SYN_TAKEN_TIP), off),
    }, { heading = GetString(SI_FURYSHEALERTOOLSET_KEEP_OVERHEAL),
        { type = "description", text = GetString(SI_FURYSHEALERTOOLSET_OVERHEAL_INTRO) },
        Switch("ohVerve", GetString(SI_FURYSHEALERTOOLSET_VERVE), GetString(SI_FURYSHEALERTOOLSET_VERVE_TIP), off),
        Switch("ohCure", LibFury.Roles.SetName(LibFury.Roles.SET_SPELL_POWER_CURE), GetString(SI_FURYSHEALERTOOLSET_CURE_TIP), off),
        Switch("ohMaelstrom", LibFury.Roles.SetName(LibFury.Roles.SET_MALIGALIG), GetString(SI_FURYSHEALERTOOLSET_MAELSTROM_TIP), off),
        Switch("ohOverflow", GetString(SI_FURYSHEALERTOOLSET_OVERFLOW), GetString(SI_FURYSHEALERTOOLSET_OVERFLOW_TIP), off) })
end

local function GridBox()
    local off, columns = Off("gridOn"), {}
    for _, buff in ipairs(HT.GRID_BUFFS) do
        columns[#columns + 1] = { type = "checkbox", name = LibFury.Roles.EffectName(buff.name),
            tooltip = string.format(GetString(SI_FURYSHEALERTOOLSET_GRID_COL_TIP), LibFury.Roles.EffectName(buff.name)),
            getFunc = function() return HT.GridColOn(buff) end,
            setFunc = function(value)
                HT.SV().gridCols[buff.name] = value
                HT.RefreshAll()
            end,
            default = buff.on == true, disabled = off }
    end
    HT.gridColOptions = columns
    return HT.PartBox("grid", SI_FURYSHEALERTOOLSET_GRID_TITLE, SI_FURYSHEALERTOOLSET_SHOW_GRID_TIP, {
        Switch("gridOnlyMissing", GetString(SI_FURYSHEALERTOOLSET_GRID_ONLY_MISSING),
            GetString(SI_FURYSHEALERTOOLSET_GRID_ONLY_MISSING_TIP), off),
    }, { heading = GetString(SI_FURYSHEALERTOOLSET_GRID_COLUMNS), unpack(columns) })
end

local function FightsBox()
    return HT.FightsBox("summary", nil,
        { Switch("encounterLog", GetString(SI_FURYSHEALERTOOLSET_LOG_SWITCH), GetString(SI_FURYSHEALERTOOLSET_LOG_SWITCH_TIP)) },
        { heading = GetString(SI_FURYSHEALERTOOLSET_X_HEADING), unpack(FactSwitches()) },
        { heading = GetString(SI_FURYSHEALERTOOLSET_PLAYERS), HT.NamesOption() })
end

function HT.SettingsPage()
    local page = { HT.TopOptions(SI_FURYSHEALERTOOLSET_SETTINGS_INTRO) }
    for _, box in ipairs({ HT.StepsBox(), AlertsBox(), HT.CharactersBox(), KeepBox(), GridBox(), HT.DebuffsBox(), HT.Trk.Settings(),
        HT.BattleBoxSettings(), HT.PartBox("res", SI_FURYSHEALERTOOLSET_HORN, SI_FURYSHEALERTOOLSET_SHOW_HORN_TIP), HT.SetsBox(),
        FightsBox(), HT.PlacesBox() }) do
        page[#page + 1] = box
    end
    return page
end
