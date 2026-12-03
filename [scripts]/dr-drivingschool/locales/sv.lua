Locales = Locales or {}

Locales['sv'] = {
    -- NPC & Blip
    npc_label = 'Trafikskola',
    npc_interact = 'Trafikskola',
    press_e_to_interact = '[E] Trafikskola',

    -- Notifications
    not_enough_money = 'Inte tillräckligt med pengar! Krävs: $%s',
    exam_paid = '$%s betalt. Startar prov...',
    exam_cancelled = 'Körkortsprov avbrutet. $%s återbetalat.',
    theory_passed = 'Grattis! Du klarade teoriprovet. Du kan nu ta körprovet.',
    theory_failed = 'Du misslyckades med provet. Din poäng: %s%%. $%s återbetalat.',
    theory_failed_no_refund = 'Du misslyckades med provet. Din poäng: %s%%. Minst %s%% krävs.',
    practical_passed = 'Grattis! Du klarade körprovet! Ditt körkort har utfärdats.',
    practical_failed = 'Du misslyckades med körprovet. Du kan försöka igen.',
    invalid_license_type = 'Ogiltig körkortstyp!',
    theory_required = 'Du måste först klara teoriprovet!',
    no_practical_config = 'Körprovsinställningar hittades inte!',
    cant_exit_vehicle = 'Du kan inte lämna fordonet under körprovet!',

    -- Practical Exam Messages
    practical_started = 'Körprov startat! Kör till kontrollpunkterna. Hastighetsgräns: %s km/h',
    checkpoint_completed = 'Kontrollpunkt %s klar!',
    speed_limit_exceeded = 'Hastighetsgränsen överskriden! Straffpoäng: %s/%s',
    speed_limit_increased = 'Hastighetsgränsen ökad till %s km/h!',
    vehicle_damaged = 'Fordon skadat! +1 Straffpoäng',
    max_penalty_reached = 'Maximala straffpoäng uppnådda! Prov avbrutet.',
    time_left_1min = 'Sista minuten kvar!',
    time_left_30sec = 'Sista 30 sekunderna kvar!',
    time_left_10sec = 'Sista 10 sekunderna kvar!',
    time_expired = 'Tiden är slut! Prov avbrutet.',
    too_far_from_checkpoint = 'Du körde för långt från kontrollpunkten! Prov avbrutet.',
    vehicle_destroyed = 'Fordon förstört! Prov avbrutet.',
    practical_passed_msg = 'Grattis! Du klarade körprovet!',
    practical_failed_msg = 'Prov avbrutet! Maximala straffpoäng uppnådda.',

    -- Animation Messages
    pedestrian_warning = 'Var försiktig vid övergångsstället!',
    traffic_light_warning = 'Se på trafikljusen! Stanna vid rött!',
    traffic_light_info = 'Var uppmärksam på trafikljusen!',
    animal_warning = 'Varning! Det kan finnas hundar eller andra djur på vägen!',
    animal_info = 'Se upp för djur på vägen!',
    check_left = 'Kolla vänster innan du kör ut på vägen!',
    check_right = 'Kolla höger!',
    check_left_again = 'Kolla vänster igen!',
    check_safe = 'Säkert, du kan köra ut på vägen!',
    check_reminder = 'Glöm inte att kolla vänster och höger när du kör ut på vägen!',

    -- UI Text
    ui_start_theory = 'Starta Teori',
    ui_driver_exam = 'KÖRKORTSPROV',
    ui_need_theory = 'FÖR ATT TA PROVET',
    ui_complete_theory = 'MÅSTE DU KLARA TEORIN',
    ui_info = 'INFO',
    ui_one_answer = 'Endast ett svar är korrekt.',
    ui_question = 'Fråga #%s',
    ui_incomplete = 'Ofullständigt!',
    ui_answer_all = 'Vänligen svara på alla frågor innan du skickar in.',
    ui_theory_info = 'TEORI',
    ui_study_questions = 'Studera frågorna och korrekta svaren nedan.',

    -- License Types
    license_car = 'Bil',
    license_motorcycle = 'Motorcykel',
    license_truck = 'Lastbil',
    license_helicopter = 'Helikopter',
    license_plane = 'Flygplan',
    license_boat = 'Båt',

    -- Main UI
    ui_driving_school = 'TRAFIK',
    ui_school = 'SKOLA',
    ui_description = 'Ta körkort och kör säkert på vägen.',
    ui_submit_exam = 'SKICKA PROV',
    ui_close = 'STÄNG',

    -- License Cards
    ui_car_title = 'BIL',
    ui_motorcycle_title = 'MOTORCYKEL',
    ui_truck_title = 'LASTBIL',
    ui_helicopter_title = 'HELIKOPTER',
    ui_plane_title = 'FLYGPLAN',
    ui_boat_title = 'BÅT',

    -- Practical HUD
    ui_chance = 'Chans',
    ui_time = 'TID',
    ui_checkpoint = 'KONTROLLPUNKT',
    ui_penalty = 'Straff',
    ui_max_speed = 'MAX HASTIGHET',
    ui_practical_exam = 'KÖRPROV',
    ui_complete_tasks = 'Slutför alla uppgifter nedan för att klara körprovet.',

    -- Results
    ui_passed = 'GODKÄND',
    ui_failed = 'UNDERKÄND',
    ui_your_score = 'Din poäng:',
    ui_passed_desc = 'Grattis! Du har klarat provet.',
    ui_failed_desc = 'Du klarade inte provet. Försök igen.',

    -- Console Messages
    console_license_given = '[Trafikskola] %s - %s körkort utfärdat',

    -- Web UI
    Web = {
        web_driving = 'TRAFIK',
        web_school = 'SKOLA',
        web_description = 'Ta körkort och kör säkert på vägen. Klara teoriprovet och körprovet för att få ditt körkort.',
        web_submit_exam = 'SKICKA PROV',
        web_chance = 'Chans',
        web_time = 'TID',
        web_checkpoint = 'KONTROLLPUNKT',
        web_penalty = 'Straff',
        web_max_speed = 'MAX HASTIGHET',
        web_practical_exam = 'KÖRPROV',
        web_complete_tasks = 'Slutför alla uppgifter nedan för att klara körprovet.',
        web_passed = 'GODKÄND',
        web_failed = 'UNDERKÄND',
        web_your_score = 'Din poäng:',
        web_passed_desc = 'Grattis! Du har klarat provet.',
        web_failed_desc = 'Du klarade inte provet. Försök igen.',
        web_close = 'STÄNG',
        web_car_title = 'BIL',
        web_car_desc = 'Standardkörkort för personbilar och lätta lastbilar.',
        web_motorcycle_title = 'MOTORCYKEL',
        web_motorcycle_desc = 'Obligatoriskt körkort för motorcyklar och tvåhjuliga fordon.',
        web_truck_title = 'LASTBIL',
        web_truck_desc = 'Tungfordonslicens för lastbilar, släp och kommersiell transport.',
        web_helicopter_title = 'HELIKOPTER',
        web_helicopter_desc = 'Helikopterflygcertifikat för roterande luftfartyg.',
        web_plane_title = 'FLYGPLAN',
        web_plane_desc = 'Privatflygcertifikat för fasta vingar.',
        web_boat_title = 'BÅT',
        web_boat_desc = 'Båtkörkort för vattenfarkoster och marina fartyg.',
        web_start_theory = 'Starta Teori',
        web_theory_passed = 'Teori Godkänd',
        web_need_theory = 'FÖR ATT TA PROVET',
        web_complete_theory = 'MÅSTE DU KLARA TEORIN',
        web_driver_exam = 'KÖRKORTSPROV',
        web_already_passed = 'REDAN GODKÄND',
        web_license_obtained = 'Du har redan detta körkort.',
        web_license_complete = 'KÖRKORT KOMPLETT',
        web_info = 'INFO:',
        web_one_answer = 'Bara ett svar är korrekt.',
        web_question = 'Fråga #%s:',
        web_start_engine = 'Starta motorn',
        web_reach_checkpoint = 'Nå checkpoint %s/%s'
    },

    -- Questions
    Questions = {
        moto = {
            {
                question = 'Vilken skyddsutrustning är obligatorisk vid motorcykelkörning?',
                answers = {'Hjälm, handskar, stövlar', 'Endast hjälm', 'Hjälm och jacka', 'Ingen krävs'},
                correct = 1
            },
            {
                question = 'Får man köra mellan körfälten med motorcykel?',
                answers = {'Nej, det är förbjudet', 'Ja, vid trafikstockning', 'Endast vid nödsituationer', 'Ja, alltid'},
                correct = 1
            },
            {
                question = 'Vilka regler gäller för parkering av motorcykel?',
                answers = {'Parkera vertikalt, skada inte trottoaren', 'Kan parkera horisontellt', 'Kan parkera var som helst', 'Kan inte parkera'},
                correct = 1
            },
            {
                question = 'Vilka ljus ska användas vid nattkörning?',
                answers = {'Helljus ska vara på', 'Halvljus räcker', 'Endast bakljus', 'Ljus kan vara av'},
                correct = 1
            },
            {
                question = 'Hur ofta ska däcktrycket kontrolleras?',
                answers = {'Före varje användning', 'En gång i veckan', 'En gång i månaden', 'En gång om året'},
                correct = 1
            },
            {
                question = 'Vad är hastighetsgränsen på motorvägen för motorcyklar?',
                answers = {'120 km/h', '130 km/h', '140 km/h', '150 km/h'},
                correct = 1
            },
            {
                question = 'Vad är minimiåldern för att ta med passagerare?',
                answers = {'12 år', '14 år', '16 år', '18 år'},
                correct = 1
            },
            {
                question = 'Vilken teknik ska användas vid bromsning?',
                answers = {'Frambroms 70%, bakbroms 30%', 'Endast frambroms', 'Endast bakbroms', 'Motorbroms'},
                correct = 1
            },
            {
                question = 'Vad ska man göra i en kurva?',
                answers = {'Luta kroppen inåt, minska hastigheten', 'Fortsätt i normal hastighet', 'Kör snabbare', 'Spelar ingen roll'},
                correct = 1
            },
            {
                question = 'Vad är alkoholgränsen vid motorcykelkörning?',
                answers = {'0,00 promille (helt förbjudet)', '0,05 promille', '0,10 promille', '0,20 promille'},
                correct = 1
            },
            {
                question = 'Vilket avstånd ska hållas vid regnigt väder?',
                answers = {'Dubbelt normalt avstånd', 'Normalt avstånd räcker', 'Kan följa tätt', 'Spelar ingen roll'},
                correct = 1
            },
            {
                question = 'När ska varningsblinkers sättas på?',
                answers = {'Vid nödsituationer och långsam körning', 'Ska alltid vara på', 'Ska aldrig vara på', 'Endast på natten'},
                correct = 1
            }
        },

        car = {
            {
                question = 'Vad är hastighetsgränsen i staden?',
                answers = {'50 km/h', '60 km/h', '70 km/h', '80 km/h'},
                correct = 1
            },
            {
                question = 'Vad ska du göra vid rött ljus?',
                answers = {'Stanna', 'Sakta ner', 'Fortsätta', 'Sväng vänster'},
                correct = 1
            },
            {
                question = 'Är säkerhetsbälte obligatoriskt?',
                answers = {'Ja, för förare och alla passagerare', 'Endast för föraren', 'Endast för framsätena', 'Nej'},
                correct = 1
            },
            {
                question = 'Vad är hastighetsgränsen på motorvägen?',
                answers = {'120 km/h', '130 km/h', '140 km/h', '150 km/h'},
                correct = 1
            },
            {
                question = 'Vad är alkoholgränsen vid bilkörning?',
                answers = {'0,05 promille', '0,00 promille', '0,10 promille', '0,20 promille'},
                correct = 1
            },
            {
                question = 'Får motorn vara igång när parkerad?',
                answers = {'Nej, det orsakar föroreningar', 'Ja, en kort stund', 'Endast på vintern', 'Spelar ingen roll'},
                correct = 1
            },
            {
                question = 'Vad är minsta avståndet från hörn vid parkering?',
                answers = {'5 meter', '3 meter', '1 meter', 'Spelar ingen roll'},
                correct = 1
            },
            {
                question = 'Är mobiltelefon förbjuden under körning?',
                answers = {'Ja, absolut förbjudet', 'Endast med headset tillåtet', 'Endast när stillastående', 'Nej, det är tillåtet'},
                correct = 1
            },
            {
                question = 'Från vilket körfält ska omkörning ske?',
                answers = {'Köra om från vänster körfält', 'Köra om från höger körfält', 'Från båda körfälten', 'Spelar ingen roll'},
                correct = 1
            },
            {
                question = 'Vilken signal ska användas vid högersväng?',
                answers = {'Höger blinker', 'Vänster blinker', 'Varningsblinkers', 'Ingen signal behövs'},
                correct = 1
            },
            {
                question = 'Upp till vilken ålder är barnstol obligatorisk?',
                answers = {'Till 12 år eller 135 cm längd', 'Till 6 år', 'Till 10 år', 'Inte obligatoriskt'},
                correct = 1
            },
            {
                question = 'Vad är minsta mönsterdjup på däcken?',
                answers = {'1,6 mm', '2,0 mm', '3,0 mm', 'Spelar ingen roll'},
                correct = 1
            }
        },

        truck = {
            {
                question = 'Vad är hastighetsgränsen i staden för lastbilar?',
                answers = {'50 km/h', '60 km/h', '70 km/h', '80 km/h'},
                correct = 1
            },
            {
                question = 'Vad ska du göra vid rött ljus?',
                answers = {'Stanna', 'Sakta ner', 'Fortsätta', 'Sväng vänster'},
                correct = 1
            },
            {
                question = 'Är säkerhetsbälte obligatoriskt i lastbil?',
                answers = {'Ja, för förare och alla passagerare', 'Endast för föraren', 'Endast för framsätena', 'Nej'},
                correct = 1
            },
            {
                question = 'Vad är hastighetsgränsen på motorvägen för lastbilar?',
                answers = {'90 km/h', '80 km/h', '100 km/h', '110 km/h'},
                correct = 1
            },
            {
                question = 'Vad är alkoholgränsen för lastbilskörning?',
                answers = {'0,00 promille (Yrkesfordon)', '0,05 promille', '0,10 promille', '0,20 promille'},
                correct = 1
            },
            {
                question = 'Får motorn vara igång när parkerad?',
                answers = {'Nej, det orsakar föroreningar', 'Ja, en kort stund', 'Endast på vintern', 'Spelar ingen roll'},
                correct = 1
            },
            {
                question = 'Ska döda vinklar kontrolleras vid manövrering?',
                answers = {'Ja, mycket viktigt', 'Nej, inte nödvändigt', 'Endast på natten', 'Spelar ingen roll'},
                correct = 1
            },
            {
                question = 'Är mobiltelefon förbjuden under körning?',
                answers = {'Ja, absolut förbjudet', 'Endast med headset tillåtet', 'Endast när stillastående', 'Nej, det är tillåtet'},
                correct = 1
            },
            {
                question = 'Vad ska man göra i nerförsbacke?',
                answers = {'Använd låg växel', 'Lägg i friläge', 'Stäng av motorn', 'Accelerera'},
                correct = 1
            },
            {
                question = 'Vart ska lastbilen svinga vid högersväng?',
                answers = {'Svinga vänster för vid sväng', 'Svinga höger för snäv sväng', 'Sväng direkt', 'Spelar ingen roll'},
                correct = 1
            },
            {
                question = 'Vad är syftet med färdskrivaren?',
                answers = {'Registrerar kör- och vilotider', 'Visar hastighet', 'Mäter bränsle', 'Spelar radio'},
                correct = 1
            },
            {
                question = 'Vad är minsta mönsterdjup för lastbilar?',
                answers = {'1,6 mm', '2,0 mm', '3,0 mm', 'Spelar ingen roll'},
                correct = 1
            }
        },

        helicopter = {
            {
                question = 'Vad är minsta säkra höjd över bebyggda områden?',
                answers = {'500 fot', '300 fot', '1000 fot', '100 fot'},
                correct = 1
            },
            {
                question = 'Vad ska kontrolleras innan helikoptermotorn startas?',
                answers = {'Rotorområdet fritt, bränslenivå, kontroller', 'Endast bränslenivå', 'Endast rotorområdet', 'Inget speciellt'},
                correct = 1
            },
            {
                question = 'Vad är autorotation i helikoptrar?',
                answers = {'Nödlandning utan motorkraft', 'Normalt flygläge', 'Startprocedur', 'Parkeringsläge'},
                correct = 1
            },
            {
                question = 'Vad får helikoptern att rotera utan pilotinmatning?',
                answers = {'Vridmomenteffekt från huvudrotorn', 'Endast vind', 'Viktfördelning', 'Bränsleförbrukning'},
                correct = 1
            },
            {
                question = 'Vad är syftet med stjärtrotorn?',
                answers = {'Motverka huvudrotorns vridmoment', 'Öka hastighet', 'Nödbroms', 'Bränsleeffektivitet'},
                correct = 1
            },
            {
                question = 'Vilket väderförhållande är farligast för helikoptrar?',
                answers = {'Starka vindbyar', 'Lätt regn', 'Soligt väder', 'Kall temperatur'},
                correct = 1
            },
            {
                question = 'Vad betyder VNE inom flyg?',
                answers = {'Hastighet Aldrig Överskrid', 'Mycket Normal Motor', 'Visuell Navigationsutrustning', 'Vertikal Navigeringsingång'},
                correct = 1
            },
            {
                question = 'Vad göra om motorn stannar under hovring?',
                answers = {'Sänk kollektivet, utför autorotation', 'Dra upp kollektivet', 'Stäng av alla system', 'Hoppa ut'},
                correct = 1
            },
            {
                question = 'Vad är rätt inflygningsvinkel för landning?',
                answers = {'Grund inflygningsvinkel', 'Vertikal nedgång', 'Mycket brant vinkel', 'Vinkel spelar ingen roll'},
                correct = 1
            },
            {
                question = 'Vilka dokument måste finnas ombord under flygning?',
                answers = {'Flygcertifikat, luftfartygsregistrering, luftvärdighetsbevis', 'Endast flygcertifikat', 'Endast registrering', 'Inga dokument behövs'},
                correct = 1
            },
            {
                question = 'Vad är markeffekt vid helikopterflygning?',
                answers = {'Ökad lyft nära marken', 'Minskad lyft nära marken', 'Ingen effekt nära marken', 'Motorboost nära marken'},
                correct = 1
            },
            {
                question = 'Vad är alkoholgränsen för helikopterpiloter?',
                answers = {'0,00 promille (helt förbjudet)', '0,05 promille', '0,02 promille', '0,08 promille'},
                correct = 1
            }
        },

        plane = {
            {
                question = 'Vad är syftet med skevrodren på ett flygplan?',
                answers = {'Styra rollrörelse', 'Styra nickrörelse', 'Styra girrörelse', 'Öka hastighet'},
                correct = 1
            },
            {
                question = 'Vad mäter höjdmätaren?',
                answers = {'Höjd över havsytan', 'Hastighet', 'Riktning', 'Bränslenivå'},
                correct = 1
            },
            {
                question = 'Vad är stall inom flyg?',
                answers = {'Förlust av lyft på grund av hög anfallsvinkel', 'Motorstopp', 'Landningsprocedur', 'Normal flygning'},
                correct = 1
            },
            {
                question = 'Vad är minsta sikt för VFR-flygning?',
                answers = {'3 statute miles', '1 statute mile', '5 statute miles', 'Inget minimum'},
                correct = 1
            },
            {
                question = 'Vad gör klaffarna vid landning?',
                answers = {'Ökar lyft och luftmotstånd för långsammare landning', 'Ökar hastighet', 'Vrider flygplanet', 'Ingenting'},
                correct = 1
            },
            {
                question = 'Vad är syftet med sidroder?',
                answers = {'Styra girrörelse', 'Styra rollrörelse', 'Styra nickrörelse', 'Styra hastighet'},
                correct = 1
            },
            {
                question = 'Vad ska kontrolleras vid förflygningsinspektion?',
                answers = {'Bränsle, olja, styrytor, däck', 'Endast bränsle', 'Endast motor', 'Inget speciellt'},
                correct = 1
            },
            {
                question = 'Vad är ATIS?',
                answers = {'Automatisk Terminalinformationstjänst', 'Flygtrafik Informationssystem', 'Flygplansteknisk Information', 'Flygutbildningsinformation'},
                correct = 1
            },
            {
                question = 'Vad är trafikvarvsöjden?',
                answers = {'1000 fot AGL', '500 fot AGL', '2000 fot AGL', '5000 fot AGL'},
                correct = 1
            },
            {
                question = 'Vad betyder transponderkod 7700?',
                answers = {'Nödsituation', 'Radiofel', 'Kapning', 'Normal operation'},
                correct = 1
            },
            {
                question = 'Vad är rätt åtgärd vid motorstopp?',
                answers = {'Håll bästa glidhastighet, hitta landningsplats', 'Panik och överge flygplanet', 'Ignorera och fortsätt', 'Full gas'},
                correct = 1
            },
            {
                question = 'Vad är alkoholgränsen för piloter?',
                answers = {'0,00 promille och 8 timmar från flaska till spak', '0,05 promille', '0,02 promille', 'Ingen gräns'},
                correct = 1
            }
        },

        boat = {
            {
                question = 'Vilken sida av båten är "babord"?',
                answers = {'Vänster sida', 'Höger sida', 'För', 'Akter'},
                correct = 1
            },
            {
                question = 'Vilken sida av båten är "styrbord"?',
                answers = {'Höger sida', 'Vänster sida', 'För', 'Akter'},
                correct = 1
            },
            {
                question = 'Vilken färg har babords navigationsljus?',
                answers = {'Röd', 'Grön', 'Vit', 'Blå'},
                correct = 1
            },
            {
                question = 'Vilken färg har styrbords navigationsljus?',
                answers = {'Grön', 'Röd', 'Vit', 'Gul'},
                correct = 1
            },
            {
                question = 'Vad ska kontrolleras innan motorn startas?',
                answers = {'Bränsle, olja och säkerhetsutrustning', 'Bara starta och köra', 'Endast kontrollera bränsle', 'Inget speciellt'},
                correct = 1
            },
            {
                question = 'Vad är minsta säkra avståndet till simmare?',
                answers = {'50 meter', '10 meter', '5 meter', 'Inget minimum'},
                correct = 1
            },
            {
                question = 'Vem har väjningsplikt - segelbåt eller motorbåt?',
                answers = {'Segelbåt har företräde', 'Motorbåt', 'Större fartyg', 'Snabbare fartyg'},
                correct = 1
            },
            {
                question = 'Vad göra vid man överbord?',
                answers = {'Kasta flytutrustning, markera position, vänd tillbaka', 'Fortsätt köra', 'Bara ring polisen', 'Ignorera'},
                correct = 1
            },
            {
                question = 'Vilken säkerhetsutrustning krävs på en båt?',
                answers = {'Flytvästar till alla passagerare', 'Endast för kaptenen', 'Endast vid nödsituationer', 'Inte obligatoriskt'},
                correct = 1
            },
            {
                question = 'Vad betyder en lång tutsignal?',
                answers = {'Varningssignal', 'Svänger vänster', 'Svänger höger', 'Stannar'},
                correct = 1
            },
            {
                question = 'Vad är hastighetsgränsen i hamn-/marinaområden?',
                answers = {'Ingen svallvåg / låg hastighet', 'Full hastighet tillåten', '50 knop', 'Ingen gräns'},
                correct = 1
            },
            {
                question = 'Vad är alkoholgränsen för båtförare?',
                answers = {'0,05 promille eller lägre beroende på region', '0,10 promille', '0,20 promille', 'Ingen gräns'},
                correct = 1
            }
        }
    }
}
