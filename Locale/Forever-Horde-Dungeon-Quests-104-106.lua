-- Rota autoral da Horda, missões de masmorras 104 a 106 (WoW Forever).
-- Nomes de missões e itens conferidos no catálogo Forever do Wowhead.
local _, XP = ...
local L = XP.Translation

L.names.quest = L.names.quest or {}
do
  local entries = {
    [1013] = "O Livro de Ur",
    [1014] = "Arugal tem que morrer",
    [1098] = "Sicários na Presa Negra",
    [1102] = "Um destino vingativo",
    [1109] = "Matéria orguânica",
    [1144] = "Importador Willix",
    [1221] = "Tubérculos Folhazul",
    [6522] = "Uma aliança profana",
    [6561] = "Vilania das Profundezas",
    [6562] = "Problemas nas Profundezas",
    [6563] = "A essência de Aku'mai",
    [6564] = "Lealdade aos Deuses Antigos",
    [6565] = "Lealdade aos Deuses Antigos",
    [6921] = "Nas ruínas",
    [6922] = "O Barão Aquanis",
  }
  for key, value in pairs(entries) do L.names.quest[key] = value end
end

L.names.item = L.names.item or {}
do
  local entries = {
    [5442] = "Cabeça de Arugal",
    [5793] = "Coração da Talhaflanco",
    [5801] = "Guano de Morcego",
    [5876] = "Tubérculo Folhazul",
    [5880] = "Caixote com Furos",
    [5881] = "Cabeça de Kelris",
    [5897] = "Manual de Proprietário do Fungafuça",
    [6283] = "O Livro de Ur",
    [6684] = "Bastão de Adestramento do Fungafuça",
    [6948] = "Pedra de Regresso",
    [16762] = "Núcleo das Profundezas",
    [16782] = "Globo d'Água Estranho",
    [16784] = "Safira de Aku'Mai",
    [16790] = "Bilhete Úmido",
    [17008] = "Pergaminho Pequeno",
  }
  for key, value in pairs(entries) do L.names.item[key] = value end
end

L.names.spell = L.names.spell or {}
do
  local entries = {
  }
  for key, value in pairs(entries) do L.names.spell[key] = value end
end

L.names.map = L.names.map or {}
do
  local entries = {
    [1413] = "Sertões",
    [1414] = "Kalimdor",
    [1421] = "Floresta de Pinhaprata",
    [1440] = "Vale Gris",
    [1442] = "Cordilheira das Torres de Pedra",
    [1456] = "Penhasco do Trovão",
    [1458] = "Cidade Baixa",
  }
  for key, value in pairs(entries) do L.names.map[key] = value end
end

L.names.area = L.names.area or {}
do
  local entries = {
    [209] = "Bastilha da Presa Negra",
    [228] = "O Sepulcro",
    [392] = "Vila Catraca",
    [460] = "Retiro Rocha do Sol",
    [491] = "Urzal dos Tuscos",
    [1638] = "Penhasco do Trovão",
    [2797] = "Profundezas Negras",
    [2897] = "Assentamento Zoram'gar",
  }
  for key, value in pairs(entries) do L.names.area[key] = value end
end

