Locales = Locales or {}

Locales['jp'] = {
    -- NPC & Blip
    npc_label = '自動車教習所',
    npc_interact = '自動車教習所',
    press_e_to_interact = '[E] 自動車教習所',

    -- Notifications
    not_enough_money = 'お金が足りません！必要額: $%s',
    exam_paid = '$%s支払い完了。試験開始...',
    exam_cancelled = '運転試験がキャンセルされました。$%s返金されました。',
    theory_passed = 'おめでとうございます！学科試験に合格しました。実技試験を受けることができます。',
    theory_failed = '試験に不合格でした。スコア: %s%%。$%s返金されました。',
    theory_failed_no_refund = '試験に不合格でした。スコア: %s%%。最低%s%%が必要です。',
    practical_passed = 'おめでとうございます！実技試験に合格しました！免許証が発行されました。',
    practical_failed = '実技試験に不合格でした。再挑戦できます。',
    invalid_license_type = '無効な免許タイプです！',
    theory_required = '先に学科試験に合格する必要があります！',
    no_practical_config = '実技試験の設定が見つかりません！',
    cant_exit_vehicle = '実技試験中は車両から降りることができません！',

    -- Practical Exam Messages
    practical_started = '実技試験開始！チェックポイントへ向かってください。制限速度: %s km/h',
    checkpoint_completed = 'チェックポイント%s完了！',
    speed_limit_exceeded = '速度超過！ペナルティポイント: %s/%s',
    speed_limit_increased = '制限速度が%s km/hに増加しました！',
    vehicle_damaged = '車両損傷！+1ペナルティポイント',
    max_penalty_reached = '最大ペナルティポイントに達しました！試験中止。',
    time_left_1min = '残り1分！',
    time_left_30sec = '残り30秒！',
    time_left_10sec = '残り10秒！',
    time_expired = '時間切れ！試験中止。',
    too_far_from_checkpoint = 'チェックポイントから離れすぎました！試験中止。',
    vehicle_destroyed = '車両が破壊されました！試験中止。',
    practical_passed_msg = 'おめでとうございます！実技試験に合格しました！',
    practical_failed_msg = '試験中止！最大ペナルティポイントに達しました。',

    -- Animation Messages
    pedestrian_warning = '横断歩道に注意してください！',
    traffic_light_warning = '信号機を確認してください！赤信号で停止！',
    traffic_light_info = '信号機に注意してください！',
    animal_warning = '警告！道路に犬や他の動物がいる可能性があります！',
    animal_info = '道路の動物に注意してください！',
    check_left = '道路に入る前に左を確認してください！',
    check_right = '右を確認してください！',
    check_left_again = 'もう一度左を確認してください！',
    check_safe = '安全です、道路に入れます！',
    check_reminder = '道路に入る時は左右の確認を忘れずに！',

    -- UI Text
    ui_start_theory = '学科開始',
    ui_driver_exam = '運転試験',
    ui_need_theory = '試験を受けるには',
    ui_complete_theory = '学科を完了する必要があります',
    ui_info = '情報',
    ui_one_answer = '正解は1つだけです。',
    ui_question = '問題 #%s',
    ui_incomplete = '未完了！',
    ui_answer_all = '提出前にすべての質問に回答してください。',
    ui_theory_info = '学科',
    ui_study_questions = '以下の問題と正解を学習してください。',

    -- License Types
    license_car = '自動車',
    license_motorcycle = 'オートバイ',
    license_truck = 'トラック',
    license_helicopter = 'ヘリコプター',
    license_plane = '飛行機',
    license_boat = 'ボート',

    -- Main UI
    ui_driving_school = '自動車',
    ui_school = '教習所',
    ui_description = '運転免許を取得して、安全に運転しましょう。',
    ui_submit_exam = '試験提出',
    ui_close = '閉じる',

    -- License Cards
    ui_car_title = '自動車',
    ui_motorcycle_title = 'オートバイ',
    ui_truck_title = 'トラック',
    ui_helicopter_title = 'ヘリコプター',
    ui_plane_title = '飛行機',
    ui_boat_title = 'ボート',

    -- Practical HUD
    ui_chance = 'チャンス',
    ui_time = '時間',
    ui_checkpoint = 'チェックポイント',
    ui_penalty = 'ペナルティ',
    ui_max_speed = '最高速度',
    ui_practical_exam = '実技試験',
    ui_complete_tasks = '実技試験に合格するには、以下のすべてのタスクを完了してください。',

    -- Results
    ui_passed = '合格',
    ui_failed = '不合格',
    ui_your_score = 'あなたのスコア:',
    ui_passed_desc = 'おめでとうございます！試験に合格しました。',
    ui_failed_desc = '試験に不合格でした。もう一度お試しください。',

    -- Console Messages
    console_license_given = '[自動車教習所] %s - %s免許発行',

    -- Web UI
    Web = {
        web_driving = '自動車',
        web_school = '教習所',
        web_description = '運転免許を取得して、安全に運転しましょう。学科試験と実技試験を完了して免許を取得してください。',
        web_submit_exam = '試験提出',
        web_chance = 'チャンス',
        web_time = '時間',
        web_checkpoint = 'チェックポイント',
        web_penalty = 'ペナルティ',
        web_max_speed = '最高速度',
        web_practical_exam = '実技試験',
        web_complete_tasks = '実技試験に合格するには、以下のすべてのタスクを完了してください。',
        web_passed = '合格',
        web_failed = '不合格',
        web_your_score = 'あなたのスコア:',
        web_passed_desc = 'おめでとうございます！試験に合格しました。',
        web_failed_desc = '試験に不合格でした。もう一度お試しください。',
        web_close = '閉じる',
        web_car_title = '自動車',
        web_car_desc = '乗用車と軽トラックの標準運転免許。',
        web_motorcycle_title = 'オートバイ',
        web_motorcycle_desc = 'オートバイと二輪車を運転するために必要な免許。',
        web_truck_title = 'トラック',
        web_truck_desc = 'トラック、トレーラー、商用輸送用の大型車両免許。',
        web_helicopter_title = 'ヘリコプター',
        web_helicopter_desc = '回転翼航空機を操縦するためのヘリコプターパイロット免許。',
        web_plane_title = '飛行機',
        web_plane_desc = '固定翼航空機を操縦するための自家用操縦士免許。',
        web_boat_title = 'ボート',
        web_boat_desc = '船舶と海洋船舶を操縦するためのボート免許。',
        web_start_theory = '学科開始',
        web_theory_passed = '学科合格',
        web_need_theory = '試験を受けるには',
        web_complete_theory = '学科を完了する必要があります',
        web_driver_exam = '運転試験',
        web_already_passed = '既に合格',
        web_license_obtained = 'この免許は既に取得済みです。',
        web_license_complete = '免許完了',
        web_info = '情報:',
        web_one_answer = '正解は1つだけです。',
        web_question = '質問 #%s:',
        web_start_engine = 'エンジンを始動する',
        web_reach_checkpoint = 'チェックポイント %s/%s に到達'
    },

    -- Questions
    Questions = {
        moto = {
            {
                question = 'オートバイ運転時に必須の保護具は何ですか？',
                answers = {'ヘルメット、グローブ、ブーツ', 'ヘルメットのみ', 'ヘルメットとジャケット', '必要なし'},
                correct = 1
            },
            {
                question = 'オートバイで車線間を走行できますか？',
                answers = {'いいえ、禁止されています', 'はい、渋滞時のみ', '緊急時のみ', 'はい、いつでも'},
                correct = 1
            },
            {
                question = 'オートバイの駐車ルールは何ですか？',
                answers = {'垂直に駐車、歩道を傷つけない', '水平に駐車可能', 'どこでも駐車可能', '駐車不可'},
                correct = 1
            },
            {
                question = '夜間走行時に使用するライトは？',
                answers = {'ハイビームを点灯', 'ロービームで十分', '後部ライトのみ', 'ライトは消してよい'},
                correct = 1
            },
            {
                question = 'タイヤ空気圧のチェック頻度は？',
                answers = {'使用前毎回', '週1回', '月1回', '年1回'},
                correct = 1
            },
            {
                question = 'オートバイの高速道路での制限速度は？',
                answers = {'120 km/h', '130 km/h', '140 km/h', '150 km/h'},
                correct = 1
            },
            {
                question = '同乗者を乗せられる最低年齢は？',
                answers = {'12歳', '14歳', '16歳', '18歳'},
                correct = 1
            },
            {
                question = 'ブレーキング時の正しい技術は？',
                answers = {'前ブレーキ70%、後ブレーキ30%', '前ブレーキのみ', '後ブレーキのみ', 'エンジンブレーキ'},
                correct = 1
            },
            {
                question = 'カーブでの正しい行動は？',
                answers = {'体を内側に傾け、速度を落とす', '通常速度で継続', '加速する', '関係ない'},
                correct = 1
            },
            {
                question = 'オートバイ運転時のアルコール制限は？',
                answers = {'0.00パーミル（完全禁止）', '0.05パーミル', '0.10パーミル', '0.20パーミル'},
                correct = 1
            },
            {
                question = '雨天時に保つべき距離は？',
                answers = {'通常の2倍の距離', '通常の距離で十分', '近くを走行可能', '関係ない'},
                correct = 1
            },
            {
                question = 'ハザードランプを点灯するのはいつ？',
                answers = {'緊急時と低速走行時', '常に点灯', '絶対に点灯しない', '夜間のみ'},
                correct = 1
            }
        },

        car = {
            {
                question = '市街地での制限速度は？',
                answers = {'50 km/h', '60 km/h', '70 km/h', '80 km/h'},
                correct = 1
            },
            {
                question = '赤信号での正しい行動は？',
                answers = {'停止する', '減速する', '続行する', '左折する'},
                correct = 1
            },
            {
                question = 'シートベルト着用は義務ですか？',
                answers = {'はい、運転者と全乗客', '運転者のみ', '前席のみ', 'いいえ'},
                correct = 1
            },
            {
                question = '高速道路での制限速度は？',
                answers = {'120 km/h', '130 km/h', '140 km/h', '150 km/h'},
                correct = 1
            },
            {
                question = '運転時のアルコール制限は？',
                answers = {'0.05パーミル', '0.00パーミル', '0.10パーミル', '0.20パーミル'},
                correct = 1
            },
            {
                question = '駐車中にエンジンをかけたままにできますか？',
                answers = {'いいえ、公害の原因になります', 'はい、短時間なら', '冬のみ', '関係ない'},
                correct = 1
            },
            {
                question = '駐車時の角からの最小距離は？',
                answers = {'5メートル', '3メートル', '1メートル', '関係ない'},
                correct = 1
            },
            {
                question = '運転中の携帯電話使用は禁止されていますか？',
                answers = {'はい、完全禁止', 'ヘッドホンのみ許可', '停止中のみ', 'いいえ、許可されています'},
                correct = 1
            },
            {
                question = 'どの車線から追い越しをしますか？',
                answers = {'左車線から追い越す', '右車線から追い越す', '両方の車線から', '関係ない'},
                correct = 1
            },
            {
                question = '右折時に使用する合図は？',
                answers = {'右ウインカー', '左ウインカー', 'ハザードランプ', '合図不要'},
                correct = 1
            },
            {
                question = 'チャイルドシート義務は何歳まで？',
                answers = {'12歳または135cmまで', '6歳まで', '10歳まで', '義務ではない'},
                correct = 1
            },
            {
                question = 'タイヤの最小溝深さは？',
                answers = {'1.6 mm', '2.0 mm', '3.0 mm', '関係ない'},
                correct = 1
            }
        },

        truck = {
            {
                question = 'トラックの市街地での制限速度は？',
                answers = {'50 km/h', '60 km/h', '70 km/h', '80 km/h'},
                correct = 1
            },
            {
                question = '赤信号での正しい行動は？',
                answers = {'停止する', '減速する', '続行する', '左折する'},
                correct = 1
            },
            {
                question = 'トラックでのシートベルト着用は義務ですか？',
                answers = {'はい、運転者と全乗客', '運転者のみ', '前席のみ', 'いいえ'},
                correct = 1
            },
            {
                question = 'トラックの高速道路での制限速度は？',
                answers = {'90 km/h', '80 km/h', '100 km/h', '110 km/h'},
                correct = 1
            },
            {
                question = 'トラック運転時のアルコール制限は？',
                answers = {'0.00パーミル（営業車両）', '0.05パーミル', '0.10パーミル', '0.20パーミル'},
                correct = 1
            },
            {
                question = '駐車中にエンジンをかけたままにできますか？',
                answers = {'いいえ、公害の原因になります', 'はい、短時間なら', '冬のみ', '関係ない'},
                correct = 1
            },
            {
                question = '操作中に死角を確認すべきですか？',
                answers = {'はい、非常に重要', 'いいえ、必要ない', '夜間のみ', '関係ない'},
                correct = 1
            },
            {
                question = '運転中の携帯電話使用は禁止されていますか？',
                answers = {'はい、完全禁止', 'ヘッドホンのみ許可', '停止中のみ', 'いいえ、許可されています'},
                correct = 1
            },
            {
                question = '下り坂での正しい行動は？',
                answers = {'低速ギアを使用', 'ニュートラルにする', 'エンジンを切る', '加速する'},
                correct = 1
            },
            {
                question = '右折時にトラックはどちらに振るべき？',
                answers = {'広いカーブのため左に振る', '狭いカーブのため右に振る', '直接曲がる', '関係ない'},
                correct = 1
            },
            {
                question = 'タコグラフの目的は？',
                answers = {'運転時間と休憩時間を記録', '速度を表示', '燃料を測定', 'ラジオを再生'},
                correct = 1
            },
            {
                question = 'トラックの最小タイヤ溝深さは？',
                answers = {'1.6 mm', '2.0 mm', '3.0 mm', '関係ない'},
                correct = 1
            }
        },

        helicopter = {
            {
                question = '人口密集地域上空の最低安全高度は？',
                answers = {'500フィート', '300フィート', '1000フィート', '100フィート'},
                correct = 1
            },
            {
                question = 'ヘリコプターエンジン始動前に確認すべきことは？',
                answers = {'ローターエリア確認、燃料レベル、操縦装置', '燃料レベルのみ', 'ローターエリアのみ', '特になし'},
                correct = 1
            },
            {
                question = 'ヘリコプターのオートローテーションとは？',
                answers = {'エンジン出力なしの緊急着陸', '通常飛行モード', '離陸手順', '駐機モード'},
                correct = 1
            },
            {
                question = 'パイロットの操作なしでヘリコプターが回転する原因は？',
                answers = {'メインローターのトルク効果', '風のみ', '重量配分', '燃料消費'},
                correct = 1
            },
            {
                question = 'テールローターの目的は？',
                answers = {'メインローターのトルクを打ち消す', '速度を上げる', '緊急ブレーキ', '燃料効率'},
                correct = 1
            },
            {
                question = 'ヘリコプターにとって最も危険な気象条件は？',
                answers = {'強風と突風', '小雨', '晴天', '低温'},
                correct = 1
            },
            {
                question = '航空用語でVNEとは？',
                answers = {'超えてはならない速度', '非常に正常なエンジン', '視覚航法装置', '垂直航法入力'},
                correct = 1
            },
            {
                question = 'ホバリング中にエンジンが故障したら？',
                answers = {'コレクティブを下げ、オートローテーション実行', 'コレクティブを上げる', 'すべてのシステムを切る', '飛び降りる'},
                correct = 1
            },
            {
                question = '着陸時の正しい進入角度は？',
                answers = {'浅い進入角度', '垂直降下', '非常に急な角度', '角度は関係ない'},
                correct = 1
            },
            {
                question = '飛行中に搭載必須の書類は？',
                answers = {'パイロット免許、航空機登録、耐空証明', 'パイロット免許のみ', '登録のみ', '書類不要'},
                correct = 1
            },
            {
                question = 'ヘリコプター飛行での地面効果とは？',
                answers = {'地面近くで揚力増加', '地面近くで揚力減少', '地面近くで効果なし', '地面近くでエンジンブースト'},
                correct = 1
            },
            {
                question = 'ヘリコプターパイロットのアルコール制限は？',
                answers = {'0.00パーミル（完全禁止）', '0.05パーミル', '0.02パーミル', '0.08パーミル'},
                correct = 1
            }
        },

        plane = {
            {
                question = '飛行機のエルロンの目的は？',
                answers = {'ロール運動を制御', 'ピッチを制御', 'ヨーを制御', '速度を上げる'},
                correct = 1
            },
            {
                question = '高度計は何を測定する？',
                answers = {'海抜高度', '速度', '方向', '燃料レベル'},
                correct = 1
            },
            {
                question = '航空用語で失速とは？',
                answers = {'高迎角による揚力喪失', 'エンジン故障', '着陸手順', '通常飛行'},
                correct = 1
            },
            {
                question = 'VFR飛行の最低視程は？',
                answers = {'3法定マイル', '1法定マイル', '5法定マイル', '最低なし'},
                correct = 1
            },
            {
                question = '着陸時にフラップは何をする？',
                answers = {'揚力と抗力を増加させ低速着陸', '速度を上げる', '航空機を回転', '何もしない'},
                correct = 1
            },
            {
                question = 'ラダーの目的は？',
                answers = {'ヨー運動を制御', 'ロールを制御', 'ピッチを制御', '速度を制御'},
                correct = 1
            },
            {
                question = 'プリフライト点検で確認すべきことは？',
                answers = {'燃料、オイル、操縦面、タイヤ', '燃料のみ', 'エンジンのみ', '特になし'},
                correct = 1
            },
            {
                question = 'ATISとは？',
                answers = {'自動ターミナル情報サービス', '航空交通情報システム', '航空機技術情報', '航空訓練情報'},
                correct = 1
            },
            {
                question = 'トラフィックパターンの高度は？',
                answers = {'1000フィートAGL', '500フィートAGL', '2000フィートAGL', '5000フィートAGL'},
                correct = 1
            },
            {
                question = 'トランスポンダーコード7700の意味は？',
                answers = {'緊急事態', '無線故障', 'ハイジャック', '通常運用'},
                correct = 1
            },
            {
                question = 'エンジン故障時の正しい対応は？',
                answers = {'最良滑空速度を維持、着陸地点を探す', 'パニックで脱出', '無視して継続', 'フルスロットル'},
                correct = 1
            },
            {
                question = 'パイロットのアルコール制限は？',
                answers = {'0.00パーミルかつ8時間ルール', '0.05パーミル', '0.02パーミル', '制限なし'},
                correct = 1
            }
        },

        boat = {
            {
                question = 'ボートの「左舷」はどちら側？',
                answers = {'左側', '右側', '前', '後ろ'},
                correct = 1
            },
            {
                question = 'ボートの「右舷」はどちら側？',
                answers = {'右側', '左側', '前', '後ろ'},
                correct = 1
            },
            {
                question = '左舷の航海灯の色は？',
                answers = {'赤', '緑', '白', '青'},
                correct = 1
            },
            {
                question = '右舷の航海灯の色は？',
                answers = {'緑', '赤', '白', '黄'},
                correct = 1
            },
            {
                question = 'エンジン始動前に確認すべきことは？',
                answers = {'燃料、オイル、安全装備', 'すぐに出発', '燃料のみ確認', '特になし'},
                correct = 1
            },
            {
                question = '泳いでいる人からの最低安全距離は？',
                answers = {'50メートル', '10メートル', '5メートル', '最低なし'},
                correct = 1
            },
            {
                question = '優先権があるのはヨットかモーターボートか？',
                answers = {'ヨット', 'モーターボート', '大きい船', '速い船'},
                correct = 1
            },
            {
                question = '落水者がいた場合の対応は？',
                answers = {'浮具を投げ、位置をマーク、引き返す', '継続', '警察に電話するのみ', '無視'},
                correct = 1
            },
            {
                question = 'ボートに必要な安全装備は？',
                answers = {'全乗客分の救命胴衣', '船長分のみ', '緊急時のみ', '不要'},
                correct = 1
            },
            {
                question = '長い汽笛1回の意味は？',
                answers = {'警告信号', '左折', '右折', '停止'},
                correct = 1
            },
            {
                question = '港/マリーナでの速度制限は？',
                answers = {'引き波なし/低速', '全速許可', '50ノット', '制限なし'},
                correct = 1
            },
            {
                question = 'ボート操縦者のアルコール制限は？',
                answers = {'0.05パーミル以下（地域による）', '0.10パーミル', '0.20パーミル', '制限なし'},
                correct = 1
            }
        }
    }
}
