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
-- TURKISH
--
-- Her dil icin bir dosya ve hepsi ayni anahtarlari tutar. Kaynak dosyanin geri dondugu dil budur:
-- baska bir dilde eksik olan bir anahtar hicbir sey gostermek yerine buradan okunur, yani geride
-- kalmis bir ceviri yine de calisan bir ceviridir.
--
-- config.lua icindeki Config.Language hangisinin kullanilacagini secer. Oradaki isim asagidaki isimdir.
--
-- Arayuzun kendi kopyalari html/languages/<code>.json icinde durur -- ayni on sekiz dil, ve kaynak
-- baslarken arayuze hangisini cizecegini soyler.
--
-- KENDI DILINI EKLEMEK
--   1. bu dosyayi language/<code>.lua olarak kopyala
--   2. Language satirindaki ismi Config.Language icine yazacagin sey ile degistir
--   3. her satirin sag tarafini cevir, baska hicbir seyi degistirme
--
-- Ceviriden sag cikmasi gerekenler, her dilde:
--   %s ve %d           kaynak tarafindan doldurulur -- bir isim, bir sayi. Koru, sirasini koru.
--   <span ...> </span> uyari yazisindaki tus kapagi. Etrafini cevir, icinden gecme.
--   ~INPUT_CONTEXT~    oyun oyuncunun kendi tusunu buraya cizer.
--   ~b~ ve ~s~         oyunun kendi renk kodlari.
--   .. Config.Keys ..  metin degil, Lua. O parcalari oldugu gibi birak.
-- ------------------------------------------------------------------------------------------------

Language = Language or {}

