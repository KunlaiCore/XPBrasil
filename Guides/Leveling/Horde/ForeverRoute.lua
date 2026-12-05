-- Helpers for the author's Forever route.
local _, XP = ...
local Goals, World = XP.Goals, XP.World
local Route = {}
XP.ForeverHordeRoute = Route

local function result(ok)
    return ok and "done" or "todo"
end

local function knowsSpell(spell)
    return (IsSpellKnown and (IsSpellKnown(spell) or IsSpellKnown(spell, true)))
        or (IsPlayerSpell and IsPlayerSpell(spell))
end

local function inArea(area, insideInstance)
    if insideInstance and (not IsInInstance or not IsInInstance()) then return false end
    local name = C_Map and C_Map.GetAreaInfo and C_Map.GetAreaInfo(area)
    return name and World.InZone(name)
end

local function inMap(name)
    local wanted = XP.Places.MapID(name)
    local here = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
    return wanted ~= nil and here == wanted
end

function Route.Point(kind, map, instance, wx, wy, fields)
    local x, y = XP.Places.ToZone(wx, wy, map, true)
    local goal = fields or {}
    goal[1], goal.zone = kind, map
    goal.x, goal.y = x, y
    if x then
        goal._spot = { map = map, x = x, y = y, wx = wx, wy = wy, instance = instance, goal = goal }
    else
        -- Some clients have no UI map for a particular world position.
        -- Keep the instruction and let the player advance it manually if needed.
        goal[1], goal.zone = kind == "reach" and "manual" or "text", nil
        goal.text = goal.text or "Continue when you reach the waypoint."
    end
    return goal
end

Goals.Define("manual", {
    fields = { "text" },
    state = function() return "todo" end,
})

Goals.Define("maparrival", {
    fields = { "name", "text" },
    state = function(goal) return result(inMap(goal.name)) end,
})

Goals.Define("areaarrival", {
    fields = { "area", "text" },
    state = function(goal, marks)
        local flags = goal.flags or 0
        local here = not not inArea(goal.area, goal.insideInstance or flags >= 2)
        if here ~= (flags % 2 == 1) then marks[goal] = true end
        return result(marks[goal])
    end,
})

Goals.Define("learnspell", {
    fields = { "spell", "text" },
    state = function(goal) return result((not not knowsSpell(goal.spell)) ~= (goal.neg == true)) end,
})

Goals.Define("itemremoved", {
    fields = { "item", "text" },
    state = function(goal) return result(World.ItemCount(goal.item) == 0) end,
})

Goals.Define("itemequipped", {
    fields = { "item", "slot", "text" },
    state = function(goal)
        return result(GetInventoryItemID and GetInventoryItemID("player", goal.slot) == goal.item)
    end,
})

local conditions = Goals.CONDITIONS

conditions.forever_area = function(c)
    return inArea(c.area, c.insideInstance)
end

conditions.forever_map = function(c)
    return inMap(c.name)
end

conditions.forever_bind = function(c)
    local name = C_Map and C_Map.GetAreaInfo and C_Map.GetAreaInfo(c.area)
    return name and World.IsHearthAt(name)
end

conditions.forever_spell = function(c)
    return knowsSpell(c.spell)
end

conditions.forever_itemstat = function(c)
    local link = GetInventoryItemLink and GetInventoryItemLink("player", c.slot)
    if not link then return true end
    if c.stat == "QUALITY" then
        local getInfo = C_Item and C_Item.GetItemInfo or GetItemInfo
        local quality = getInfo and select(3, getInfo(link))
        return quality ~= nil and quality < c.n
    end
    local getStats = C_Item and C_Item.GetItemStats or GetItemStats
    local stats = getStats and getStats(link)
    return stats ~= nil and (stats[c.stat] or 0) < c.n
end


conditions.forever_softcore = function()
    return C_GameRules and C_GameRules.IsHardcoreActive and C_GameRules.IsHardcoreActive() == false
end


-- Shared rules used by the initial chapters.
local Quests = XP.Quests

function Route.Flight(id, name, fields)
    local node = XP.flightData.nodes[id]
    fields[1], fields.name = "fly", name
    fields.wx, fields.wy, fields.inst = node.wx, node.wy, node.inst
    return fields
end

local function comparison(actual, op, expected)
    if op == "<" then return actual < expected end
    if op == "<=" then return actual <= expected end
    if op == ">" then return actual > expected end
    if op == "=" then return actual == expected end
    return actual >= expected
end

local function xpReached(g)
    local level = XP.Player.level or 1
    local xp = g.xp or 0
    if xp == 0 then return level >= g.level end
    local atLevel = xp < 0 and g.level - 1 or g.level
    if level ~= atLevel then return level > atLevel end
    local current = UnitXP and UnitXP("player") or 0
    local maximum = UnitXPMax and UnitXPMax("player") or 0
    if xp < 0 then return maximum > 0 and current >= maximum + xp end
    if xp < 1 then return maximum > 0 and current >= maximum * xp end
    return current >= xp
end

local skills = {
    leatherworking = { 165, "Leatherworking" },
    blacksmithing = { 164, "Blacksmithing" }, cooking = { 185, "Cooking" },
    enchanting = { 333, "Enchanting" }, firstaid = { 129, "First Aid" },
    herbalism = { 182, "Herbalism" }, mining = { 186, "Mining" },
    skinning = { 393, "Skinning" }, engineering = { 202, "Engineering" },
    lockpicking = { 633, "Lockpicking" }, alchemy = { 171, "Alchemy" },
}

