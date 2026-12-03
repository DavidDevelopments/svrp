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
-- HUNGARIAN / MAGYAR
--
-- Nyelvenként egy fájl, és mindegyikben ugyanazok a kulcsok vannak. Ez az, amire a resource
-- visszaesik: egy másik nyelvből hiányzó kulcsot innen olvassa ki, ahelyett hogy egyáltalán
-- semmi nem jelenne meg -- így egy lemaradt fordítás is működő fordítás marad.
--
-- A config.lua-ban a Config.Language választja ki, melyik legyen. Az ottani név az alábbi név.
--
-- A felületnek saját másolatai vannak a html/languages/<code>.json alatt -- ugyanaz a tizennyolc
-- nyelv, és a resource induláskor megmondja a felületnek, melyiket rajzolja.
--
-- SAJÁT HOZZÁADÁSA
--   1. másold ezt a fájlt a language/<code>.lua útvonalra
--   2. írd át a Language sorban a nevet arra, amit a Config.Language-be írsz
--   3. fordítsd le minden sor jobb oldalát és semmi mást
--
-- Amit a fordításnak túl kell élnie, bármilyen nyelven:
--   %s és %d           a resource tölti ki -- egy név, egy szám. Hagyd bent, a sorrendjükkel együtt.
--   <span ...> </span> a billentyű a promptban. Körülötte fordíts, ne rajta keresztül.
--   ~INPUT_CONTEXT~    ide a játék rajzolja a játékos saját billentyűjét.
--   ~b~ és ~s~         a játék saját színkódjai.
--   .. Config.Keys ..  Lua, nem szöveg. Ezeket a darabokat hagyd pontosan úgy, ahogy vannak.
-- ------------------------------------------------------------------------------------------------

Language = Language or {}

