-- Fury's Healer Toolset - what your slotted skills and worn sets give. Read from the game's own skill
-- and set text, so no list of skills or sets is kept here. Major and Minor effects are found by their
-- names in the game client's own language (HT.EFFECTS gives one ability id per effect; the game names
-- it). The other words looked for (heal, group, synergy...) are in the language files (MATCH_* ids).

local HT = FurysHealerToolset
local S = {}
HT.Skills = S
local Plain, Words, HasWord = LibFury.Text.Plain, LibFury.Text.Words, LibFury.Text.HasWord

local SYNERGY_MS = 20000
local HORNS = { [38563] = true, [40223] = true, [40220] = true }   -- War Horn, Aggressive Horn, Sturdy Horn
local DEBUFF_WORDS = {
    Breach = true, Vulnerability = true, Maim = true, Brittle = true, Defile = true, Cowardice = true,
    Lifesteal = true, Enervation = true, Uncertainty = true, Magickasteal = true, Timidity = true, Hindrance = true,
}

-- Major and Minor effects (and Powerful Assault): English name, one ability id that carries it,
-- and whether it is a debuff. The game gives the name in the client's language from the id.
-- /fheal ids checks each id against its English name (run it on an English client).
HT.EFFECTS = {
    { "Major Berserk", 61745 }, { "Minor Berserk", 61744 },
    { "Major Brutality", 61665 }, { "Minor Brutality", 61662 },
    { "Major Courage", 109966 }, { "Minor Courage", 121878 },
    { "Major Endurance", 61705 }, { "Minor Endurance", 61704 },
    { "Major Evasion", 63015 }, { "Minor Evasion", 61715 },
    { "Major Expedition", 101161 }, { "Minor Expedition", 61735 },
    { "Major Force", 61747 }, { "Minor Force", 103521 },
    { "Major Fortitude", 61803 }, { "Minor Fortitude", 61697 },
    { "Major Heroism", 61709 }, { "Minor Heroism", 61708 },
    { "Major Intellect", 61707 }, { "Minor Intellect", 61706 },
    { "Major Mending", 61711 }, { "Minor Mending", 61710 },
    { "Major Prophecy", 61689 }, { "Minor Prophecy", 61691 },
    { "Major Protection", 61722 }, { "Minor Protection", 61721 },
    { "Major Resolve", 86224 }, { "Minor Resolve", 185913 },
    { "Major Savagery", 61667 }, { "Minor Savagery", 61666 },
    { "Major Slayer", 93109 }, { "Minor Slayer", 76618 },
    { "Major Sorcery", 92507 }, { "Minor Sorcery", 61685 },
    { "Major Vitality", 61713 }, { "Minor Vitality", 61549 },
    { "Minor Toughness", 88490 }, { "Powerful Assault", 61771 },
    { "Major Breach", 53881, true }, { "Minor Breach", 61742, true },
    { "Major Vulnerability", 106754, true }, { "Minor Vulnerability", 79717, true },
    { "Major Maim", 61725, true }, { "Minor Maim", 61723, true },
    { "Major Brittle", 145977, true }, { "Minor Brittle", 145975, true },
    { "Major Cowardice", 147643, true }, { "Minor Cowardice", 79069, true },
    { "Minor Lifesteal", 88606, true }, { "Minor Magickasteal", 26220, true },
    { "Minor Enervation", 79907, true }, { "Minor Uncertainty", 79117, true },
    { "Minor Timidity", 140699, true },
}

-- The effect's name as the game client shows it (English when the id gives no name).
local effectNames = {}
function HT.EffectName(english)
    local name = effectNames[english]
    if name then return name end
    name = english
    for _, e in ipairs(HT.EFFECTS) do
        if e[1] == english then
            local own = zo_strformat(SI_ABILITY_NAME, GetAbilityName(e[2]))
            if own ~= "" then name = own end
        end
    end
    effectNames[english] = name
    return name
end

