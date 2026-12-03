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
-- ITALIANO
--
-- Un file per lingua, e ognuno di loro contiene le stesse chiavi. Questo è quello a cui la risorsa
-- torna indietro: una chiave che manca in un'altra lingua viene letta da qui invece di comparire
-- vuota, così una traduzione indietro coi tempi resta comunque una traduzione funzionante.
--
-- Config.Language in config.lua sceglie quale viene usata. Il nome lì è il nome qui sotto.
--
-- L'interfaccia ha le sue copie in html/languages/<code>.json -- le stesse diciotto lingue,
-- e la risorsa dice all'interfaccia quale disegnare quando parte.
--
-- AGGIUNGERE LA TUA
--   1. copia questo file in language/<code>.lua
--   2. cambia il nome sulla riga Language con quello che vuoi scrivere in Config.Language
--   3. traduci la parte destra di ogni riga e nient'altro
--
-- Cosa deve sopravvivere alla traduzione, in qualsiasi lingua:
--   %s e %d            riempiti dalla risorsa -- un nome, un numero. Tienili, tieni il loro ordine.
--   <span ...> </span> il tasto nella scritta. Traduci intorno, non dentro.
--   ~INPUT_CONTEXT~    il gioco disegna qui il tasto del giocatore.
--   ~b~ e ~s~          i codici colore del gioco.
--   .. Config.Keys ..  Lua, non testo. Lascia quei pezzi esattamente come sono.
-- ------------------------------------------------------------------------------------------------

Language = Language or {}

