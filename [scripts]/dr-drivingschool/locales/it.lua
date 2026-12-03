Locales = Locales or {}

Locales['it'] = {
    -- NPC & Blip
    npc_label = 'Scuola Guida',
    npc_interact = 'Scuola Guida',
    press_e_to_interact = '[E] Scuola Guida',

    -- Notifications
    not_enough_money = 'Non hai abbastanza soldi! Richiesti: $%s',
    exam_paid = '$%s pagato. Inizio esame...',
    exam_cancelled = 'Esame di guida annullato. $%s rimborsato.',
    theory_passed = 'Congratulazioni! Hai superato l\'esame teorico. Ora puoi sostenere l\'esame pratico.',
    theory_failed = 'Hai fallito l\'esame. Il tuo punteggio: %s%%. $%s rimborsato.',
    theory_failed_no_refund = 'Hai fallito l\'esame. Il tuo punteggio: %s%%. Minimo richiesto: %s%%.',
    practical_passed = 'Congratulazioni! Hai superato l\'esame pratico! La tua patente è stata rilasciata.',
    practical_failed = 'Hai fallito l\'esame pratico. Puoi riprovare.',
    invalid_license_type = 'Tipo di patente non valido!',
    theory_required = 'Devi prima superare l\'esame teorico!',
    no_practical_config = 'Configurazione esame pratico non trovata!',
    cant_exit_vehicle = 'Non puoi uscire dal veicolo durante l\'esame pratico!',

    -- Practical Exam Messages
    practical_started = 'Esame pratico iniziato! Vai ai checkpoint. Limite di velocità: %s km/h',
    checkpoint_completed = 'Checkpoint %s completato!',
    speed_limit_exceeded = 'Limite di velocità superato! Punti di penalità: %s/%s',
    speed_limit_increased = 'Limite di velocità aumentato a %s km/h!',
    vehicle_damaged = 'Veicolo danneggiato! +1 Punto di penalità',
    max_penalty_reached = 'Punti di penalità massimi raggiunti! Esame annullato.',
    time_left_1min = 'Ultimo minuto rimasto!',
    time_left_30sec = 'Ultimi 30 secondi rimasti!',
    time_left_10sec = 'Ultimi 10 secondi rimasti!',
    time_expired = 'Tempo scaduto! Esame annullato.',
    too_far_from_checkpoint = 'Sei andato troppo lontano dal checkpoint! Esame annullato.',
    vehicle_destroyed = 'Veicolo distrutto! Esame annullato.',
    practical_passed_msg = 'Congratulazioni! Hai superato l\'esame pratico!',
    practical_failed_msg = 'Esame annullato! Punti di penalità massimi raggiunti.',

    -- Animation Messages
    pedestrian_warning = 'Attenzione alle strisce pedonali!',
    traffic_light_warning = 'Osserva i semafori! Fermati al rosso!',
    traffic_light_info = 'Fai attenzione ai semafori!',
    animal_warning = 'Attenzione! Potrebbero esserci cani o altri animali sulla strada!',
    animal_info = 'Attenzione agli animali sulla strada!',
    check_left = 'Controlla a sinistra prima di entrare in strada!',
    check_right = 'Controlla a destra!',
    check_left_again = 'Controlla di nuovo a sinistra!',
    check_safe = 'Sicuro, puoi entrare in strada!',
    check_reminder = 'Non dimenticare di controllare sinistra e destra quando entri in strada!',

    -- UI Text
    ui_start_theory = 'Inizia Teoria',
    ui_driver_exam = 'ESAME DI GUIDA',
    ui_need_theory = 'PER SOSTENERE L\'ESAME',
    ui_complete_theory = 'DOVRAI COMPLETARE LA TEORIA',
    ui_info = 'INFO',
    ui_one_answer = 'Solo una risposta è corretta.',
    ui_question = 'Domanda #%s',
    ui_incomplete = 'Incompleto!',
    ui_answer_all = 'Per favore rispondi a tutte le domande prima di inviare.',
    ui_theory_info = 'TEORIA',
    ui_study_questions = 'Studia le domande e le risposte corrette qui sotto.',

    -- License Types
    license_car = 'Auto',
    license_motorcycle = 'Moto',
    license_truck = 'Camion',
    license_helicopter = 'Elicottero',
    license_plane = 'Aereo',
    license_boat = 'Barca',

    -- Main UI
    ui_driving_school = 'SCUOLA',
    ui_school = 'GUIDA',
    ui_description = 'Ottieni la patente di guida e guida in sicurezza.',
    ui_submit_exam = 'INVIA ESAME',
    ui_close = 'CHIUDI',

    -- License Cards
    ui_car_title = 'AUTO',
    ui_motorcycle_title = 'MOTO',
    ui_truck_title = 'CAMION',
    ui_helicopter_title = 'ELICOTTERO',
    ui_plane_title = 'AEREO',
    ui_boat_title = 'BARCA',

    -- Practical HUD
    ui_chance = 'Possibilità',
    ui_time = 'TEMPO',
    ui_checkpoint = 'CHECKPOINT',
    ui_penalty = 'Penalità',
    ui_max_speed = 'VELOCITÀ MAX',
    ui_practical_exam = 'ESAME PRATICO',
    ui_complete_tasks = 'Completa tutti i compiti qui sotto per superare l\'esame pratico.',

    -- Results
    ui_passed = 'SUPERATO',
    ui_failed = 'FALLITO',
    ui_your_score = 'Il tuo punteggio:',
    ui_passed_desc = 'Congratulazioni! Hai completato l\'esame con successo.',
    ui_failed_desc = 'Non hai superato l\'esame. Per favore riprova.',

    -- Console Messages
    console_license_given = '[Scuola Guida] %s - Patente %s rilasciata',

    -- Web UI
    Web = {
        web_driving = 'SCUOLA',
        web_school = 'GUIDA',
        web_description = 'Ottieni la patente di guida e guida in sicurezza. Completa l\'esame teorico e il test di guida pratico per ottenere la patente.',
        web_submit_exam = 'INVIA ESAME',
        web_chance = 'Possibilità',
        web_time = 'TEMPO',
        web_checkpoint = 'CHECKPOINT',
        web_penalty = 'Penalità',
        web_max_speed = 'VELOCITÀ MAX',
        web_practical_exam = 'ESAME PRATICO',
        web_complete_tasks = 'Completa tutti i compiti qui sotto per superare l\'esame pratico.',
        web_passed = 'SUPERATO',
        web_failed = 'FALLITO',
        web_your_score = 'Il tuo punteggio:',
        web_passed_desc = 'Congratulazioni! Hai completato l\'esame con successo.',
        web_failed_desc = 'Non hai superato l\'esame. Per favore riprova.',
        web_close = 'CHIUDI',
        web_car_title = 'AUTO',
        web_car_desc = 'Patente standard per veicoli passeggeri e furgoni leggeri.',
        web_motorcycle_title = 'MOTO',
        web_motorcycle_desc = 'Patente richiesta per guidare motocicli e veicoli a due ruote.',
        web_truck_title = 'CAMION',
        web_truck_desc = 'Patente per veicoli pesanti per camion, rimorchi e trasporto commerciale.',
        web_helicopter_title = 'ELICOTTERO',
        web_helicopter_desc = 'Licenza di pilota di elicottero per operare aeromobili ad ala rotante.',
        web_plane_title = 'AEREO',
        web_plane_desc = 'Licenza di pilota privato per operare aeromobili ad ala fissa.',
        web_boat_title = 'BARCA',
        web_boat_desc = 'Patente nautica per operare imbarcazioni e navi marittime.',
        web_start_theory = 'Inizia Teoria',
        web_theory_passed = 'Teoria Superata',
        web_need_theory = 'PER SOSTENERE L\'ESAME',
        web_complete_theory = 'DOVRAI COMPLETARE LA TEORIA',
        web_driver_exam = 'ESAME DI GUIDA',
        web_already_passed = 'GIÀ SUPERATO',
        web_license_obtained = 'Hai già ottenuto questa patente.',
        web_license_complete = 'PATENTE COMPLETA',
        web_info = 'INFO:',
        web_one_answer = 'Solo una risposta è corretta.',
        web_question = 'Domanda #%s:',
        web_start_engine = 'Avviare il motore',
        web_reach_checkpoint = 'Raggiungi il checkpoint %s/%s'
    },

    -- Questions
    Questions = {
        moto = {
            {
                question = 'Quale equipaggiamento protettivo è obbligatorio in moto?',
                answers = {'Casco, guanti, stivali', 'Solo casco', 'Casco e giacca', 'Nessuno richiesto'},
                correct = 1
            },
            {
                question = 'Si può circolare tra le file con una moto?',
                answers = {'No, è vietato', 'Sì, se il traffico è congestionato', 'Solo in emergenza', 'Sì, sempre'},
                correct = 1
            },
            {
                question = 'Quali regole seguire per parcheggiare una moto?',
                answers = {'Parcheggiare verticalmente, non danneggiare il marciapiede', 'Si può parcheggiare orizzontalmente', 'Si può parcheggiare ovunque', 'Non si può parcheggiare'},
                correct = 1
            },
            {
                question = 'Quali luci usare guidando di notte?',
                answers = {'Gli abbaglianti devono essere accesi', 'Gli anabbaglianti sono sufficienti', 'Solo luci posteriori', 'Le luci possono essere spente'},
                correct = 1
            },
            {
                question = 'Con quale frequenza controllare la pressione dei pneumatici?',
                answers = {'Prima di ogni uso', 'Una volta a settimana', 'Una volta al mese', 'Una volta all\'anno'},
                correct = 1
            },
            {
                question = 'Qual è il limite di velocità in autostrada per le moto?',
                answers = {'120 km/h', '130 km/h', '140 km/h', '150 km/h'},
                correct = 1
            },
            {
                question = 'Qual è l\'età minima per trasportare un passeggero?',
                answers = {'12 anni', '14 anni', '16 anni', '18 anni'},
                correct = 1
            },
            {
                question = 'Quale tecnica usare per frenare?',
                answers = {'Freno anteriore 70%, freno posteriore 30%', 'Solo freno anteriore', 'Solo freno posteriore', 'Freno motore'},
                correct = 1
            },
            {
                question = 'Cosa fare in curva?',
                answers = {'Inclinare il corpo verso l\'interno, ridurre la velocità', 'Continuare a velocità normale', 'Andare più veloce', 'Non importa'},
                correct = 1
            },
            {
                question = 'Qual è il limite di alcol in moto?',
                answers = {'0,00 per mille (completamente vietato)', '0,05 per mille', '0,10 per mille', '0,20 per mille'},
                correct = 1
            },
            {
                question = 'Quale distanza mantenere con tempo piovoso?',
                answers = {'Il doppio della distanza normale', 'La distanza normale è sufficiente', 'Si può seguire da vicino', 'Non importa'},
                correct = 1
            },
            {
                question = 'Quando accendere le luci di emergenza?',
                answers = {'In emergenza e guida lenta', 'Devono essere sempre accese', 'Non devono mai essere accese', 'Solo di notte'},
                correct = 1
            }
        },

        car = {
            {
                question = 'Qual è il limite di velocità in città?',
                answers = {'50 km/h', '60 km/h', '70 km/h', '80 km/h'},
                correct = 1
            },
            {
                question = 'Cosa fare al semaforo rosso?',
                answers = {'Fermarsi', 'Rallentare', 'Continuare', 'Girare a sinistra'},
                correct = 1
            },
            {
                question = 'L\'uso della cintura di sicurezza è obbligatorio?',
                answers = {'Sì, per conducente e tutti i passeggeri', 'Solo per il conducente', 'Solo per i sedili anteriori', 'No'},
                correct = 1
            },
            {
                question = 'Qual è il limite di velocità in autostrada?',
                answers = {'120 km/h', '130 km/h', '140 km/h', '150 km/h'},
                correct = 1
            },
            {
                question = 'Qual è il limite di alcol alla guida?',
                answers = {'0,05 per mille', '0,00 per mille', '0,10 per mille', '0,20 per mille'},
                correct = 1
            },
            {
                question = 'Si può lasciare il motore acceso quando parcheggiato?',
                answers = {'No, causa inquinamento', 'Sì, per poco tempo', 'Solo in inverno', 'Non importa'},
                correct = 1
            },
            {
                question = 'Qual è la distanza minima dagli angoli per parcheggiare?',
                answers = {'5 metri', '3 metri', '1 metro', 'Non importa'},
                correct = 1
            },
            {
                question = 'È vietato usare il cellulare durante la guida?',
                answers = {'Sì, assolutamente vietato', 'Solo con auricolari permesso', 'Solo quando fermi', 'No, è permesso'},
                correct = 1
            },
            {
                question = 'Da quale corsia si deve sorpassare?',
                answers = {'Sorpassare dalla corsia sinistra', 'Sorpassare dalla corsia destra', 'Da entrambe le corsie', 'Non importa'},
                correct = 1
            },
            {
                question = 'Quale segnale usare per girare a destra?',
                answers = {'Freccia destra', 'Freccia sinistra', 'Luci di emergenza', 'Nessun segnale necessario'},
                correct = 1
            },
            {
                question = 'Fino a quale età è obbligatorio il seggiolino?',
                answers = {'Fino a 12 anni o 135 cm di altezza', 'Fino a 6 anni', 'Fino a 10 anni', 'Non obbligatorio'},
                correct = 1
            },
            {
                question = 'Qual è la profondità minima del battistrada?',
                answers = {'1,6 mm', '2,0 mm', '3,0 mm', 'Non importa'},
                correct = 1
            }
        },

        truck = {
            {
                question = 'Qual è il limite di velocità in città per i camion?',
                answers = {'50 km/h', '60 km/h', '70 km/h', '80 km/h'},
                correct = 1
            },
            {
                question = 'Cosa fare al semaforo rosso?',
                answers = {'Fermarsi', 'Rallentare', 'Continuare', 'Girare a sinistra'},
                correct = 1
            },
            {
                question = 'L\'uso della cintura è obbligatorio in un camion?',
                answers = {'Sì, per conducente e tutti i passeggeri', 'Solo per il conducente', 'Solo per i sedili anteriori', 'No'},
                correct = 1
            },
            {
                question = 'Qual è il limite di velocità in autostrada per i camion?',
                answers = {'90 km/h', '80 km/h', '100 km/h', '110 km/h'},
                correct = 1
            },
            {
                question = 'Qual è il limite di alcol per guidare un camion?',
                answers = {'0,00 per mille (Veicolo commerciale)', '0,05 per mille', '0,10 per mille', '0,20 per mille'},
                correct = 1
            },
            {
                question = 'Si può lasciare il motore acceso quando parcheggiato?',
                answers = {'No, causa inquinamento', 'Sì, per poco tempo', 'Solo in inverno', 'Non importa'},
                correct = 1
            },
            {
                question = 'Si devono controllare gli angoli ciechi durante le manovre?',
                answers = {'Sì, molto importante', 'No, non necessario', 'Solo di notte', 'Non importa'},
                correct = 1
            },
            {
                question = 'È vietato usare il cellulare durante la guida?',
                answers = {'Sì, assolutamente vietato', 'Solo con auricolari permesso', 'Solo quando fermi', 'No, è permesso'},
                correct = 1
            },
            {
                question = 'Cosa fare in discesa?',
                answers = {'Usare una marcia bassa', 'Mettere in folle', 'Spegnere il motore', 'Accelerare'},
                correct = 1
            },
            {
                question = 'Dove deve spostarsi il camion per girare a destra?',
                answers = {'Spostarsi a sinistra per curva ampia', 'Spostarsi a destra per curva stretta', 'Girare direttamente', 'Non importa'},
                correct = 1
            },
            {
                question = 'Qual è lo scopo del tachigrafo?',
                answers = {'Registra tempi di guida e riposo', 'Mostra la velocità', 'Misura il carburante', 'Suona la radio'},
                correct = 1
            },
            {
                question = 'Qual è la profondità minima del battistrada per i camion?',
                answers = {'1,6 mm', '2,0 mm', '3,0 mm', 'Non importa'},
                correct = 1
            }
        },

        helicopter = {
            {
                question = 'Qual è l\'altitudine minima sicura sopra le aree popolate?',
                answers = {'500 piedi', '300 piedi', '1000 piedi', '100 piedi'},
                correct = 1
            },
            {
                question = 'Cosa controllare prima di avviare il motore dell\'elicottero?',
                answers = {'Area del rotore libera, livello carburante, comandi', 'Solo livello carburante', 'Solo area del rotore', 'Niente di speciale'},
                correct = 1
            },
            {
                question = 'Cos\'è l\'autorotazione negli elicotteri?',
                answers = {'Atterraggio d\'emergenza senza potenza motore', 'Modalità di volo normale', 'Procedura di decollo', 'Modalità parcheggio'},
                correct = 1
            },
            {
                question = 'Cosa causa la rotazione dell\'elicottero senza azione del pilota?',
                answers = {'Effetto coppia del rotore principale', 'Solo il vento', 'Distribuzione del peso', 'Consumo di carburante'},
                correct = 1
            },
            {
                question = 'Qual è lo scopo del rotore di coda?',
                answers = {'Contrastare la coppia del rotore principale', 'Aumentare la velocità', 'Freno d\'emergenza', 'Efficienza carburante'},
                correct = 1
            },
            {
                question = 'Quale condizione meteo è più pericolosa per gli elicotteri?',
                answers = {'Venti forti e raffiche', 'Pioggia leggera', 'Tempo soleggiato', 'Temperatura fredda'},
                correct = 1
            },
            {
                question = 'Cosa significa VNE in aviazione?',
                answers = {'Velocità da Non Superare Mai', 'Motore Molto Normale', 'Attrezzatura Navigazione Visiva', 'Ingresso Navigazione Verticale'},
                correct = 1
            },
            {
                question = 'Cosa fare se il motore si guasta durante il volo stazionario?',
                answers = {'Abbassare il collettivo, eseguire autorotazione', 'Alzare il collettivo', 'Spegnere tutti i sistemi', 'Saltare'},
                correct = 1
            },
            {
                question = 'Qual è l\'angolo di avvicinamento corretto per l\'atterraggio?',
                answers = {'Angolo di avvicinamento dolce', 'Discesa verticale', 'Angolo molto ripido', 'L\'angolo non importa'},
                correct = 1
            },
            {
                question = 'Quali documenti devono essere a bordo durante il volo?',
                answers = {'Licenza pilota, registrazione aeromobile, certificato navigabilità', 'Solo licenza pilota', 'Solo registrazione', 'Nessun documento necessario'},
                correct = 1
            },
            {
                question = 'Cos\'è l\'effetto suolo nel volo dell\'elicottero?',
                answers = {'Maggiore portanza vicino al suolo', 'Minore portanza vicino al suolo', 'Nessun effetto vicino al suolo', 'Spinta motore vicino al suolo'},
                correct = 1
            },
            {
                question = 'Qual è il limite di alcol per i piloti di elicottero?',
                answers = {'0,00 per mille (completamente vietato)', '0,05 per mille', '0,02 per mille', '0,08 per mille'},
                correct = 1
            }
        },

        plane = {
            {
                question = 'Qual è lo scopo degli alettoni su un aereo?',
                answers = {'Controllare il rollio', 'Controllare il beccheggio', 'Controllare l\'imbardata', 'Aumentare la velocità'},
                correct = 1
            },
            {
                question = 'Cosa misura l\'altimetro?',
                answers = {'Altitudine sul livello del mare', 'Velocità', 'Direzione', 'Livello carburante'},
                correct = 1
            },
            {
                question = 'Cos\'è uno stallo in aviazione?',
                answers = {'Perdita di portanza per alto angolo d\'attacco', 'Guasto motore', 'Procedura di atterraggio', 'Volo normale'},
                correct = 1
            },
            {
                question = 'Qual è la visibilità minima per il volo VFR?',
                answers = {'3 miglia terrestri', '1 miglio terrestre', '5 miglia terrestri', 'Nessun minimo'},
                correct = 1
            },
            {
                question = 'Cosa fanno i flap durante l\'atterraggio?',
                answers = {'Aumentano portanza e resistenza per atterraggio più lento', 'Aumentano la velocità', 'Fanno girare l\'aereo', 'Niente'},
                correct = 1
            },
            {
                question = 'Qual è lo scopo del timone?',
                answers = {'Controllare l\'imbardata', 'Controllare il rollio', 'Controllare il beccheggio', 'Controllare la velocità'},
                correct = 1
            },
            {
                question = 'Cosa controllare durante l\'ispezione pre-volo?',
                answers = {'Carburante, olio, superfici di controllo, pneumatici', 'Solo carburante', 'Solo motore', 'Niente di speciale'},
                correct = 1
            },
            {
                question = 'Cos\'è l\'ATIS?',
                answers = {'Servizio Informazioni Terminal Automatico', 'Sistema Informazioni Traffico Aereo', 'Informazioni Tecniche Aeromobile', 'Informazioni Addestramento Aviazione'},
                correct = 1
            },
            {
                question = 'Qual è l\'altitudine del circuito di traffico?',
                answers = {'1000 piedi AGL', '500 piedi AGL', '2000 piedi AGL', '5000 piedi AGL'},
                correct = 1
            },
            {
                question = 'Cosa significa il codice transponder 7700?',
                answers = {'Emergenza', 'Guasto radio', 'Dirottamento', 'Operazione normale'},
                correct = 1
            },
            {
                question = 'Qual è l\'azione corretta in caso di guasto motore?',
                answers = {'Mantenere velocità ottimale di planata, trovare punto di atterraggio', 'Panico e abbandonare l\'aereo', 'Ignorare e continuare', 'Piena potenza'},
                correct = 1
            },
            {
                question = 'Qual è il limite di alcol per i piloti?',
                answers = {'0,00 per mille e 8 ore dalla bottiglia alla cloche', '0,05 per mille', '0,02 per mille', 'Nessun limite'},
                correct = 1
            }
        },

        boat = {
            {
                question = 'Quale lato della barca è "babordo"?',
                answers = {'Lato sinistro', 'Lato destro', 'Prua', 'Poppa'},
                correct = 1
            },
            {
                question = 'Quale lato della barca è "tribordo"?',
                answers = {'Lato destro', 'Lato sinistro', 'Prua', 'Poppa'},
                correct = 1
            },
            {
                question = 'Di che colore è la luce di navigazione di babordo?',
                answers = {'Rosso', 'Verde', 'Bianco', 'Blu'},
                correct = 1
            },
            {
                question = 'Di che colore è la luce di navigazione di tribordo?',
                answers = {'Verde', 'Rosso', 'Bianco', 'Giallo'},
                correct = 1
            },
            {
                question = 'Cosa controllare prima di avviare il motore?',
                answers = {'Carburante, olio e attrezzature di sicurezza', 'Avviare e andare', 'Solo controllare carburante', 'Niente di speciale'},
                correct = 1
            },
            {
                question = 'Qual è la distanza minima sicura dai nuotatori?',
                answers = {'50 metri', '10 metri', '5 metri', 'Nessun minimo'},
                correct = 1
            },
            {
                question = 'Chi ha la precedenza - barca a vela o a motore?',
                answers = {'Barca a vela', 'Barca a motore', 'Imbarcazione più grande', 'Imbarcazione più veloce'},
                correct = 1
            },
            {
                question = 'Cosa fare in caso di uomo in mare?',
                answers = {'Lanciare salvagente, segnare posizione, tornare indietro', 'Continuare', 'Solo chiamare la polizia', 'Ignorare'},
                correct = 1
            },
            {
                question = 'Quale attrezzatura di sicurezza è richiesta su una barca?',
                answers = {'Giubbotti salvagente per tutti i passeggeri', 'Solo per il capitano', 'Solo in emergenza', 'Non richiesto'},
                correct = 1
            },
            {
                question = 'Cosa significa un colpo di clacson prolungato?',
                answers = {'Segnale di avvertimento', 'Girando a sinistra', 'Girando a destra', 'Fermandosi'},
                correct = 1
            },
            {
                question = 'Qual è il limite di velocità nelle aree portuali/marina?',
                answers = {'Senza onde / velocità bassa', 'Velocità massima permessa', '50 nodi', 'Nessun limite'},
                correct = 1
            },
            {
                question = 'Qual è il limite di alcol per gli operatori nautici?',
                answers = {'0,05 per mille o meno a seconda della regione', '0,10 per mille', '0,20 per mille', 'Nessun limite'},
                correct = 1
            }
        }
    }
}
