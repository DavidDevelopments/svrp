Locales = Locales or {}

Locales['pl'] = {
    -- NPC & Blip
    npc_label = 'Szkoła Jazdy',
    npc_interact = 'Szkoła Jazdy',
    press_e_to_interact = '[E] Szkoła Jazdy',

    -- Notifications
    not_enough_money = 'Niewystarczająca ilość pieniędzy! Wymagane: $%s',
    exam_paid = 'Zapłacono $%s. Rozpoczynanie egzaminu...',
    exam_cancelled = 'Egzamin na prawo jazdy anulowany. Zwrócono $%s.',
    theory_passed = 'Gratulacje! Zdałeś egzamin teoretyczny. Możesz teraz przystąpić do egzaminu praktycznego.',
    theory_failed = 'Nie zdałeś egzaminu. Twój wynik: %s%%. Zwrócono $%s.',
    theory_failed_no_refund = 'Nie zdałeś egzaminu. Twój wynik: %s%%. Wymagane minimum: %s%%.',
    practical_passed = 'Gratulacje! Zdałeś egzamin praktyczny! Twoje prawo jazdy zostało wydane.',
    practical_failed = 'Nie zdałeś egzaminu praktycznego. Możesz spróbować ponownie.',
    invalid_license_type = 'Nieprawidłowy typ prawa jazdy!',
    theory_required = 'Najpierw musisz zdać egzamin teoretyczny!',
    no_practical_config = 'Nie znaleziono ustawień egzaminu praktycznego!',
    cant_exit_vehicle = 'Nie możesz opuścić pojazdu podczas egzaminu praktycznego!',

    -- Practical Exam Messages
    practical_started = 'Egzamin praktyczny rozpoczęty! Jedź do punktów kontrolnych. Limit prędkości: %s km/h',
    checkpoint_completed = 'Punkt kontrolny %s ukończony!',
    speed_limit_exceeded = 'Przekroczono limit prędkości! Punkty karne: %s/%s',
    speed_limit_increased = 'Limit prędkości zwiększony do %s km/h!',
    vehicle_damaged = 'Pojazd uszkodzony! +1 Punkt karny',
    max_penalty_reached = 'Osiągnięto maksymalną liczbę punktów karnych! Egzamin anulowany.',
    time_left_1min = 'Pozostała ostatnia minuta!',
    time_left_30sec = 'Pozostało ostatnie 30 sekund!',
    time_left_10sec = 'Pozostało ostatnie 10 sekund!',
    time_expired = 'Czas minął! Egzamin anulowany.',
    too_far_from_checkpoint = 'Odjechałeś zbyt daleko od punktu kontrolnego! Egzamin anulowany.',
    vehicle_destroyed = 'Pojazd zniszczony! Egzamin anulowany.',
    practical_passed_msg = 'Gratulacje! Zdałeś egzamin praktyczny!',
    practical_failed_msg = 'Egzamin anulowany! Osiągnięto maksymalną liczbę punktów karnych.',

    -- Animation Messages
    pedestrian_warning = 'Uwaga na przejście dla pieszych!',
    traffic_light_warning = 'Obserwuj sygnalizację świetlną! Zatrzymaj się na czerwonym!',
    traffic_light_info = 'Zwróć uwagę na sygnalizację świetlną!',
    animal_warning = 'Uwaga! Na drodze mogą być psy lub inne zwierzęta!',
    animal_info = 'Uważaj na zwierzęta na drodze!',
    check_left = 'Sprawdź w lewo przed wjazdem na drogę!',
    check_right = 'Sprawdź w prawo!',
    check_left_again = 'Sprawdź ponownie w lewo!',
    check_safe = 'Bezpiecznie, możesz wjechać na drogę!',
    check_reminder = 'Nie zapomnij sprawdzić w lewo i prawo przy wjeżdżaniu na drogę!',

    -- UI Text
    ui_start_theory = 'Rozpocznij Teorię',
    ui_driver_exam = 'EGZAMIN NA PRAWO JAZDY',
    ui_need_theory = 'ABY PRZYSTĄPIĆ DO EGZAMINU',
    ui_complete_theory = 'MUSISZ UKOŃCZYĆ TEORIĘ',
    ui_info = 'INFO',
    ui_one_answer = 'Tylko jedna odpowiedź jest prawidłowa.',
    ui_question = 'Pytanie #%s',
    ui_incomplete = 'Niekompletne!',
    ui_answer_all = 'Proszę odpowiedzieć na wszystkie pytania przed wysłaniem.',
    ui_theory_info = 'TEORIA',
    ui_study_questions = 'Przestudiuj poniższe pytania i prawidłowe odpowiedzi.',

    -- License Types
    license_car = 'Samochód',
    license_motorcycle = 'Motocykl',
    license_truck = 'Ciężarówka',
    license_helicopter = 'Helikopter',
    license_plane = 'Samolot',
    license_boat = 'Łódź',

    -- Main UI
    ui_driving_school = 'SZKOŁA',
    ui_school = 'JAZDY',
    ui_description = 'Zdobądź prawo jazdy i bezpiecznie wjedź na drogę.',
    ui_submit_exam = 'WYŚLIJ EGZAMIN',
    ui_close = 'ZAMKNIJ',

    -- License Cards
    ui_car_title = 'SAMOCHÓD',
    ui_motorcycle_title = 'MOTOCYKL',
    ui_truck_title = 'CIĘŻARÓWKA',
    ui_helicopter_title = 'HELIKOPTER',
    ui_plane_title = 'SAMOLOT',
    ui_boat_title = 'ŁÓDŹ',

    -- Practical HUD
    ui_chance = 'Szansa',
    ui_time = 'CZAS',
    ui_checkpoint = 'PUNKT KONTROLNY',
    ui_penalty = 'Kara',
    ui_max_speed = 'MAX PRĘDKOŚĆ',
    ui_practical_exam = 'EGZAMIN PRAKTYCZNY',
    ui_complete_tasks = 'Wykonaj wszystkie poniższe zadania, aby zdać egzamin praktyczny.',

    -- Results
    ui_passed = 'ZDANY',
    ui_failed = 'NIEZDANY',
    ui_your_score = 'Twój wynik:',
    ui_passed_desc = 'Gratulacje! Pomyślnie ukończyłeś egzamin.',
    ui_failed_desc = 'Nie zdałeś egzaminu. Spróbuj ponownie.',

    -- Console Messages
    console_license_given = '[Szkoła Jazdy] %s - Wydano prawo jazdy %s',

    -- Web UI
    Web = {
        web_driving = 'SZKOŁA',
        web_school = 'JAZDY',
        web_description = 'Zdobądź prawo jazdy i bezpiecznie wjedź na drogę. Ukończ egzamin teoretyczny i praktyczny, aby otrzymać prawo jazdy.',
        web_submit_exam = 'WYŚLIJ EGZAMIN',
        web_chance = 'Szansa',
        web_time = 'CZAS',
        web_checkpoint = 'PUNKT KONTROLNY',
        web_penalty = 'Kara',
        web_max_speed = 'MAX PRĘDKOŚĆ',
        web_practical_exam = 'EGZAMIN PRAKTYCZNY',
        web_complete_tasks = 'Wykonaj wszystkie poniższe zadania, aby zdać egzamin praktyczny.',
        web_passed = 'ZDANY',
        web_failed = 'NIEZDANY',
        web_your_score = 'Twój wynik:',
        web_passed_desc = 'Gratulacje! Pomyślnie ukończyłeś egzamin.',
        web_failed_desc = 'Nie zdałeś egzaminu. Spróbuj ponownie.',
        web_close = 'ZAMKNIJ',
        web_car_title = 'SAMOCHÓD',
        web_car_desc = 'Standardowe prawo jazdy na samochody osobowe i lekkie ciężarówki.',
        web_motorcycle_title = 'MOTOCYKL',
        web_motorcycle_desc = 'Wymagane prawo jazdy do prowadzenia motocykli i pojazdów dwukołowych.',
        web_truck_title = 'CIĘŻARÓWKA',
        web_truck_desc = 'Prawo jazdy na pojazdy ciężkie, przyczepy i transport komercyjny.',
        web_helicopter_title = 'HELIKOPTER',
        web_helicopter_desc = 'Licencja pilota helikoptera do obsługi statków powietrznych z wirnikiem.',
        web_plane_title = 'SAMOLOT',
        web_plane_desc = 'Prywatna licencja pilota do obsługi samolotów ze stałym skrzydłem.',
        web_boat_title = 'ŁÓDŹ',
        web_boat_desc = 'Patent żeglarski do obsługi jednostek pływających i statków morskich.',
        web_start_theory = 'Rozpocznij Teorię',
        web_theory_passed = 'Teoria Zdana',
        web_need_theory = 'ABY PRZYSTĄPIĆ DO EGZAMINU',
        web_complete_theory = 'MUSISZ UKOŃCZYĆ TEORIĘ',
        web_driver_exam = 'EGZAMIN NA PRAWO JAZDY',
        web_already_passed = 'JUŻ ZDANY',
        web_license_obtained = 'Już posiadasz to prawo jazdy.',
        web_license_complete = 'PRAWO JAZDY KOMPLETNE',
        web_info = 'INFO:',
        web_one_answer = 'Tylko jedna odpowiedź jest poprawna.',
        web_question = 'Pytanie #%s:',
        web_start_engine = 'Uruchom silnik',
        web_reach_checkpoint = 'Dotrzyj do punktu kontrolnego %s/%s'
    },

    -- Questions
    Questions = {
        moto = {
            {
                question = 'Jaki sprzęt ochronny jest obowiązkowy podczas jazdy motocyklem?',
                answers = {'Kask, rękawice, buty', 'Tylko kask', 'Kask i kurtka', 'Żaden nie jest wymagany'},
                correct = 1
            },
            {
                question = 'Czy można jeździć motocyklem między pasami ruchu?',
                answers = {'Nie, jest to zabronione', 'Tak, gdy jest korek', 'Tylko w nagłych przypadkach', 'Tak, zawsze'},
                correct = 1
            },
            {
                question = 'Jakie zasady obowiązują przy parkowaniu motocykla?',
                answers = {'Parkować pionowo, nie uszkadzać chodnika', 'Można parkować poziomo', 'Można parkować wszędzie', 'Nie można parkować'},
                correct = 1
            },
            {
                question = 'Jakich świateł używać jadąc nocą?',
                answers = {'Światła drogowe powinny być włączone', 'Światła mijania wystarczą', 'Tylko tylne światła', 'Światła mogą być wyłączone'},
                correct = 1
            },
            {
                question = 'Jak często sprawdzać ciśnienie w oponach motocykla?',
                answers = {'Przed każdym użyciem', 'Raz w tygodniu', 'Raz w miesiącu', 'Raz w roku'},
                correct = 1
            },
            {
                question = 'Jaki jest maksymalny limit prędkości na autostradzie dla motocykli?',
                answers = {'120 km/h', '130 km/h', '140 km/h', '150 km/h'},
                correct = 1
            },
            {
                question = 'Jaki jest minimalny wiek do przewożenia pasażera?',
                answers = {'12 lat', '14 lat', '16 lat', '18 lat'},
                correct = 1
            },
            {
                question = 'Jakiej techniki używać podczas hamowania?',
                answers = {'Hamulec przedni 70%, tylny 30%', 'Tylko hamulec przedni', 'Tylko hamulec tylny', 'Hamulec silnikowy'},
                correct = 1
            },
            {
                question = 'Co robić podczas pokonywania zakrętu?',
                answers = {'Pochylić ciało do wewnątrz, zmniejszyć prędkość', 'Kontynuować z normalną prędkością', 'Jechać szybciej', 'Nie ma znaczenia'},
                correct = 1
            },
            {
                question = 'Jaki jest limit alkoholu podczas jazdy motocyklem?',
                answers = {'0,00 promila (całkowity zakaz)', '0,05 promila', '0,10 promila', '0,20 promila'},
                correct = 1
            },
            {
                question = 'Jaką odległość zachować podczas deszczowej pogody?',
                answers = {'Podwójną normalną odległość', 'Normalna odległość wystarczy', 'Można jechać blisko', 'Nie ma znaczenia'},
                correct = 1
            },
            {
                question = 'Kiedy włączać światła awaryjne?',
                answers = {'W nagłych przypadkach i przy wolnej jeździe', 'Powinny być zawsze włączone', 'Nigdy nie powinny być włączone', 'Tylko w nocy'},
                correct = 1
            }
        },

        car = {
            {
                question = 'Jaki jest maksymalny limit prędkości w mieście?',
                answers = {'50 km/h', '60 km/h', '70 km/h', '80 km/h'},
                correct = 1
            },
            {
                question = 'Co robić na czerwonym świetle?',
                answers = {'Zatrzymać się', 'Zwolnić', 'Kontynuować', 'Skręcić w lewo'},
                correct = 1
            },
            {
                question = 'Czy zapinanie pasów jest obowiązkowe?',
                answers = {'Tak, dla kierowcy i wszystkich pasażerów', 'Tylko dla kierowcy', 'Tylko dla przednich siedzeń', 'Nie'},
                correct = 1
            },
            {
                question = 'Jaki jest maksymalny limit prędkości na autostradzie?',
                answers = {'120 km/h', '130 km/h', '140 km/h', '150 km/h'},
                correct = 1
            },
            {
                question = 'Jaki jest limit alkoholu podczas prowadzenia pojazdu?',
                answers = {'0,05 promila', '0,00 promila', '0,10 promila', '0,20 promila'},
                correct = 1
            },
            {
                question = 'Czy można zostawić silnik na biegu jałowym podczas parkowania?',
                answers = {'Nie, powoduje zanieczyszczenie', 'Tak, na krótko', 'Tylko zimą', 'Nie ma znaczenia'},
                correct = 1
            },
            {
                question = 'Jaka jest minimalna odległość od rogów przy parkowaniu?',
                answers = {'5 metrów', '3 metry', '1 metr', 'Nie ma znaczenia'},
                correct = 1
            },
            {
                question = 'Czy używanie telefonu komórkowego podczas jazdy jest zabronione?',
                answers = {'Tak, całkowicie zabronione', 'Tylko ze słuchawkami dozwolone', 'Tylko na postoju', 'Nie, jest dozwolone'},
                correct = 1
            },
            {
                question = 'Z którego pasa należy wyprzedzać?',
                answers = {'Wyprzedzać z lewego pasa', 'Wyprzedzać z prawego pasa', 'Z obu pasów', 'Nie ma znaczenia'},
                correct = 1
            },
            {
                question = 'Jakiego sygnału użyć przy skręcie w prawo?',
                answers = {'Prawy kierunkowskaz', 'Lewy kierunkowskaz', 'Światła awaryjne', 'Nie potrzeba sygnału'},
                correct = 1
            },
            {
                question = 'Do jakiego wieku obowiązkowy jest fotelik dziecięcy?',
                answers = {'Do 12 lat lub 135 cm wzrostu', 'Do 6 lat', 'Do 10 lat', 'Nie jest obowiązkowy'},
                correct = 1
            },
            {
                question = 'Jaka jest minimalna głębokość bieżnika opony?',
                answers = {'1,6 mm', '2,0 mm', '3,0 mm', 'Nie ma znaczenia'},
                correct = 1
            }
        },

        truck = {
            {
                question = 'Jaki jest maksymalny limit prędkości w mieście dla ciężarówek?',
                answers = {'50 km/h', '60 km/h', '70 km/h', '80 km/h'},
                correct = 1
            },
            {
                question = 'Co robić na czerwonym świetle?',
                answers = {'Zatrzymać się', 'Zwolnić', 'Kontynuować', 'Skręcić w lewo'},
                correct = 1
            },
            {
                question = 'Czy zapinanie pasów jest obowiązkowe w ciężarówce?',
                answers = {'Tak, dla kierowcy i wszystkich pasażerów', 'Tylko dla kierowcy', 'Tylko dla przednich siedzeń', 'Nie'},
                correct = 1
            },
            {
                question = 'Jaki jest maksymalny limit prędkości na autostradzie dla ciężarówek?',
                answers = {'90 km/h', '80 km/h', '100 km/h', '110 km/h'},
                correct = 1
            },
            {
                question = 'Jaki jest limit alkoholu podczas prowadzenia ciężarówki?',
                answers = {'0,00 promila (Pojazd użytkowy)', '0,05 promila', '0,10 promila', '0,20 promila'},
                correct = 1
            },
            {
                question = 'Czy można zostawić silnik na biegu jałowym podczas parkowania?',
                answers = {'Nie, powoduje zanieczyszczenie', 'Tak, na krótko', 'Tylko zimą', 'Nie ma znaczenia'},
                correct = 1
            },
            {
                question = 'Czy należy obserwować martwe pola podczas manewrowania?',
                answers = {'Tak, bardzo ważne', 'Nie, nie jest konieczne', 'Tylko w nocy', 'Nie ma znaczenia'},
                correct = 1
            },
            {
                question = 'Czy używanie telefonu komórkowego podczas jazdy jest zabronione?',
                answers = {'Tak, całkowicie zabronione', 'Tylko ze słuchawkami dozwolone', 'Tylko na postoju', 'Nie, jest dozwolone'},
                correct = 1
            },
            {
                question = 'Co robić podczas zjazdu ze wzniesienia?',
                answers = {'Używać niskiego biegu', 'Włączyć luz', 'Wyłączyć silnik', 'Przyspieszyć'},
                correct = 1
            },
            {
                question = 'Gdzie ciężarówka powinna się wychylić przy skręcie w prawo?',
                answers = {'Wychylić w lewo na szeroki zakręt', 'Wychylić w prawo na ciasny zakręt', 'Skręcić bezpośrednio', 'Nie ma znaczenia'},
                correct = 1
            },
            {
                question = 'Jaki jest cel tachografu?',
                answers = {'Rejestruje czas jazdy i odpoczynku', 'Pokazuje prędkość', 'Mierzy paliwo', 'Odtwarza radio'},
                correct = 1
            },
            {
                question = 'Jaka jest minimalna głębokość bieżnika dla ciężarówek?',
                answers = {'1,6 mm', '2,0 mm', '3,0 mm', 'Nie ma znaczenia'},
                correct = 1
            }
        },

        helicopter = {
            {
                question = 'Jaka jest minimalna bezpieczna wysokość nad obszarami zabudowanymi?',
                answers = {'500 stóp', '300 stóp', '1000 stóp', '100 stóp'},
                correct = 1
            },
            {
                question = 'Co sprawdzić przed uruchomieniem silnika helikoptera?',
                answers = {'Obszar wirnika wolny, poziom paliwa, sterowanie', 'Tylko poziom paliwa', 'Tylko obszar wirnika', 'Nic specjalnego'},
                correct = 1
            },
            {
                question = 'Czym jest autorotacja w helikopterach?',
                answers = {'Lądowanie awaryjne bez mocy silnika', 'Normalny tryb lotu', 'Procedura startu', 'Tryb parkowania'},
                correct = 1
            },
            {
                question = 'Co powoduje obrót helikoptera bez działania pilota?',
                answers = {'Efekt momentu obrotowego wirnika głównego', 'Tylko wiatr', 'Rozkład masy', 'Zużycie paliwa'},
                correct = 1
            },
            {
                question = 'Jaki jest cel wirnika ogonowego?',
                answers = {'Przeciwdziałanie momentowi wirnika głównego', 'Zwiększanie prędkości', 'Hamulec awaryjny', 'Efektywność paliwowa'},
                correct = 1
            },
            {
                question = 'Jakie warunki pogodowe są najbardziej niebezpieczne dla helikopterów?',
                answers = {'Silne porywy wiatru', 'Lekki deszcz', 'Słoneczna pogoda', 'Niska temperatura'},
                correct = 1
            },
            {
                question = 'Co oznacza VNE w lotnictwie?',
                answers = {'Prędkość Nigdy Nie Przekraczaj', 'Bardzo Normalny Silnik', 'Wizualny Sprzęt Nawigacyjny', 'Pionowe Wejście Nawigacyjne'},
                correct = 1
            },
            {
                question = 'Co robić, gdy silnik zawodzi podczas zawisu?',
                answers = {'Obniżyć skok zbiorczy, wykonać autorotację', 'Podnieść skok zbiorczy', 'Wyłączyć wszystkie systemy', 'Wyskoczyć'},
                correct = 1
            },
            {
                question = 'Jaki jest prawidłowy kąt podejścia do lądowania?',
                answers = {'Płytki kąt podejścia', 'Pionowy spadek', 'Bardzo stromy kąt', 'Kąt nie ma znaczenia'},
                correct = 1
            },
            {
                question = 'Jakie dokumenty muszą być na pokładzie podczas lotu?',
                answers = {'Licencja pilota, rejestracja, świadectwo zdatności', 'Tylko licencja pilota', 'Tylko rejestracja', 'Żadne dokumenty nie są potrzebne'},
                correct = 1
            },
            {
                question = 'Czym jest efekt przyziemny w locie helikoptera?',
                answers = {'Zwiększona siła nośna przy ziemi', 'Zmniejszona siła nośna przy ziemi', 'Brak efektu przy ziemi', 'Doładowanie silnika przy ziemi'},
                correct = 1
            },
            {
                question = 'Jaki jest limit alkoholu dla pilotów helikopterów?',
                answers = {'0,00 promila (całkowity zakaz)', '0,05 promila', '0,02 promila', '0,08 promila'},
                correct = 1
            }
        },

        plane = {
            {
                question = 'Jaki jest cel lotek na samolocie?',
                answers = {'Kontrola przechylenia', 'Kontrola pochylenia', 'Kontrola odchylenia', 'Zwiększenie prędkości'},
                correct = 1
            },
            {
                question = 'Co mierzy wysokościomierz?',
                answers = {'Wysokość nad poziomem morza', 'Prędkość', 'Kierunek', 'Poziom paliwa'},
                correct = 1
            },
            {
                question = 'Czym jest przeciągnięcie w lotnictwie?',
                answers = {'Utrata siły nośnej z powodu dużego kąta natarcia', 'Awaria silnika', 'Procedura lądowania', 'Normalny lot'},
                correct = 1
            },
            {
                question = 'Jaka jest minimalna widoczność dla lotu VFR?',
                answers = {'3 mile lądowe', '1 mila lądowa', '5 mil lądowych', 'Brak minimum'},
                correct = 1
            },
            {
                question = 'Co robią klapy podczas lądowania?',
                answers = {'Zwiększają siłę nośną i opór dla wolniejszego lądowania', 'Zwiększają prędkość', 'Obracają samolot', 'Nic'},
                correct = 1
            },
            {
                question = 'Jaki jest cel steru kierunku?',
                answers = {'Kontrola ruchu odchylenia', 'Kontrola przechylenia', 'Kontrola pochylenia', 'Kontrola prędkości'},
                correct = 1
            },
            {
                question = 'Co sprawdzić podczas inspekcji przedlotowej?',
                answers = {'Paliwo, olej, powierzchnie sterowe, opony', 'Tylko paliwo', 'Tylko silnik', 'Nic specjalnego'},
                correct = 1
            },
            {
                question = 'Czym jest ATIS?',
                answers = {'Automatyczna Służba Informacji Terminalowej', 'System Informacji o Ruchu Lotniczym', 'Informacja Techniczna o Statku Powietrznym', 'Informacja o Szkoleniu Lotniczym'},
                correct = 1
            },
            {
                question = 'Jaka jest wysokość kręgu nadlotniskowego?',
                answers = {'1000 stóp AGL', '500 stóp AGL', '2000 stóp AGL', '5000 stóp AGL'},
                correct = 1
            },
            {
                question = 'Co oznacza kod transpondera 7700?',
                answers = {'Awaria', 'Awaria radia', 'Porwanie', 'Normalna operacja'},
                correct = 1
            },
            {
                question = 'Jaka jest prawidłowa akcja przy awarii silnika?',
                answers = {'Utrzymać optymalną prędkość szybowania, znaleźć miejsce lądowania', 'Panikować i opuścić samolot', 'Ignorować i kontynuować', 'Pełna moc'},
                correct = 1
            },
            {
                question = 'Jaki jest limit alkoholu dla pilotów?',
                answers = {'0,00 promila i 8 godzin od butelki do przepustnicy', '0,05 promila', '0,02 promila', 'Brak limitu'},
                correct = 1
            }
        },

        boat = {
            {
                question = 'Która strona łodzi to "bakburta"?',
                answers = {'Lewa strona', 'Prawa strona', 'Dziób', 'Rufa'},
                correct = 1
            },
            {
                question = 'Która strona łodzi to "sterburta"?',
                answers = {'Prawa strona', 'Lewa strona', 'Dziób', 'Rufa'},
                correct = 1
            },
            {
                question = 'Jakiego koloru jest światło nawigacyjne bakburty?',
                answers = {'Czerwone', 'Zielone', 'Białe', 'Niebieskie'},
                correct = 1
            },
            {
                question = 'Jakiego koloru jest światło nawigacyjne sterburty?',
                answers = {'Zielone', 'Czerwone', 'Białe', 'Żółte'},
                correct = 1
            },
            {
                question = 'Co sprawdzić przed uruchomieniem silnika?',
                answers = {'Paliwo, olej i sprzęt ratunkowy', 'Po prostu uruchomić i jechać', 'Tylko sprawdzić paliwo', 'Nic specjalnego'},
                correct = 1
            },
            {
                question = 'Jaka jest minimalna bezpieczna odległość od pływaków?',
                answers = {'50 metrów', '10 metrów', '5 metrów', 'Brak minimum'},
                correct = 1
            },
            {
                question = 'Kto ma pierwszeństwo - żaglówka czy łódź motorowa?',
                answers = {'Żaglówka', 'Łódź motorowa', 'Większa jednostka', 'Szybsza jednostka'},
                correct = 1
            },
            {
                question = 'Co robić w przypadku człowieka za burtą?',
                answers = {'Rzucić środek pływający, zaznaczyć pozycję, zawrócić', 'Kontynuować', 'Tylko zadzwonić na policję', 'Ignorować'},
                correct = 1
            },
            {
                question = 'Jaki sprzęt ratunkowy jest wymagany na łodzi?',
                answers = {'Kamizelki ratunkowe dla wszystkich pasażerów', 'Tylko dla kapitana', 'Tylko w nagłych przypadkach', 'Nie wymagany'},
                correct = 1
            },
            {
                question = 'Co oznacza jeden długi sygnał dźwiękowy?',
                answers = {'Sygnał ostrzegawczy', 'Skręt w lewo', 'Skręt w prawo', 'Zatrzymanie'},
                correct = 1
            },
            {
                question = 'Jaki jest limit prędkości w obszarach portowych/przystani?',
                answers = {'Bez fali / wolna prędkość', 'Pełna prędkość dozwolona', '50 węzłów', 'Brak limitu'},
                correct = 1
            },
            {
                question = 'Jaki jest limit alkoholu dla operatorów łodzi?',
                answers = {'0,05 promila lub mniej w zależności od regionu', '0,10 promila', '0,20 promila', 'Brak limitu'},
                correct = 1
            }
        }
    }
}
