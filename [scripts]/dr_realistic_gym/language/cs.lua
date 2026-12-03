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
-- CZECH / ČEŠTINA
--
-- Jeden soubor na jazyk a v každém z nich jsou úplně stejné klíče. Tenhle je ten, na který se
-- resource vrací zpátky: klíč, který v jiném jazyce chybí, se načte odsud, místo aby se neukázalo
-- vůbec nic -- takže i nedodělaný překlad je pořád funkční překlad.
--
-- Config.Language v config.lua vybírá, který se použije. Jméno tam je jméno níž.
--
-- Rozhraní má svoje vlastní kopie v html/languages/<code>.json -- stejných osmnáct jazyků,
-- a resource při startu rozhraní řekne, který má vykreslit.
--
-- PŘIDÁNÍ VLASTNÍHO
--   1. zkopíruj tenhle soubor do language/<code>.lua
--   2. změň jméno na řádku Language na to, co chceš psát do Config.Language
--   3. přelož pravou stranu každého řádku a nic jiného
--
-- Co musí překlad přežít, v jakémkoli jazyce:
--   %s a %d            doplňuje resource -- jméno, číslo. Nech je tam a nech jejich pořadí.
--   <span ...> </span> klávesa v promptu. Překládej kolem toho, ne skrz to.
--   ~INPUT_CONTEXT~    hra sem vykreslí hráčovu vlastní klávesu.
--   ~b~ a ~s~          barevné kódy hry.
--   .. Config.Keys ..  Lua, ne text. Tyhle kusy nech přesně tak, jak jsou.
-- ------------------------------------------------------------------------------------------------

Language = Language or {}

