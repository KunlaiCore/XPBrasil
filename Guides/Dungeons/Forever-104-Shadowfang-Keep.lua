-- WoW Forever, missões de masmorras da Horda.
local _, XP = ...
if UnitFactionGroup and UnitFactionGroup("player") ~= "Horde" then return end
local point = XP.ForeverHordeRoute.Point
XP.AddGuides({
  file = "Forever-104-Shadowfang-Keep",
  {
    name = "104. Shadowfang Keep",
    minLevel = 22,
    maxLevel = 30,
    group = "OpenXP Dungeon Quests (Horde)",
    subgroup = "OpenXP 15-30",
    only = "Horde",
    faction = "Horde",
    pickerTab = "Dungeon Quests",
    tags = { "forever" },
    steps = {
      { -- etapa de origem 1232
        along = true,
        ["until"] = 6,
        { "text", text = "|cOXP_WARN_You will now be directed to pick up all available quests for Shadowfang Keep|r" },
        { "routemarker" },
      },
      { -- etapa de origem 1235
        completewith = "next",
        { "maparrival", name = "Undercity", text = "Travel to |cFFfa9602Undercity|r" },
      },
      { -- etapa de origem 1238
        point("goto", 1458, 0, 357.62, 1529.15, {  }),
        { "text", text = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Bel'dugur|r" },
        { "accept", quest = 1013 },
        { "target", name = "Keeper Bel'dugur" },
      },
      { -- etapa de origem 1243
        along = true,
        ["until"] = 6,
        { "areaarrival", area = 228, flags = 0, text = "Travel to |cFFfa9602The Sepulcher|r in Silverpine Forest" },
      },
      { -- etapa de origem 1246
        point("goto", 1421, 0, 1625.94, 522.87, {  }),
        { "text", text = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Hadrec|r" },
        { "accept", quest = 1098 },
        { "target", name = "High Executor Hadrec" },
      },
      { -- etapa de origem 1251
        point("goto", 1421, 0, 1592.76, 551.99, {  }),
        { "text", text = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Dalar|r" },
        { "accept", quest = 1014 },
        { "target", name = "Dalar Dawnweaver" },
      },
      { -- etapa de origem 1258
        point("goto", 1421, 0, 1565.46, -233.41, {  }),
        { "areaarrival", area = 209, flags = 2, text = "Enter the SFK Instance portal. Zone in" },
      },
      { -- etapa de origem 1262
        when = { { "onquest", quests = { 1098 } } },
        { "text", text = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Vincent|r" },
        { "turnin", quest = 1098 },
        { "target", name = "Deathstalker Vincent" },
      },
      { -- etapa de origem 1267
        when = { { "onquest", quests = { 1013 } } },
        { "text", text = "Loot the |cOXP_PICK_Book of Ur|r from the bookshelf in |cOXP_ENEMY_Fenrus the Devourer's|r room" },
        { "complete", quest = 1013, obj = 1 },
      },
      { -- etapa de origem 1271
        when = { { "onquest", quests = { 1014 } } },
        { "text", text = "Kill |cOXP_ENEMY_Archmage Arugal|r. Loot him for his |cOXP_LOOT_Head|r" },
        { "complete", quest = 1014, obj = 1 },
        { "mob", name = "Archmage Arugal" },
      },
      { -- etapa de origem 1277
        along = true,
        ["until"] = 12,
        { "areaarrival", area = 228, flags = 0, text = "Travel to |cFFfa9602The Sepulcher|r in Silverpine Forest" },
      },
      { -- etapa de origem 1286
        when = { { "route_questcomplete", quest = 1014 } },
        point("goto", 1421, 0, 1592.76, 551.99, {  }),
        { "text", text = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Dalar|r" },
        { "turnin", quest = 1014 },
        { "target", name = "Dalar Dawnweaver" },
      },
      { -- etapa de origem 1293
        completewith = "next",
        { "maparrival", name = "Undercity", text = "Travel to |cFFfa9602Undercity|r" },
      },
      { -- etapa de origem 1296
        when = { { "route_questcomplete", quest = 1013 } },
        point("goto", 1458, 0, 357.62, 1529.15, {  }),
        { "text", text = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Bel'dugur|r" },
        { "turnin", quest = 1013 },
        { "target", name = "Keeper Bel'dugur" },
      },
      { -- etapa de origem 1302
        { "text", text = "|cOXP_WARN_This is the end of the Shadowfang Keep guide. Please pick another guide to continue|r" },
        { "manual", text = "Continue when ready." },
      },
    },
  },
})
