-- Rota autoral da Horda, missões de masmorras 107 a 109 (WoW Forever).
-- Nomes de missões e itens conferidos no catálogo Forever do Wowhead.
local _, XP = ...
local L = XP.Translation

L.names.quest = L.names.quest or {}
do
  local entries = {
    [544] = "Invasão da prisão",
    [545] = "Patrulhas de Dalaran",
    [556] = "Fichas de pedra",
    [557] = "Braçadeiras da vinculação",
    [2841] = "Guerra dos robôs",
    [2842] = "Engenheiro-chefe Scooty",
    [2843] = "E lá vamos nós!",
    [2904] = "Uma bela bagunça",
    [2945] = "Anel Encardido",
    [2949] = "Ficar ou não ficar... eis a questão!",
    [2950] = "Recauchutagem do anel do Nogg",
    [2951] = "A Brastematic 5200!",
    [92434] = "Sangue nas ruas",
    [93680] = "Chave da cidade",
    [95663] = "Boatos dos Presa do Dragão",
    [95664] = "Conhecimento ancestral",
    [95682] = "Presa fácil",
    [95697] = "Mudando o cardápio",
    [96984] = "No centro da instabilidade",
    [96986] = "O Cavaleiro da Sepultura",
    [96987] = "Pequenas bibliotecas, grandes negócios",
    [96988] = "Fonte de poder",
    [97287] = "Negociações arguciosas",
    [98823] = "Eco telúrico",
  }
  for key, value in pairs(entries) do L.names.quest[key] = value end
end

L.names.item = L.names.item or {}
do
  local entries = {
    [1206] = "Ágata Musgosa",
    [2842] = "Barra de Prata",
    [3688] = "Oval de Pedra-sangrenta",
    [3689] = "Bola de Gude de Pedra-sangrenta",
    [3690] = "Lasca de Pedra-sangrenta",
    [3691] = "Cunha de Pedra-sangrenta",
    [3711] = "Diário de Pesquisa de Belamore",
    [3714] = "Ficha de Pedra Gasta",
    [3715] = "Braçadeiras do Vínculo à Terra",
    [9153] = "Projeto de Mecatraje",
    [9173] = "Transponder Goblínico",
    [9299] = "Combinação do Cofre do Termaplugue",
    [9308] = "Objeto Encardido",
    [9326] = "Anel Encardido",
    [9362] = "Anel de Ouro Brilhante",
    [9588] = "Anel de Ouro do Nogg",
    [251961] = "Partícula Arcana",
    [270866] = "Relíquia Titânica",
    [271100] = "Carne de Raptor do Matagal",
    [275996] = "A Fundação de Dalaran",
    [275997] = "Núcleo de Sentinela Rachado",
    [277507] = "Chave do Esgoto de Dalaran",
    [279469] = "Chave Suja",
    [284844] = "Despacho dos Presa do Dragão",
    [287959] = "Relíquia Titânica",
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
    [1412] = "Mulgore",
    [1415] = "Reinos do Leste",
    [1416] = "Montanhas de Alterac",
    [1417] = "Planalto Arathi",
    [1424] = "Contraforte de Eira dos Montes",
    [1434] = "Selva do Espinhaço",
    [1437] = "Pantanal",
    [1454] = "Orgrimmar",
    [1456] = "Penhasco do Trovão",
    [1458] = "Cidade Baixa",
  }
  for key, value in pairs(entries) do L.names.map[key] = value end
end

L.names.area = L.names.area or {}
do
  local entries = {
    [35] = "Angra do Butim",
    [272] = "Serraria Tarren",
    [321] = "Ruína do Martelo",
    [721] = "Gnomeregan",
    [1637] = "Orgrimmar",
    [16560] = "Dalaran",
    [16732] = "Sítio de Escavação: Pantanal",
  }
  for key, value in pairs(entries) do L.names.area[key] = value end
end

