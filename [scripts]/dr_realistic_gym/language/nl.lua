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
-- DUTCH / NEDERLANDS
--
-- Een bestand per taal, en ze hebben allemaal dezelfde keys. Op het Engelse bestand valt de resource
-- terug: een key die in een andere taal ontbreekt wordt daar gelezen in plaats van helemaal niets te
-- laten zien, dus een vertaling die achterloopt werkt nog steeds.
--
-- Config.Language in config.lua bepaalt welke gebruikt wordt. De naam daar is de naam hieronder.
--
-- De interface heeft zijn eigen kopieen in html/languages/<code>.json -- dezelfde achttien talen,
-- en de resource vertelt de interface bij het starten welke hij moet tekenen.
--
-- JE EIGEN TAAL TOEVOEGEN
--   1. kopieer dit bestand naar language/<code>.lua
--   2. verander de naam op de Language-regel naar wat je in Config.Language wilt schrijven
--   3. vertaal de rechterkant van elke regel en verder niets
--
-- Wat elke vertaling moet overleven, in elke taal:
--   %s en %d           ingevuld door de resource -- een naam, een getal. Behouden, volgorde ook.
--   <span ...> </span> de toetskap in een hint. Eromheen vertalen, niet erdoorheen.
--   ~INPUT_CONTEXT~    het spel tekent hier de eigen toets van de speler.
--   ~b~ en ~s~         de kleurcodes van het spel.
--   .. Config.Keys ..  Lua, geen tekst. Laat die stukken precies zoals ze zijn.
-- ------------------------------------------------------------------------------------------------

Language = Language or {}

