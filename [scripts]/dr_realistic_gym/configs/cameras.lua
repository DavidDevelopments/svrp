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
-- CAMERAS, ONE SET PER EXERCISE
--
-- A bench press is done lying down. A chin up goes straight up. A leg press pushes away at an angle
-- and carries the player with it. One ring of camera angles around the player cannot know any of
-- that, which is why a generic set always looks like it was pointed at random -- because it was.
--
-- So every machine gets its own three shots, and every one of them was placed by hand, in game,
-- while somebody was actually on the machine doing the exercise.
--
-- SPACE
--   The offsets are in the MACHINE'S own space by default: x is its right, y its front, z up, in
--   metres. Same axes as the attach blocks in configs/machines.lua, so if you have already worked
--   out which way a machine faces, you know which way these go too.
--
--   `space = "player"` switches a shot to the player's own space instead. That is the right one for
--   the floor exercises and the freestyle spots: there is no machine there worth aiming at, only an
--   invisible anchor whose rotation means nothing.
--
-- A SHOT
--   id     = its name, and the language key: language/main.lua, "cam<id>"
--   pos    = where the camera sits
--   look   = the point it aims at. Somewhere on the player, so pick the part of him doing the work:
--            his chest on a bench, his hands on a curl, his feet on a treadmill.
--   fov    = how tight. 50 is normal vision, 30 is a close up, 65 is wide.
--   space  = "machine" (default) or "player"
--
-- The player's own camera is the first choice on every machine and is added for you -- there is no
-- need to list it. Taking somebody's view off him the moment he touches a machine is the kind of
-- thing that gets a resource uninstalled, so it is there unless a machine asks for it not to be.
--
-- OWNCAMERA
--   owncamera = false on a machine's set drops his own view from the cycle, and the machine puts
--   him on the first shot below the moment he gets on it. It is here for the cardio machines --
--   treadmill, stairs, bike, rower. On those he stands upright and the machine does the moving, so
--   his own camera sits a long way back and the whole thing reads as a man standing still in a
--   room. The shots are the reason to be on those machines at all.
--
--   It is ignored on a machine with no shots of its own, because a player with no view is worse
--   than a bad one.
--
-- WRITING YOUR OWN
--   Do not do it by hand. /gymcamera-edit while you are standing at a machine puts you on it, hands
--   you a noclip camera to fly about with the mouse and WASD, and prints the finished block into
--   the console ready to paste in here. Ten seconds a shot, and you are looking at the thing while
--   you place it. Every shot below was made that way.
-- ------------------------------------------------------------------------------------------------

