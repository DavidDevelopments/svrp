Locales = Locales or {}

Locales['pt'] = {
    -- NPC & Blip
    npc_label = 'Escola de Condução',
    npc_interact = 'Escola de Condução',
    press_e_to_interact = '[E] Escola de Condução',

    -- Notifications
    not_enough_money = 'Dinheiro insuficiente! Necessário: $%s',
    exam_paid = '$%s pago. Iniciando exame...',
    exam_cancelled = 'Exame de condução cancelado. $%s reembolsado.',
    theory_passed = 'Parabéns! Passou no exame teórico. Agora pode fazer o exame prático.',
    theory_failed = 'Reprovou no exame. Sua pontuação: %s%%. $%s reembolsado.',
    theory_failed_no_refund = 'Reprovou no exame. Sua pontuação: %s%%. Mínimo necessário: %s%%.',
    practical_passed = 'Parabéns! Passou no exame prático! Sua carta foi emitida.',
    practical_failed = 'Reprovou no exame prático. Pode tentar novamente.',
    invalid_license_type = 'Tipo de carta inválido!',
    theory_required = 'Primeiro deve passar no exame teórico!',
    no_practical_config = 'Configurações do exame prático não encontradas!',
    cant_exit_vehicle = 'Não pode sair do veículo durante o exame prático!',

    -- Practical Exam Messages
    practical_started = 'Exame prático iniciado! Vá aos pontos de controle. Limite de velocidade: %s km/h',
    checkpoint_completed = 'Ponto de controle %s concluído!',
    speed_limit_exceeded = 'Limite de velocidade excedido! Pontos de penalização: %s/%s',
    speed_limit_increased = 'Limite de velocidade aumentado para %s km/h!',
    vehicle_damaged = 'Veículo danificado! +1 Ponto de penalização',
    max_penalty_reached = 'Pontos de penalização máximos atingidos! Exame cancelado.',
    time_left_1min = 'Último minuto restante!',
    time_left_30sec = 'Últimos 30 segundos restantes!',
    time_left_10sec = 'Últimos 10 segundos restantes!',
    time_expired = 'Tempo esgotado! Exame cancelado.',
    too_far_from_checkpoint = 'Foi muito longe do ponto de controle! Exame cancelado.',
    vehicle_destroyed = 'Veículo destruído! Exame cancelado.',
    practical_passed_msg = 'Parabéns! Passou no exame prático!',
    practical_failed_msg = 'Exame cancelado! Pontos de penalização máximos atingidos.',

    -- Animation Messages
    pedestrian_warning = 'Cuidado com a passadeira!',
    traffic_light_warning = 'Observe os semáforos! Pare no vermelho!',
    traffic_light_info = 'Preste atenção aos semáforos!',
    animal_warning = 'Atenção! Pode haver cães ou outros animais na estrada!',
    animal_info = 'Cuidado com animais na estrada!',
    check_left = 'Verifique à esquerda antes de entrar na estrada!',
    check_right = 'Verifique à direita!',
    check_left_again = 'Verifique à esquerda novamente!',
    check_safe = 'Seguro, pode entrar na estrada!',
    check_reminder = 'Não se esqueça de verificar esquerda e direita ao entrar na estrada!',

    -- UI Text
    ui_start_theory = 'Iniciar Teoria',
    ui_driver_exam = 'EXAME DE CONDUÇÃO',
    ui_need_theory = 'PARA FAZER O EXAME',
    ui_complete_theory = 'PRECISARÁ COMPLETAR A TEORIA',
    ui_info = 'INFO',
    ui_one_answer = 'Apenas uma resposta está correta.',
    ui_question = 'Pergunta #%s',
    ui_incomplete = 'Incompleto!',
    ui_answer_all = 'Por favor responda todas as perguntas antes de submeter.',
    ui_theory_info = 'TEORIA',
    ui_study_questions = 'Estude as perguntas e respostas corretas abaixo.',

    -- License Types
    license_car = 'Carro',
    license_motorcycle = 'Motocicleta',
    license_truck = 'Camião',
    license_helicopter = 'Helicóptero',
    license_plane = 'Avião',
    license_boat = 'Barco',

    -- Main UI
    ui_driving_school = 'ESCOLA DE',
    ui_school = 'CONDUÇÃO',
    ui_description = 'Obtenha a sua carta de condução e conduza com segurança.',
    ui_submit_exam = 'SUBMETER EXAME',
    ui_close = 'FECHAR',

    -- License Cards
    ui_car_title = 'CARRO',
    ui_motorcycle_title = 'MOTOCICLETA',
    ui_truck_title = 'CAMIÃO',
    ui_helicopter_title = 'HELICÓPTERO',
    ui_plane_title = 'AVIÃO',
    ui_boat_title = 'BARCO',

    -- Practical HUD
    ui_chance = 'Chance',
    ui_time = 'TEMPO',
    ui_checkpoint = 'PONTO DE CONTROLE',
    ui_penalty = 'Penalização',
    ui_max_speed = 'VELOCIDADE MÁX',
    ui_practical_exam = 'EXAME PRÁTICO',
    ui_complete_tasks = 'Complete todas as tarefas abaixo para passar no exame prático.',

    -- Results
    ui_passed = 'APROVADO',
    ui_failed = 'REPROVADO',
    ui_your_score = 'Sua pontuação:',
    ui_passed_desc = 'Parabéns! Completou o exame com sucesso.',
    ui_failed_desc = 'Não passou no exame. Por favor, tente novamente.',

    -- Console Messages
    console_license_given = '[Escola de Condução] %s - Carta %s emitida',

    -- Web UI
    Web = {
        web_driving = 'ESCOLA DE',
        web_school = 'CONDUÇÃO',
        web_description = 'Obtenha a sua carta de condução e conduza com segurança. Complete o exame teórico e o teste de condução prático para obter a sua carta.',
        web_submit_exam = 'SUBMETER EXAME',
        web_chance = 'Chance',
        web_time = 'TEMPO',
        web_checkpoint = 'PONTO DE CONTROLE',
        web_penalty = 'Penalização',
        web_max_speed = 'VELOCIDADE MÁX',
        web_practical_exam = 'EXAME PRÁTICO',
        web_complete_tasks = 'Complete todas as tarefas abaixo para passar no exame prático.',
        web_passed = 'APROVADO',
        web_failed = 'REPROVADO',
        web_your_score = 'Sua pontuação:',
        web_passed_desc = 'Parabéns! Completou o exame com sucesso.',
        web_failed_desc = 'Não passou no exame. Por favor, tente novamente.',
        web_close = 'FECHAR',
        web_car_title = 'CARRO',
        web_car_desc = 'Carta de condução padrão para veículos de passageiros e camiões ligeiros.',
        web_motorcycle_title = 'MOTOCICLETA',
        web_motorcycle_desc = 'Carta necessária para operar motocicletas e veículos de duas rodas.',
        web_truck_title = 'CAMIÃO',
        web_truck_desc = 'Carta de veículos pesados para camiões, reboques e transporte comercial.',
        web_helicopter_title = 'HELICÓPTERO',
        web_helicopter_desc = 'Licença de piloto de helicóptero para operar aeronaves de asa rotativa.',
        web_plane_title = 'AVIÃO',
        web_plane_desc = 'Licença de piloto privado para operar aeronaves de asa fixa.',
        web_boat_title = 'BARCO',
        web_boat_desc = 'Carta de barco para operar embarcações e navios marítimos.',
        web_start_theory = 'Iniciar Teoria',
        web_theory_passed = 'Teoria Aprovada',
        web_need_theory = 'PARA FAZER O EXAME',
        web_complete_theory = 'PRECISARÁ COMPLETAR A TEORIA',
        web_driver_exam = 'EXAME DE CONDUÇÃO',
        web_already_passed = 'JÁ APROVADO',
        web_license_obtained = 'Já obteve esta carta.',
        web_license_complete = 'CARTA COMPLETA',
        web_info = 'INFO:',
        web_one_answer = 'Apenas uma resposta está correta.',
        web_question = 'Pergunta #%s:',
        web_start_engine = 'Ligar o motor',
        web_reach_checkpoint = 'Alcançar o checkpoint %s/%s'
    },

    -- Questions
    Questions = {
        moto = {
            {
                question = 'Que equipamento de proteção é obrigatório ao andar de motocicleta?',
                answers = {'Capacete, luvas, botas', 'Apenas capacete', 'Capacete e casaco', 'Nenhum obrigatório'},
                correct = 1
            },
            {
                question = 'Pode circular entre filas com uma motocicleta?',
                answers = {'Não, é proibido', 'Sim, se o trânsito estiver congestionado', 'Apenas em emergências', 'Sim, sempre'},
                correct = 1
            },
            {
                question = 'Que regras seguir ao estacionar uma motocicleta?',
                answers = {'Estacionar verticalmente, não danificar o passeio', 'Pode estacionar horizontalmente', 'Pode estacionar em qualquer lugar', 'Não pode estacionar'},
                correct = 1
            },
            {
                question = 'Que luzes usar ao andar à noite?',
                answers = {'Os máximos devem estar ligados', 'Os médios são suficientes', 'Apenas luzes traseiras', 'As luzes podem estar desligadas'},
                correct = 1
            },
            {
                question = 'Com que frequência verificar a pressão dos pneus da motocicleta?',
                answers = {'Antes de cada uso', 'Uma vez por semana', 'Uma vez por mês', 'Uma vez por ano'},
                correct = 1
            },
            {
                question = 'Qual é o limite de velocidade em autoestradas para motocicletas?',
                answers = {'120 km/h', '130 km/h', '140 km/h', '150 km/h'},
                correct = 1
            },
            {
                question = 'Qual é a idade mínima para transportar um passageiro?',
                answers = {'12 anos', '14 anos', '16 anos', '18 anos'},
                correct = 1
            },
            {
                question = 'Que técnica usar ao travar?',
                answers = {'Travão dianteiro 70%, travão traseiro 30%', 'Apenas travão dianteiro', 'Apenas travão traseiro', 'Travão motor'},
                correct = 1
            },
            {
                question = 'O que fazer ao fazer uma curva?',
                answers = {'Inclinar o corpo para dentro, reduzir velocidade', 'Continuar a velocidade normal', 'Ir mais rápido', 'Não importa'},
                correct = 1
            },
            {
                question = 'Qual é o limite de álcool ao andar de motocicleta?',
                answers = {'0,00 por mil (completamente proibido)', '0,05 por mil', '0,10 por mil', '0,20 por mil'},
                correct = 1
            },
            {
                question = 'Que distância manter em tempo chuvoso?',
                answers = {'O dobro da distância normal', 'A distância normal é suficiente', 'Pode seguir de perto', 'Não importa'},
                correct = 1
            },
            {
                question = 'Quando ligar as luzes de emergência?',
                answers = {'Em emergências e condução lenta', 'Devem estar sempre ligadas', 'Nunca devem estar ligadas', 'Apenas à noite'},
                correct = 1
            }
        },

        car = {
            {
                question = 'Qual é o limite de velocidade na cidade?',
                answers = {'50 km/h', '60 km/h', '70 km/h', '80 km/h'},
                correct = 1
            },
            {
                question = 'O que fazer no semáforo vermelho?',
                answers = {'Parar', 'Abrandar', 'Continuar', 'Virar à esquerda'},
                correct = 1
            },
            {
                question = 'O uso do cinto de segurança é obrigatório?',
                answers = {'Sim, para o condutor e todos os passageiros', 'Apenas para o condutor', 'Apenas para os bancos da frente', 'Não'},
                correct = 1
            },
            {
                question = 'Qual é o limite de velocidade em autoestradas?',
                answers = {'120 km/h', '130 km/h', '140 km/h', '150 km/h'},
                correct = 1
            },
            {
                question = 'Qual é o limite de álcool ao conduzir?',
                answers = {'0,05 por mil', '0,00 por mil', '0,10 por mil', '0,20 por mil'},
                correct = 1
            },
            {
                question = 'Pode deixar o motor a trabalhar quando estacionado?',
                answers = {'Não, causa poluição', 'Sim, por pouco tempo', 'Apenas no inverno', 'Não importa'},
                correct = 1
            },
            {
                question = 'Qual é a distância mínima das esquinas para estacionar?',
                answers = {'5 metros', '3 metros', '1 metro', 'Não importa'},
                correct = 1
            },
            {
                question = 'É proibido usar o telemóvel enquanto conduz?',
                answers = {'Sim, absolutamente proibido', 'Apenas com auriculares permitido', 'Apenas quando parado', 'Não, é permitido'},
                correct = 1
            },
            {
                question = 'Por que faixa se deve ultrapassar?',
                answers = {'Ultrapassar pela faixa esquerda', 'Ultrapassar pela faixa direita', 'Por ambas as faixas', 'Não importa'},
                correct = 1
            },
            {
                question = 'Que sinal usar ao virar à direita?',
                answers = {'Pisca direito', 'Pisca esquerdo', 'Luzes de emergência', 'Não é necessário sinal'},
                correct = 1
            },
            {
                question = 'Até que idade é obrigatória a cadeirinha infantil?',
                answers = {'Até 12 anos ou 135 cm de altura', 'Até 6 anos', 'Até 10 anos', 'Não é obrigatório'},
                correct = 1
            },
            {
                question = 'Qual é a profundidade mínima do piso do pneu?',
                answers = {'1,6 mm', '2,0 mm', '3,0 mm', 'Não importa'},
                correct = 1
            }
        },

        truck = {
            {
                question = 'Qual é o limite de velocidade na cidade para camiões?',
                answers = {'50 km/h', '60 km/h', '70 km/h', '80 km/h'},
                correct = 1
            },
            {
                question = 'O que fazer no semáforo vermelho?',
                answers = {'Parar', 'Abrandar', 'Continuar', 'Virar à esquerda'},
                correct = 1
            },
            {
                question = 'O uso do cinto de segurança é obrigatório num camião?',
                answers = {'Sim, para o condutor e todos os passageiros', 'Apenas para o condutor', 'Apenas para os bancos da frente', 'Não'},
                correct = 1
            },
            {
                question = 'Qual é o limite de velocidade em autoestradas para camiões?',
                answers = {'90 km/h', '80 km/h', '100 km/h', '110 km/h'},
                correct = 1
            },
            {
                question = 'Qual é o limite de álcool ao conduzir um camião?',
                answers = {'0,00 por mil (Veículo comercial)', '0,05 por mil', '0,10 por mil', '0,20 por mil'},
                correct = 1
            },
            {
                question = 'Pode deixar o motor a trabalhar quando estacionado?',
                answers = {'Não, causa poluição', 'Sim, por pouco tempo', 'Apenas no inverno', 'Não importa'},
                correct = 1
            },
            {
                question = 'Deve vigiar os ângulos mortos ao manobrar?',
                answers = {'Sim, muito importante', 'Não, não é necessário', 'Apenas à noite', 'Não importa'},
                correct = 1
            },
            {
                question = 'É proibido usar o telemóvel enquanto conduz?',
                answers = {'Sim, absolutamente proibido', 'Apenas com auriculares permitido', 'Apenas quando parado', 'Não, é permitido'},
                correct = 1
            },
            {
                question = 'O que fazer ao descer uma descida?',
                answers = {'Usar mudança baixa', 'Pôr em ponto morto', 'Desligar o motor', 'Acelerar'},
                correct = 1
            },
            {
                question = 'Para onde deve o camião balançar ao virar à direita?',
                answers = {'Balançar para a esquerda para curva ampla', 'Balançar para a direita para curva apertada', 'Virar diretamente', 'Não importa'},
                correct = 1
            },
            {
                question = 'Qual é o propósito do tacógrafo?',
                answers = {'Regista tempos de condução e descanso', 'Mostra a velocidade', 'Mede o combustível', 'Toca rádio'},
                correct = 1
            },
            {
                question = 'Qual é a profundidade mínima do piso do pneu para camiões?',
                answers = {'1,6 mm', '2,0 mm', '3,0 mm', 'Não importa'},
                correct = 1
            }
        },

        helicopter = {
            {
                question = 'Qual é a altitude mínima segura sobre áreas povoadas?',
                answers = {'500 pés', '300 pés', '1000 pés', '100 pés'},
                correct = 1
            },
            {
                question = 'O que verificar antes de ligar o motor do helicóptero?',
                answers = {'Área do rotor livre, nível de combustível, comandos', 'Apenas nível de combustível', 'Apenas área do rotor', 'Nada especial'},
                correct = 1
            },
            {
                question = 'O que é autorrotação em helicópteros?',
                answers = {'Aterragem de emergência sem potência do motor', 'Modo de voo normal', 'Procedimento de descolagem', 'Modo de estacionamento'},
                correct = 1
            },
            {
                question = 'O que faz o helicóptero rodar sem ação do piloto?',
                answers = {'Efeito de torque do rotor principal', 'Apenas o vento', 'Distribuição de peso', 'Consumo de combustível'},
                correct = 1
            },
            {
                question = 'Qual é o propósito do rotor de cauda?',
                answers = {'Contrariar o torque do rotor principal', 'Aumentar a velocidade', 'Travão de emergência', 'Eficiência de combustível'},
                correct = 1
            },
            {
                question = 'Que condição meteorológica é mais perigosa para helicópteros?',
                answers = {'Ventos fortes e rajadas', 'Chuva ligeira', 'Tempo ensolarado', 'Temperatura fria'},
                correct = 1
            },
            {
                question = 'O que significa VNE em aviação?',
                answers = {'Velocidade Nunca Exceder', 'Motor Muito Normal', 'Equipamento de Navegação Visual', 'Entrada de Navegação Vertical'},
                correct = 1
            },
            {
                question = 'O que fazer se o motor falhar durante o voo pairado?',
                answers = {'Baixar o coletivo, realizar autorrotação', 'Puxar o coletivo para cima', 'Desligar todos os sistemas', 'Saltar'},
                correct = 1
            },
            {
                question = 'Qual é o ângulo de aproximação correto para aterragem?',
                answers = {'Ângulo de aproximação suave', 'Descida vertical', 'Ângulo muito íngreme', 'O ângulo não importa'},
                correct = 1
            },
            {
                question = 'Que documentos devem estar a bordo durante o voo?',
                answers = {'Licença de piloto, registo da aeronave, certificado de aeronavegabilidade', 'Apenas licença de piloto', 'Apenas registo', 'Não são necessários documentos'},
                correct = 1
            },
            {
                question = 'O que é o efeito solo em voo de helicóptero?',
                answers = {'Maior sustentação perto do solo', 'Menor sustentação perto do solo', 'Sem efeito perto do solo', 'Impulso do motor perto do solo'},
                correct = 1
            },
            {
                question = 'Qual é o limite de álcool para pilotos de helicóptero?',
                answers = {'0,00 por mil (completamente proibido)', '0,05 por mil', '0,02 por mil', '0,08 por mil'},
                correct = 1
            }
        },

        plane = {
            {
                question = 'Qual é o propósito dos ailerons num avião?',
                answers = {'Controlar o movimento de rolamento', 'Controlar o picado', 'Controlar a guinada', 'Aumentar a velocidade'},
                correct = 1
            },
            {
                question = 'O que mede o altímetro?',
                answers = {'Altitude acima do nível do mar', 'Velocidade', 'Direção', 'Nível de combustível'},
                correct = 1
            },
            {
                question = 'O que é uma perda de sustentação em aviação?',
                answers = {'Perda de sustentação devido a alto ângulo de ataque', 'Falha do motor', 'Procedimento de aterragem', 'Voo normal'},
                correct = 1
            },
            {
                question = 'Qual é a visibilidade mínima para voo VFR?',
                answers = {'3 milhas terrestres', '1 milha terrestre', '5 milhas terrestres', 'Sem mínimo'},
                correct = 1
            },
            {
                question = 'O que fazem os flaps durante a aterragem?',
                answers = {'Aumentam sustentação e arrasto para aterragem mais lenta', 'Aumentam a velocidade', 'Viram o avião', 'Nada'},
                correct = 1
            },
            {
                question = 'Qual é o propósito do leme?',
                answers = {'Controlar o movimento de guinada', 'Controlar o rolamento', 'Controlar o picado', 'Controlar a velocidade'},
                correct = 1
            },
            {
                question = 'O que verificar durante a inspeção pré-voo?',
                answers = {'Combustível, óleo, superfícies de controlo, pneus', 'Apenas combustível', 'Apenas motor', 'Nada especial'},
                correct = 1
            },
            {
                question = 'O que é ATIS?',
                answers = {'Serviço de Informação Terminal Automática', 'Sistema de Informação de Tráfego Aéreo', 'Informação Técnica de Aeronaves', 'Informação de Treino de Aviação'},
                correct = 1
            },
            {
                question = 'Qual é a altitude do padrão de tráfego?',
                answers = {'1000 pés AGL', '500 pés AGL', '2000 pés AGL', '5000 pés AGL'},
                correct = 1
            },
            {
                question = 'O que significa o código transponder 7700?',
                answers = {'Emergência', 'Falha de rádio', 'Sequestro', 'Operação normal'},
                correct = 1
            },
            {
                question = 'Qual é a ação correta ao experimentar falha do motor?',
                answers = {'Manter velocidade ótima de planeio, encontrar local de aterragem', 'Entrar em pânico e abandonar o avião', 'Ignorar e continuar', 'Potência máxima'},
                correct = 1
            },
            {
                question = 'Qual é o limite de álcool para pilotos?',
                answers = {'0,00 por mil e 8 horas da garrafa ao acelerador', '0,05 por mil', '0,02 por mil', 'Sem limite'},
                correct = 1
            }
        },

        boat = {
            {
                question = 'Que lado do barco é "bombordo"?',
                answers = {'Lado esquerdo', 'Lado direito', 'Proa', 'Popa'},
                correct = 1
            },
            {
                question = 'Que lado do barco é "estibordo"?',
                answers = {'Lado direito', 'Lado esquerdo', 'Proa', 'Popa'},
                correct = 1
            },
            {
                question = 'De que cor é a luz de navegação de bombordo?',
                answers = {'Vermelho', 'Verde', 'Branco', 'Azul'},
                correct = 1
            },
            {
                question = 'De que cor é a luz de navegação de estibordo?',
                answers = {'Verde', 'Vermelho', 'Branco', 'Amarelo'},
                correct = 1
            },
            {
                question = 'O que verificar antes de ligar o motor?',
                answers = {'Combustível, óleo e equipamento de segurança', 'Apenas ligar e ir', 'Apenas verificar combustível', 'Nada especial'},
                correct = 1
            },
            {
                question = 'Qual é a distância mínima segura dos nadadores?',
                answers = {'50 metros', '10 metros', '5 metros', 'Sem mínimo'},
                correct = 1
            },
            {
                question = 'Quem tem prioridade de passagem - veleiro ou barco a motor?',
                answers = {'Veleiro', 'Barco a motor', 'Embarcação maior', 'Embarcação mais rápida'},
                correct = 1
            },
            {
                question = 'O que fazer em caso de homem ao mar?',
                answers = {'Lançar dispositivo de flutuação, marcar posição, dar a volta', 'Continuar', 'Apenas chamar a polícia', 'Ignorar'},
                correct = 1
            },
            {
                question = 'Que equipamento de segurança é necessário num barco?',
                answers = {'Coletes salva-vidas para todos os passageiros', 'Apenas para o capitão', 'Apenas em emergências', 'Não necessário'},
                correct = 1
            },
            {
                question = 'O que significa um toque prolongado de buzina?',
                answers = {'Sinal de aviso', 'Virando à esquerda', 'Virando à direita', 'Parando'},
                correct = 1
            },
            {
                question = 'Qual é o limite de velocidade em áreas de porto/marina?',
                answers = {'Sem ondas / velocidade lenta', 'Velocidade máxima permitida', '50 nós', 'Sem limite'},
                correct = 1
            },
            {
                question = 'Qual é o limite de álcool para operadores de barcos?',
                answers = {'0,05 por mil ou menos dependendo da região', '0,10 por mil', '0,20 por mil', 'Sem limite'},
                correct = 1
            }
        }
    }
}
