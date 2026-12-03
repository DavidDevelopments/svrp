Locales = Locales or {}

Locales['fr'] = {
    -- NPC & Blip
    npc_label = 'Auto-École',
    npc_interact = 'Auto-École',
    press_e_to_interact = '[E] Auto-École',

    -- Notifications
    not_enough_money = 'Pas assez d\'argent ! Requis: $%s',
    exam_paid = '$%s payé. Début de l\'examen...',
    exam_cancelled = 'Examen de conduite annulé. $%s remboursé.',
    theory_passed = 'Félicitations ! Vous avez réussi l\'examen théorique. Vous pouvez maintenant passer l\'examen pratique.',
    theory_failed = 'Vous avez échoué à l\'examen. Votre score: %s%%. $%s remboursé.',
    theory_failed_no_refund = 'Vous avez échoué à l\'examen. Votre score: %s%%. Minimum requis: %s%%.',
    practical_passed = 'Félicitations ! Vous avez réussi l\'examen pratique ! Votre permis a été délivré.',
    practical_failed = 'Vous avez échoué à l\'examen pratique. Vous pouvez réessayer.',
    invalid_license_type = 'Type de permis invalide !',
    theory_required = 'Vous devez d\'abord réussir l\'examen théorique !',
    no_practical_config = 'Configuration de l\'examen pratique introuvable !',
    cant_exit_vehicle = 'Vous ne pouvez pas sortir du véhicule pendant l\'examen pratique !',

    -- Practical Exam Messages
    practical_started = 'Examen pratique commencé ! Allez aux points de contrôle. Limite de vitesse: %s km/h',
    checkpoint_completed = 'Point de contrôle %s terminé !',
    speed_limit_exceeded = 'Limite de vitesse dépassée ! Points de pénalité: %s/%s',
    speed_limit_increased = 'Limite de vitesse augmentée à %s km/h !',
    vehicle_damaged = 'Véhicule endommagé ! +1 Point de pénalité',
    max_penalty_reached = 'Points de pénalité maximum atteints ! Examen annulé.',
    time_left_1min = 'Dernière minute restante !',
    time_left_30sec = 'Dernières 30 secondes restantes !',
    time_left_10sec = 'Dernières 10 secondes restantes !',
    time_expired = 'Temps écoulé ! Examen annulé.',
    too_far_from_checkpoint = 'Vous êtes trop loin du point de contrôle ! Examen annulé.',
    vehicle_destroyed = 'Véhicule détruit ! Examen annulé.',
    practical_passed_msg = 'Félicitations ! Vous avez réussi l\'examen pratique !',
    practical_failed_msg = 'Examen annulé ! Points de pénalité maximum atteints.',

    -- Animation Messages
    pedestrian_warning = 'Attention au passage piéton !',
    traffic_light_warning = 'Regardez les feux de circulation ! Arrêtez-vous au feu rouge !',
    traffic_light_info = 'Faites attention aux feux de circulation !',
    animal_warning = 'Attention ! Il peut y avoir des chiens ou d\'autres animaux sur la route !',
    animal_info = 'Attention aux animaux sur la route !',
    check_left = 'Vérifiez à gauche avant d\'entrer sur la route !',
    check_right = 'Vérifiez à droite !',
    check_left_again = 'Vérifiez à gauche encore !',
    check_safe = 'Sûr, vous pouvez entrer sur la route !',
    check_reminder = 'N\'oubliez pas de vérifier à gauche et à droite en entrant sur la route !',

    -- UI Text
    ui_start_theory = 'Commencer Théorie',
    ui_driver_exam = 'EXAMEN DE CONDUITE',
    ui_need_theory = 'POUR PASSER L\'EXAMEN',
    ui_complete_theory = 'VOUS DEVEZ COMPLÉTER LA THÉORIE',
    ui_info = 'INFO',
    ui_one_answer = 'Une seule réponse est correcte.',
    ui_question = 'Question #%s',
    ui_incomplete = 'Incomplet !',
    ui_answer_all = 'Veuillez répondre à toutes les questions avant de soumettre.',
    ui_theory_info = 'THÉORIE',
    ui_study_questions = 'Étudiez les questions et les réponses correctes ci-dessous.',

    -- License Types
    license_car = 'Voiture',
    license_motorcycle = 'Moto',
    license_truck = 'Camion',
    license_helicopter = 'Hélicoptère',
    license_plane = 'Avion',
    license_boat = 'Bateau',

    -- Main UI
    ui_driving_school = 'AUTO',
    ui_school = 'ÉCOLE',
    ui_description = 'Obtenez votre permis de conduire et prenez la route en toute sécurité.',
    ui_submit_exam = 'SOUMETTRE EXAMEN',
    ui_close = 'FERMER',

    -- License Cards
    ui_car_title = 'VOITURE',
    ui_motorcycle_title = 'MOTO',
    ui_truck_title = 'CAMION',
    ui_helicopter_title = 'HÉLICOPTÈRE',
    ui_plane_title = 'AVION',
    ui_boat_title = 'BATEAU',

    -- Practical HUD
    ui_chance = 'Chance',
    ui_time = 'TEMPS',
    ui_checkpoint = 'POINT DE CONTRÔLE',
    ui_penalty = 'Pénalité',
    ui_max_speed = 'VITESSE MAX',
    ui_practical_exam = 'EXAMEN PRATIQUE',
    ui_complete_tasks = 'Complétez toutes les tâches ci-dessous pour réussir l\'examen pratique.',

    -- Results
    ui_passed = 'RÉUSSI',
    ui_failed = 'ÉCHOUÉ',
    ui_your_score = 'Votre score:',
    ui_passed_desc = 'Félicitations ! Vous avez réussi l\'examen.',
    ui_failed_desc = 'Vous n\'avez pas réussi l\'examen. Veuillez réessayer.',

    -- Console Messages
    console_license_given = '[Auto-École] %s - Permis %s délivré',

    -- Web UI
    Web = {
        web_driving = 'AUTO',
        web_school = 'ÉCOLE',
        web_description = 'Obtenez votre permis de conduire et prenez la route en toute sécurité. Complétez l\'examen théorique et le test de conduite pratique pour obtenir votre permis.',
        web_submit_exam = 'SOUMETTRE EXAMEN',
        web_chance = 'Chance',
        web_time = 'TEMPS',
        web_checkpoint = 'POINT DE CONTRÔLE',
        web_penalty = 'Pénalité',
        web_max_speed = 'VITESSE MAX',
        web_practical_exam = 'EXAMEN PRATIQUE',
        web_complete_tasks = 'Complétez toutes les tâches ci-dessous pour réussir l\'examen pratique.',
        web_passed = 'RÉUSSI',
        web_failed = 'ÉCHOUÉ',
        web_your_score = 'Votre score:',
        web_passed_desc = 'Félicitations ! Vous avez réussi l\'examen.',
        web_failed_desc = 'Vous n\'avez pas réussi l\'examen. Veuillez réessayer.',
        web_close = 'FERMER',
        web_car_title = 'VOITURE',
        web_car_desc = 'Permis de conduire standard pour véhicules de tourisme et camions légers.',
        web_motorcycle_title = 'MOTO',
        web_motorcycle_desc = 'Permis requis pour conduire des motos et véhicules à deux roues.',
        web_truck_title = 'CAMION',
        web_truck_desc = 'Permis poids lourd pour camions, remorques et transport commercial.',
        web_helicopter_title = 'HÉLICOPTÈRE',
        web_helicopter_desc = 'Licence de pilote d\'hélicoptère pour aéronefs à voilure tournante.',
        web_plane_title = 'AVION',
        web_plane_desc = 'Licence de pilote privé pour aéronefs à voilure fixe.',
        web_boat_title = 'BATEAU',
        web_boat_desc = 'Permis bateau pour opérer des embarcations et navires maritimes.',
        web_start_theory = 'Commencer Théorie',
        web_theory_passed = 'Théorie Réussie',
        web_need_theory = 'POUR PASSER L\'EXAMEN',
        web_complete_theory = 'VOUS DEVEZ COMPLÉTER LA THÉORIE',
        web_driver_exam = 'EXAMEN DE CONDUITE',
        web_already_passed = 'DÉJÀ RÉUSSI',
        web_license_obtained = 'Vous avez déjà obtenu ce permis.',
        web_license_complete = 'PERMIS COMPLET',
        web_info = 'INFO :',
        web_one_answer = 'Une seule réponse est correcte.',
        web_question = 'Question #%s :',
        web_start_engine = 'Démarrer le moteur',
        web_reach_checkpoint = 'Atteindre le checkpoint %s/%s'
    },

    -- Questions
    Questions = {
        moto = {
            {
                question = 'Quel équipement de protection est obligatoire en moto ?',
                answers = {'Casque, gants, bottes', 'Seulement le casque', 'Casque et veste', 'Aucun requis'},
                correct = 1
            },
            {
                question = 'Peut-on circuler entre les files avec une moto ?',
                answers = {'Non, c\'est interdit', 'Oui, si le trafic est congestionné', 'Seulement en urgence', 'Oui, toujours'},
                correct = 1
            },
            {
                question = 'Quelles règles suivre pour garer une moto ?',
                answers = {'Garer verticalement, ne pas endommager le trottoir', 'Peut garer horizontalement', 'Peut garer n\'importe où', 'Ne peut pas garer'},
                correct = 1
            },
            {
                question = 'Quels feux utiliser la nuit en moto ?',
                answers = {'Les feux de route doivent être allumés', 'Les feux de croisement suffisent', 'Seulement les feux arrière', 'Les feux peuvent être éteints'},
                correct = 1
            },
            {
                question = 'À quelle fréquence vérifier la pression des pneus de moto ?',
                answers = {'Avant chaque utilisation', 'Une fois par semaine', 'Une fois par mois', 'Une fois par an'},
                correct = 1
            },
            {
                question = 'Quelle est la limite de vitesse sur autoroute pour les motos ?',
                answers = {'120 km/h', '130 km/h', '140 km/h', '150 km/h'},
                correct = 1
            },
            {
                question = 'Quel est l\'âge minimum pour transporter un passager ?',
                answers = {'12 ans', '14 ans', '16 ans', '18 ans'},
                correct = 1
            },
            {
                question = 'Quelle technique utiliser pour freiner ?',
                answers = {'Frein avant 70%, frein arrière 30%', 'Seulement frein avant', 'Seulement frein arrière', 'Frein moteur'},
                correct = 1
            },
            {
                question = 'Que faire en prenant un virage ?',
                answers = {'Pencher le corps vers l\'intérieur, réduire la vitesse', 'Continuer à vitesse normale', 'Accélérer', 'Peu importe'},
                correct = 1
            },
            {
                question = 'Quelle est la limite d\'alcool en moto ?',
                answers = {'0,00 promille (totalement interdit)', '0,05 promille', '0,10 promille', '0,20 promille'},
                correct = 1
            },
            {
                question = 'Quelle distance garder par temps de pluie ?',
                answers = {'Le double de la distance normale', 'La distance normale suffit', 'Peut suivre de près', 'Peu importe'},
                correct = 1
            },
            {
                question = 'Quand allumer les feux de détresse ?',
                answers = {'En urgence et conduite lente', 'Doivent toujours être allumés', 'Ne doivent jamais être allumés', 'Seulement la nuit'},
                correct = 1
            }
        },

        car = {
            {
                question = 'Quelle est la limite de vitesse en ville ?',
                answers = {'50 km/h', '60 km/h', '70 km/h', '80 km/h'},
                correct = 1
            },
            {
                question = 'Que faire au feu rouge ?',
                answers = {'S\'arrêter', 'Ralentir', 'Continuer', 'Tourner à gauche'},
                correct = 1
            },
            {
                question = 'Le port de la ceinture est-il obligatoire ?',
                answers = {'Oui, pour le conducteur et tous les passagers', 'Seulement pour le conducteur', 'Seulement à l\'avant', 'Non'},
                correct = 1
            },
            {
                question = 'Quelle est la limite de vitesse sur autoroute ?',
                answers = {'120 km/h', '130 km/h', '140 km/h', '150 km/h'},
                correct = 1
            },
            {
                question = 'Quelle est la limite d\'alcool au volant ?',
                answers = {'0,05 promille', '0,00 promille', '0,10 promille', '0,20 promille'},
                correct = 1
            },
            {
                question = 'Peut-on laisser le moteur tourner en stationnement ?',
                answers = {'Non, cela pollue', 'Oui, peu de temps', 'Seulement en hiver', 'Peu importe'},
                correct = 1
            },
            {
                question = 'Quelle distance minimum des coins pour se garer ?',
                answers = {'5 mètres', '3 mètres', '1 mètre', 'Peu importe'},
                correct = 1
            },
            {
                question = 'L\'utilisation du téléphone au volant est-elle interdite ?',
                answers = {'Oui, absolument interdit', 'Seulement avec écouteurs', 'Seulement à l\'arrêt', 'Non, c\'est autorisé'},
                correct = 1
            },
            {
                question = 'De quelle voie doit-on dépasser ?',
                answers = {'Dépasser par la gauche', 'Dépasser par la droite', 'Des deux voies', 'Peu importe'},
                correct = 1
            },
            {
                question = 'Quel signal utiliser pour tourner à droite ?',
                answers = {'Clignotant droit', 'Clignotant gauche', 'Feux de détresse', 'Aucun signal nécessaire'},
                correct = 1
            },
            {
                question = 'Jusqu\'à quel âge le siège enfant est-il obligatoire ?',
                answers = {'Jusqu\'à 12 ans ou 135 cm', 'Jusqu\'à 6 ans', 'Jusqu\'à 10 ans', 'Non obligatoire'},
                correct = 1
            },
            {
                question = 'Quelle est la profondeur minimale des sculptures de pneu ?',
                answers = {'1,6 mm', '2,0 mm', '3,0 mm', 'Peu importe'},
                correct = 1
            }
        },

        truck = {
            {
                question = 'Quelle est la limite de vitesse en ville pour les camions ?',
                answers = {'50 km/h', '60 km/h', '70 km/h', '80 km/h'},
                correct = 1
            },
            {
                question = 'Que faire au feu rouge ?',
                answers = {'S\'arrêter', 'Ralentir', 'Continuer', 'Tourner à gauche'},
                correct = 1
            },
            {
                question = 'Le port de la ceinture est-il obligatoire dans un camion ?',
                answers = {'Oui, pour le conducteur et tous les passagers', 'Seulement pour le conducteur', 'Seulement à l\'avant', 'Non'},
                correct = 1
            },
            {
                question = 'Quelle est la limite de vitesse sur autoroute pour les camions ?',
                answers = {'90 km/h', '80 km/h', '100 km/h', '110 km/h'},
                correct = 1
            },
            {
                question = 'Quelle est la limite d\'alcool pour conduire un camion ?',
                answers = {'0,00 promille (Véhicule commercial)', '0,05 promille', '0,10 promille', '0,20 promille'},
                correct = 1
            },
            {
                question = 'Peut-on laisser le moteur tourner en stationnement ?',
                answers = {'Non, cela pollue', 'Oui, peu de temps', 'Seulement en hiver', 'Peu importe'},
                correct = 1
            },
            {
                question = 'Faut-il surveiller les angles morts lors des manœuvres ?',
                answers = {'Oui, très important', 'Non, pas nécessaire', 'Seulement la nuit', 'Peu importe'},
                correct = 1
            },
            {
                question = 'L\'utilisation du téléphone au volant est-elle interdite ?',
                answers = {'Oui, absolument interdit', 'Seulement avec écouteurs', 'Seulement à l\'arrêt', 'Non, c\'est autorisé'},
                correct = 1
            },
            {
                question = 'Que faire en descente ?',
                answers = {'Utiliser un rapport bas', 'Mettre au point mort', 'Couper le moteur', 'Accélérer'},
                correct = 1
            },
            {
                question = 'Où doit déporter le camion pour tourner à droite ?',
                answers = {'Déporter à gauche pour virage large', 'Déporter à droite pour virage serré', 'Tourner directement', 'Peu importe'},
                correct = 1
            },
            {
                question = 'Quel est le but du chronotachygraphe ?',
                answers = {'Enregistre les temps de conduite et de repos', 'Affiche la vitesse', 'Mesure le carburant', 'Joue la radio'},
                correct = 1
            },
            {
                question = 'Quelle est la profondeur minimale des sculptures pour les camions ?',
                answers = {'1,6 mm', '2,0 mm', '3,0 mm', 'Peu importe'},
                correct = 1
            }
        },

        helicopter = {
            {
                question = 'Quelle est l\'altitude minimale de sécurité au-dessus des zones peuplées ?',
                answers = {'500 pieds', '300 pieds', '1000 pieds', '100 pieds'},
                correct = 1
            },
            {
                question = 'Que vérifier avant de démarrer le moteur d\'hélicoptère ?',
                answers = {'Zone du rotor dégagée, niveau de carburant, commandes', 'Seulement le carburant', 'Seulement la zone du rotor', 'Rien de spécial'},
                correct = 1
            },
            {
                question = 'Qu\'est-ce que l\'autorotation en hélicoptère ?',
                answers = {'Atterrissage d\'urgence sans puissance moteur', 'Mode de vol normal', 'Procédure de décollage', 'Mode de stationnement'},
                correct = 1
            },
            {
                question = 'Qu\'est-ce qui fait tourner l\'hélicoptère sans action du pilote ?',
                answers = {'Effet de couple du rotor principal', 'Le vent seulement', 'Répartition du poids', 'Consommation de carburant'},
                correct = 1
            },
            {
                question = 'Quel est le rôle du rotor de queue ?',
                answers = {'Contrer le couple du rotor principal', 'Augmenter la vitesse', 'Frein d\'urgence', 'Économie de carburant'},
                correct = 1
            },
            {
                question = 'Quelle condition météo est la plus dangereuse pour les hélicoptères ?',
                answers = {'Vents forts et rafales', 'Pluie légère', 'Temps ensoleillé', 'Température froide'},
                correct = 1
            },
            {
                question = 'Que signifie VNE en aviation ?',
                answers = {'Vitesse à Ne jamais Dépasser', 'Moteur Très Normal', 'Équipement de Navigation Visuelle', 'Entrée de Navigation Verticale'},
                correct = 1
            },
            {
                question = 'Que faire si le moteur tombe en panne en vol stationnaire ?',
                answers = {'Baisser le collectif, effectuer l\'autorotation', 'Tirer le collectif vers le haut', 'Éteindre tous les systèmes', 'Sauter'},
                correct = 1
            },
            {
                question = 'Quel est l\'angle d\'approche correct pour l\'atterrissage ?',
                answers = {'Angle d\'approche faible', 'Descente verticale', 'Angle très raide', 'L\'angle importe peu'},
                correct = 1
            },
            {
                question = 'Quels documents doivent être à bord pendant le vol ?',
                answers = {'Licence de pilote, immatriculation, certificat de navigabilité', 'Seulement la licence de pilote', 'Seulement l\'immatriculation', 'Aucun document nécessaire'},
                correct = 1
            },
            {
                question = 'Qu\'est-ce que l\'effet de sol en vol d\'hélicoptère ?',
                answers = {'Portance accrue près du sol', 'Portance réduite près du sol', 'Aucun effet près du sol', 'Boost moteur près du sol'},
                correct = 1
            },
            {
                question = 'Quelle est la limite d\'alcool pour les pilotes d\'hélicoptère ?',
                answers = {'0,00 promille (totalement interdit)', '0,05 promille', '0,02 promille', '0,08 promille'},
                correct = 1
            }
        },

        plane = {
            {
                question = 'Quel est le rôle des ailerons sur un avion ?',
                answers = {'Contrôler le roulis', 'Contrôler le tangage', 'Contrôler le lacet', 'Augmenter la vitesse'},
                correct = 1
            },
            {
                question = 'Que mesure l\'altimètre ?',
                answers = {'L\'altitude au-dessus du niveau de la mer', 'La vitesse', 'La direction', 'Le niveau de carburant'},
                correct = 1
            },
            {
                question = 'Qu\'est-ce qu\'un décrochage en aviation ?',
                answers = {'Perte de portance due à un angle d\'attaque élevé', 'Panne moteur', 'Procédure d\'atterrissage', 'Vol normal'},
                correct = 1
            },
            {
                question = 'Quelle est la visibilité minimale pour le vol VFR ?',
                answers = {'3 miles terrestres', '1 mile terrestre', '5 miles terrestres', 'Pas de minimum'},
                correct = 1
            },
            {
                question = 'Que font les volets à l\'atterrissage ?',
                answers = {'Augmentent la portance et la traînée pour un atterrissage plus lent', 'Augmentent la vitesse', 'Font tourner l\'avion', 'Rien'},
                correct = 1
            },
            {
                question = 'Quel est le rôle de la gouverne de direction ?',
                answers = {'Contrôler le mouvement de lacet', 'Contrôler le roulis', 'Contrôler le tangage', 'Contrôler la vitesse'},
                correct = 1
            },
            {
                question = 'Que vérifier lors de l\'inspection pré-vol ?',
                answers = {'Carburant, huile, surfaces de contrôle, pneus', 'Seulement le carburant', 'Seulement le moteur', 'Rien de spécial'},
                correct = 1
            },
            {
                question = 'Qu\'est-ce que l\'ATIS ?',
                answers = {'Service Automatique d\'Information de Terminal', 'Système d\'Information du Trafic Aérien', 'Information Technique Aéronef', 'Information de Formation Aéronautique'},
                correct = 1
            },
            {
                question = 'Quelle est l\'altitude du circuit de piste ?',
                answers = {'1000 pieds AGL', '500 pieds AGL', '2000 pieds AGL', '5000 pieds AGL'},
                correct = 1
            },
            {
                question = 'Que signifie le code transpondeur 7700 ?',
                answers = {'Urgence', 'Panne radio', 'Détournement', 'Opération normale'},
                correct = 1
            },
            {
                question = 'Quelle action en cas de panne moteur ?',
                answers = {'Maintenir la vitesse de plané optimale, trouver un lieu d\'atterrissage', 'Paniquer et abandonner l\'avion', 'Ignorer et continuer', 'Plein gaz'},
                correct = 1
            },
            {
                question = 'Quelle est la limite d\'alcool pour les pilotes ?',
                answers = {'0,00 promille et 8 heures entre verre et manette', '0,05 promille', '0,02 promille', 'Pas de limite'},
                correct = 1
            }
        },

        boat = {
            {
                question = 'Quel côté du bateau est "bâbord" ?',
                answers = {'Côté gauche', 'Côté droit', 'Avant', 'Arrière'},
                correct = 1
            },
            {
                question = 'Quel côté du bateau est "tribord" ?',
                answers = {'Côté droit', 'Côté gauche', 'Avant', 'Arrière'},
                correct = 1
            },
            {
                question = 'De quelle couleur est le feu de navigation bâbord ?',
                answers = {'Rouge', 'Vert', 'Blanc', 'Bleu'},
                correct = 1
            },
            {
                question = 'De quelle couleur est le feu de navigation tribord ?',
                answers = {'Vert', 'Rouge', 'Blanc', 'Jaune'},
                correct = 1
            },
            {
                question = 'Que vérifier avant de démarrer le moteur ?',
                answers = {'Carburant, huile et équipement de sécurité', 'Démarrer et partir', 'Seulement le carburant', 'Rien de spécial'},
                correct = 1
            },
            {
                question = 'Quelle est la distance minimale de sécurité des nageurs ?',
                answers = {'50 mètres', '10 mètres', '5 mètres', 'Pas de minimum'},
                correct = 1
            },
            {
                question = 'Qui a la priorité - voilier ou bateau à moteur ?',
                answers = {'Voilier', 'Bateau à moteur', 'Le plus grand navire', 'Le plus rapide'},
                correct = 1
            },
            {
                question = 'Que faire en cas d\'homme à la mer ?',
                answers = {'Lancer un dispositif de flottaison, marquer la position, faire demi-tour', 'Continuer', 'Appeler la police seulement', 'Ignorer'},
                correct = 1
            },
            {
                question = 'Quel équipement de sécurité est requis sur un bateau ?',
                answers = {'Gilets de sauvetage pour tous les passagers', 'Seulement pour le capitaine', 'Seulement en urgence', 'Non requis'},
                correct = 1
            },
            {
                question = 'Que signifie un coup de corne prolongé ?',
                answers = {'Signal d\'avertissement', 'Tourne à gauche', 'Tourne à droite', 'S\'arrête'},
                correct = 1
            },
            {
                question = 'Quelle est la limite de vitesse dans les ports/marinas ?',
                answers = {'Sans vagues / vitesse lente', 'Pleine vitesse autorisée', '50 nœuds', 'Pas de limite'},
                correct = 1
            },
            {
                question = 'Quelle est la limite d\'alcool pour les navigateurs ?',
                answers = {'0,05 promille ou moins selon la région', '0,10 promille', '0,20 promille', 'Pas de limite'},
                correct = 1
            }
        }
    }
}
