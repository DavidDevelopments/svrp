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
-- POLSKI
--
-- Jeden plik na język, a każdy z nich trzyma te same klucze. Ten jest tym, do którego zasób wraca:
-- klucz, którego brakuje w innym języku, czytany jest stąd, zamiast pokazać się jako pustka, więc
-- tłumaczenie, które jest w tyle, i tak jest działającym tłumaczeniem.
--
-- Config.Language w config.lua wybiera, który z nich jest używany. Nazwa tam to nazwa poniżej.
--
-- Interfejs ma własne kopie w html/languages/<kod>.json -- te same osiemnaście języków, a zasób
-- mówi interfejsowi, który z nich narysować przy starcie.
--
-- DODAWANIE WŁASNEGO
--   1. skopiuj ten plik do language/<kod>.lua
--   2. zmień nazwę w linii Language na tę, którą chcesz wpisać w Config.Language
--   3. przetłumacz prawą stronę każdej linii i nic więcej
--
-- Co musi przetrwać tłumaczenie, w każdym języku:
--   %s i %d            wypełniane przez zasób -- imię, liczba. Zostaw je, zostaw ich kolejność.
--   <span ...> </span> klawisz w podpowiedzi. Tłumacz wokół niego, nie przez niego.
--   ~INPUT_CONTEXT~    gra rysuje tu klawisz samego gracza.
--   ~b~ i ~s~          własne kody kolorów gry.
--   .. Config.Keys ..  to Lua, nie tekst. Zostaw te kawałki dokładnie takimi, jakie są.
-- ------------------------------------------------------------------------------------------------

Language = Language or {}

