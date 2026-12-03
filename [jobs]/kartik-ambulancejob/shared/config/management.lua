Config = Config or {}

Config.Management = {
    dutyLog = {
        enabled = true,
        keepDays = 60,
    },
    funds = {
        enabled = true,
        account = 'bank',
        maxAmount = 1000000,
        logSize = 40,
    },
    applications = {
        enabled = true,
        passScore = 70,
        cooldownHours = 24,
        hireGrade = 0,
        maxQuestions = 20,
    },
    defaultForm = {
        intro = 'Thanks for your interest in joining the medical service. Answer every question honestly, a manager reads every application.',
        questions = {
            { type = 'text', label = 'Why do you want to join the medical service?' },
            { type = 'text', label = 'Tell us about any medical, first aid or rescue experience you have.' },
            { type = 'choice', label = 'A patient is not breathing and has no pulse. What do you do first?', options = { 'Give painkillers', 'Start CPR and get a defibrillator', 'Drive them to the hospital', 'Wait for a doctor' }, answer = 2 },
            { type = 'choice', label = 'What stops heavy bleeding from a leg the fastest?', options = { 'An ice pack', 'A tourniquet above the wound', 'Painkillers', 'A splint' }, answer = 2 },
            { type = 'choice', label = 'Someone collapsed after taking drugs, with tiny pupils and slow breathing. What helps?', options = { 'Naloxone', 'Insulin', 'Aspirin', 'Antibiotics' }, answer = 1 },
            { type = 'choice', label = 'A face drooping on one side with slurred speech most likely means:', options = { 'A cold', 'A stroke', 'A broken arm', 'Dehydration' }, answer = 2 },
            { type = 'choice', label = 'When may you look at a patient\'s medical record?', options = { 'Whenever you like', 'Only when you are treating that patient', 'To tell their friends', 'Never' }, answer = 2 },
        },
    },
}

Config.Board = {
    bulletinLimit = 40,
    maxBody = 4000,
    sopCategories = { 'General', 'Patient care', 'Hospital', 'Vehicles', 'Conduct' },
}

Config.Chat = {
    enabled = true,
    history = 80,
    keep = 500,
    maxLength = 300,
}