local function skillLevel(key)
    local skill = skills[key]
    if not skill then return 0 end
    if C_TradeSkillUI and C_TradeSkillUI.GetProfessionInfoBySkillLineID then
        local info = C_TradeSkillUI.GetProfessionInfoBySkillLineID(skill[1])
        local level = info and (info.skillLevel or info.skillRank)
        if level then return level end
    end
    if not (GetNumSkillLines and GetSkillLineInfo) then return 0 end
    local name = XP.Locale and XP.Locale.Name(skill[2]) or skill[2]
    for i = 1, GetNumSkillLines() do
        local line, header, _, rank = GetSkillLineInfo(i)
        if not header and (line == name or line == skill[2]) then return rank or 0 end
    end
    return 0
end

local function currentAura(spell, duration)
    local bySpell = AuraUtil and AuraUtil.FindAuraBySpellID
    if bySpell then
        for _, filter in ipairs({ "HARMFUL", "HELPFUL" }) do
            local name, _, _, _, _, expires = bySpell(spell, "player", filter)
            if name and (not duration or expires == 0 or (expires or 0) >= GetTime() + duration) then return true end
        end
    end
    return false
end

local function remainingCooldown(kind, id)
    local get = kind == "item" and ((C_Item and C_Item.GetItemCooldown) or GetItemCooldown)
        or (kind == "spell" and ((C_Spell and C_Spell.GetSpellCooldown) or GetSpellCooldown))
    if not get then return 0 end
    local start, duration = get(id)
    if type(start) == "table" then start, duration = start.startTime, start.duration end
    return math.max(0, (start or 0) + (duration or 0) - (GetTime and GetTime() or 0))
end

Goals.Define("route_cooldown_goal", {
    fields = { "kind", "id", "n", "op", "text" },
    state = function(goal)
        return result(comparison(remainingCooldown(goal.kind, goal.id), goal.op, goal.n))
    end,
})

Goals.Define("routexp", {
    fields = { "level", "text" },
    state = function(g) return result(xpReached(g)) end,
})
local function reputationReached(requirement)
    local standing
    if C_Reputation and C_Reputation.GetFactionDataByID then
        local faction = C_Reputation.GetFactionDataByID(requirement.factionID)
        standing = faction and faction.reaction
    end
    if not standing and GetFactionInfoByID then
        local _, _, legacyStanding = GetFactionInfoByID(requirement.factionID)
        standing = legacyStanding
    end
    return standing ~= nil and standing >= requirement.standing
end

Goals.Define("routerep", {
    fields = { "factionID", "standing", "text" },
    state = function(goal) return result(reputationReached(goal)) end,
})

conditions.route_reputation = reputationReached

conditions.route_group = function()
    return IsInGroup and IsInGroup() or false
end
conditions.route_any_available = function(condition)
    for _, quest in ipairs(condition.quests) do
        if conditions.available({ quest = quest }) then return true end
    end
    return false
end
Goals.Define("routeskill", {
    fields = { "skill", "n", "text" },
    state = function(g) return result(skillLevel(g.skill) >= g.n) end,
})
Goals.Define("routeaura", {
    fields = { "spell", "text" },
    state = function(g) return result(currentAura(g.spell, g.duration) ~= (g.neg == true)) end,
})
Goals.Define("dropquest", {
    fields = { "quest", "text" },
    state = function(g) return result(not Quests.IsOnQuest(g.quest)) end,
})
Goals.Define("routemarker", { state = function() return "done" end })

function Route.SpellHint(spell, only)
    return { "text", only = only, text = ("Use {spell:%d|spell %d}."):format(spell, spell) }
end

conditions.route_xp = xpReached
conditions.route_skill = function(c) return skillLevel(c.skill) >= c.n end
conditions.route_cooldown = function(c) return remainingCooldown(c.kind, c.id) >= c.n end
conditions.route_dead = function() return UnitIsDeadOrGhost and UnitIsDeadOrGhost("player") end
conditions.route_selffound = function()
    if C_GameRules and C_GameRules.IsSelfFoundActive then return C_GameRules.IsSelfFoundActive() end
    if C_PlayerInfo and C_PlayerInfo.IsSelfFound then return C_PlayerInfo.IsSelfFound("player") end
    return false
end
conditions.route_era = function() return false end

-- The initial Alliance routes offer Wailing Caverns as a group detour.
local wailingCavernsQuests = { 959, 1486, 1487, 6981 }
conditions.forever_wc_route = function()
    if XP.settings and XP.settings.groupQuests == false then return false end
    for _, quest in ipairs(wailingCavernsQuests) do
        if Quests.IsOnQuest(quest) or Quests.IsTurnedIn(quest) then return true end
    end
    return IsInGroup and IsInGroup() or false
end

Goals.Define("forever_wc_arrival", {
    fields = { "text" },
    state = function()
        local instance = GetInstanceInfo and select(8, GetInstanceInfo())
        return result(instance == 43)
    end,
})

conditions.route_questcomplete = function(c) return Quests.IsOnQuest(c.quest) and Quests.IsComplete(c.quest) end
conditions.route_any_complete = function(condition)
    for _, quest in ipairs(condition.quests) do
        if conditions.route_questcomplete({ quest = quest }) then return true end
    end
    return false
end
conditions.route_itemcount = function(c)
    local getCount = C_Item and C_Item.GetItemCount or GetItemCount
    local count = 0
    for _, item in ipairs(c.items) do
        count = count + (c.bank and getCount and getCount(item, true) or World.ItemCount(item))
    end
    return comparison(count, c.op, c.n)
end

conditions.forever_aura = function(c)
    return currentAura(c.spell, c.duration)
end



