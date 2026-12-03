Locales = Locales or {}

Locales['en'] = {
    -- NPC & Blip
    npc_label = 'Driving School',
    npc_interact = 'Driving School',
    press_e_to_interact = '[E] Driving School',

    -- Notifications
    not_enough_money = 'Not enough money! Required: $%s',
    exam_paid = '$%s paid. Starting exam...',
    exam_cancelled = 'License exam cancelled. $%s refunded.',
    theory_passed = 'Congratulations! You passed the theory test. You can now take the practical exam.',
    theory_failed = 'You failed the exam. Your score: %s%%. $%s refunded.',
    theory_failed_no_refund = 'You failed the exam. Your score: %s%%. At least %s%% required.',
    practical_passed = 'Congratulations! You passed the practical exam! Your license has been issued.',
    practical_failed = 'You failed the practical exam. You can try again.',
    invalid_license_type = 'Invalid license type!',
    theory_required = 'You must pass the theory exam first!',
    already_has_license = 'You already passed this exam and already have this license.',
    license_card_exam_required = 'You didn\'t do that exam, so you can\'t use this item.',
    replacement_card_exam_required = 'You must pass this exam before buying this card.',
    replacement_card_already_owned = 'You already have this license card.',
    replacement_card_unavailable = 'License card purchase is unavailable right now.',
    replacement_card_payment_failed = 'Payment failed. Please try again.',
    replacement_card_issue_failed = 'Could not issue the replacement card. Your money was refunded.',
    replacement_card_bought = 'Replacement card purchased for $%s.',
    no_practical_config = 'Practical exam settings not found!',
    cant_exit_vehicle = 'You cannot exit the vehicle during the practical exam!',

    -- Practical Exam Messages
    practical_started = 'Practical exam started! Go to checkpoints. Speed limit: %s km/h',
    checkpoint_completed = 'Checkpoint %s completed!',
    speed_limit_exceeded = 'Speed limit exceeded! Penalty points: %s/%s',
    speed_limit_increased = 'Speed limit increased to %s km/h!',
    vehicle_damaged = 'Vehicle damaged! +1 Penalty Point',
    max_penalty_reached = 'Maximum penalty points reached! Exam cancelled.',
    time_left_1min = 'Last 1 minute remaining!',
    time_left_30sec = 'Last 30 seconds remaining!',
    time_left_10sec = 'Last 10 seconds remaining!',
    time_expired = 'Time expired! Exam cancelled.',
    too_far_from_checkpoint = 'You went too far from the checkpoint! Exam cancelled.',
    vehicle_destroyed = 'Vehicle destroyed! Exam cancelled.',
    practical_passed_msg = 'Congratulations! You passed the practical exam!',
    practical_failed_msg = 'Exam cancelled! Maximum penalty points reached.',

    -- Animation Messages
    pedestrian_warning = 'Be careful at the pedestrian crossing!',
    traffic_light_warning = 'Watch the traffic lights! Stop at red lights!',
    traffic_light_info = 'Pay attention to traffic lights!',
    animal_warning = 'Warning! There may be dogs or other animals on the road!',
    animal_info = 'Watch out for animals on the road!',
    check_left = 'Check left before entering the road!',
    check_right = 'Check right!',
    check_left_again = 'Check left again!',
    check_safe = 'Safe, you can enter the road!',
    check_reminder = 'Don\'t forget to check left and right when entering the road!',

    -- UI Text
    ui_start_theory = 'Start Theory',
    ui_driver_exam = 'DRIVER EXAM',
    ui_need_theory = 'TO GIVE THE EXAM',
    ui_complete_theory = 'YOU WILL NEED TO COMPLETE THE THEORY',
    ui_info = 'INFO',
    ui_one_answer = 'Only one answer is correct.',
    ui_question = 'Question #%s',
    ui_incomplete = 'Incomplete!',
    ui_answer_all = 'Please answer all questions before submitting.',
    ui_theory_info = 'THEORY',
    ui_study_questions = 'Study the questions and correct answers below.',

    -- License Types
    license_car = 'Car',
    license_motorcycle = 'Motorcycle',
    license_truck = 'Truck',
    license_helicopter = 'Helicopter',
    license_plane = 'Plane',
    license_boat = 'Boat',

    -- Main UI
    ui_driving_school = 'DRIVING',
    ui_school = 'SCHOOL',
    ui_description = 'Get your driver\'s license and hit the road safely.',
    ui_submit_exam = 'SUBMIT EXAM',
    ui_close = 'CLOSE',

    -- License Cards
    ui_car_title = 'CAR',
    ui_motorcycle_title = 'MOTORCYCLE',
    ui_truck_title = 'TRUCK',
    ui_helicopter_title = 'HELICOPTER',
    ui_plane_title = 'PLANE',
    ui_boat_title = 'BOAT',

    -- Practical HUD
    ui_chance = 'Chance',
    ui_time = 'TIME',
    ui_checkpoint = 'CHECKPOINT',
    ui_penalty = 'Penalty',
    ui_max_speed = 'MAX SPEED',
    ui_practical_exam = 'PRACTICAL EXAM',
    ui_complete_tasks = 'Complete all tasks below to pass the practical exam.',

    -- Results
    ui_passed = 'PASSED',
    ui_failed = 'FAILED',
    ui_your_score = 'Your score:',
    ui_passed_desc = 'Congratulations! You have successfully completed the exam.',
    ui_failed_desc = 'You did not pass the exam. Please try again.',

    -- Console Messages
    console_license_given = '[Driving School] %s - %s license issued',

    -- Web UI
    Web = {
        web_driving = 'DRIVING',
        web_school = 'SCHOOL',
        web_description = 'Get your driver\'s license and hit the road safely. Complete the theory exam and practical driving test to obtain your license.',
        web_submit_exam = 'SUBMIT EXAM',
        web_chance = 'Chance',
        web_time = 'TIME',
        web_checkpoint = 'CHECKPOINT',
        web_penalty = 'Penalty',
        web_max_speed = 'MAX SPEED',
        web_practical_exam = 'PRACTICAL EXAM',
        web_complete_tasks = 'Complete all tasks below to pass the practical exam.',
        web_passed = 'PASSED',
        web_failed = 'FAILED',
        web_your_score = 'Your score:',
        web_passed_desc = 'Congratulations! You have successfully completed the exam.',
        web_failed_desc = 'You did not pass the exam. Please try again.',
        web_close = 'CLOSE',
        web_car_title = 'CAR',
        web_car_desc = 'Standard driving license for passenger vehicles and light trucks.',
        web_motorcycle_title = 'MOTORCYCLE',
        web_motorcycle_desc = 'Required license for operating motorcycles and two-wheeled vehicles.',
        web_truck_title = 'TRUCK',
        web_truck_desc = 'Heavy vehicle license for trucks, trailers and commercial transport.',
        web_helicopter_title = 'HELICOPTER',
        web_helicopter_desc = 'Helicopter pilot license for operating rotary-wing aircraft.',
        web_plane_title = 'PLANE',
        web_plane_desc = 'Private pilot license for operating fixed-wing aircraft.',
        web_boat_title = 'BOAT',
        web_boat_desc = 'Boat license for operating watercraft and marine vessels.',
        web_start_theory = 'Start Theory',
        web_theory_passed = 'Theory Passed',
        web_need_theory = 'TO GIVE THE EXAM',
        web_complete_theory = 'YOU WILL NEED TO COMPLETE THE THEORY',
        web_driver_exam = 'DRIVER EXAM',
        web_already_passed = 'ALREADY PASSED',
        web_license_obtained = 'You have already obtained this license.',
        web_license_complete = 'LICENSE COMPLETE',
        web_info = 'INFO:',
        web_one_answer = 'Only one answer is correct.',
        web_question = 'Question #%s:',
        web_buy_replacement_card = 'Buy replacement card',
        web_start_engine = 'Start the engine',
        web_reach_checkpoint = 'Reach checkpoint %s/%s'
    },

    -- Questions
    Questions = {
        moto = {
            {
                question = 'Which protective equipment is mandatory when riding a motorcycle?',
                answers = {'Helmet, gloves, boots', 'Only helmet', 'Helmet and jacket', 'None required'},
                correct = 1
            },
            {
                question = 'Can you lane split with a motorcycle?',
                answers = {'No, it is prohibited', 'Yes, if traffic is congested', 'Only in emergencies', 'Yes, always'},
                correct = 1
            },
            {
                question = 'What rules should be followed when parking a motorcycle?',
                answers = {'Park vertically, do not damage sidewalk', 'Can park horizontally', 'Can park anywhere', 'Cannot park'},
                correct = 1
            },
            {
                question = 'Which lights should be used when riding at night?',
                answers = {'High beams should be on', 'Low beams are sufficient', 'Only rear lights', 'Lights can be off'},
                correct = 1
            },
            {
                question = 'How often should motorcycle tire pressure be checked?',
                answers = {'Before each use', 'Once a week', 'Once a month', 'Once a year'},
                correct = 1
            },
            {
                question = 'What is the maximum speed limit on highways for motorcycles?',
                answers = {'120 km/h', '130 km/h', '140 km/h', '150 km/h'},
                correct = 1
            },
            {
                question = 'What is the minimum age limit for carrying a passenger?',
                answers = {'12 years', '14 years', '16 years', '18 years'},
                correct = 1
            },
            {
                question = 'Which technique should be used when braking?',
                answers = {'Front brake 70%, rear brake 30%', 'Only front brake', 'Only rear brake', 'Engine brake'},
                correct = 1
            },
            {
                question = 'What should be done when taking a turn?',
                answers = {'Lean body weight inward, reduce speed', 'Continue at normal speed', 'Go faster', 'Does not matter'},
                correct = 1
            },
            {
                question = 'What is the alcohol limit when riding a motorcycle?',
                answers = {'0.00 promille (completely prohibited)', '0.05 promille', '0.10 promille', '0.20 promille'},
                correct = 1
            },
            {
                question = 'What distance should be kept in rainy weather?',
                answers = {'Double the normal distance', 'Normal distance is sufficient', 'Can follow closely', 'Does not matter'},
                correct = 1
            },
            {
                question = 'When should hazard lights be turned on?',
                answers = {'In emergencies and slow driving', 'Should always be on', 'Should never be on', 'Only at night'},
                correct = 1
            }
        },

        car = {
            {
                question = 'What is the maximum speed limit in the city?',
                answers = {'50 km/h', '60 km/h', '70 km/h', '80 km/h'},
                correct = 1
            },
            {
                question = 'What should you do at a red light?',
                answers = {'Stop', 'Slow down', 'Continue', 'Turn left'},
                correct = 1
            },
            {
                question = 'Is wearing a seatbelt mandatory?',
                answers = {'Yes, for driver and all passengers', 'Only for the driver', 'Only for front seats', 'No'},
                correct = 1
            },
            {
                question = 'What is the maximum speed limit on highways?',
                answers = {'120 km/h', '130 km/h', '140 km/h', '150 km/h'},
                correct = 1
            },
            {
                question = 'What is the alcohol limit when driving?',
                answers = {'0.05 promille', '0.00 promille', '0.10 promille', '0.20 promille'},
                correct = 1
            },
            {
                question = 'Can the engine be left running when parked?',
                answers = {'No, it causes pollution', 'Yes, for a short time', 'Only in winter', 'Does not matter'},
                correct = 1
            },
            {
                question = 'What is the minimum distance from corners when parking?',
                answers = {'5 meters', '3 meters', '1 meter', 'Does not matter'},
                correct = 1
            },
            {
                question = 'Is using a mobile phone while driving prohibited?',
                answers = {'Yes, absolutely prohibited', 'Only with headphones allowed', 'Only when stopped', 'No, it is allowed'},
                correct = 1
            },
            {
                question = 'From which lane should overtaking be done?',
                answers = {'Overtake from the left lane', 'Overtake from the right lane', 'From both lanes', 'Does not matter'},
                correct = 1
            },
            {
                question = 'Which signal should be used when turning right?',
                answers = {'Right signal', 'Left signal', 'Hazard lights', 'No signal needed'},
                correct = 1
            },
            {
                question = 'Until what age is a child seat mandatory?',
                answers = {'Until 12 years or 135 cm height', 'Until 6 years', 'Until 10 years', 'Not mandatory'},
                correct = 1
            },
            {
                question = 'What is the minimum tire tread depth?',
                answers = {'1.6 mm', '2.0 mm', '3.0 mm', 'Does not matter'},
                correct = 1
            }
        },

        truck = {
            {
                question = 'What is the maximum speed limit in the city for trucks?',
                answers = {'50 km/h', '60 km/h', '70 km/h', '80 km/h'},
                correct = 1
            },
            {
                question = 'What should you do at a red light?',
                answers = {'Stop', 'Slow down', 'Continue', 'Turn left'},
                correct = 1
            },
            {
                question = 'Is wearing a seatbelt mandatory in a truck?',
                answers = {'Yes, for driver and all passengers', 'Only for the driver', 'Only for front seats', 'No'},
                correct = 1
            },
            {
                question = 'What is the maximum speed limit on highways for trucks?',
                answers = {'90 km/h', '80 km/h', '100 km/h', '110 km/h'},
                correct = 1
            },
            {
                question = 'What is the alcohol limit when driving a truck?',
                answers = {'0.00 promille (Commercial vehicle)', '0.05 promille', '0.10 promille', '0.20 promille'},
                correct = 1
            },
            {
                question = 'Can the engine be left running when parked?',
                answers = {'No, it causes pollution', 'Yes, for a short time', 'Only in winter', 'Does not matter'},
                correct = 1
            },
            {
                question = 'Should blind spots be watched when maneuvering?',
                answers = {'Yes, very important', 'No, not necessary', 'Only at night', 'Does not matter'},
                correct = 1
            },
            {
                question = 'Is using a mobile phone while driving prohibited?',
                answers = {'Yes, absolutely prohibited', 'Only with headphones allowed', 'Only when stopped', 'No, it is allowed'},
                correct = 1
            },
            {
                question = 'What should be done when going downhill?',
                answers = {'Use low gear', 'Put in neutral', 'Turn off engine', 'Speed up'},
                correct = 1
            },
            {
                question = 'Where should the truck swing when turning right?',
                answers = {'Swing left for wide turn', 'Swing right for narrow turn', 'Turn directly', 'Does not matter'},
                correct = 1
            },
            {
                question = 'What is the purpose of a tachograph?',
                answers = {'Records driving and rest times', 'Shows speed', 'Measures fuel', 'Plays radio'},
                correct = 1
            },
            {
                question = 'What is the minimum tire tread depth for trucks?',
                answers = {'1.6 mm', '2.0 mm', '3.0 mm', 'Does not matter'},
                correct = 1
            }
        },

        helicopter = {
            {
                question = 'What is the minimum safe altitude for helicopter flight over populated areas?',
                answers = {'500 feet', '300 feet', '1000 feet', '100 feet'},
                correct = 1
            },
            {
                question = 'What should you check before starting helicopter engine?',
                answers = {'Rotor area clear, fuel level, controls', 'Only fuel level', 'Only rotor area', 'Nothing special'},
                correct = 1
            },
            {
                question = 'What is autorotation in helicopters?',
                answers = {'Emergency landing without engine power', 'Normal flight mode', 'Takeoff procedure', 'Parking mode'},
                correct = 1
            },
            {
                question = 'What causes helicopter to yaw without pilot input?',
                answers = {'Torque effect from main rotor', 'Wind only', 'Weight distribution', 'Fuel consumption'},
                correct = 1
            },
            {
                question = 'What is the purpose of the tail rotor?',
                answers = {'Counter main rotor torque', 'Increase speed', 'Emergency brake', 'Fuel efficiency'},
                correct = 1
            },
            {
                question = 'What weather condition is most dangerous for helicopters?',
                answers = {'Strong gusty winds', 'Light rain', 'Sunny weather', 'Cold temperature'},
                correct = 1
            },
            {
                question = 'What is VNE in aviation?',
                answers = {'Velocity Never Exceed', 'Very Normal Engine', 'Visual Navigation Equipment', 'Vertical Navigation Entry'},
                correct = 1
            },
            {
                question = 'What should you do if engine fails during hover?',
                answers = {'Lower collective, perform autorotation', 'Pull collective up', 'Turn off all systems', 'Jump out'},
                correct = 1
            },
            {
                question = 'What is the correct approach angle for helicopter landing?',
                answers = {'Shallow approach angle', 'Vertical drop', 'Very steep angle', 'Angle does not matter'},
                correct = 1
            },
            {
                question = 'What documents must be on board during flight?',
                answers = {'Pilot license, aircraft registration, airworthiness certificate', 'Only pilot license', 'Only registration', 'No documents needed'},
                correct = 1
            },
            {
                question = 'What is ground effect in helicopter flight?',
                answers = {'Increased lift near ground', 'Decreased lift near ground', 'No effect near ground', 'Engine boost near ground'},
                correct = 1
            },
            {
                question = 'What is the alcohol limit for helicopter pilots?',
                answers = {'0.00 promille (completely prohibited)', '0.05 promille', '0.02 promille', '0.08 promille'},
                correct = 1
            }
        },

        plane = {
            {
                question = 'What is the purpose of ailerons on an aircraft?',
                answers = {'Control roll movement', 'Control pitch', 'Control yaw', 'Increase speed'},
                correct = 1
            },
            {
                question = 'What does the altimeter measure?',
                answers = {'Altitude above sea level', 'Speed', 'Direction', 'Fuel level'},
                correct = 1
            },
            {
                question = 'What is a stall in aviation?',
                answers = {'Loss of lift due to high angle of attack', 'Engine failure', 'Landing procedure', 'Normal flight'},
                correct = 1
            },
            {
                question = 'What is the minimum visibility for VFR flight?',
                answers = {'3 statute miles', '1 statute mile', '5 statute miles', 'No minimum'},
                correct = 1
            },
            {
                question = 'What does flaps do during landing?',
                answers = {'Increase lift and drag for slower landing', 'Increase speed', 'Turn the aircraft', 'Nothing'},
                correct = 1
            },
            {
                question = 'What is the purpose of the rudder?',
                answers = {'Control yaw movement', 'Control roll', 'Control pitch', 'Control speed'},
                correct = 1
            },
            {
                question = 'What should you check during pre-flight inspection?',
                answers = {'Fuel, oil, control surfaces, tires', 'Only fuel', 'Only engine', 'Nothing special'},
                correct = 1
            },
            {
                question = 'What is ATIS?',
                answers = {'Automatic Terminal Information Service', 'Air Traffic Information System', 'Aircraft Technical Information', 'Aviation Training Information'},
                correct = 1
            },
            {
                question = 'What is the traffic pattern altitude?',
                answers = {'1000 feet AGL', '500 feet AGL', '2000 feet AGL', '5000 feet AGL'},
                correct = 1
            },
            {
                question = 'What does squawk 7700 mean?',
                answers = {'Emergency', 'Radio failure', 'Hijacking', 'Normal operation'},
                correct = 1
            },
            {
                question = 'What is the correct action when experiencing engine failure?',
                answers = {'Maintain best glide speed, find landing spot', 'Panic and abandon aircraft', 'Ignore and continue', 'Full throttle'},
                correct = 1
            },
            {
                question = 'What is the alcohol limit for pilots?',
                answers = {'0.00 promille and 8 hours bottle to throttle', '0.05 promille', '0.02 promille', 'No limit'},
                correct = 1
            }
        },

        boat = {
            {
                question = 'What side of the boat is "port"?',
                answers = {'Left side', 'Right side', 'Front', 'Back'},
                correct = 1
            },
            {
                question = 'What side of the boat is "starboard"?',
                answers = {'Right side', 'Left side', 'Front', 'Back'},
                correct = 1
            },
            {
                question = 'What color is the port navigation light?',
                answers = {'Red', 'Green', 'White', 'Blue'},
                correct = 1
            },
            {
                question = 'What color is the starboard navigation light?',
                answers = {'Green', 'Red', 'White', 'Yellow'},
                correct = 1
            },
            {
                question = 'What should you do before starting the engine?',
                answers = {'Check fuel, oil, and safety equipment', 'Just start and go', 'Only check fuel', 'Nothing special'},
                correct = 1
            },
            {
                question = 'What is the minimum safe distance from swimmers?',
                answers = {'50 meters', '10 meters', '5 meters', 'No minimum'},
                correct = 1
            },
            {
                question = 'Who has the right of way - sail or motor boat?',
                answers = {'Sailboat', 'Motorboat', 'Larger vessel', 'Faster vessel'},
                correct = 1
            },
            {
                question = 'What should you do in case of man overboard?',
                answers = {'Throw flotation device, mark position, turn back', 'Keep going', 'Call police only', 'Ignore'},
                correct = 1
            },
            {
                question = 'What is required safety equipment on a boat?',
                answers = {'Life jackets for all passengers', 'Only for the captain', 'Only in emergencies', 'Not required'},
                correct = 1
            },
            {
                question = 'What does a single prolonged blast of horn mean?',
                answers = {'Warning signal', 'Turning left', 'Turning right', 'Stopping'},
                correct = 1
            },
            {
                question = 'What is the speed limit in harbor/marina areas?',
                answers = {'No wake / slow speed', 'Full speed allowed', '50 knots', 'No limit'},
                correct = 1
            },
            {
                question = 'What is the alcohol limit for boat operators?',
                answers = {'0.05 promille or lower depending on region', '0.10 promille', '0.20 promille', 'No limit'},
                correct = 1
            }
        }
    }
}
