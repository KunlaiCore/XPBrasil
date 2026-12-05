local _, XP = ...
local options = {}
XP.ForeverRouteOptions = options

local function rate()
    return XP.char and XP.char.foreverRouteXpRate or 1
end

function options.LowRate()
    return rate() < 1.99
end

function options.StandardDustwallow(player)
    return player.class ~= "WARLOCK" or not options.LowRate()
end

XP.Goals.CONDITIONS.route_standard_dustwallow = function()
    return options.StandardDustwallow(XP.Player)
end

XP.Goals.CONDITIONS.route_xprate = function(condition)
    if condition.op == "<" then return rate() < condition.n end
    if condition.op == ">" then return rate() > condition.n end
    return false
end

local dungeonNames = {
    SM = "Monastério Escarlate",
    RFD = "Urzal dos Mortos",
    ZF = "Zul'Farrak",
    ULDA = "Uldaman",
    ST = "Templo de Atal'Hakkar",
    MARA = "Maraudon",
    BRD = "Abismo Rocha Negra",
}

local function dungeonEnabled(key)
    local selected = XP.char and XP.char.foreverRouteDungeons
    return selected and selected[key] == true or false
end

XP.Goals.CONDITIONS.route_dungeon = function(condition)
    return dungeonEnabled(condition.dungeon)
end

XP.AddCommand("taxaxp", "configure a taxa de XP usada pelos guias do Forever", function(value)
    if value == "" then
        XP.Print("Taxa de XP usada pela rota: %gx.", rate())
        return
    end
    local parsed = tonumber((value:gsub(",", ".")))
    if not parsed or parsed <= 0 or parsed == math.huge then
        XP.Print("Informe uma taxa positiva. Exemplo: /xpbrasil taxaxp 2")
        return
    end
    if not XP.char then return end
    XP.char.foreverRouteXpRate = parsed
    XP.Send("SETTINGS_CHANGED")
    XP.Print("Taxa de XP usada pela rota: %gx.", parsed)
end)

XP.AddCommand("rotamasmorra", "ative ou desative o desvio de masmorra da rota (SM, RFD, ZF, ULDA, ST, MARA ou BRD)", function(value)
    local key = value:upper()
    local name = dungeonNames[key]
    if not name then
        XP.Print("Use /xpbrasil rotamasmorra seguido de SM, RFD, ZF, ULDA, ST, MARA ou BRD.")
        return
    end
    if not XP.char then return end
    local selected = XP.char.foreverRouteDungeons or {}
    XP.char.foreverRouteDungeons = selected
    selected[key] = not dungeonEnabled(key)
    XP.Send("SETTINGS_CHANGED")
    XP.Print("%s: desvio %s.", name, selected[key] and "ativado" or "desativado")
end)
