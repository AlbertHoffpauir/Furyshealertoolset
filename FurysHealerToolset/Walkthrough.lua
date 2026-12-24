-- Fury's Healer Toolset - Start here: a walkthrough (opens over the Healer Toolset window the first
-- time it opens, and from its Start here button, /fheal start), one part per step, with the real
-- switches in it (LibFury.Roles.Toolset, A.Walk). Nothing sends you to the settings: every choice is
-- made right here. The one-page explanation is still there as "What each part does" (/fheal guide).

local HT = FurysHealerToolset

local W = HT.Walk
local O, Text = W.Option, W.Text

local function StepWelcome()
    local step = W.Step(SI_FURYSHEALERTOOLSET_WALK_WELCOME, SI_FURYSHEALERTOOLSET_WALK_WELCOME_INTRO,
        W.Lines(SI_FURYSHEALERTOOLSET_WALK_WELCOME_A, SI_FURYSHEALERTOOLSET_WALK_ROLE, SI_LIBFURY_W_CLICK_NEXT_TO_START))
    step.note = GetString(SI_FURYSHEALERTOOLSET_WALK_NOTE_FIRST)
    return step
end

local function StepAlerts()
    return W.Step(SI_FURYSHEALERTOOLSET_ALERTS, SI_FURYSHEALERTOOLSET_GUIDE_2_A, W.Box("alerts",
        "alertLow", "lowSelf", "lowTank", "lowOther", "alertCleanse", "cleanseNeedSkill", "alertDead", "alertDry", "dryPct",
        "alertDrop", "alertRange"))
end

local function StepHeavy()
    return W.Step(SI_FURYSHEALERTOOLSET_HEAVY_HITS, SI_FURYSHEALERTOOLSET_HEAVY_INTRO, {
        Text(SI_FURYSHEALERTOOLSET_WALK_HEAVY_NEEDS_ALERTS),
        O("heavySelf"), O("heavyGroup"), O("heavyMinMs"), O("heavySound"), O("heavySoundKey"), O("heavySoundTest"),
    })
end

local function StepKeep()
    return W.Step(SI_FURYSHEALERTOOLSET_KEEP_TITLE, SI_FURYSHEALERTOOLSET_GUIDE_3_A, W.Add({
        O("keepOn"),
        O("keepHots"), O("keepBuffs"), O("keepDebuffs"), O("keepSynergies"), O("keepSets"),
        O("keepLapse"), O("keepCasting"), O("keepPotion"), O("keepSynTaken"),
        Text(SI_FURYSHEALERTOOLSET_GUIDE_3_B),
    }, W.BoxEnd("keep")))
end

local function StepOverheal()
    return W.Step(SI_FURYSHEALERTOOLSET_KEEP_OVERHEAL, SI_FURYSHEALERTOOLSET_OVERHEAL_INTRO, {
        Text(SI_FURYSHEALERTOOLSET_WALK_OVERHEAL_NEEDS_KEEP),
        O("ohVerve"), O("ohCure"), O("ohMaelstrom"), O("ohOverflow"),
    })
end

