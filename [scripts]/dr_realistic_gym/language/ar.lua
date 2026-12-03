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
-- ARABIC
--
-- ملف واحد لكل لغة، وكلها تحمل نفس المفاتيح. هذا هو الملف الذي يرجع إليه السكربت عند الحاجة: أي
-- مفتاح ناقص في لغة أخرى يُقرأ من هنا بدل أن يظهر فارغاً، وهكذا تبقى الترجمة المتأخرة عن غيرها
-- ترجمة تعمل.
--
-- Config.Language في config.lua يختار أي لغة تُستخدم. الاسم هناك هو الاسم الموجود بالأسفل.
--
-- الواجهة لها نسخها الخاصة في html/languages/<code>.json -- نفس اللغات الثماني عشرة، والسكربت يخبر
-- الواجهة أيها يرسم عند التشغيل.
--
-- إضافة لغتك الخاصة
--   1. انسخ هذا الملف إلى language/<code>.lua
--   2. غيّر الاسم في سطر Language إلى ما تريد كتابته في Config.Language
--   3. ترجم القيمة في كل سطر ولا شيء غير ذلك
--
-- ما يجب أن يبقى كما هو بعد الترجمة، في أي لغة:
--   %s و %d            يملؤها السكربت -- اسم أو رقم. احتفظ بها وبترتيبها.
--   <span ...> </span> غطاء الزر في التنبيه. ترجم حوله لا من خلاله.
--   ~INPUT_CONTEXT~    اللعبة ترسم زر اللاعب نفسه هنا.
--   ~b~ و ~s~          أكواد الألوان الخاصة باللعبة.
--   .. Config.Keys ..  كود Lua وليس نصاً. اترك تلك الأجزاء كما هي تماماً.
-- ------------------------------------------------------------------------------------------------

Language = Language or {}