Language["Italian"] = {
	["gym"] = "Palestra",
	["machine"] = "Usa attrezzo",
	["exercise"] = "Esercizio",
	["stopexercise"] = "Ferma esercizio",
	["pressformachine-normal"] = "Premi <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> per usare l'attrezzo",
	["pressformachine-3d"] = "Premi ["..Config.Keys.machineuse.."] per usare l'attrezzo",
	["pressformachine-classic"] = "Premi ~INPUT_CONTEXT~ per usare l'attrezzo",
	["pressformachine-float"] = "Premi ~b~["..Config.Keys.machineuse.."]~s~ per usare l'attrezzo",
	-- Stile di interazione 5. La riga -prompt è la frase, senza il tasto: il tasto è disegnato come
	-- cappuccio a sé, così rimapparlo non sposta mai il testo. La -prompticon è opzionale ed è
	-- vuota apposta -- un'icona su ogni scritta è rumore. Metti un nome Font Awesome in una
	-- ("fa-dumbbell", "fa-door-open") e quella scritta prende una piccola icona, le altre restano pulite.
	["pressformachine-prompt"] = "Usa l'attrezzo",
	["pressformachine-prompticon"] = "",
	["machinetaken"] = "Questo attrezzo è già occupato.",
	["machinetoofar"] = "Sei troppo lontano dall'attrezzo.",
	["wait"] = "Devi aspettare un attimo.",
	["statlevelup"] = "Il tuo %s ora è livello %d.",
	["tootired"] = "Sei troppo stanco per continuare ad allenarti.",
	["notraining"] = "Serve a qualcosa solo mentre ti alleni.",
	["exercisedone"] = "Bel lavoro, la sessione è finita.",

	["gymuse"] = "Usa punto palestra",
	["pressforentry"] = "Premi <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> per entrare in palestra",
	["pressforentry-normal"] = "Premi <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> per entrare in palestra",
	["pressforentry-3d"] = "Premi ["..Config.Keys.machineuse.."] per entrare in palestra",
	["pressforentry-classic"] = "Premi ~INPUT_CONTEXT~ per entrare in palestra",
	["pressforentry-float"] = "Premi ~b~["..Config.Keys.machineuse.."]~s~ per entrare in palestra",
	["pressforentry-prompt"] = "Entra in palestra",
	["pressforentry-prompticon"] = "",
	["pressforbuy-normal"] = "Premi <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> per dare un'occhiata a questa palestra",
	["pressforbuy-3d"] = "Premi ["..Config.Keys.machineuse.."] per dare un'occhiata a questa palestra",
	["pressforbuy-classic"] = "Premi ~INPUT_CONTEXT~ per dare un'occhiata a questa palestra",
	["pressforbuy-float"] = "Premi ~b~["..Config.Keys.machineuse.."]~s~ per dare un'occhiata a questa palestra",
	["pressforbuy-prompt"] = "Guarda questa palestra",
	["pressforbuy-prompticon"] = "",
	["pressformanagment-normal"] = "Premi <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> per gestire la palestra",
	["pressformanagment-3d"] = "Premi ["..Config.Keys.machineuse.."] per gestire la palestra",
	["pressformanagment-classic"] = "Premi ~INPUT_CONTEXT~ per gestire la palestra",
	["pressformanagment-float"] = "Premi ~b~["..Config.Keys.machineuse.."]~s~ per gestire la palestra",
	["pressformanagment-prompt"] = "Gestisci la palestra",
	["pressformanagment-prompticon"] = "",
	["pressforstore-normal"] = "Premi <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> per aprire il negozio integratori",
	["pressforstore-3d"] = "Premi ["..Config.Keys.machineuse.."] per aprire il negozio integratori",
	["pressforstore-classic"] = "Premi ~INPUT_CONTEXT~ per aprire il negozio integratori",
	["pressforstore-float"] = "Premi ~b~["..Config.Keys.machineuse.."]~s~ per aprire il negozio integratori",
	["pressforstore-prompt"] = "Negozio integratori",
	["pressforstore-prompticon"] = "",

	["accessowner"] = "La tua palestra",
	["accessownertext"] = "allenati quando vuoi",
	["accessfree"] = "Palestra gratuita",
	["accessfreetext"] = "qui non si paga niente",
	["accesspass"] = "Abbonamento %d giorni",
	["accesspasstext"] = "%d giorni rimasti",
	["accessentry"] = "Ingresso singolo",
	["accessentrytext"] = "%d di %d minuti rimasti",

	["gymclosed"] = "Questa palestra adesso è chiusa.",
	["noaccess"] = "Devi pagare l'ingresso prima di allenarti qui.",
	["notwhitelisted"] = "Questa palestra non è aperta a te.",
	["nomoney"] = "Non puoi permettertelo.",
	["noroom"] = "Non hai spazio per portarlo.",
	["notforsale"] = "Questa palestra non è in vendita.",
	["notowner"] = "Questa palestra non è tua.",
	["nopassitem"] = "Non hai un abbonamento con te.",
	["passnothere"] = "Devi essere alla palestra a cui appartiene questo abbonamento.",
	["nothingtowithdraw"] = "Non c'è niente da prelevare.",
	["playergone"] = "Quel giocatore non è più vicino a te.",
	["nocreator"] = "Non puoi usare il creatore di palestre. Il motivo è nella console del server.",
	["noaction"] = "Non puoi farlo nel creatore di palestre.",
	["noownertoremove"] = "Questa palestra non ha un proprietario.",
	["ownerremoved"] = "%s è di nuovo sul mercato, era di %s.",

	["boughtentry"] = "Hai pagato %d minuto/i di allenamento.",
	["boughtpass"] = "Hai comprato un abbonamento da %d giorni.",
	["boughtitem"] = "Hai comprato %dx %s.",
	["boughtgym"] = "Ora la palestra è tua.",
	["usedpass"] = "Il tuo abbonamento è attivo per altri %d giorno/i.",
	["withdrew"] = "Hai prelevato %d$ dalla palestra.",
	["transferred"] = "Ora la palestra è di %s.",
	["gotgym"] = "Sei il nuovo proprietario di questa palestra.",
	["soldgym"] = "Hai venduto la palestra per %d$.",
	["pricingsaved"] = "Prezzi salvati.",
	["shopsaved"] = "Negozio integratori salvato.",
	["sellnote"] = "Prendi il %d%% di quanto vale la palestra, più quello che resta in cassa.",

	["needname"] = "La palestra ha bisogno di un nome.",
	["needentry"] = "La palestra ha bisogno di un punto d'ingresso.",
	["machinelimit"] = "Questa palestra è piena. %s attrezzo/i non sono stati salvati -- il limite è %s.",
	["gymsaved"] = "%s è stata salvata.",
	["gymremoved"] = "%s è stata rimossa.",
	["keyselect"] = "Seleziona posizione",
	["keyplace"] = "Piazzalo qui",
	["keymove"] = "Sposta punto",
	["keyrotate"] = "Ruota",
	["keyheight"] = "Alza/abbassa",
	["keycancel"] = "Annulla",
	["keygizmomode"] = "Sposta o ruota",
	["keyspacelocal"] = "Assi oggetto",
	["keyspaceworld"] = "Assi mondo",
	["keyplacemode"] = "Gizmo o punta",
	["keyendpreview"] = "Torna al creatore",
	["pointentry"] = "Punto d'ingresso",
	["pointmanagment"] = "Punto gestione palestra",
	["pointstore"] = "Punto negozio integratori",
	["pointped"] = "Ped reception",
	["nopermission"] = "Non puoi farlo.",
	["exercisetoosoon"] = "Prima riprendi fiato.",
	["statsloading"] = "Un secondo, sto ancora cercando i tuoi progressi.",

	-- Allenamento a terra, vedi Config.AnywhereExercises.
	["alreadytraining"] = "Ti stai già allenando.",
	["anywhereoff"] = "Qui allenarsi a terra è disattivato.",
	["anywhereonlygym"] = "Devi essere dentro una palestra per allenarti qui.",
	["anywherenotready"] = "Prima fermati con i piedi a terra.",
	["anywhereunknown"] = "Non puoi fare %s a terra.",
	["anywherelist"] = "A terra puoi fare: %s",
	["anywherehow"] = "Usa /%s <esercizio>",
	["gymworkoutkey"] = "Allenati a terra",
	["placingcancelled"] = "Posizionamento annullato.",
	["previewing"] = "Giro per la palestra",
	["pedmodelbad"] = "Il ped %s non si carica su questo server, uso %s al suo posto.",
	["placemachinesub"] = "F passa dal gizmo al puntamento. I numeri si possono sempre scrivere.",
	["energytootired"] = "Sei troppo distrutto per allenarti. Dagli un po' di tempo.",
	["cardfailed"] = "Qualcosa è andato storto. Sei sceso dall'attrezzo, riprova.",
	["statdecay"] = "Non alleni %s da un po'. Livello %s sceso a %s.",
	["activityxp"] = "%s, +%s xp.",

	["cameraskey"] = "Cambia camera mentre ti alleni",
	["camgame"] = "La tua camera",
	["camfront"] = "Di fronte",
	["camside"] = "Di lato",
	["camclose"] = "Primo piano",
	["camlow"] = "Dal basso",
	["camtop"] = "Dall'alto",
	["camhead"] = "Sopra la testa",
	["camsled"] = "Lungo la slitta",
	["cambar"] = "Sul bilanciere",
	["camfeet"] = "Sui piedi",
	["camhigh"] = "Angolo alto",
	["camwide"] = "Campo largo",
	["camback"] = "Da dietro",
	["camlegs"] = "Sulle gambe",
	["camrail"] = "Lungo la guida",
	["camshoulder"] = "Sopra la spalla",
	["camface"] = "Sul viso",
	["energyback"] = "Ci voleva, hai recuperato un po' di energia.",

	["supplementon"] = "%s. Lo senti.",
	["supplementoff"] = "%s ha smesso di fare effetto.",
	["supplementcrash"] = "Il %s sta finendo e ti sta trascinando giù.",
	["supplementmax"] = "Per ora hai preso abbastanza. Aspetta che passi qualcosa.",
	["supplementnotraining"] = "Vale la pena prenderlo solo su un attrezzo.",
	["supplementcarried"] = "Tenuto da parte. %s ti rimette in piedi appena finisci.",
	["supplementfull"] = "Non sei ancora abbastanza stanco.",

	["specaddress"] = "Indirizzo",
	["specmachines"] = "Attrezzi",
	["specpasses"] = "Abbonamenti attivi",
	["specbalance"] = "In cassa",
	["specstore"] = "Negozio integratori",
	["yes"] = "Sì",
	["no"] = "No",
}