Language["Polish"] = {
	["gym"] = "Siłownia",
	["machine"] = "Użyj maszyny",
	["exercise"] = "Ćwicz",
	["stopexercise"] = "Przerwij ćwiczenie",
	["pressformachine-normal"] = "Naciśnij <span id='infobindcolor'>"..Config.Keys.machineuse.."</span>, aby użyć maszyny",
	["pressformachine-3d"] = "Naciśnij ["..Config.Keys.machineuse.."], aby użyć maszyny",
	["pressformachine-classic"] = "Naciśnij ~INPUT_CONTEXT~, aby użyć maszyny",
	["pressformachine-float"] = "Naciśnij ~b~["..Config.Keys.machineuse.."]~s~, aby użyć maszyny",
	-- Styl interakcji 5. Linia -prompt to samo zdanie, bez klawisza: klawisz rysowany jest jako
	-- osobny kafelek, więc zmiana bindu nigdy nie przesuwa tekstu. -prompticon jest opcjonalna i
	-- celowo pusta -- ikona przy każdej podpowiedzi to szum. Wpisz w jedną nazwę z Font Awesome
	-- ("fa-dumbbell", "fa-door-open"), a ta podpowiedź dostanie małą ikonę, reszta zostanie czysta.
	["pressformachine-prompt"] = "Użyj maszyny",
	["pressformachine-prompticon"] = "",
	["machinetaken"] = "Ta maszyna jest już zajęta.",
	["machinetoofar"] = "Jesteś za daleko od maszyny.",
	["wait"] = "Musisz chwilę poczekać.",
	["statlevelup"] = "%s ma teraz poziom %d.",
	["tootired"] = "Jesteś zbyt zmęczony, żeby dalej trenować.",
	["notraining"] = "To ma sens tylko wtedy, gdy trenujesz.",
	["exercisedone"] = "Dobra robota, cały trening zaliczony.",

	["gymuse"] = "Użyj punktu siłowni",
	["pressforentry"] = "Naciśnij <span id='infobindcolor'>"..Config.Keys.machineuse.."</span>, aby wejść na siłownię",
	["pressforentry-normal"] = "Naciśnij <span id='infobindcolor'>"..Config.Keys.machineuse.."</span>, aby wejść na siłownię",
	["pressforentry-3d"] = "Naciśnij ["..Config.Keys.machineuse.."], aby wejść na siłownię",
	["pressforentry-classic"] = "Naciśnij ~INPUT_CONTEXT~, aby wejść na siłownię",
	["pressforentry-float"] = "Naciśnij ~b~["..Config.Keys.machineuse.."]~s~, aby wejść na siłownię",
	["pressforentry-prompt"] = "Wejdź na siłownię",
	["pressforentry-prompticon"] = "",
	["pressforbuy-normal"] = "Naciśnij <span id='infobindcolor'>"..Config.Keys.machineuse.."</span>, aby obejrzeć tę siłownię",
	["pressforbuy-3d"] = "Naciśnij ["..Config.Keys.machineuse.."], aby obejrzeć tę siłownię",
	["pressforbuy-classic"] = "Naciśnij ~INPUT_CONTEXT~, aby obejrzeć tę siłownię",
	["pressforbuy-float"] = "Naciśnij ~b~["..Config.Keys.machineuse.."]~s~, aby obejrzeć tę siłownię",
	["pressforbuy-prompt"] = "Obejrzyj tę siłownię",
	["pressforbuy-prompticon"] = "",
	["pressformanagment-normal"] = "Naciśnij <span id='infobindcolor'>"..Config.Keys.machineuse.."</span>, aby zarządzać siłownią",
	["pressformanagment-3d"] = "Naciśnij ["..Config.Keys.machineuse.."], aby zarządzać siłownią",
	["pressformanagment-classic"] = "Naciśnij ~INPUT_CONTEXT~, aby zarządzać siłownią",
	["pressformanagment-float"] = "Naciśnij ~b~["..Config.Keys.machineuse.."]~s~, aby zarządzać siłownią",
	["pressformanagment-prompt"] = "Zarządzaj siłownią",
	["pressformanagment-prompticon"] = "",
	["pressforstore-normal"] = "Naciśnij <span id='infobindcolor'>"..Config.Keys.machineuse.."</span>, aby otworzyć sklep z suplementami",
	["pressforstore-3d"] = "Naciśnij ["..Config.Keys.machineuse.."], aby otworzyć sklep z suplementami",
	["pressforstore-classic"] = "Naciśnij ~INPUT_CONTEXT~, aby otworzyć sklep z suplementami",
	["pressforstore-float"] = "Naciśnij ~b~["..Config.Keys.machineuse.."]~s~, aby otworzyć sklep z suplementami",
	["pressforstore-prompt"] = "Sklep z suplementami",
	["pressforstore-prompticon"] = "",

	["accessowner"] = "Twoja siłownia",
	["accessownertext"] = "trenuj, kiedy chcesz",
	["accessfree"] = "Darmowa siłownia",
	["accessfreetext"] = "tu nic nie płacisz",
	["accesspass"] = "Karnet na %d dni",
	["accesspasstext"] = "zostało %d dni",
	["accessentry"] = "Wejście jednorazowe",
	["accessentrytext"] = "zostało %d z %d minut",

	["gymclosed"] = "Ta siłownia jest teraz zamknięta.",
	["noaccess"] = "Najpierw opłać wejście, potem potrenujesz.",
	["notwhitelisted"] = "Ta siłownia nie jest dla ciebie otwarta.",
	["nomoney"] = "Nie stać cię na to.",
	["noroom"] = "Nie masz na to miejsca.",
	["notforsale"] = "Ta siłownia nie jest na sprzedaż.",
	["notowner"] = "Ta siłownia nie należy do ciebie.",
	["nopassitem"] = "Nie masz przy sobie karnetu.",
	["passnothere"] = "Musisz stać przy siłowni, do której należy ten karnet.",
	["nothingtowithdraw"] = "Nie ma czego wypłacić.",
	["playergone"] = "Tego gracza już przy tobie nie ma.",
	["nocreator"] = "Nie masz dostępu do kreatora siłowni. Powód jest w konsoli serwera.",
	["noaction"] = "Nie możesz tego zrobić w kreatorze siłowni.",
	["noownertoremove"] = "Ta siłownia nie ma właściciela.",
	["ownerremoved"] = "%s wraca na rynek, właścicielem był %s.",

	["boughtentry"] = "Opłaciłeś %d minut(y) treningu.",
	["boughtpass"] = "Kupiłeś karnet na %d dni.",
	["boughtitem"] = "Kupiłeś %dx %s.",
	["boughtgym"] = "Siłownia jest teraz twoja.",
	["usedpass"] = "Twój karnet jest aktywny jeszcze przez %d dni.",
	["withdrew"] = "Wypłaciłeś $%d z siłowni.",
	["transferred"] = "Siłownia należy teraz do %s.",
	["gotgym"] = "Jesteś nowym właścicielem tej siłowni.",
	["soldgym"] = "Sprzedałeś siłownię za $%d.",
	["pricingsaved"] = "Cennik zapisany.",
	["shopsaved"] = "Sklep z suplementami zapisany.",
	["sellnote"] = "Dostajesz %d%% wartości siłowni plus to, co zostało w kasie.",

	["needname"] = "Siłownia potrzebuje nazwy.",
	["needentry"] = "Siłownia potrzebuje punktu wejścia.",
	["machinelimit"] = "Ta siłownia jest pełna. Nie zapisano %s maszyn(y) -- limit to %s.",
	["gymsaved"] = "Zapisano %s.",
	["gymremoved"] = "Usunięto %s.",
	["keyselect"] = "Wybierz pozycję",
	["keyplace"] = "Postaw tutaj",
	["keymove"] = "Przesuń punkt",
	["keyrotate"] = "Obróć",
	["keyheight"] = "Góra/dół",
	["keycancel"] = "Anuluj",
	["keygizmomode"] = "Przesuwaj lub obracaj",
	["keyspacelocal"] = "Osie obiektu",
	["keyspaceworld"] = "Osie świata",
	["keyplacemode"] = "Gizmo lub celowanie",
	["keyendpreview"] = "Wróć do kreatora",
	["pointentry"] = "Punkt wejścia na siłownię",
	["pointmanagment"] = "Punkt zarządzania siłownią",
	["pointstore"] = "Punkt sklepu z suplementami",
	["pointped"] = "Ped recepcji",
	["nopermission"] = "Nie możesz tego zrobić.",
	["exercisetoosoon"] = "Najpierw złap oddech.",
	["statsloading"] = "Chwila, szukam jeszcze twojej karty treningowej.",

	-- Trening bez maszyny, zobacz Config.AnywhereExercises.
	["alreadytraining"] = "Już trenujesz.",
	["anywhereoff"] = "Trening bez maszyny jest tu wyłączony.",
	["anywhereonlygym"] = "Musisz być na siłowni, żeby tu trenować.",
	["anywherenotready"] = "Najpierw stań spokojnie na ziemi.",
	["anywhereunknown"] = "Nie zrobisz %s bez maszyny.",
	["anywherelist"] = "Bez maszyny możesz robić: %s",
	["anywherehow"] = "Użyj /%s <ćwiczenie>",
	["gymworkoutkey"] = "Trenuj bez maszyny",
	["placingcancelled"] = "Stawianie anulowane.",
	["previewing"] = "Rozglądasz się po siłowni",
	["pedmodelbad"] = "Ped %s nie wczyta się na tym serwerze, używam %s.",
	["placemachinesub"] = "F przełącza gizmo i celowanie. Liczby zawsze można wpisać.",
	["energytootired"] = "Jesteś zbyt wykończony, żeby trenować. Daj sobie chwilę.",
	["cardfailed"] = "Coś poszło nie tak przy otwieraniu. Zszedłeś z maszyny, spróbuj jeszcze raz.",
	["statdecay"] = "Dawno nie trenowałeś %s. Poziom %s spada do %s.",
	["activityxp"] = "%s, +%s xp.",

	["cameraskey"] = "Zmień kamerę podczas treningu",
	["camgame"] = "Twoja kamera",
	["camfront"] = "Z przodu",
	["camside"] = "Z boku",
	["camclose"] = "Zbliżenie",
	["camlow"] = "Z dołu",
	["camtop"] = "Z góry",
	["camhead"] = "Nad głową",
	["camsled"] = "Wzdłuż wózka",
	["cambar"] = "Na gryfie",
	["camfeet"] = "Na stopach",
	["camhigh"] = "Wysoki kąt",
	["camwide"] = "Szeroki kadr",
	["camback"] = "Od tyłu",
	["camlegs"] = "Na nogach",
	["camrail"] = "Wzdłuż prowadnicy",
	["camshoulder"] = "Zza ramienia",
	["camface"] = "Na twarz",
	["energyback"] = "To pomaga, wróciło ci trochę energii.",

	["supplementon"] = "%s. Czujesz to.",
	["supplementoff"] = "%s przestało działać.",
	["supplementcrash"] = "%s przestaje działać i ścina cię z nóg.",
	["supplementmax"] = "Na razie wystarczy. Poczekaj, aż coś przestanie działać.",
	["supplementnotraining"] = "To warto brać tylko na maszynie.",
	["supplementcarried"] = "Zapisane. %s postawi cię na nogi, gdy padniesz.",
	["supplementfull"] = "Nie jesteś jeszcze na tyle zmęczony.",

	["specaddress"] = "Adres",
	["specmachines"] = "Maszyny",
	["specpasses"] = "Aktywne karnety",
	["specbalance"] = "W kasie",
	["specstore"] = "Sklep z suplementami",
	["yes"] = "Tak",
	["no"] = "Nie",
}
