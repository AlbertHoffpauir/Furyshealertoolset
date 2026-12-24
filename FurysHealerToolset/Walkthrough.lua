-- Fury's Healer Toolset - Start here: a walkthrough (opens over the Healer Toolset window the first
-- time it opens, and from its Start here button, /fheal start), one part per step, with the real
-- switches in it (LibFury.Roles.Toolset, A.Walk). Nothing sends you to the settings: every choice is
-- made right here. The one-page explanation is still there as "What each part does" (/fheal guide).

local HT = FurysHealerToolset

local W = HT.Walk
local O, Text = W.Option, W.Text

local function StepWelcome()
    local step = W.Welcome(SI_FURYSHEALERTOOLSET_WALK_WELCOME_INTRO,
        W.Lines(SI_FURYSHEALERTOOLSET_WALK_WELCOME_A, SI_FURYSHEALERTOOLSET_WALK_ROLE, SI_LIBFURY_W_CLICK_NEXT_TO_START))
    step.note = GetString(SI_FURYSHEALERTOOLSET_WALK_NOTE_FIRST)
    return step
end

local function StepFights()
    return W.Step(SI_LIBFURY_FIGHTS, SI_FURYSHEALERTOOLSET_GUIDE_6_A, {
        O("fightsOn"), O("fightsBossOnly"), O("fightsHealerOnly", true), O("fightsMinSeconds"), O("fightsOpen"),
        O("encounterLog"),
        Text(SI_FURYSHEALERTOOLSET_GUIDE_6_B),
        Text(SI_FURYSHEALERTOOLSET_GUIDE_6_C),
        W.Leave(SI_LIBFURY_FIGHTS, SI_FURYSHEALERTOOLSET_FIGHT_SUMMARY_TIP, function() HT.ShowPage("fights") end),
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
        W.Leave(SI_LIBFURY_MY_CARDS, SI_LIBFURY_MY_CARDS_TIP, function() HT.Test.ShowLastCard() end),
    })
end

local function StepDone() return W.Done(SI_FURYSHEALERTOOLSET_WALK_NOTE_LAST, SI_FURYSHEALERTOOLSET_GUIDE_8_A) end

HT.WALK = {
    where = SI_FURYSHEALERTOOLSET_WHERE_ARE_YOU,
    steps = W.Steps({ StepWelcome, W.Where }, { "live", "alerts", "keep", "grid", "res", "deb", "trk" },
        { StepFights, StepFacts, W.Move, StepTest, StepDone }),
}