Config.MachineCameras = {
	-- --------------------------------------------------------------------------------------------
	-- Sitting down and pulling or pushing against a stack. The weight moves in one line, so the
	-- --------------------------------------------------------------------------------------------

	chestpress = {
		owncamera = false,
		{id = "back", pos = vector3(0.024, -3.668, 1.870), look = vector3(0.110, -1.731, 1.320), fov = 45.0},
		{id = "side", pos = vector3(-2.165, -1.237, 1.466), look = vector3(0.088, -1.017, 1.070), fov = 45.0},
		{id = "high", pos = vector3(0.029, -2.165, 2.607), look = vector3(0.071, -1.036, 1.421), fov = 45.0}
	},

	pulldown = {
		owncamera = false,
		{id = "back", pos = vector3(0.074, -2.266, 1.624), look = vector3(0.129, -0.596, 1.514), fov = 46.0},
		{id = "side", pos = vector3(-1.995, -0.429, 1.589), look = vector3(-0.044, 0.270, 1.279), fov = 46.0},
		{id = "high", pos = vector3(0.782, -0.918, 2.555), look = vector3(0.012, 0.156, 1.416), fov = 46.0}
	},

	deadlift = {
		{id = "back", pos = vector3(0.086, -3.126, 1.306), look = vector3(0.104, -0.516, 1.053), fov = 46.0},
		{id = "side", pos = vector3(-2.859, -0.498, 1.360), look = vector3(-0.018, -0.515, 0.902), fov = 46.0},
		{id = "high", pos = vector3(1.198, -1.842, 2.697), look = vector3(0.125, -0.274, 1.163), fov = 46.0}
	},

	leg = {
		{id = "back", pos = vector3(0.292, -2.535, 1.197), look = vector3(0.343, -1.072, 1.085), fov = 44.0},
		{id = "side", pos = vector3(2.019, -0.819, 1.195), look = vector3(0.316, -0.316, 0.976), fov = 44.0},
		{id = "high", pos = vector3(-0.334, -1.847, 1.998), look = vector3(0.122, -0.726, 1.310), fov = 48.0}
	},

	legpress = {
		owncamera = false,
		{id = "front", pos = vector3(2.896, 0.021, 1.311), look = vector3(0.995, 0.031, 0.840), fov = 48.0},
		{id = "side", pos = vector3(1.603, -1.270, 0.784), look = vector3(1.197, -0.803, 0.732), fov = 48.0},
		{id = "back", pos = vector3(3.059, 1.023, 2.043), look = vector3(0.662, 0.044, 0.819), fov = 48.0}
	},

	cable = {
		owncamera = false,
		{id = "front", pos = vector3(0.065, -3.519, 1.416), look = vector3(0.078, 0.018, 1.171), fov = 45.0},
		{id = "side", pos = vector3(-2.739, -1.395, 1.281), look = vector3(-0.010, 0.041, 1.126), fov = 45.0},
		{id = "back", pos = vector3(2.205, -0.837, 2.205), look = vector3(-0.032, 0.068, 1.102), fov = 45.0}
	},

	-- --------------------------------------------------------------------------------------------
	-- A bar in his hands. Overhead is the shot that sells these -- you are looking straight down at
	-- --------------------------------------------------------------------------------------------

	bench = {
		owncamera = false,
		{id = "top", pos = vector3(0.023, 0.090, 2.743), look = vector3(0.023, 0.134, 0.556), fov = 44.0},
		{id = "side", pos = vector3(-1.461, -0.925, 1.388), look = vector3(-0.151, 0.174, 0.794), fov = 44.0},
		{id = "front", pos = vector3(1.831, -0.527, 1.545), look = vector3(-0.002, 0.057, 0.740), fov = 44.0}
	},

	curlbarbell = {
		owncamera = false,
		{id = "front", pos = vector3(0.024, 0.167, 1.715), look = vector3(0.068, 1.345, 1.138), fov = 71.0},
		{id = "side", pos = vector3(-1.501, 1.110, 1.308), look = vector3(0.001, 1.261, 1.017), fov = 65.0},
		{id = "back", pos = vector3(-0.909, 2.650, 1.386), look = vector3(-0.139, 1.188, 1.060), fov = 61.0}
	},

	barbell = {
		owncamera = false,
		{id = "front", pos = vector3(0.038, -0.240, 1.247), look = vector3(0.083, 1.285, 1.060), fov = 60.0},
		{id = "side", pos = vector3(-1.773, 1.083, 1.148), look = vector3(0.004, 1.102, 0.945), fov = 58.0},
		{id = "back", pos = vector3(-1.117, 2.858, 1.168), look = vector3(-0.127, 1.202, 0.978), fov = 58.0}
	},

	-- --------------------------------------------------------------------------------------------
	-- Cardio. He is going nowhere, so the camera does the moving. Tight and close in, because the
	-- --------------------------------------------------------------------------------------------

	thread = {
		-- His own camera is not offered on this one. Standing upright on a machine that does the
		-- moving, seen from behind his head, reads as a man standing still in a room -- the shots
		-- below are the reason to be on it. See owncamera in the notes at the top.
		owncamera = false,

		{id = "side", pos = vector3(1.396, -1.740, 2.247), look = vector3(0.192, -0.571, 1.366), fov = 49.0},
		{id = "front", pos = vector3(0.010, 1.0, 2.205), look = vector3(-0.121, -1.361, 0.841), fov = 49.0},
		{id = "back", pos = vector3(-0.979, 0.784, 1.834), look = vector3(0.776, -0.896, 0.997), fov = 61.0}
	},

	cardiostairs = {
		-- His own camera is not offered on this one. Standing upright on a machine that does the
		-- moving, seen from behind his head, reads as a man standing still in a room -- the shots
		-- below are the reason to be on it. See owncamera in the notes at the top.
		owncamera = false,

		{id = "back", pos = vector3(0.065, -1.777, 1.932), look = vector3(0.120, -0.605, 1.539), fov = 64.0},
		{id = "side", pos = vector3(1.072, 0.021, 1.767), look = vector3(-0.515, -0.132, 1.261), fov = 84.0},
		{id = "front", pos = vector3(0.273, 0.623, 2.098), look = vector3(-0.393, -1.063, 1.291), fov = 84.0}
	},

	bike = {
		-- His own camera is not offered on this one. Standing upright on a machine that does the
		-- moving, seen from behind his head, reads as a man standing still in a room -- the shots
		-- below are the reason to be on it. See owncamera in the notes at the top.
		owncamera = false,

		{id = "side", pos = vector3(0.840, -0.615, 1.286), look = vector3(-0.417, 0.468, 0.932), fov = 79.0},
		{id = "high", pos = vector3(0.013, -0.793, 1.655), look = vector3(0.017, 0.395, 1.019), fov = 77.0},
		{id = "wide", pos = vector3(-0.066, 1.028, 1.977), look = vector3(-0.115, -0.036, 1.076), fov = 77.0}
	},

	rowing = {
		-- His own camera is not offered on this one. Standing upright on a machine that does the
		-- moving, seen from behind his head, reads as a man standing still in a room -- the shots
		-- below are the reason to be on it. See owncamera in the notes at the top.
		owncamera = false,

		{id = "side", pos = vector3(0.760, -2.316, 1.045), look = vector3(-0.011, 0.089, 0.552), fov = 47.0},
		{id = "high", pos = vector3(-0.017, 1.264, 1.569), look = vector3(-0.089, 0.071, 0.494), fov = 65.0},
		{id = "front", pos = vector3(0.746, 0.876, 0.986), look = vector3(-0.357, -0.275, 0.613), fov = 65.0}
	},

	-- --------------------------------------------------------------------------------------------
	-- Hitting something, or hanging off something. Wider than the rest -- these two need the room
	-- --------------------------------------------------------------------------------------------

	punchingbag = {
		owncamera = false,
		{id = "front", pos = vector3(1.057, -2.163, 1.427), look = vector3(0.176, -0.624, 1.076), fov = 44.0},
		{id = "side", pos = vector3(-0.970, 0.501, 1.568), look = vector3(0.114, -0.684, 1.044), fov = 52.0},
		{id = "high", pos = vector3(0.880, 0.172, 1.724), look = vector3(-0.093, -0.644, 0.981), fov = 70.0}
	},

	bob = {
		owncamera = false,
		{id = "front", pos = vector3(1.130, -2.394, 1.748), look = vector3(0.273, -0.553, 1.150), fov = 44.0},
		{id = "side", pos = vector3(-1.315, -0.165, 1.707), look = vector3(0.151, -0.401, 1.082), fov = 56.0},
		{id = "back", pos = vector3(0.697, 0.298, 1.433), look = vector3(-0.140, -0.707, 1.127), fov = 56.0}
	},

	chinups = {
		owncamera = false,
		{id = "top", pos = vector3(-0.046, 1.256, 2.833), look = vector3(-0.120, -0.220, 1.027), fov = 52.0},
		{id = "side", pos = vector3(-1.534, 1.182, 0.862), look = vector3(-0.001, -0.133, 1.131), fov = 52.0},
		{id = "high", pos = vector3(-0.039, -1.385, 2.087), look = vector3(0.036, 0.040, 1.242), fov = 52.0}
	},

	chinupsmachine = {
		owncamera = false,
		{id = "high", pos = vector3(-0.021, 2.748, 2.497), look = vector3(-0.148, 0.705, 1.261), fov = 51.0},
		{id = "side", pos = vector3(1.362, -0.222, 2.080), look = vector3(-0.111, 1.006, 1.194), fov = 55.0},
		{id = "top", pos = vector3(-0.000, -0.353, 2.605), look = vector3(0.037, 0.943, 1.014), fov = 55.0}
	},

	-- --------------------------------------------------------------------------------------------
	-- On the floor, or on a freestyle spot. There is no machine here, only an invisible anchor whose
	-- --------------------------------------------------------------------------------------------

	pushups = {
		owncamera = false,
		{id = "top", pos = vector3(0.083, -0.351, 1.948), look = vector3(0.097, -0.079, -0.014), fov = 46.0, space = "player"},
		{id = "front", pos = vector3(-0.055, 1.805, -0.340), look = vector3(0.056, -0.002, -0.653), fov = 46.0, space = "player"},
		{id = "side", pos = vector3(1.057, 1.330, -0.388), look = vector3(-0.001, -0.019, -0.701), fov = 46.0, space = "player"}
	},

	situps = {
		owncamera = false,
		{id = "high", pos = vector3(0.003, 2.215, 0.365), look = vector3(-0.031, 0.355, -0.890), fov = 46.0, space = "player"},
		{id = "top", pos = vector3(0.075, -0.540, 1.117), look = vector3(0.088, -0.082, -0.038), fov = 46.0, space = "player"},
		{id = "close", pos = vector3(-1.039, -0.385, -0.074), look = vector3(-0.238, 0.146, -0.630), fov = 46.0, space = "player"}
	},

	yoga = {
		owncamera = false,
		{id = "front", pos = vector3(-0.013, 2.488, 0.610), look = vector3(-0.092, 0.019, -0.069), fov = 49.0, space = "player"},
		{id = "side", pos = vector3(2.268, 0.020, 0.086), look = vector3(0.010, -0.099, -0.109), fov = 49.0, space = "player"},
		{id = "wide", pos = vector3(0.999, -1.052, 0.244), look = vector3(-0.039, -0.111, -0.206), fov = 83.0, space = "player"}
	},

	squats = {
		owncamera = false,
		{id = "front", pos = vector3(0.073, 2.258, 0.643), look = vector3(-0.081, -0.003, 0.025), fov = 46.0, space = "player"},
		{id = "back", pos = vector3(1.004, -1.675, 0.439), look = vector3(0.186, 0.100, 0.007), fov = 56.0, space = "player"}
	},

	jumpingjack = {
		owncamera = false,
		{id = "front", pos = vector3(0.048, 2.320, 0.8), look = vector3(-0.170, 0.027, 0.00), fov = 50.0, space = "player"},
		{id = "side", pos = vector3(2.312, 0.871, 0.199), look = vector3(-0.025, 0.119, -0.141), fov = 50.0, space = "player"},
		{id = "back", pos = vector3(1.422, -2.171, 0.196), look = vector3(0.195, 0.095, -0.170), fov = 50.0, space = "player"}
	},

	jumprope = {
		{id = "front", pos = vector3(0.121, 2.349, 0.532), look = vector3(-0.139, 0.022, -0.044), fov = 48.0, space = "player"},
		{id = "side", pos = vector3(2.531, 0.130, 0.303), look = vector3(0.006, 0.032, -0.056), fov = 48.0, space = "player"},
		{id = "back", pos = vector3(-1.410, -2.150, 0.451), look = vector3(0.075, -0.063, -0.055), fov = 48.0, space = "player"}
	},

	barbellfree = {
		{id = "front", pos = vector3(0.086, 1.834, 0.581), look = vector3(-0.128, -0.031, 0.151), fov = 43.0, space = "player"},
		{id = "side", pos = vector3(1.837, 0.707, 0.386), look = vector3(-0.056, 0.075, 0.187), fov = 43.0, space = "player"},
		{id = "back", pos = vector3(1.874, -1.292, 0.474), look = vector3(0.117, 0.157, 0.003), fov = 43.0, space = "player"}
	},

	curlbarbellfree = {
		{id = "front", pos = vector3(0.091, 1.650, 0.150), look = vector3(-0.048, 0.016, -0.104), fov = 51.0, space = "player"},
		{id = "side", pos = vector3(1.519, 0.316, 0.029), look = vector3(-0.006, 0.040, -0.047), fov = 51.0, space = "player"},
		{id = "back", pos = vector3(1.542, -1.514, 0.204), look = vector3(0.173, 0.123, -0.192), fov = 51.0, space = "player"}
	}
}
