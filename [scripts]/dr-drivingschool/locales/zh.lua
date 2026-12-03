Locales = Locales or {}

Locales['zh'] = {
    -- NPC & Blip
    npc_label = '驾校',
    npc_interact = '驾校',
    press_e_to_interact = '[E] 驾校',

    -- Notifications
    not_enough_money = '钱不够！需要：$%s',
    exam_paid = '已支付$%s。开始考试...',
    exam_cancelled = '驾照考试已取消。已退款$%s。',
    theory_passed = '恭喜！您通过了理论考试。现在可以参加实践考试。',
    theory_failed = '您未通过考试。您的分数：%s%%。已退款$%s。',
    theory_failed_no_refund = '您未通过考试。您的分数：%s%%。至少需要%s%%。',
    practical_passed = '恭喜！您通过了实践考试！您的驾照已颁发。',
    practical_failed = '您未通过实践考试。您可以再试一次。',
    invalid_license_type = '无效的驾照类型！',
    theory_required = '您必须先通过理论考试！',
    no_practical_config = '未找到实践考试设置！',
    cant_exit_vehicle = '实践考试期间不能下车！',

    -- Practical Exam Messages
    practical_started = '实践考试开始！前往检查点。限速：%s公里/小时',
    checkpoint_completed = '检查点%s完成！',
    speed_limit_exceeded = '超速！扣分：%s/%s',
    speed_limit_increased = '限速提高到%s公里/小时！',
    vehicle_damaged = '车辆损坏！+1扣分',
    max_penalty_reached = '达到最大扣分！考试取消。',
    time_left_1min = '还剩最后1分钟！',
    time_left_30sec = '还剩最后30秒！',
    time_left_10sec = '还剩最后10秒！',
    time_expired = '时间到！考试取消。',
    too_far_from_checkpoint = '您离检查点太远了！考试取消。',
    vehicle_destroyed = '车辆损毁！考试取消。',
    practical_passed_msg = '恭喜！您通过了实践考试！',
    practical_failed_msg = '考试取消！达到最大扣分。',

    -- Animation Messages
    pedestrian_warning = '注意人行横道！',
    traffic_light_warning = '注意交通灯！红灯停！',
    traffic_light_info = '注意交通灯！',
    animal_warning = '警告！道路上可能有狗或其他动物！',
    animal_info = '注意道路上的动物！',
    check_left = '进入道路前检查左侧！',
    check_right = '检查右侧！',
    check_left_again = '再次检查左侧！',
    check_safe = '安全，可以进入道路！',
    check_reminder = '进入道路时别忘了左右查看！',

    -- UI Text
    ui_start_theory = '开始理论',
    ui_driver_exam = '驾照考试',
    ui_need_theory = '要参加考试',
    ui_complete_theory = '需要完成理论',
    ui_info = '信息',
    ui_one_answer = '只有一个答案是正确的。',
    ui_question = '问题 #%s',
    ui_incomplete = '未完成！',
    ui_answer_all = '提交前请回答所有问题。',
    ui_theory_info = '理论',
    ui_study_questions = '学习以下问题和正确答案。',

    -- License Types
    license_car = '汽车',
    license_motorcycle = '摩托车',
    license_truck = '卡车',
    license_helicopter = '直升机',
    license_plane = '飞机',
    license_boat = '船',

    -- Main UI
    ui_driving_school = '驾驶',
    ui_school = '学校',
    ui_description = '获取驾照，安全上路。',
    ui_submit_exam = '提交考试',
    ui_close = '关闭',

    -- License Cards
    ui_car_title = '汽车',
    ui_motorcycle_title = '摩托车',
    ui_truck_title = '卡车',
    ui_helicopter_title = '直升机',
    ui_plane_title = '飞机',
    ui_boat_title = '船',

    -- Practical HUD
    ui_chance = '机会',
    ui_time = '时间',
    ui_checkpoint = '检查点',
    ui_penalty = '扣分',
    ui_max_speed = '最高速度',
    ui_practical_exam = '实践考试',
    ui_complete_tasks = '完成以下所有任务以通过实践考试。',

    -- Results
    ui_passed = '通过',
    ui_failed = '未通过',
    ui_your_score = '您的分数：',
    ui_passed_desc = '恭喜！您已成功完成考试。',
    ui_failed_desc = '您未通过考试。请再试一次。',

    -- Console Messages
    console_license_given = '[驾校] %s - %s驾照已颁发',

    -- Web UI
    Web = {
        web_driving = '驾驶',
        web_school = '学校',
        web_description = '获取驾照，安全上路。完成理论考试和实践驾驶测试以获得驾照。',
        web_submit_exam = '提交考试',
        web_chance = '机会',
        web_time = '时间',
        web_checkpoint = '检查点',
        web_penalty = '扣分',
        web_max_speed = '最高速度',
        web_practical_exam = '实践考试',
        web_complete_tasks = '完成以下所有任务以通过实践考试。',
        web_passed = '通过',
        web_failed = '未通过',
        web_your_score = '您的分数：',
        web_passed_desc = '恭喜！您已成功完成考试。',
        web_failed_desc = '您未通过考试。请再试一次。',
        web_close = '关闭',
        web_car_title = '汽车',
        web_car_desc = '乘用车和轻型卡车的标准驾照。',
        web_motorcycle_title = '摩托车',
        web_motorcycle_desc = '驾驶摩托车和两轮车所需的驾照。',
        web_truck_title = '卡车',
        web_truck_desc = '卡车、拖车和商业运输的重型车辆驾照。',
        web_helicopter_title = '直升机',
        web_helicopter_desc = '操作旋翼飞行器的直升机飞行员执照。',
        web_plane_title = '飞机',
        web_plane_desc = '操作固定翼飞机的私人飞行员执照。',
        web_boat_title = '船',
        web_boat_desc = '操作船只和海洋船舶的船舶驾照。',
        web_start_theory = '开始理论',
        web_theory_passed = '理论通过',
        web_need_theory = '要参加考试',
        web_complete_theory = '需要完成理论',
        web_driver_exam = '驾照考试',
        web_already_passed = '已通过',
        web_license_obtained = '您已获得此驾照。',
        web_license_complete = '驾照完成',
        web_info = '信息:',
        web_one_answer = '只有一个答案是正确的。',
        web_question = '问题 #%s:',
        web_start_engine = '启动引擎',
        web_reach_checkpoint = '到达检查点 %s/%s'
    },

    -- Questions
    Questions = {
        moto = {
            {
                question = '骑摩托车时哪些防护装备是强制性的？',
                answers = {'头盔、手套、靴子', '仅头盔', '头盔和夹克', '不需要'},
                correct = 1
            },
            {
                question = '摩托车可以在车道之间穿行吗？',
                answers = {'不可以，禁止', '可以，如果交通拥堵', '仅在紧急情况下', '可以，随时'},
                correct = 1
            },
            {
                question = '停放摩托车应遵循什么规则？',
                answers = {'垂直停放，不损坏人行道', '可以水平停放', '可以停在任何地方', '不能停放'},
                correct = 1
            },
            {
                question = '夜间骑行应使用什么灯？',
                answers = {'应打开远光灯', '近光灯足够', '仅后灯', '可以关灯'},
                correct = 1
            },
            {
                question = '多久检查一次轮胎气压？',
                answers = {'每次使用前', '每周一次', '每月一次', '每年一次'},
                correct = 1
            },
            {
                question = '摩托车在高速公路上的限速是多少？',
                answers = {'120公里/小时', '130公里/小时', '140公里/小时', '150公里/小时'},
                correct = 1
            },
            {
                question = '载客的最低年龄限制是多少？',
                answers = {'12岁', '14岁', '16岁', '18岁'},
                correct = 1
            },
            {
                question = '制动时应使用什么技术？',
                answers = {'前刹车70%，后刹车30%', '仅前刹车', '仅后刹车', '发动机制动'},
                correct = 1
            },
            {
                question = '过弯时应该怎么做？',
                answers = {'身体向内倾斜，减速', '保持正常速度', '加速', '无所谓'},
                correct = 1
            },
            {
                question = '骑摩托车时的酒精限制是多少？',
                answers = {'0.00千分之（完全禁止）', '0.05千分之', '0.10千分之', '0.20千分之'},
                correct = 1
            },
            {
                question = '雨天应保持多少距离？',
                answers = {'正常距离的两倍', '正常距离足够', '可以跟得很近', '无所谓'},
                correct = 1
            },
            {
                question = '什么时候应该打开危险警示灯？',
                answers = {'紧急情况和慢速行驶时', '应该一直开着', '绝不应该开', '仅在夜间'},
                correct = 1
            }
        },

        car = {
            {
                question = '城市内的限速是多少？',
                answers = {'50公里/小时', '60公里/小时', '70公里/小时', '80公里/小时'},
                correct = 1
            },
            {
                question = '红灯时应该怎么做？',
                answers = {'停车', '减速', '继续', '左转'},
                correct = 1
            },
            {
                question = '系安全带是强制性的吗？',
                answers = {'是的，驾驶员和所有乘客', '仅驾驶员', '仅前排', '否'},
                correct = 1
            },
            {
                question = '高速公路上的限速是多少？',
                answers = {'120公里/小时', '130公里/小时', '140公里/小时', '150公里/小时'},
                correct = 1
            },
            {
                question = '驾驶时的酒精限制是多少？',
                answers = {'0.05千分之', '0.00千分之', '0.10千分之', '0.20千分之'},
                correct = 1
            },
            {
                question = '停车时可以让发动机继续运转吗？',
                answers = {'不可以，会造成污染', '可以，短时间', '仅在冬天', '无所谓'},
                correct = 1
            },
            {
                question = '停车时距离拐角的最小距离是多少？',
                answers = {'5米', '3米', '1米', '无所谓'},
                correct = 1
            },
            {
                question = '驾驶时使用手机是禁止的吗？',
                answers = {'是的，绝对禁止', '仅允许使用耳机', '仅在停车时', '不，是允许的'},
                correct = 1
            },
            {
                question = '应该从哪条车道超车？',
                answers = {'从左车道超车', '从右车道超车', '从两条车道都可以', '无所谓'},
                correct = 1
            },
            {
                question = '右转时应使用什么信号？',
                answers = {'右转向灯', '左转向灯', '危险警示灯', '不需要信号'},
                correct = 1
            },
            {
                question = '儿童座椅强制使用到几岁？',
                answers = {'12岁或135厘米', '6岁', '10岁', '非强制'},
                correct = 1
            },
            {
                question = '轮胎花纹的最小深度是多少？',
                answers = {'1.6毫米', '2.0毫米', '3.0毫米', '无所谓'},
                correct = 1
            }
        },

        truck = {
            {
                question = '卡车在城市内的限速是多少？',
                answers = {'50公里/小时', '60公里/小时', '70公里/小时', '80公里/小时'},
                correct = 1
            },
            {
                question = '红灯时应该怎么做？',
                answers = {'停车', '减速', '继续', '左转'},
                correct = 1
            },
            {
                question = '卡车内系安全带是强制性的吗？',
                answers = {'是的，驾驶员和所有乘客', '仅驾驶员', '仅前排', '否'},
                correct = 1
            },
            {
                question = '卡车在高速公路上的限速是多少？',
                answers = {'90公里/小时', '80公里/小时', '100公里/小时', '110公里/小时'},
                correct = 1
            },
            {
                question = '驾驶卡车时的酒精限制是多少？',
                answers = {'0.00千分之（商用车辆）', '0.05千分之', '0.10千分之', '0.20千分之'},
                correct = 1
            },
            {
                question = '停车时可以让发动机继续运转吗？',
                answers = {'不可以，会造成污染', '可以，短时间', '仅在冬天', '无所谓'},
                correct = 1
            },
            {
                question = '操作时应该注意盲区吗？',
                answers = {'是的，非常重要', '不，不需要', '仅在夜间', '无所谓'},
                correct = 1
            },
            {
                question = '驾驶时使用手机是禁止的吗？',
                answers = {'是的，绝对禁止', '仅允许使用耳机', '仅在停车时', '不，是允许的'},
                correct = 1
            },
            {
                question = '下坡时应该怎么做？',
                answers = {'使用低档', '挂空档', '关闭发动机', '加速'},
                correct = 1
            },
            {
                question = '右转时卡车应该向哪边偏移？',
                answers = {'向左偏移以便大转弯', '向右偏移以便小转弯', '直接转弯', '无所谓'},
                correct = 1
            },
            {
                question = '行车记录仪的用途是什么？',
                answers = {'记录驾驶和休息时间', '显示速度', '测量燃油', '播放收音机'},
                correct = 1
            },
            {
                question = '卡车轮胎花纹的最小深度是多少？',
                answers = {'1.6毫米', '2.0毫米', '3.0毫米', '无所谓'},
                correct = 1
            }
        },

        helicopter = {
            {
                question = '在人口稠密区域上空的最低安全高度是多少？',
                answers = {'500英尺', '300英尺', '1000英尺', '100英尺'},
                correct = 1
            },
            {
                question = '启动直升机发动机前应检查什么？',
                answers = {'旋翼区域无障碍物、燃油量、操纵装置', '仅燃油量', '仅旋翼区域', '没什么特别的'},
                correct = 1
            },
            {
                question = '直升机的自转是什么？',
                answers = {'无发动机动力的紧急着陆', '正常飞行模式', '起飞程序', '停机模式'},
                correct = 1
            },
            {
                question = '什么导致直升机在没有飞行员输入时旋转？',
                answers = {'主旋翼的扭矩效应', '仅风', '重量分布', '燃油消耗'},
                correct = 1
            },
            {
                question = '尾旋翼的用途是什么？',
                answers = {'抵消主旋翼扭矩', '增加速度', '紧急制动', '燃油效率'},
                correct = 1
            },
            {
                question = '对直升机最危险的天气条件是什么？',
                answers = {'强阵风', '小雨', '晴天', '低温'},
                correct = 1
            },
            {
                question = '航空术语VNE是什么意思？',
                answers = {'永不超过速度', '非常正常的发动机', '目视导航设备', '垂直导航入口'},
                correct = 1
            },
            {
                question = '悬停时发动机故障该怎么办？',
                answers = {'降低总距，执行自转', '拉高总距', '关闭所有系统', '跳出'},
                correct = 1
            },
            {
                question = '着陆的正确进近角度是什么？',
                answers = {'浅进近角度', '垂直下降', '非常陡的角度', '角度无所谓'},
                correct = 1
            },
            {
                question = '飞行期间必须携带哪些文件？',
                answers = {'飞行员执照、航空器登记、适航证书', '仅飞行员执照', '仅登记', '不需要文件'},
                correct = 1
            },
            {
                question = '直升机飞行中的地面效应是什么？',
                answers = {'靠近地面时升力增加', '靠近地面时升力减少', '靠近地面时无效果', '靠近地面时发动机增压'},
                correct = 1
            },
            {
                question = '直升机飞行员的酒精限制是多少？',
                answers = {'0.00千分之（完全禁止）', '0.05千分之', '0.02千分之', '0.08千分之'},
                correct = 1
            }
        },

        plane = {
            {
                question = '飞机副翼的用途是什么？',
                answers = {'控制滚转', '控制俯仰', '控制偏航', '增加速度'},
                correct = 1
            },
            {
                question = '高度表测量什么？',
                answers = {'海拔高度', '速度', '方向', '燃油量'},
                correct = 1
            },
            {
                question = '航空术语中失速是什么？',
                answers = {'由于高攻角导致升力损失', '发动机故障', '着陆程序', '正常飞行'},
                correct = 1
            },
            {
                question = 'VFR飞行的最低能见度是多少？',
                answers = {'3法定英里', '1法定英里', '5法定英里', '无最低要求'},
                correct = 1
            },
            {
                question = '着陆时襟翼起什么作用？',
                answers = {'增加升力和阻力以便慢速着陆', '增加速度', '使飞机转向', '无作用'},
                correct = 1
            },
            {
                question = '方向舵的用途是什么？',
                answers = {'控制偏航', '控制滚转', '控制俯仰', '控制速度'},
                correct = 1
            },
            {
                question = '飞行前检查应检查什么？',
                answers = {'燃油、机油、操纵面、轮胎', '仅燃油', '仅发动机', '没什么特别的'},
                correct = 1
            },
            {
                question = 'ATIS是什么？',
                answers = {'自动终端信息服务', '空中交通信息系统', '航空器技术信息', '航空培训信息'},
                correct = 1
            },
            {
                question = '交通航线高度是多少？',
                answers = {'1000英尺AGL', '500英尺AGL', '2000英尺AGL', '5000英尺AGL'},
                correct = 1
            },
            {
                question = '应答机代码7700是什么意思？',
                answers = {'紧急情况', '无线电故障', '劫机', '正常运行'},
                correct = 1
            },
            {
                question = '发动机故障时的正确操作是什么？',
                answers = {'保持最佳滑翔速度，寻找着陆点', '惊慌并弃机', '忽略并继续', '全油门'},
                correct = 1
            },
            {
                question = '飞行员的酒精限制是多少？',
                answers = {'0.00千分之且8小时规则', '0.05千分之', '0.02千分之', '无限制'},
                correct = 1
            }
        },

        boat = {
            {
                question = '船的"左舷"是哪一侧？',
                answers = {'左侧', '右侧', '前', '后'},
                correct = 1
            },
            {
                question = '船的"右舷"是哪一侧？',
                answers = {'右侧', '左侧', '前', '后'},
                correct = 1
            },
            {
                question = '左舷导航灯是什么颜色？',
                answers = {'红色', '绿色', '白色', '蓝色'},
                correct = 1
            },
            {
                question = '右舷导航灯是什么颜色？',
                answers = {'绿色', '红色', '白色', '黄色'},
                correct = 1
            },
            {
                question = '启动发动机前应检查什么？',
                answers = {'燃油、机油和安全设备', '直接启动就走', '仅检查燃油', '没什么特别的'},
                correct = 1
            },
            {
                question = '与游泳者的最小安全距离是多少？',
                answers = {'50米', '10米', '5米', '无最低要求'},
                correct = 1
            },
            {
                question = '谁有优先权——帆船还是机动船？',
                answers = {'帆船', '机动船', '较大的船', '较快的船'},
                correct = 1
            },
            {
                question = '有人落水时该怎么办？',
                answers = {'投掷漂浮装置、标记位置、返回', '继续前进', '仅报警', '忽略'},
                correct = 1
            },
            {
                question = '船上需要什么安全设备？',
                answers = {'所有乘客的救生衣', '仅船长需要', '仅紧急情况下', '不需要'},
                correct = 1
            },
            {
                question = '一声长笛是什么意思？',
                answers = {'警告信号', '左转', '右转', '停止'},
                correct = 1
            },
            {
                question = '港口/码头区域的限速是多少？',
                answers = {'无浪/慢速', '全速允许', '50节', '无限制'},
                correct = 1
            },
            {
                question = '船舶操作员的酒精限制是多少？',
                answers = {'0.05千分之或更低取决于地区', '0.10千分之', '0.20千分之', '无限制'},
                correct = 1
            }
        }
    }
}
