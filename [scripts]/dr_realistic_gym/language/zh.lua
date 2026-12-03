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
-- CHINESE (SIMPLIFIED) / 简体中文
--
-- 每种语言一个文件，每个文件都放着同样的键。英文那个是资源的后备文件：某种语言少了哪个键，就从英文里
-- 读，而不是直接显示成空的，所以翻译落后一点也照样能用。
--
-- config.lua 里的 Config.Language 决定用哪一个，那里写的名字就是下面这个名字。
--
-- 界面自己有一份放在 html/languages/<code>.json —— 同样的十八种语言，资源启动时会告诉界面该画哪一种。
--
-- 加你自己的语言
--   1. 把这个文件复制成 language/<code>.lua
--   2. 把 Language 那一行的名字改成你要写进 Config.Language 的名字
--   3. 只翻译每一行等号右边的内容，别的什么都别动
--
-- 不管翻成哪种语言，这些东西都必须原样保留：
--   %s 和 %d          由资源填进去 —— 一个名字、一个数字。保留它们，也保留顺序。
--   <span ...> </span> 提示里的按键框。绕着它翻，别翻它里面。
--   ~INPUT_CONTEXT~    游戏会在这里画出玩家自己的按键。
--   ~b~ 和 ~s~         游戏自己的颜色代码。
--   .. Config.Keys ..  这是 Lua 代码，不是文字。那几段原封不动留着。
-- ------------------------------------------------------------------------------------------------

Language = Language or {}

