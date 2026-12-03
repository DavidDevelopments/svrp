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
-- JAPANESE / 日本語
--
-- 言語ごとに1ファイル、どれも同じキーを持っている。リソースが最後に頼るのは english.lua で、
-- 他の言語で足りないキーはそちらから読まれる。だから翻訳が遅れていても、動く翻訳のままでいられる。
--
-- どれを使うかは config.lua の Config.Language で決まる。そこに書く名前が下の名前だ。
--
-- インターフェースは html/languages/<code>.json に自分のコピーを持っている -- 同じ18言語で、
-- 起動時にリソースがどれを描くかインターフェースに伝える。
--
-- 自分で追加するなら
--   1. このファイルを language/<code>.lua にコピーする
--   2. Language の行の名前を Config.Language に書きたい名前に変える
--   3. 各行の右側だけを翻訳する。それ以外は触らない
--
-- どの言語でも翻訳をまたいで残さないといけないもの:
--   %s と %d           リソースが埋める -- 名前、数値。そのまま、順番も変えない。
--   <span ...> </span> プロンプトのキーキャップ。中ではなく周りを翻訳する。
--   ~INPUT_CONTEXT~    プレイヤー自身のキーをゲームがここに描く。
--   ~b~ と ~s~         ゲーム自身のカラーコード。
--   .. Config.Keys ..  テキストではなく Lua。その部分はそのまま残す。
-- ------------------------------------------------------------------------------------------------

Language = Language or {}

