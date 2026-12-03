Locales = Locales or {}

Locales['fi'] = {
    -- NPC & Blip
    npc_label = 'Autokoulu',
    npc_interact = 'Autokoulu',
    press_e_to_interact = '[E] Autokoulu',

    -- Notifications
    not_enough_money = 'Ei tarpeeksi rahaa! Tarvitaan: $%s',
    exam_paid = '$%s maksettu. Koe alkaa...',
    exam_cancelled = 'Ajokoe peruutettu. $%s palautettu.',
    theory_passed = 'Onnittelut! Läpäisit teoriakokeen. Voit nyt suorittaa ajokokeen.',
    theory_failed = 'Et läpäissyt koetta. Pistemääräsi: %s%%. $%s palautettu.',
    theory_failed_no_refund = 'Et läpäissyt koetta. Pistemääräsi: %s%%. Vähintään %s%% vaaditaan.',
    practical_passed = 'Onnittelut! Läpäisit ajokokeen! Ajokorttisi on myönnetty.',
    practical_failed = 'Et läpäissyt ajokoetta. Voit yrittää uudelleen.',
    invalid_license_type = 'Virheellinen ajokorttityyppi!',
    theory_required = 'Sinun täytyy ensin läpäistä teoriakoe!',
    no_practical_config = 'Ajokokeen asetuksia ei löydy!',
    cant_exit_vehicle = 'Et voi poistua ajoneuvosta ajokokeen aikana!',

    -- Practical Exam Messages
    practical_started = 'Ajokoe alkoi! Aja tarkistuspisteille. Nopeusrajoitus: %s km/h',
    checkpoint_completed = 'Tarkistuspiste %s suoritettu!',
    speed_limit_exceeded = 'Nopeusrajoitus ylitetty! Virhepisteet: %s/%s',
    speed_limit_increased = 'Nopeusrajoitus nostettu %s km/h!',
    vehicle_damaged = 'Ajoneuvo vaurioitunut! +1 Virhepiste',
    max_penalty_reached = 'Maksimi virhepisteet saavutettu! Koe peruutettu.',
    time_left_1min = 'Viimeinen minuutti jäljellä!',
    time_left_30sec = 'Viimeiset 30 sekuntia jäljellä!',
    time_left_10sec = 'Viimeiset 10 sekuntia jäljellä!',
    time_expired = 'Aika loppui! Koe peruutettu.',
    too_far_from_checkpoint = 'Ajoit liian kauas tarkistuspisteestä! Koe peruutettu.',
    vehicle_destroyed = 'Ajoneuvo tuhoutunut! Koe peruutettu.',
    practical_passed_msg = 'Onnittelut! Läpäisit ajokokeen!',
    practical_failed_msg = 'Koe peruutettu! Maksimi virhepisteet saavutettu.',

    -- Animation Messages
    pedestrian_warning = 'Ole varovainen suojatiellä!',
    traffic_light_warning = 'Katso liikennevaloja! Pysähdy punaisella!',
    traffic_light_info = 'Huomioi liikennevalot!',
    animal_warning = 'Varoitus! Tiellä voi olla koiria tai muita eläimiä!',
    animal_info = 'Varo eläimiä tiellä!',
    check_left = 'Tarkista vasemmalle ennen tielle ajoa!',
    check_right = 'Tarkista oikealle!',
    check_left_again = 'Tarkista vasemmalle uudelleen!',
    check_safe = 'Turvallista, voit ajaa tielle!',
    check_reminder = 'Älä unohda tarkistaa vasemmalle ja oikealle tielle ajaessasi!',

    -- UI Text
    ui_start_theory = 'Aloita teoria',
    ui_driver_exam = 'AJOKOE',
    ui_need_theory = 'KOKEEN SUORITTAMISEKSI',
    ui_complete_theory = 'SINUN TÄYTYY SUORITTAA TEORIA',
    ui_info = 'TIEDOT',
    ui_one_answer = 'Vain yksi vastaus on oikein.',
    ui_question = 'Kysymys #%s',
    ui_incomplete = 'Kesken!',
    ui_answer_all = 'Vastaa kaikkiin kysymyksiin ennen lähettämistä.',
    ui_theory_info = 'TEORIA',
    ui_study_questions = 'Opiskele alla olevat kysymykset ja oikeat vastaukset.',

    -- License Types
    license_car = 'Auto',
    license_motorcycle = 'Moottoripyörä',
    license_truck = 'Kuorma-auto',
    license_helicopter = 'Helikopteri',
    license_plane = 'Lentokone',
    license_boat = 'Vene',

    -- Main UI
    ui_driving_school = 'AUTO',
    ui_school = 'KOULU',
    ui_description = 'Hanki ajokorttisi ja aja turvallisesti.',
    ui_submit_exam = 'LÄHETÄ KOE',
    ui_close = 'SULJE',

    -- License Cards
    ui_car_title = 'AUTO',
    ui_motorcycle_title = 'MOOTTORIPYÖRÄ',
    ui_truck_title = 'KUORMA-AUTO',
    ui_helicopter_title = 'HELIKOPTERI',
    ui_plane_title = 'LENTOKONE',
    ui_boat_title = 'VENE',

    -- Practical HUD
    ui_chance = 'Mahdollisuus',
    ui_time = 'AIKA',
    ui_checkpoint = 'TARKISTUSPISTE',
    ui_penalty = 'Rangaistus',
    ui_max_speed = 'MAX NOPEUS',
    ui_practical_exam = 'AJOKOE',
    ui_complete_tasks = 'Suorita kaikki alla olevat tehtävät läpäistäksesi ajokokeen.',

    -- Results
    ui_passed = 'HYVÄKSYTTY',
    ui_failed = 'HYLÄTTY',
    ui_your_score = 'Pistemääräsi:',
    ui_passed_desc = 'Onnittelut! Suoritit kokeen onnistuneesti.',
    ui_failed_desc = 'Et läpäissyt koetta. Yritä uudelleen.',

    -- Console Messages
    console_license_given = '[Autokoulu] %s - %s ajokortti myönnetty',

    -- Web UI
    Web = {
        web_driving = 'AUTO',
        web_school = 'KOULU',
        web_description = 'Hanki ajokorttisi ja aja turvallisesti. Suorita teoriakoe ja ajokoe saadaksesi ajokorttisi.',
        web_submit_exam = 'LÄHETÄ KOE',
        web_chance = 'Mahdollisuus',
        web_time = 'AIKA',
        web_checkpoint = 'TARKISTUSPISTE',
        web_penalty = 'Rangaistus',
        web_max_speed = 'MAX NOPEUS',
        web_practical_exam = 'AJOKOE',
        web_complete_tasks = 'Suorita kaikki alla olevat tehtävät läpäistäksesi ajokokeen.',
        web_passed = 'HYVÄKSYTTY',
        web_failed = 'HYLÄTTY',
        web_your_score = 'Pistemääräsi:',
        web_passed_desc = 'Onnittelut! Suoritit kokeen onnistuneesti.',
        web_failed_desc = 'Et läpäissyt koetta. Yritä uudelleen.',
        web_close = 'SULJE',
        web_car_title = 'AUTO',
        web_car_desc = 'Tavallinen ajokortti henkilöautoille ja kevyille kuorma-autoille.',
        web_motorcycle_title = 'MOOTTORIPYÖRÄ',
        web_motorcycle_desc = 'Vaadittu ajokortti moottoripyörien ja kaksipyöräisten ajamiseen.',
        web_truck_title = 'KUORMA-AUTO',
        web_truck_desc = 'Raskaiden ajoneuvojen ajokortti kuorma-autoille, perävaunuille ja kaupalliselle kuljetukselle.',
        web_helicopter_title = 'HELIKOPTERI',
        web_helicopter_desc = 'Helikopterilupakirja pyöriväsiipisten ilma-alusten lennättämiseen.',
        web_plane_title = 'LENTOKONE',
        web_plane_desc = 'Yksityislentäjän lupakirja kiinteäsiipisten ilma-alusten lennättämiseen.',
        web_boat_title = 'VENE',
        web_boat_desc = 'Venekortti vesiliikennevälineiden ja merenkulkuvälineiden käyttämiseen.',
        web_start_theory = 'Aloita teoria',
        web_theory_passed = 'Teoria läpäisty',
        web_need_theory = 'KOKEEN SUORITTAMISEKSI',
        web_complete_theory = 'SINUN TÄYTYY SUORITTAA TEORIA',
        web_driver_exam = 'AJOKOE',
        web_already_passed = 'JO LÄPÄISTY',
        web_license_obtained = 'Olet jo hankkinut tämän ajokortin.',
        web_license_complete = 'AJOKORTTI VALMIS',
        web_info = 'INFO:',
        web_one_answer = 'Vain yksi vastaus on oikein.',
        web_question = 'Kysymys #%s:',
        web_start_engine = 'Käynnistä moottori',
        web_reach_checkpoint = 'Saavuta tarkistuspiste %s/%s'
    },

    -- Questions
    Questions = {
        moto = {
            {
                question = 'Mikä suojavaruste on pakollinen moottoripyörällä ajaessa?',
                answers = {'Kypärä, käsineet, saappaat', 'Vain kypärä', 'Kypärä ja takki', 'Ei mitään'},
                correct = 1
            },
            {
                question = 'Saako moottoripyörällä ajaa kaistojen välissä?',
                answers = {'Ei, se on kielletty', 'Kyllä, ruuhkassa', 'Vain hätätilanteessa', 'Kyllä, aina'},
                correct = 1
            },
            {
                question = 'Mitkä säännöt koskevat moottoripyörän pysäköintiä?',
                answers = {'Pysäköi pystysuoraan, älä vahingoita jalkakäytävää', 'Voi pysäköidä vaakasuoraan', 'Voi pysäköidä minne vain', 'Ei voi pysäköidä'},
                correct = 1
            },
            {
                question = 'Mitä valoja käyttää yöajossa?',
                answers = {'Kaukovalot tulee olla päällä', 'Lähivalot riittävät', 'Vain takavalot', 'Valot voivat olla pois päältä'},
                correct = 1
            },
            {
                question = 'Kuinka usein rengaspaine tarkistetaan?',
                answers = {'Ennen jokaista käyttöä', 'Kerran viikossa', 'Kerran kuukaudessa', 'Kerran vuodessa'},
                correct = 1
            },
            {
                question = 'Mikä on nopeusrajoitus moottoritiellä moottoripyörille?',
                answers = {'120 km/h', '130 km/h', '140 km/h', '150 km/h'},
                correct = 1
            },
            {
                question = 'Mikä on vähimmäisikä matkustajan kuljettamiseen?',
                answers = {'12 vuotta', '14 vuotta', '16 vuotta', '18 vuotta'},
                correct = 1
            },
            {
                question = 'Mitä tekniikkaa käyttää jarrutuksessa?',
                answers = {'Etujarru 70%, takajarru 30%', 'Vain etujarru', 'Vain takajarru', 'Moottorijarru'},
                correct = 1
            },
            {
                question = 'Mitä tehdä kaarteessa?',
                answers = {'Kallista vartalo sisäänpäin, hidasta', 'Jatka normaalilla nopeudella', 'Aja nopeammin', 'Ei väliä'},
                correct = 1
            },
            {
                question = 'Mikä on alkoholiraja moottoripyörällä ajaessa?',
                answers = {'0,00 promillea (täysin kielletty)', '0,05 promillea', '0,10 promillea', '0,20 promillea'},
                correct = 1
            },
            {
                question = 'Mikä etäisyys pitää sateisella säällä?',
                answers = {'Kaksinkertainen normaali etäisyys', 'Normaali etäisyys riittää', 'Voi ajaa lähellä', 'Ei väliä'},
                correct = 1
            },
            {
                question = 'Milloin hätävilkut laitetaan päälle?',
                answers = {'Hätätilanteissa ja hitaassa ajossa', 'Pitää olla aina päällä', 'Ei koskaan saa laittaa', 'Vain yöllä'},
                correct = 1
            }
        },

        car = {
            {
                question = 'Mikä on nopeusrajoitus kaupungissa?',
                answers = {'50 km/h', '60 km/h', '70 km/h', '80 km/h'},
                correct = 1
            },
            {
                question = 'Mitä tehdä punaisella valolla?',
                answers = {'Pysähtyä', 'Hidastaa', 'Jatkaa', 'Kääntyä vasemmalle'},
                correct = 1
            },
            {
                question = 'Onko turvavyön käyttö pakollista?',
                answers = {'Kyllä, kuljettajalle ja kaikille matkustajille', 'Vain kuljettajalle', 'Vain etuistuimille', 'Ei'},
                correct = 1
            },
            {
                question = 'Mikä on nopeusrajoitus moottoritiellä?',
                answers = {'120 km/h', '130 km/h', '140 km/h', '150 km/h'},
                correct = 1
            },
            {
                question = 'Mikä on alkoholiraja ajaessa?',
                answers = {'0,05 promillea', '0,00 promillea', '0,10 promillea', '0,20 promillea'},
                correct = 1
            },
            {
                question = 'Saako moottorin jättää käyntiin pysäköinnissä?',
                answers = {'Ei, aiheuttaa saastumista', 'Kyllä, lyhyen aikaa', 'Vain talvella', 'Ei väliä'},
                correct = 1
            },
            {
                question = 'Mikä on vähimmäisetäisyys kulmista pysäköinnissä?',
                answers = {'5 metriä', '3 metriä', '1 metri', 'Ei väliä'},
                correct = 1
            },
            {
                question = 'Onko matkapuhelimen käyttö ajon aikana kielletty?',
                answers = {'Kyllä, ehdottomasti kielletty', 'Vain handsfree sallittu', 'Vain pysähdyksissä', 'Ei, se on sallittu'},
                correct = 1
            },
            {
                question = 'Miltä kaistalta ohitetaan?',
                answers = {'Ohita vasemmalta kaistalta', 'Ohita oikealta kaistalta', 'Molemmilta kaistoilta', 'Ei väliä'},
                correct = 1
            },
            {
                question = 'Mitä merkkiä käyttää kääntyessä oikealle?',
                answers = {'Oikea vilkku', 'Vasen vilkku', 'Hätävilkut', 'Ei tarvita merkkiä'},
                correct = 1
            },
            {
                question = 'Mihin ikään asti lastenistuin on pakollinen?',
                answers = {'12-vuotiaaksi tai 135 cm', '6-vuotiaaksi', '10-vuotiaaksi', 'Ei pakollinen'},
                correct = 1
            },
            {
                question = 'Mikä on vähimmäisurasyvyys renkaissa?',
                answers = {'1,6 mm', '2,0 mm', '3,0 mm', 'Ei väliä'},
                correct = 1
            }
        },

        truck = {
            {
                question = 'Mikä on nopeusrajoitus kaupungissa kuorma-autoille?',
                answers = {'50 km/h', '60 km/h', '70 km/h', '80 km/h'},
                correct = 1
            },
            {
                question = 'Mitä tehdä punaisella valolla?',
                answers = {'Pysähtyä', 'Hidastaa', 'Jatkaa', 'Kääntyä vasemmalle'},
                correct = 1
            },
            {
                question = 'Onko turvavyön käyttö pakollista kuorma-autossa?',
                answers = {'Kyllä, kuljettajalle ja kaikille matkustajille', 'Vain kuljettajalle', 'Vain etuistuimille', 'Ei'},
                correct = 1
            },
            {
                question = 'Mikä on nopeusrajoitus moottoritiellä kuorma-autoille?',
                answers = {'90 km/h', '80 km/h', '100 km/h', '110 km/h'},
                correct = 1
            },
            {
                question = 'Mikä on alkoholiraja kuorma-autoa ajaessa?',
                answers = {'0,00 promillea (Ammattiajoneuvo)', '0,05 promillea', '0,10 promillea', '0,20 promillea'},
                correct = 1
            },
            {
                question = 'Saako moottorin jättää käyntiin pysäköinnissä?',
                answers = {'Ei, aiheuttaa saastumista', 'Kyllä, lyhyen aikaa', 'Vain talvella', 'Ei väliä'},
                correct = 1
            },
            {
                question = 'Pitääkö kuolleita kulmia tarkkailla peruuttaessa?',
                answers = {'Kyllä, erittäin tärkeää', 'Ei, ei tarpeellista', 'Vain yöllä', 'Ei väliä'},
                correct = 1
            },
            {
                question = 'Onko matkapuhelimen käyttö ajon aikana kielletty?',
                answers = {'Kyllä, ehdottomasti kielletty', 'Vain handsfree sallittu', 'Vain pysähdyksissä', 'Ei, se on sallittu'},
                correct = 1
            },
            {
                question = 'Mitä tehdä alamäessä?',
                answers = {'Käytä matalaa vaihdetta', 'Laita vapaalle', 'Sammuta moottori', 'Kiihdytä'},
                correct = 1
            },
            {
                question = 'Minne kuorma-auton pitää heilauttaa kääntyessä oikealle?',
                answers = {'Heilauta vasemmalle leveää käännöstä varten', 'Heilauta oikealle tiukkaa käännöstä varten', 'Käänny suoraan', 'Ei väliä'},
                correct = 1
            },
            {
                question = 'Mikä on ajopiirturin tarkoitus?',
                answers = {'Tallentaa ajo- ja lepoajat', 'Näyttää nopeuden', 'Mittaa polttoaineen', 'Soittaa radiota'},
                correct = 1
            },
            {
                question = 'Mikä on vähimmäisurasyvyys kuorma-autojen renkaissa?',
                answers = {'1,6 mm', '2,0 mm', '3,0 mm', 'Ei väliä'},
                correct = 1
            }
        },

        helicopter = {
            {
                question = 'Mikä on vähimmäisturvakorkeus asuttujen alueiden yläpuolella?',
                answers = {'500 jalkaa', '300 jalkaa', '1000 jalkaa', '100 jalkaa'},
                correct = 1
            },
            {
                question = 'Mitä tarkistaa ennen helikopterin moottorin käynnistämistä?',
                answers = {'Roottorialue vapaa, polttoainetaso, ohjaimet', 'Vain polttoainetaso', 'Vain roottorialue', 'Ei mitään erityistä'},
                correct = 1
            },
            {
                question = 'Mikä on autorotaatio helikoptereissa?',
                answers = {'Hätälasku ilman moottoritehoa', 'Normaali lentotila', 'Nousumenettely', 'Pysäköintitila'},
                correct = 1
            },
            {
                question = 'Mikä aiheuttaa helikopterin pyörimisen ilman ohjaajan toimia?',
                answers = {'Pääroottorin vääntömomenttivaikutus', 'Vain tuuli', 'Painojakauma', 'Polttoaineenkulutus'},
                correct = 1
            },
            {
                question = 'Mikä on pyrstöroottorin tarkoitus?',
                answers = {'Kumota pääroottorin vääntömomentti', 'Lisätä nopeutta', 'Hätäjarru', 'Polttoainetehokkuus'},
                correct = 1
            },
            {
                question = 'Mikä sääolosuhde on vaarallisin helikoptereille?',
                answers = {'Voimakkaat puuskat', 'Kevyt sade', 'Aurinkoinen sää', 'Kylmä lämpötila'},
                correct = 1
            },
            {
                question = 'Mitä VNE tarkoittaa ilmailussa?',
                answers = {'Nopeus jota ei koskaan ylitetä', 'Hyvin normaali moottori', 'Visuaalinen navigointilaite', 'Pystysuora navigointisyöte'},
                correct = 1
            },
            {
                question = 'Mitä tehdä jos moottori sammuu leijunnan aikana?',
                answers = {'Laske kollektiivi, suorita autorotaatio', 'Vedä kollektiivi ylös', 'Sammuta kaikki järjestelmät', 'Hyppää ulos'},
                correct = 1
            },
            {
                question = 'Mikä on oikea lähestymiskulma laskuun?',
                answers = {'Loiva lähestymiskulma', 'Pystysuora pudotus', 'Hyvin jyrkkä kulma', 'Kulmalla ei ole väliä'},
                correct = 1
            },
            {
                question = 'Mitkä asiakirjat täytyy olla mukana lennon aikana?',
                answers = {'Lentolupakirja, ilma-aluksen rekisteröinti, lentokelpoisuustodistus', 'Vain lentolupakirja', 'Vain rekisteröinti', 'Ei tarvita asiakirjoja'},
                correct = 1
            },
            {
                question = 'Mikä on maavaikutus helikopterilennossa?',
                answers = {'Lisääntynyt nostovoima lähellä maata', 'Vähentynyt nostovoima lähellä maata', 'Ei vaikutusta lähellä maata', 'Moottorin tehonlisäys lähellä maata'},
                correct = 1
            },
            {
                question = 'Mikä on alkoholiraja helikopterilentäjille?',
                answers = {'0,00 promillea (täysin kielletty)', '0,05 promillea', '0,02 promillea', '0,08 promillea'},
                correct = 1
            }
        },

        plane = {
            {
                question = 'Mikä on siivekkeiden tarkoitus lentokoneessa?',
                answers = {'Hallita kallistusliikettä', 'Hallita nyökkäysliikettä', 'Hallita kääntymisliikettä', 'Lisätä nopeutta'},
                correct = 1
            },
            {
                question = 'Mitä korkeusmittari mittaa?',
                answers = {'Korkeus merenpinnasta', 'Nopeus', 'Suunta', 'Polttoainetaso'},
                correct = 1
            },
            {
                question = 'Mikä on sakkaus ilmailussa?',
                answers = {'Nostovoiman menetys korkean kohtauskulman vuoksi', 'Moottorivika', 'Laskeutumismenettely', 'Normaali lento'},
                correct = 1
            },
            {
                question = 'Mikä on vähimmäisnäkyvyys VFR-lennolle?',
                answers = {'3 mailia', '1 maili', '5 mailia', 'Ei vähimmäistä'},
                correct = 1
            },
            {
                question = 'Mitä laskusiivekkeet tekevät laskeutumisessa?',
                answers = {'Lisäävät nostovoimaa ja vastusta hitaampaa laskua varten', 'Lisäävät nopeutta', 'Kääntävät lentokonetta', 'Eivät mitään'},
                correct = 1
            },
            {
                question = 'Mikä on sivuperäsimen tarkoitus?',
                answers = {'Hallita kääntymisliikettä', 'Hallita kallistusliikettä', 'Hallita nyökkäysliikettä', 'Hallita nopeutta'},
                correct = 1
            },
            {
                question = 'Mitä tarkistaa lentoa edeltävässä tarkastuksessa?',
                answers = {'Polttoaine, öljy, ohjainpinnat, renkaat', 'Vain polttoaine', 'Vain moottori', 'Ei mitään erityistä'},
                correct = 1
            },
            {
                question = 'Mikä on ATIS?',
                answers = {'Automaattinen terminaali-informaatiopalvelu', 'Lennonjohtotietojärjestelmä', 'Lentokoneen tekninen informaatio', 'Lentokoulutusinformaatio'},
                correct = 1
            },
            {
                question = 'Mikä on liikennekierroksen korkeus?',
                answers = {'1000 jalkaa AGL', '500 jalkaa AGL', '2000 jalkaa AGL', '5000 jalkaa AGL'},
                correct = 1
            },
            {
                question = 'Mitä transponderikoodi 7700 tarkoittaa?',
                answers = {'Hätätilanne', 'Radiovika', 'Kaappaus', 'Normaali toiminta'},
                correct = 1
            },
            {
                question = 'Mikä on oikea toimenpide moottorivian sattuessa?',
                answers = {'Säilytä paras liukunopeus, etsi laskeutumispaikka', 'Paniikki ja hylkää lentokone', 'Älä välitä ja jatka', 'Täysi kaasu'},
                correct = 1
            },
            {
                question = 'Mikä on alkoholiraja lentäjille?',
                answers = {'0,00 promillea ja 8 tuntia pullosta ohjaimiin', '0,05 promillea', '0,02 promillea', 'Ei rajaa'},
                correct = 1
            }
        },

        boat = {
            {
                question = 'Kumpi puoli venettä on "paapuuri"?',
                answers = {'Vasen puoli', 'Oikea puoli', 'Keula', 'Perä'},
                correct = 1
            },
            {
                question = 'Kumpi puoli venettä on "tyyrpuuri"?',
                answers = {'Oikea puoli', 'Vasen puoli', 'Keula', 'Perä'},
                correct = 1
            },
            {
                question = 'Minkä värinen on paapuurin navigointivalo?',
                answers = {'Punainen', 'Vihreä', 'Valkoinen', 'Sininen'},
                correct = 1
            },
            {
                question = 'Minkä värinen on tyyrpuurin navigointivalo?',
                answers = {'Vihreä', 'Punainen', 'Valkoinen', 'Keltainen'},
                correct = 1
            },
            {
                question = 'Mitä tarkistaa ennen moottorin käynnistämistä?',
                answers = {'Polttoaine, öljy ja turvavarusteet', 'Vain käynnistä ja mene', 'Vain tarkista polttoaine', 'Ei mitään erityistä'},
                correct = 1
            },
            {
                question = 'Mikä on vähimmäisturvaetäisyys uimareihin?',
                answers = {'50 metriä', '10 metriä', '5 metriä', 'Ei vähimmäistä'},
                correct = 1
            },
            {
                question = 'Kenellä on väistämisvelvollisuus - purjevene vai moottorivene?',
                answers = {'Purjeveneellä on etuajo-oikeus', 'Moottorivene', 'Suurempi alus', 'Nopeampi alus'},
                correct = 1
            },
            {
                question = 'Mitä tehdä jos henkilö putoaa veteen?',
                answers = {'Heitä kelluntaväline, merkitse paikka, käänny takaisin', 'Jatka matkaa', 'Soita vain poliisi', 'Älä välitä'},
                correct = 1
            },
            {
                question = 'Mikä turvavaruste vaaditaan veneessä?',
                answers = {'Pelastusliivit kaikille matkustajille', 'Vain kapteenille', 'Vain hätätilanteessa', 'Ei vaadita'},
                correct = 1
            },
            {
                question = 'Mitä yksi pitkä äänimerkki tarkoittaa?',
                answers = {'Varoitusmerkki', 'Kääntyy vasemmalle', 'Kääntyy oikealle', 'Pysähtyy'},
                correct = 1
            },
            {
                question = 'Mikä on nopeusrajoitus satama-/venesatama-alueilla?',
                answers = {'Ei aaltoja / hidas nopeus', 'Täysi nopeus sallittu', '50 solmua', 'Ei rajaa'},
                correct = 1
            },
            {
                question = 'Mikä on alkoholiraja veneilijöille?',
                answers = {'0,05 promillea tai vähemmän alueesta riippuen', '0,10 promillea', '0,20 promillea', 'Ei rajaa'},
                correct = 1
            }
        }
    }
}
