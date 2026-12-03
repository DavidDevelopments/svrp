Locales = Locales or {}

Locales['nl'] = {
    -- NPC & Blip
    npc_label = 'Rijschool',
    npc_interact = 'Rijschool',
    press_e_to_interact = '[E] Rijschool',

    -- Notifications
    not_enough_money = 'Niet genoeg geld! Vereist: $%s',
    exam_paid = '$%s betaald. Examen start...',
    exam_cancelled = 'Rijexamen geannuleerd. $%s terugbetaald.',
    theory_passed = 'Gefeliciteerd! Je bent geslaagd voor het theorie-examen. Je kunt nu het praktijkexamen doen.',
    theory_failed = 'Je bent gezakt voor het examen. Je score: %s%%. $%s terugbetaald.',
    theory_failed_no_refund = 'Je bent gezakt voor het examen. Je score: %s%%. Minimaal vereist: %s%%.',
    practical_passed = 'Gefeliciteerd! Je bent geslaagd voor het praktijkexamen! Je rijbewijs is uitgegeven.',
    practical_failed = 'Je bent gezakt voor het praktijkexamen. Je kunt het opnieuw proberen.',
    invalid_license_type = 'Ongeldig rijbewijstype!',
    theory_required = 'Je moet eerst slagen voor het theorie-examen!',
    no_practical_config = 'Praktijkexamen instellingen niet gevonden!',
    cant_exit_vehicle = 'Je kunt niet uitstappen tijdens het praktijkexamen!',

    -- Practical Exam Messages
    practical_started = 'Praktijkexamen gestart! Ga naar de checkpoints. Snelheidslimiet: %s km/u',
    checkpoint_completed = 'Checkpoint %s voltooid!',
    speed_limit_exceeded = 'Snelheidslimiet overschreden! Strafpunten: %s/%s',
    speed_limit_increased = 'Snelheidslimiet verhoogd naar %s km/u!',
    vehicle_damaged = 'Voertuig beschadigd! +1 Strafpunt',
    max_penalty_reached = 'Maximum strafpunten bereikt! Examen geannuleerd.',
    time_left_1min = 'Laatste minuut over!',
    time_left_30sec = 'Laatste 30 seconden over!',
    time_left_10sec = 'Laatste 10 seconden over!',
    time_expired = 'Tijd verstreken! Examen geannuleerd.',
    too_far_from_checkpoint = 'Je bent te ver van het checkpoint! Examen geannuleerd.',
    vehicle_destroyed = 'Voertuig vernietigd! Examen geannuleerd.',
    practical_passed_msg = 'Gefeliciteerd! Je bent geslaagd voor het praktijkexamen!',
    practical_failed_msg = 'Examen geannuleerd! Maximum strafpunten bereikt.',

    -- Animation Messages
    pedestrian_warning = 'Let op bij het zebrapad!',
    traffic_light_warning = 'Let op de verkeerslichten! Stop bij rood!',
    traffic_light_info = 'Let op de verkeerslichten!',
    animal_warning = 'Waarschuwing! Er kunnen honden of andere dieren op de weg zijn!',
    animal_info = 'Let op dieren op de weg!',
    check_left = 'Kijk links voor je de weg op gaat!',
    check_right = 'Kijk rechts!',
    check_left_again = 'Kijk opnieuw links!',
    check_safe = 'Veilig, je kunt de weg op!',
    check_reminder = 'Vergeet niet links en rechts te kijken bij het oprijden!',

    -- UI Text
    ui_start_theory = 'Start Theorie',
    ui_driver_exam = 'RIJEXAMEN',
    ui_need_theory = 'OM EXAMEN TE DOEN',
    ui_complete_theory = 'MOET JE DE THEORIE VOLTOOIEN',
    ui_info = 'INFO',
    ui_one_answer = 'Slechts één antwoord is correct.',
    ui_question = 'Vraag #%s',
    ui_incomplete = 'Onvolledig!',
    ui_answer_all = 'Beantwoord alle vragen voordat je instuurt.',
    ui_theory_info = 'THEORIE',
    ui_study_questions = 'Bestudeer de vragen en correcte antwoorden hieronder.',

    -- License Types
    license_car = 'Auto',
    license_motorcycle = 'Motor',
    license_truck = 'Vrachtwagen',
    license_helicopter = 'Helikopter',
    license_plane = 'Vliegtuig',
    license_boat = 'Boot',

    -- Main UI
    ui_driving_school = 'RIJ',
    ui_school = 'SCHOOL',
    ui_description = 'Haal je rijbewijs en rij veilig de weg op.',
    ui_submit_exam = 'EXAMEN INLEVEREN',
    ui_close = 'SLUITEN',

    -- License Cards
    ui_car_title = 'AUTO',
    ui_motorcycle_title = 'MOTOR',
    ui_truck_title = 'VRACHTWAGEN',
    ui_helicopter_title = 'HELIKOPTER',
    ui_plane_title = 'VLIEGTUIG',
    ui_boat_title = 'BOOT',

    -- Practical HUD
    ui_chance = 'Kans',
    ui_time = 'TIJD',
    ui_checkpoint = 'CHECKPOINT',
    ui_penalty = 'Straf',
    ui_max_speed = 'MAX SNELHEID',
    ui_practical_exam = 'PRAKTIJKEXAMEN',
    ui_complete_tasks = 'Voltooi alle taken hieronder om te slagen voor het praktijkexamen.',

    -- Results
    ui_passed = 'GESLAAGD',
    ui_failed = 'GEZAKT',
    ui_your_score = 'Je score:',
    ui_passed_desc = 'Gefeliciteerd! Je hebt het examen succesvol afgerond.',
    ui_failed_desc = 'Je bent niet geslaagd. Probeer het opnieuw.',

    -- Console Messages
    console_license_given = '[Rijschool] %s - %s rijbewijs uitgegeven',

    -- Web UI
    Web = {
        web_driving = 'RIJ',
        web_school = 'SCHOOL',
        web_description = 'Haal je rijbewijs en rij veilig de weg op. Voltooi het theorie-examen en de praktische rijtest om je rijbewijs te krijgen.',
        web_submit_exam = 'EXAMEN INLEVEREN',
        web_chance = 'Kans',
        web_time = 'TIJD',
        web_checkpoint = 'CHECKPOINT',
        web_penalty = 'Straf',
        web_max_speed = 'MAX SNELHEID',
        web_practical_exam = 'PRAKTIJKEXAMEN',
        web_complete_tasks = 'Voltooi alle taken hieronder om te slagen voor het praktijkexamen.',
        web_passed = 'GESLAAGD',
        web_failed = 'GEZAKT',
        web_your_score = 'Je score:',
        web_passed_desc = 'Gefeliciteerd! Je hebt het examen succesvol afgerond.',
        web_failed_desc = 'Je bent niet geslaagd. Probeer het opnieuw.',
        web_close = 'SLUITEN',
        web_car_title = 'AUTO',
        web_car_desc = 'Standaard rijbewijs voor personenauto\'s en lichte vrachtwagens.',
        web_motorcycle_title = 'MOTOR',
        web_motorcycle_desc = 'Vereist rijbewijs voor het besturen van motorfietsen en tweewielers.',
        web_truck_title = 'VRACHTWAGEN',
        web_truck_desc = 'Zwaar voertuig rijbewijs voor vrachtwagens, aanhangers en commercieel transport.',
        web_helicopter_title = 'HELIKOPTER',
        web_helicopter_desc = 'Helikopter pilootlicentie voor het besturen van rotorluchtvaarttuigen.',
        web_plane_title = 'VLIEGTUIG',
        web_plane_desc = 'Privé pilootlicentie voor het besturen van vaste vleugelvliegtuigen.',
        web_boat_title = 'BOOT',
        web_boat_desc = 'Vaarbewijs voor het besturen van watervoertuigen en zeeschepen.',
        web_start_theory = 'Start Theorie',
        web_theory_passed = 'Theorie Geslaagd',
        web_need_theory = 'OM EXAMEN TE DOEN',
        web_complete_theory = 'MOET JE DE THEORIE VOLTOOIEN',
        web_driver_exam = 'RIJEXAMEN',
        web_already_passed = 'AL GESLAAGD',
        web_license_obtained = 'Je hebt dit rijbewijs al behaald.',
        web_license_complete = 'RIJBEWIJS COMPLEET',
        web_info = 'INFO:',
        web_one_answer = 'Slechts één antwoord is juist.',
        web_question = 'Vraag #%s:',
        web_start_engine = 'Start de motor',
        web_reach_checkpoint = 'Bereik checkpoint %s/%s'
    },

    -- Questions
    Questions = {
        moto = {
            {
                question = 'Welke beschermende uitrusting is verplicht op de motor?',
                answers = {'Helm, handschoenen, laarzen', 'Alleen helm', 'Helm en jas', 'Geen vereist'},
                correct = 1
            },
            {
                question = 'Mag je met een motor tussen de rijstroken door rijden?',
                answers = {'Nee, het is verboden', 'Ja, bij file', 'Alleen bij noodgevallen', 'Ja, altijd'},
                correct = 1
            },
            {
                question = 'Welke regels gelden voor het parkeren van een motor?',
                answers = {'Verticaal parkeren, stoep niet beschadigen', 'Mag horizontaal parkeren', 'Mag overal parkeren', 'Mag niet parkeren'},
                correct = 1
            },
            {
                question = 'Welke verlichting gebruiken bij nacht rijden?',
                answers = {'Groot licht moet aan', 'Dimlicht is voldoende', 'Alleen achterlichten', 'Verlichting mag uit'},
                correct = 1
            },
            {
                question = 'Hoe vaak de bandenspanning controleren?',
                answers = {'Voor elk gebruik', 'Eén keer per week', 'Eén keer per maand', 'Eén keer per jaar'},
                correct = 1
            },
            {
                question = 'Wat is de maximumsnelheid op de snelweg voor motoren?',
                answers = {'120 km/u', '130 km/u', '140 km/u', '150 km/u'},
                correct = 1
            },
            {
                question = 'Wat is de minimumleeftijd voor het vervoeren van een passagier?',
                answers = {'12 jaar', '14 jaar', '16 jaar', '18 jaar'},
                correct = 1
            },
            {
                question = 'Welke techniek gebruiken bij remmen?',
                answers = {'Voorrem 70%, achterrem 30%', 'Alleen voorrem', 'Alleen achterrem', 'Motorrem'},
                correct = 1
            },
            {
                question = 'Wat te doen bij het nemen van een bocht?',
                answers = {'Lichaam naar binnen leunen, snelheid verminderen', 'Normale snelheid aanhouden', 'Sneller gaan', 'Maakt niet uit'},
                correct = 1
            },
            {
                question = 'Wat is de alcohollimiet op de motor?',
                answers = {'0,00 promille (volledig verboden)', '0,05 promille', '0,10 promille', '0,20 promille'},
                correct = 1
            },
            {
                question = 'Welke afstand houden bij regenachtig weer?',
                answers = {'Dubbele normale afstand', 'Normale afstand is voldoende', 'Mag dicht volgen', 'Maakt niet uit'},
                correct = 1
            },
            {
                question = 'Wanneer de alarmlichten aanzetten?',
                answers = {'Bij noodgevallen en langzaam rijden', 'Moeten altijd aan', 'Mogen nooit aan', 'Alleen \'s nachts'},
                correct = 1
            }
        },

        car = {
            {
                question = 'Wat is de maximumsnelheid in de stad?',
                answers = {'50 km/u', '60 km/u', '70 km/u', '80 km/u'},
                correct = 1
            },
            {
                question = 'Wat te doen bij een rood stoplicht?',
                answers = {'Stoppen', 'Vertragen', 'Doorgaan', 'Links afslaan'},
                correct = 1
            },
            {
                question = 'Is het dragen van een gordel verplicht?',
                answers = {'Ja, voor bestuurder en alle passagiers', 'Alleen voor de bestuurder', 'Alleen voor voorstoelen', 'Nee'},
                correct = 1
            },
            {
                question = 'Wat is de maximumsnelheid op de snelweg?',
                answers = {'120 km/u', '130 km/u', '140 km/u', '150 km/u'},
                correct = 1
            },
            {
                question = 'Wat is de alcohollimiet bij autorijden?',
                answers = {'0,05 promille', '0,00 promille', '0,10 promille', '0,20 promille'},
                correct = 1
            },
            {
                question = 'Mag de motor aan blijven staan bij parkeren?',
                answers = {'Nee, het veroorzaakt vervuiling', 'Ja, kort', 'Alleen in de winter', 'Maakt niet uit'},
                correct = 1
            },
            {
                question = 'Wat is de minimale afstand tot hoeken bij parkeren?',
                answers = {'5 meter', '3 meter', '1 meter', 'Maakt niet uit'},
                correct = 1
            },
            {
                question = 'Is het gebruik van een mobiele telefoon tijdens het rijden verboden?',
                answers = {'Ja, absoluut verboden', 'Alleen met headset toegestaan', 'Alleen stilstaand', 'Nee, het is toegestaan'},
                correct = 1
            },
            {
                question = 'Vanaf welke rijstrook moet je inhalen?',
                answers = {'Inhalen vanaf de linkerrijstrook', 'Inhalen vanaf de rechterrijstrook', 'Vanaf beide rijstroken', 'Maakt niet uit'},
                correct = 1
            },
            {
                question = 'Welk signaal gebruiken bij rechts afslaan?',
                answers = {'Rechter richtingaanwijzer', 'Linker richtingaanwijzer', 'Alarmlichten', 'Geen signaal nodig'},
                correct = 1
            },
            {
                question = 'Tot welke leeftijd is een kinderzitje verplicht?',
                answers = {'Tot 12 jaar of 135 cm lengte', 'Tot 6 jaar', 'Tot 10 jaar', 'Niet verplicht'},
                correct = 1
            },
            {
                question = 'Wat is de minimale profieldiepte van de band?',
                answers = {'1,6 mm', '2,0 mm', '3,0 mm', 'Maakt niet uit'},
                correct = 1
            }
        },

        truck = {
            {
                question = 'Wat is de maximumsnelheid in de stad voor vrachtwagens?',
                answers = {'50 km/u', '60 km/u', '70 km/u', '80 km/u'},
                correct = 1
            },
            {
                question = 'Wat te doen bij een rood stoplicht?',
                answers = {'Stoppen', 'Vertragen', 'Doorgaan', 'Links afslaan'},
                correct = 1
            },
            {
                question = 'Is het dragen van een gordel verplicht in een vrachtwagen?',
                answers = {'Ja, voor bestuurder en alle passagiers', 'Alleen voor de bestuurder', 'Alleen voor voorstoelen', 'Nee'},
                correct = 1
            },
            {
                question = 'Wat is de maximumsnelheid op de snelweg voor vrachtwagens?',
                answers = {'90 km/u', '80 km/u', '100 km/u', '110 km/u'},
                correct = 1
            },
            {
                question = 'Wat is de alcohollimiet bij het rijden van een vrachtwagen?',
                answers = {'0,00 promille (Bedrijfsvoertuig)', '0,05 promille', '0,10 promille', '0,20 promille'},
                correct = 1
            },
            {
                question = 'Mag de motor aan blijven staan bij parkeren?',
                answers = {'Nee, het veroorzaakt vervuiling', 'Ja, kort', 'Alleen in de winter', 'Maakt niet uit'},
                correct = 1
            },
            {
                question = 'Moeten dode hoeken gecontroleerd worden bij manoeuvreren?',
                answers = {'Ja, zeer belangrijk', 'Nee, niet nodig', 'Alleen \'s nachts', 'Maakt niet uit'},
                correct = 1
            },
            {
                question = 'Is het gebruik van een mobiele telefoon tijdens het rijden verboden?',
                answers = {'Ja, absoluut verboden', 'Alleen met headset toegestaan', 'Alleen stilstaand', 'Nee, het is toegestaan'},
                correct = 1
            },
            {
                question = 'Wat te doen bij het afdalen van een helling?',
                answers = {'Lage versnelling gebruiken', 'In vrij zetten', 'Motor uitzetten', 'Versnellen'},
                correct = 1
            },
            {
                question = 'Waar moet de vrachtwagen uitwijken bij rechts afslaan?',
                answers = {'Naar links uitwijken voor brede bocht', 'Naar rechts uitwijken voor krappe bocht', 'Direct afslaan', 'Maakt niet uit'},
                correct = 1
            },
            {
                question = 'Wat is het doel van de tachograaf?',
                answers = {'Registreert rij- en rusttijden', 'Toont snelheid', 'Meet brandstof', 'Speelt radio'},
                correct = 1
            },
            {
                question = 'Wat is de minimale profieldiepte voor vrachtwagenbanden?',
                answers = {'1,6 mm', '2,0 mm', '3,0 mm', 'Maakt niet uit'},
                correct = 1
            }
        },

        helicopter = {
            {
                question = 'Wat is de minimale veilige hoogte boven bebouwde gebieden?',
                answers = {'500 voet', '300 voet', '1000 voet', '100 voet'},
                correct = 1
            },
            {
                question = 'Wat controleren voor het starten van de helikoptermotor?',
                answers = {'Rotorgebied vrij, brandstofniveau, besturing', 'Alleen brandstofniveau', 'Alleen rotorgebied', 'Niets speciaals'},
                correct = 1
            },
            {
                question = 'Wat is autorotatie bij helikopters?',
                answers = {'Noodlanding zonder motorvermogen', 'Normale vliegmodus', 'Startprocedure', 'Parkeermodus'},
                correct = 1
            },
            {
                question = 'Wat veroorzaakt dat de helikopter draait zonder pilootinput?',
                answers = {'Koppeleffect van hoofdrotor', 'Alleen wind', 'Gewichtsverdeling', 'Brandstofverbruik'},
                correct = 1
            },
            {
                question = 'Wat is het doel van de staartrotor?',
                answers = {'Hoofdrotor koppel tegengaan', 'Snelheid verhogen', 'Noodrem', 'Brandstofefficiëntie'},
                correct = 1
            },
            {
                question = 'Welke weersomstandigheid is het gevaarlijkst voor helikopters?',
                answers = {'Sterke windstoten', 'Lichte regen', 'Zonnig weer', 'Koude temperatuur'},
                correct = 1
            },
            {
                question = 'Wat betekent VNE in de luchtvaart?',
                answers = {'Snelheid Nooit Overschrijden', 'Zeer Normale Motor', 'Visuele Navigatie Apparatuur', 'Verticale Navigatie Invoer'},
                correct = 1
            },
            {
                question = 'Wat te doen als de motor uitvalt tijdens zweven?',
                answers = {'Collectief verlagen, autorotatie uitvoeren', 'Collectief omhoog trekken', 'Alle systemen uitzetten', 'Eruit springen'},
                correct = 1
            },
            {
                question = 'Wat is de juiste naderingshoek voor landing?',
                answers = {'Ondiepe naderingshoek', 'Verticale val', 'Zeer steile hoek', 'Hoek maakt niet uit'},
                correct = 1
            },
            {
                question = 'Welke documenten moeten aan boord zijn tijdens de vlucht?',
                answers = {'Vliegbrevet, luchtvaartregistratie, luchtwaardigheid', 'Alleen vliegbrevet', 'Alleen registratie', 'Geen documenten nodig'},
                correct = 1
            },
            {
                question = 'Wat is grondeffect bij helikoptervlucht?',
                answers = {'Verhoogde lift nabij de grond', 'Verminderde lift nabij de grond', 'Geen effect nabij de grond', 'Motorboost nabij de grond'},
                correct = 1
            },
            {
                question = 'Wat is de alcohollimiet voor helikopterpiloten?',
                answers = {'0,00 promille (volledig verboden)', '0,05 promille', '0,02 promille', '0,08 promille'},
                correct = 1
            }
        },

        plane = {
            {
                question = 'Wat is het doel van de rolroeren op een vliegtuig?',
                answers = {'Rolbeweging regelen', 'Stampen regelen', 'Gieren regelen', 'Snelheid verhogen'},
                correct = 1
            },
            {
                question = 'Wat meet de hoogtemeter?',
                answers = {'Hoogte boven zeeniveau', 'Snelheid', 'Richting', 'Brandstofniveau'},
                correct = 1
            },
            {
                question = 'Wat is een overtrek in de luchtvaart?',
                answers = {'Liftverlies door hoge aanvalshoek', 'Motorstoring', 'Landingsprocedure', 'Normale vlucht'},
                correct = 1
            },
            {
                question = 'Wat is de minimale zichtbaarheid voor VFR-vlucht?',
                answers = {'3 landmijlen', '1 landmijl', '5 landmijlen', 'Geen minimum'},
                correct = 1
            },
            {
                question = 'Wat doen de flappen tijdens de landing?',
                answers = {'Lift en weerstand verhogen voor langzamere landing', 'Snelheid verhogen', 'Het vliegtuig draaien', 'Niets'},
                correct = 1
            },
            {
                question = 'Wat is het doel van het richtingsroer?',
                answers = {'Gierbeweging regelen', 'Rolbeweging regelen', 'Stampen regelen', 'Snelheid regelen'},
                correct = 1
            },
            {
                question = 'Wat controleren tijdens de pre-flight inspectie?',
                answers = {'Brandstof, olie, stuurvlakken, banden', 'Alleen brandstof', 'Alleen motor', 'Niets speciaals'},
                correct = 1
            },
            {
                question = 'Wat is ATIS?',
                answers = {'Automatische Terminal Informatie Service', 'Luchtverkeer Informatie Systeem', 'Vliegtuig Technische Informatie', 'Luchtvaart Training Informatie'},
                correct = 1
            },
            {
                question = 'Wat is de verkeerscircuit hoogte?',
                answers = {'1000 voet AGL', '500 voet AGL', '2000 voet AGL', '5000 voet AGL'},
                correct = 1
            },
            {
                question = 'Wat betekent transpondercode 7700?',
                answers = {'Noodgeval', 'Radiostoring', 'Kaping', 'Normale operatie'},
                correct = 1
            },
            {
                question = 'Wat is de juiste actie bij motorstoring?',
                answers = {'Beste glijsnelheid behouden, landingsplaats zoeken', 'In paniek raken en vliegtuig verlaten', 'Negeren en doorgaan', 'Vol gas'},
                correct = 1
            },
            {
                question = 'Wat is de alcohollimiet voor piloten?',
                answers = {'0,00 promille en 8 uur van fles tot gas', '0,05 promille', '0,02 promille', 'Geen limiet'},
                correct = 1
            }
        },

        boat = {
            {
                question = 'Welke kant van de boot is "bakboord"?',
                answers = {'Linkerkant', 'Rechterkant', 'Voorkant', 'Achterkant'},
                correct = 1
            },
            {
                question = 'Welke kant van de boot is "stuurboord"?',
                answers = {'Rechterkant', 'Linkerkant', 'Voorkant', 'Achterkant'},
                correct = 1
            },
            {
                question = 'Welke kleur heeft het bakboord navigatielicht?',
                answers = {'Rood', 'Groen', 'Wit', 'Blauw'},
                correct = 1
            },
            {
                question = 'Welke kleur heeft het stuurboord navigatielicht?',
                answers = {'Groen', 'Rood', 'Wit', 'Geel'},
                correct = 1
            },
            {
                question = 'Wat controleren voor het starten van de motor?',
                answers = {'Brandstof, olie en veiligheidsuitrusting', 'Gewoon starten en gaan', 'Alleen brandstof controleren', 'Niets speciaals'},
                correct = 1
            },
            {
                question = 'Wat is de minimale veilige afstand tot zwemmers?',
                answers = {'50 meter', '10 meter', '5 meter', 'Geen minimum'},
                correct = 1
            },
            {
                question = 'Wie heeft voorrang - zeilboot of motorboot?',
                answers = {'Zeilboot', 'Motorboot', 'Groter vaartuig', 'Sneller vaartuig'},
                correct = 1
            },
            {
                question = 'Wat te doen bij man overboord?',
                answers = {'Drijfmiddel gooien, positie markeren, omkeren', 'Doorvaren', 'Alleen politie bellen', 'Negeren'},
                correct = 1
            },
            {
                question = 'Welke veiligheidsuitrusting is vereist op een boot?',
                answers = {'Reddingsvesten voor alle passagiers', 'Alleen voor de kapitein', 'Alleen bij noodgevallen', 'Niet vereist'},
                correct = 1
            },
            {
                question = 'Wat betekent een lang geluidsignaal?',
                answers = {'Waarschuwingssignaal', 'Links afslaan', 'Rechts afslaan', 'Stoppen'},
                correct = 1
            },
            {
                question = 'Wat is de snelheidslimiet in haven/jachthavengebieden?',
                answers = {'Geen golfslag / langzame snelheid', 'Volle snelheid toegestaan', '50 knopen', 'Geen limiet'},
                correct = 1
            },
            {
                question = 'Wat is de alcohollimiet voor bootbestuurders?',
                answers = {'0,05 promille of lager afhankelijk van regio', '0,10 promille', '0,20 promille', 'Geen limiet'},
                correct = 1
            }
        }
    }
}
