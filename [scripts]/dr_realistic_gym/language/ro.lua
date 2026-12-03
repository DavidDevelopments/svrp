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
-- ROMÂNĂ
--
-- Câte un fișier pentru fiecare limbă și toate țin aceleași chei. La ăsta se întoarce resursa:
-- o cheie care lipsește din altă limbă e citită de aici, în loc să apară ca un gol, așa că o
-- traducere rămasă în urmă e tot o traducere care funcționează.
--
-- Config.Language din config.lua alege care dintre ele se folosește. Numele de acolo e numele de mai jos.
--
-- Interfața are copiile ei în html/languages/<cod>.json -- aceleași optsprezece limbi, iar resursa
-- îi spune interfeței pe care s-o deseneze la pornire.
--
-- CUM ADAUGI LIMBA TA
--   1. copiază fișierul ăsta în language/<cod>.lua
--   2. schimbă numele de pe linia Language cu cel pe care vrei să-l scrii în Config.Language
--   3. tradu partea dreaptă a fiecărei linii și nimic altceva
--
-- Ce trebuie să supraviețuiască traducerii, în orice limbă:
--   %s și %d           completate de resursă -- un nume, un număr. Lasă-le, lasă-le în ordine.
--   <span ...> </span> tasta din mesaj. Tradu în jurul ei, nu prin ea.
--   ~INPUT_CONTEXT~    jocul desenează aici tasta jucătorului.
--   ~b~ și ~s~         codurile de culoare ale jocului.
--   .. Config.Keys ..  e Lua, nu text. Lasă bucățile alea exact așa cum sunt.
-- ------------------------------------------------------------------------------------------------

Language = Language or {}