L.names.npc = L.names.npc or {}
do
  local entries = {
    [" Dark Iron Agents"] = "Agente Ferro Negro",
    ["Alina"] = "Alina",
    ["Archmage Celindra"] = "Arquimaga Celindra",
    ["Atrexis the Grave Knight"] = "Atrexis, o Cavaleiro da Sepultura",
    ["Auctioneer Thathung"] = "Leiloeiro Bendotado",
    ["Bashana Runetotem"] = "Bashana Runa Totem",
    ["Borstan"] = "Borsgan",
    ["Dalaran Shield Guard"] = "Escudeiro de Dalaran",
    ["Dalaran Shield Guards'"] = "Escudeiro de Dalaran",
    ["Dalaran Summoner"] = "Evocador de Dalaran",
    ["Dalaran Summoners"] = "Evocador de Dalaran",
    ["Dalaran Theurgist"] = "Teurgo de Dalaran",
    ["Dalaran Worker"] = "Trabalhador de Dalaran",
    ["Dark Iron Agent"] = "Agente Ferro Negro",
    ["Deathstalker Agent"] = "Agente Sicária",
    ["Dermot"] = "Dermot",
    ["Doctor Martin Felben"] = "Doutor Martinho Nunes",
    ["Dragonmaw Saboteur"] = "Sabotador Presa do Dragão",
    ["Dragonmaw Saboteurs"] = "Sabotador Presa do Dragão",
    ["Dragonmaw Thaumaturgist"] = "Taumaturgo Presa do Dragão",
    ["Dragonmaw Thaumaturgists"] = "Taumaturgo Presa do Dragão",
    ["Dragonmaw Warder"] = "Guardião Presa do Dragão",
    ["Dragonmaw Warders"] = "Guardião Presa do Dragão",
    ["Elemental Slave"] = "Escravo Elemental",
    ["Elemental Slaves"] = "Escravo Elemental",
    ["Fragmented Sentries"] = "Sentinela Fragmentada",
    ["Fragmented Sentry"] = "Sentinela Fragmentada",
    ["Image of Archmage Modera"] = "Imagem da Arquimaga Modera",
    ["Innkeeper Gryshka"] = "Estalajadeira Gryshka",
    ["Keeper Bel'varil"] = "Guardião Bel'varão",
    ["Kegan Darkmar"] = "Kegan Trevaneiro",
    ["Kernobee"] = "Kernobill",
    ["Magus Wordeen Voidglare"] = "Magus Ordínio Olharvazio",
    ["Mekgineer Thermaplugg"] = "Mecangenheiro Termaplugue",
    ["Melisara"] = "Melissara",
    ["Muln Earthfury"] = "Muln Terrafúria",
    ["Nogg"] = "Nogg",
    ["Relic Guardian"] = "Guardião da Relíquia",
    ["Rexxie Copperclutch"] = "Rexxie Caçacobre",
    ["Ricter"] = "Ricter",
    ["Scooty"] = "Scooty",
    ["Shade of the Archmage"] = "Vulto do Arquimago",
    ["Sovik"] = "Sovik",
    ["Thicket Hunter"] = "Caçador da Mata",
    ["Thicket Hunters"] = "Caçador da Mata",
    ["Thicket Lurker"] = "Tocaieiro do Matagal",
    ["Thicket Lurkers"] = "Tocaieiro do Matagal",
    ["Thicket Matriarch"] = "Matriarca do Matagal",
    ["Thicket Matriarchs"] = "Matriarca do Matagal",
    ["Warden Belamoore"] = "Vigia Belamore",
    ["Zarise"] = "Clarissa",
    ["Zaruk"] = "Zaruk",
  }
  for key, value in pairs(entries) do L.names.npc[key] = value end
end

L.names.guidePlace = L.names.guidePlace or {}
do
  local entries = {
    ["Valley of Strength"] = "Vale da Força",
  }
  for key, value in pairs(entries) do L.names.guidePlace[key] = value end
end