Language["Hungarian"] = {
	["gym"] = "Edzőterem",
	["machine"] = "Gép használata",
	["exercise"] = "Gyakorlat",
	["stopexercise"] = "Gyakorlat vége",
	["pressformachine-normal"] = "Nyomd meg a <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> gombot a gép használatához",
	["pressformachine-3d"] = "Nyomd meg a ["..Config.Keys.machineuse.."] gombot a gép használatához",
	["pressformachine-classic"] = "Nyomd meg a ~INPUT_CONTEXT~ gombot a gép használatához",
	["pressformachine-float"] = "Nyomd meg a ~b~["..Config.Keys.machineuse.."]~s~ gombot a gép használatához",
	-- 5. interakciós stílus. A -prompt sor a mondat, billentyű nélkül: a billentyű saját kupakként
	-- jelenik meg, így az átkötése sosem tolja el a szöveget. A -prompticon opcionális, és szándékosan
	-- üres -- minden prompton ikon már csak zaj. Írj be egy Font Awesome nevet az egyikbe
	-- ("fa-dumbbell", "fa-door-open") és az a prompt kap egy kis ikont, a többi tiszta marad.
	["pressformachine-prompt"] = "Gép használata",
	["pressformachine-prompticon"] = "",
	["machinetaken"] = "Ezt a gépet már használják.",
	["machinetoofar"] = "Túl messze vagy a géptől.",
	["wait"] = "Várnod kell egy pillanatot.",
	["statlevelup"] = "A %s szinted mostantól %d.",
	["tootired"] = "Túl fáradt vagy, nem bírod tovább.",
	["notraining"] = "Ez csak edzés közben ér valamit.",
	["exercisedone"] = "Szép munka, ezzel megvan az egész edzés.",

	["gymuse"] = "Edzőterem pont használata",
	["pressforentry"] = "Nyomd meg a <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> gombot az edzőterem megnyitásához",
	["pressforentry-normal"] = "Nyomd meg a <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> gombot az edzőterem megnyitásához",
	["pressforentry-3d"] = "Nyomd meg a ["..Config.Keys.machineuse.."] gombot az edzőterem megnyitásához",
	["pressforentry-classic"] = "Nyomd meg a ~INPUT_CONTEXT~ gombot az edzőterem megnyitásához",
	["pressforentry-float"] = "Nyomd meg a ~b~["..Config.Keys.machineuse.."]~s~ gombot az edzőterem megnyitásához",
	["pressforentry-prompt"] = "Edzőterem megnyitása",
	["pressforentry-prompticon"] = "",
	["pressforbuy-normal"] = "Nyomd meg a <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> gombot az edzőterem megtekintéséhez",
	["pressforbuy-3d"] = "Nyomd meg a ["..Config.Keys.machineuse.."] gombot az edzőterem megtekintéséhez",
	["pressforbuy-classic"] = "Nyomd meg a ~INPUT_CONTEXT~ gombot az edzőterem megtekintéséhez",
	["pressforbuy-float"] = "Nyomd meg a ~b~["..Config.Keys.machineuse.."]~s~ gombot az edzőterem megtekintéséhez",
	["pressforbuy-prompt"] = "Edzőterem megtekintése",
	["pressforbuy-prompticon"] = "",
	["pressformanagment-normal"] = "Nyomd meg a <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> gombot az edzőterem kezeléséhez",
	["pressformanagment-3d"] = "Nyomd meg a ["..Config.Keys.machineuse.."] gombot az edzőterem kezeléséhez",
	["pressformanagment-classic"] = "Nyomd meg a ~INPUT_CONTEXT~ gombot az edzőterem kezeléséhez",
	["pressformanagment-float"] = "Nyomd meg a ~b~["..Config.Keys.machineuse.."]~s~ gombot az edzőterem kezeléséhez",
	["pressformanagment-prompt"] = "Edzőterem kezelése",
	["pressformanagment-prompticon"] = "",
	["pressforstore-normal"] = "Nyomd meg a <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> gombot a kiegészítő bolt megnyitásához",
	["pressforstore-3d"] = "Nyomd meg a ["..Config.Keys.machineuse.."] gombot a kiegészítő bolt megnyitásához",
	["pressforstore-classic"] = "Nyomd meg a ~INPUT_CONTEXT~ gombot a kiegészítő bolt megnyitásához",
	["pressforstore-float"] = "Nyomd meg a ~b~["..Config.Keys.machineuse.."]~s~ gombot a kiegészítő bolt megnyitásához",
	["pressforstore-prompt"] = "Kiegészítő bolt",
	["pressforstore-prompticon"] = "",

	["accessowner"] = "A te edzőtermed",
	["accessownertext"] = "edzel, amikor csak akarsz",
	["accessfree"] = "Ingyenes terem",
	["accessfreetext"] = "itt nem kell fizetni",
	["accesspass"] = "%d napos bérlet",
	["accesspasstext"] = "%d nap van hátra",
	["accessentry"] = "Egyszeri belépő",
	["accessentrytext"] = "%d / %d perc van hátra",

	["gymclosed"] = "Ez az edzőterem most zárva van.",
	["noaccess"] = "Fizetned kell a belépésért, mielőtt itt edzel.",
	["notwhitelisted"] = "Ez az edzőterem nincs nyitva előtted.",
	["nomoney"] = "Nincs rá elég pénzed.",
	["noroom"] = "Ezt nem tudod elvinni.",
	["notforsale"] = "Ez az edzőterem nem eladó.",
	["notowner"] = "Nem a tiéd ez az edzőterem.",
	["nopassitem"] = "Nincs nálad edzőtermi bérlet.",
	["passnothere"] = "Ahhoz az edzőteremhez kell állnod, amelyikhez a bérlet tartozik.",
	["nothingtowithdraw"] = "Nincs mit kivenni.",
	["playergone"] = "Az a játékos már nincs melletted.",
	["nocreator"] = "Nem használhatod az edzőterem-készítőt. A szerverkonzol megmondja, miért.",
	["noaction"] = "Ezt nem csinálhatod az edzőterem-készítőben.",
	["noownertoremove"] = "Ennek az edzőteremnek nincs tulajdonosa.",
	["ownerremoved"] = "%s újra eladó, eddig %s volt a tulajdonosa.",

	["boughtentry"] = "Kifizettél %d perc edzést.",
	["boughtpass"] = "Vettél egy %d napos bérletet.",
	["boughtitem"] = "Vettél %dx %s.",
	["boughtgym"] = "Az edzőterem mostantól a tiéd.",
	["usedpass"] = "A bérleted még %d napig aktív.",
	["withdrew"] = "Kivettél $%d-t az edzőteremből.",
	["transferred"] = "Az edzőterem mostantól %s tulajdona.",
	["gotgym"] = "Te vagy az edzőterem új tulajdonosa.",
	["soldgym"] = "Eladtad az edzőtermet $%d-ért.",
	["pricingsaved"] = "Árak mentve.",
	["shopsaved"] = "Kiegészítő bolt mentve.",
	["sellnote"] = "Az edzőterem értékének %d%%-át kapod meg, plusz azt, ami a kasszában maradt.",

	["needname"] = "Az edzőteremnek kell egy név.",
	["needentry"] = "Az edzőteremnek kell egy belépési pont.",
	["machinelimit"] = "Ez az edzőterem tele van. %s gép nem lett mentve -- a limit %s.",
	["gymsaved"] = "%s elmentve.",
	["gymremoved"] = "%s eltávolítva.",
	["keyselect"] = "Pozíció kijelölése",
	["keyplace"] = "Rakd le ide",
	["keymove"] = "Pont mozgatása",
	["keyrotate"] = "Forgatás",
	["keyheight"] = "Fel/le mozgatás",
	["keycancel"] = "Mégse",
	["keygizmomode"] = "Mozgatás vagy forgatás",
	["keyspacelocal"] = "Tárgy tengelyei",
	["keyspaceworld"] = "Világ tengelyei",
	["keyplacemode"] = "Gizmo vagy ránézés",
	["keyendpreview"] = "Vissza a készítőbe",
	["pointentry"] = "Belépési pont",
	["pointmanagment"] = "Kezelőpont",
	["pointstore"] = "Kiegészítő bolt pontja",
	["pointped"] = "Recepciós ped",
	["nopermission"] = "Ezt nem csinálhatod.",
	["exercisetoosoon"] = "Előbb kapj levegőt.",
	["statsloading"] = "Egy pillanat, még keresem az edzésadataidat.",

	-- Edzés a földön, lásd Config.AnywhereExercises.
	["alreadytraining"] = "Már edzel.",
	["anywhereoff"] = "Az edzés a földön itt ki van kapcsolva.",
	["anywhereonlygym"] = "Edzőteremben kell lenned, hogy itt eddz.",
	["anywherenotready"] = "Előbb állj meg a földön.",
	["anywhereunknown"] = "Ezt nem tudod a földön csinálni: %s",
	["anywherelist"] = "A földön ezeket tudod: %s",
	["anywherehow"] = "Használd: /%s <gyakorlat>",
	["gymworkoutkey"] = "Edzés a földön",
	["placingcancelled"] = "Lerakás megszakítva.",
	["previewing"] = "Körülnézés az edzőteremben",
	["pedmodelbad"] = "A %s ped nem tölt be ezen a szerveren, helyette %s lesz.",
	["placemachinesub"] = "Az F vált a gizmo és a ránézés között. Számokat mindig be tudsz írni.",
	["energytootired"] = "Túl kimerült vagy az edzéshez. Adj neki egy kis időt.",
	["cardfailed"] = "Valami elromlott a megnyitásnál. Leszálltál a gépről, próbáld újra.",
	["statdecay"] = "Egy ideje nem edzetted ezt: %s. %s szintről %s szintre esett.",
	["activityxp"] = "%s, +%s xp.",

	["cameraskey"] = "Kameraváltás edzés közben",
	["camgame"] = "Saját kamera",
	["camfront"] = "Szemből",
	["camside"] = "Oldalról",
	["camclose"] = "Közelről",
	["camlow"] = "Alulról",
	["camtop"] = "Felülről",
	["camhead"] = "Fej fölött",
	["camsled"] = "A szán mentén",
	["cambar"] = "A rúdon",
	["camfeet"] = "A lábfejen",
	["camhigh"] = "Magasból",
	["camwide"] = "Széles kép",
	["camback"] = "Hátulról",
	["camlegs"] = "A lábon",
	["camrail"] = "A sín mentén",
	["camshoulder"] = "Váll fölött",
	["camface"] = "Arcra",
	["energyback"] = "Ez segít, visszajött egy kis energiád.",

	["supplementon"] = "%s. Érzed is.",
	["supplementoff"] = "%s hatása elmúlt.",
	["supplementcrash"] = "A %s hatása múlik, és téged is magával visz.",
	["supplementmax"] = "Ennyi elég volt egyelőre. Előbb múljon el valami.",
	["supplementnotraining"] = "Ezt csak gépen érdemes bevenni.",
	["supplementcarried"] = "Elmentve. %s felhuz, amint kifogysz.",
	["supplementfull"] = "Még nem vagy elég fáradt ehhez.",

	["specaddress"] = "Cím",
	["specmachines"] = "Gépek",
	["specpasses"] = "Aktív bérletek",
	["specbalance"] = "A kasszában",
	["specstore"] = "Kiegészítő bolt",
	["yes"] = "Igen",
	["no"] = "Nem",
}
