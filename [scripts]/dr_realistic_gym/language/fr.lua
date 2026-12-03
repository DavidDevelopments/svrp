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
-- FRENCH / FRANÇAIS
--
-- One file per language, and every one of them holds the same keys. English is the one the resource
-- falls back to: a key missing from another language is read from there rather than showing up as
-- nothing at all, so a translation that is behind is still a working translation.
--
-- Config.Language in config.lua picks which of them is used. The name there is the name below.
--
-- The interface has its own copies in html/languages/<code>.json -- the same eighteen languages,
-- and the resource tells the interface which one to draw when it starts.
--
-- ADDING YOUR OWN
--   1. copy this file to language/<code>.lua
--   2. change the name on the Language line to whatever you want to write in Config.Language
--   3. translate the right hand side of every line and nothing else
--
-- What must survive translation, in any language:
--   %s and %d          filled in by the resource -- a name, a number. Keep them, keep their order.
--   <span ...> </span> the key cap in a prompt. Translate around it, not through it.
--   ~INPUT_CONTEXT~    the game draws the player's own key here.
--   ~b~ and ~s~        the game's own colour codes.
--   .. Config.Keys ..  Lua, not text. Leave those pieces exactly as they are.
-- ------------------------------------------------------------------------------------------------

Language = Language or {}

