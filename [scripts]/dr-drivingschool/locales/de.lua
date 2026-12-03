Locales = Locales or {}

Locales['de'] = {
    -- NPC & Blip
    npc_label = 'Fahrschule',
    npc_interact = 'Fahrschule',
    press_e_to_interact = '[E] Fahrschule',

    -- Notifications
    not_enough_money = 'Nicht genug Geld! Benötigt: $%s',
    exam_paid = '$%s bezahlt. Prüfung startet...',
    exam_cancelled = 'Führerscheinprüfung abgebrochen. $%s erstattet.',
    theory_passed = 'Herzlichen Glückwunsch! Du hast die Theorieprüfung bestanden. Du kannst jetzt die praktische Prüfung ablegen.',
    theory_failed = 'Du hast die Prüfung nicht bestanden. Dein Ergebnis: %s%%. $%s erstattet.',
    theory_failed_no_refund = 'Du hast die Prüfung nicht bestanden. Dein Ergebnis: %s%%. Mindestens %s%% erforderlich.',
    practical_passed = 'Herzlichen Glückwunsch! Du hast die praktische Prüfung bestanden! Dein Führerschein wurde ausgestellt.',
    practical_failed = 'Du hast die praktische Prüfung nicht bestanden. Du kannst es erneut versuchen.',
    invalid_license_type = 'Ungültiger Führerscheintyp!',
    theory_required = 'Du musst zuerst die Theorieprüfung bestehen!',
    no_practical_config = 'Einstellungen für die praktische Prüfung nicht gefunden!',
    cant_exit_vehicle = 'Du kannst das Fahrzeug während der praktischen Prüfung nicht verlassen!',

    -- Practical Exam Messages
    practical_started = 'Praktische Prüfung gestartet! Fahre zu den Kontrollpunkten. Tempolimit: %s km/h',
    checkpoint_completed = 'Kontrollpunkt %s abgeschlossen!',
    speed_limit_exceeded = 'Tempolimit überschritten! Strafpunkte: %s/%s',
    speed_limit_increased = 'Tempolimit erhöht auf %s km/h!',
    vehicle_damaged = 'Fahrzeug beschädigt! +1 Strafpunkt',
    max_penalty_reached = 'Maximale Strafpunkte erreicht! Prüfung abgebrochen.',
    time_left_1min = 'Noch 1 Minute übrig!',
    time_left_30sec = 'Noch 30 Sekunden übrig!',
    time_left_10sec = 'Noch 10 Sekunden übrig!',
    time_expired = 'Zeit abgelaufen! Prüfung abgebrochen.',
    too_far_from_checkpoint = 'Du bist zu weit vom Kontrollpunkt entfernt! Prüfung abgebrochen.',
    vehicle_destroyed = 'Fahrzeug zerstört! Prüfung abgebrochen.',
    practical_passed_msg = 'Herzlichen Glückwunsch! Du hast die praktische Prüfung bestanden!',
    practical_failed_msg = 'Prüfung abgebrochen! Maximale Strafpunkte erreicht.',

    -- Animation Messages
    pedestrian_warning = 'Vorsicht am Zebrastreifen!',
    traffic_light_warning = 'Achte auf die Ampeln! Bei Rot anhalten!',
    traffic_light_info = 'Achte auf die Ampeln!',
    animal_warning = 'Warnung! Es können Hunde oder andere Tiere auf der Straße sein!',
    animal_info = 'Achte auf Tiere auf der Straße!',
    check_left = 'Schau nach links bevor du auf die Straße fährst!',
    check_right = 'Schau nach rechts!',
    check_left_again = 'Schau noch einmal nach links!',
    check_safe = 'Sicher, du kannst auf die Straße fahren!',
    check_reminder = 'Vergiss nicht, links und rechts zu schauen, wenn du auf die Straße fährst!',

    -- UI Text
    ui_start_theory = 'Theorie starten',
    ui_driver_exam = 'FÜHRERSCHEINPRÜFUNG',
    ui_need_theory = 'UM DIE PRÜFUNG ABZULEGEN',
    ui_complete_theory = 'MUSST DU DIE THEORIE ABSCHLIESSEN',
    ui_info = 'INFO',
    ui_one_answer = 'Nur eine Antwort ist richtig.',
    ui_question = 'Frage #%s',
    ui_incomplete = 'Unvollständig!',
    ui_answer_all = 'Bitte beantworte alle Fragen vor dem Absenden.',
    ui_theory_info = 'THEORIE',
    ui_study_questions = 'Lerne die Fragen und richtigen Antworten unten.',

    -- License Types
    license_car = 'Auto',
    license_motorcycle = 'Motorrad',
    license_truck = 'LKW',
    license_helicopter = 'Hubschrauber',
    license_plane = 'Flugzeug',
    license_boat = 'Boot',

    -- Main UI
    ui_driving_school = 'FAHR',
    ui_school = 'SCHULE',
    ui_description = 'Hole dir deinen Führerschein und fahre sicher auf den Straßen.',
    ui_submit_exam = 'PRÜFUNG ABSENDEN',
    ui_close = 'SCHLIESSEN',

    -- License Cards
    ui_car_title = 'AUTO',
    ui_motorcycle_title = 'MOTORRAD',
    ui_truck_title = 'LKW',
    ui_helicopter_title = 'HUBSCHRAUBER',
    ui_plane_title = 'FLUGZEUG',
    ui_boat_title = 'BOOT',

    -- Practical HUD
    ui_chance = 'Versuch',
    ui_time = 'ZEIT',
    ui_checkpoint = 'KONTROLLPUNKT',
    ui_penalty = 'Strafpunkte',
    ui_max_speed = 'MAX GESCHW.',
    ui_practical_exam = 'PRAKTISCHE PRÜFUNG',
    ui_complete_tasks = 'Erledige alle Aufgaben unten, um die praktische Prüfung zu bestehen.',

    -- Results
    ui_passed = 'BESTANDEN',
    ui_failed = 'NICHT BESTANDEN',
    ui_your_score = 'Dein Ergebnis:',
    ui_passed_desc = 'Herzlichen Glückwunsch! Du hast die Prüfung erfolgreich abgeschlossen.',
    ui_failed_desc = 'Du hast die Prüfung nicht bestanden. Bitte versuche es erneut.',

    -- Console Messages
    console_license_given = '[Fahrschule] %s - %s Führerschein ausgestellt',

    -- Web UI
    Web = {
        web_driving = 'FAHR',
        web_school = 'SCHULE',
        web_description = 'Hole dir deinen Führerschein und fahre sicher auf den Straßen. Absolviere die Theorieprüfung und die praktische Fahrprüfung, um deinen Führerschein zu erhalten.',
        web_submit_exam = 'PRÜFUNG ABSENDEN',
        web_chance = 'Versuch',
        web_time = 'ZEIT',
        web_checkpoint = 'KONTROLLPUNKT',
        web_penalty = 'Strafpunkte',
        web_max_speed = 'MAX GESCHW.',
        web_practical_exam = 'PRAKTISCHE PRÜFUNG',
        web_complete_tasks = 'Erledige alle Aufgaben unten, um die praktische Prüfung zu bestehen.',
        web_passed = 'BESTANDEN',
        web_failed = 'NICHT BESTANDEN',
        web_your_score = 'Dein Ergebnis:',
        web_passed_desc = 'Herzlichen Glückwunsch! Du hast die Prüfung erfolgreich abgeschlossen.',
        web_failed_desc = 'Du hast die Prüfung nicht bestanden. Bitte versuche es erneut.',
        web_close = 'SCHLIESSEN',
        web_car_title = 'AUTO',
        web_car_desc = 'Standard-Führerschein für PKW und leichte Nutzfahrzeuge.',
        web_motorcycle_title = 'MOTORRAD',
        web_motorcycle_desc = 'Erforderlicher Führerschein für Motorräder und Zweiräder.',
        web_truck_title = 'LKW',
        web_truck_desc = 'Schwerlastführerschein für LKW, Anhänger und gewerblichen Transport.',
        web_helicopter_title = 'HUBSCHRAUBER',
        web_helicopter_desc = 'Hubschrauberpilotenlizenz für Drehflügler.',
        web_plane_title = 'FLUGZEUG',
        web_plane_desc = 'Privatpilotenlizenz für Starrflügelflugzeuge.',
        web_boat_title = 'BOOT',
        web_boat_desc = 'Bootslizenz für Wasserfahrzeuge und Schiffe.',
        web_start_theory = 'Theorie starten',
        web_theory_passed = 'Theorie bestanden',
        web_need_theory = 'UM DIE PRÜFUNG ABZULEGEN',
        web_complete_theory = 'MUSST DU DIE THEORIE ABSCHLIESSEN',
        web_driver_exam = 'FÜHRERSCHEINPRÜFUNG',
        web_already_passed = 'BEREITS BESTANDEN',
        web_license_obtained = 'Du hast diesen Führerschein bereits erhalten.',
        web_license_complete = 'FÜHRERSCHEIN ERHALTEN',
        web_info = 'INFO:',
        web_one_answer = 'Nur eine Antwort ist richtig.',
        web_question = 'Frage #%s:',
        web_start_engine = 'Motor starten',
        web_reach_checkpoint = 'Checkpoint %s/%s erreichen'
    },

    -- Questions
    Questions = {
        moto = {
            {
                question = 'Welche Schutzausrüstung ist beim Motorradfahren Pflicht?',
                answers = {'Helm, Handschuhe, Stiefel', 'Nur Helm', 'Helm und Jacke', 'Keine erforderlich'},
                correct = 1
            },
            {
                question = 'Darf man mit dem Motorrad zwischen Fahrzeugen durchfahren?',
                answers = {'Nein, es ist verboten', 'Ja, bei Stau', 'Nur in Notfällen', 'Ja, immer'},
                correct = 1
            },
            {
                question = 'Welche Regeln gelten beim Parken eines Motorrads?',
                answers = {'Vertikal parken, Gehweg nicht beschädigen', 'Horizontal parken erlaubt', 'Überall parken erlaubt', 'Parken verboten'},
                correct = 1
            },
            {
                question = 'Welche Lichter sollten bei Nachtfahrten verwendet werden?',
                answers = {'Fernlicht sollte an sein', 'Abblendlicht reicht aus', 'Nur Rücklicht', 'Lichter können aus sein'},
                correct = 1
            },
            {
                question = 'Wie oft sollte der Reifendruck beim Motorrad geprüft werden?',
                answers = {'Vor jeder Fahrt', 'Einmal pro Woche', 'Einmal im Monat', 'Einmal im Jahr'},
                correct = 1
            },
            {
                question = 'Was ist die Höchstgeschwindigkeit auf Autobahnen für Motorräder?',
                answers = {'120 km/h', '130 km/h', '140 km/h', '150 km/h'},
                correct = 1
            },
            {
                question = 'Was ist das Mindestalter für die Mitnahme eines Beifahrers?',
                answers = {'12 Jahre', '14 Jahre', '16 Jahre', '18 Jahre'},
                correct = 1
            },
            {
                question = 'Welche Technik sollte beim Bremsen verwendet werden?',
                answers = {'Vorderbremse 70%, Hinterbremse 30%', 'Nur Vorderbremse', 'Nur Hinterbremse', 'Motorbremse'},
                correct = 1
            },
            {
                question = 'Was sollte man beim Kurvenfahren beachten?',
                answers = {'Körpergewicht nach innen verlagern, Geschwindigkeit reduzieren', 'Mit normaler Geschwindigkeit weiterfahren', 'Schneller fahren', 'Egal'},
                correct = 1
            },
            {
                question = 'Was ist die Promillegrenze beim Motorradfahren?',
                answers = {'0,00 Promille (vollständig verboten)', '0,05 Promille', '0,10 Promille', '0,20 Promille'},
                correct = 1
            },
            {
                question = 'Welcher Abstand sollte bei Regen eingehalten werden?',
                answers = {'Doppelter normaler Abstand', 'Normaler Abstand reicht', 'Dicht auffahren erlaubt', 'Egal'},
                correct = 1
            },
            {
                question = 'Wann sollte die Warnblinkanlage eingeschaltet werden?',
                answers = {'Bei Notfällen und langsamer Fahrt', 'Sollte immer an sein', 'Sollte nie an sein', 'Nur nachts'},
                correct = 1
            }
        },

        car = {
            {
                question = 'Was ist die Höchstgeschwindigkeit innerorts?',
                answers = {'50 km/h', '60 km/h', '70 km/h', '80 km/h'},
                correct = 1
            },
            {
                question = 'Was solltest du bei einer roten Ampel tun?',
                answers = {'Anhalten', 'Langsamer werden', 'Weiterfahren', 'Links abbiegen'},
                correct = 1
            },
            {
                question = 'Ist das Anlegen des Sicherheitsgurts Pflicht?',
                answers = {'Ja, für Fahrer und alle Mitfahrer', 'Nur für den Fahrer', 'Nur für Vordersitze', 'Nein'},
                correct = 1
            },
            {
                question = 'Was ist die Höchstgeschwindigkeit auf Autobahnen?',
                answers = {'120 km/h', '130 km/h', '140 km/h', '150 km/h'},
                correct = 1
            },
            {
                question = 'Was ist die Promillegrenze beim Autofahren?',
                answers = {'0,05 Promille', '0,00 Promille', '0,10 Promille', '0,20 Promille'},
                correct = 1
            },
            {
                question = 'Darf der Motor beim Parken laufen gelassen werden?',
                answers = {'Nein, es verursacht Umweltverschmutzung', 'Ja, kurzzeitig', 'Nur im Winter', 'Egal'},
                correct = 1
            },
            {
                question = 'Was ist der Mindestabstand zu Ecken beim Parken?',
                answers = {'5 Meter', '3 Meter', '1 Meter', 'Egal'},
                correct = 1
            },
            {
                question = 'Ist die Handynutzung während der Fahrt verboten?',
                answers = {'Ja, absolut verboten', 'Nur mit Kopfhörern erlaubt', 'Nur im Stand', 'Nein, es ist erlaubt'},
                correct = 1
            },
            {
                question = 'Von welcher Spur aus sollte überholt werden?',
                answers = {'Von der linken Spur überholen', 'Von der rechten Spur überholen', 'Von beiden Spuren', 'Egal'},
                correct = 1
            },
            {
                question = 'Welcher Blinker sollte beim Rechtsabbiegen verwendet werden?',
                answers = {'Rechter Blinker', 'Linker Blinker', 'Warnblinker', 'Kein Blinker nötig'},
                correct = 1
            },
            {
                question = 'Bis zu welchem Alter ist ein Kindersitz Pflicht?',
                answers = {'Bis 12 Jahre oder 135 cm Körpergröße', 'Bis 6 Jahre', 'Bis 10 Jahre', 'Nicht Pflicht'},
                correct = 1
            },
            {
                question = 'Was ist die Mindestprofiltiefe der Reifen?',
                answers = {'1,6 mm', '2,0 mm', '3,0 mm', 'Egal'},
                correct = 1
            }
        },

        truck = {
            {
                question = 'Was ist die Höchstgeschwindigkeit innerorts für LKW?',
                answers = {'50 km/h', '60 km/h', '70 km/h', '80 km/h'},
                correct = 1
            },
            {
                question = 'Was solltest du bei einer roten Ampel tun?',
                answers = {'Anhalten', 'Langsamer werden', 'Weiterfahren', 'Links abbiegen'},
                correct = 1
            },
            {
                question = 'Ist das Anlegen des Sicherheitsgurts im LKW Pflicht?',
                answers = {'Ja, für Fahrer und alle Mitfahrer', 'Nur für den Fahrer', 'Nur für Vordersitze', 'Nein'},
                correct = 1
            },
            {
                question = 'Was ist die Höchstgeschwindigkeit auf Autobahnen für LKW?',
                answers = {'90 km/h', '80 km/h', '100 km/h', '110 km/h'},
                correct = 1
            },
            {
                question = 'Was ist die Promillegrenze beim LKW-Fahren?',
                answers = {'0,00 Promille (Nutzfahrzeug)', '0,05 Promille', '0,10 Promille', '0,20 Promille'},
                correct = 1
            },
            {
                question = 'Darf der Motor beim Parken laufen gelassen werden?',
                answers = {'Nein, es verursacht Umweltverschmutzung', 'Ja, kurzzeitig', 'Nur im Winter', 'Egal'},
                correct = 1
            },
            {
                question = 'Sollte beim Rangieren auf tote Winkel geachtet werden?',
                answers = {'Ja, sehr wichtig', 'Nein, nicht notwendig', 'Nur nachts', 'Egal'},
                correct = 1
            },
            {
                question = 'Ist die Handynutzung während der Fahrt verboten?',
                answers = {'Ja, absolut verboten', 'Nur mit Kopfhörern erlaubt', 'Nur im Stand', 'Nein, es ist erlaubt'},
                correct = 1
            },
            {
                question = 'Was sollte man beim Bergabfahren tun?',
                answers = {'Niedrigen Gang verwenden', 'In den Leerlauf schalten', 'Motor ausschalten', 'Beschleunigen'},
                correct = 1
            },
            {
                question = 'Wohin sollte der LKW beim Rechtsabbiegen ausschwenken?',
                answers = {'Nach links für eine weite Kurve', 'Nach rechts für eine enge Kurve', 'Direkt abbiegen', 'Egal'},
                correct = 1
            },
            {
                question = 'Was ist der Zweck eines Fahrtenschreibers?',
                answers = {'Zeichnet Fahr- und Ruhezeiten auf', 'Zeigt Geschwindigkeit an', 'Misst Kraftstoff', 'Spielt Radio'},
                correct = 1
            },
            {
                question = 'Was ist die Mindestprofiltiefe der Reifen für LKW?',
                answers = {'1,6 mm', '2,0 mm', '3,0 mm', 'Egal'},
                correct = 1
            }
        },

        helicopter = {
            {
                question = 'Was ist die Mindestflughöhe für Hubschrauber über besiedeltem Gebiet?',
                answers = {'500 Fuß', '300 Fuß', '1000 Fuß', '100 Fuß'},
                correct = 1
            },
            {
                question = 'Was sollte vor dem Starten des Hubschraubermotors geprüft werden?',
                answers = {'Rotorbereich frei, Kraftstoffstand, Steuerung', 'Nur Kraftstoffstand', 'Nur Rotorbereich', 'Nichts Besonderes'},
                correct = 1
            },
            {
                question = 'Was ist Autorotation bei Hubschraubern?',
                answers = {'Notlandung ohne Motorleistung', 'Normaler Flugmodus', 'Startverfahren', 'Parkmodus'},
                correct = 1
            },
            {
                question = 'Was verursacht Gieren des Hubschraubers ohne Piloteneingabe?',
                answers = {'Drehmomenteffekt des Hauptrotors', 'Nur Wind', 'Gewichtsverteilung', 'Kraftstoffverbrauch'},
                correct = 1
            },
            {
                question = 'Was ist der Zweck des Heckrotors?',
                answers = {'Drehmoment des Hauptrotors ausgleichen', 'Geschwindigkeit erhöhen', 'Notbremse', 'Kraftstoffeffizienz'},
                correct = 1
            },
            {
                question = 'Welche Wetterbedingung ist am gefährlichsten für Hubschrauber?',
                answers = {'Starke böige Winde', 'Leichter Regen', 'Sonniges Wetter', 'Kalte Temperaturen'},
                correct = 1
            },
            {
                question = 'Was bedeutet VNE in der Luftfahrt?',
                answers = {'Velocity Never Exceed (Niemals überschreiten)', 'Very Normal Engine', 'Visual Navigation Equipment', 'Vertical Navigation Entry'},
                correct = 1
            },
            {
                question = 'Was solltest du tun, wenn der Motor beim Schweben ausfällt?',
                answers = {'Kollektiv senken, Autorotation durchführen', 'Kollektiv hochziehen', 'Alle Systeme ausschalten', 'Rausspringen'},
                correct = 1
            },
            {
                question = 'Was ist der richtige Anflugwinkel für die Hubschrauberlandung?',
                answers = {'Flacher Anflugwinkel', 'Vertikaler Sinkflug', 'Sehr steiler Winkel', 'Winkel egal'},
                correct = 1
            },
            {
                question = 'Welche Dokumente müssen während des Fluges an Bord sein?',
                answers = {'Pilotenlizenz, Luftfahrzeugregistrierung, Lufttüchtigkeitszeugnis', 'Nur Pilotenlizenz', 'Nur Registrierung', 'Keine Dokumente erforderlich'},
                correct = 1
            },
            {
                question = 'Was ist der Bodeneffekt beim Hubschrauberflug?',
                answers = {'Erhöhter Auftrieb in Bodennähe', 'Verringerter Auftrieb in Bodennähe', 'Kein Effekt in Bodennähe', 'Motorverstärkung in Bodennähe'},
                correct = 1
            },
            {
                question = 'Was ist die Promillegrenze für Hubschrauberpiloten?',
                answers = {'0,00 Promille (vollständig verboten)', '0,05 Promille', '0,02 Promille', '0,08 Promille'},
                correct = 1
            }
        },

        plane = {
            {
                question = 'Was ist der Zweck der Querruder an einem Flugzeug?',
                answers = {'Rollbewegung steuern', 'Nickbewegung steuern', 'Gierbewegung steuern', 'Geschwindigkeit erhöhen'},
                correct = 1
            },
            {
                question = 'Was misst der Höhenmesser?',
                answers = {'Höhe über dem Meeresspiegel', 'Geschwindigkeit', 'Richtung', 'Kraftstoffstand'},
                correct = 1
            },
            {
                question = 'Was ist ein Strömungsabriss in der Luftfahrt?',
                answers = {'Auftriebsverlust durch hohen Anstellwinkel', 'Motorausfall', 'Landeverfahren', 'Normaler Flug'},
                correct = 1
            },
            {
                question = 'Was ist die Mindestsicht für VFR-Flug?',
                answers = {'3 Statute Meilen', '1 Statute Meile', '5 Statute Meilen', 'Kein Minimum'},
                correct = 1
            },
            {
                question = 'Was bewirken Landeklappen bei der Landung?',
                answers = {'Erhöhen Auftrieb und Widerstand für langsamere Landung', 'Erhöhen Geschwindigkeit', 'Drehen das Flugzeug', 'Nichts'},
                correct = 1
            },
            {
                question = 'Was ist der Zweck des Seitenruders?',
                answers = {'Gierbewegung steuern', 'Rollbewegung steuern', 'Nickbewegung steuern', 'Geschwindigkeit steuern'},
                correct = 1
            },
            {
                question = 'Was sollte bei der Vorflugkontrolle geprüft werden?',
                answers = {'Kraftstoff, Öl, Steuerflächen, Reifen', 'Nur Kraftstoff', 'Nur Motor', 'Nichts Besonderes'},
                correct = 1
            },
            {
                question = 'Was ist ATIS?',
                answers = {'Automatic Terminal Information Service', 'Air Traffic Information System', 'Aircraft Technical Information', 'Aviation Training Information'},
                correct = 1
            },
            {
                question = 'Was ist die Platzrundenhöhe?',
                answers = {'1000 Fuß AGL', '500 Fuß AGL', '2000 Fuß AGL', '5000 Fuß AGL'},
                correct = 1
            },
            {
                question = 'Was bedeutet Squawk 7700?',
                answers = {'Notfall', 'Funkausfall', 'Entführung', 'Normaler Betrieb'},
                correct = 1
            },
            {
                question = 'Was ist die richtige Maßnahme bei Motorausfall?',
                answers = {'Beste Gleitgeschwindigkeit halten, Landeplatz suchen', 'Panik und Flugzeug verlassen', 'Ignorieren und weiterfliegen', 'Vollgas'},
                correct = 1
            },
            {
                question = 'Was ist die Promillegrenze für Piloten?',
                answers = {'0,00 Promille und 8 Stunden von der Flasche zum Steuer', '0,05 Promille', '0,02 Promille', 'Keine Grenze'},
                correct = 1
            }
        },

        boat = {
            {
                question = 'Welche Seite des Bootes ist "Backbord"?',
                answers = {'Linke Seite', 'Rechte Seite', 'Vorne', 'Hinten'},
                correct = 1
            },
            {
                question = 'Welche Seite des Bootes ist "Steuerbord"?',
                answers = {'Rechte Seite', 'Linke Seite', 'Vorne', 'Hinten'},
                correct = 1
            },
            {
                question = 'Welche Farbe hat das Backbord-Navigationslicht?',
                answers = {'Rot', 'Grün', 'Weiß', 'Blau'},
                correct = 1
            },
            {
                question = 'Welche Farbe hat das Steuerbord-Navigationslicht?',
                answers = {'Grün', 'Rot', 'Weiß', 'Gelb'},
                correct = 1
            },
            {
                question = 'Was solltest du vor dem Starten des Motors tun?',
                answers = {'Kraftstoff, Öl und Sicherheitsausrüstung prüfen', 'Einfach starten und losfahren', 'Nur Kraftstoff prüfen', 'Nichts Besonderes'},
                correct = 1
            },
            {
                question = 'Was ist der Mindestabstand zu Schwimmern?',
                answers = {'50 Meter', '10 Meter', '5 Meter', 'Kein Minimum'},
                correct = 1
            },
            {
                question = 'Wer hat Vorfahrt - Segel- oder Motorboot?',
                answers = {'Segelboot', 'Motorboot', 'Größeres Schiff', 'Schnelleres Schiff'},
                correct = 1
            },
            {
                question = 'Was solltest du bei Mann über Bord tun?',
                answers = {'Rettungsmittel werfen, Position markieren, umkehren', 'Weiterfahren', 'Nur Polizei rufen', 'Ignorieren'},
                correct = 1
            },
            {
                question = 'Welche Sicherheitsausrüstung ist auf einem Boot erforderlich?',
                answers = {'Rettungswesten für alle Passagiere', 'Nur für den Kapitän', 'Nur in Notfällen', 'Nicht erforderlich'},
                correct = 1
            },
            {
                question = 'Was bedeutet ein langer Hupton?',
                answers = {'Warnsignal', 'Linksabbiegen', 'Rechtsabbiegen', 'Stoppen'},
                correct = 1
            },
            {
                question = 'Was ist das Tempolimit in Hafen-/Marinabereichen?',
                answers = {'Keine Welle / langsame Fahrt', 'Volle Geschwindigkeit erlaubt', '50 Knoten', 'Keine Grenze'},
                correct = 1
            },
            {
                question = 'Was ist die Promillegrenze für Bootsführer?',
                answers = {'0,05 Promille oder niedriger je nach Region', '0,10 Promille', '0,20 Promille', 'Keine Grenze'},
                correct = 1
            }
        }
    }
}
