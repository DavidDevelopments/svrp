--       _                           _   _             _                   _             _                
--   ___| | ___  __ _ _ __   ___  __| | | |__  _   _  | |__  _ __ __ _  __| |_   _   ___| |_ ___ _ __     
--  / __| |/ _ \/ _` | '_ \ / _ \/ _` | | '_ \| | | | | '_ \| '__/ _` |/ _` | | | | / __| __/ _ \ '_ \    
-- | (__| |  __/ (_| | | | |  __/ (_| | | |_) | |_| | | |_) | | | (_| | (_| | |_| | \__ \ ||  __/ | | |   
--  \___|_|\___|\__,_|_| |_|\___|\__,_| |_.__/ \__, | |_.__/|_|  \__,_|\__,_|\__, | |___/\__\___|_| |_|   
--  / _(_)_  _____  __| | | |__  _   _  | |__  |___/ ___(_)_ __ ___   | |__  |___/_ __ _ __ ___ _ __ __ _ 
-- | |_| \ \/ / _ \/ _` | | '_ \| | | | | '_ \ / _` |_  / | '_ ` _ \  | '_ \ / _ \ '__| '__/ _ \ '__/ _` |
-- |  _| |>  <  __/ (_| | | |_) | |_| | | | | | (_| |/ /| | | | | | | | | | |  __/ |  | | |  __/ | | (_| |
-- |_| |_/_/\_\___|\__,_| |_.__/ \__, | |_| |_|\__,_/___|_|_| |_| |_| |_| |_|\___|_|  |_|  \___|_|  \__,_|
--                               |___/
--   

-- ------------------------------------------------------------------------------------------------
-- PORTUGUÊS (BRASIL)
--
-- Um arquivo por idioma, e todos eles guardam as mesmas chaves. O inglês é o que o resource usa
-- como reserva: uma chave que falta em outro idioma é lida de lá em vez de aparecer vazia, então
-- uma tradução atrasada continua sendo uma tradução que funciona.
--
-- Config.Language no config.lua escolhe qual deles é usado. O nome de lá é o nome abaixo.
--
-- A interface tem as próprias cópias em html/languages/<code>.json -- os mesmos dezoito idiomas,
-- e o resource avisa a interface qual deve ser desenhado quando ela inicia.
--
-- ADICIONANDO O SEU
--   1. copie este arquivo para language/<code>.lua
--   2. troque o nome na linha Language para o que você quiser escrever em Config.Language
--   3. traduza o lado direito de cada linha e nada mais
--
-- O que precisa sobreviver à tradução, em qualquer idioma:
--   %s e %d            preenchidos pelo resource -- um nome, um número. Mantenha, e na mesma ordem.
--   <span ...> </span> a tecla no aviso. Traduza em volta, não por dentro.
--   ~INPUT_CONTEXT~    o jogo desenha aqui a tecla do próprio jogador.
--   ~b~ e ~s~          os códigos de cor do próprio jogo.
--   .. Config.Keys ..  Lua, não texto. Deixe esses pedaços exatamente como estão.
-- ------------------------------------------------------------------------------------------------

Language = Language or {}

Language["Portuguese"] = {
	["gym"] = "Academia",
	["machine"] = "Usar Aparelho",
	["exercise"] = "Treinar",
	["stopexercise"] = "Parar de treinar",
	["pressformachine-normal"] = "Pressione <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> para usar o aparelho",
	["pressformachine-3d"] = "Pressione ["..Config.Keys.machineuse.."] para usar o aparelho",
	["pressformachine-classic"] = "Pressione ~INPUT_CONTEXT~ para usar o aparelho",
	["pressformachine-float"] = "Pressione ~b~["..Config.Keys.machineuse.."]~s~ para usar o aparelho",
	-- Estilo de interação 5. A linha -prompt é a frase, sem a tecla: a tecla é desenhada como uma
	-- capa própria, então remapear ela nunca empurra o texto. A -prompticon é opcional e está
	-- vazia de propósito -- um ícone em todo aviso vira poluição. Coloque um nome do Font Awesome
	-- em uma ("fa-dumbbell", "fa-door-open") e aquele aviso ganha um ícone pequeno, o resto fica limpo.
	["pressformachine-prompt"] = "Usar o aparelho",
	["pressformachine-prompticon"] = "",
	["machinetaken"] = "Alguém já está usando este aparelho.",
	["machinetoofar"] = "Você está longe demais do aparelho.",
	["wait"] = "Você precisa esperar um pouco.",
	["statlevelup"] = "Seu %s agora está no nível %d.",
	["tootired"] = "Você está cansado demais para continuar treinando.",
	["notraining"] = "Isso só vale de alguma coisa enquanto você treina.",
	["exercisedone"] = "Boa, o treino todo está feito.",

	["gymuse"] = "Usar Ponto da Academia",
	["pressforentry"] = "Pressione <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> para abrir a academia",
	["pressforentry-normal"] = "Pressione <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> para abrir a academia",
	["pressforentry-3d"] = "Pressione ["..Config.Keys.machineuse.."] para abrir a academia",
	["pressforentry-classic"] = "Pressione ~INPUT_CONTEXT~ para abrir a academia",
	["pressforentry-float"] = "Pressione ~b~["..Config.Keys.machineuse.."]~s~ para abrir a academia",
	["pressforentry-prompt"] = "Abrir a academia",
	["pressforentry-prompticon"] = "",
	["pressforbuy-normal"] = "Pressione <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> para ver esta academia",
	["pressforbuy-3d"] = "Pressione ["..Config.Keys.machineuse.."] para ver esta academia",
	["pressforbuy-classic"] = "Pressione ~INPUT_CONTEXT~ para ver esta academia",
	["pressforbuy-float"] = "Pressione ~b~["..Config.Keys.machineuse.."]~s~ para ver esta academia",
	["pressforbuy-prompt"] = "Ver esta academia",
	["pressforbuy-prompticon"] = "",
	["pressformanagment-normal"] = "Pressione <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> para gerenciar a academia",
	["pressformanagment-3d"] = "Pressione ["..Config.Keys.machineuse.."] para gerenciar a academia",
	["pressformanagment-classic"] = "Pressione ~INPUT_CONTEXT~ para gerenciar a academia",
	["pressformanagment-float"] = "Pressione ~b~["..Config.Keys.machineuse.."]~s~ para gerenciar a academia",
	["pressformanagment-prompt"] = "Gerenciar a academia",
	["pressformanagment-prompticon"] = "",
	["pressforstore-normal"] = "Pressione <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> para abrir a loja de suplementos",
	["pressforstore-3d"] = "Pressione ["..Config.Keys.machineuse.."] para abrir a loja de suplementos",
	["pressforstore-classic"] = "Pressione ~INPUT_CONTEXT~ para abrir a loja de suplementos",
	["pressforstore-float"] = "Pressione ~b~["..Config.Keys.machineuse.."]~s~ para abrir a loja de suplementos",
	["pressforstore-prompt"] = "Loja de suplementos",
	["pressforstore-prompticon"] = "",

	["accessowner"] = "Sua academia",
	["accessownertext"] = "treine quando quiser",
	["accessfree"] = "Academia gratuita",
	["accessfreetext"] = "aqui não se paga nada",
	["accesspass"] = "Passe de %d dias",
	["accesspasstext"] = "%d dias restantes",
	["accessentry"] = "Entrada avulsa",
	["accessentrytext"] = "%d de %d minutos restantes",

	["gymclosed"] = "Esta academia está fechada agora.",
	["noaccess"] = "Você precisa pagar a entrada antes de treinar aqui.",
	["notwhitelisted"] = "Esta academia não é aberta para você.",
	["nomoney"] = "Você não tem dinheiro para isso.",
	["noroom"] = "Você não tem espaço para carregar isso.",
	["notforsale"] = "Esta academia não está à venda.",
	["notowner"] = "Esta academia não é sua.",
	["nopassitem"] = "Você não está com nenhum passe de academia.",
	["passnothere"] = "Você precisa estar na academia a que este passe pertence.",
	["nothingtowithdraw"] = "Não há nada para sacar.",
	["playergone"] = "Esse jogador não está mais perto de você.",
	["nocreator"] = "Você não pode usar o criador de academias. O console do servidor explica o motivo.",
	["noaction"] = "Você não pode fazer isso no criador de academias.",
	["noownertoremove"] = "Esta academia não tem dono.",
	["ownerremoved"] = "%s voltou para o mercado, o dono era %s.",

	["boughtentry"] = "Você pagou por %d minuto(s) de treino.",
	["boughtpass"] = "Você comprou um passe de %d dias.",
	["boughtitem"] = "Você comprou %dx %s.",
	["boughtgym"] = "A academia agora é sua.",
	["usedpass"] = "Seu passe está ativo por mais %d dia(s).",
	["withdrew"] = "Você tirou $%d da academia.",
	["transferred"] = "A academia agora pertence a %s.",
	["gotgym"] = "Você é o novo dono desta academia.",
	["soldgym"] = "Você vendeu a academia por $%d.",
	["pricingsaved"] = "Preços salvos.",
	["shopsaved"] = "Loja de suplementos salva.",
	["sellnote"] = "Você recebe %d%% do valor da academia, mais o que estiver no caixa.",

	["needname"] = "A academia precisa de um nome.",
	["needentry"] = "A academia precisa de um ponto de entrada.",
	["machinelimit"] = "Esta academia está cheia. %s aparelho(s) não foram salvos -- o limite é %s.",
	["gymsaved"] = "%s foi salva.",
	["gymremoved"] = "%s foi removida.",
	["keyselect"] = "Selecionar posição",
	["keyplace"] = "Colocar aqui",
	["keymove"] = "Mover ponto",
	["keyrotate"] = "Girar",
	["keyheight"] = "Subir/descer",
	["keycancel"] = "Cancelar",
	["keygizmomode"] = "Mover ou girar",
	["keyspacelocal"] = "Eixos do objeto",
	["keyspaceworld"] = "Eixos do mundo",
	["keyplacemode"] = "Gizmo ou mirar",
	["keyendpreview"] = "Voltar ao criador",
	["pointentry"] = "Ponto de Entrada",
	["pointmanagment"] = "Ponto de Gerenciamento",
	["pointstore"] = "Ponto da Loja de Suplementos",
	["pointped"] = "Ped da Recepção",
	["nopermission"] = "Você não tem permissão para isso.",
	["exercisetoosoon"] = "Recupere o fôlego primeiro.",
	["statsloading"] = "Um segundo, ainda estou buscando seu histórico de treino.",

	-- Treino no chão, veja Config.AnywhereExercises.
	["alreadytraining"] = "Você já está treinando.",
	["anywhereoff"] = "Treinar no chão está desligado aqui.",
	["anywhereonlygym"] = "Você precisa estar dentro de uma academia para treinar aqui.",
	["anywherenotready"] = "Fique parado no chão primeiro.",
	["anywhereunknown"] = "Você não pode fazer %s no chão.",
	["anywherelist"] = "No chão você pode fazer: %s",
	["anywherehow"] = "Use /%s <exercício>",
	["gymworkoutkey"] = "Treinar no chão",
	["placingcancelled"] = "Posicionamento cancelado.",
	["previewing"] = "Olhando a academia",
	["pedmodelbad"] = "O ped %s não carrega neste servidor, usando %s no lugar.",
	["placemachinesub"] = "F alterna entre o gizmo e mirar. Números sempre podem ser digitados.",
	["energytootired"] = "Você está esgotado demais para treinar. Dê um tempo.",
	["cardfailed"] = "Algo deu errado ao abrir isso. Você saiu do aparelho, tente de novo.",
	["statdecay"] = "Faz tempo que você não treina %s. Nível %s caiu para %s.",
	["activityxp"] = "%s, +%s xp.",

	["cameraskey"] = "Trocar a câmera durante o treino",
	["camgame"] = "Sua própria câmera",
	["camfront"] = "De frente",
	["camside"] = "De lado",
	["camclose"] = "De perto",
	["camlow"] = "Ângulo baixo",
	["camtop"] = "De cima",
	["camhead"] = "Sobre a cabeça",
	["camsled"] = "No trenó",
	["cambar"] = "Na barra",
	["camfeet"] = "Nos pés",
	["camhigh"] = "Ângulo alto",
	["camwide"] = "Plano aberto",
	["camback"] = "De trás",
	["camlegs"] = "Nas pernas",
	["camrail"] = "Ao longo do trilho",
	["camshoulder"] = "Sobre o ombro",
	["camface"] = "No rosto",
	["energyback"] = "Isso ajuda, você recuperou energia.",

	["supplementon"] = "%s. Dá para sentir.",
	["supplementoff"] = "O efeito de %s passou.",
	["supplementcrash"] = "O efeito de %s está passando e te derrubando junto.",
	["supplementmax"] = "Já chega por enquanto. Espere algo passar o efeito.",
	["supplementnotraining"] = "Isso só vale a pena tomar em um aparelho.",
	["supplementcarried"] = "Guardado. %s te levanta assim que você acabar.",
	["supplementfull"] = "Você ainda não está cansado o bastante para isso.",

	["specaddress"] = "Endereço",
	["specmachines"] = "Aparelhos",
	["specpasses"] = "Passes ativos",
	["specbalance"] = "No caixa",
	["specstore"] = "Loja de suplementos",
	["yes"] = "Sim",
	["no"] = "Não",
}
