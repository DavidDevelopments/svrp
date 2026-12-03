Locales = Locales or {}

Locales['es'] = {
    -- NPC & Blip
    npc_label = 'Autoescuela',
    npc_interact = 'Autoescuela',
    press_e_to_interact = '[E] Autoescuela',

    -- Notifications
    not_enough_money = '¡No tienes suficiente dinero! Requerido: $%s',
    exam_paid = '$%s pagado. Iniciando examen...',
    exam_cancelled = 'Examen de conducir cancelado. $%s reembolsado.',
    theory_passed = '¡Felicidades! Has aprobado el examen teórico. Ahora puedes realizar el examen práctico.',
    theory_failed = 'Has suspendido el examen. Tu puntuación: %s%%. $%s reembolsado.',
    theory_failed_no_refund = 'Has suspendido el examen. Tu puntuación: %s%%. Se requiere al menos %s%%.',
    practical_passed = '¡Felicidades! ¡Has aprobado el examen práctico! Tu licencia ha sido emitida.',
    practical_failed = 'Has suspendido el examen práctico. Puedes intentarlo de nuevo.',
    invalid_license_type = '¡Tipo de licencia inválido!',
    theory_required = '¡Primero debes aprobar el examen teórico!',
    no_practical_config = '¡Configuración del examen práctico no encontrada!',
    cant_exit_vehicle = '¡No puedes salir del vehículo durante el examen práctico!',

    -- Practical Exam Messages
    practical_started = '¡Examen práctico iniciado! Ve a los puntos de control. Límite de velocidad: %s km/h',
    checkpoint_completed = '¡Punto de control %s completado!',
    speed_limit_exceeded = '¡Límite de velocidad excedido! Puntos de penalización: %s/%s',
    speed_limit_increased = '¡Límite de velocidad aumentado a %s km/h!',
    vehicle_damaged = '¡Vehículo dañado! +1 Punto de penalización',
    max_penalty_reached = '¡Puntos de penalización máximos alcanzados! Examen cancelado.',
    time_left_1min = '¡Último minuto restante!',
    time_left_30sec = '¡Últimos 30 segundos restantes!',
    time_left_10sec = '¡Últimos 10 segundos restantes!',
    time_expired = '¡Tiempo expirado! Examen cancelado.',
    too_far_from_checkpoint = '¡Te alejaste demasiado del punto de control! Examen cancelado.',
    vehicle_destroyed = '¡Vehículo destruido! Examen cancelado.',
    practical_passed_msg = '¡Felicidades! ¡Has aprobado el examen práctico!',
    practical_failed_msg = '¡Examen cancelado! Puntos de penalización máximos alcanzados.',

    -- Animation Messages
    pedestrian_warning = '¡Cuidado con el paso de peatones!',
    traffic_light_warning = '¡Observa los semáforos! ¡Detente en luz roja!',
    traffic_light_info = '¡Presta atención a los semáforos!',
    animal_warning = '¡Advertencia! ¡Puede haber perros u otros animales en la carretera!',
    animal_info = '¡Cuidado con los animales en la carretera!',
    check_left = '¡Mira a la izquierda antes de entrar a la carretera!',
    check_right = '¡Mira a la derecha!',
    check_left_again = '¡Mira a la izquierda de nuevo!',
    check_safe = '¡Seguro, puedes entrar a la carretera!',
    check_reminder = '¡No olvides mirar a izquierda y derecha al entrar a la carretera!',

    -- UI Text
    ui_start_theory = 'Iniciar Teoría',
    ui_driver_exam = 'EXAMEN DE CONDUCIR',
    ui_need_theory = 'PARA DAR EL EXAMEN',
    ui_complete_theory = 'NECESITARÁS COMPLETAR LA TEORÍA',
    ui_info = 'INFO',
    ui_one_answer = 'Solo una respuesta es correcta.',
    ui_question = 'Pregunta #%s',
    ui_incomplete = '¡Incompleto!',
    ui_answer_all = 'Por favor responde todas las preguntas antes de enviar.',
    ui_theory_info = 'TEORÍA',
    ui_study_questions = 'Estudia las preguntas y respuestas correctas a continuación.',

    -- License Types
    license_car = 'Coche',
    license_motorcycle = 'Motocicleta',
    license_truck = 'Camión',
    license_helicopter = 'Helicóptero',
    license_plane = 'Avión',
    license_boat = 'Barco',

    -- Main UI
    ui_driving_school = 'AUTO',
    ui_school = 'ESCUELA',
    ui_description = 'Obtén tu licencia de conducir y conduce con seguridad.',
    ui_submit_exam = 'ENVIAR EXAMEN',
    ui_close = 'CERRAR',

    -- License Cards
    ui_car_title = 'COCHE',
    ui_motorcycle_title = 'MOTOCICLETA',
    ui_truck_title = 'CAMIÓN',
    ui_helicopter_title = 'HELICÓPTERO',
    ui_plane_title = 'AVIÓN',
    ui_boat_title = 'BARCO',

    -- Practical HUD
    ui_chance = 'Oportunidad',
    ui_time = 'TIEMPO',
    ui_checkpoint = 'PUNTO DE CONTROL',
    ui_penalty = 'Penalización',
    ui_max_speed = 'VELOCIDAD MÁX',
    ui_practical_exam = 'EXAMEN PRÁCTICO',
    ui_complete_tasks = 'Completa todas las tareas a continuación para aprobar el examen práctico.',

    -- Results
    ui_passed = 'APROBADO',
    ui_failed = 'SUSPENDIDO',
    ui_your_score = 'Tu puntuación:',
    ui_passed_desc = 'Felicidades! Has completado el examen con éxito.',
    ui_failed_desc = 'No has aprobado el examen. Por favor, inténtalo de nuevo.',

    -- Console Messages
    console_license_given = '[Autoescuela] %s - Licencia %s emitida',

    -- Web UI
    Web = {
        web_driving = 'AUTO',
        web_school = 'ESCUELA',
        web_description = 'Obtén tu licencia de conducir y conduce con seguridad. Completa el examen teórico y la prueba de conducción práctica para obtener tu licencia.',
        web_submit_exam = 'ENVIAR EXAMEN',
        web_chance = 'Oportunidad',
        web_time = 'TIEMPO',
        web_checkpoint = 'PUNTO DE CONTROL',
        web_penalty = 'Penalización',
        web_max_speed = 'VELOCIDAD MÁX',
        web_practical_exam = 'EXAMEN PRÁCTICO',
        web_complete_tasks = 'Completa todas las tareas a continuación para aprobar el examen práctico.',
        web_passed = 'APROBADO',
        web_failed = 'SUSPENDIDO',
        web_your_score = 'Tu puntuación:',
        web_passed_desc = 'Felicidades! Has completado el examen con éxito.',
        web_failed_desc = 'No has aprobado el examen. Por favor, inténtalo de nuevo.',
        web_close = 'CERRAR',
        web_car_title = 'COCHE',
        web_car_desc = 'Licencia de conducir estándar para vehículos de pasajeros y camiones ligeros.',
        web_motorcycle_title = 'MOTOCICLETA',
        web_motorcycle_desc = 'Licencia requerida para operar motocicletas y vehículos de dos ruedas.',
        web_truck_title = 'CAMIÓN',
        web_truck_desc = 'Licencia de vehículos pesados para camiones, remolques y transporte comercial.',
        web_helicopter_title = 'HELICÓPTERO',
        web_helicopter_desc = 'Licencia de piloto de helicóptero para operar aeronaves de ala rotatoria.',
        web_plane_title = 'AVIÓN',
        web_plane_desc = 'Licencia de piloto privado para operar aeronaves de ala fija.',
        web_boat_title = 'BARCO',
        web_boat_desc = 'Licencia de barco para operar embarcaciones y navíos marítimos.',
        web_start_theory = 'Iniciar Teoría',
        web_theory_passed = 'Teoría Aprobada',
        web_need_theory = 'PARA DAR EL EXAMEN',
        web_complete_theory = 'NECESITARÁS COMPLETAR LA TEORÍA',
        web_driver_exam = 'EXAMEN DE CONDUCIR',
        web_already_passed = 'YA APROBADO',
        web_license_obtained = 'Ya has obtenido esta licencia.',
        web_license_complete = 'LICENCIA COMPLETA',
        web_info = 'INFO:',
        web_one_answer = 'Solo una respuesta es correcta.',
        web_question = 'Pregunta #%s:',
        web_start_engine = 'Arrancar el motor',
        web_reach_checkpoint = 'Llegar al checkpoint %s/%s'
    },

    -- Questions
    Questions = {
        moto = {
            {
                question = '¿Qué equipo de protección es obligatorio al conducir una motocicleta?',
                answers = {'Casco, guantes, botas', 'Solo casco', 'Casco y chaqueta', 'Ninguno requerido'},
                correct = 1
            },
            {
                question = '¿Se puede circular entre carriles con una motocicleta?',
                answers = {'No, está prohibido', 'Sí, si hay congestión', 'Solo en emergencias', 'Sí, siempre'},
                correct = 1
            },
            {
                question = '¿Qué reglas seguir al estacionar una motocicleta?',
                answers = {'Estacionar verticalmente, no dañar la acera', 'Puede estacionar horizontalmente', 'Puede estacionar en cualquier lugar', 'No puede estacionar'},
                correct = 1
            },
            {
                question = '¿Qué luces usar al conducir de noche?',
                answers = {'Las luces altas deben estar encendidas', 'Las luces bajas son suficientes', 'Solo luces traseras', 'Las luces pueden estar apagadas'},
                correct = 1
            },
            {
                question = '¿Con qué frecuencia revisar la presión de los neumáticos?',
                answers = {'Antes de cada uso', 'Una vez por semana', 'Una vez al mes', 'Una vez al año'},
                correct = 1
            },
            {
                question = '¿Cuál es el límite de velocidad en autopistas para motocicletas?',
                answers = {'120 km/h', '130 km/h', '140 km/h', '150 km/h'},
                correct = 1
            },
            {
                question = '¿Cuál es la edad mínima para llevar un pasajero?',
                answers = {'12 años', '14 años', '16 años', '18 años'},
                correct = 1
            },
            {
                question = '¿Qué técnica usar al frenar?',
                answers = {'Freno delantero 70%, freno trasero 30%', 'Solo freno delantero', 'Solo freno trasero', 'Freno de motor'},
                correct = 1
            },
            {
                question = '¿Qué hacer al tomar una curva?',
                answers = {'Inclinar el cuerpo hacia adentro, reducir velocidad', 'Continuar a velocidad normal', 'Ir más rápido', 'No importa'},
                correct = 1
            },
            {
                question = '¿Cuál es el límite de alcohol al conducir una motocicleta?',
                answers = {'0.00 por mil (completamente prohibido)', '0.05 por mil', '0.10 por mil', '0.20 por mil'},
                correct = 1
            },
            {
                question = '¿Qué distancia mantener en clima lluvioso?',
                answers = {'El doble de la distancia normal', 'La distancia normal es suficiente', 'Puede seguir de cerca', 'No importa'},
                correct = 1
            },
            {
                question = '¿Cuándo encender las luces de emergencia?',
                answers = {'En emergencias y conducción lenta', 'Siempre deben estar encendidas', 'Nunca deben estar encendidas', 'Solo de noche'},
                correct = 1
            }
        },

        car = {
            {
                question = '¿Cuál es el límite de velocidad en la ciudad?',
                answers = {'50 km/h', '60 km/h', '70 km/h', '80 km/h'},
                correct = 1
            },
            {
                question = '¿Qué hacer en un semáforo en rojo?',
                answers = {'Detenerse', 'Reducir velocidad', 'Continuar', 'Girar a la izquierda'},
                correct = 1
            },
            {
                question = '¿Es obligatorio usar el cinturón de seguridad?',
                answers = {'Sí, para el conductor y todos los pasajeros', 'Solo para el conductor', 'Solo para asientos delanteros', 'No'},
                correct = 1
            },
            {
                question = '¿Cuál es el límite de velocidad en autopistas?',
                answers = {'120 km/h', '130 km/h', '140 km/h', '150 km/h'},
                correct = 1
            },
            {
                question = '¿Cuál es el límite de alcohol al conducir?',
                answers = {'0.05 por mil', '0.00 por mil', '0.10 por mil', '0.20 por mil'},
                correct = 1
            },
            {
                question = '¿Se puede dejar el motor encendido al estacionar?',
                answers = {'No, causa contaminación', 'Sí, por poco tiempo', 'Solo en invierno', 'No importa'},
                correct = 1
            },
            {
                question = '¿Cuál es la distancia mínima de las esquinas al estacionar?',
                answers = {'5 metros', '3 metros', '1 metro', 'No importa'},
                correct = 1
            },
            {
                question = '¿Está prohibido usar el teléfono móvil mientras se conduce?',
                answers = {'Sí, absolutamente prohibido', 'Solo con auriculares permitido', 'Solo cuando está detenido', 'No, está permitido'},
                correct = 1
            },
            {
                question = '¿Desde qué carril se debe adelantar?',
                answers = {'Adelantar desde el carril izquierdo', 'Adelantar desde el carril derecho', 'Desde ambos carriles', 'No importa'},
                correct = 1
            },
            {
                question = '¿Qué señal usar al girar a la derecha?',
                answers = {'Señal derecha', 'Señal izquierda', 'Luces de emergencia', 'No se necesita señal'},
                correct = 1
            },
            {
                question = '¿Hasta qué edad es obligatorio el asiento infantil?',
                answers = {'Hasta 12 años o 135 cm de altura', 'Hasta 6 años', 'Hasta 10 años', 'No es obligatorio'},
                correct = 1
            },
            {
                question = '¿Cuál es la profundidad mínima del dibujo del neumático?',
                answers = {'1.6 mm', '2.0 mm', '3.0 mm', 'No importa'},
                correct = 1
            }
        },

        truck = {
            {
                question = '¿Cuál es el límite de velocidad en la ciudad para camiones?',
                answers = {'50 km/h', '60 km/h', '70 km/h', '80 km/h'},
                correct = 1
            },
            {
                question = '¿Qué hacer en un semáforo en rojo?',
                answers = {'Detenerse', 'Reducir velocidad', 'Continuar', 'Girar a la izquierda'},
                correct = 1
            },
            {
                question = '¿Es obligatorio usar el cinturón de seguridad en un camión?',
                answers = {'Sí, para el conductor y todos los pasajeros', 'Solo para el conductor', 'Solo para asientos delanteros', 'No'},
                correct = 1
            },
            {
                question = '¿Cuál es el límite de velocidad en autopistas para camiones?',
                answers = {'90 km/h', '80 km/h', '100 km/h', '110 km/h'},
                correct = 1
            },
            {
                question = '¿Cuál es el límite de alcohol al conducir un camión?',
                answers = {'0.00 por mil (Vehículo comercial)', '0.05 por mil', '0.10 por mil', '0.20 por mil'},
                correct = 1
            },
            {
                question = '¿Se puede dejar el motor encendido al estacionar?',
                answers = {'No, causa contaminación', 'Sí, por poco tiempo', 'Solo en invierno', 'No importa'},
                correct = 1
            },
            {
                question = '¿Se deben vigilar los puntos ciegos al maniobrar?',
                answers = {'Sí, muy importante', 'No, no es necesario', 'Solo de noche', 'No importa'},
                correct = 1
            },
            {
                question = '¿Está prohibido usar el teléfono móvil mientras se conduce?',
                answers = {'Sí, absolutamente prohibido', 'Solo con auriculares permitido', 'Solo cuando está detenido', 'No, está permitido'},
                correct = 1
            },
            {
                question = '¿Qué hacer al bajar una pendiente?',
                answers = {'Usar marcha baja', 'Poner en neutro', 'Apagar el motor', 'Acelerar'},
                correct = 1
            },
            {
                question = '¿Hacia dónde debe desplazarse el camión al girar a la derecha?',
                answers = {'Desplazarse a la izquierda para giro amplio', 'Desplazarse a la derecha para giro cerrado', 'Girar directamente', 'No importa'},
                correct = 1
            },
            {
                question = '¿Cuál es el propósito del tacógrafo?',
                answers = {'Registra tiempos de conducción y descanso', 'Muestra la velocidad', 'Mide el combustible', 'Reproduce la radio'},
                correct = 1
            },
            {
                question = '¿Cuál es la profundidad mínima del dibujo del neumático para camiones?',
                answers = {'1.6 mm', '2.0 mm', '3.0 mm', 'No importa'},
                correct = 1
            }
        },

        helicopter = {
            {
                question = '¿Cuál es la altitud mínima segura sobre áreas pobladas?',
                answers = {'500 pies', '300 pies', '1000 pies', '100 pies'},
                correct = 1
            },
            {
                question = '¿Qué verificar antes de arrancar el motor del helicóptero?',
                answers = {'Área del rotor despejada, nivel de combustible, controles', 'Solo nivel de combustible', 'Solo área del rotor', 'Nada especial'},
                correct = 1
            },
            {
                question = '¿Qué es la autorrotación en helicópteros?',
                answers = {'Aterrizaje de emergencia sin potencia del motor', 'Modo de vuelo normal', 'Procedimiento de despegue', 'Modo de estacionamiento'},
                correct = 1
            },
            {
                question = '¿Qué causa que el helicóptero gire sin acción del piloto?',
                answers = {'Efecto de par del rotor principal', 'Solo el viento', 'Distribución de peso', 'Consumo de combustible'},
                correct = 1
            },
            {
                question = '¿Cuál es el propósito del rotor de cola?',
                answers = {'Contrarrestar el par del rotor principal', 'Aumentar la velocidad', 'Freno de emergencia', 'Eficiencia de combustible'},
                correct = 1
            },
            {
                question = '¿Qué condición climática es más peligrosa para helicópteros?',
                answers = {'Vientos fuertes y ráfagas', 'Lluvia ligera', 'Clima soleado', 'Temperatura fría'},
                correct = 1
            },
            {
                question = '¿Qué significa VNE en aviación?',
                answers = {'Velocidad Nunca Exceder', 'Motor Muy Normal', 'Equipo de Navegación Visual', 'Entrada de Navegación Vertical'},
                correct = 1
            },
            {
                question = '¿Qué hacer si el motor falla durante el vuelo estacionario?',
                answers = {'Bajar el colectivo, realizar autorrotación', 'Subir el colectivo', 'Apagar todos los sistemas', 'Saltar'},
                correct = 1
            },
            {
                question = '¿Cuál es el ángulo de aproximación correcto para el aterrizaje?',
                answers = {'Ángulo de aproximación suave', 'Descenso vertical', 'Ángulo muy pronunciado', 'El ángulo no importa'},
                correct = 1
            },
            {
                question = '¿Qué documentos deben estar a bordo durante el vuelo?',
                answers = {'Licencia de piloto, registro de aeronave, certificado de aeronavegabilidad', 'Solo licencia de piloto', 'Solo registro', 'No se necesitan documentos'},
                correct = 1
            },
            {
                question = '¿Qué es el efecto suelo en vuelo de helicóptero?',
                answers = {'Mayor sustentación cerca del suelo', 'Menor sustentación cerca del suelo', 'Sin efecto cerca del suelo', 'Impulso del motor cerca del suelo'},
                correct = 1
            },
            {
                question = '¿Cuál es el límite de alcohol para pilotos de helicóptero?',
                answers = {'0.00 por mil (completamente prohibido)', '0.05 por mil', '0.02 por mil', '0.08 por mil'},
                correct = 1
            }
        },

        plane = {
            {
                question = '¿Cuál es el propósito de los alerones en un avión?',
                answers = {'Controlar el movimiento de alabeo', 'Controlar el cabeceo', 'Controlar la guiñada', 'Aumentar la velocidad'},
                correct = 1
            },
            {
                question = '¿Qué mide el altímetro?',
                answers = {'Altitud sobre el nivel del mar', 'Velocidad', 'Dirección', 'Nivel de combustible'},
                correct = 1
            },
            {
                question = '¿Qué es una pérdida de sustentación en aviación?',
                answers = {'Pérdida de sustentación debido a alto ángulo de ataque', 'Falla del motor', 'Procedimiento de aterrizaje', 'Vuelo normal'},
                correct = 1
            },
            {
                question = '¿Cuál es la visibilidad mínima para vuelo VFR?',
                answers = {'3 millas terrestres', '1 milla terrestre', '5 millas terrestres', 'Sin mínimo'},
                correct = 1
            },
            {
                question = '¿Qué hacen los flaps durante el aterrizaje?',
                answers = {'Aumentan sustentación y resistencia para aterrizaje más lento', 'Aumentan la velocidad', 'Giran el avión', 'Nada'},
                correct = 1
            },
            {
                question = '¿Cuál es el propósito del timón?',
                answers = {'Controlar el movimiento de guiñada', 'Controlar el alabeo', 'Controlar el cabeceo', 'Controlar la velocidad'},
                correct = 1
            },
            {
                question = '¿Qué verificar durante la inspección previa al vuelo?',
                answers = {'Combustible, aceite, superficies de control, neumáticos', 'Solo combustible', 'Solo motor', 'Nada especial'},
                correct = 1
            },
            {
                question = '¿Qué es ATIS?',
                answers = {'Servicio de Información Terminal Automática', 'Sistema de Información de Tráfico Aéreo', 'Información Técnica de Aeronaves', 'Información de Entrenamiento de Aviación'},
                correct = 1
            },
            {
                question = '¿Cuál es la altitud del patrón de tráfico?',
                answers = {'1000 pies AGL', '500 pies AGL', '2000 pies AGL', '5000 pies AGL'},
                correct = 1
            },
            {
                question = '¿Qué significa el código transponder 7700?',
                answers = {'Emergencia', 'Falla de radio', 'Secuestro', 'Operación normal'},
                correct = 1
            },
            {
                question = '¿Cuál es la acción correcta al experimentar falla del motor?',
                answers = {'Mantener velocidad óptima de planeo, buscar lugar de aterrizaje', 'Entrar en pánico y abandonar el avión', 'Ignorar y continuar', 'Máxima potencia'},
                correct = 1
            },
            {
                question = '¿Cuál es el límite de alcohol para pilotos?',
                answers = {'0.00 por mil y 8 horas de botella al acelerador', '0.05 por mil', '0.02 por mil', 'Sin límite'},
                correct = 1
            }
        },

        boat = {
            {
                question = '¿Qué lado del barco es "babor"?',
                answers = {'Lado izquierdo', 'Lado derecho', 'Proa', 'Popa'},
                correct = 1
            },
            {
                question = '¿Qué lado del barco es "estribor"?',
                answers = {'Lado derecho', 'Lado izquierdo', 'Proa', 'Popa'},
                correct = 1
            },
            {
                question = '¿De qué color es la luz de navegación de babor?',
                answers = {'Rojo', 'Verde', 'Blanco', 'Azul'},
                correct = 1
            },
            {
                question = '¿De qué color es la luz de navegación de estribor?',
                answers = {'Verde', 'Rojo', 'Blanco', 'Amarillo'},
                correct = 1
            },
            {
                question = '¿Qué verificar antes de arrancar el motor?',
                answers = {'Combustible, aceite y equipo de seguridad', 'Solo arrancar e ir', 'Solo verificar combustible', 'Nada especial'},
                correct = 1
            },
            {
                question = '¿Cuál es la distancia mínima segura de los nadadores?',
                answers = {'50 metros', '10 metros', '5 metros', 'Sin mínimo'},
                correct = 1
            },
            {
                question = '¿Quién tiene preferencia de paso - velero o barco a motor?',
                answers = {'Velero', 'Barco a motor', 'Embarcación más grande', 'Embarcación más rápida'},
                correct = 1
            },
            {
                question = '¿Qué hacer en caso de hombre al agua?',
                answers = {'Lanzar dispositivo de flotación, marcar posición, dar la vuelta', 'Seguir adelante', 'Solo llamar a la policía', 'Ignorar'},
                correct = 1
            },
            {
                question = '¿Qué equipo de seguridad se requiere en un barco?',
                answers = {'Chalecos salvavidas para todos los pasajeros', 'Solo para el capitán', 'Solo en emergencias', 'No requerido'},
                correct = 1
            },
            {
                question = '¿Qué significa un toque prolongado de bocina?',
                answers = {'Señal de advertencia', 'Girando a la izquierda', 'Girando a la derecha', 'Deteniéndose'},
                correct = 1
            },
            {
                question = '¿Cuál es el límite de velocidad en áreas de puerto/marina?',
                answers = {'Sin olas / velocidad lenta', 'Velocidad máxima permitida', '50 nudos', 'Sin límite'},
                correct = 1
            },
            {
                question = '¿Cuál es el límite de alcohol para operadores de barcos?',
                answers = {'0.05 por mil o menos dependiendo de la región', '0.10 por mil', '0.20 por mil', 'Sin límite'},
                correct = 1
            }
        }
    }
}