Language["Arabic"] = {
	["gym"] = "الجيم",
	["machine"] = "استخدم الجهاز",
	["exercise"] = "تمرين",
	["stopexercise"] = "أوقف التمرين",
	["pressformachine-normal"] = "اضغط <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> لاستخدام الجهاز",
	["pressformachine-3d"] = "اضغط ["..Config.Keys.machineuse.."] لاستخدام الجهاز",
	["pressformachine-classic"] = "اضغط ~INPUT_CONTEXT~ لاستخدام الجهاز",
	["pressformachine-float"] = "اضغط ~b~["..Config.Keys.machineuse.."]~s~ لاستخدام الجهاز",
	-- نمط التفاعل رقم 5. سطر -prompt هو الجملة بدون الزر: الزر يُرسم كغطاء مستقل، فتغيير الزر لا
	-- يزحزح النص أبداً. أما -prompticon فهو اختياري وفارغ عن قصد -- أيقونة على كل تنبيه تشويش.
	-- ضع اسم أيقونة Font Awesome في أحدها ("fa-dumbbell", "fa-door-open") فيحصل ذلك التنبيه على
	-- أيقونة صغيرة، والباقي يبقى نظيفاً.
	["pressformachine-prompt"] = "استخدم الجهاز",
	["pressformachine-prompticon"] = "",
	["machinetaken"] = "هذا الجهاز مستخدم بالفعل.",
	["machinetoofar"] = "أنت بعيد جداً عن الجهاز.",
	["wait"] = "عليك الانتظار لحظة.",
	["statlevelup"] = "%s صار في المستوى %d.",
	["tootired"] = "أنت متعب جداً لمواصلة التمرين.",
	["notraining"] = "هذا لا ينفع إلا وأنت تتمرن.",
	["exercisedone"] = "أحسنت، انتهت الحصة كاملة.",

	["gymuse"] = "استخدم نقطة الجيم",
	["pressforentry"] = "اضغط <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> لفتح الجيم",
	["pressforentry-normal"] = "اضغط <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> لفتح الجيم",
	["pressforentry-3d"] = "اضغط ["..Config.Keys.machineuse.."] لفتح الجيم",
	["pressforentry-classic"] = "اضغط ~INPUT_CONTEXT~ لفتح الجيم",
	["pressforentry-float"] = "اضغط ~b~["..Config.Keys.machineuse.."]~s~ لفتح الجيم",
	["pressforentry-prompt"] = "افتح الجيم",
	["pressforentry-prompticon"] = "",
	["pressforbuy-normal"] = "اضغط <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> لمعاينة هذا الجيم",
	["pressforbuy-3d"] = "اضغط ["..Config.Keys.machineuse.."] لمعاينة هذا الجيم",
	["pressforbuy-classic"] = "اضغط ~INPUT_CONTEXT~ لمعاينة هذا الجيم",
	["pressforbuy-float"] = "اضغط ~b~["..Config.Keys.machineuse.."]~s~ لمعاينة هذا الجيم",
	["pressforbuy-prompt"] = "معاينة هذا الجيم",
	["pressforbuy-prompticon"] = "",
	["pressformanagment-normal"] = "اضغط <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> لإدارة الجيم",
	["pressformanagment-3d"] = "اضغط ["..Config.Keys.machineuse.."] لإدارة الجيم",
	["pressformanagment-classic"] = "اضغط ~INPUT_CONTEXT~ لإدارة الجيم",
	["pressformanagment-float"] = "اضغط ~b~["..Config.Keys.machineuse.."]~s~ لإدارة الجيم",
	["pressformanagment-prompt"] = "إدارة الجيم",
	["pressformanagment-prompticon"] = "",
	["pressforstore-normal"] = "اضغط <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> لفتح متجر المكملات",
	["pressforstore-3d"] = "اضغط ["..Config.Keys.machineuse.."] لفتح متجر المكملات",
	["pressforstore-classic"] = "اضغط ~INPUT_CONTEXT~ لفتح متجر المكملات",
	["pressforstore-float"] = "اضغط ~b~["..Config.Keys.machineuse.."]~s~ لفتح متجر المكملات",
	["pressforstore-prompt"] = "متجر المكملات",
	["pressforstore-prompticon"] = "",

	["accessowner"] = "جيمك",
	["accessownertext"] = "تمرن وقتما تشاء",
	["accessfree"] = "جيم مجاني",
	["accessfreetext"] = "لا شيء تدفعه هنا",
	["accesspass"] = "اشتراك %d يوم",
	["accesspasstext"] = "باقي %d يوم",
	["accessentry"] = "دخول لمرة واحدة",
	["accessentrytext"] = "باقي %d من %d دقيقة",

	["gymclosed"] = "هذا الجيم مغلق الآن.",
	["noaccess"] = "عليك دفع الدخول قبل أن تتمرن هنا.",
	["notwhitelisted"] = "هذا الجيم غير مفتوح لك.",
	["nomoney"] = "لا تملك ما يكفي من المال.",
	["noroom"] = "لا تستطيع حمل هذا.",
	["notforsale"] = "هذا الجيم ليس للبيع.",
	["notowner"] = "أنت لا تملك هذا الجيم.",
	["nopassitem"] = "لا تحمل معك اشتراك جيم.",
	["passnothere"] = "عليك الوقوف عند الجيم الذي يخص هذا الاشتراك.",
	["nothingtowithdraw"] = "لا يوجد شيء لسحبه.",
	["playergone"] = "هذا اللاعب لم يعد بجانبك.",
	["nocreator"] = "غير مسموح لك باستخدام منشئ الجيم. كونسول السيرفر يوضح السبب.",
	["noaction"] = "غير مسموح لك بفعل ذلك في منشئ الجيم.",
	["noownertoremove"] = "هذا الجيم ليس له مالك.",
	["ownerremoved"] = "%s رجع للبيع، وكان يملكه %s.",

	["boughtentry"] = "دفعت مقابل %d دقيقة تمرين.",
	["boughtpass"] = "اشتريت اشتراك %d يوم.",
	["boughtitem"] = "اشتريت %dx %s.",
	["boughtgym"] = "الجيم صار لك الآن.",
	["usedpass"] = "اشتراكك فعال لمدة %d يوم إضافية.",
	["withdrew"] = "سحبت $%d من الجيم.",
	["transferred"] = "الجيم صار ملك %s الآن.",
	["gotgym"] = "أنت المالك الجديد لهذا الجيم.",
	["soldgym"] = "بعت الجيم مقابل $%d.",
	["pricingsaved"] = "تم حفظ الأسعار.",
	["shopsaved"] = "تم حفظ متجر المكملات.",
	["sellnote"] = "تأخذ %d%% من قيمة الجيم، بالإضافة إلى ما تبقى في الخزنة.",

	["needname"] = "الجيم يحتاج اسماً.",
	["needentry"] = "الجيم يحتاج نقطة دخول.",
	["machinelimit"] = "هذا الجيم ممتلئ. لم يتم حفظ %s جهاز -- الحد هو %s.",
	["gymsaved"] = "تم حفظ %s.",
	["gymremoved"] = "تم حذف %s.",
	["keyselect"] = "اختر الموضع",
	["keyplace"] = "ضعه هنا",
	["keymove"] = "حرك النقطة",
	["keyrotate"] = "تدوير",
	["keyheight"] = "رفع/خفض",
	["keycancel"] = "إلغاء",
	["keygizmomode"] = "تحريك أو تدوير",
	["keyspacelocal"] = "محاور الكائن",
	["keyspaceworld"] = "محاور العالم",
	["keyplacemode"] = "جيزمو أو التصويب عليه",
	["keyendpreview"] = "العودة للمنشئ",
	["pointentry"] = "نقطة دخول الجيم",
	["pointmanagment"] = "نقطة إدارة الجيم",
	["pointstore"] = "نقطة متجر المكملات",
	["pointped"] = "شخصية الاستقبال",
	["nopermission"] = "غير مسموح لك بفعل ذلك.",
	["exercisetoosoon"] = "التقط أنفاسك أولاً.",
	["statsloading"] = "لحظة، ما زلنا نجلب سجل تمارينك.",

	-- التمرين على الأرض، انظر Config.AnywhereExercises.
	["alreadytraining"] = "أنت تتمرن بالفعل.",
	["anywhereoff"] = "التمرين على الأرض معطل هنا.",
	["anywhereonlygym"] = "عليك أن تكون داخل جيم لتتمرن هنا.",
	["anywherenotready"] = "قف ثابتاً على الأرض أولاً.",
	["anywhereunknown"] = "لا يمكنك أداء %s على الأرض.",
	["anywherelist"] = "على الأرض يمكنك أداء: %s",
	["anywherehow"] = "استخدم /%s <تمرين>",
	["gymworkoutkey"] = "تمرن على الأرض",
	["placingcancelled"] = "تم إلغاء التثبيت.",
	["previewing"] = "جولة داخل الجيم",
	["pedmodelbad"] = "الشخصية %s لن تحمّل على هذا السيرفر، سنستخدم %s بدلاً منها.",
	["placemachinesub"] = "F يبدل بين الجيزمو والتصويب عليه. الأرقام يمكن كتابتها دائماً.",
	["energytootired"] = "أنت منهك ولا تقدر على التمرين. امنح نفسك بعض الوقت.",
	["cardfailed"] = "حدث خطأ أثناء الفتح. نزلت عن الجهاز، حاول مرة أخرى.",
	["statdecay"] = "لم تتمرن %s منذ فترة. المستوى %s نزل إلى %s.",
	["activityxp"] = "%s، +%s خبرة.",

	["cameraskey"] = "بدل الكاميرا أثناء التمرين",
	["camgame"] = "كاميرتك",
	["camfront"] = "من الأمام",
	["camside"] = "من الجانب",
	["camclose"] = "لقطة قريبة",
	["camlow"] = "زاوية منخفضة",
	["camtop"] = "من فوق",
	["camhead"] = "فوق الرأس",
	["camsled"] = "مع المزلقة",
	["cambar"] = "على البار",
	["camfeet"] = "على القدمين",
	["camhigh"] = "زاوية عالية",
	["camwide"] = "لقطة واسعة",
	["camback"] = "من الخلف",
	["camlegs"] = "على الساقين",
	["camrail"] = "مع السكة",
	["camshoulder"] = "فوق الكتف",
	["camface"] = "على الوجه",
	["energyback"] = "هذا ساعد، رجعت لك بعض الطاقة.",

	["supplementon"] = "%s. تشعر بمفعوله.",
	["supplementoff"] = "%s انتهى مفعوله.",
	["supplementcrash"] = "مفعول %s يزول وهو يسحبك معه.",
	["supplementmax"] = "كفاية الآن. دع مفعول شيء يزول أولاً.",
	["supplementnotraining"] = "هذا لا يستحق إلا على الجهاز.",
	["supplementcarried"] = "تم الحفظ. %s سيرفعك في اللحظة التي تنهار فيها.",
	["supplementfull"] = "لست متعباً بما يكفي لهذا بعد.",

	["specaddress"] = "العنوان",
	["specmachines"] = "الأجهزة",
	["specpasses"] = "الاشتراكات الفعالة",
	["specbalance"] = "في الخزنة",
	["specstore"] = "متجر المكملات",
	["yes"] = "نعم",
	["no"] = "لا",
}