do
  local entries = {
    ["107 Gnomeregan"] = "Gnomeregan",
    ["108 Excavation Site: Wetlands"] = "Sítio de Escavação: Pantanal",
    ["109 City of Dalaran"] = "Dalaran",
    ["Allow about 9 seconds for the event."] = "Aguarde cerca de 9 segundos pelo fim do evento.",
    ["Continue when ready."] = "Avance quando estiver pronto.",
    ["Continue when you reach the waypoint."] = "Avance quando chegar ao ponto indicado.",
    ["Enter City of Dalaran through the sewers"] = "Atravesse o portal de Dalaran pelos esgotos.",
    ["Enter Excavation Site: Wetlands"] = "Entre na instância Sítio de Escavação: Pantanal.",
    ["Enter Gnomeregan"] = "Atravesse o portal da instância de Gnomeregan.",
    ["Enter the western building"] = "Entre no prédio a oeste.",
    ["Escort |cOXP_FRIENDLY_Kernobee|r to safety"] = "Escolte Kernobill até um local seguro.",
    ["Exit City of Dalaran through the sewers and travel back to Tarren Mill"] = "Saia de Dalaran pelos esgotos e volte à Serraria Tarren.",
    ["Exit Excavation Site: Wetlands"] = "Saia da instância e volte ao Pantanal.",
    ["Exit Thunder Bluff"] = "Saia do Penhasco do Trovão em direção a Mulgore.",
    ["Finish killing the |cOXP_ENEMY_Dalaran Humanoids|r. Loot them for their |cOXP_LOOT_Worn Stone Tokens|r"] = "Continue derrotando os humanoides de Dalaran até reunir as fichas da missão.",
    ["Fly to Undercity"] = "Voe para a Cidade Baixa.",
    ["Follow the east pipe and climb the ladder into the city"] = "Siga pelo túnel a leste e suba a escada para chegar à cidade.",
    ["Follow the path up to Skywatcher Plateau"] = "Suba pela trilha até o Platô do Vigia dos Céus.",
    ["Follow the shore to the Dalaran sewer entrance"] = "Siga pela margem até a entrada do esgoto de Dalaran.",
    ["Head back towards |cOXP_PICK_The Sparklematic 5200|r located inside The Clean zone"] = "Volte à sala da Brastematic 5200.",
    ["Head east to find |cOXP_FRIENDLY_Kernobee|r inside The Dormitory (next to The Clean Zone)"] = "Siga para leste até encontrar Kernobill nos dormitórios, ao lado da sala da Brastematic.",
    ["Head south-west of the circle area on map (don't jump down) where you will find |cOXP_PICK_The Sparklematic 5200|r inside The Clean Zone"] = "Contorne a área circular pelo sudoeste, sem pular para baixo, até a sala onde fica a Brastematic 5200.",
    ["Kill all |cOXP_ENEMY_Dalaran Humanoids|r. Loot them for their |cOXP_LOOT_Worn Stone Tokens|r"] = "Derrote os humanoides de Dalaran e recolha {item:3714}.",
    ["Kill |cOXP_ENEMY_ Dark Iron Agents|r. Loot them for a |T135230:0|t[|cOXP_LOOT_Grime-Encrusted Ring|r]. Use it to accept the quest"] = "Derrote os Agentes Ferro Negro e use {item:9326} quando conseguir o saque para iniciar a missão.",
    ["Kill |cOXP_ENEMY_Atrexis the Grave Knight::247126|r in the Circle of Wills in the Underbelly"] = "Derrote Atrexis, o Cavaleiro da Sepultura, na sala circular dos esgotos.",
    ["Kill |cOXP_ENEMY_Dalaran Summoners|r and |cOXP_ENEMY_Elemental Slaves|r. Loot them for their |cOXP_LOOT_Bracers|r"] = "Derrote os Evocadores de Dalaran e os Escravos Elementais. Recolha {item:3715}.",
    ["Kill |cOXP_ENEMY_Dragonmaw Saboteurs::275045|r and |cOXP_ENEMY_Dragonmaw Warders::275044|r"] = "Derrote os Sabotadores e Guardiões Presa do Dragão.",
    ["Kill |cOXP_ENEMY_Dragonmaw Thaumaturgists::275046|r. Loot them for the |T134332:0|t[|cOXP_LOOT_Dragonmaw Dispatch|r]"] = "Derrote os Taumaturgos Presa do Dragão e recolha {item:284844}.",
    ["Kill |cOXP_ENEMY_Fragmented Sentries::246664|r. Loot them for their |T134132:0|t[|cOXP_LOOT_Cracked Sentry Cores|r]"] = "Derrote as Sentinelas Fragmentadas e recolha {item:275997}.",
    ["Kill |cOXP_ENEMY_Gnomes|r and |cOXP_ENEMY_Troggs|r. Loot them for a |cOXP_LOOT_Grime-Encrusted Object|r"] = "Derrote gnomos e troggs até obter {item:9308}.",
    ["Kill |cOXP_ENEMY_Kegan Darkmar|r on the second floor of the building. Loot him for his |cOXP_LOOT_Bloodstone|r"] = "Derrote Kegan Trevaneiro no segundo andar e recolha {item:3688}.",
    ["Kill |cOXP_ENEMY_Mekgineer Thermaplugg|r. Loot him for his |cOXP_LOOT_Safe Combination|r"] = "Derrote o Mecangenheiro Termaplugue e recolha {item:9299}.",
    ["Kill |cOXP_ENEMY_Relic Guardian::260326|r. Loot and use the |T294481:0|t[|cOXP_LOOT_Titan Relic|r] to start the quest"] = "Derrote o Guardião da Relíquia. Recolha e use {item:270866} para iniciar a missão.",
    ["Kill |cOXP_ENEMY_Ricter|r, |cOXP_ENEMY_Alina|r and |cOXP_ENEMY_Dermot|r. Loot them for their |cOXP_LOOT_Bloodstones|r"] = "Derrote Ricter, Alina e Dermot. Recolha {item:3689}, {item:3690} e {item:3691}.",
    ["Kill |cOXP_ENEMY_Shade of the Archmage::246020|r. Loot him for the |T5931199:0|t[|cOXP_LOOT_Arcane Mote|r]"] = "Derrote o Vulto do Arquimago e recolha {item:251961}.",
    ["Kill |cOXP_ENEMY_Thicket Lurkers::260800|r, |cOXP_ENEMY_Thicket Hunters::260801|r and |cOXP_ENEMY_Thicket Matriarchs::260802|r in Stalker's Thicket. Loot them for their |T134006:0|t[|cOXP_LOOT_Thicket Raptor Meat|r]"] = "Derrote os Tocaieiros do Matagal, Caçadores da Mata e Matriarcas do Matagal. Recolha {item:271100}.",
    ["Loot the |cOXP_PICK_Chest|r on the ground"] = "Abra o baú no chão para pegar {item:279469}.",
    ["Loot |T133735:0|t[|cOXP_LOOT_The Founding of Dalaran|r] against the back wall of the Silver Enclave library, past the portal room"] = "Passe pela sala dos portais e recolha {item:275996} junto à parede do fundo da biblioteca.",
    ["Loot |cOXP_PICK_Thermaplugg's Safe|r in the northern side of the room for the |cOXP_LOOT_Rig Blueprints|r"] = "Abra o Cofre do Termaplugue no lado norte da sala e recolha {item:9153}.",
    ["Open the sewer gate with the |T134236:0|t[|cOXP_LOOT_Dalaran Sewer Key|r]. Follow the pipe to the dungeon entrance"] = "Abra o portão com {item:277507} ou peça a alguém do grupo que o abra. Siga pelo túnel até o portal da masmorra.",
    ["Paid object cleaning"] = "Se quiser fazer {quest:2951}, entregue {item:9308} e 3 moedas de prata. A Brastematic cobra pela limpeza e entrega uma caixa com o resultado.",
    ["Paid ring cleaning"] = "Pague 3 moedas de prata na Brastematic para limpar {item:9326}. A limpeza rende {item:9362} e libera a próxima missão da cadeia.",
    ["Paid ring upgrade"] = "Entregue o anel, a barra, a ágata e 30 moedas de prata para Nogg melhorar a peça e entregar {item:9588}. Pule se preferir ficar com o anel atual.",
    ["Repeat the dungeon if needed"] = "Se ainda faltarem núcleos, volte à masmorra para completar a coleta.",
    ["Return to Tarren Mill"] = "Volte à Serraria Tarren.",
    ["Set your Hearthstone to Valley of Strength"] = "Vincule a Pedra de Regresso no Vale da Força.",
    ["Step onto the Gnomeregan Transponder"] = "Suba na plataforma para se teleportar a Gnomeregan.",
    ["Travel to Hammerfall in |cFFfa9602Arathi Highlands|r"] = "Vá à Ruína do Martelo, no Planalto Arathi.",
    ["Travel to Tarren Mill"] = "Vá à Serraria Tarren, no Contraforte de Eira dos Montes.",
    ["Travel to the |cFFfa9602Wetlands|r"] = "Vá para o Pantanal.",
    ["Travel to |cFFfa9602Booty Bay|r in Stranglethorn Vale"] = "Vá para Angra do Butim, na Selva do Espinhaço. Se estiver em Kalimdor, pegue o barco em Vila Catraca.",
    ["Travel to |cFFfa9602Orgrimmar|r"] = "Vá para Orgrimmar.",
    ["Travel to |cFFfa9602Thunder Bluff|r"] = "Vá para o Penhasco do Trovão.",
    ["Travel to |cFFfa9602Undercity|r"] = "Vá para a Cidade Baixa.",
    ["Travel toward the Thandol Span bridge"] = "Siga até a Ponte Thandol, que liga o Planalto Arathi ao Pantanal.",
    ["Use the Booty Bay transporter with the calibrated transponder."] = "Leve o {item:9173} calibrado por Scooty e use a plataforma de transporte em Angra do Butim.",
    ["|TInterface/cursor/crosshair/interact.blp:20|tClick on the |cOXP_PICK_Archival Panel|r"] = "Interaja com o painel da sala para ativar o Guardião da Relíquia.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to the NPC atop the Violet Citadel to enter the Purple Parlor"] = "Fale com o PNJ no alto da Cidadela Violeta para entrar no salão onde está o Vulto do Arquimago.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to the |cOXP_FRIENDLY_Deathstalker Agent::13155|r"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Agente Sicária|r.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to the |cOXP_FRIENDLY_Image of Archmage Modera::269127|r"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Imagem da Arquimaga Modera|r.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Archmage Celindra::252085|r"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Arquimaga Celindra|r.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Auctioneer Thathung|r"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Leiloeiro Bendotado|r.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Bashana Runetotem::9087|r"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Bashana Runa Totem|r.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Bel'varil|r and |cOXP_FRIENDLY_Wordeen|r"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Guardião Bel'varão|r e |cOXP_FRIENDLY_Magus Ordínio Olharvazio|r.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Borstan::3368|r"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Borsgan|r.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Doctor Martin Felben::11044|r"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Doutor Martinho Nunes|r.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Innkeeper Gryshka::6929|r"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Estalajadeira Gryshka|r.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Keeper Bel'varil|r"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Guardião Bel'varão|r.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Magus Wordeen Voidglare::2410|r"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Magus Ordínio Olharvazio|r.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Melisara::2278|r"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Melissara|r.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Muln Earthfury::259118|r"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Muln Terrafúria|r.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Nogg::3412|r"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Nogg|r.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Rexxie Copperclutch::268743|r near the entrance in the Underbelly"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Rexxie Caçacobre|r perto da entrada dos esgotos.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Scooty::7853|r"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Scooty|r.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Sovik::3413|r"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Sovik|r.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Wordeen|r and |cOXP_FRIENDLY_Bel'varil|r"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Magus Ordínio Olharvazio|r e |cOXP_FRIENDLY_Guardião Bel'varão|r.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Zarise::2389|r"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Clarissa|r.",
    ["|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cOXP_FRIENDLY_Zaruk::2787|r"] = "|Tinterface/worldmap/chatbubble_64grey.blp:20|tFale com |cOXP_FRIENDLY_Zaruk|r.",
    ["|cOXP_BUY_Buy a|r |T133215:0|t[Silver Bar] |cOXP_BUY_and|r |T134105:0|t[Moss Agate] |cOXP_BUY_from the Auction House|r"] = "Se quiser melhorar o anel em {quest:2950}, separe 1 {item:2842}, 1 {item:1206} e 30 moedas de prata. Nogg usa esses materiais para transformar {item:9362} no {item:9588}. Compre na Casa de Leilões só o que faltar.",
    ["|cOXP_WARN_Alternatively re-enter the City of Dalaran instance portal and leave your party to teleport to Tarren Mill (after 60 seconds)|r"] = "Para sair, use o mesmo túnel por onde o grupo entrou na masmorra.",
    ["|cOXP_WARN_Be careful of |cOXP_ENEMY_Dalaran Shield Guards'|r glowing|r |T136173:0|t[Violent Shield Effect] |cOXP_WARN_buff. It lasts eight seconds and returns 85 damage upon being struck in melee|r"] = "Espere o escudo brilhante dos Escudeiros de Dalaran sumir antes de atacar corpo a corpo. O efeito dura 8 segundos e devolve 85 de dano por golpe.",
    ["|cOXP_WARN_Be careful of|r |cOXP_ENEMY_Dalaran Shield Guards'|r |cOXP_WARN_glowing|r |T136173:0|t[Violent Shield Effect] |cOXP_WARN_ buff. It lasts eight seconds and returns 85 damage upon being struck in melee|r"] = "Espere o escudo brilhante dos Escudeiros de Dalaran sumir antes de atacar corpo a corpo. O efeito dura 8 segundos e devolve 85 de dano por golpe.",
    ["|cOXP_WARN_Be careful of|r |cOXP_ENEMY_Warden Belamoore|r|cOXP_WARN_. Kill her prior to attacking|r |cOXP_ENEMY_Kegan Darkmar|r"] = "Derrote a Vigia Belamore antes de enfrentar Kegan Trevaneiro.",
    ["|cOXP_WARN_Destroy|r |T133736:0|t[Belamoore's Research Journal] |cOXP_WARN_as it's not needed for anything|r"] = "Se precisar liberar espaço, pode descartar {item:3711}. O roteiro não usa esse item.",
    ["|cOXP_WARN_Follow the path up to the dungeon entrance|r"] = "Siga a trilha que sobe até a entrada da masmorra.",
    ["|cOXP_WARN_Go through his dialogue to accept this quest|r"] = "Passe pelas opções de diálogo de Sovik para aceitar a missão.",
    ["|cOXP_WARN_It has a drop chance of around 12%|r"] = "O anel é um saque incomum. Pule a etapa se não conseguir obtê-lo.",
    ["|cOXP_WARN_Share any missing quests before entering|r"] = "Antes de entrar, compartilhem as missões que estiverem faltando no grupo.",
    ["|cOXP_WARN_This is so you can Hearth after completing the dungeon|r"] = "Vincule a Pedra de Regresso para voltar a Orgrimmar depois da masmorra.",
    ["|cOXP_WARN_This is the end of the Gnomeregan guide. Please pick another guide to continue|r"] = "Você chegou ao fim do guia de Gnomeregan. Escolha outro guia para continuar.",
    ["|cOXP_WARN_This will start an escort quest|r"] = "Aceite a missão manualmente quando o grupo estiver pronto. A escolta começa assim que alguém aceita.",
    ["|cOXP_WARN_You need to have looted a|r |cOXP_LOOT_Grime-Encrusted Object|r |cOXP_WARN_to turn in this quest|r"] = "Tenha {item:9308} nas bolsas antes de usar a máquina.",
    ["|cOXP_WARN_You will need to head back to |cOXP_PICK_The Sparklematic 5200|r inside The Clean Zone once you loot this item to turn in the quest|r"] = "Volte à sala da Brastematic 5200 para limpar o anel.",
  }
  for key, value in pairs(entries) do L.texts[key] = value end
end
