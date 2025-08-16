extends "res://singletons/player_run_data.gd"


func _init():
	._init()
	# NOTE: CUSTOM EFFECTS BREAK WITH DLC, USING HARDCODED FUNCTIONS INSTEAD
	ModLoaderLog.info("Init", "PlayerRunData Custom Effects")
	var swordbacon_custom_effects = {
		"swordbacon_destroy_weapons": 0,
		"swordbacon_gain_stat_for_every_step": [0,0], 
		"swordbacon_distance_tracker": 0,
		"swordbacon_elite_spawn": 0
		}
	effects.merge(swordbacon_custom_effects)