Language["Turkish"] = {
	["gym"] = "Spor Salonu",
	["machine"] = "Makineyi Kullan",
	["exercise"] = "Egzersiz",
	["stopexercise"] = "Egzersizi Bırak",
	["pressformachine-normal"] = "Makineyi kullanmak için <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> tuşuna bas",
	["pressformachine-3d"] = "Makineyi kullanmak için ["..Config.Keys.machineuse.."] tuşuna bas",
	["pressformachine-classic"] = "Makineyi kullanmak için ~INPUT_CONTEXT~ tuşuna bas",
	["pressformachine-float"] = "Makineyi kullanmak için ~b~["..Config.Keys.machineuse.."]~s~ tuşuna bas",
	-- Etkilesim stili 5. -prompt satiri tussuz cumledir: tus kendi kapaginda cizilir, boylece tus
	-- degistirildiginde yazi kaymaz. -prompticon istege baglidir ve bilerek bostur -- her uyaride
	-- bir ikon gurultu olur. Birine bir Font Awesome ismi yaz ("fa-dumbbell", "fa-door-open") ve
	-- sadece o uyari kucuk bir ikon alsin, geri kalani temiz kalsin.
	["pressformachine-prompt"] = "Makineyi kullan",
	["pressformachine-prompticon"] = "",
	["machinetaken"] = "Bu makine şu an kullanılıyor.",
	["machinetoofar"] = "Makineden çok uzaktasın.",
	["wait"] = "Biraz beklemen gerek.",
	["statlevelup"] = "%s artık %d. seviyede.",
	["tootired"] = "Antrenmana devam edemeyecek kadar yorgunsun.",
	["notraining"] = "Bu sadece antrenman yaparken işine yarar.",
	["exercisedone"] = "İyi iş, seans tamamen bitti.",

	["gymuse"] = "Salon Noktasını Kullan",
	["pressforentry"] = "Salonu açmak için <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> tuşuna bas",
	["pressforentry-normal"] = "Salonu açmak için <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> tuşuna bas",
	["pressforentry-3d"] = "Salonu açmak için ["..Config.Keys.machineuse.."] tuşuna bas",
	["pressforentry-classic"] = "Salonu açmak için ~INPUT_CONTEXT~ tuşuna bas",
	["pressforentry-float"] = "Salonu açmak için ~b~["..Config.Keys.machineuse.."]~s~ tuşuna bas",
	["pressforentry-prompt"] = "Salonu aç",
	["pressforentry-prompticon"] = "",
	["pressforbuy-normal"] = "Bu salona göz atmak için <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> tuşuna bas",
	["pressforbuy-3d"] = "Bu salona göz atmak için ["..Config.Keys.machineuse.."] tuşuna bas",
	["pressforbuy-classic"] = "Bu salona göz atmak için ~INPUT_CONTEXT~ tuşuna bas",
	["pressforbuy-float"] = "Bu salona göz atmak için ~b~["..Config.Keys.machineuse.."]~s~ tuşuna bas",
	["pressforbuy-prompt"] = "Bu salona göz at",
	["pressforbuy-prompticon"] = "",
	["pressformanagment-normal"] = "Salonu yönetmek için <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> tuşuna bas",
	["pressformanagment-3d"] = "Salonu yönetmek için ["..Config.Keys.machineuse.."] tuşuna bas",
	["pressformanagment-classic"] = "Salonu yönetmek için ~INPUT_CONTEXT~ tuşuna bas",
	["pressformanagment-float"] = "Salonu yönetmek için ~b~["..Config.Keys.machineuse.."]~s~ tuşuna bas",
	["pressformanagment-prompt"] = "Salonu yönet",
	["pressformanagment-prompticon"] = "",
	["pressforstore-normal"] = "Supplement mağazasını açmak için <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> tuşuna bas",
	["pressforstore-3d"] = "Supplement mağazasını açmak için ["..Config.Keys.machineuse.."] tuşuna bas",
	["pressforstore-classic"] = "Supplement mağazasını açmak için ~INPUT_CONTEXT~ tuşuna bas",
	["pressforstore-float"] = "Supplement mağazasını açmak için ~b~["..Config.Keys.machineuse.."]~s~ tuşuna bas",
	["pressforstore-prompt"] = "Supplement mağazası",
	["pressforstore-prompticon"] = "",

	["accessowner"] = "Senin salonun",
	["accessownertext"] = "istediğin zaman çalış",
	["accessfree"] = "Ücretsiz salon",
	["accessfreetext"] = "burada ödeme yok",
	["accesspass"] = "%d günlük üyelik",
	["accesspasstext"] = "%d gün kaldı",
	["accessentry"] = "Tek giriş",
	["accessentrytext"] = "%d / %d dakika kaldı",

	["gymclosed"] = "Bu salon şu an kapalı.",
	["noaccess"] = "Burada çalışmadan önce girişini ödemen gerek.",
	["notwhitelisted"] = "Bu salon sana açık değil.",
	["nomoney"] = "Buna paran yetmiyor.",
	["noroom"] = "Bunu taşıyamazsın.",
	["notforsale"] = "Bu salon satılık değil.",
	["notowner"] = "Bu salonun sahibi değilsin.",
	["nopassitem"] = "Üstünde salon üyeliği yok.",
	["passnothere"] = "Bu üyeliğin ait olduğu salonun önünde durman gerek.",
	["nothingtowithdraw"] = "Çekilecek bir şey yok.",
	["playergone"] = "O oyuncu artık yanında değil.",
	["nocreator"] = "Salon oluşturucuyu kullanma iznin yok. Sebebi sunucu konsolunda yazıyor.",
	["noaction"] = "Salon oluşturucuda bunu yapamazsın.",
	["noownertoremove"] = "Bu salonun sahibi yok.",
	["ownerremoved"] = "%s tekrar satışta, sahibi %s idi.",

	["boughtentry"] = "%d dakikalık antrenman için ödeme yaptın.",
	["boughtpass"] = "%d günlük üyelik aldın.",
	["boughtitem"] = "%dx %s satın aldın.",
	["boughtgym"] = "Salon artık senin.",
	["usedpass"] = "Üyeliğin %d gün daha aktif.",
	["withdrew"] = "Salondan $%d çektin.",
	["transferred"] = "Salon artık %s adlı oyuncunun.",
	["gotgym"] = "Bu salonun yeni sahibi sensin.",
	["soldgym"] = "Salonu $%d karşılığında sattın.",
	["pricingsaved"] = "Fiyatlar kaydedildi.",
	["shopsaved"] = "Supplement mağazası kaydedildi.",
	["sellnote"] = "Salonun değerinin %d%% kadarını, artı kasada ne kaldıysa onu alırsın.",

	["needname"] = "Salonun bir isme ihtiyacı var.",
	["needentry"] = "Salonun bir giriş noktasına ihtiyacı var.",
	["machinelimit"] = "Bu salon dolu. %s makine kaydedilmedi -- limit %s.",
	["gymsaved"] = "%s kaydedildi.",
	["gymremoved"] = "%s kaldırıldı.",
	["keyselect"] = "Konum seç",
	["keyplace"] = "Buraya koy",
	["keymove"] = "Noktayı taşı",
	["keyrotate"] = "Döndür",
	["keyheight"] = "Yukarı/aşağı taşı",
	["keycancel"] = "İptal",
	["keygizmomode"] = "Taşı veya döndür",
	["keyspacelocal"] = "Nesne eksenleri",
	["keyspaceworld"] = "Dünya eksenleri",
	["keyplacemode"] = "Gizmo veya nişan al",
	["keyendpreview"] = "Oluşturucuya dön",
	["pointentry"] = "Salon Giriş Noktası",
	["pointmanagment"] = "Salon Yönetim Noktası",
	["pointstore"] = "Supplement Mağaza Noktası",
	["pointped"] = "Resepsiyon Pedi",
	["nopermission"] = "Bunu yapma iznin yok.",
	["exercisetoosoon"] = "Önce bir nefeslen.",
	["statsloading"] = "Bir saniye, antrenman kaydın hâlâ getiriliyor.",

	-- Salonun icinde serbest antrenman, bkz. Config.AnywhereExercises.
	["alreadytraining"] = "Zaten antrenman yapıyorsun.",
	["anywhereoff"] = "Burada yerde antrenman kapalı.",
	["anywhereonlygym"] = "Burada çalışmak için salonun içinde olman gerek.",
	["anywherenotready"] = "Önce yere sağlam bas ve sabit dur.",
	["anywhereunknown"] = "Yerde %s yapamazsın.",
	["anywherelist"] = "Yerde şunları yapabilirsin: %s",
	["anywherehow"] = "Kullanımı: /%s <egzersiz>",
	["gymworkoutkey"] = "Yerde antrenman yap",
	["placingcancelled"] = "Yerleştirme iptal edildi.",
	["previewing"] = "Salona göz atılıyor",
	["pedmodelbad"] = "%s pedi bu sunucuda yüklenmiyor, yerine %s kullanılıyor.",
	["placemachinesub"] = "F, gizmo ile nişan alma arasında geçer. Sayıları her zaman yazabilirsin.",
	["energytootired"] = "Antrenman için çok yorgunsun. Biraz zaman ver.",
	["cardfailed"] = "Bunu açarken bir şeyler ters gitti. Makineden indin, tekrar dene.",
	["statdecay"] = "Bir süredir %s çalışmadın. Seviye %s, %s oldu.",
	["activityxp"] = "%s, +%s xp.",

	["cameraskey"] = "Antrenmanda kamera değiştir",
	["camgame"] = "Kendi kameran",
	["camfront"] = "Önden",
	["camside"] = "Yandan",
	["camclose"] = "Yakın çekim",
	["camlow"] = "Alçak açı",
	["camtop"] = "Yukarıdan",
	["camhead"] = "Baş üstünden",
	["camsled"] = "Kızak boyunca",
	["cambar"] = "Barda",
	["camfeet"] = "Ayaklarda",
	["camhigh"] = "Yüksek açı",
	["camwide"] = "Geniş açı",
	["camback"] = "Arkadan",
	["camlegs"] = "Bacaklarda",
	["camrail"] = "Ray boyunca",
	["camshoulder"] = "Omuz üstünden",
	["camface"] = "Yüzden",
	["energyback"] = "İyi geldi, enerjin biraz toplandı.",

	["supplementon"] = "%s. Etkisini hissediyorsun.",
	["supplementoff"] = "%s etkisi geçti.",
	["supplementcrash"] = "%s etkisi geçiyor ve seni de aşağı çekiyor.",
	["supplementmax"] = "Şimdilik bu kadar yeter. Önce birinin etkisi geçsin.",
	["supplementnotraining"] = "Bunu almak sadece makinedeyken işe yarar.",
	["supplementcarried"] = "Saklandi. %s tukendigin anda seni ayaga kaldirir.",
	["supplementfull"] = "Bunun için henüz yeterince yorgun değilsin.",

	["specaddress"] = "Adres",
	["specmachines"] = "Makineler",
	["specpasses"] = "Aktif üyelikler",
	["specbalance"] = "Kasada",
	["specstore"] = "Supplement mağazası",
	["yes"] = "Evet",
	["no"] = "Hayır",
}