Language["Romanian"] = {
	["gym"] = "Sală",
	["machine"] = "Folosește aparatul",
	["exercise"] = "Exercițiu",
	["stopexercise"] = "Oprește exercițiul",
	["pressformachine-normal"] = "Apasă <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> ca să folosești aparatul",
	["pressformachine-3d"] = "Apasă ["..Config.Keys.machineuse.."] ca să folosești aparatul",
	["pressformachine-classic"] = "Apasă ~INPUT_CONTEXT~ ca să folosești aparatul",
	["pressformachine-float"] = "Apasă ~b~["..Config.Keys.machineuse.."]~s~ ca să folosești aparatul",
	-- Stilul de interacțiune 5. Linia -prompt e propoziția, fără tastă: tasta e desenată separat,
	-- așa că schimbarea ei nu mai împinge textul. -prompticon e opțional și gol intenționat -- o
	-- iconiță pe fiecare mesaj e zgomot. Pune un nume Font Awesome într-unul
	-- ("fa-dumbbell", "fa-door-open") și mesajul ăla primește o iconiță mică, restul rămân curate.
	["pressformachine-prompt"] = "Folosește aparatul",
	["pressformachine-prompticon"] = "",
	["machinetaken"] = "Aparatul ăsta e deja folosit.",
	["machinetoofar"] = "Ești prea departe de aparat.",
	["wait"] = "Trebuie să aștepți puțin.",
	["statlevelup"] = "Acum ai %s la nivelul %d.",
	["tootired"] = "Ești prea obosit ca să mai continui.",
	["notraining"] = "Asta contează doar cât timp te antrenezi.",
	["exercisedone"] = "Bravo, ai terminat toată sesiunea.",

	["gymuse"] = "Folosește punctul sălii",
	["pressforentry"] = "Apasă <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> ca să deschizi sala",
	["pressforentry-normal"] = "Apasă <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> ca să deschizi sala",
	["pressforentry-3d"] = "Apasă ["..Config.Keys.machineuse.."] ca să deschizi sala",
	["pressforentry-classic"] = "Apasă ~INPUT_CONTEXT~ ca să deschizi sala",
	["pressforentry-float"] = "Apasă ~b~["..Config.Keys.machineuse.."]~s~ ca să deschizi sala",
	["pressforentry-prompt"] = "Deschide sala",
	["pressforentry-prompticon"] = "",
	["pressforbuy-normal"] = "Apasă <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> ca să vezi sala asta",
	["pressforbuy-3d"] = "Apasă ["..Config.Keys.machineuse.."] ca să vezi sala asta",
	["pressforbuy-classic"] = "Apasă ~INPUT_CONTEXT~ ca să vezi sala asta",
	["pressforbuy-float"] = "Apasă ~b~["..Config.Keys.machineuse.."]~s~ ca să vezi sala asta",
	["pressforbuy-prompt"] = "Vezi sala asta",
	["pressforbuy-prompticon"] = "",
	["pressformanagment-normal"] = "Apasă <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> ca să administrezi sala",
	["pressformanagment-3d"] = "Apasă ["..Config.Keys.machineuse.."] ca să administrezi sala",
	["pressformanagment-classic"] = "Apasă ~INPUT_CONTEXT~ ca să administrezi sala",
	["pressformanagment-float"] = "Apasă ~b~["..Config.Keys.machineuse.."]~s~ ca să administrezi sala",
	["pressformanagment-prompt"] = "Administrează sala",
	["pressformanagment-prompticon"] = "",
	["pressforstore-normal"] = "Apasă <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> ca să deschizi magazinul de suplimente",
	["pressforstore-3d"] = "Apasă ["..Config.Keys.machineuse.."] ca să deschizi magazinul de suplimente",
	["pressforstore-classic"] = "Apasă ~INPUT_CONTEXT~ ca să deschizi magazinul de suplimente",
	["pressforstore-float"] = "Apasă ~b~["..Config.Keys.machineuse.."]~s~ ca să deschizi magazinul de suplimente",
	["pressforstore-prompt"] = "Magazin de suplimente",
	["pressforstore-prompticon"] = "",

	["accessowner"] = "Sala ta",
	["accessownertext"] = "te antrenezi când vrei",
	["accessfree"] = "Sală gratuită",
	["accessfreetext"] = "aici nu plătești nimic",
	["accesspass"] = "Abonament de %d zile",
	["accesspasstext"] = "%d zile rămase",
	["accessentry"] = "Intrare unică",
	["accessentrytext"] = "%d din %d minute rămase",

	["gymclosed"] = "Sala e închisă acum.",
	["noaccess"] = "Trebuie să plătești intrarea înainte să te antrenezi aici.",
	["notwhitelisted"] = "Sala asta nu e deschisă pentru tine.",
	["nomoney"] = "Nu îți permiți asta.",
	["noroom"] = "Nu mai ai loc de asta.",
	["notforsale"] = "Sala asta nu e de vânzare.",
	["notowner"] = "Sala asta nu e a ta.",
	["nopassitem"] = "Nu ai niciun abonament la tine.",
	["passnothere"] = "Trebuie să fii la sala de care ține abonamentul.",
	["nothingtowithdraw"] = "Nu ai ce să scoți.",
	["playergone"] = "Jucătorul ăla nu mai e lângă tine.",
	["nocreator"] = "Nu ai voie să folosești creatorul de săli. Scrie în consola serverului de ce.",
	["noaction"] = "Nu ai voie să faci asta în creatorul de săli.",
	["noownertoremove"] = "Sala asta nu are proprietar.",
	["ownerremoved"] = "%s e din nou pe piață, era a lui %s.",

	["boughtentry"] = "Ai plătit %d minut(e) de antrenament.",
	["boughtpass"] = "Ai cumpărat un abonament de %d zile.",
	["boughtitem"] = "Ai cumpărat %dx %s.",
	["boughtgym"] = "Sala e a ta acum.",
	["usedpass"] = "Abonamentul tău mai e activ %d zi(le).",
	["withdrew"] = "Ai scos $%d din sală.",
	["transferred"] = "Sala îi aparține acum lui %s.",
	["gotgym"] = "Ești noul proprietar al acestei săli.",
	["soldgym"] = "Ai vândut sala cu $%d.",
	["pricingsaved"] = "Prețuri salvate.",
	["shopsaved"] = "Magazin de suplimente salvat.",
	["sellnote"] = "Primești %d%% din cât valorează sala, plus tot ce a mai rămas în casă.",

	["needname"] = "Sala are nevoie de un nume.",
	["needentry"] = "Sala are nevoie de un punct de intrare.",
	["machinelimit"] = "Sala e plină. %s aparat(e) nu au fost salvate -- limita e %s.",
	["gymsaved"] = "%s a fost salvată.",
	["gymremoved"] = "%s a fost ștearsă.",
	["keyselect"] = "Alege poziția",
	["keyplace"] = "Pune-l aici",
	["keymove"] = "Mută punctul",
	["keyrotate"] = "Rotește",
	["keyheight"] = "Sus/jos",
	["keycancel"] = "Anulează",
	["keygizmomode"] = "Mută sau rotește",
	["keyspacelocal"] = "Axele obiectului",
	["keyspaceworld"] = "Axele lumii",
	["keyplacemode"] = "Gizmo sau vizare",
	["keyendpreview"] = "Înapoi la creator",
	["pointentry"] = "Punct de intrare",
	["pointmanagment"] = "Punct de administrare",
	["pointstore"] = "Punct magazin de suplimente",
	["pointped"] = "Ped de recepție",
	["nopermission"] = "Nu ai voie să faci asta.",
	["exercisetoosoon"] = "Trage-ți întâi sufletul.",
	["statsloading"] = "O secundă, încă îți caut fișa de antrenament.",

	-- Antrenament pe jos, vezi Config.AnywhereExercises.
	["alreadytraining"] = "Deja te antrenezi.",
	["anywhereoff"] = "Antrenamentul pe jos e oprit aici.",
	["anywhereonlygym"] = "Trebuie să fii într-o sală ca să te antrenezi aici.",
	["anywherenotready"] = "Stai întâi nemișcat pe sol.",
	["anywhereunknown"] = "Nu poți face %s pe jos.",
	["anywherelist"] = "Pe jos poți face: %s",
	["anywherehow"] = "Folosește /%s <exercițiu>",
	["gymworkoutkey"] = "Antrenează-te pe jos",
	["placingcancelled"] = "Plasare anulată.",
	["previewing"] = "Te uiți prin sală",
	["pedmodelbad"] = "Pedul %s nu se încarcă pe serverul ăsta, folosesc %s în loc.",
	["placemachinesub"] = "F comută între gizmo și vizare. Numerele pot fi mereu scrise.",
	["energytootired"] = "Ești prea terminat ca să te antrenezi. Mai lasă-i timp.",
	["cardfailed"] = "Ceva n-a mers la deschidere. Ai coborât de pe aparat, mai încearcă.",
	["statdecay"] = "N-ai mai antrenat %s de ceva vreme. Nivelul %s scade la %s.",
	["activityxp"] = "%s, +%s xp.",

	["cameraskey"] = "Schimbă camera în antrenament",
	["camgame"] = "Camera ta",
	["camfront"] = "Din față",
	["camside"] = "Din lateral",
	["camclose"] = "Prim-plan",
	["camlow"] = "Unghi de jos",
	["camtop"] = "De sus",
	["camhead"] = "Peste cap",
	["camsled"] = "De-a lungul saniei",
	["cambar"] = "Pe bară",
	["camfeet"] = "Pe tălpi",
	["camhigh"] = "Unghi înalt",
	["camwide"] = "Cadru larg",
	["camback"] = "Din spate",
	["camlegs"] = "Pe picioare",
	["camrail"] = "De-a lungul șinei",
	["camshoulder"] = "Peste umăr",
	["camface"] = "Față în față",
	["energyback"] = "Asta ajută, ți-a revenit ceva energie.",

	["supplementon"] = "%s. Se simte.",
	["supplementoff"] = "%s nu mai are efect.",
	["supplementcrash"] = "%s își pierde efectul și te trage după el.",
	["supplementmax"] = "Ți-a ajuns deocamdată. Lasă întâi să treacă ceva.",
	["supplementnotraining"] = "Merită luat doar pe aparat.",
	["supplementcarried"] = "Salvat. %s te ridica in momentul in care ramai fara.",
	["supplementfull"] = "Încă nu ești destul de obosit pentru asta.",

	["specaddress"] = "Adresă",
	["specmachines"] = "Aparate",
	["specpasses"] = "Abonamente active",
	["specbalance"] = "În casă",
	["specstore"] = "Magazin de suplimente",
	["yes"] = "Da",
	["no"] = "Nu",
}
