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
-- KOREAN / 한국어
--
-- 언어마다 파일 하나, 그리고 전부 같은 키를 가지고 있어요. 리소스가 기본으로 되돌아가는 파일은
-- 영어 파일이에요. 다른 언어에서 빠진 키는 아무것도 안 나오는 대신 영어 파일에서 읽어오니까,
-- 번역이 조금 밀려 있어도 여전히 돌아가는 번역이에요.
--
-- config.lua의 Config.Language가 어떤 파일을 쓸지 정해요. 거기에 적는 이름이 아래에 있는 이름이에요.
--
-- 인터페이스는 html/languages/<code>.json에 따로 사본을 가지고 있어요 -- 같은 열여덟 개 언어이고,
-- 리소스가 시작할 때 인터페이스에 어떤 언어를 그릴지 알려줘요.
--
-- 직접 추가하기
--   1. 이 파일을 language/<code>.lua로 복사하세요
--   2. Language 줄의 이름을 Config.Language에 적을 이름으로 바꾸세요
--   3. 모든 줄의 오른쪽만 번역하고 나머지는 건드리지 마세요
--
-- 어떤 언어에서든 번역 후에도 그대로 남아 있어야 하는 것:
--   %s 와 %d          리소스가 채워 넣어요 -- 이름, 숫자. 그대로 두고 순서도 지키세요.
--   <span ...> </span> 프롬프트의 키 캡. 통째로 번역하지 말고 주변만 번역하세요.
--   ~INPUT_CONTEXT~    게임이 플레이어의 실제 키를 여기에 그려요.
--   ~b~ 와 ~s~         게임 자체 색상 코드.
--   .. Config.Keys ..  텍스트가 아니라 Lua 코드예요. 그 부분은 있는 그대로 두세요.
-- ------------------------------------------------------------------------------------------------

Language = Language or {}

