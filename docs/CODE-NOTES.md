# Fury's Healer Toolset: code notes

Longer explanations of how the code works. They used to sit in the code as comments;
the code keeps a short line and the full text lives here. Grouped by file, in file order.

## Alerts.lua

Above `local HT = FurysHealerToolset`:

```text
Fury's Healer Toolset - Alerts box
One box with what needs you right now, most urgent first:
  heavy hit     an enemy starts a long cast at you or a group member: its name and a countdown.
                A warning only: what to do about it (block, dodge, walk out) is your call.
  low health    you, the tank, then the others, under their own % of max health
  cleanse       a group member has a harmful effect a cleanse can take off (a timed debuff with
                a status type: poison, disease, magic and the like). Only when you have a
                cleanse slotted, unless you turn that off.
  dead          a group member is dead
  running dry   your magicka or stamina is low
  drops soon    one of your heals over time or buffs has 3 seconds left
  out of range  how many group members are out of your heal range
Nothing here runs until Alerts is turned on.
```

## Debuffs.lua

Above `local HT = FurysHealerToolset`:

```text
Fury's Healer Toolset - Enemy debuffs
The debuffs on the boss and on your current target, each with the enemy's name and the seconds
left. What shows: every Major or Minor debuff the game names and every debuff you put on them
yourself, plus the debuffs your own bars give that are missing (a red x). No list to keep up:
the names come from the game. The game hides some effects other players apply, so a few rows
may show only your own.
  green  from you          blue  from someone else          gold  under 3 seconds left
  red x  a debuff of yours that is not on it
The box is drawn by LibFury.RoleBox, the piece Fury's role toolsets share, so
with more than one toolset installed the box shows once.
```

## Fight.lua

Above `local HT = FurysHealerToolset`:

```text
Fury's Healer Toolset - one reader for the fight
Everything else asks here: your casts and heals, overheal, what you keep up, your group's
health, and deaths. It only listens while a feature that needs it is on (or a test runs).
A fight starts when you enter combat and ends after 3 seconds out of combat. Then it becomes a
record (for the fight summary and the test):
  casts       your skill presses (light and heavy attacks don't count); per minute
  healing     healing done and overheal (the game's own overflow number)
  early       early recasts: a heal over time or buff of yours cast again with over a third
              of its time left
  rows        what you kept up (Skills.lua), as a share of the fight
  synergies   synergy skills you cast
  deaths      for each death: the last 5 seconds of the player's health and your heals on them
  resources   your lowest magicka and stamina, and time spent dry (2% or less)
  graph       raw healing per 5 second window and the skill that healed most in each (the Fights tab's healing graph)
  trk         your trackers' time up (Trackers.lua; it also keeps the effects seen for its tab)
  overheal    the overheal trackers (Ink-Scribe's Verve, Spell Power Cure, Maligalig's
              Maelstrom, Enlivening Overflow)
  extra       More facts (information only, its own switch): burst heal share, first up after
              the pull, Off Balance and your weapon enchants on the enemy, players reached per
              cast, your magicka when group health dropped fast, ultimate, Mending on your
              biggest heals. Never judged, never part of the test.
```

## FurysHealerToolset.lua

Above `FurysHealerToolset = {}`:

```text
Fury's Healer Toolset
Tools for healers, each one a switch on the settings page. Nothing runs until you turn it on.

  Skills.lua     what your slotted skills and worn sets give: heals over time, buffs, debuffs,
                 synergies (read from the game's own skill and set text)
  Fight.lua      one reader for the fight: your casts and heals, overheal, group health, deaths
  Alerts.lua     a box of alerts: low health, cleanse, dead, running dry, buff dropping, heavy hits
  Keep.lua       what you keep up this fight, and the overheal trackers
  Grid.lua       who in the group has which group buff
  Live.lua       the live numbers box: fight time, healing per second, overheal
  Resources.lua  your magicka, stamina and ultimate, and the horn
  Summary.lua    the fight summary with the death review
  Test.lua       the Healer Qualification test and card
  Settings.lua   the settings page
```

What the three role toolsets do the same way (saved settings, role, when a box shows, moving, Start here,
the settings page, the slash command) is LibFury's Toolset.lua: see docs/CODE-NOTES.md of LibFury.

## Grid.lua

Above `local HT = FurysHealerToolset`:

