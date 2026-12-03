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
-- GERMAN / DEUTSCH
--
-- Eine Datei pro Sprache, und jede davon hat die gleichen Keys. Auf diese hier faellt die Resource
-- zurueck: ein Key, der in einer anderen Sprache fehlt, wird von hier gelesen, statt einfach gar
-- nichts anzuzeigen -- eine Uebersetzung, die hinterherhinkt, funktioniert also trotzdem.
--
-- Config.Language in der config.lua legt fest, welche benutzt wird. Der Name dort ist der Name unten.
--
-- Das Interface hat seine eigenen Kopien in html/languages/<code>.json -- dieselben achtzehn
-- Sprachen, und die Resource sagt dem Interface beim Start, welche es zeichnen soll.
--
-- EIGENE SPRACHE HINZUFUEGEN
--   1. diese Datei nach language/<code>.lua kopieren
--   2. den Namen in der Language-Zeile auf das aendern, was du in Config.Language schreiben willst
--   3. die rechte Seite jeder Zeile uebersetzen und sonst nichts
--
-- Was jede Uebersetzung ueberleben muss, in jeder Sprache:
--   %s und %d          von der Resource gefuellt -- ein Name, eine Zahl. Behalten, Reihenfolge auch.
--   <span ...> </span> die Tastenkappe im Hinweis. Drumherum uebersetzen, nicht mittendurch.
--   ~INPUT_CONTEXT~    das Spiel zeichnet hier die eigene Taste des Spielers.
--   ~b~ und ~s~        die Farbcodes des Spiels.
--   .. Config.Keys ..  Lua, kein Text. Diese Teile genau so lassen, wie sie sind.
-- ------------------------------------------------------------------------------------------------

Language = Language or {}