Language["Czech"] = {
	["gym"] = "Posilovna",
	["machine"] = "Použít stroj",
	["exercise"] = "Cvičit",
	["stopexercise"] = "Ukončit cvičení",
	["pressformachine-normal"] = "Stiskni <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> pro použití stroje",
	["pressformachine-3d"] = "Stiskni ["..Config.Keys.machineuse.."] pro použití stroje",
	["pressformachine-classic"] = "Stiskni ~INPUT_CONTEXT~ pro použití stroje",
	["pressformachine-float"] = "Stiskni ~b~["..Config.Keys.machineuse.."]~s~ pro použití stroje",
	-- Styl interakce 5. Řádek -prompt je věta bez klávesy: klávesa se kreslí jako vlastní čtvereček,
	-- takže její přemapování nikdy neposune text. Řádek -prompticon je nepovinný a je schválně
	-- prázdný -- ikona na každém promptu je jenom šum. Napiš do jednoho jméno z Font Awesome
	-- ("fa-dumbbell", "fa-door-open") a ten prompt dostane malou ikonu, zbytek zůstane čistý.
	["pressformachine-prompt"] = "Použít stroj",
	["pressformachine-prompticon"] = "",
	["machinetaken"] = "Tenhle stroj už někdo používá.",
	["machinetoofar"] = "Jsi moc daleko od stroje.",
	["wait"] = "Musíš chvíli počkat.",
	["statlevelup"] = "%s -- teď máš level %d.",
	["tootired"] = "Jsi moc unavený, abys trénoval dál.",
	["notraining"] = "Tohle má cenu jenom při tréninku.",
	["exercisedone"] = "Dobrá práce, celý trénink je za tebou.",

	["gymuse"] = "Otevřít posilovnu",
	["pressforentry"] = "Stiskni <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> pro otevření posilovny",
	["pressforentry-normal"] = "Stiskni <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> pro otevření posilovny",
	["pressforentry-3d"] = "Stiskni ["..Config.Keys.machineuse.."] pro otevření posilovny",
	["pressforentry-classic"] = "Stiskni ~INPUT_CONTEXT~ pro otevření posilovny",
	["pressforentry-float"] = "Stiskni ~b~["..Config.Keys.machineuse.."]~s~ pro otevření posilovny",
	["pressforentry-prompt"] = "Otevřít posilovnu",
	["pressforentry-prompticon"] = "",
	["pressforbuy-normal"] = "Stiskni <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> pro prohlídku posilovny",
	["pressforbuy-3d"] = "Stiskni ["..Config.Keys.machineuse.."] pro prohlídku posilovny",
	["pressforbuy-classic"] = "Stiskni ~INPUT_CONTEXT~ pro prohlídku posilovny",
	["pressforbuy-float"] = "Stiskni ~b~["..Config.Keys.machineuse.."]~s~ pro prohlídku posilovny",
	["pressforbuy-prompt"] = "Prohlédnout posilovnu",
	["pressforbuy-prompticon"] = "",
	["pressformanagment-normal"] = "Stiskni <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> pro správu posilovny",
	["pressformanagment-3d"] = "Stiskni ["..Config.Keys.machineuse.."] pro správu posilovny",
	["pressformanagment-classic"] = "Stiskni ~INPUT_CONTEXT~ pro správu posilovny",
	["pressformanagment-float"] = "Stiskni ~b~["..Config.Keys.machineuse.."]~s~ pro správu posilovny",
	["pressformanagment-prompt"] = "Spravovat posilovnu",
	["pressformanagment-prompticon"] = "",
	["pressforstore-normal"] = "Stiskni <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> pro otevření obchodu se suplementy",
	["pressforstore-3d"] = "Stiskni ["..Config.Keys.machineuse.."] pro otevření obchodu se suplementy",
	["pressforstore-classic"] = "Stiskni ~INPUT_CONTEXT~ pro otevření obchodu se suplementy",
	["pressforstore-float"] = "Stiskni ~b~["..Config.Keys.machineuse.."]~s~ pro otevření obchodu se suplementy",
	["pressforstore-prompt"] = "Obchod se suplementy",
	["pressforstore-prompticon"] = "",

	["accessowner"] = "Tvoje posilovna",
	["accessownertext"] = "trénuj, kdy se ti zachce",
	["accessfree"] = "Posilovna zdarma",
	["accessfreetext"] = "tady se za nic neplatí",
	["accesspass"] = "Permanentka na %d dní",
	["accesspasstext"] = "zbývá %d dní",
	["accessentry"] = "Jednorázový vstup",
	["accessentrytext"] = "zbývá %d z %d minut",

	["gymclosed"] = "Tahle posilovna má teď zavřeno.",
	["noaccess"] = "Nejdřív si musíš zaplatit vstup, pak můžeš trénovat.",
	["notwhitelisted"] = "Do téhle posilovny nemáš přístup.",
	["nomoney"] = "Na tohle nemáš peníze.",
	["noroom"] = "Tohle už neuneseš.",
	["notforsale"] = "Tahle posilovna není na prodej.",
	["notowner"] = "Tuhle posilovnu nevlastníš.",
	["nopassitem"] = "Nemáš u sebe žádnou permanentku.",
	["passnothere"] = "Musíš stát u posilovny, ke které permanentka patří.",
	["nothingtowithdraw"] = "Není co vybrat.",
	["playergone"] = "Ten hráč už vedle tebe není.",
	["nocreator"] = "Nemáš právo používat editor posiloven. Důvod najdeš v konzoli serveru.",
	["noaction"] = "Tohle v editoru posiloven dělat nemůžeš.",
	["noownertoremove"] = "Tahle posilovna nemá majitele.",
	["ownerremoved"] = "Posilovna %s je zpátky na trhu, vlastnil ji %s.",

	["boughtentry"] = "Zaplatil jsi %d minut tréninku.",
	["boughtpass"] = "Koupil jsi permanentku na %d dní.",
	["boughtitem"] = "Koupil jsi %dx %s.",
	["boughtgym"] = "Posilovna je teď tvoje.",
	["usedpass"] = "Permanentka ti platí ještě %d dní.",
	["withdrew"] = "Vybral jsi z posilovny $%d.",
	["transferred"] = "Posilovna teď patří hráči %s.",
	["gotgym"] = "Jsi nový majitel téhle posilovny.",
	["soldgym"] = "Prodal jsi posilovnu za $%d.",
	["pricingsaved"] = "Ceny uloženy.",
	["shopsaved"] = "Obchod se suplementy uložen.",
	["sellnote"] = "Dostaneš %d %% z ceny posilovny plus to, co zbylo v kase.",

	["needname"] = "Posilovna potřebuje název.",
	["needentry"] = "Posilovna potřebuje vstupní bod.",
	["machinelimit"] = "Tahle posilovna je plná. %s strojů se neuložilo -- limit je %s.",
	["gymsaved"] = "Posilovna %s byla uložena.",
	["gymremoved"] = "Posilovna %s byla smazána.",
	["keyselect"] = "Vybrat pozici",
	["keyplace"] = "Umístit sem",
	["keymove"] = "Posunout bod",
	["keyrotate"] = "Otočit",
	["keyheight"] = "Nahoru/dolů",
	["keycancel"] = "Zrušit",
	["keygizmomode"] = "Posun nebo otáčení",
	["keyspacelocal"] = "Osy objektu",
	["keyspaceworld"] = "Osy světa",
	["keyplacemode"] = "Gizmo nebo míření",
	["keyendpreview"] = "Zpět do editoru",
	["pointentry"] = "Vstupní bod posilovny",
	["pointmanagment"] = "Bod správy posilovny",
	["pointstore"] = "Bod obchodu se suplementy",
	["pointped"] = "Ped na recepci",
	["nopermission"] = "Na tohle nemáš oprávnění.",
	["exercisetoosoon"] = "Nejdřív popadni dech.",
	["statsloading"] = "Vteřinku, ještě hledám tvoje statistiky.",

	-- Cvičení bez stroje, viz Config.AnywhereExercises.
	["alreadytraining"] = "Už trénuješ.",
	["anywhereoff"] = "Cvičení bez stroje je tady vypnuté.",
	["anywhereonlygym"] = "Takhle můžeš cvičit jenom uvnitř posilovny.",
	["anywherenotready"] = "Nejdřív se postav na zem a nehýbej se.",
	["anywhereunknown"] = "%s bez stroje dělat nejde.",
	["anywherelist"] = "Bez stroje můžeš dělat: %s",
	["anywherehow"] = "Použij /%s <cvik>",
	["gymworkoutkey"] = "Cvičit bez stroje",
	["placingcancelled"] = "Umísťování zrušeno.",
	["previewing"] = "Prohlídka posilovny",
	["pedmodelbad"] = "Ped %s se na tomhle serveru nenačte, použije se %s.",
	["placemachinesub"] = "F přepíná mezi gizmem a mířením. Čísla jdou vždycky napsat ručně.",
	["energytootired"] = "Jsi moc vyřízený na trénink. Dej tomu chvíli.",
	["cardfailed"] = "Něco se při otevírání pokazilo. Jsi mimo stroj, zkus to znovu.",
	["statdecay"] = "Dlouho jsi netrénoval %s. Level %s klesl na %s.",
	["activityxp"] = "%s, +%s xp.",

	["cameraskey"] = "Přepnout kameru při tréninku",
	["camgame"] = "Vlastní kamera",
	["camfront"] = "Zepředu",
	["camside"] = "Ze strany",
	["camclose"] = "Zblízka",
	["camlow"] = "Zespodu",
	["camtop"] = "Shora",
	["camhead"] = "Nad hlavou",
	["camsled"] = "Podél saní",
	["cambar"] = "Na ose",
	["camfeet"] = "Na chodidlech",
	["camhigh"] = "Z výšky",
	["camwide"] = "Celkový záběr",
	["camback"] = "Zezadu",
	["camlegs"] = "Na nohou",
	["camrail"] = "Podél kolejnice",
	["camshoulder"] = "Přes rameno",
	["camface"] = "Do obličeje",
	["energyback"] = "To pomohlo, něco energie je zpátky.",

	["supplementon"] = "%s. Je to cítit.",
	["supplementoff"] = "%s -- účinek skončil.",
	["supplementcrash"] = "%s vyprchává a bere tě s sebou.",
	["supplementmax"] = "Zatím ti to stačilo. Nech něco vyprchat.",
	["supplementnotraining"] = "Tohle má cenu brát jenom na stroji.",
	["supplementcarried"] = "Uloženo. %s tě zvedne ve chvíli, kdy dojdeš.",
	["supplementfull"] = "Ještě nejsi dost unavený.",

	["specaddress"] = "Adresa",
	["specmachines"] = "Stroje",
	["specpasses"] = "Aktivní permanentky",
	["specbalance"] = "V kase",
	["specstore"] = "Obchod se suplementy",
	["yes"] = "Ano",
	["no"] = "Ne",
}