Language["French"] = {
	["gym"] = "Salle de sport",
	["machine"] = "Utiliser la machine",
	["exercise"] = "Exercice",
	["stopexercise"] = "Arrêter l'exercice",
	["pressformachine-normal"] = "Appuie sur <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> pour utiliser la machine",
	["pressformachine-3d"] = "Appuie sur ["..Config.Keys.machineuse.."] pour utiliser la machine",
	["pressformachine-classic"] = "Appuie sur ~INPUT_CONTEXT~ pour utiliser la machine",
	["pressformachine-float"] = "Appuie sur ~b~["..Config.Keys.machineuse.."]~s~ pour utiliser la machine",
	-- Interaction style 5. The -prompt line is the sentence, without the key: the key is drawn as
	-- its own cap, so rebinding it never pushes the text around. The -prompticon is optional and
	-- empty on purpose -- an icon on every prompt is noise. Put a Font Awesome name in one
	-- ("fa-dumbbell", "fa-door-open") and that prompt gets a small icon, the rest stay clean.
	["pressformachine-prompt"] = "Utiliser la machine",
	["pressformachine-prompticon"] = "",
	["machinetaken"] = "Cette machine est déjà prise.",
	["machinetoofar"] = "Tu es trop loin de la machine.",
	["wait"] = "Tu dois attendre un instant.",
	["statlevelup"] = "Ton %s passe niveau %d.",
	["tootired"] = "Tu es trop fatigué pour continuer à t'entraîner.",
	["notraining"] = "Ça ne sert à rien en dehors de l'entraînement.",
	["exercisedone"] = "Beau boulot, la séance est bouclée.",

	["gymuse"] = "Utiliser le point de la salle",
	["pressforentry"] = "Appuie sur <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> pour ouvrir la salle",
	["pressforentry-normal"] = "Appuie sur <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> pour ouvrir la salle",
	["pressforentry-3d"] = "Appuie sur ["..Config.Keys.machineuse.."] pour ouvrir la salle",
	["pressforentry-classic"] = "Appuie sur ~INPUT_CONTEXT~ pour ouvrir la salle",
	["pressforentry-float"] = "Appuie sur ~b~["..Config.Keys.machineuse.."]~s~ pour ouvrir la salle",
	["pressforentry-prompt"] = "Ouvrir la salle",
	["pressforentry-prompticon"] = "",
	["pressforbuy-normal"] = "Appuie sur <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> pour voir cette salle",
	["pressforbuy-3d"] = "Appuie sur ["..Config.Keys.machineuse.."] pour voir cette salle",
	["pressforbuy-classic"] = "Appuie sur ~INPUT_CONTEXT~ pour voir cette salle",
	["pressforbuy-float"] = "Appuie sur ~b~["..Config.Keys.machineuse.."]~s~ pour voir cette salle",
	["pressforbuy-prompt"] = "Voir cette salle",
	["pressforbuy-prompticon"] = "",
	["pressformanagment-normal"] = "Appuie sur <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> pour gérer la salle",
	["pressformanagment-3d"] = "Appuie sur ["..Config.Keys.machineuse.."] pour gérer la salle",
	["pressformanagment-classic"] = "Appuie sur ~INPUT_CONTEXT~ pour gérer la salle",
	["pressformanagment-float"] = "Appuie sur ~b~["..Config.Keys.machineuse.."]~s~ pour gérer la salle",
	["pressformanagment-prompt"] = "Gérer la salle",
	["pressformanagment-prompticon"] = "",
	["pressforstore-normal"] = "Appuie sur <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> pour ouvrir la boutique de compléments",
	["pressforstore-3d"] = "Appuie sur ["..Config.Keys.machineuse.."] pour ouvrir la boutique de compléments",
	["pressforstore-classic"] = "Appuie sur ~INPUT_CONTEXT~ pour ouvrir la boutique de compléments",
	["pressforstore-float"] = "Appuie sur ~b~["..Config.Keys.machineuse.."]~s~ pour ouvrir la boutique de compléments",
	["pressforstore-prompt"] = "Boutique de compléments",
	["pressforstore-prompticon"] = "",

	["accessowner"] = "Ta salle",
	["accessownertext"] = "entraîne-toi quand tu veux",
	["accessfree"] = "Salle gratuite",
	["accessfreetext"] = "rien à payer ici",
	["accesspass"] = "Pass %d jours",
	["accesspasstext"] = "%d jours restants",
	["accessentry"] = "Entrée unique",
	["accessentrytext"] = "%d sur %d minutes restantes",

	["gymclosed"] = "Cette salle est fermée pour le moment.",
	["noaccess"] = "Tu dois payer ton entrée avant de t'entraîner ici.",
	["notwhitelisted"] = "Cette salle ne t'est pas ouverte.",
	["nomoney"] = "Tu n'as pas les moyens.",
	["noroom"] = "Tu ne peux pas porter ça.",
	["notforsale"] = "Cette salle n'est pas à vendre.",
	["notowner"] = "Cette salle ne t'appartient pas.",
	["nopassitem"] = "Tu n'as pas de pass sur toi.",
	["passnothere"] = "Tu dois être devant la salle à laquelle ce pass appartient.",
	["nothingtowithdraw"] = "Il n'y a rien à retirer.",
	["playergone"] = "Ce joueur n'est plus à côté de toi.",
	["nocreator"] = "Tu n'as pas le droit d'utiliser le créateur de salle. La console du serveur dit pourquoi.",
	["noaction"] = "Tu n'as pas le droit de faire ça dans le créateur.",
	["noownertoremove"] = "Cette salle n'a pas de propriétaire.",
	["ownerremoved"] = "%s est de nouveau sur le marché, elle appartenait à %s.",

	["boughtentry"] = "Tu as payé %d minute(s) d'entraînement.",
	["boughtpass"] = "Tu as acheté un pass %d jours.",
	["boughtitem"] = "Tu as acheté %dx %s.",
	["boughtgym"] = "La salle est à toi maintenant.",
	["usedpass"] = "Ton pass est actif encore %d jour(s).",
	["withdrew"] = "Tu as retiré %d$ de la salle.",
	["transferred"] = "La salle appartient à %s maintenant.",
	["gotgym"] = "Tu es le nouveau propriétaire de cette salle.",
	["soldgym"] = "Tu as vendu la salle pour %d$.",
	["pricingsaved"] = "Tarifs enregistrés.",
	["shopsaved"] = "Boutique de compléments enregistrée.",
	["sellnote"] = "Tu récupères %d%% de la valeur de la salle, plus ce qu'il reste en caisse.",

	["needname"] = "La salle a besoin d'un nom.",
	["needentry"] = "La salle a besoin d'un point d'entrée.",
	["machinelimit"] = "Cette salle est pleine. %s machine(s) non enregistrée(s) -- la limite est %s.",
	["gymsaved"] = "%s a été enregistrée.",
	["gymremoved"] = "%s a été supprimée.",
	["keyselect"] = "Choisir la position",
	["keyplace"] = "Placer ici",
	["keymove"] = "Déplacer le point",
	["keyrotate"] = "Pivoter",
	["keyheight"] = "Monter/descendre",
	["keycancel"] = "Annuler",
	["keygizmomode"] = "Déplacer ou pivoter",
	["keyspacelocal"] = "Axes de l'objet",
	["keyspaceworld"] = "Axes du monde",
	["keyplacemode"] = "Gizmo ou visée",
	["keyendpreview"] = "Retour au créateur",
	["pointentry"] = "Point d'entrée",
	["pointmanagment"] = "Point de gestion",
	["pointstore"] = "Point de la boutique",
	["pointped"] = "PNJ d'accueil",
	["nopermission"] = "Tu n'as pas le droit de faire ça.",
	["exercisetoosoon"] = "Reprends ton souffle d'abord.",
	["statsloading"] = "Une seconde, on cherche encore tes stats.",

	-- Training on the floor, see Config.AnywhereExercises.
	["alreadytraining"] = "Tu es déjà en train de t'entraîner.",
	["anywhereoff"] = "L'entraînement au sol est désactivé ici.",
	["anywhereonlygym"] = "Tu dois être dans une salle pour t'entraîner ici.",
	["anywherenotready"] = "Reste immobile au sol d'abord.",
	["anywhereunknown"] = "Tu ne peux pas faire %s au sol.",
	["anywherelist"] = "Au sol tu peux faire : %s",
	["anywherehow"] = "Utilise /%s <exercice>",
	["gymworkoutkey"] = "S'entraîner au sol",
	["placingcancelled"] = "Placement annulé.",
	["previewing"] = "Visite de la salle",
	["pedmodelbad"] = "Le ped %s ne se charge pas sur ce serveur, %s est utilisé à la place.",
	["placemachinesub"] = "F bascule entre le gizmo et la visée. Les valeurs peuvent toujours être tapées.",
	["energytootired"] = "Tu es trop épuisé pour t'entraîner. Laisse passer un peu de temps.",
	["cardfailed"] = "Un souci à l'ouverture. Tu es descendu de la machine, réessaie.",
	["statdecay"] = "Tu n'as pas travaillé %s depuis un moment. Niveau %s retombé à %s.",
	["activityxp"] = "%s, +%s xp.",

	["cameraskey"] = "Changer de caméra à l'entraînement",
	["camgame"] = "Ta caméra",
	["camfront"] = "De face",
	["camside"] = "De côté",
	["camclose"] = "Gros plan",
	["camlow"] = "Contre-plongée",
	["camtop"] = "Vue de dessus",
	["camhead"] = "Au-dessus de la tête",
	["camsled"] = "Le long du chariot",
	["cambar"] = "Sur la barre",
	["camfeet"] = "Sur les pieds",
	["camhigh"] = "Plongée",
	["camwide"] = "Plan large",
	["camback"] = "De dos",
	["camlegs"] = "Sur les jambes",
	["camrail"] = "Le long du rail",
	["camshoulder"] = "Par-dessus l'épaule",
	["camface"] = "Face caméra",
	["energyback"] = "Ça fait du bien, tu récupères de l'énergie.",

	["supplementon"] = "%s. Tu le sens passer.",
	["supplementoff"] = "%s ne fait plus effet.",
	["supplementcrash"] = "Le %s se dissipe et il t'emmène avec lui.",
	["supplementmax"] = "Tu en as assez pris. Attends que ça se dissipe.",
	["supplementnotraining"] = "Ça ne vaut le coup que sur une machine.",
	["supplementcarried"] = "Gardé. %s te relancera dès que tu seras à sec.",
	["supplementfull"] = "Tu n'es pas encore assez fatigué pour ça.",

	["specaddress"] = "Adresse",
	["specmachines"] = "Machines",
	["specpasses"] = "Pass actifs",
	["specbalance"] = "En caisse",
	["specstore"] = "Boutique de compléments",
	["yes"] = "Oui",
	["no"] = "Non",
}