Language["Chinese"] = {
	["gym"] = "健身房",
	["machine"] = "使用器械",
	["exercise"] = "训练",
	["stopexercise"] = "结束训练",
	["pressformachine-normal"] = "按 <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> 使用器械",
	["pressformachine-3d"] = "按 ["..Config.Keys.machineuse.."] 使用器械",
	["pressformachine-classic"] = "按 ~INPUT_CONTEXT~ 使用器械",
	["pressformachine-float"] = "按 ~b~["..Config.Keys.machineuse.."]~s~ 使用器械",
	-- 第 5 种交互样式。-prompt 那行只是句子，不带按键：按键会单独画成一个键帽，所以改键位也不会把文字
	-- 挤来挤去。-prompticon 是可选的，故意留空 —— 每条提示都挂个图标只会乱。往里面填一个 Font Awesome
	-- 名字（"fa-dumbbell"、"fa-door-open"），那条提示就会带个小图标，其余的保持干净。
	["pressformachine-prompt"] = "使用器械",
	["pressformachine-prompticon"] = "",
	["machinetaken"] = "这台器械已经有人在用了。",
	["machinetoofar"] = "你离器械太远了。",
	["wait"] = "你得稍等一下。",
	["statlevelup"] = "你的%s现在是%d级了。",
	["tootired"] = "你太累了，练不下去了。",
	["notraining"] = "这个只有在训练的时候才有用。",
	["exercisedone"] = "干得漂亮，这一整套练完了。",

	["gymuse"] = "使用健身房点位",
	["pressforentry"] = "按 <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> 进入健身房",
	["pressforentry-normal"] = "按 <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> 进入健身房",
	["pressforentry-3d"] = "按 ["..Config.Keys.machineuse.."] 进入健身房",
	["pressforentry-classic"] = "按 ~INPUT_CONTEXT~ 进入健身房",
	["pressforentry-float"] = "按 ~b~["..Config.Keys.machineuse.."]~s~ 进入健身房",
	["pressforentry-prompt"] = "进入健身房",
	["pressforentry-prompticon"] = "",
	["pressforbuy-normal"] = "按 <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> 看看这家健身房",
	["pressforbuy-3d"] = "按 ["..Config.Keys.machineuse.."] 看看这家健身房",
	["pressforbuy-classic"] = "按 ~INPUT_CONTEXT~ 看看这家健身房",
	["pressforbuy-float"] = "按 ~b~["..Config.Keys.machineuse.."]~s~ 看看这家健身房",
	["pressforbuy-prompt"] = "看看这家健身房",
	["pressforbuy-prompticon"] = "",
	["pressformanagment-normal"] = "按 <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> 管理健身房",
	["pressformanagment-3d"] = "按 ["..Config.Keys.machineuse.."] 管理健身房",
	["pressformanagment-classic"] = "按 ~INPUT_CONTEXT~ 管理健身房",
	["pressformanagment-float"] = "按 ~b~["..Config.Keys.machineuse.."]~s~ 管理健身房",
	["pressformanagment-prompt"] = "管理健身房",
	["pressformanagment-prompticon"] = "",
	["pressforstore-normal"] = "按 <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> 打开补剂商店",
	["pressforstore-3d"] = "按 ["..Config.Keys.machineuse.."] 打开补剂商店",
	["pressforstore-classic"] = "按 ~INPUT_CONTEXT~ 打开补剂商店",
	["pressforstore-float"] = "按 ~b~["..Config.Keys.machineuse.."]~s~ 打开补剂商店",
	["pressforstore-prompt"] = "补剂商店",
	["pressforstore-prompticon"] = "",

	["accessowner"] = "你的健身房",
	["accessownertext"] = "想什么时候练都行",
	["accessfree"] = "免费健身房",
	["accessfreetext"] = "这里不收钱",
	["accesspass"] = "%d天会员卡",
	["accesspasstext"] = "还剩%d天",
	["accessentry"] = "单次入场",
	["accessentrytext"] = "还剩%d/%d分钟",

	["gymclosed"] = "这家健身房现在关门了。",
	["noaccess"] = "得先付钱进场，才能在这里练。",
	["notwhitelisted"] = "这家健身房不对你开放。",
	["nomoney"] = "你的钱不够。",
	["noroom"] = "你带不下了。",
	["notforsale"] = "这家健身房不出售。",
	["notowner"] = "这家健身房不是你的。",
	["nopassitem"] = "你身上没有会员卡。",
	["passnothere"] = "你得站在这张卡对应的那家健身房里。",
	["nothingtowithdraw"] = "没有钱可以取。",
	["playergone"] = "那名玩家已经不在你旁边了。",
	["nocreator"] = "你没权限用健身房创建器，原因看服务器控制台。",
	["noaction"] = "你不能在健身房创建器里做这个。",
	["noownertoremove"] = "这家健身房没有主人。",
	["ownerremoved"] = "%s重新挂牌出售了，原来的主人是%s。",

	["boughtentry"] = "你买了%d分钟的训练时间。",
	["boughtpass"] = "你买了一张%d天会员卡。",
	["boughtitem"] = "你买了%dx %s。",
	["boughtgym"] = "这家健身房现在是你的了。",
	["usedpass"] = "你的会员卡还能再用%d天。",
	["withdrew"] = "你从健身房取走了$%d。",
	["transferred"] = "健身房现在归%s了。",
	["gotgym"] = "你成了这家健身房的新主人。",
	["soldgym"] = "你把健身房卖了$%d。",
	["pricingsaved"] = "价格已保存。",
	["shopsaved"] = "补剂商店已保存。",
	["sellnote"] = "你能拿回健身房价值的%d%%，外加账上剩下的钱。",

	["needname"] = "健身房还得有个名字。",
	["needentry"] = "健身房还得有个入口点。",
	["machinelimit"] = "这家健身房满了，有%s台器械没保存 —— 上限是%s台。",
	["gymsaved"] = "%s已保存。",
	["gymremoved"] = "%s已删除。",
	["keyselect"] = "选择位置",
	["keyplace"] = "放在这里",
	["keymove"] = "移动点位",
	["keyrotate"] = "旋转",
	["keyheight"] = "上下移动",
	["keycancel"] = "取消",
	["keygizmomode"] = "移动或旋转",
	["keyspacelocal"] = "物体坐标",
	["keyspaceworld"] = "世界坐标",
	["keyplacemode"] = "坐标轴或视线放置",
	["keyendpreview"] = "回到创建器",
	["pointentry"] = "健身房入口点",
	["pointmanagment"] = "健身房管理点",
	["pointstore"] = "补剂商店点位",
	["pointped"] = "前台NPC",
	["nopermission"] = "你没权限这么做。",
	["exercisetoosoon"] = "先喘口气。",
	["statsloading"] = "稍等一下，还在找你的训练记录。",

	-- 就地训练，见 Config.AnywhereExercises。
	["alreadytraining"] = "你已经在训练了。",
	["anywhereoff"] = "这里关掉了就地训练。",
	["anywhereonlygym"] = "你得在健身房里面才能练。",
	["anywherenotready"] = "先在地面上站稳别动。",
	["anywhereunknown"] = "你没法就地做%s。",
	["anywherelist"] = "就地能做的有：%s",
	["anywherehow"] = "用 /%s <动作>",
	["gymworkoutkey"] = "就地训练",
	["placingcancelled"] = "已取消放置。",
	["previewing"] = "正在参观健身房",
	["pedmodelbad"] = "NPC %s在这台服务器上加载不了，改用%s。",
	["placemachinesub"] = "F 在坐标轴和视线放置之间切换，数值随时都能手动输入。",
	["energytootired"] = "你累垮了，练不动了，缓一会儿。",
	["cardfailed"] = "打开的时候出了点问题。你已经从器械上下来了，再试一次。",
	["statdecay"] = "你有阵子没练%s了，等级从%s掉到%s。",
	["activityxp"] = "%s，+%s经验。",

	["cameraskey"] = "训练时切换镜头",
	["camgame"] = "自由镜头",
	["camfront"] = "正面",
	["camside"] = "侧面",
	["camclose"] = "特写",
	["camlow"] = "低角度",
	["camtop"] = "俯视",
	["camhead"] = "头顶",
	["camsled"] = "沿着推板",
	["cambar"] = "杠铃上",
	["camfeet"] = "脚上",
	["camhigh"] = "高角度",
	["camwide"] = "全景",
	["camback"] = "背面",
	["camlegs"] = "腿上",
	["camrail"] = "沿着导轨",
	["camshoulder"] = "过肩",
	["camface"] = "正对脸",
	["energyback"] = "舒服多了，体力回来一些。",

	["supplementon"] = "%s。劲上来了。",
	["supplementoff"] = "%s的劲过去了。",
	["supplementcrash"] = "%s的劲在退，你也跟着垮了。",
	["supplementmax"] = "先别嗑了，等一样过了效再说。",
	["supplementnotraining"] = "这个得在器械上用才划算。",
	["supplementcarried"] = "已存下。等你力竭的时候，%s会把你拉起来。",
	["supplementfull"] = "你还没累到需要这个。",

	["specaddress"] = "地址",
	["specmachines"] = "器械",
	["specpasses"] = "有效会员卡",
	["specbalance"] = "账上",
	["specstore"] = "补剂商店",
	["yes"] = "是",
	["no"] = "否",
}
