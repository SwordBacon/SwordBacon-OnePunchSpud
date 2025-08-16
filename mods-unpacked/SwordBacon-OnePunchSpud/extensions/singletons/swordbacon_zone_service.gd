extends "res://singletons/zone_service.gd"

#Since Saitato doesn't kill enemies until the end, there should be more on the screen
func get_wave_data(my_id: int, index: int)->Resource:
	var wave = .get_wave_data(my_id, index)
	wave.max_enemies *= 2 
	return wave
