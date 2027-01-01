# Fury's Healer Toolset: code notes

Longer explanations of how the code works. They used to sit in the code as comments;
the code keeps a short line and the full text lives here. Grouped by file, in file order.

## Fight.lua

Two files: Fight.lua reads the fight while it runs, FightRecord.lua makes the finished fight into its saved record.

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
  trk         your trackers' time up (LibFury/Trackers.lua; it also keeps the effects seen for its tab)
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
  Live.lua       the lines of the Battle Box (LibFury/Live.lua draws it): fight time, healing per second, overheal
  Resources.lua  your magicka, stamina and ultimate, and the horn
  Summary.lua    the fight summary with the death review
  Test.lua       the Healer test and card
  Settings.lua   the settings page
```

What the three role toolsets do the same way (saved settings, role, when a box shows, moving, Start here,
the settings page, the slash command) is LibFury's Toolset.lua: see docs/CODE-NOTES.md of LibFury.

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
  your shields   each shield that absorbed damage: casts, players reached, who it missed most
  resources      your lowest magicka and stamina, and time spent dry
  healing graph  (at the top) one bar per 5 seconds of raw healing; dips under
                 half your average in gold, deaths as red lines; a bar's tip names its time and
                 the skill that healed most in it
  your trackers  each tracker's time up (LibFury/Trackers.lua). Shown, never judged.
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