L.names.npc = L.names.npc or {}
do
  local entries = {
    ["Agam'ars"] = "Agam'ar",
    ["Archmage Arugal"] = "Arquimago Arugal",
    ["Argent Guard Thaelrid"] = "Guarda Argênteo Thaelrid",
    ["Auld Stonespire"] = "Auld Agulha de Pedra",
    ["Baron Aquanis"] = "Barão Aquanis",
    ["Bashana Runetotem"] = "Bashana Runa Totem",
    ["Blackfathom Tide Priestess"] = "Sacerdotisa da Maré das Profundezas Negras",
    ["Charlga Razorflank"] = "Charlga Talhaflanco",
    ["Dalar Dawnweaver"] = "Dalar Tessalba",
    ["Deathstalker Vincent"] = "Sicário Vicente",
    ["Greater Kraul Bat"] = "Grande Morcego do Urzal",
    ["High Executor Hadrec"] = "Alto-executor Hadrec",
    ["Innkeeper Pala"] = "Estalajadeira Pala",
    ["Je'neu Sancrea"] = "Je'neu Sancrea",
    ["Keeper Bel'dugur"] = "Guardião Bel'dugur",
    ["Kraul Bat"] = "Morcego do Urzal",
    ["Kraul Bats"] = "Morcego do Urzal",
    ["Lorgus Jett"] = "Lorgus Jett",
    ["Master Apothecary Faranell"] = "Mestre-boticário Faranello",
    ["Mebok Mizzyrix"] = "Cáliper Porcatraca",
    ["Tsunaman"] = "Tsunomem",
    ["Twilight Lord Kelris"] = "Senhor do Crepúsculo Kelris",
    ["Varimathras"] = "Varimatras",
    ["Willix the Importer"] = "Importador Willix",
  }
  for key, value in pairs(entries) do L.names.npc[key] = value end
end

