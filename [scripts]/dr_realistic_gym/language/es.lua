--       _                           _   _             _                   _             _                
--   ___| | ___  __ _ _ __   ___  __| | | |__  _   _  | |__  _ __ __ _  __| |_   _   ___| |_ ___ _ __     
--  / __| |/ _ \/ _` | '_ \ / _ \/ _` | | '_ \| | | | | '_ \| '__/ _` |/ _` | | | | / __| __/ _ \ '_ \    
-- | (__| |  __/ (_| | | | |  __/ (_| | | |_) | |_| | | |_) | | | (_| | (_| | |_| | \__ \ ||  __/ | | |   
--  \___|_|\___|\__,_|_| |_|\___|\__,_| |_.__/ \__, | |_.__/|_|  \__,_|\__,_|\__, | |___/\__\___|_| |_|   
--  / _(_)_  _____  __| | | |__  _   _  | |__  |___/ ___(_)_ __ ___   | |__  |___/_ __ _ __ ___ _ __ __ _ 
-- | |_| \ \/ / _ \/ _` | | '_ \| | | | | '_ \ / _` |_  / | '_ ` _ \  | '_ \ / _ \ '__| '__/ _ \ '__/ _` |
-- |  _| |>  <  __/ (_| | | |_) | |_| | | | | | (_| |/ /| | | | | | | | | | |  __/ |  | | |  __/ | | (_| |
-- |_| |_/_/\_\___|\__,_| |_.__/ \__, | |_| |_|\__,_/___|_|_| |_| |_| |_| |_|\___|_|  |_|  \___|_|  \__,_|
--                               |___/
--   

-- ------------------------------------------------------------------------------------------------
-- ESPAÑOL
--
-- Un archivo por idioma, y todos ellos tienen las mismas claves. Este es al que recurre el recurso:
-- una clave que falte en otro idioma se lee de aquí en vez de quedarse en blanco, así que una
-- traducción que va con retraso sigue siendo una traducción que funciona.
--
-- Config.Language en config.lua elige cuál se usa. El nombre de ahí es el nombre de abajo.
--
-- La interfaz tiene sus propias copias en html/languages/<code>.json -- los mismos dieciocho
-- idiomas, y el recurso le dice a la interfaz cuál dibujar al arrancar.
--
-- AÑADIR EL TUYO
--   1. copia este archivo a language/<code>.lua
--   2. cambia el nombre de la línea Language por el que quieras escribir en Config.Language
--   3. traduce la parte derecha de cada línea y nada más
--
-- Lo que tiene que sobrevivir a la traducción, en cualquier idioma:
--   %s y %d            los rellena el recurso -- un nombre, un número. Mantenlos y mantén su orden.
--   <span ...> </span> la tecla del aviso. Traduce alrededor, no por dentro.
--   ~INPUT_CONTEXT~    el juego dibuja aquí la tecla del propio jugador.
--   ~b~ y ~s~          los códigos de color del juego.
--   .. Config.Keys ..  Lua, no texto. Deja esas piezas exactamente como están.
-- ------------------------------------------------------------------------------------------------

Language = Language or {}

Language["Spanish"] = {
	["gym"] = "Gimnasio",
	["machine"] = "Usar máquina",
	["exercise"] = "Ejercicio",
	["stopexercise"] = "Parar ejercicio",
	["pressformachine-normal"] = "Pulsa <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> para usar la máquina",
	["pressformachine-3d"] = "Pulsa ["..Config.Keys.machineuse.."] para usar la máquina",
	["pressformachine-classic"] = "Pulsa ~INPUT_CONTEXT~ para usar la máquina",
	["pressformachine-float"] = "Pulsa ~b~["..Config.Keys.machineuse.."]~s~ para usar la máquina",
	-- Estilo de interacción 5. La línea -prompt es la frase, sin la tecla: la tecla se dibuja como
	-- su propia pieza, así que cambiarla nunca mueve el texto. La -prompticon es opcional y está
	-- vacía a propósito -- un icono en cada aviso es ruido. Pon un nombre de Font Awesome en una
	-- ("fa-dumbbell", "fa-door-open") y ese aviso recibe un icono pequeño, el resto se quedan limpios.
	["pressformachine-prompt"] = "Usar la máquina",
	["pressformachine-prompticon"] = "",
	["machinetaken"] = "Esta máquina ya está ocupada.",
	["machinetoofar"] = "Estás demasiado lejos de la máquina.",
	["wait"] = "Tienes que esperar un momento.",
	["statlevelup"] = "Tu %s ya es nivel %d.",
	["tootired"] = "Estás demasiado cansado para seguir entrenando.",
	["notraining"] = "Eso solo sirve de algo mientras entrenas.",
	["exercisedone"] = "Buen trabajo, sesión terminada.",

	["gymuse"] = "Usar punto del gimnasio",
	["pressforentry"] = "Pulsa <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> para abrir el gimnasio",
	["pressforentry-normal"] = "Pulsa <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> para abrir el gimnasio",
	["pressforentry-3d"] = "Pulsa ["..Config.Keys.machineuse.."] para abrir el gimnasio",
	["pressforentry-classic"] = "Pulsa ~INPUT_CONTEXT~ para abrir el gimnasio",
	["pressforentry-float"] = "Pulsa ~b~["..Config.Keys.machineuse.."]~s~ para abrir el gimnasio",
	["pressforentry-prompt"] = "Abrir el gimnasio",
	["pressforentry-prompticon"] = "",
	["pressforbuy-normal"] = "Pulsa <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> para ver este gimnasio",
	["pressforbuy-3d"] = "Pulsa ["..Config.Keys.machineuse.."] para ver este gimnasio",
	["pressforbuy-classic"] = "Pulsa ~INPUT_CONTEXT~ para ver este gimnasio",
	["pressforbuy-float"] = "Pulsa ~b~["..Config.Keys.machineuse.."]~s~ para ver este gimnasio",
	["pressforbuy-prompt"] = "Ver este gimnasio",
	["pressforbuy-prompticon"] = "",
	["pressformanagment-normal"] = "Pulsa <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> para gestionar el gimnasio",
	["pressformanagment-3d"] = "Pulsa ["..Config.Keys.machineuse.."] para gestionar el gimnasio",
	["pressformanagment-classic"] = "Pulsa ~INPUT_CONTEXT~ para gestionar el gimnasio",
	["pressformanagment-float"] = "Pulsa ~b~["..Config.Keys.machineuse.."]~s~ para gestionar el gimnasio",
	["pressformanagment-prompt"] = "Gestionar el gimnasio",
	["pressformanagment-prompticon"] = "",
	["pressforstore-normal"] = "Pulsa <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> para abrir la tienda de suplementos",
	["pressforstore-3d"] = "Pulsa ["..Config.Keys.machineuse.."] para abrir la tienda de suplementos",
	["pressforstore-classic"] = "Pulsa ~INPUT_CONTEXT~ para abrir la tienda de suplementos",
	["pressforstore-float"] = "Pulsa ~b~["..Config.Keys.machineuse.."]~s~ para abrir la tienda de suplementos",
	["pressforstore-prompt"] = "Tienda de suplementos",
	["pressforstore-prompticon"] = "",

	["accessowner"] = "Tu gimnasio",
	["accessownertext"] = "entrena cuando quieras",
	["accessfree"] = "Gimnasio gratis",
	["accessfreetext"] = "aquí no se paga nada",
	["accesspass"] = "Pase de %d días",
	["accesspasstext"] = "Quedan %d días",
	["accessentry"] = "Entrada única",
	["accessentrytext"] = "Quedan %d de %d minutos",

	["gymclosed"] = "Este gimnasio está cerrado ahora mismo.",
	["noaccess"] = "Tienes que pagar la entrada antes de entrenar aquí.",
	["notwhitelisted"] = "Este gimnasio no está abierto para ti.",
	["nomoney"] = "No te llega el dinero.",
	["noroom"] = "No puedes cargar con eso.",
	["notforsale"] = "Este gimnasio no está en venta.",
	["notowner"] = "Este gimnasio no es tuyo.",
	["nopassitem"] = "No llevas encima ningún pase de gimnasio.",
	["passnothere"] = "Tienes que estar en el gimnasio al que pertenece este pase.",
	["nothingtowithdraw"] = "No hay nada que retirar.",
	["playergone"] = "Ese jugador ya no está a tu lado.",
	["nocreator"] = "No tienes permiso para usar el creador de gimnasios. La consola del servidor dice por qué.",
	["noaction"] = "No tienes permiso para hacer eso en el creador de gimnasios.",
	["noownertoremove"] = "Este gimnasio no tiene dueño.",
	["ownerremoved"] = "%s vuelve al mercado, era de %s.",

	["boughtentry"] = "Has pagado %d minuto(s) de entrenamiento.",
	["boughtpass"] = "Has comprado un pase de %d días.",
	["boughtitem"] = "Has comprado %dx %s.",
	["boughtgym"] = "El gimnasio ya es tuyo.",
	["usedpass"] = "Tu pase está activo %d día(s) más.",
	["withdrew"] = "Has sacado $%d del gimnasio.",
	["transferred"] = "El gimnasio ahora es de %s.",
	["gotgym"] = "Eres el nuevo dueño de este gimnasio.",
	["soldgym"] = "Has vendido el gimnasio por $%d.",
	["pricingsaved"] = "Precios guardados.",
	["shopsaved"] = "Tienda de suplementos guardada.",
	["sellnote"] = "Te llevas el %d%% de lo que vale el gimnasio, más lo que quede en la caja.",

	["needname"] = "El gimnasio necesita un nombre.",
	["needentry"] = "El gimnasio necesita un punto de entrada.",
	["machinelimit"] = "Este gimnasio está lleno. No se guardaron %s máquina(s) -- el límite es %s.",
	["gymsaved"] = "%s se ha guardado.",
	["gymremoved"] = "%s se ha eliminado.",
	["keyselect"] = "Elegir posición",
	["keyplace"] = "Colocar aquí",
	["keymove"] = "Mover punto",
	["keyrotate"] = "Girar",
	["keyheight"] = "Subir/bajar",
	["keycancel"] = "Cancelar",
	["keygizmomode"] = "Mover o girar",
	["keyspacelocal"] = "Ejes del objeto",
	["keyspaceworld"] = "Ejes del mundo",
	["keyplacemode"] = "Gizmo o apuntar",
	["keyendpreview"] = "Volver al creador",
	["pointentry"] = "Punto de entrada",
	["pointmanagment"] = "Punto de gestión",
	["pointstore"] = "Punto de la tienda",
	["pointped"] = "Ped de recepción",
	["nopermission"] = "No tienes permiso para hacer eso.",
	["exercisetoosoon"] = "Recupera el aliento primero.",
	["statsloading"] = "Un segundo, aún estamos buscando tu historial.",

	-- Entrenar en el suelo, mira Config.AnywhereExercises.
	["alreadytraining"] = "Ya estás entrenando.",
	["anywhereoff"] = "Entrenar en el suelo está desactivado aquí.",
	["anywhereonlygym"] = "Tienes que estar dentro de un gimnasio para entrenar aquí.",
	["anywherenotready"] = "Quédate quieto en el suelo primero.",
	["anywhereunknown"] = "No puedes hacer %s en el suelo.",
	["anywherelist"] = "En el suelo puedes hacer: %s",
	["anywherehow"] = "Usa /%s <ejercicio>",
	["gymworkoutkey"] = "Entrenar en el suelo",
	["placingcancelled"] = "Colocación cancelada.",
	["previewing"] = "Echando un vistazo al gimnasio",
	["pedmodelbad"] = "El ped %s no carga en este servidor, se usa %s en su lugar.",
	["placemachinesub"] = "F cambia entre el gizmo y apuntar. Siempre puedes escribir los números.",
	["energytootired"] = "Estás demasiado agotado para entrenar. Dale un tiempo.",
	["cardfailed"] = "Algo ha fallado al abrir eso. Ya no estás en la máquina, prueba otra vez.",
	["statdecay"] = "Llevas tiempo sin entrenar %s. Del nivel %s al %s.",
	["activityxp"] = "%s, +%s xp.",

	["cameraskey"] = "Cambiar de cámara al entrenar",
	["camgame"] = "Tu propia cámara",
	["camfront"] = "De frente",
	["camside"] = "De lado",
	["camclose"] = "Primer plano",
	["camlow"] = "Ángulo bajo",
	["camtop"] = "Desde arriba",
	["camhead"] = "Sobre la cabeza",
	["camsled"] = "A lo largo del carro",
	["cambar"] = "Sobre la barra",
	["camfeet"] = "En los pies",
	["camhigh"] = "Ángulo alto",
	["camwide"] = "Plano general",
	["camback"] = "Desde atrás",
	["camlegs"] = "En las piernas",
	["camrail"] = "A lo largo del raíl",
	["camshoulder"] = "Sobre el hombro",
	["camface"] = "De cara",
	["energyback"] = "Eso ayuda, has recuperado algo de energía.",

	["supplementon"] = "%s. Se nota.",
	["supplementoff"] = "%s ha dejado de hacer efecto.",
	["supplementcrash"] = "El efecto de %s se está pasando y te arrastra con él.",
	["supplementmax"] = "Ya has tomado bastante por ahora. Deja que se pase algo primero.",
	["supplementnotraining"] = "Eso solo merece la pena en una máquina.",
	["supplementcarried"] = "Guardado. %s te levantará en cuanto te quedes sin fuerzas.",
	["supplementfull"] = "Todavía no estás lo bastante cansado para eso.",

	["specaddress"] = "Dirección",
	["specmachines"] = "Máquinas",
	["specpasses"] = "Pases activos",
	["specbalance"] = "En la caja",
	["specstore"] = "Tienda de suplementos",
	["yes"] = "Sí",
	["no"] = "No",
}