Language["Korean"] = {
	["gym"] = "헬스장",
	["machine"] = "머신 사용",
	["exercise"] = "운동",
	["stopexercise"] = "운동 중단",
	["pressformachine-normal"] = "<span id='infobindcolor'>"..Config.Keys.machineuse.."</span> 눌러 머신 사용",
	["pressformachine-3d"] = "["..Config.Keys.machineuse.."] 눌러 머신 사용",
	["pressformachine-classic"] = "~INPUT_CONTEXT~ 눌러 머신 사용",
	["pressformachine-float"] = "~b~["..Config.Keys.machineuse.."]~s~ 눌러 머신 사용",
	-- 상호작용 스타일 5. -prompt 줄은 키가 빠진 문장이에요. 키는 따로 캡으로 그려지니까 키를
	-- 바꿔도 글자가 밀리지 않아요. -prompticon은 선택이고 일부러 비워 뒀어요 -- 모든 프롬프트에
	-- 아이콘이 붙으면 지저분하거든요. 하나에 Font Awesome 이름을 넣으면
	-- ("fa-dumbbell", "fa-door-open") 그 프롬프트만 작은 아이콘이 붙고 나머지는 깔끔하게 남아요.
	["pressformachine-prompt"] = "머신 사용",
	["pressformachine-prompticon"] = "",
	["machinetaken"] = "이 머신은 이미 사용 중이에요.",
	["machinetoofar"] = "머신에서 너무 멀리 떨어져 있어요.",
	["wait"] = "잠깐 기다려야 해요.",
	["statlevelup"] = "%s 레벨이 %d이 됐어요.",
	["tootired"] = "너무 지쳐서 더는 운동할 수 없어요.",
	["notraining"] = "운동 중일 때만 쓸모가 있어요.",
	["exercisedone"] = "좋아요, 오늘 운동 다 끝냈어요.",

	["gymuse"] = "헬스장 이용",
	["pressforentry"] = "<span id='infobindcolor'>"..Config.Keys.machineuse.."</span> 눌러 헬스장 열기",
	["pressforentry-normal"] = "<span id='infobindcolor'>"..Config.Keys.machineuse.."</span> 눌러 헬스장 열기",
	["pressforentry-3d"] = "["..Config.Keys.machineuse.."] 눌러 헬스장 열기",
	["pressforentry-classic"] = "~INPUT_CONTEXT~ 눌러 헬스장 열기",
	["pressforentry-float"] = "~b~["..Config.Keys.machineuse.."]~s~ 눌러 헬스장 열기",
	["pressforentry-prompt"] = "헬스장 열기",
	["pressforentry-prompticon"] = "",
	["pressforbuy-normal"] = "<span id='infobindcolor'>"..Config.Keys.machineuse.."</span> 눌러 헬스장 둘러보기",
	["pressforbuy-3d"] = "["..Config.Keys.machineuse.."] 눌러 헬스장 둘러보기",
	["pressforbuy-classic"] = "~INPUT_CONTEXT~ 눌러 헬스장 둘러보기",
	["pressforbuy-float"] = "~b~["..Config.Keys.machineuse.."]~s~ 눌러 헬스장 둘러보기",
	["pressforbuy-prompt"] = "헬스장 둘러보기",
	["pressforbuy-prompticon"] = "",
	["pressformanagment-normal"] = "<span id='infobindcolor'>"..Config.Keys.machineuse.."</span> 눌러 헬스장 관리",
	["pressformanagment-3d"] = "["..Config.Keys.machineuse.."] 눌러 헬스장 관리",
	["pressformanagment-classic"] = "~INPUT_CONTEXT~ 눌러 헬스장 관리",
	["pressformanagment-float"] = "~b~["..Config.Keys.machineuse.."]~s~ 눌러 헬스장 관리",
	["pressformanagment-prompt"] = "헬스장 관리",
	["pressformanagment-prompticon"] = "",
	["pressforstore-normal"] = "<span id='infobindcolor'>"..Config.Keys.machineuse.."</span> 눌러 보충제 상점 열기",
	["pressforstore-3d"] = "["..Config.Keys.machineuse.."] 눌러 보충제 상점 열기",
	["pressforstore-classic"] = "~INPUT_CONTEXT~ 눌러 보충제 상점 열기",
	["pressforstore-float"] = "~b~["..Config.Keys.machineuse.."]~s~ 눌러 보충제 상점 열기",
	["pressforstore-prompt"] = "보충제 상점",
	["pressforstore-prompticon"] = "",

	["accessowner"] = "내 헬스장",
	["accessownertext"] = "언제든 운동 가능",
	["accessfree"] = "무료 헬스장",
	["accessfreetext"] = "여긴 이용료 없음",
	["accesspass"] = "%d일 이용권",
	["accesspasstext"] = "%d일 남음",
	["accessentry"] = "1회 입장",
	["accessentrytext"] = "%d / %d분 남음",

	["gymclosed"] = "이 헬스장은 지금 문 닫았어요.",
	["noaccess"] = "여기서 운동하려면 먼저 이용료를 내야 해요.",
	["notwhitelisted"] = "이 헬스장은 들어갈 수 없어요.",
	["nomoney"] = "돈이 부족해요.",
	["noroom"] = "더 들고 갈 수 없어요.",
	["notforsale"] = "이 헬스장은 매물이 아니에요.",
	["notowner"] = "이 헬스장 주인이 아니에요.",
	["nopassitem"] = "이용권을 가지고 있지 않아요.",
	["passnothere"] = "이 이용권이 속한 헬스장 앞에 서 있어야 해요.",
	["nothingtowithdraw"] = "출금할 게 없어요.",
	["playergone"] = "그 플레이어가 이제 옆에 없어요.",
	["nocreator"] = "헬스장 제작기를 쓸 권한이 없어요. 이유는 서버 콘솔에 나와요.",
	["noaction"] = "헬스장 제작기에서 그건 할 수 없어요.",
	["noownertoremove"] = "이 헬스장은 주인이 없어요.",
	["ownerremoved"] = "%s이 다시 매물로 나왔어요. 이전 주인은 %s.",

	["boughtentry"] = "%d분 운동 이용료를 냈어요.",
	["boughtpass"] = "%d일 이용권을 샀어요.",
	["boughtitem"] = "%d개의 %s을 샀어요.",
	["boughtgym"] = "이제 이 헬스장은 당신 거예요.",
	["usedpass"] = "이용권이 %d일 더 남았어요.",
	["withdrew"] = "헬스장에서 $%d 꺼냈어요.",
	["transferred"] = "이제 헬스장은 %s의 것이에요.",
	["gotgym"] = "이 헬스장의 새 주인이 됐어요.",
	["soldgym"] = "헬스장을 $%d에 팔았어요.",
	["pricingsaved"] = "가격을 저장했어요.",
	["shopsaved"] = "보충제 상점을 저장했어요.",
	["sellnote"] = "헬스장 가치의 %d%%에 금고에 남은 돈까지 같이 받아요.",

	["needname"] = "헬스장 이름이 필요해요.",
	["needentry"] = "헬스장 입구 지점이 필요해요.",
	["machinelimit"] = "이 헬스장은 꽉 찼어요. 머신 %s개가 저장되지 않았어요 -- 최대 %s개예요.",
	["gymsaved"] = "%s을 저장했어요.",
	["gymremoved"] = "%s을 삭제했어요.",
	["keyselect"] = "위치 선택",
	["keyplace"] = "여기에 배치",
	["keymove"] = "지점 이동",
	["keyrotate"] = "회전",
	["keyheight"] = "위/아래 이동",
	["keycancel"] = "취소",
	["keygizmomode"] = "이동 또는 회전",
	["keyspacelocal"] = "오브젝트 축",
	["keyspaceworld"] = "월드 축",
	["keyplacemode"] = "기즈모 또는 바라보기",
	["keyendpreview"] = "제작기로 돌아가기",
	["pointentry"] = "헬스장 입구 지점",
	["pointmanagment"] = "헬스장 관리 지점",
	["pointstore"] = "보충제 상점 지점",
	["pointped"] = "안내 NPC",
	["nopermission"] = "그건 할 수 없어요.",
	["exercisetoosoon"] = "숨 좀 돌리고요.",
	["statsloading"] = "잠깐만요, 운동 기록을 찾는 중이에요.",

	-- 바닥에서 하는 운동, Config.AnywhereExercises 참고.
	["alreadytraining"] = "이미 운동 중이에요.",
	["anywhereoff"] = "여기서는 맨몸 운동이 꺼져 있어요.",
	["anywhereonlygym"] = "이건 헬스장 안에서만 할 수 있어요.",
	["anywherenotready"] = "먼저 땅에 가만히 서 있어야 해요.",
	["anywhereunknown"] = "%s은 맨몸으로 할 수 없어요.",
	["anywherelist"] = "맨몸으로 할 수 있는 운동: %s",
	["anywherehow"] = "/%s <운동> 이렇게 쓰세요",
	["gymworkoutkey"] = "맨몸 운동",
	["placingcancelled"] = "배치를 취소했어요.",
	["previewing"] = "헬스장 둘러보는 중",
	["pedmodelbad"] = "NPC %s은 이 서버에서 안 불러와져서 %s로 대신했어요.",
	["placemachinesub"] = "F로 기즈모와 바라보기를 전환해요. 숫자는 언제든 입력할 수 있어요.",
	["energytootired"] = "너무 지쳐서 운동할 수 없어요. 시간을 좀 두세요.",
	["cardfailed"] = "여는 중에 문제가 생겼어요. 머신에서 내렸으니 다시 해보세요.",
	["statdecay"] = "%s을 한동안 안 했네요. 레벨 %s에서 %s로 떨어졌어요.",
	["activityxp"] = "%s, xp +%s.",

	["cameraskey"] = "운동 중 카메라 전환",
	["camgame"] = "기본 카메라",
	["camfront"] = "정면",
	["camside"] = "측면",
	["camclose"] = "클로즈업",
	["camlow"] = "로우 앵글",
	["camtop"] = "위에서",
	["camhead"] = "머리 위",
	["camsled"] = "슬레드 따라",
	["cambar"] = "바 위",
	["camfeet"] = "발",
	["camhigh"] = "하이 앵글",
	["camwide"] = "와이드",
	["camback"] = "뒤에서",
	["camlegs"] = "다리",
	["camrail"] = "레일 따라",
	["camshoulder"] = "어깨 너머",
	["camface"] = "얼굴 정면",
	["energyback"] = "좀 낫네요, 체력이 조금 돌아왔어요.",

	["supplementon"] = "%s. 효과가 느껴져요.",
	["supplementoff"] = "%s 효과가 끝났어요.",
	["supplementcrash"] = "%s 효과가 빠지면서 몸이 축 처져요.",
	["supplementmax"] = "지금은 충분해요. 하나 끝나고 다시 드세요.",
	["supplementnotraining"] = "머신 위에서만 먹을 만해요.",
	["supplementcarried"] = "저장했어요. 지치는 순간 %s이 일으켜 줄 거예요.",
	["supplementfull"] = "아직 그만큼 지치지 않았어요.",

	["specaddress"] = "주소",
	["specmachines"] = "머신",
	["specpasses"] = "사용 중인 이용권",
	["specbalance"] = "금고",
	["specstore"] = "보충제 상점",
	["yes"] = "예",
	["no"] = "아니오",
}
