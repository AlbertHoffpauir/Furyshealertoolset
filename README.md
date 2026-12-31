![Fury's Healer Toolset](docs/images/banner.png)

# Fury's Healer Toolset

**English** | [Deutsch](README.de.md) | [Français](README.fr.md) | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

**Website:** guides, videos and what's new. [toolset.furyous.me](https://toolset.furyous.me/addons/healer.html)

**AI disclosure:** This addon's code was written with the assistance of AI, working from my designs and direction. I test every release in game in my own guilds before it goes up, and I maintain it.

**What needs you, what you keep up, who has your buffs, and how your fights went. In one place.**

> **Beta test.** This addon is still under development. It needs real feedback from healers to firm it up. If something is wrong, missing or gets in your way, please tell me in the [comments](https://www.esoui.com/downloads/info5265-FurysHealerToolset.html#comments).

Healing in ESO means watching a lot of things at once, and the tools for it are spread over many places. This addon puts what a healer watches into a few small boxes you can move, keeps your last fights with a death review, and has a 10 minute Healer test with a card you can share.

It is made for healers who are starting out, and it keeps helping as you grow into dungeons and trials.

Everything starts turned off. Nothing shows until you turn it on.

**Video tutorial:** see how everything works in my video. [Watch it on YouTube](https://youtube.com/live/a_ZwAepCIMI).

![The Overview tab of the Healer Toolset window](docs/images/overview.png)

## What you need

You need these free libraries. In Minion, search for each one and install it.

- [LibAddonMenu-2.0](https://www.esoui.com/downloads/info7-LibAddonMenu.html) (version 43 or newer). It makes the settings page.
- [LibFury](https://www.esoui.com/downloads/info5161-LibFury.html) (2026.12.24.13 or newer). It holds the look, pop-ups and settings windows that all Fury addons share.
- [LibAsync](https://www.esoui.com/downloads/info2125-LibAsync.html) (3.1.6 or newer), by votan, Sharlikran and Dack. LibFury needs it.

The addon is made for keyboard and mouse. It is not built or tested for gamepad mode.

## Your first five minutes

1. Install the addon and the libraries, then start the game.
2. Type `/fheal` in chat and press Enter (or click the Healer Toolset icon in the Command Center). The Healer Toolset window opens. The first time, a short Beta test note comes first, then **Start here** opens over the window: a walkthrough in its own window, one part per step, with the real switches in it.
3. On **Where do you heal?**, pick **Starting out**, **Dungeons** or **Trials**. Nothing turns on. In the steps after it, the switches for your step say **(suggested)**, and you click the ones you want.
4. On **Keep your group going**, click **See them and place them** and drag each box where you like it. Click **Done** or press Esc, and the walkthrough comes back.
5. Go heal something.

## The Start here guide

Start here is a short guide with the addon's real switches in it. What you set in the guide is really set. It has 7 steps and takes about 2 minutes.

- It opens by itself the first time you open the Healer Toolset window.
- **Back**, **Next** and **Skip** are at the bottom. **Skip** closes the guide for good, the X closes it for now. Click a dot to jump to any step.
- Nothing turns on by itself. Some switches say **(suggested)**, but each one stays off until you click it.
- The last step shows what is on and what is off.
- The first and the last step have a button for the intro video.
- Want it again? Click **Start here** at the top of the Healer Toolset window, or type `/fheal start`.

The 7 steps:

1. **Welcome to Fury's Healer Toolset**: Healing means you keep your friends alive and make them stronger. This toolset shows you how well that is going.
2. **Where do you heal?**: Pick the one that fits you. It marks the best boxes for you with (suggested).
3. **Keep your group going**: These boxes tell you when to act. Look at them during the fight.
4. **Know your numbers**: These boxes are for a quick look. They show what is up and what ran out.
5. **Look back at your fights**: The toolset can save each fight. Later you can see what went well and what did not.
6. **Take the healer test**: Want to show a group you can heal? Take the test and earn a card.
7. **You're set**: Good work. Here is what you turned on.

![The Start here guide](docs/images/start-3.jpg)

## The three steps

- **Starting out**: alerts, what you keep up, resources and horn, and your fights with the death review.
- **Dungeons**: all of that, plus group buffs, enemy debuffs, your casting rhythm and the Battle Box.
- **Trials**: all of that, plus set timers and your own trackers.

Picking a step turns nothing on. It only marks that step's switches with **(suggested)** in Start here. Every switch is your own click, and what you already turned on stays as it is.

## The Healer Toolset window

Type `/fheal`. It works right away, with nothing turned on. Six tabs. Nothing in them tells you which skill, set or champion star to use: they show what your own setup does, and how you get there is your call.

- **Overview**: your role and stats, what your bars, class passives and gear give, which parts are on, your last fight and your last Healer card.
- **Setup check**: the kinds of healing on your bars (burst, over time, ground, damage shield, more than one player, single target), what your setup gives the group, the buffs in your Group buffs box that nothing of yours gives, your numbers, what your slotted champion stars do for the heals on your bars (checked and shown, never recommended, as in Tank Toolset), whether you are ready (food, mundus, gear, weapon charge, empty slots, unspent points), and set bonuses or effects that only work from one bar. **Look it up** (English game): click a slotted skill or worn set to open its page on ESO-Skillbook or ESO-Sets, after the game asks. **Copy as text** for asking advice.
- **Your gear** (in Setup check), in general terms only: how many pieces can still be upgraded to gold, are under your level, or have no enchant or no trait. It never names a set.
- **Fights**: your kept fights, picked from a list. At the top, a **healing graph**: one bar per 5 seconds of raw healing, dips under half your average in gold, deaths as red lines. Point at a bar for its time and the skill that healed most.
- **Test**: the Healer test: what it needs, the levels, your last result, **Start the test** and **My cards**.
- **Trackers**: your own trackers, picked from the effects the game showed in your last fight: on you, on the group or on the enemy. No ids to type. Tick an effect to track it (up to 12); each tracker can show only when missing, count only yours, play a sound when it drops, or show only in combat. Each tracker can also have a **trigger**, a skill on your bars or an effect of yours from your last fight (for passives), with its own seconds left. They show in the **Your trackers** box (seconds left, gold under 3 seconds, a red x when missing, how many group members have a group effect), and the Fights tab lists each one's time up.
- **Learn**: what healing guides agree on (the outcomes, with where the addon shows each one), the growth path from Starting out to Trials, and short Why cards behind the numbers.

**Start here** and the settings gear are at the top of the window.

![The Setup check tab](docs/images/setup-check.png)

![The Learn tab](docs/images/learn.png)

**Compare gear** on the Setup check tab saves your numbers, then shows what went up or down after you change gear.

## The boxes

Every box is off until you turn it on. The same 13 boxes are in Fury's Tank, Healer and DPS Toolset, and all of them work in every role, also when you have only one of the three.

- **Battle Box**: your numbers for the fight you are in. For a tank: fight time, taunt and block uptime, damage taken, biggest hit, healing in, shields, hits blocked, missed blocks, your average health, stamina and magicka, **If base only** (the damage with only your resistances), and Breach, Minor Vulnerability and Off Balance on your target. For a healer: healing per second, the same with overheal, and the overheal share. For a damage dealer: DPS and boss DPS.
- **Alerts**: short lines that come up when something needs you and go away by themselves: low health, a dead group member, a buff about to drop, an effect that is off, ultimate ready, running dry, potion ready, heavy hits on you or your group, a target nobody has taunted, your taunt running out, something to cleanse, who is out of your heal range, and your finisher.
- **Target warning**: an icon by the crosshair while one of the alerts you pick is true. For a tank that is an enemy nobody has taunted. An enemy another tank has taunted shows nothing.
- **Combat warning**: a big word in the middle of the screen: the game's own combat tips (Block, Dodge, Interrupt, Break free) or any of the alerts. The tips need the game's own setting: Settings > Combat > **Active Combat Tips** on **Always**.
- **What you keep up**: one row for everything on your bars that lasts, with the seconds left. Heals over time, group buffs, debuffs on the boss, set effects, the synergies you give and the ones you take, and four overheal trackers (Ink-Scribe's Verve, Spell Power Cure, Maligalig's Maelstrom, Enlivening Overflow).
- **Enemy debuffs**: the boss and your current target, with the seconds left on each Major and Minor debuff and on yours. A red "off" is a debuff of yours that is not on it. The game hides some effects other players apply, so a few rows may show only your own.
- **Set timers**: a line for each set you wear whose bonus has a cooldown: ready, or the seconds until it can fire again. Outside the English game the cooldown can't be read, so the line shows how long ago the set last fired.
- **Group buffs**: one row per group member, one column per buff. A green number is from you, blue is from someone else, a red x is missing, a grey - is out of your heal range. **Only who is missing something** hides everyone who is covered.
- **Meter**: your resistances against the cap, max health, critical resistance, block mitigation and cost, how much of a hit you stop, what a 100,000 hit becomes, and your regen. Green is at the cap, yellow and red are wasted points.
- **Resources and horn**: magicka, stamina, ultimate, whether your War Horn is ready, and Major Force on you.
- **Rhythm**: skills a minute, how many had a light attack before them, and the share of the time you were casting, each with its aim.
- **Taunt list**: one row per enemy with the time left on its taunt, the taunt counter and immunity. It flashes red when your taunt is lost and orange when your taunt did not land. It can also flash blue when another tank took it, show the taunts of other tanks, how many enemies an area taunt would take now, and play a sound when a taunt has 5 seconds left.
- **Your trackers**: the effects you picked on the Trackers tab, with the seconds left.

**Pick what a box shows.** In the settings of a box, **Lines for Healer** is a list you tick. The lines made for your role come first, then the ones of the other roles. So a healer who also does damage can put DPS in the Battle Box, and a damage dealer who holds adds can have the taunt list.

**When a box shows.** Every box has the same choices: **Only in combat**, only when your group role is Healer, and **After a fight**: hide right away, stay up 1 to 10 minutes, or stay until you close it with the small X above it (or `/fheal close`).

**Moving and sizing.** Click **Move my boxes** (or type `/fheal move`), drag a box to move it, and drag its corner to size it. Click **Done** or press Esc. **Reset places** puts them all back.

**Outline in your role's color.** A soft glow around your boxes: blue for Tank, green for Healer, red for DPS. You can change each color. It is off until you turn it on.

## Fights

Click the **Fights** tab, or type `/fheal fights`. Turn on **Keep fights** first (Healer Toolset settings > Fights, or the Fights step of Start here). Your last 10 fights, and up to 50 more that you mark with **Keep**. **Name** gives a fight a name, **Post** puts a short summary in your chat box, **Delete** removes it. What a fight shows: casts per minute, early recasts, healing done and overheal, raw healing per second (overheal included), active time, dips under half your average, how many skills had a light attack before them, time on your back bar, healing by skill with each skill's longest gap, what your shields absorbed and who each shield missed most, your group buffs on each player during the boss, what you kept up, the synergies you gave, and your resources (lowest, time dry, time full). Every number depends on the fight: none of them is a pass mark.

**More facts (information only)**: one switch per line, for players who want them: burst heal share, first up after the pull, Off Balance on the enemy, your weapon enchants on the enemy, stacks of your stacking debuffs, enemy armor taken off by the group's debuffs and enchants (an instanced enemy has 18,200), players reached per cast for your group buffs, your magicka when group health dropped fast, ultimate gained and cast, the healing-done effects on you at your biggest heals, and (in Setup check) your mundus stone's number with your Divines pieces. None of it is judged or counted in the Healer test.

**Encounter log in dungeons and trials** turns the game's encounter log on when you enter a group dungeon or trial, and off when you leave, for players who upload their logs.

The death review shows, for each death, the last 5 seconds of that player's health and your heals on them, and whether they were in your heal range.

Healing done is shown so you can compare your own fights. It is never graded.

**Parts of a fight** turns each part on or off, and adds the parts of the other roles when their toolset is installed. Other switches: **Boss fights only**, the shortest fight to keep, **Open the fight when it ends**, and **Only when my group role is Healer**.

Fights and cards also remember the build you had loaded in Fury's Armory Toolset, shown as **Armory Toolset build: <name>**.

## The Healer test

A 10 minute test on a dummy in your house. Target Centurion, Robust Refabricated is the one made for it: a veteran dungeon dummy with no buffs. The levels are counted like Tank Toolset's Qualification Card.

Click the **Test** tab, or type `/fheal test`. You must be in a house, alone (no group, no companion out), with the encounter log on. Click **Start the test**: the clock starts when your fight with the dummy starts.

- **Basic**: steady casting (40 or more casts a minute, 50 to 60 is the aim), never fully dry, and a heal over time up 80% of the time.
- **Advanced**: Basic, and 3 of your buffs, debuffs, synergies or set effects up 50% or more of the time they could be up.
- **Expert**: Basic, and 5 of them up 80% or more.

**Stopped early?** Press **Stop the test**, or fail it, and the Test tab shows your results so far and the level they would give. A test that ends early gives no card.

Pass and you get a Healer Qualification Card with a code anyone with the addon can check (`/fheal verify CODE @account`), and a **Copy for Discord** button.

Your 10 newest cards are kept under **My cards**. The code catches an edited card. The encounter log of that fight is the real proof.

**Page 2 and Keep.** **Page 2** on a card shows everything the test fight recorded: casting, deaths, what you kept up, each skill, each group member and resources. Cards earned before 2026.12.21.13 have no page 2. **Keep** holds a card: up to 5 kept cards stay on top of the 10 newest. A card also shows the Armory Toolset build it was earned with.

**Your cards in every role.** With another of Fury's role toolsets installed, the Test tab lists the newest card of each role with its level, date and check command.

## The same in every role

Fury's Tank, Healer and DPS Toolset have the same window, the same tabs, the same boxes, the same names, the same settings and the same five keys, so you know where to look whatever you play.

With two or more of the three installed:

- Each toolset shows its boxes only while you play its role. **Follow my group role** turns that off.
- A row of role tabs (Tank, Healer, DPS) sits above the window and switches between them.
- `/frole` opens the toolset of the role you have selected. The other words work too: `/frole fights`, `/frole setup` and so on.
- In the settings of a box, **Show it in** picks the roles it is on in, and there is a **Lines for** list for each role.
- **All role toolsets** is the first box on the settings page. It has every shared box and switch in one place.
- **Same places in these roles**: a box sits in the same place and size in the roles you tick. Move one and it moves in the others.
- Each **Fights** tab also shows what the others saved about the same fight. With **Parts of a fight** you can add the parts of the other roles to yours, such as the DPS sheets on a healer.
- Trackers can be copied from another role. Cards earned in more than one role share one check code.

## Commands and keys

- `/fheal` opens the Healer Toolset window: your role and stats, what your bars, class passives and gear give, which parts are on, your last fight and your last Healer card.
- `/fheal start` opens Start here.
- `/fheal guide` opens one page on what each part does.
- `/fheal close` puts away the boxes that stay up after a fight.
- `/fheal fights` opens the Fights tab. `/fheal test` opens the Test tab. `/fheal card` shows your last card, `/fheal cards` lists your cards.
- `/fheal overview`, `/fheal setup`, `/fheal trackers` and `/fheal learn` open the other tabs.
- `/frole` opens the toolset of the role you have selected (with Tank or DPS Toolset installed too).
- `/fheal settings` opens the settings. `/fheal options` does the same.
- `/fheal move` lets you drag the boxes. Type it again to lock them.
- `/fheal verify CODE @account` checks someone's card.
- `/fheal skills` prints what the addon read from your bars, class passives and gear.
- `/fheal ids` checks the effect ids against their English names (on an English game client).
- `/fheal help` lists them all.
- `/furyheal` does the same, in case another addon uses `/fheal`.

**Keys:** press Esc, click **Controls**, then click **Fury's Addons**. Under **Fury's Healer Toolset** you can set keys for the window, the page on what each part does, **Move my boxes**, the test, and putting the boxes away after a fight. They start with no key.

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