local function StepGrid()
    local controls = { O("gridOn"), O("gridOnlyMissing"), { type = "header", name = GetString(SI_FURYSHEALERTOOLSET_GRID_COLUMNS) } }
    for _, option in ipairs(HT.gridColOptions) do controls[#controls + 1] = ZO_ShallowTableCopy(option) end
    return W.Step(SI_FURYSHEALERTOOLSET_GRID_TITLE, SI_FURYSHEALERTOOLSET_GUIDE_4_A, W.Add(controls, W.BoxEnd("grid")))
end

local function StepDebuffs()
    return W.Step(SI_FURYSHEALERTOOLSET_SETUP_DEBUFFS, SI_FURYSHEALERTOOLSET_SHOW_DEB_TIP, W.Box("deb"))
end

local function StepTrackers()
    return W.Step(SI_FURYSHEALERTOOLSET_TRK_TITLE, SI_FURYSHEALERTOOLSET_TRK_TIP, W.Box("trk", "trkLook"))
end

local function StepLive()
    return W.Step(SI_FURYSHEALERTOOLSET_LIVE_TITLE, SI_FURYSHEALERTOOLSET_LIVE_TIP,
        W.Box("live", "liveTime", "liveHps", "liveRaw", "liveOver", "liveLook"))
end

local function StepSets()
    return W.Step(SI_FURYSHEALERTOOLSET_SETS_TITLE, SI_FURYSHEALERTOOLSET_SHOW_SETS_TIP, W.Box("sets"))
end

local function StepHorn()
    return W.Step(SI_FURYSHEALERTOOLSET_HORN, SI_FURYSHEALERTOOLSET_GUIDE_5_A, W.Box("res"))
end

local function StepSummary()
    return W.Step(SI_FURYSHEALERTOOLSET_FIGHT_SUMMARY, SI_FURYSHEALERTOOLSET_GUIDE_6_A, {
        O("summaryOn"), O("summaryBossOnly"), O("summaryHealerOnly", true), O("summaryMinSeconds"), O("summaryOpen"),
        O("encounterLog"),
        Text(SI_FURYSHEALERTOOLSET_GUIDE_6_B),
        Text(SI_FURYSHEALERTOOLSET_GUIDE_6_C),
        W.Leave(SI_FURYSHEALERTOOLSET_FIGHT_SUMMARY, SI_FURYSHEALERTOOLSET_FIGHT_SUMMARY_TIP, function() HT.ShowSummary() end),
    })
end

-- More facts (information only): one switch per line.
local function StepFacts()
    local controls = { Text(SI_FURYSHEALERTOOLSET_X_WALK) }
    for _, f in ipairs(HT.FACTS) do controls[#controls + 1] = O(f[1]) end
    return W.Step(SI_FURYSHEALERTOOLSET_X_HEADING, SI_FURYSHEALERTOOLSET_X_NOTE, controls)
end

local function StepTest()
    return W.Step(SI_FURYSHEALERTOOLSET_HEALER_TEST, SI_FURYSHEALERTOOLSET_GUIDE_7_A, {
        Text(SI_FURYSHEALERTOOLSET_GUIDE_7_B),
        W.Leave(SI_FURYSHEALERTOOLSET_HEALER_TEST, SI_FURYSHEALERTOOLSET_HEALER_TEST_TIP, function() HT.Test.ShowTest() end),
        W.Leave(SI_FURYSHEALERTOOLSET_MY_CARDS, SI_FURYSHEALERTOOLSET_MY_CARDS_TIP, function() HT.Test.ShowLastCard() end),
    })
end

local function StepDone()
    local function Heavy(sv) return sv.alertsOn and (sv.heavySelf or sv.heavyGroup) end
    return { title = GetString(SI_LIBFURY_TOOL_WALK_DONE), note = GetString(SI_FURYSHEALERTOOLSET_WALK_NOTE_LAST),
        controls = {
            W.PartsOn({
                { "alertsOn", GetString(SI_FURYSHEALERTOOLSET_ALERTS) }, { Heavy, GetString(SI_FURYSHEALERTOOLSET_HEAVY_HITS) },
                { "keepOn", GetString(SI_FURYSHEALERTOOLSET_KEEP_TITLE) }, { "gridOn", GetString(SI_FURYSHEALERTOOLSET_GRID_TITLE) },
                { "debOn", GetString(SI_FURYSHEALERTOOLSET_SETUP_DEBUFFS) }, { "resOn", GetString(SI_FURYSHEALERTOOLSET_HORN) },
                { "setsOn", GetString(SI_FURYSHEALERTOOLSET_SETS_TITLE) }, { "liveOn", GetString(SI_FURYSHEALERTOOLSET_LIVE_TITLE) },
                { "summaryOn", GetString(SI_FURYSHEALERTOOLSET_FIGHT_SUMMARY) },
            }),
            W.WhatEach(),
            Text(SI_FURYSHEALERTOOLSET_GUIDE_8_A),
        } }
end

HT.WALK = {
    title = GetString(SI_FURYSHEALERTOOLSET_WALK_TITLE), where = SI_FURYSHEALERTOOLSET_WHERE_ARE_YOU,
    steps = { StepWelcome, W.Where, StepAlerts, StepHeavy, StepKeep, StepOverheal, StepGrid, StepDebuffs, StepTrackers,
        StepLive, StepHorn, StepSets, StepSummary, StepFacts, W.Move, StepTest, StepDone },
}