Language["Japanese"] = {
	["gym"] = "ジム",
	["machine"] = "マシンを使う",
	["exercise"] = "トレーニング",
	["stopexercise"] = "トレーニング終了",
	["pressformachine-normal"] = "<span id='infobindcolor'>"..Config.Keys.machineuse.."</span> でマシンを使う",
	["pressformachine-3d"] = "["..Config.Keys.machineuse.."] でマシンを使う",
	["pressformachine-classic"] = "~INPUT_CONTEXT~ でマシンを使う",
	["pressformachine-float"] = "~b~["..Config.Keys.machineuse.."]~s~ でマシンを使う",
	-- インタラクション表示5。-prompt の行はキーを含まない文だけ。キーは独立したキャップとして
	-- 描かれるので、キーを変えても文字がずれない。-prompticon は任意で、わざと空にしてある --
	-- 全部のプロンプトにアイコンが付くとうるさいだけだ。Font Awesome の名前を入れれば
	--（"fa-dumbbell"、"fa-door-open"）そのプロンプトだけ小さなアイコンが付き、他はすっきりしたまま。
	["pressformachine-prompt"] = "マシンを使う",
	["pressformachine-prompticon"] = "",
	["machinetaken"] = "このマシンは今使われている。",
	["machinetoofar"] = "マシンから離れすぎている。",
	["wait"] = "少し待とう。",
	["statlevelup"] = "%s がレベル %d になった。",
	["tootired"] = "疲れすぎてこれ以上は続けられない。",
	["notraining"] = "トレーニング中じゃないと意味がない。",
	["exercisedone"] = "お疲れ、これでメニューは全部終わりだ。",

	["gymuse"] = "ジムポイントを使う",
	["pressforentry"] = "<span id='infobindcolor'>"..Config.Keys.machineuse.."</span> でジムを開く",
	["pressforentry-normal"] = "<span id='infobindcolor'>"..Config.Keys.machineuse.."</span> でジムを開く",
	["pressforentry-3d"] = "["..Config.Keys.machineuse.."] でジムを開く",
	["pressforentry-classic"] = "~INPUT_CONTEXT~ でジムを開く",
	["pressforentry-float"] = "~b~["..Config.Keys.machineuse.."]~s~ でジムを開く",
	["pressforentry-prompt"] = "ジムを開く",
	["pressforentry-prompticon"] = "",
	["pressforbuy-normal"] = "<span id='infobindcolor'>"..Config.Keys.machineuse.."</span> でこのジムを見る",
	["pressforbuy-3d"] = "["..Config.Keys.machineuse.."] でこのジムを見る",
	["pressforbuy-classic"] = "~INPUT_CONTEXT~ でこのジムを見る",
	["pressforbuy-float"] = "~b~["..Config.Keys.machineuse.."]~s~ でこのジムを見る",
	["pressforbuy-prompt"] = "このジムを見る",
	["pressforbuy-prompticon"] = "",
	["pressformanagment-normal"] = "<span id='infobindcolor'>"..Config.Keys.machineuse.."</span> でジムを管理する",
	["pressformanagment-3d"] = "["..Config.Keys.machineuse.."] でジムを管理する",
	["pressformanagment-classic"] = "~INPUT_CONTEXT~ でジムを管理する",
	["pressformanagment-float"] = "~b~["..Config.Keys.machineuse.."]~s~ でジムを管理する",
	["pressformanagment-prompt"] = "ジムを管理する",
	["pressformanagment-prompticon"] = "",
	["pressforstore-normal"] = "<span id='infobindcolor'>"..Config.Keys.machineuse.."</span> でサプリショップを開く",
	["pressforstore-3d"] = "["..Config.Keys.machineuse.."] でサプリショップを開く",
	["pressforstore-classic"] = "~INPUT_CONTEXT~ でサプリショップを開く",
	["pressforstore-float"] = "~b~["..Config.Keys.machineuse.."]~s~ でサプリショップを開く",
	["pressforstore-prompt"] = "サプリショップ",
	["pressforstore-prompticon"] = "",

	["accessowner"] = "自分のジム",
	["accessownertext"] = "いつでもトレーニングできる",
	["accessfree"] = "無料ジム",
	["accessfreetext"] = "ここは料金なし",
	["accesspass"] = "%d日パス",
	["accesspasstext"] = "残り %d 日",
	["accessentry"] = "1回入場",
	["accessentrytext"] = "残り %d / %d 分",

	["gymclosed"] = "このジムは今閉まっている。",
	["noaccess"] = "ここでトレーニングするには先に料金を払おう。",
	["notwhitelisted"] = "このジムには入れない。",
	["nomoney"] = "お金が足りない。",
	["noroom"] = "それは持ちきれない。",
	["notforsale"] = "このジムは売りに出ていない。",
	["notowner"] = "このジムのオーナーではない。",
	["nopassitem"] = "ジムパスを持っていない。",
	["passnothere"] = "このパスのジムの前に立っている必要がある。",
	["nothingtowithdraw"] = "引き出せるものがない。",
	["playergone"] = "そのプレイヤーはもう近くにいない。",
	["nocreator"] = "ジムクリエイターは使えない。理由はサーバーコンソールに出ている。",
	["noaction"] = "ジムクリエイターでその操作は許可されていない。",
	["noownertoremove"] = "このジムにオーナーはいない。",
	["ownerremoved"] = "%s がまた売りに出た。オーナーは %s だった。",

	["boughtentry"] = "%d 分のトレーニング料を払った。",
	["boughtpass"] = "%d日パスを買った。",
	["boughtitem"] = "%dx %s を買った。",
	["boughtgym"] = "このジムは自分のものになった。",
	["usedpass"] = "パスはあと %d 日有効だ。",
	["withdrew"] = "ジムから $%d 引き出した。",
	["transferred"] = "このジムは %s のものになった。",
	["gotgym"] = "このジムの新しいオーナーになった。",
	["soldgym"] = "ジムを $%d で売った。",
	["pricingsaved"] = "料金を保存した。",
	["shopsaved"] = "サプリショップを保存した。",
	["sellnote"] = "ジムの価値の %d%% と、レジに残っている分を受け取れる。",

	["needname"] = "ジムには名前が必要だ。",
	["needentry"] = "ジムには入口ポイントが必要だ。",
	["machinelimit"] = "このジムは満杯だ。%s 台のマシンは保存されなかった -- 上限は %s 台。",
	["gymsaved"] = "%s を保存した。",
	["gymremoved"] = "%s を削除した。",
	["keyselect"] = "位置を選ぶ",
	["keyplace"] = "ここに置く",
	["keymove"] = "ポイントを動かす",
	["keyrotate"] = "回転",
	["keyheight"] = "上下に動かす",
	["keycancel"] = "キャンセル",
	["keygizmomode"] = "移動か回転か",
	["keyspacelocal"] = "オブジェクト軸",
	["keyspaceworld"] = "ワールド軸",
	["keyplacemode"] = "ギズモか視点指定か",
	["keyendpreview"] = "クリエイターに戻る",
	["pointentry"] = "ジム入口ポイント",
	["pointmanagment"] = "ジム管理ポイント",
	["pointstore"] = "サプリショップポイント",
	["pointped"] = "受付Ped",
	["nopermission"] = "その操作は許可されていない。",
	["exercisetoosoon"] = "まずは息を整えよう。",
	["statsloading"] = "少し待って、トレーニング記録を読み込み中だ。",

	-- フロアでのトレーニング、Config.AnywhereExercises を参照。
	["alreadytraining"] = "すでにトレーニング中だ。",
	["anywhereoff"] = "ここではフロアでのトレーニングはオフだ。",
	["anywhereonlygym"] = "ここでやるにはジムの中にいる必要がある。",
	["anywherenotready"] = "まず地面の上で立ち止まろう。",
	["anywhereunknown"] = "%s はフロアではできない。",
	["anywherelist"] = "フロアでできるのは: %s",
	["anywherehow"] = "/%s <種目> と入力しよう",
	["gymworkoutkey"] = "フロアでトレーニング",
	["placingcancelled"] = "設置をキャンセルした。",
	["previewing"] = "ジムを見て回っている",
	["pedmodelbad"] = "Ped %s はこのサーバーで読み込めない。代わりに %s を使う。",
	["placemachinesub"] = "F でギズモと視点指定を切り替え。数値はいつでも入力できる。",
	["energytootired"] = "疲れすぎてトレーニングできない。少し休もう。",
	["cardfailed"] = "開くときに何かおかしくなった。マシンからは降りたので、もう一度試そう。",
	["statdecay"] = "%s をしばらく鍛えていない。レベル %s から %s に落ちた。",
	["activityxp"] = "%s、+%s xp。",

	["cameraskey"] = "トレーニング中にカメラ切替",
	["camgame"] = "自分のカメラ",
	["camfront"] = "正面から",
	["camside"] = "横から",
	["camclose"] = "アップ",
	["camlow"] = "ローアングル",
	["camtop"] = "真上から",
	["camhead"] = "頭の上から",
	["camsled"] = "スレッド沿い",
	["cambar"] = "バーに寄せて",
	["camfeet"] = "足元に寄せて",
	["camhigh"] = "ハイアングル",
	["camwide"] = "ワイド",
	["camback"] = "後ろから",
	["camlegs"] = "脚に寄せて",
	["camrail"] = "レール沿い",
	["camshoulder"] = "肩越し",
	["camface"] = "顔の正面",
	["energyback"] = "効いた、体力が少し戻った。",

	["supplementon"] = "%s。効いてきた。",
	["supplementoff"] = "%s の効果が切れた。",
	["supplementcrash"] = "%s の効果が切れて、一気にきつくなってきた。",
	["supplementmax"] = "今はもう十分だ。まず効果が切れるのを待とう。",
	["supplementnotraining"] = "マシンの上でしか意味がない。",
	["supplementcarried"] = "キープした。力尽きた瞬間に%sが助けてくれる。",
	["supplementfull"] = "まだそこまで疲れていない。",

	["specaddress"] = "住所",
	["specmachines"] = "マシン",
	["specpasses"] = "有効なパス",
	["specbalance"] = "レジの中",
	["specstore"] = "サプリショップ",
	["yes"] = "はい",
	["no"] = "いいえ",
}
