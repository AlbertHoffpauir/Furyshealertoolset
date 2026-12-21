# Fury's Healer Toolset

**English** | [Deutsch](README.de.md) | [Français](README.fr.md) | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

**AI disclosure:** This addon's code was written with the assistance of an AI coding assistant (Claude by Anthropic), working from my designs and instructions. I test every release in game on my own characters before it goes up, and I maintain it. Please report any problem in the comments.

**What needs you, what you keep up, who has your buffs, and how your fights went. In one place.**

> **Alpha test.** This addon is still under development. It needs real feedback from healers to firm it up. If something is wrong, missing or gets in your way, please tell me in the [comments](https://www.esoui.com/downloads/info5265-FurysHealerToolset.html#comments).

Healing in ESO means watching a lot of things at once, and the tools for it are spread over many places. This addon puts what a healer watches into a few small boxes you can move, gives you a summary after each fight, and has a 10 minute Healer test with a card you can share.

It is made for healers who are starting out, and it keeps helping as you grow into dungeons and trials.

## What you need

You need these free libraries. In Minion, search for each one and install it.

- [LibAddonMenu-2.0](https://www.esoui.com/downloads/info7-LibAddonMenu.html) (version 43 or newer). It makes the settings page.
- [LibFury](https://www.esoui.com/downloads/info5161-LibFury.html) (2026.12.21.01 or newer). It holds the look, pop-ups and settings windows that all Fury addons share.
- [LibAsync](https://www.esoui.com/downloads/info2125-LibAsync.html) (3.1.6 or newer), by votan, Sharlikran and Dack. LibFury needs it.

The addon is made for keyboard and mouse. It is not built or tested for gamepad mode.

## Your first five minutes

1. Install the addon and the libraries, then start the game.
2. Type `/fheal` in chat and press Enter (or click the Healer Toolset icon in the Command Center). The Healer Toolset window opens, and the first time **Start here** opens over it: a walkthrough in its own window, one part per step, with the real switches in it.
3. On **Where are you as a healer?**, pick **Starting out**, **Dungeons** or **Trials**, or turn on each part yourself in the steps after it.
4. On **Place your boxes**, click **Move my boxes** and drag each box where you like it. Click **Done** or press Esc, and the walkthrough comes back.
5. Go heal something.

## The three steps

- **Starting out**: alerts, a warning for heavy hits on you, what you keep up (heals over time first) with a warning when something drops, the horn, and the fight summary with its death review.
- **Dungeons**: all of that, plus the group buff grid, the enemy debuffs box and your casting rhythm.
- **Trials**: all of that, plus heavy-hit warnings for group members, set timers and a potion reminder.

A step only turns things on. You can still turn any box on or off by hand.

## The Healer Toolset window

Three tabs. Nothing in them tells you which skill, set or champion star to use: they show what your own setup does, and how you get there is your call.

- **Overview**: your role and stats, what your bars, class passives and gear give, which parts are on, your last fight and your last Healer card.
- **Setup check**: the kinds of healing on your bars (burst, over time, ground, damage shield, more than one player, single target), what your setup gives the group, the buffs in your Group buffs box that nothing of yours gives, your numbers, what your slotted champion stars do for the heals on your bars (checked and shown, never recommended, as in Tank Toolset), whether you are ready (food, mundus, gear, weapon charge, empty slots, unspent points), and set bonuses or effects that only work from one bar. **Copy as text** for asking advice.
- **Learn**: what healing guides agree on (the outcomes, with where the addon shows each one), the growth path from Starting out to Trials, and short Why cards behind the numbers.

## The boxes

**Alerts.** What needs you right now, most urgent first: heavy hits coming, low health (you, the tank, then the others), harmful effects you can cleanse, dead group members, running dry, a buff about to drop, and how many are out of your heal range. Heavy-hit warnings name the attack and count down. They can play a sound; pick which game sound and hit Test to hear it. They never tell you what to do. Block, dodge or walk out is your call.

**What you keep up.** How much of the fight each thing you give was up: heals over time, buffs for the group, debuffs on the boss, synergies and set effects. They are read from your bars, class passives and gear, so there is nothing to set up. A synergy counts as up for 20 seconds after each cast, because each player can take a synergy once every 20 seconds. Channeled heals are not counted as heals over time. Optional lines: a red warning when something you keep up has dropped, your skills per minute with how many had a light attack before them, and a gold line when your quickslot potion is ready.

Overheal trackers, each with its own switch: Ink-Scribe's Verve (Arcanist), Spell Power Cure, Maligalig's Maelstrom and Enlivening Overflow.

**Group buffs.** One row per group member, one column per buff, with the seconds left. A green number is from you, blue is from someone else, a red x is missing, a grey - is out of your heal range. **Only who is missing something** hides everyone who is covered. Pick the columns in Start here. It works in every zone.

**Enemy debuffs.** The boss and your current target, each with its name: every Major and Minor debuff and every debuff of yours with the seconds left, gold under 3 seconds, and a red x for a debuff your bars give that is not on it. The game hides some effects other players apply, so a few rows may show only your own.

**Horn.** With a War Horn slotted: whether it is ready, and when someone else's Major Force is already up. No magicka, stamina or ultimate bars, since the game already shows them.

**Set timers.** A line for each set you wear whose bonus has a cooldown: ready, or the seconds until it can fire again. What you wear decides what shows. On a non-English game client the cooldown can't be read, so the line shows how long ago the set last fired.

## Fight summary

Type `/fheal fight`. Your last 10 fights: casts per minute, early recasts, healing done and overheal, raw healing per second (overheal included), active time, dips under half your average, how many skills had a light attack before them, time on your back bar, healing by skill with each skill's longest gap, your group buffs on each player during the boss, what you kept up, the synergies you gave, and your resources (lowest, time dry, time full). Every number depends on the fight: none of them is a pass mark.

**More facts (information only)**: one switch per line, for players who want them: burst heal share, first up after the pull, Off Balance on the enemy, your weapon enchants on the enemy, stacks of your stacking debuffs, enemy armor taken off by the group's debuffs and enchants (an instanced enemy has 18,200), players reached per cast for your group buffs, your magicka when group health dropped fast, ultimate gained and cast, the healing-done effects on you at your biggest heals, and (in Setup check) your mundus stone's number with your Divines pieces. None of it is judged or counted in the Healer test.

**Encounter log in dungeons and trials** turns the game's encounter log on when you enter a group dungeon or trial, and off when you leave, for players who upload their logs.

The death review shows, for each death, the last 5 seconds of that player's health and your heals on them, and whether they were in your heal range.

Healing done is shown so you can compare your own fights. It is never graded.

## The Healer test

A 10 minute test on a dummy in your house. Target Centurion, Robust Refabricated is the one made for it: a veteran dungeon dummy with no buffs. The levels are counted like Tank Toolset's Qualification Card.

- **Basic**: steady casting (40 or more casts a minute, 50 to 60 is the aim), never fully dry, and a heal over time up 80% of the time.
- **Advanced**: Basic, and 3 of your buffs, debuffs, synergies or set effects up 50% or more of the time they could be up.
- **Expert**: Basic, and 5 of them up 80% or more.

Pass and you get a Healer Qualification Card with a code anyone with the addon can check (`/fheal verify CODE @account`), and a **Copy for Discord** button.

Each box, and the fight summary, has **Only when my group role is Healer**, so it stays quiet when you play damage or tank.

## Commands

- `/fheal` opens the Healer Toolset window: your role and stats, what your bars, class passives and gear give, which parts are on, your last fight and your last Healer card.
- `/fheal start` opens Start here.
- `/fheal guide` opens one page on what each part does.
- `/fheal settings`, `/fheal fight`, `/fheal test`, `/fheal card`, `/fheal move`.
- `/fheal skills` prints what the addon read from your bars, class passives and gear.
- `/fheal ids` checks the effect ids against their English names (on an English game client).
- `/fheal help` lists them all.

## Good to know

- The game doesn't tell addons who took your synergies, so the summary counts the synergies you gave, not who took them.
- Skills, buffs and sets are read in your game client's own language. Outside English this is new, so if a skill of yours is missing from What you keep up, please say so in the comments.
- If you have an addon that does the same job as one of these boxes, turn one of them off so they don't conflict.

## Sources

Ideas and facts from, A to Z: Buff The Group (bitrock, garlicmoon), Combat Metrics (Solinur), DebuffTracker (SkullElf), ESO-Skillbook, and [Healer's Haven](https://discord.com/channels/694302562211463289), a healer community whose guides set the bar for how healing is taught. Everything here is written in our own words and checked against the game.

## Languages

The addon follows your game client: English, Deutsch, Français, Español, Русский, 日本語 and 简体中文. This README in each language: [English](README.md) | [Deutsch](README.de.md) | [Français](README.fr.md) | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

## License

See [LICENSE](FurysHealerToolset/LICENSE).