do
  local entries = {
    ["104. Shadowfang Keep"] = "Bastilha da Presa Negra",
    ["105 Blackfathom Deeps"] = "Profundezas Negras",
    ["106 Razorfen Kraul"] = "Urzal dos Tuscos",
    ["Continue when ready."] = "Avance quando estiver pronto.",
    ["Continue when you reach the waypoint."] = "Avance quando chegar ao ponto indicado.",
    ["Enter Razorfen Kraul"] = "Entre no Urzal dos Tuscos.",
    ["Enter the BFD Instance portal. Zone in"] = "Atravesse o portal para entrar na instância de Profundezas Negras.",
    ["Enter the SFK Instance portal. Zone in"] = "Atravesse o portal da Bastilha da Presa Negra.",
    ["Escort |cOXP_FRIENDLY_Willix the Importer|r through Razorfen Kraul"] = "Escolte o Importador Willix pelo Urzal dos Tuscos.",
    ["Hearth to Thunder Bluff"] = "Use a Pedra de Regresso para voltar ao Penhasco do Trovão.",
    ["Kill |cOXP_ENEMY_Archmage Arugal|r. Loot him for his |cOXP_LOOT_Head|r"] = "Derrote o Arquimago Arugal e recolha {item:5442}.",
    ["Kill |cOXP_ENEMY_Baron Aquanis|r. Loot him for a |T136222:0|t[|cOXP_LOOT_Strange Water Globe|r]. Use it to accept the quest"] = "Derrote o Barão Aquanis. Recolha e use {item:16782} para iniciar a missão.",
    ["Kill |cOXP_ENEMY_Blackfathom Tide Priestesses|r. Loot them for a |T134332:0|t[|cOXP_LOOT_Damp Note|r] and use it to start the quest"] = "Derrote as Sacerdotisas da Maré das Profundezas Negras. Recolha e use {item:16790} para iniciar a missão.",
    ["Kill |cOXP_ENEMY_Charlga Razorflank|r. Loot her for her |cOXP_LOOT_Heart|r and for the |T134939:0|t[|cOXP_LOOT_Small Scroll|r]. Use the scroll to start the quest"] = "Derrote Charlga Talhaflanco e recolha {item:5793} e {item:17008}. Use o pergaminho para iniciar a missão.",
    ["Kill |cOXP_ENEMY_Kraul Bats|r. Loot them for a |cOXP_LOOT_Kraul Guano|r"] = "Derrote os Morcegos do Urzal e os Grandes Morcegos do Urzal. Recolha {item:5801}.",
    ["Kill |cOXP_ENEMY_Lorgus Jett|r"] = "Derrote Lorgus Jett.",
    ["Kill |cOXP_ENEMY_Twilight Lord Kelris|r. Loot him for his |cOXP_LOOT_Head|r"] = "Derrote o Senhor do Crepúsculo Kelris e recolha {item:5881}.",
    ["Loot the |cOXP_LOOT_Snufflenose Command Stick|r, |cOXP_LOOT_Snufflenose Owner's Manual|r and |cOXP_LOOT_Crate With Holes|r next to |cOXP_FRIENDLY_Mebok|r"] = "Pegue {item:6684}, {item:5897} e {item:5880} ao lado de Cáliper Porcatraca. Leia o manual antes de entrar na masmorra.",
    ["Loot the |cOXP_PICK_Book of Ur|r from the bookshelf in |cOXP_ENEMY_Fenrus the Devourer's|r room"] = "Recolha {item:6283} na estante da sala de Fenrus, o Devorador.",
    ["Loot the |cOXP_PICK_Fathom Stone|r in the water on the ground for the |cOXP_LOOT_Fathom Core|r"] = "Interaja com a Pedra das Profundezas, no fundo da água, para recolher {item:16762}.",
    ["Loot |cOXP_LOOT_Sapphire of Aku'Mai|r from the wall"] = "Recolha {item:16784} nas paredes.",
    ["Return to Zoram'gar Outpost to turn in \"Allegiance to the Old Gods\" for a follow-up quest"] = "Volte ao Assentamento Zoram'gar para entregar {quest:6564} e aceitar a continuação.",
    ["Set your Hearthstone to Thunder Bluff"] = "Vincule a Pedra de Regresso no Penhasco do Trovão.",
    ["Travel to the entrance of |cFFfa9602Blackfathom Deeps|r"] = "Siga até a entrada de Profundezas Negras.",
    ["Travel to |cFFfa9602Ratchet|r"] = "Vá para Vila Catraca.",
    ["Travel to |cFFfa9602Sun Rock Retreat|r in Stonetalon Mountains"] = "Vá ao Retiro Rocha do Sol, na Cordilheira das Torres de Pedra.",
    ["Travel to |cFFfa9602The Sepulcher|r in Silverpine Forest"] = "Vá ao Sepulcro, na Floresta de Pinhaprata.",
    ["Travel to |cFFfa9602Thunder Bluff|r"] = "Vá para o Penhasco do Trovão.",
    ["Travel to |cFFfa9602Undercity|r"] = "Vá para a Cidade Baixa.",
    ["Travel to |cFFfa9602Zoram'gar Outpost|r in Ashenvale"] = "Vá ao Assentamento Zoram'gar, no Vale Gris.",
    ["Travel toward |cOXP_FRIENDLY_Varimathras|r"] = "Siga até Varimatras, na Cidade Baixa.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Argent Guard Thaelrid|r"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Guarda Argênteo Thaelrid|r.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Auld|r"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Auld Agulha de Pedra|r.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Bashana|r"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Bashana Runa Totem|r.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Bel'dugur|r"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Guardião Bel'dugur|r.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Dalar|r"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Dalar Tessalba|r.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Faranell|r"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Mestre-boticário Faranello|r.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Hadrec|r"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Alto-executor Hadrec|r.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Innkeeper Pala|r"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Estalajadeira Pala|r.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Je'neu Sancrea|r"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Je'neu Sancrea|r.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Mebok|r"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Cáliper Porcatraca|r.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Tsunaman|r"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Tsunomem|r.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Varimathras|r"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Varimatras|r.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Vincent|r"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Sicário Vicente|r.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Willix the Importer|r"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Importador Willix|r.",
    ["|cOXP_WARN_Continue to use the|r |T135474:0|t[Snufflenose Command Stick] |cOXP_WARN_on it again so it digs up another one. Repeat this process until you have 6|r |cOXP_LOOT_Blueleaf Tubers|r"] = "Use o bastão de novo após recolher cada tubérculo. Repita até juntar seis.",
    ["|cOXP_WARN_Ensure you stay close to |cOXP_FRIENDLY_Willix|r otherwise the quest may not complete!|r"] = "Fique perto de Willix durante a escolta para que a missão conte como concluída.",
    ["|cOXP_WARN_If your |cOXP_FRIENDLY_Gopher|r despawns, use the|r |T132765:0|t[Crate With Holes] |cOXP_WARN_to summon another. Note it only has 5 charges|r"] = "Se a marmota desaparecer, invoque outra com o caixote. Ele tem cinco cargas.",
    ["|cOXP_WARN_Kill the |cOXP_ENEMY_Agam'ars|r below with your party to create a clear space|r"] = "Derrote os Agam'ar com o grupo para liberar espaço.",
    ["|cOXP_WARN_Kill|r |cOXP_ENEMY_Aku'mai|r |cOXP_WARN_first if you wish. This is the last boss of the dungeon|r"] = "Se quiser concluir a masmorra antes de voltar, derrote Aku'mai, o último chefe.",
    ["|cOXP_WARN_Loot the |cOXP_LOOT_Blueleaf Tuber|r once it has dug it up|r"] = "Recolha {item:5876} quando a marmota terminar de cavar.",
    ["|cOXP_WARN_Looting this will spawn|r |cOXP_ENEMY_Baron Aquanis|r"] = "Ao recolher o núcleo, o Barão Aquanis aparece.",
    ["|cOXP_WARN_Skip this step if you do not want to return to Zoram'gar Outpost right now|r"] = "Pule esta etapa se preferir voltar ao Assentamento Zoram'gar depois.",
    ["|cOXP_WARN_Some quests have long travel time. Feel free to skip them|r"] = "Algumas missões exigem um desvio longo. Você pode pular essas etapas.",
    ["|cOXP_WARN_This is a prerequisite quest for Blackfathom Deeps|r"] = "Entregue esta missão para liberar {quest:6563}.",
    ["|cOXP_WARN_This is so you can Hearth after completing the dungeon|r"] = "Vincule a Pedra de Regresso aqui para poder voltar depois da masmorra.",
    ["|cOXP_WARN_This is the end of the Blackfathom Deeps guide. Please pick another guide to continue|r"] = "Você chegou ao fim do guia de Profundezas Negras. Escolha outro guia para continuar.",
    ["|cOXP_WARN_This is the end of the Razorfen Kraul guide. Please pick another guide to continue|r"] = "Você chegou ao fim do guia do Urzal dos Tuscos. Escolha outro guia para continuar.",
    ["|cOXP_WARN_This is the end of the Shadowfang Keep guide. Please pick another guide to continue|r"] = "Você chegou ao fim do guia da Bastilha da Presa Negra. Escolha outro guia para continuar.",
    ["|cOXP_WARN_This will start an escort|r"] = "Aceite a missão manualmente quando todos estiverem prontos. A escolta começa assim que alguém aceita.",
    ["|cOXP_WARN_Use the|r |T132765:0|t[Crate With Holes] |cOXP_WARN_to summon a |cOXP_FRIENDLY_Snufflenose Gopher|r at this location. Finding the correct spot to summon it can be finicky|r"] = "Use {item:5880} para invocar uma Marmota Fungafuça. Se ela não sair da caixa, tente um ponto próximo da trepadeira.",
    ["|cOXP_WARN_Use the|r |T135474:0|t[Snufflenose Command Stick] |cOXP_WARN_to action the |cOXP_FRIENDLY_Gopher|r to dig up|r |cOXP_LOOT_Blueleaf Tubers|r"] = "Use {item:6684} na marmota para ela procurar os tubérculos.",
    ["|cOXP_WARN_When at the start of the instance, take the first left. Once you reach the Vine at the end, drop down below to where you see |cOXP_ENEMY_Agam'ars|r below|r"] = "A partir da entrada da instância, pegue a primeira passagem à esquerda. Ao chegar à trepadeira no fim do caminho, desça até onde estão os Agam'ar.",
    ["|cOXP_WARN_You will now be directed to pick up all available quests for Blackfathom Deeps|r"] = "Pegue as missões de Profundezas Negras antes de entrar.",
    ["|cOXP_WARN_You will now be directed to pick up all available quests for Razorfen Kraul|r"] = "Pegue as missões do Urzal dos Tuscos antes de entrar.",
    ["|cOXP_WARN_You will now be directed to pick up all available quests for Shadowfang Keep|r"] = "Pegue as missões da Bastilha da Presa Negra antes de entrar.",
  }
  for key, value in pairs(entries) do L.texts[key] = value end
end
