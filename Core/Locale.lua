-- Brazilian Portuguese is bundled with XPBrasil.
--
--   ui[english]    menus, settings and messages (OXP.L)
--   texts[english] guide texts, with the game's names already in them
--   names.npc[english name]  the game's name, for target buttons, macros and tooltips
--   names.quest[id]          the game's quest title
-- Guide texts can also hold {area:id|English}, {zone:id|English} and
-- {spell:id|English}: the game fills those in (Locale.Resolve).
local _, OXP = ...

local Locale = {}
OXP.Locale = Locale

local pack = OXP.Translation
OXP.locale = pack.ui

function Locale.MatchesClient()
    return GetLocale and GetLocale() == "ptBR"
end

------------------------------------------------------------------------
-- Names
------------------------------------------------------------------------

--- An NPC's name as the game shows it in this language (English in, English
--- out when there's no translation).
function Locale.Name(english)
    if not english then return nil end
    local n = pack.names and pack.names.npc and pack.names.npc[english]
    return n or english
end

--- A quest's title in this language, or nil.
function Locale.Quest(id)
    if not id then return nil end
    local q = pack.names and pack.names.quest
    return q and q[id]
end

local function areaName(id)
    if C_Map and C_Map.GetAreaInfo then
        local ok, n = pcall(C_Map.GetAreaInfo, id)
        if ok and type(n) == "string" and n ~= "" then return n end
    end
end

local function zoneName(id)
    if C_Map and C_Map.GetMapInfo then
        local ok, info = pcall(C_Map.GetMapInfo, id)
        if ok and type(info) == "table" and info.name and info.name ~= "" then return info.name end
    end
end

local gameNames = {}

--- Every name the game may show for a place a guide names in English (the
--- English, and on a non-English client its own: the flight master's,
--- the zone's and the area's). For comparing with GetZoneText,
--- GetBindLocation, TaxiNodeName and the like.
function Locale.GameNames(english)
    if not english then return {} end
    local c = gameNames[english]
    if c then return c end
    local list, seen = {}, {}
    local function add(n)
        if type(n) == "string" and n ~= "" and not seen[n] then seen[n] = true list[#list + 1] = n end
    end
    add(english)
    local names = Locale.MatchesClient() and pack.names
    if names then
        add(names.place and names.place[english])
        local flights = OXP.flightData and OXP.flightData.nodes
        if flights and names.taxi then
            for id, node in pairs(flights) do
                if node.name == english or (node.name and node.name:match("^([^,]+),") == english) then
                    add(names.taxi[id])
                end
            end
        end
    end
    local complete = true
    local map = OXP.Places and OXP.Places.MAP_IDS and OXP.Places.MAP_IDS[english]
    if map then
        local n = zoneName(map)
        if n then add(n) else complete = false end
    end
    local area = OXP.placeAreas and OXP.placeAreas[english]
    if area then
        local n = areaName(area)
        if n then add(n) else complete = false end
    end
    if complete then gameNames[english] = list end
    return list
end

------------------------------------------------------------------------
-- Guide text
------------------------------------------------------------------------

local function spellName(id)
    if C_Spell and C_Spell.GetSpellName then
        local ok, n = pcall(C_Spell.GetSpellName, id)
        if ok and n then return n end
    end
    if GetSpellInfo then
        local ok, n = pcall(GetSpellInfo, id)
        if ok and n then return n end
    end
end

local function localizedName(kind, id)
    local names = pack.names[kind]
    return names and names[id]
end

function Locale.Place(english)
    return localizedName("guidePlace", english) or english
end

function Locale.Item(id)
    local name = localizedName("item", id)
    if name then return name end
    local get = (C_Item and C_Item.GetItemInfo) or GetItemInfo
    if get then
        local ok, n = pcall(get, id)
        if ok and n then return n end
    end
end

-- the game knows these in every language: use its name, so it matches what
-- you see (an English client gets the English name back)
local RESOLVERS = {
    area = function(id) return localizedName("area", id) or areaName(id) end,
    zone = function(id) return localizedName("map", id) or zoneName(id) end,
    map = function(id) return localizedName("map", id) or zoneName(id) end,
    spell = function(id) return localizedName("spell", id) or spellName(id) end,
    quest = function(id) return Locale.Quest(id) or (OXP.QuestDB and OXP.QuestDB.QuestName and OXP.QuestDB.QuestName(id)) end,
    item = Locale.Item,
}

--- Fill in the {kind:id|English} (and bare {kind:id}) names in a text.
function Locale.Resolve(s)
    if type(s) ~= "string" or not s:find("{", 1, true) then return s end
    return (s:gsub("{(%a+):(%d+)|?([^}]*)}", function(kind, id, english)
        local f = RESOLVERS[kind]
        if english ~= "" and (kind == "area" or kind == "zone" or kind == "map") then
            local translated = Locale.Place(english)
            if translated ~= english then return translated end
        end
        local n = f and f(tonumber(id))
        if n and n:sub(1, 1) ~= "#" then return n end
        if english ~= "" then
            if kind == "area" or kind == "zone" or kind == "map" then return Locale.Place(english) end
            return english
        end
    end))
end

--- A guide text in the language in use (the {kind:id} names are filled in
--- when it is shown: Locale.Show).
function Locale.Text(s)
    if type(s) ~= "string" or s == "" then return s end
    return pack.texts[s] or s
end

local shown = {}

--- A text ready to show: in the language in use, names filled in. Kept once
--- every name is in (the game can know an item's name only a moment later).
function Locale.Show(s)
    if type(s) ~= "string" or s == "" then return s end
    local c = shown[s]
    if c then return c end
    local out = Locale.Resolve(Locale.Text(s))
    if not out:find("{%a+:%d+") then shown[s] = out end
    return out
end

--- Put the language into every loaded guide: texts, and the names the target
--- buttons, macros and tooltips look for. The English stays in textEn / nameEn.
function Locale.ApplyToGuides()
    if not (OXP.Registry and OXP.Registry.All) then return end
    for _, g in ipairs(OXP.Registry.All()) do
        for _, step in ipairs(g.steps or {}) do
            for _, goal in ipairs(step.goals or step) do -- guide data: a step is its list of goals
                if goal.text then
                    local t = Locale.Text(goal.text)
                    if t ~= goal.text then goal.textEn, goal.text = goal.text, t end
                end
                if goal.name and (goal[1] == "target" or goal[1] == "mob") then
                    local n = Locale.Name(goal.name)
                    if n ~= goal.name then goal.nameEn, goal.name = goal.name, n end
                end
            end
        end
    end
end

OXP.OnLoaded(Locale.ApplyToGuides)
