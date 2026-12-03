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
-- THAI
--
-- One file per language, and every one of them holds the same keys. This is the one the resource
-- falls back to: a key missing from another language is read from here rather than showing up as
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

Language["Thai"] = {
	["gym"] = "ยิม",
	["machine"] = "ใช้เครื่อง",
	["exercise"] = "ออกกำลังกาย",
	["stopexercise"] = "หยุดออกกำลังกาย",
	["pressformachine-normal"] = "กด <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> เพื่อใช้เครื่อง",
	["pressformachine-3d"] = "กด ["..Config.Keys.machineuse.."] เพื่อใช้เครื่อง",
	["pressformachine-classic"] = "กด ~INPUT_CONTEXT~ เพื่อใช้เครื่อง",
	["pressformachine-float"] = "กด ~b~["..Config.Keys.machineuse.."]~s~ เพื่อใช้เครื่อง",
	-- Interaction style 5. The -prompt line is the sentence, without the key: the key is drawn as
	-- its own cap, so rebinding it never pushes the text around. The -prompticon is optional and
	-- empty on purpose -- an icon on every prompt is noise. Put a Font Awesome name in one
	-- ("fa-dumbbell", "fa-door-open") and that prompt gets a small icon, the rest stay clean.
	["pressformachine-prompt"] = "ใช้เครื่อง",
	["pressformachine-prompticon"] = "",
	["machinetaken"] = "เครื่องนี้มีคนใช้อยู่แล้ว",
	["machinetoofar"] = "คุณอยู่ไกลจากเครื่องเกินไป",
	["wait"] = "รอสักครู่ก่อน",
	["statlevelup"] = "%s ของคุณขึ้นเป็นเลเวล %d แล้ว",
	["tootired"] = "คุณเหนื่อยเกินกว่าจะเล่นต่อ",
	["notraining"] = "อันนี้ใช้ได้ตอนกำลังเล่นอยู่เท่านั้น",
	["exercisedone"] = "เยี่ยมมาก เล่นครบทั้งเซ็ตแล้ว",

	["gymuse"] = "ใช้จุดยิม",
	["pressforentry"] = "กด <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> เพื่อเปิดยิม",
	["pressforentry-normal"] = "กด <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> เพื่อเปิดยิม",
	["pressforentry-3d"] = "กด ["..Config.Keys.machineuse.."] เพื่อเปิดยิม",
	["pressforentry-classic"] = "กด ~INPUT_CONTEXT~ เพื่อเปิดยิม",
	["pressforentry-float"] = "กด ~b~["..Config.Keys.machineuse.."]~s~ เพื่อเปิดยิม",
	["pressforentry-prompt"] = "เปิดยิม",
	["pressforentry-prompticon"] = "",
	["pressforbuy-normal"] = "กด <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> เพื่อดูยิมนี้",
	["pressforbuy-3d"] = "กด ["..Config.Keys.machineuse.."] เพื่อดูยิมนี้",
	["pressforbuy-classic"] = "กด ~INPUT_CONTEXT~ เพื่อดูยิมนี้",
	["pressforbuy-float"] = "กด ~b~["..Config.Keys.machineuse.."]~s~ เพื่อดูยิมนี้",
	["pressforbuy-prompt"] = "ดูยิมนี้",
	["pressforbuy-prompticon"] = "",
	["pressformanagment-normal"] = "กด <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> เพื่อจัดการยิม",
	["pressformanagment-3d"] = "กด ["..Config.Keys.machineuse.."] เพื่อจัดการยิม",
	["pressformanagment-classic"] = "กด ~INPUT_CONTEXT~ เพื่อจัดการยิม",
	["pressformanagment-float"] = "กด ~b~["..Config.Keys.machineuse.."]~s~ เพื่อจัดการยิม",
	["pressformanagment-prompt"] = "จัดการยิม",
	["pressformanagment-prompticon"] = "",
	["pressforstore-normal"] = "กด <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> เพื่อเปิดร้านอาหารเสริม",
	["pressforstore-3d"] = "กด ["..Config.Keys.machineuse.."] เพื่อเปิดร้านอาหารเสริม",
	["pressforstore-classic"] = "กด ~INPUT_CONTEXT~ เพื่อเปิดร้านอาหารเสริม",
	["pressforstore-float"] = "กด ~b~["..Config.Keys.machineuse.."]~s~ เพื่อเปิดร้านอาหารเสริม",
	["pressforstore-prompt"] = "ร้านอาหารเสริม",
	["pressforstore-prompticon"] = "",

	["accessowner"] = "ยิมของคุณ",
	["accessownertext"] = "เข้ามาเล่นได้ทุกเมื่อ",
	["accessfree"] = "ยิมฟรี",
	["accessfreetext"] = "ที่นี่ไม่เก็บเงิน",
	["accesspass"] = "บัตร %d วัน",
	["accesspasstext"] = "เหลืออีก %d วัน",
	["accessentry"] = "เข้าครั้งเดียว",
	["accessentrytext"] = "เหลือ %d จาก %d นาที",

	["gymclosed"] = "ตอนนี้ยิมนี้ปิดอยู่",
	["noaccess"] = "ต้องจ่ายค่าเข้าก่อนถึงจะเล่นที่นี่ได้",
	["notwhitelisted"] = "ยิมนี้ไม่เปิดให้คุณเข้า",
	["nomoney"] = "เงินคุณไม่พอ",
	["noroom"] = "คุณถือของไม่ไหวแล้ว",
	["notforsale"] = "ยิมนี้ไม่ได้ประกาศขาย",
	["notowner"] = "คุณไม่ใช่เจ้าของยิมนี้",
	["nopassitem"] = "คุณไม่มีบัตรยิมติดตัว",
	["passnothere"] = "ต้องไปยืนที่ยิมของบัตรใบนี้ก่อน",
	["nothingtowithdraw"] = "ไม่มีเงินให้ถอน",
	["playergone"] = "ผู้เล่นคนนั้นไม่ได้อยู่ข้างคุณแล้ว",
	["nocreator"] = "คุณไม่มีสิทธิ์ใช้ตัวสร้างยิม ดูเหตุผลได้ที่คอนโซลเซิร์ฟเวอร์",
	["noaction"] = "คุณทำแบบนั้นในตัวสร้างยิมไม่ได้",
	["noownertoremove"] = "ยิมนี้ยังไม่มีเจ้าของ",
	["ownerremoved"] = "%s กลับมาขายอีกครั้ง เจ้าของเดิมคือ %s",

	["boughtentry"] = "คุณจ่ายค่าเล่น %d นาทีแล้ว",
	["boughtpass"] = "คุณซื้อบัตร %d วันแล้ว",
	["boughtitem"] = "คุณซื้อ %dx %s",
	["boughtgym"] = "ยิมนี้เป็นของคุณแล้ว",
	["usedpass"] = "บัตรของคุณใช้ได้อีก %d วัน",
	["withdrew"] = "คุณถอนเงิน $%d ออกจากยิม",
	["transferred"] = "ยิมนี้เป็นของ %s แล้ว",
	["gotgym"] = "คุณเป็นเจ้าของใหม่ของยิมนี้",
	["soldgym"] = "คุณขายยิมไปในราคา $%d",
	["pricingsaved"] = "บันทึกราคาแล้ว",
	["shopsaved"] = "บันทึกร้านอาหารเสริมแล้ว",
	["sellnote"] = "คุณจะได้ %d%% ของมูลค่ายิม บวกกับเงินที่ยังอยู่ในลิ้นชัก",

	["needname"] = "ยิมต้องมีชื่อก่อน",
	["needentry"] = "ยิมต้องมีจุดทางเข้า",
	["machinelimit"] = "ยิมนี้เต็มแล้ว เครื่อง %s ตัวไม่ถูกบันทึก -- จำกัดไว้ที่ %s",
	["gymsaved"] = "บันทึก %s แล้ว",
	["gymremoved"] = "ลบ %s แล้ว",
	["keyselect"] = "เลือกตำแหน่ง",
	["keyplace"] = "วางตรงนี้",
	["keymove"] = "ย้ายจุด",
	["keyrotate"] = "หมุน",
	["keyheight"] = "ขึ้น/ลง",
	["keycancel"] = "ยกเลิก",
	["keygizmomode"] = "ย้ายหรือหมุน",
	["keyspacelocal"] = "แกนวัตถุ",
	["keyspaceworld"] = "แกนโลก",
	["keyplacemode"] = "กิซโมหรือเล็งวาง",
	["keyendpreview"] = "กลับไปที่ตัวสร้าง",
	["pointentry"] = "จุดทางเข้ายิม",
	["pointmanagment"] = "จุดจัดการยิม",
	["pointstore"] = "จุดร้านอาหารเสริม",
	["pointped"] = "เพดต้อนรับ",
	["nopermission"] = "คุณไม่มีสิทธิ์ทำแบบนั้น",
	["exercisetoosoon"] = "พักหายใจก่อน",
	["statsloading"] = "รอแป๊บ กำลังดึงสถิติการเล่นของคุณ",

	-- Training on the floor, see Config.AnywhereExercises.
	["alreadytraining"] = "คุณกำลังเล่นอยู่แล้ว",
	["anywhereoff"] = "ที่นี่ปิดการเล่นบนพื้นไว้",
	["anywhereonlygym"] = "ต้องอยู่ในยิมถึงจะเล่นตรงนี้ได้",
	["anywherenotready"] = "ยืนนิ่ง ๆ บนพื้นก่อน",
	["anywhereunknown"] = "คุณเล่น %s บนพื้นไม่ได้",
	["anywherelist"] = "บนพื้นเล่นได้: %s",
	["anywherehow"] = "ใช้ /%s <ท่า>",
	["gymworkoutkey"] = "เล่นบนพื้น",
	["placingcancelled"] = "ยกเลิกการวางแล้ว",
	["previewing"] = "กำลังเดินดูยิม",
	["pedmodelbad"] = "เพด %s โหลดไม่ได้บนเซิร์ฟเวอร์นี้ ใช้ %s แทน",
	["placemachinesub"] = "F สลับระหว่างกิซโมกับการเล็งวาง พิมพ์ตัวเลขได้ตลอด",
	["energytootired"] = "คุณหมดแรงเกินกว่าจะเล่น พักสักหน่อยก่อน",
	["cardfailed"] = "เปิดอันนั้นไม่สำเร็จ คุณลงจากเครื่องแล้ว ลองใหม่อีกที",
	["statdecay"] = "คุณไม่ได้เล่น %s มานาน เลเวล %s ลดเหลือ %s",
	["activityxp"] = "%s, +%s xp",

	["cameraskey"] = "สลับกล้องตอนเล่น",
	["camgame"] = "กล้องของคุณเอง",
	["camfront"] = "จากด้านหน้า",
	["camside"] = "จากด้านข้าง",
	["camclose"] = "ระยะใกล้",
	["camlow"] = "มุมต่ำ",
	["camtop"] = "จากด้านบน",
	["camhead"] = "เหนือหัว",
	["camsled"] = "ตามแนวสเลด",
	["cambar"] = "ที่บาร์",
	["camfeet"] = "ที่เท้า",
	["camhigh"] = "มุมสูง",
	["camwide"] = "ภาพกว้าง",
	["camback"] = "จากด้านหลัง",
	["camlegs"] = "ที่ขา",
	["camrail"] = "ตามแนวราง",
	["camshoulder"] = "เหนือไหล่",
	["camface"] = "ตรงหน้า",
	["energyback"] = "ดีขึ้น พลังงานกลับมาบ้างแล้ว",

	["supplementon"] = "%s รู้สึกได้เลย",
	["supplementoff"] = "%s หมดฤทธิ์แล้ว",
	["supplementcrash"] = "%s กำลังหมดฤทธิ์ และลากคุณร่วงไปด้วย",
	["supplementmax"] = "พอแค่นี้ก่อน รอให้ตัวที่กินไปหมดฤทธิ์ก่อน",
	["supplementnotraining"] = "อันนี้กินตอนอยู่บนเครื่องถึงจะคุ้ม",
	["supplementcarried"] = "เก็บไว้แล้ว %s จะช่วยตอนที่หมดแรง",
	["supplementfull"] = "คุณยังไม่เหนื่อยพอจะกินอันนั้น",

	["specaddress"] = "ที่อยู่",
	["specmachines"] = "เครื่อง",
	["specpasses"] = "บัตรที่ใช้อยู่",
	["specbalance"] = "เงินในลิ้นชัก",
	["specstore"] = "ร้านอาหารเสริม",
	["yes"] = "ใช่",
	["no"] = "ไม่",
}