Language["Dutch"] = {
	["gym"] = "Sportschool",
	["machine"] = "Machine gebruiken",
	["exercise"] = "Oefening",
	["stopexercise"] = "Oefening stoppen",
	["pressformachine-normal"] = "Druk op <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> om de machine te gebruiken",
	["pressformachine-3d"] = "Druk op ["..Config.Keys.machineuse.."] om de machine te gebruiken",
	["pressformachine-classic"] = "Druk op ~INPUT_CONTEXT~ om de machine te gebruiken",
	["pressformachine-float"] = "Druk op ~b~["..Config.Keys.machineuse.."]~s~ om de machine te gebruiken",
	-- Interactiestijl 5. De -prompt regel is de zin, zonder de toets: de toets wordt als eigen kap
	-- getekend, dus een andere binding duwt de tekst nooit opzij. De -prompticon is optioneel en
	-- staat met opzet leeg -- een icoon op elke hint is rommel. Zet er een Font Awesome naam in
	-- ("fa-dumbbell", "fa-door-open") en die hint krijgt een klein icoon, de rest blijft schoon.
	["pressformachine-prompt"] = "Machine gebruiken",
	["pressformachine-prompticon"] = "",
	["machinetaken"] = "Deze machine is al bezet.",
	["machinetoofar"] = "Je staat te ver van de machine af.",
	["wait"] = "Je moet even wachten.",
	["statlevelup"] = "Je %s is nu level %d.",
	["tootired"] = "Je bent te moe om door te trainen.",
	["notraining"] = "Daar heb je alleen wat aan tijdens het trainen.",
	["exercisedone"] = "Mooi werk, de hele sessie zit erop.",

	["gymuse"] = "Sportschoolpunt gebruiken",
	["pressforentry"] = "Druk op <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> om de sportschool te openen",
	["pressforentry-normal"] = "Druk op <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> om de sportschool te openen",
	["pressforentry-3d"] = "Druk op ["..Config.Keys.machineuse.."] om de sportschool te openen",
	["pressforentry-classic"] = "Druk op ~INPUT_CONTEXT~ om de sportschool te openen",
	["pressforentry-float"] = "Druk op ~b~["..Config.Keys.machineuse.."]~s~ om de sportschool te openen",
	["pressforentry-prompt"] = "Sportschool openen",
	["pressforentry-prompticon"] = "",
	["pressforbuy-normal"] = "Druk op <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> om deze sportschool te bekijken",
	["pressforbuy-3d"] = "Druk op ["..Config.Keys.machineuse.."] om deze sportschool te bekijken",
	["pressforbuy-classic"] = "Druk op ~INPUT_CONTEXT~ om deze sportschool te bekijken",
	["pressforbuy-float"] = "Druk op ~b~["..Config.Keys.machineuse.."]~s~ om deze sportschool te bekijken",
	["pressforbuy-prompt"] = "Deze sportschool bekijken",
	["pressforbuy-prompticon"] = "",
	["pressformanagment-normal"] = "Druk op <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> om de sportschool te beheren",
	["pressformanagment-3d"] = "Druk op ["..Config.Keys.machineuse.."] om de sportschool te beheren",
	["pressformanagment-classic"] = "Druk op ~INPUT_CONTEXT~ om de sportschool te beheren",
	["pressformanagment-float"] = "Druk op ~b~["..Config.Keys.machineuse.."]~s~ om de sportschool te beheren",
	["pressformanagment-prompt"] = "Sportschool beheren",
	["pressformanagment-prompticon"] = "",
	["pressforstore-normal"] = "Druk op <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> om de supplementenwinkel te openen",
	["pressforstore-3d"] = "Druk op ["..Config.Keys.machineuse.."] om de supplementenwinkel te openen",
	["pressforstore-classic"] = "Druk op ~INPUT_CONTEXT~ om de supplementenwinkel te openen",
	["pressforstore-float"] = "Druk op ~b~["..Config.Keys.machineuse.."]~s~ om de supplementenwinkel te openen",
	["pressforstore-prompt"] = "Supplementenwinkel",
	["pressforstore-prompticon"] = "",

	["accessowner"] = "Jouw sportschool",
	["accessownertext"] = "train wanneer je wilt",
	["accessfree"] = "Gratis sportschool",
	["accessfreetext"] = "hier betaal je niks",
	["accesspass"] = "Pas van %d dagen",
	["accesspasstext"] = "nog %d dagen",
	["accessentry"] = "Eenmalige toegang",
	["accessentrytext"] = "nog %d van %d minuten",

	["gymclosed"] = "Deze sportschool is nu gesloten.",
	["noaccess"] = "Je moet eerst betalen voor je hier kunt trainen.",
	["notwhitelisted"] = "Deze sportschool is niet voor jou.",
	["nomoney"] = "Dat kun je niet betalen.",
	["noroom"] = "Dat kun je niet dragen.",
	["notforsale"] = "Deze sportschool staat niet te koop.",
	["notowner"] = "Deze sportschool is niet van jou.",
	["nopassitem"] = "Je hebt geen sportschoolpas bij je.",
	["passnothere"] = "Je moet bij de sportschool staan waar deze pas bij hoort.",
	["nothingtowithdraw"] = "Er valt niets op te nemen.",
	["playergone"] = "Die speler staat niet meer naast je.",
	["nocreator"] = "Je mag de sportschool creator niet gebruiken. In de serverconsole staat waarom.",
	["noaction"] = "Dat mag je niet doen in de sportschool creator.",
	["noownertoremove"] = "Deze sportschool heeft geen eigenaar.",
	["ownerremoved"] = "%s staat weer te koop, hij was van %s.",

	["boughtentry"] = "Je hebt voor %d minuten training betaald.",
	["boughtpass"] = "Je hebt een pas van %d dagen gekocht.",
	["boughtitem"] = "Je hebt %dx %s gekocht.",
	["boughtgym"] = "De sportschool is nu van jou.",
	["usedpass"] = "Je pas is nog %d dagen geldig.",
	["withdrew"] = "Je hebt $%d uit de sportschool gehaald.",
	["transferred"] = "De sportschool is nu van %s.",
	["gotgym"] = "Jij bent de nieuwe eigenaar van deze sportschool.",
	["soldgym"] = "Je hebt de sportschool verkocht voor $%d.",
	["pricingsaved"] = "Prijzen opgeslagen.",
	["shopsaved"] = "Supplementenwinkel opgeslagen.",
	["sellnote"] = "Je krijgt %d%% van wat de sportschool waard is, plus wat er nog in de kas zit.",

	["needname"] = "De sportschool heeft een naam nodig.",
	["needentry"] = "De sportschool heeft een ingang nodig.",
	["machinelimit"] = "Deze sportschool zit vol. %s machine(s) zijn niet opgeslagen -- de limiet is %s.",
	["gymsaved"] = "%s is opgeslagen.",
	["gymremoved"] = "%s is verwijderd.",
	["keyselect"] = "Positie kiezen",
	["keyplace"] = "Hier neerzetten",
	["keymove"] = "Punt verplaatsen",
	["keyrotate"] = "Draaien",
	["keyheight"] = "Omhoog/omlaag",
	["keycancel"] = "Annuleren",
	["keygizmomode"] = "Verplaatsen of draaien",
	["keyspacelocal"] = "Assen van object",
	["keyspaceworld"] = "Assen van wereld",
	["keyplacemode"] = "Gizmo of aanwijzen",
	["keyendpreview"] = "Terug naar de creator",
	["pointentry"] = "Ingang sportschool",
	["pointmanagment"] = "Beheerpunt sportschool",
	["pointstore"] = "Punt supplementenwinkel",
	["pointped"] = "Receptie ped",
	["nopermission"] = "Dat mag je niet doen.",
	["exercisetoosoon"] = "Kom eerst even op adem.",
	["statsloading"] = "Momentje, we zoeken je trainingsgegevens nog op.",

	-- Trainen op de vloer, zie Config.AnywhereExercises.
	["alreadytraining"] = "Je bent al aan het trainen.",
	["anywhereoff"] = "Trainen op de vloer staat hier uit.",
	["anywhereonlygym"] = "Je moet in een sportschool zijn om hier te trainen.",
	["anywherenotready"] = "Ga eerst stil op de grond staan.",
	["anywhereunknown"] = "%s kun je niet op de vloer doen.",
	["anywherelist"] = "Op de vloer kun je dit doen: %s",
	["anywherehow"] = "Gebruik /%s <oefening>",
	["gymworkoutkey"] = "Trainen op de vloer",
	["placingcancelled"] = "Plaatsen geannuleerd.",
	["previewing"] = "Rondkijken in de sportschool",
	["pedmodelbad"] = "De ped %s laadt niet op deze server, %s wordt gebruikt.",
	["placemachinesub"] = "F wisselt tussen de gizmo en aanwijzen. Getallen kun je altijd typen.",
	["energytootired"] = "Je bent te uitgeput om te trainen. Geef het wat tijd.",
	["cardfailed"] = "Er ging iets mis bij het openen. Je staat van de machine af, probeer opnieuw.",
	["statdecay"] = "Je hebt %s een tijd niet getraind. Level %s naar %s.",
	["activityxp"] = "%s, +%s xp.",

	["cameraskey"] = "Camera wisselen tijdens het trainen",
	["camgame"] = "Je eigen camera",
	["camfront"] = "Van voren",
	["camside"] = "Van opzij",
	["camclose"] = "Close-up",
	["camlow"] = "Lage hoek",
	["camtop"] = "Van boven",
	["camhead"] = "Over het hoofd",
	["camsled"] = "Langs de slede",
	["cambar"] = "Op de stang",
	["camfeet"] = "Op de voeten",
	["camhigh"] = "Hoge hoek",
	["camwide"] = "Totaalshot",
	["camback"] = "Van achteren",
	["camlegs"] = "Op de benen",
	["camrail"] = "Langs de rail",
	["camshoulder"] = "Over de schouder",
	["camface"] = "Frontaal",
	["energyback"] = "Dat helpt, je hebt weer wat energie.",

	["supplementon"] = "%s. Je voelt het.",
	["supplementoff"] = "%s is uitgewerkt.",
	["supplementcrash"] = "De %s raakt uitgewerkt en sleurt je mee.",
	["supplementmax"] = "Je hebt voorlopig genoeg gehad. Laat eerst iets uitwerken.",
	["supplementnotraining"] = "Dat is alleen de moeite waard op een machine.",
	["supplementcarried"] = "Bewaard. %s helpt je zodra je leeg bent.",
	["supplementfull"] = "Daar ben je nog niet moe genoeg voor.",

	["specaddress"] = "Adres",
	["specmachines"] = "Machines",
	["specpasses"] = "Actieve passen",
	["specbalance"] = "In de kas",
	["specstore"] = "Supplementenwinkel",
	["yes"] = "Ja",
	["no"] = "Nee",
}