Language["German"] = {
	["gym"] = "Gym",
	["machine"] = "Gerät benutzen",
	["exercise"] = "Übung",
	["stopexercise"] = "Übung beenden",
	["pressformachine-normal"] = "Drücke <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> um das Gerät zu benutzen",
	["pressformachine-3d"] = "Drücke ["..Config.Keys.machineuse.."] um das Gerät zu benutzen",
	["pressformachine-classic"] = "Drücke ~INPUT_CONTEXT~ um das Gerät zu benutzen",
	["pressformachine-float"] = "Drücke ~b~["..Config.Keys.machineuse.."]~s~ um das Gerät zu benutzen",
	-- Interaktionsstil 5. Die -prompt-Zeile ist der Satz ohne die Taste: die Taste wird als eigene
	-- Kappe gezeichnet, also verschiebt ein neues Keybind den Text nie. Das -prompticon ist optional
	-- und absichtlich leer -- ein Icon auf jedem Hinweis ist nur Krach. Schreib einen Font-Awesome-
	-- Namen rein ("fa-dumbbell", "fa-door-open") und dieser eine Hinweis bekommt ein kleines Icon,
	-- der Rest bleibt sauber.
	["pressformachine-prompt"] = "Gerät benutzen",
	["pressformachine-prompticon"] = "",
	["machinetaken"] = "Dieses Gerät ist gerade belegt.",
	["machinetoofar"] = "Du bist zu weit vom Gerät weg.",
	["wait"] = "Du musst kurz warten.",
	["statlevelup"] = "Dein %s ist jetzt Level %d.",
	["tootired"] = "Du bist zu erschöpft, um weiterzutrainieren.",
	["notraining"] = "Das bringt nur etwas, während du trainierst.",
	["exercisedone"] = "Gut gemacht, das war die ganze Einheit.",

	["gymuse"] = "Gym-Punkt benutzen",
	["pressforentry"] = "Drücke <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> um das Gym zu öffnen",
	["pressforentry-normal"] = "Drücke <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> um das Gym zu öffnen",
	["pressforentry-3d"] = "Drücke ["..Config.Keys.machineuse.."] um das Gym zu öffnen",
	["pressforentry-classic"] = "Drücke ~INPUT_CONTEXT~ um das Gym zu öffnen",
	["pressforentry-float"] = "Drücke ~b~["..Config.Keys.machineuse.."]~s~ um das Gym zu öffnen",
	["pressforentry-prompt"] = "Gym öffnen",
	["pressforentry-prompticon"] = "",
	["pressforbuy-normal"] = "Drücke <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> um dir das Gym anzusehen",
	["pressforbuy-3d"] = "Drücke ["..Config.Keys.machineuse.."] um dir das Gym anzusehen",
	["pressforbuy-classic"] = "Drücke ~INPUT_CONTEXT~ um dir das Gym anzusehen",
	["pressforbuy-float"] = "Drücke ~b~["..Config.Keys.machineuse.."]~s~ um dir das Gym anzusehen",
	["pressforbuy-prompt"] = "Gym ansehen",
	["pressforbuy-prompticon"] = "",
	["pressformanagment-normal"] = "Drücke <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> um das Gym zu verwalten",
	["pressformanagment-3d"] = "Drücke ["..Config.Keys.machineuse.."] um das Gym zu verwalten",
	["pressformanagment-classic"] = "Drücke ~INPUT_CONTEXT~ um das Gym zu verwalten",
	["pressformanagment-float"] = "Drücke ~b~["..Config.Keys.machineuse.."]~s~ um das Gym zu verwalten",
	["pressformanagment-prompt"] = "Gym verwalten",
	["pressformanagment-prompticon"] = "",
	["pressforstore-normal"] = "Drücke <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> um den Supplement-Shop zu öffnen",
	["pressforstore-3d"] = "Drücke ["..Config.Keys.machineuse.."] um den Supplement-Shop zu öffnen",
	["pressforstore-classic"] = "Drücke ~INPUT_CONTEXT~ um den Supplement-Shop zu öffnen",
	["pressforstore-float"] = "Drücke ~b~["..Config.Keys.machineuse.."]~s~ um den Supplement-Shop zu öffnen",
	["pressforstore-prompt"] = "Supplement-Shop",
	["pressforstore-prompticon"] = "",

	["accessowner"] = "Dein Gym",
	["accessownertext"] = "trainier wann du willst",
	["accessfree"] = "Gratis-Gym",
	["accessfreetext"] = "hier zahlst du nichts",
	["accesspass"] = "%d-Tage-Pass",
	["accesspasstext"] = "noch %d Tage",
	["accessentry"] = "Einmaliger Eintritt",
	["accessentrytext"] = "%d von %d Minuten übrig",

	["gymclosed"] = "Dieses Gym hat gerade zu.",
	["noaccess"] = "Du musst erst Eintritt zahlen, bevor du hier trainieren kannst.",
	["notwhitelisted"] = "Dieses Gym steht dir nicht offen.",
	["nomoney"] = "Das kannst du dir nicht leisten.",
	["noroom"] = "Das kannst du nicht mehr tragen.",
	["notforsale"] = "Dieses Gym steht nicht zum Verkauf.",
	["notowner"] = "Dieses Gym gehört dir nicht.",
	["nopassitem"] = "Du hast keinen Gym-Pass dabei.",
	["passnothere"] = "Du musst an dem Gym stehen, zu dem der Pass gehört.",
	["nothingtowithdraw"] = "Da ist nichts zum Abheben.",
	["playergone"] = "Der Spieler steht nicht mehr neben dir.",
	["nocreator"] = "Du darfst den Gym-Creator nicht benutzen. Warum, steht in der Server-Konsole.",
	["noaction"] = "Das darfst du im Gym-Creator nicht.",
	["noownertoremove"] = "Dieses Gym hat keinen Besitzer.",
	["ownerremoved"] = "%s ist wieder auf dem Markt, es gehörte %s.",

	["boughtentry"] = "Du hast %d Minute(n) Training bezahlt.",
	["boughtpass"] = "Du hast einen %d-Tage-Pass gekauft.",
	["boughtitem"] = "Du hast %dx %s gekauft.",
	["boughtgym"] = "Das Gym gehört jetzt dir.",
	["usedpass"] = "Dein Pass läuft noch %d Tag(e).",
	["withdrew"] = "Du hast $%d aus dem Gym genommen.",
	["transferred"] = "Das Gym gehört jetzt %s.",
	["gotgym"] = "Du bist der neue Besitzer dieses Gyms.",
	["soldgym"] = "Du hast das Gym für $%d verkauft.",
	["pricingsaved"] = "Preise gespeichert.",
	["shopsaved"] = "Supplement-Shop gespeichert.",
	["sellnote"] = "Du bekommst %d%% vom Wert des Gyms, plus alles, was noch in der Kasse ist.",

	["needname"] = "Das Gym braucht einen Namen.",
	["needentry"] = "Das Gym braucht einen Eingangspunkt.",
	["machinelimit"] = "Dieses Gym ist voll. %s Gerät(e) wurden nicht gespeichert -- das Limit ist %s.",
	["gymsaved"] = "%s wurde gespeichert.",
	["gymremoved"] = "%s wurde entfernt.",
	["keyselect"] = "Position wählen",
	["keyplace"] = "Hier platzieren",
	["keymove"] = "Punkt bewegen",
	["keyrotate"] = "Drehen",
	["keyheight"] = "Hoch/runter",
	["keycancel"] = "Abbrechen",
	["keygizmomode"] = "Bewegen oder drehen",
	["keyspacelocal"] = "Objektachsen",
	["keyspaceworld"] = "Weltachsen",
	["keyplacemode"] = "Gizmo oder anvisieren",
	["keyendpreview"] = "Zurück zum Creator",
	["pointentry"] = "Gym-Eingangspunkt",
	["pointmanagment"] = "Gym-Verwaltungspunkt",
	["pointstore"] = "Supplement-Shop-Punkt",
	["pointped"] = "Empfangs-Ped",
	["nopermission"] = "Das darfst du nicht.",
	["exercisetoosoon"] = "Komm erst mal zu Atem.",
	["statsloading"] = "Moment, deine Trainingsdaten werden noch geladen.",

	-- Freies Training auf der Fläche, siehe Config.AnywhereExercises.
	["alreadytraining"] = "Du trainierst schon.",
	["anywhereoff"] = "Freies Training ist hier ausgeschaltet.",
	["anywhereonlygym"] = "Dafür musst du in einem Gym sein.",
	["anywherenotready"] = "Stell dich erst ruhig auf den Boden.",
	["anywhereunknown"] = "%s geht nicht als freie Übung.",
	["anywherelist"] = "Frei trainieren kannst du: %s",
	["anywherehow"] = "Benutze /%s <übung>",
	["gymworkoutkey"] = "Frei trainieren",
	["placingcancelled"] = "Platzieren abgebrochen.",
	["previewing"] = "Du siehst dich im Gym um",
	["pedmodelbad"] = "Das Ped %s lädt auf diesem Server nicht, stattdessen wird %s benutzt.",
	["placemachinesub"] = "F wechselt zwischen Gizmo und Anvisieren. Zahlen kannst du immer eintippen.",
	["energytootired"] = "Du bist zu ausgelaugt zum Trainieren. Gib dir etwas Zeit.",
	["cardfailed"] = "Beim Öffnen ist etwas schiefgelaufen. Du bist vom Gerät runter, versuch es nochmal.",
	["statdecay"] = "Du hast %s länger nicht trainiert. Level %s runter auf %s.",
	["activityxp"] = "%s, +%s XP.",

	["cameraskey"] = "Kamera beim Training wechseln",
	["camgame"] = "Deine eigene Kamera",
	["camfront"] = "Von vorne",
	["camside"] = "Von der Seite",
	["camclose"] = "Nahaufnahme",
	["camlow"] = "Von unten",
	["camtop"] = "Von oben",
	["camhead"] = "Über dem Kopf",
	["camsled"] = "Am Schlitten",
	["cambar"] = "An der Stange",
	["camfeet"] = "Auf die Füße",
	["camhigh"] = "Aus der Höhe",
	["camwide"] = "Totale",
	["camback"] = "Von hinten",
	["camlegs"] = "Auf die Beine",
	["camrail"] = "An der Schiene entlang",
	["camshoulder"] = "Über die Schulter",
	["camface"] = "Aufs Gesicht",
	["energyback"] = "Das hilft, du hast wieder etwas Energie.",

	["supplementon"] = "%s. Du spürst es.",
	["supplementoff"] = "%s hat nachgelassen.",
	["supplementcrash"] = "Das %s lässt nach und reißt dich mit runter.",
	["supplementmax"] = "Für den Moment reicht es. Lass erst etwas nachlassen.",
	["supplementnotraining"] = "Das lohnt sich nur am Gerät.",
	["supplementcarried"] = "Gespeichert. %s hilft dir, sobald du leer bist.",
	["supplementfull"] = "Dafür bist du noch nicht müde genug.",

	["specaddress"] = "Adresse",
	["specmachines"] = "Geräte",
	["specpasses"] = "Aktive Pässe",
	["specbalance"] = "In der Kasse",
	["specstore"] = "Supplement-Shop",
	["yes"] = "Ja",
	["no"] = "Nein",
}