```text
Fury's Healer Toolset - Group buffs
Who in your group has which group buff right now. One row per group member, one column per buff
you pick in the settings. Each cell shows the seconds left, or a mark:
  green number   they have it, from you
  blue number    they have it from someone else (covered)
  red x          they don't have it
  grey -         out of your heal range or dead (their effects can't be read from far away)
"Only who is missing something" hides the members who have every buff shown. It shows only
while you are in a group. Works in every zone; no zone list.
```

## Keep.lua

Above `local HT = FurysHealerToolset`:

```text
Fury's Healer Toolset - What you keep up
A box with how much of this fight each thing you give was up: heals over time, buffs for the
group, debuffs on the boss, synergies and set effects (Skills.lua reads them from your bars and
gear). Tick marks show the test's lines: 50% (Advanced) and 80% (Expert, and heals over time
for Basic). Between fights it shows the last fight.

Overheal trackers (each its own switch), counted from your heals and the game's overheal number:
  Ink-Scribe's Verve    healing plus overheal toward 100,000 for the next Crux, and Cruxes made
  Spell Power Cure      times your overheal gave a player Major Courage (5 piece bonus)
  Maligalig's Maelstrom ready, or its 10 second cooldown, and times it fired (direct heals only)
  Enlivening Overflow   times your overheal gave a player the recovery (champion point star)
```

## Page.lua

Above `local HT = FurysHealerToolset`:

```text
Fury's Healer Toolset - the Healer Toolset window (/fheal, the Command Center icon), like Tank
Toolset's tank page. Start here and the settings gear sit in the title bar.
Six tabs: the five every Fury role toolset has, plus Trackers:
  Overview      (refreshes once a second while open) your group role and step, your stats, what
                your bars, passives and gear give, which parts are on, your last fight and card.
                Buttons at the bottom: Fight summary, My cards, Move my boxes.
  Setup check   (Setup.lua) outcomes only: what your setup does, never what to use. Read when
                the tab opens or on Check again; Copy as text at the bottom.
  Fights        (Summary.lua) your saved fights, one at a time, with Older and Newer.
  Test          (Test.lua) the Healer test: what it needs, the levels, your last result.
  Trackers      (Trackers.lua) your own trackers, picked from the effects of
                your last fight. Buttons: the box on or off, Move my boxes.
  Learn         (Learn.lua) the growth path and the Why cards.
```

Above `local noteOpen = LibFury.Prebuild({ function() if not win then Build() end end }, "FurysHealerToolse`:

```text
The window is made ahead of time,
once you stand idle after login (LibFury.Prebuild). It stays hidden until you open it.
Made ahead only when this character opened it in the last 7
days (an older LibFury makes it ahead every time). noteOpen() notes the opening.
```

## Sets.lua

Above `local HT = FurysHealerToolset`:

```text
Fury's Healer Toolset - Set timers
One line for each set you wear whose bonus has a cooldown ("once every N seconds"): ready, or
the seconds until it can fire again, counted from the last time the game showed it fire (an
effect or a combat event of yours with the set's own name). No set list: what you wear and the
game's own set text decide what shows. The cooldown is read from English set text; on other
game clients a line shows how long ago the set last fired instead.
The box is drawn by LibFury.RoleBox, the piece Fury's role toolsets share, so
with more than one toolset installed the box shows once.
```

## Setup.lua

Above `local HT = FurysHealerToolset`:

```text
Fury's Healer Toolset - Setup check (a tab of the Healer Toolset window).
Outcomes, not recipes: it never names a skill, set or champion star you
should use. It reads your own bars, passives, gear and stars from the game's own text and says
what kinds of things they do, the way Tank Toolset says "taunt" without saying which one.
Nothing here is a hand-kept list: names show only for things you already have.
  kinds        kinds of healing on your bars (burst, over time, ground, shield, area, single)
  gives        buffs, enemy debuffs, synergies and set effects you give; which buffs of your
               Group buffs box nothing of yours gives
  numbers      max magicka, magicka recovery, spell damage, healing done, max health
  champion     the stars you slotted and what they do for the heals on your bars (as in Tank
               Toolset: checked and shown, never recommended); empty star slots
  gear         generic lines: pieces that can still go to gold, under your level, no enchant, no trait
  ready        your longest timed effect (food), mundus, gear condition, weapon charge, empty
               bar slots, unspent points
  swap         set bonuses only full on one bar, effects only on one bar
```

Above `local function FirstNumber(text)`:

```text
The first number in a text, with its % sign if it has one.
The text is put into English number form first (LibFury.English), so "9,1 %" on
a German, French, Spanish or Russian client reads as 9.1 and not as 91. A space before the
percent sign (also the non-breaking one) is allowed.
```

## Skills.lua

Above `local HT = FurysHealerToolset`:

```text
Fury's Healer Toolset - what your slotted skills and worn sets give
Read from the game's own skill and set text, so no list of skills or sets is kept here. Major
and Minor effects are found by their names in the game client's own language (HT.EFFECTS gives
one ability id per effect; the game names it). The other words looked for (heal, group,
synergy...) are in the language files (MATCH_* ids). From both bars:
  heals over time   a skill whose text heals "over N seconds" or "every N seconds"
  buffs             a Major or Minor buff the text gives your group ("group", "allies")
  debuffs           a Major or Minor debuff the text puts on enemies
  synergies         a skill whose text offers a synergy; up 20 seconds after each cast
                    (the game's synergy cooldown for each player is 20 seconds)
  sets              a worn set whose active bonus reaches the group, or puts its own effect on
                    the boss; an effect limited by "for N seconds ... once every M seconds" is
                    judged against the most it can be up (N/M of the time)
An effect counts as up when it is on you or on the boss and you cast it, or (for effects that
never land on you) for the skill's own duration after your cast.
```

## Summary.lua

Above `local HT = FurysHealerToolset`:

```text
Fury's Healer Toolset - Fights (/fheal fights): the Fights tab of the Healer Toolset window
Your last fights (up to 10, boss fights only unless you pick all), one at a time:
  your casting   casts per minute, early recasts, healing done and per second, overheal
  deaths         for each death the last 5 seconds: the player's health and your heals on
                 them, when your last heal landed, and whether they were in your heal range.
                 The game tells addons only the hits on you, so other players' hits aren't in it.
  kept up        what you kept up, as a share of the fight
  synergies      the synergies you cast (the game doesn't tell addons who took them)
  overheal       the overheal trackers you turned on
  resources      your lowest magicka and stamina, and time spent dry
  healing graph  (at the top) one bar per 5 seconds of raw healing; dips under
                 half your average in gold, deaths as red lines; a bar's tip names its time and
                 the skill that healed most in it
  your trackers  each tracker's time up (Trackers.lua). Shown, never judged.
```

## Test.lua

Above `local HT = FurysHealerToolset`:

```text
Fury's Healer Toolset - Healer Qualification test and card (/fheal test)
A 10 minute healer test on a dummy in your house (Target Centurion, Robust Refabricated is the
one made for it: a veteran dungeon dummy with no buffs). Alone, encounter log on. The clock
starts when your fight with the dummy starts; leaving combat, leaving the house, dying or
grouping up stops the test.

Levels (counted like Tank Toolset's Qualification Card, both are support roles):
  Basic     steady casting (40 or more casts a minute; 50 to 60 is the aim), never fully dry
            (your main resource never at 2% or less), and a heal over time up 80% or more
  Advanced  and 3 of your buffs, debuffs, synergies or set effects up 50% or more
  Expert    and 5 of them up 80% or more
Only effects you cast count. A buff counts when its skill or set text says it reaches the group;
a synergy is up 20 seconds after each cast; a set effect is judged against the most it can be up.
Healing done and overheal are shown, never graded: the dummy deals no damage, so almost all of
it is overheal. They are there to compare your own runs.

The verify code packs the card's numbers with a check worked out from them and your @account.
/fheal verify CODE @account shows what it says. The encounter log is the real proof.
```

## Trackers.lua

Above `local HT = FurysHealerToolset`:

```text
Fury's Healer Toolset - Your trackers
Effects you pick yourself, from the effects the game showed in your last fight: on you, on the
group, or on the enemy (the boss, else your target). No ids to type and no lists to keep: the
names come from the game.
  Trackers tab   (Healer Toolset window) your trackers with their options, and the effects of
                 your last fight: tick one to track it. Up to 12.
  Your trackers  (a box) a row per tracker: seconds left (gold under 3 s), "+" with no end
                 time, a red x when it is missing; group effects show how many members have it.
  Fights tab     each tracker's time up in that fight (Fight.lua keeps it). Shown, never judged.
While the box is on, Fight.lua notes every effect it sees in a fight for the Trackers tab.
  Trigger        a skill on your bars (its bar timer), or with trigSide an effect of yours on the
                 enemy or on you. The list offers up to 15 per side from the last fight, only yours,
                 and leaves out what never left you.
```
