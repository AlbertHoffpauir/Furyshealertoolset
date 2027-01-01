![Fury's Healer Toolset](docs/images/banner.png)

# Fury's Healer Toolset

**English** | [Deutsch](README.de.md) | [Français](README.fr.md) | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

**Website:** guides, videos and what's new. [toolset.furyous.me](https://toolset.furyous.me/addons/healer.html)

**AI disclosure:** This addon's code was written with the assistance of AI, working from my designs and direction. I test every release in game in my own guilds before it goes up, and I maintain it.

**What needs you, what you keep up, who is missing your buffs, which skill is due, and how your fights went. In one place.**

> **Beta test.** This addon is still under development. It needs real feedback from healers to firm it up. If something is wrong, missing or gets in your way, please tell me in the [comments](https://www.esoui.com/downloads/info5265-FurysHealerToolset.html#comments).

Healing in ESO means watching a lot of things at once, and the tools for it are spread over many places. This addon helps a healer at three moments.

- **Before the fight**: the Setup check shows what your bars, passives and gear give the group, and whether you are ready.
- **During the fight**: a few small boxes you can move, for what a healer watches: what needs you now, what you keep up, who has your buffs and who is missing them, and a rotation bar that shows which of your own skills is due.
- **After the fight**: your last fights with a death review and what to fix, and a 10 minute Healer test with a Qualification Card you can share.

It is made for healers who are starting out, and it keeps helping as you grow into dungeons and trials.

Everything starts turned off. Nothing shows until you turn it on, and one window, Battle HUD, sets up every box.

**Video tutorial:** see how everything works in my video. [Watch it on YouTube](https://youtube.com/live/a_ZwAepCIMI).

![The Overview tab of the Healer Toolset window](docs/images/overview.png)

## What you need

You need these free libraries. In Minion, search for each one and install it.

- [LibAddonMenu-2.0](https://www.esoui.com/downloads/info7-LibAddonMenu.html) (version 43 or newer). It makes the settings page.
- [LibFury](https://www.esoui.com/downloads/info5161-LibFury.html) (2026.12.30.10 or newer). It holds what all Fury addons share: the look, the settings windows, Battle HUD, the boxes, the rotation bar and the fight reader.
- [LibAsync](https://www.esoui.com/downloads/info2125-LibAsync.html) (3.1.6 or newer), by votan, Sharlikran and Dack. LibFury needs it.

Optional: LibGroupBroadcast, only if you want to share your fight numbers with your group. In Minion, search for LibGroupBroadcast.

The addon is made for keyboard and mouse. It is not built or tested for gamepad mode.

## Your first five minutes

1. Install the addon and the libraries, then start the game.
2. Type `/fheal` in chat and press Enter. The Healer Toolset window opens. You can also click the Healer Toolset icon in the Command Center. The first time, a short Beta test note comes first, then the **Start here** guide opens over it. Follow it. Each step has the real switches in it.
3. On **Where do you heal?**, pick **Starting out**, **Dungeons** or **Trials**. You see the list of boxes that fit, and they turn on when you say yes.
4. Click **Open Battle HUD**. Drag each box in the picture of your screen to where you like it, then close it.
5. On **Rotation bar**, open **My skills** and check what each of your skills is for. Click **Preview** to see the bar run.
6. Go heal something.

## The Start here guide

Start here is a short guide with the addon's real switches in it. What you set in the guide is really set. It has 7 steps and takes a few minutes.

- It opens by itself the first time you open the Healer Toolset window.
- **Back**, **Next** and **Skip** are at the bottom. **Skip** ends the guide for good. The X or Esc closes it for now, and it goes on at the same step next time. Click a dot to jump to any step.
- Nothing turns on behind your back. A starter kit shows you its list and asks first, and it never turns anything off.
- The first and the last step have a button for the intro video.
- The last step shows what is on and what is off.
- Want it again? Click **Start here** at the top of the window, or type `/fheal start`.

The 7 steps:

1. **Welcome to Fury's Healer Toolset**: what the toolset is for, and what a box is: a small panel on your screen that shows one thing.
2. **Where do you heal?**: pick **Starting out**, **Dungeons** or **Trials**. The pick is a starter kit: it lists the boxes that fit, and turns them on when you say yes. **Open Battle HUD** is here too.
3. **Rotation bar**: what the rotation bar is, and the way into **My skills**, where you set it up.
4. **Look back at your fights**: the switches that keep your fights, so you can open them later.
5. **Share with your group**: one switch, **Share my fight numbers**, with the reasons for it. It stays off until you click it.
6. **Take the healer test**: how the test works and where your cards are.
7. **You're set**: what you turned on, and the buttons for the window, the page on what each part does, and the settings.

**The three starter kits.** Each one has everything in the kit before it.

- **Starting out**: alerts, what you keep up, resources and horn, and your fights kept, with the death review.
- **Dungeons**: plus group buffs, enemy debuffs, your casting rhythm and the Battle Box.
- **Trials**: plus set timers and your own trackers.

You can pick a kit again later in Battle HUD, under **Starter kit**.

## The Healer Toolset window

Type `/fheal`. It works right away, with nothing turned on. Six tabs. Nothing in them tells you which skill, set or champion star to use: they show what your own setup does, and how you get there is your call.

- **Overview**: your role and stats, what your bars, class passives and gear give, which parts are on, your last fight and your last Healer card. **Open Battle HUD** is here.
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

A box is a small panel on your screen that shows one thing. Every box is off until you turn it on. The same 15 boxes are in Fury's Tank, Healer and DPS Toolset, and all of them work in every role, also when you have only one of the three.

**Battle HUD** is the one place where you set them up. Click **Open Battle HUD** on the Overview tab, or type `/fheal hud`.

- **On the left**, the boxes, sorted by what they are for. Beside each box is an icon for every role you have a toolset for. A lit icon means the box is on in that role. Click it to turn the box on or off there.
- **In the middle**, a small picture of your screen with the boxes that are on. Drag a box in the picture and it moves on your screen.
- **On the right**, the card of the box you clicked: the lines it can show, each with the same role icons, its size, and **More options** for sounds, colors and when it shows.
- **On top**: **Starter kit** turns on the boxes that fit where you play, after it showed you the list. **Rules for every box** sets once, for all boxes, when they show and how they look. **Find a box or a line** takes a word, such as horn or taunt.

**Tells you what to do now.** Look at these during the fight.

- **Alerts**: short lines that come up when something needs you and go away by themselves: low health, a dead group member, a buff about to drop, an effect that is off, ultimate ready, running dry, potion ready, heavy hits on you or your group, a target nobody has taunted, your taunt running out, something to cleanse, who is out of your heal range, your finisher, a burst window, and a boss that lost Major Breach. An alert can reach you three ways, and each way is a box of its own: the **Alerts** list, the **Combat warning** and the **Target warning**.
- **Combat warning**: a big word in the middle of the screen: the game's own combat tips (Block, Dodge, Interrupt, Break free) or any of the alerts. The tips need the game's own setting: Settings > Combat > **Active Combat Tips** on **Always**.
- **Target warning**: an icon by the crosshair while one of the alerts you pick is true. For a tank that is an enemy nobody has taunted. An enemy another tank has taunted shows nothing.
- **Rotation bar**: your own skills on a bar that slides with the time: what you cast, what is due now with its key, and what comes next. It has its own section below.
- **Missing your buffs**: one row for each buff you give the group, with the names of the group members who don't have it right now. It reads your skills, ultimates, sets and class passives, so there is nothing to set up. A buff from someone else counts too: that player has it. It shows only in a group, for living players in your heal range. **Only buffs someone is missing** hides a buff while everyone has it.

**Timers to watch.** What is up and what ran out.

- **What you keep up**: one row for everything on your bars that lasts, with the seconds left. Heals over time, group buffs, debuffs on the boss, set effects, the synergies you give and the ones you take, and four overheal trackers (Ink-Scribe's Verve, Spell Power Cure, Maligalig's Maelstrom, Enlivening Overflow).
- **Enemy debuffs**: the boss and your current target, with the seconds left on each Major and Minor debuff and on yours. A red "off" is a debuff of yours that is not on it. The game hides some effects other players apply, so a few rows may show only your own.
- **Group buffs**: one row per group member, one column per buff. A green number is from you, blue is from someone else, a red x is missing, a grey - is out of your heal range. **Only who is missing something** hides everyone who is covered.
- **Set timers**: a line for each set you wear whose bonus has a cooldown: ready, or the seconds until it can fire again. Outside the English game the cooldown can't be read, so the line shows how long ago the set last fired.
- **Taunt list**: one row per enemy with the time left on its taunt, the taunt counter and immunity. It flashes red when your taunt is lost and orange when your taunt did not land. It can also flash blue when another tank took it, show the taunts of other tanks, how many enemies an area taunt would take now, and play a sound when a taunt has 5 seconds left.
- **Your trackers**: the effects you picked on the Trackers tab, with the seconds left.

**Your numbers.** For a quick look, in the fight and after.

- **Battle Box**: your numbers for the fight you are in. For a tank: fight time, taunt and block uptime, damage taken, biggest hit, healing in, shields, hits blocked, missed blocks, your average health, stamina and magicka, **If base only** (the damage with only your resistances), and Breach, Minor Vulnerability and Off Balance on your target. For a healer: healing per second, the same with overheal, the overheal share and group deaths. For a damage dealer: DPS, boss DPS, the share of your damage that went into bosses, critical hits and your biggest hit.
- **Meter**: your own numbers right now. For a tank: your resistances against the cap, max health, critical resistance, block mitigation and cost, how much of a hit you stop and what a 100,000 hit becomes. For a damage dealer: penetration, also against your target's armor, critical chance, critical damage against the cap, and weapon or spell damage. For a healer: healing done, critical healing and healing taken. Regen and the costs of a roll dodge and a break free are there for everyone. Green is at the cap, yellow and red are wasted points.
- **Resources and horn**: your health, magicka, stamina and ultimate, how long until your ultimate is ready, when you can drink your potion, whether your War Horn is ready, and Major Force on you.
- **Rhythm**: skills a minute, how many had a light attack before them, and the share of the time you were casting, each with its aim. A bash does not count as a light or heavy attack. It can also show inside the Battle Box instead of in a box of its own.

**Pick what a box shows.** On the card of a box, each line has an icon for each role. The lines made for your role come first, then the ones of the other roles. So a healer who also does damage can put DPS in the Battle Box, and a damage dealer who holds adds can have the taunt list.

**When a box shows.** **Rules for every box** has the same choices for all of them: **Only in combat**, **Follow my group role**, and **After a fight**: hide right away, stay up 1 to 10 minutes, or stay until you close it with the small X above it (or `/fheal close`). A box that should differ has its own switches under **More options**.

**Moving and sizing.** Drag a box in the picture of Battle HUD. Or click **Move my boxes** (or type `/fheal move`), drag a box on the real screen, and drag its corner to size it. Click **Done** or press Esc. **Reset places** puts them all back.

**Outline in your role's color.** A soft glow around your boxes: blue for Tank, green for Healer, red for DPS. You can change each color. It is off until you turn it on.

## The rotation bar

The rotation bar is a rotation helper. It shows your own skills on a bar that slides with the time: what you just cast, what is due now with its key, and what comes next. You tell it once what each skill is for in **My skills**, and it works out the order from your timers.

It never picks a skill or a set for you. It works with what is on your bars, in every role.

**What you see**

- A line stands for now. Left of the line is what you cast. At the line is the skill that is due, with its key on it. Right of the line is what comes next.
- **SWAP** is a tile of its own: swap bars, then press the skill behind it.
- **A small mouse** on the front edge of a skill is the light attack mark. When it reaches the line, light attack, then press the skill's key. An **X** in the past marks a skill that had no light attack before it.
- **HEAVY ATTACK** comes up when you have too little Magicka or Stamina for a skill.
- A shield covers what comes next while the enemy can't be hurt. Your timers run on, and no time counts as lost.
- You can add the words (the key and the name of the next skill), a thin countdown under the bar, a sound before each skill, the synergy you are offered, and your potion when you can drink it.

**Set it up**

1. Type `/fheal hud` to open Battle HUD. Click **Rotation bar**, then the icon of your role. The bar is on.
2. Click **My skills** on its card, or type `/fheal rotation`. Every skill on your bars is listed with a job. The first guess comes from the skill's own text, so most are right already.
3. Check the jobs, and change the ones that are wrong with the drop-down. The jobs are listed below.
4. Click **Preview**, then close the window. The bar runs a made-up fight of a minute with your skills and your setup, so you see what it will ask for before you try it.
5. Place the bar with **Move my boxes**. While you move it, drag its left or right edge to show more or fewer seconds.
6. Go to a target dummy and follow it: light attack when the mouse reaches the line, then the key on the skill.

**The jobs**

- **DoT to keep up**: shown a second before it runs out.
- **Buff or debuff**: kept up like a DoT, on you or on the enemy.
- **Spammable**: fills the gaps. The top one is used.
- **Execute**: once the execute starts, only this one is shown. You set the health it starts at, or leave it to the skill's text.
- **Charge builder** and **Charge spender**: the builder comes up until you have enough charges, the spender when you do.
- **Ultimate**: as soon as it is ready, at a number of ultimate points you set, or not shown.
- **Heal when low**: goes before everything when your health is under the share you set.
- **Resource builder**: goes first when your Magicka or Stamina is low. Only a heal goes before it.
- **Toggle**: comes up while it is switched off.
- **Never suggest**: not on the bar. Its key always works.

**More in My skills**

- **By group** shows a box for each job. Drag a skill to another box, or in front of another skill.
- **My opener**: the first skills of a fight, in your order, once. After them the bar goes on with what is due.
- **Sort by my damage** puts skills with the same job in the order of your own damage per cast, from the fights you kept.
- A skill whose timer the game gets wrong can have your own seconds.
- **Keep my setup for**: all your characters, this character, or the skills on your bars now, if you use one skill in two ways.
- When you change skills, a small pop-up names the new ones and the job they got for now.

**Options worth knowing** (Battle HUD > Rotation bar > More options)

- **Press early (ms)**: the bar brings a skill to the line a little before you can cast it. The game holds a press that comes a little early and casts the skill the moment it can, so no time is lost between two skills. A light attack pressed more than about 0.1 seconds early goes missing, so 50 fits when you light attack before every skill.
- **Refresh before a swap**: before it asks for a bar swap, the bar first shows a timed skill on the bar you are on that runs out soon. You swap less often.
- **When several are due**: least time left, DoTs first, or buffs and debuffs first.
- **Show buffs before the pull**: outside a fight the bar shows the buffs that don't run.
- **Hide it against players**: no bar in Cyrodiil, the Imperial City and battlegrounds.
- **Holding keys back**: three switches, all off at first. They drop a key press of yours: a skill key until your light attack is out, a ground skill you just placed, or a skill that is not due. Two quick presses cast a skill anyway, except for the ground skill. They work only in a fight, while the bar shows, and never against players. Attacks, block, dodge, bar swap, synergies, potions, your ultimate and your heal always work.

**Getting good with it**

- Learn the bar first and leave **Holding keys back** off. Turn one switch on later if you keep making the same slip.
- Watch two things only: the mouse (light attack now) and the key at the line (press it next). The rest of the bar is there so you can look ahead.
- Don't chase the bar in a real fight. It knows your timers, not the boss. When you have to move, block or dodge, do that, and the bar picks up where you are.
- Practice on a dummy until your hands know the order, then take it into a dungeon.
- An X left of the line is a light attack you lost. Many of them in a row mean you press the skill before the light attack is out.
- It helps most while you learn a rotation, and on a build you don't play every day.

## Fights

Click the **Fights** tab, or type `/fheal fights`. Turn on **Keep fights** first (Healer Toolset settings > Fights, or the Fights step of Start here). Your last 10 fights, and up to 50 more that you mark with **Keep**. A fight comes in the same order as in the Tank and DPS Toolset: What to fix, Your numbers, What you kept up, the graph, Deaths, Resources, Your skills, then the healer's own parts. Rows have columns; point at a row for the full sentence. For how long something was up, green is 90% of the time or more, yellow from 70%, red under that. **Name** gives a fight a name, **Post** puts a short summary in your chat box, **Delete** removes it. What a fight shows: casts per minute, early recasts, healing done and overheal, raw healing per second (overheal included), active time, dips under half your average, how many skills had a light attack before them, time on your back bar, healing by skill with each skill's longest gap, what your shields absorbed and who each shield missed most, your group buffs on each player during the boss, what you kept up, the synergies you gave, and your resources (lowest, time dry, time full). Every number depends on the fight: none of them is a pass mark.

**More facts (information only)**: one switch per line, for players who want them: burst heal share, first up after the pull, Off Balance on the enemy, your weapon enchants on the enemy, stacks of your stacking debuffs, enemy armor taken off by the group's debuffs and enchants (an instanced enemy has 18,200), players reached per cast for your group buffs, your magicka when group health dropped fast, ultimate gained and cast, the healing-done effects on you at your biggest heals, and (in Setup check) your mundus stone's number with your Divines pieces. None of it is judged or counted in the Healer test.

**Encounter log in dungeons and trials** turns the game's encounter log on when you enter a group dungeon or trial, and off when you leave, for players who upload their logs.

The death review shows, for each death, the last 5 seconds of that player's health and your heals on them, and whether they were in your heal range.

Healing done is shown so you can compare your own fights. It is never graded.

**Your group** shows the totals of the players who share their fight numbers, next to yours.

**Parts of a fight** turns each part on or off, and adds the parts of the other roles when their toolset is installed. Other switches: **Boss fights only**, the shortest fight to keep, **Open the fight when it ends**, and **Only when my group role is Healer**.

Fights and cards also remember the build you had loaded in Fury's Armory Toolset, shown as **Armory Toolset build: <name>**.

## The Healer test

A 10 minute test on a dummy in your house. Target Centurion, Robust Refabricated is the one made for it: a veteran dungeon dummy with no buffs. The levels are counted like Tank Toolset's Qualification Card.

Click the **Test** tab, or type `/fheal test`. You must be in a house, alone (no group, no companion out), with the encounter log on. Click **Start the test**: the clock starts when your fight with the dummy starts.

- **Basic**: steady casting (40 or more casts a minute, 50 to 60 is the aim), never fully dry, and a heal over time up 80% of the time.
- **Advanced**: Basic, and 3 of your buffs, debuffs, synergies or set effects up 50% or more of the time they could be up.
- **Expert**: Basic, and 5 of them up 80% or more.

**Stopped early?** Press **Stop the test**, or fail it, and the Test tab shows your results so far and the level they would give. A test that ends early gives no card.

Pass and you get a Healer Qualification Card: a drawn card with the crest and your level, three big numbers (casts per minute, your heal over time, lowest resource), what you kept up with a bar for each, the ladder of levels and a verify code. It is made for a screenshot. Anyone with the addon can check the code (`/fheal verify CODE @account`), and there is a **Copy for Discord** button.

Only buffs that reach the group count. A buff that only you get does not.

Your 10 newest cards are kept under **My cards**. The code catches an edited card. The encounter log of that fight is the real proof.

**Page 2 and Keep.** **Page 2** on a card shows every line with its check mark, healing, early recasts and what to work on, and then everything the test fight recorded: casting, deaths, what you kept up, each skill, each group member and resources. Cards earned before 2026.12.21.13 have no page 2. **Keep** holds a card: up to 5 kept cards stay on top of the 10 newest. A card also shows the Armory Toolset build it was earned with.

**Your cards in every role.** With another of Fury's role toolsets installed, the Test tab lists the newest card of each role with its level, date and check command.

## Share with your group

**Share my fight numbers** is one switch for all your role toolsets. With it on, the players in your group who share too see your totals of a fight, and you see theirs, on the Fights tab under **Your group**.

- Sent every 5 seconds in a fight and once at its end: a tank's damage taken and how long the taunts held, a healer's healing, shields and overheal, a damage dealer's damage and damage on bosses.
- Only totals are sent, and nobody is ranked. Nothing is sent while it is off. It is off until you turn it on.
- After a wipe, the group can look at what was missing instead of guessing. Each player who shares fills in one more row, for everyone.
- It needs the free library LibGroupBroadcast. In Minion, search for LibGroupBroadcast.
- With LibGroupCombatStats you also see the healing and damage that players share from other addons. In Minion, search for LibGroupCombatStats.

## The same in every role

Fury's Tank, Healer and DPS Toolset have the same window, the same tabs, the same boxes, the same rotation bar, the same Qualification Card, the same names and the same five keys, so you know where to look whatever you play.

- **One Battle HUD** for every role you have a toolset for. The role icons beside each box and each line turn it on or off in that role, and **Looking at** picks the role whose screen you see.
- **One color rule** for how long something was up, on every page: green from 90% of the time, yellow from 70%, red under that.
- **One card**: the drawn Qualification Card with your level, three big numbers, the ladder of levels and the verify code. **Page 2** has the details. A test that ends early shows your results so far.
- A fight comes in the same order on every Fights tab: What to fix, Your numbers, What you kept up, the graph, then the parts of that role.

With two or more of the three installed:

- Each toolset shows its boxes only while you play its role. **Follow my group role** turns that off.
- A row of role tabs (Tank, Healer, DPS) sits above the window and switches between them.
- `/frole` opens the toolset of the role you have selected. The other words work too: `/frole fights`, `/frole setup` and so on.
- **All role toolsets** is the first box on the settings page. It shows what is on in each of them, in one place.
- **Same places in these roles**: a box sits in the same place and size in the roles you tick. Move one and it moves in the others.
- Each **Fights** tab also shows what the others saved about the same fight. With **Parts of a fight** you can add the parts of the other roles to yours, such as the DPS sheets on a healer.
- Trackers can be copied from another role. Cards earned in more than one role share one check code.

## Commands and keys

- `/fheal` opens the Healer Toolset window.
- `/fheal start` opens Start here.
- `/fheal hud` opens Battle HUD: every box, for every role.
- `/fheal rotation` opens My skills, the setup of the rotation bar.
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
- `/fheal settings` opens the settings window: one short row for each feature. The boxes on your screen are set up in Battle HUD. The settings also have **Theme** (Fury's look or the game's own look) and **Chat messages**.

**Characters.** Healer Toolset settings have a **Characters** box: All characters or This character only, plus Copy to all characters. Healer cards stay shared by all your characters.

## Optional: Fury's Command Center

With [Fury's Command Center](https://www.esoui.com/downloads/info5131.html) installed, the Healer Toolset gets an icon there that opens its window, and a **Before the pull** tile: food or drink, mundus, and empty skill and champion slots, only while you queue or are grouped in a dungeon or trial.

## Saved data

`SavedVariables\FurysHealerToolset_SV.lua`. Nothing leaves your PC, unless you turn on **Share my fight numbers**: then the totals of your fights go to the players in your group.

## Sources

Ideas and facts from, A to Z: Buff The Group (bitrock, garlicmoon), Combat Metrics (Solinur), DebuffTracker (SkullElf), ESO-Skillbook, and [Healer's Haven](https://discord.com/channels/694302562211463289), a healer community whose guides set the bar for how healing is taught. Everything here is written in our own words and checked against the game.

## Languages

The addon follows your game client: English, Deutsch, Français, Español, Русский, 日本語 and 简体中文. This README in each language: [English](README.md) | [Deutsch](README.de.md) | [Français](README.fr.md) | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

## License

See [LICENSE](FurysHealerToolset/LICENSE).

## Disclaimer

This Add-on is not created by, affiliated with or sponsored by ZeniMax Media Inc. or its affiliates. The Elder Scrolls® and related logos are registered trademarks or trademarks of ZeniMax Media Inc. in the United States and/or other countries. All rights reserved.