-- /fheal ids: each effect id with the name the game gives it, and whether it matches.
function HT.CheckEffectIds()
    local bad = 0
    for _, e in ipairs(HT.EFFECTS) do
        local own = zo_strformat(SI_ABILITY_NAME, GetAbilityName(e[2]))
        local ok = own == e[1]
        if not ok then bad = bad + 1 end
        HT.Msg(string.format("%s %d = %s%s", ok and "OK" or "WRONG", e[2], own, ok and "" or (" (want " .. e[1] .. ")")))
    end
    HT.Msg(string.format("%d of %d wrong", bad, #HT.EFFECTS))
end

local ENGLISH = LibFury.LANG == "en"

local function ReachesGroup(low)
    return HasWord(low, SI_FURYSHEALERTOOLSET_MATCH_GROUP)
end

-- The first "N seconds" in a text (in the client's own word for seconds), in ms.
local function AnySeconds(low)
    for _, word in ipairs(Words(SI_FURYSHEALERTOOLSET_MATCH_SECONDS)) do
        local n = tonumber(string.match(low, "(%d+[%.,]?%d*)%s*" .. word))
        if not n then
            local s = string.match(low, "(%d+[%.,]%d+)%s*" .. word)
            n = s and tonumber((string.gsub(s, ",", ".")))
        end
        if n then return n * 1000 end
    end
    return nil
end

-- The Major and Minor effects a text names: calls found(englishName, localName, isDebuff).
local function EachEffect(text, found)
    local seen = {}
    for _, e in ipairs(HT.EFFECTS) do
        local own = HT.EffectName(e[1])
        if string.find(text, own, 1, true) and not seen[own] then
            seen[own] = true
            found(own, e[3] == true)
        end
    end
    -- English client: also any Major or Minor effect not in the list.
    for _, pattern in ipairs(ENGLISH and { "Major (%u%a+)", "Minor (%u%a+)" } or {}) do
        for word in string.gmatch(text, pattern) do
            local effect = (string.sub(pattern, 1, 5)) .. " " .. word
            if not seen[effect] then
                seen[effect] = true
                found(effect, DEBUFF_WORDS[word] == true)
            end
        end
    end
end

local function Seconds(text, pattern)
    local n = tonumber(string.match(text, pattern))
    return n and n * 1000 or nil
end

local function NewRow(sk, key, name, kind, dur, icon)
    local row = sk.byKey[key]
    if row then
        if dur and dur > (row.dur or 0) then row.dur = dur end
        return row
    end
    row = { key = key, name = name, kind = kind, dur = dur or 0, untilMs = 0, icon = icon }
    sk.byKey[key] = row
    sk.rows[#sk.rows + 1] = row
    return row
end

local function Link(sk, id, row)
    row.fromSkill = true   -- a slotted skill or class passive gives it (a set's limit no longer applies)
    local list = sk.byAbility[id]
    if not list then
        list = {}
        sk.byAbility[id] = list
    end
    for _, r in ipairs(list) do if r == row then return end end
    list[#list + 1] = row
end

local function ReadSkill(sk, id)
    local name = zo_strformat(SI_ABILITY_NAME, GetAbilityName(id))
    local icon = GetAbilityIcon(id)
    local text = Plain(GetAbilityDescription(id, nil, "player"))
    local low = zo_strlower(text)
    local dur = GetAbilityDuration(id, nil, "player") or 0
    if dur <= 0 then
        if ENGLISH then
            dur = Seconds(low, "over (%d+%.?%d*) second") or Seconds(low, "for (%d+%.?%d*) second") or 0
        else
            dur = AnySeconds(low) or 0
        end
    end
    if HasWord(low, SI_FURYSHEALERTOOLSET_MATCH_CLEANSE) then sk.hasCleanse = true end
    if HasWord(low, SI_FURYSHEALERTOOLSET_MATCH_SYNERGY) then
        Link(sk, id, NewRow(sk, "syn:" .. name, name, "synergy", SYNERGY_MS, icon))
    end
    local overTime
    if ENGLISH then
        overTime = string.find(low, " over %d") or string.find(low, "every %d")
    else
        overTime = HasWord(low, SI_FURYSHEALERTOOLSET_MATCH_OVER_TIME)
    end
    -- A channel (like Remedy Cascade) heals only while you hold it: not a heal over time to keep up.
    local channeled = GetAbilityCastInfo(id, nil, "player")
    if HasWord(low, SI_FURYSHEALERTOOLSET_MATCH_HEAL) and dur > 0 and overTime and not channeled then
        Link(sk, id, NewRow(sk, "hot:" .. name, name, "hot", dur, icon))
    end
    local group = ReachesGroup(low)
    EachEffect(text, function(effect, isDebuff)
        if isDebuff or group then
            Link(sk, id, NewRow(sk, effect, effect, isDebuff and "debuff" or "buff", dur, icon))
        end
    end)
end

-- One bought passive, sentence by sentence, so "when you heal an ally, you gain ..." stays yours alone.
local function ReadPassive(sk, id, icon)
    local text = Plain(GetAbilityDescription(id, nil, "player"))
    for sentence in string.gmatch(text, "[^%.。]+") do
        local group = ReachesGroup(zo_strlower(sentence))
        EachEffect(sentence, function(effect, isDebuff)
            if isDebuff or group then
                local row = NewRow(sk, effect, effect, isDebuff and "debuff" or "buff", 0, icon)
                if not row.fromSkill then row.passive = true end
                row.fromSkill = true
            end
        end)
    end
end

-- Class passives you bought (your class lines, subclass lines and class mastery) that give your
-- group a Major or Minor effect, or put one on enemies. They have no cast, so they count while
-- the game shows them up.
local function ReadPassives(sk)
    local classId = GetUnitClassId("player")
    for line = 1, GetNumSkillLines(SKILL_TYPE_CLASS) do
        local _, _, isActive, _, _, _, isClassMastery = GetSkillLineDynamicInfo(SKILL_TYPE_CLASS, line)
        local mine = isActive or (isClassMastery and GetSkillLineClassId(SKILL_TYPE_CLASS, line) == classId)
        for index = 1, mine and GetNumSkillAbilities(SKILL_TYPE_CLASS, line) or 0 do
            local _, icon, _, passive, _, purchased = GetSkillAbilityInfo(SKILL_TYPE_CLASS, line, index)
            if passive and purchased then
                ReadPassive(sk, GetSkillAbilityId(SKILL_TYPE_CLASS, line, index, false), icon)
            end
        end
    end
end

-- What kind of healing a slotted skill is (Setup check), from its own text and the game's
-- target type, or nil when it neither heals nor shields. Kinds: burst (heals now), hot (heal over
-- time), ground (on a spot you pick), shield (damage shield), area (reaches more than one), single.
local TARGET = {}
function S.Kinds(id)
    if not TARGET.ground then
        TARGET.ground = GetString(SI_ABILITY_TOOLTIP_TARGET_TYPE_GROUND)
        TARGET.area = GetString(SI_ABILITY_TOOLTIP_TARGET_TYPE_AREA)
        TARGET.cone = GetString(SI_ABILITY_TOOLTIP_TARGET_TYPE_CONE)
    end
    local low = zo_strlower(Plain(GetAbilityDescription(id, nil, "player")))
    local heal = HasWord(low, SI_FURYSHEALERTOOLSET_MATCH_HEAL)
    local shield = HasWord(low, SI_FURYSHEALERTOOLSET_MATCH_SHIELD)
    if not heal and not shield then return nil end
    local k = { shield = shield }
    if heal then
        local dur = GetAbilityDuration(id, nil, "player") or 0
        if dur <= 0 then
            dur = (ENGLISH and (Seconds(low, "over (%d+%.?%d*) second") or 0)) or AnySeconds(low) or 0
        end
        local overTime
        if ENGLISH then
            overTime = string.find(low, " over %d") or string.find(low, "every %d")
        else
            overTime = HasWord(low, SI_FURYSHEALERTOOLSET_MATCH_OVER_TIME)
        end
        k.hot = dur > 0 and overTime and not GetAbilityCastInfo(id, nil, "player") and true or false
        k.burst = not k.hot
        local target = GetAbilityTargetDescription(id, nil, "player") or ""
        k.ground = target == TARGET.ground
        k.area = k.ground or target == TARGET.area or target == TARGET.cone or (GetAbilityRadius(id, nil, "player") or 0) > 0
            or ReachesGroup(low)
        k.single = not k.area
    end
    return k
end

-- One reached bonus of a worn set: its limit and the effects it gives the group.
local function ReadBonus(sk, set, bonus)
    local limited = bonus.every and bonus.lasts and bonus.lasts < bonus.every
    local limit = limited and { dur = bonus.lasts, cd = bonus.every } or nil
    if limit then sk.limits[set.name] = limit end
    if not ReachesGroup(bonus.low) then return end
    NewRow(sk, set.name, set.name, "set", 0, nil)
    EachEffect(bonus.text, function(effect, isDebuff)
        NewRow(sk, effect, effect, isDebuff and "debuff" or "buff", 0, nil)
        if limit then sk.limits[effect] = limit end
    end)
end

-- Setup check: a bonus you reach on one bar only (the weapons make the difference).
local function OneBar(set)
    for _, bonus in ipairs(set.bonuses) do
        if not bonus.perfected and bonus.need > set.least and bonus.need <= set.worn then return true end
    end
    return false
end

local function ReadSets(sk)
    for _, set in ipairs(LibFury.Loadout.Sets()) do
        sk.setNames[set.name] = true
        sk.wornById[set.id] = set.worn
        if OneBar(set) then
            local bar = set.all.front > set.all.back and "front" or "back"
            sk.oneBarSets[#sk.oneBarSets + 1] = { name = set.name, bar = bar }
        end
        for _, bonus in ipairs(set.bonuses) do
            if bonus.active then ReadBonus(sk, set, bonus) end
        end
    end
end

-- Everything your bars and gear give right now.
function S.Scan()
    local sk = { rows = {}, byKey = {}, byAbility = {}, setNames = {}, wornById = {}, limits = {}, oneBarSets = {},
        hasCleanse = false }
    LibFury.Loadout.EachSkill(function(id, slot, bar)
        ReadSkill(sk, id)
        if slot == LibFury.ULT_SLOT and HORNS[id] then sk.horn = { id = id, bar = bar } end
    end)
    ReadPassives(sk)
    ReadSets(sk)
    return sk
end

-- One shared copy for read-only users, read again only when bars, worn gear or skill points changed.
-- Fight start still takes its own fresh Scan (S.Cast writes to it).
S.Cached = LibFury.Loadout.Cached(S.Scan)

-- Wears at least `pieces` of the set with id `setId` (perfected pieces count too).
function S.WearsSet(sk, setId, pieces)
    return (sk.wornById[setId] or 0) >= pieces
end

-- A set's name in the client's language.
HT.SET_SPELL_POWER_CURE = 185
HT.SET_MALIGALIG = 619
function HT.SetName(setId)
    return zo_strformat("<<1>>", GetItemSetName(setId))
end

-- Your cast of ability `id`. Returns true when it was an early recast: a heal over time or buff
-- of yours that still had more than a third of its time left.
function S.Cast(sk, id, now)
    local list = sk and sk.byAbility[id]
    if not list then return false end
    local early = false
    for _, row in ipairs(list) do
        if row.dur > 0 then
            if (row.kind == "hot" or row.kind == "buff") and row.untilMs - now > row.dur / 3 then
                early = true
            end
            row.untilMs = now + row.dur
        end
    end
    return early
end

-- Your effects on a unit: name -> ends (game seconds).
local function Mine(tag, into)
    for _, e in ipairs(LibFury.Fight.Buffs(tag)) do
        if e.byMe then into[e.name] = e.ending end
    end
end

-- Which rows are up now: row key -> true. Also adds rows for a worn set's own effect on the boss.
function S.Up(sk, now, target)
    local seen = {}
    Mine("player", seen)
    if target then Mine(target, seen) end
    for name in pairs(seen) do
        if sk.setNames[zo_strformat("<<1>>", name)] and not sk.byKey[name] then
            NewRow(sk, name, name, "set", 0, nil)
        end
    end
    local up = {}
    for _, row in ipairs(sk.rows) do
        if row.untilMs > now or (row.kind ~= "synergy" and seen[row.name]) then up[row.key] = true end
    end
    return up, seen
end

-- /fheal skills: what the addon read from your bars and gear.
function HT.PrintSkills()
    local sk = S.Scan()
    HT.Msg(GetString(SI_FURYSHEALERTOOLSET_SKILLS_READ))
    for _, row in ipairs(sk.rows) do
        local limit = sk.limits[row.name]
        HT.Msg(string.format("%s: %s (%s s)%s", row.kind, row.name, tostring(zo_round(row.dur / 100) / 10),
            limit and string.format(" [%s/%s]", limit.dur, limit.cd) or ""))
    end
    HT.Msg(sk.hasCleanse and GetString(SI_FURYSHEALERTOOLSET_SKILLS_CLEANSE_YES) or GetString(SI_FURYSHEALERTOOLSET_SKILLS_CLEANSE_NO))
end
