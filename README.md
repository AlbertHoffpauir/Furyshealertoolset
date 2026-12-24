![Fury's Healer Toolset](docs/images/banner.png)

# Fury's Healer Toolset

**English** | [Deutsch](README.de.md) | [Français](README.fr.md) | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

**AI disclosure:** This addon's code was written with the assistance of AI, working from my designs and direction. I test every release in game in my own guilds before it goes up, and I maintain it.

**What needs you, what you keep up, who has your buffs, and how your fights went. In one place.**

> **Alpha test.** This addon is still under development. It needs real feedback from healers to firm it up. If something is wrong, missing or gets in your way, please tell me in the [comments](https://www.esoui.com/downloads/info5265-FurysHealerToolset.html#comments).

Healing in ESO means watching a lot of things at once, and the tools for it are spread over many places. This addon puts what a healer watches into a few small boxes you can move, keeps your last fights with a death review, and has a 10 minute Healer test with a card you can share.

It is made for healers who are starting out, and it keeps helping as you grow into dungeons and trials.

Everything starts turned off. Nothing shows until you turn it on.

![The Overview tab of the Healer Toolset window](docs/images/overview.png)

## What you need

You need these free libraries. In Minion, search for each one and install it.

- [LibAddonMenu-2.0](https://www.esoui.com/downloads/info7-LibAddonMenu.html) (version 43 or newer). It makes the settings page.
- [LibFury](https://www.esoui.com/downloads/info5161-LibFury.html) (2026.12.21.22 or newer). It holds the look, pop-ups and settings windows that all Fury addons share.
- [LibAsync](https://www.esoui.com/downloads/info2125-LibAsync.html) (3.1.6 or newer), by votan, Sharlikran and Dack. LibFury needs it.

The addon is made for keyboard and mouse. It is not built or tested for gamepad mode.

## Your first five minutes

1. Install the addon and the libraries, then start the game.
2. Type `/fheal` in chat and press Enter (or click the Healer Toolset icon in the Command Center). The Healer Toolset window opens. The first time, a short Alpha test note comes first, then **Start here** opens over the window: a walkthrough in its own window, one part per step, with the real switches in it.
3. On **Where are you as a healer?**, pick **Starting out**, **Dungeons** or **Trials**. Nothing turns on. In the steps after it, the switches for your step say **(suggested)**, and you click the ones you want.
4. On **Place your boxes**, click **Move my boxes** and drag each box where you like it. Click **Done** or press Esc, and the walkthrough comes back.
5. Go heal something.

## The Start here guide

Start here is a walkthrough in its own window, one part per step. Every switch in it is the real one: what you set there is set.

- It opens by itself the first time you open the Healer Toolset window.
- **Back**, **Next** and **Skip** are at the bottom.
- Nothing turns on by itself. Some switches say **(suggested)**, but each one stays off until you click it.
- Want it again? Click **Start here** at the top of the Healer Toolset window, or type `/fheal start`.

The 17 steps:

1. **Welcome**: what the addon does.
2. **Where are you as a healer?**: pick Starting out, Dungeons or Trials. It only decides which switches say (suggested).
3. **Alerts**: the alerts box, a switch for each alert, and the health limits.
4. **Heavy hits**: warnings when an enemy starts a long cast at you or a group member, with a sound if you want one.
5. **What you keep up**: the box and the lines in it.
6. **Overheal**: the four overheal trackers.
7. **Group buffs**: the grid and its columns.
8. **Enemy debuffs**: the boss and your target.
9. **Your trackers**: the box with the effects you picked, and its layout.
10. **Battle Box**: your healing as the fight goes, and which numbers show.
11. **Horn**: your War Horn, and someone else's Major Force.
12. **Set timers**: when the sets you wear can fire again.
13. **Fights**: keep your fights, boss fights only, and the encounter log switch.
14. **More facts (information only)**: one switch for each extra line.
15. **Place your boxes**: **Move my boxes** and **Reset places**.
16. **Healer test**: buttons that open the test and **My cards**.
17. **You're set**: which parts are on, and a button to the page on what each part does.

![The Start here guide](docs/images/start-here.png)

## The three steps

- **Starting out**: alerts, a warning for heavy hits on you, what you keep up (heals over time first) with a warning when something drops, the horn, and your fights with the death review.
- **Dungeons**: all of that, plus the group buff grid, the enemy debuffs box and your casting rhythm.
- **Trials**: all of that, plus heavy-hit warnings for group members, set timers, a potion reminder, the synergies you take and your own trackers.

Picking a step turns nothing on. It only marks that step's switches with **(suggested)** in Start here. Every switch is your own click, and what you already turned on stays as it is.

## The Healer Toolset window

Type `/fheal`. It works right away, with nothing turned on. Six tabs. Nothing in them tells you which skill, set or champion star to use: they show what your own setup does, and how you get there is your call.

- **Overview**: your role and stats, what your bars, class passives and gear give, which parts are on, your last fight and your last Healer card.
- **Setup check**: the kinds of healing on your bars (burst, over time, ground, damage shield, more than one player, single target), what your setup gives the group, the buffs in your Group buffs box that nothing of yours gives, your numbers, what your slotted champion stars do for the heals on your bars (checked and shown, never recommended, as in Tank Toolset), whether you are ready (food, mundus, gear, weapon charge, empty slots, unspent points), and set bonuses or effects that only work from one bar. **Look it up** (English game): click a slotted skill or worn set to open its page on ESO-Skillbook or ESO-Sets, after the game asks. **Copy as text** for asking advice.
- **Your gear** (in Setup check), in general terms only: how many pieces can still be upgraded to gold, are under your level, or have no enchant or no trait. It never names a set.
- **Fights**: your saved fights, one at a time, with **Older** and **Newer** at the bottom. At the top, a **healing graph**: one bar per 5 seconds of raw healing, dips under half your average in gold, deaths as red lines. Point at a bar for its time and the skill that healed most.
- **Test**: the Healer test: what it needs, the levels, your last result, **Start the test** and **My cards**.
- **Trackers**: your own trackers, picked from the effects the game showed in your last fight: on you, on the group or on the enemy. No ids to type. Tick an effect to track it (up to 12); each tracker can show only when missing, count only yours, play a sound when it drops, or show only in combat. Each tracker can also have a **trigger**, a skill on your bars or an effect of yours from your last fight (for passives), with its own seconds left. They show in the **Your trackers** box (seconds left, gold under 3 seconds, a red x when missing, how many group members have a group effect), and the Fights tab lists each one's time up.
- **Learn**: what healing guides agree on (the outcomes, with where the addon shows each one), the growth path from Starting out to Trials, and short Why cards behind the numbers.

**Start here** and the settings gear are at the top of the window.

![The Setup check tab](docs/images/setup-check.png)

![The Learn tab](docs/images/learn.png)

**With more than one role toolset.** If you use two or more of Fury's Tank, Healer and DPS Toolsets, a row of role tabs (Tank, Healer, DPS) sits above the window and switches between them. Next to it, **Follow my group role** makes every "only when I am a ..." switch follow the role you picked for your group.

**Working with the other role toolsets.** **Enemy debuffs** and **Set timers** are the same boxes in every Fury role toolset. With several installed, each box shows once, from the toolset of your group role first. The warning for a heavy hit on you stays quiet while Tank Toolset's combat warning is on. Cards earned in more than one role share one check code, which any role toolset's verify command reads. **Compare gear** on the Setup check tab saves your numbers, then shows what went up or down after you change gear.

## The boxes

**Alerts.** What needs you right now, most urgent first: heavy hits coming, low health (you, the tank, then the others), harmful effects you can cleanse, dead group members, running dry, a buff about to drop, and how many are out of your heal range. Heavy-hit warnings name the attack and count down. They can play a sound; pick which game sound and hit Test to hear it. They never tell you what to do. Block, dodge or walk out is your call.

**What you keep up.** How much of the fight each thing you give was up: heals over time, buffs for the group, debuffs on the boss, synergies and set effects. They are read from your bars, class passives and gear, so there is nothing to set up. A synergy counts as up for 20 seconds after each cast, because each player can take a synergy once every 20 seconds. Channeled heals are not counted as heals over time. Optional lines: a red warning when something you keep up has dropped, your skills per minute with how many had a light attack before them,, a gold line when your quickslot potion is ready, and the synergies you take with each one's 20 second wait (also listed in the fight summary).

Overheal trackers, each with its own switch: Ink-Scribe's Verve (Arcanist), Spell Power Cure, Maligalig's Maelstrom and Enlivening Overflow.

**Group buffs.** One row per group member, one column per buff, with the seconds left. A green number is from you, blue is from someone else, a red x is missing, a grey - is out of your heal range. **Only who is missing something** hides everyone who is covered. Pick the columns in Start here. It works in every zone.

**Enemy debuffs.** The boss and your current target, each with its name: every Major and Minor debuff and every debuff of yours with the seconds left, gold under 3 seconds, and a red x for a debuff your bars give that is not on it. The game hides some effects other players apply, so a few rows may show only your own.

**Horn.** With a War Horn slotted: whether it is ready, and when someone else's Major Force is already up. No magicka, stamina or ultimate bars, since the game already shows them.

**Battle Box.** Your healing as the fight goes: fight time, healing per second, the same with overheal, and the overheal share. Each line has its own switch, as a column or a strip. After the fight, the last numbers stay until the next one starts.

**Set timers.** A line for each set you wear whose bonus has a cooldown: ready, or the seconds until it can fire again. What you wear decides what shows. On a non-English game client the cooldown can't be read, so the line shows how long ago the set last fired.

**Moving and sizing.** Click **Move my boxes** (or type `/fheal move`), drag a box to move it, and drag its corner to size it. **Your trackers** also has a **Narrow column** layout with only icons and numbers.

**When a box shows.** Every box has the same three settings: **Only in combat**, **Only when my group role is Healer** (so it stays quiet when you play damage or tank), and **After a fight**: the box hides right away, stays up 1 to 10 minutes so you can read it, or stays until you close it with the small X above it (or `/fheal close`).

## Fights

Click the **Fights** tab, or type `/fheal fights`. Turn on **Keep fights** first (Healer Toolset settings > Fights, or the Fights step of Start here). Your last 10 fights: casts per minute, early recasts, healing done and overheal, raw healing per second (overheal included), active time, dips under half your average, how many skills had a light attack before them, time on your back bar, healing by skill with each skill's longest gap, your group buffs on each player during the boss, what you kept up, the synergies you gave, and your resources (lowest, time dry, time full). Every number depends on the fight: none of them is a pass mark.

**More facts (information only)**: one switch per line, for players who want them: burst heal share, first up after the pull, Off Balance on the enemy, your weapon enchants on the enemy, stacks of your stacking debuffs, enemy armor taken off by the group's debuffs and enchants (an instanced enemy has 18,200), players reached per cast for your group buffs, your magicka when group health dropped fast, ultimate gained and cast, the healing-done effects on you at your biggest heals, and (in Setup check) your mundus stone's number with your Divines pieces. None of it is judged or counted in the Healer test.

**Encounter log in dungeons and trials** turns the game's encounter log on when you enter a group dungeon or trial, and off when you leave, for players who upload their logs.

The death review shows, for each death, the last 5 seconds of that player's health and your heals on them, and whether they were in your heal range.

Healing done is shown so you can compare your own fights. It is never graded.

Other switches: **Boss fights only**, **Shortest fight to keep**, **Open the fight when it ends**, and **Only when my group role is Healer**.

**Shared between toolsets.** With two or more of Fury's role toolsets, each Fights tab also shows what the others saved about the same fight, under **The same fight: <role>**. Fights and cards also remember the build you had loaded in Fury's Armory Toolset, shown as **Armory Toolset build: <name>**.

## The Healer test

A 10 minute test on a dummy in your house. Target Centurion, Robust Refabricated is the one made for it: a veteran dungeon dummy with no buffs. The levels are counted like Tank Toolset's Qualification Card.

Click the **Test** tab, or type `/fheal test`. You must be in a house, alone (no group, no companion out), with the encounter log on. Click **Start the test**: the clock starts when your fight with the dummy starts.

- **Basic**: steady casting (40 or more casts a minute, 50 to 60 is the aim), never fully dry, and a heal over time up 80% of the time.
- **Advanced**: Basic, and 3 of your buffs, debuffs, synergies or set effects up 50% or more of the time they could be up.
- **Expert**: Basic, and 5 of them up 80% or more.

Pass and you get a Healer Qualification Card with a code anyone with the addon can check (`/fheal verify CODE @account`), and a **Copy for Discord** button.

Your 10 newest cards are kept under **My cards**. The code catches an edited card. The encounter log of that fight is the real proof.

**Page 2 and Keep.** **Page 2** on a card shows everything the test fight recorded: casting, deaths, what you kept up, each skill, each group member and resources. Cards earned before 2026.12.21.13 have no page 2. **Keep** holds a card: up to 5 kept cards stay on top of the 10 newest. A card also shows the Armory Toolset build it was earned with.

**Your cards in every role.** With another of Fury's role toolsets installed, the Test tab lists the newest card of each role with its level, date and check command.

## The same in every role

Fury's Tank, Healer and DPS Toolset have the same window, the same tabs, the same names and the same settings, so you know where to look whatever you play.

- **Battle Box**: your numbers for the fight you are in. Tank: taunt and block uptime, damage taken, healing in. Healer: healing per second and overheal. DPS: damage per second and boss damage.
- **Your trackers**: pick effects from your last fight on the **Trackers** tab: on you, on the group or on the enemy. Each gets a row in its own box with the seconds left, and its uptime shows on the **Fights** tab. Up to 12 per role. You can copy the list of another role.

With two or more of the three installed:

- Each toolset shows its boxes only while you play its role. **Follow my group role** turns that off.
- `/frole` opens the toolset of the role you have selected. The other words work too: `/frole fights`, `/frole setup` and so on.
- **All role toolsets** is the first box on the settings page. Each shared box and switch has a list there: tick Tank, Healer or DPS.
- **Same places in these roles**: the boxes that every role has sit in the same place in the roles you tick. Move one and it moves in the others.

## Commands and keys

- `/fheal` opens the Healer Toolset window: your role and stats, what your bars, class passives and gear give, which parts are on, your last fight and your last Healer card.
- `/fheal start` opens Start here.
- `/fheal guide` opens one page on what each part does.
- `/fheal close` puts away the boxes that stay up after a fight.
- `/fheal fights` opens the Fights tab. `/fheal test` opens the Test tab. `/fheal card` shows your last card.
- `/fheal overview`, `/fheal setup`, `/fheal trackers` and `/fheal learn` open the other tabs.
- `/frole` opens the toolset of the role you have selected (with Tank or DPS Toolset installed too).
- `/fheal settings` opens the settings. `/fheal options` does the same.
- `/fheal move` lets you drag the boxes. Type it again to lock them.
- `/fheal verify CODE @account` checks someone's card.
- `/fheal skills` prints what the addon read from your bars, class passives and gear.
- `/fheal ids` checks the effect ids against their English names (on an English game client).
- `/fheal help` lists them all.
- `/furyheal` does the same, in case another addon uses `/fheal`.

**Keys:** press Esc, click **Controls**, then click **Fury's Addons**. Under **Fury's Healer Toolset** you can set keys for opening the window, **Move my boxes**, and opening the Healer test. They start with no key.

## Good to know

- The game doesn't tell addons who took your synergies, so the summary counts the synergies you gave, not who took them.
- Skills, buffs and sets are read in your game client's own language. Outside English this is new, so if a skill of yours is missing from What you keep up, please say so in the comments.
- If you have an addon that does the same job as one of these boxes, turn one of them off so they don't conflict.
- The settings page also has **Theme** (Fury's look or the game's own look) and **Chat messages**.

**Characters.** Healer Toolset settings have a **Characters** box: All characters or This character only, plus Copy to all characters. Healer cards stay shared by all your characters.

## Optional: Fury's Command Center

With [Fury's Command Center](https://www.esoui.com/downloads/info5131.html) installed, the Healer Toolset gets an icon there that opens its window, and a **Before the pull** tile: food or drink, mundus, and empty skill and champion slots, only while you queue or are grouped in a dungeon or trial.

## Saved data

`SavedVariables\FurysHealerToolset_SV.lua`. Nothing leaves your PC.

## Sources

Ideas and facts from, A to Z: Buff The Group (bitrock, garlicmoon), Combat Metrics (Solinur), DebuffTracker (SkullElf), ESO-Skillbook, and [Healer's Haven](https://discord.com/channels/694302562211463289), a healer community whose guides set the bar for how healing is taught. Everything here is written in our own words and checked against the game.

## Languages

The addon follows your game client: English, Deutsch, Français, Español, Русский, 日本語 and 简体中文. This README in each language: [English](README.md) | [Deutsch](README.de.md) | [Français](README.fr.md) | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

## License

See [LICENSE](FurysHealerToolset/LICENSE).

## Disclaimer

This Add-on is not created by, affiliated with or sponsored by ZeniMax Media Inc. or its affiliates. The Elder Scrolls® and related logos are registered trademarks or trademarks of ZeniMax Media Inc. in the United States and/or other countries. All rights reserved.
