extends "res://singletons/run_data.gd"

func add_item(item: ItemData, player_index: int) :
	.add_item(item, player_index)
	_check_for_serious_training_elites(item.my_id, player_index)
	
func _check_for_serious_training_elites(item_id: String, player_index: int) -> void: 
	if item_id == "swordbacon_item_serious_training":
		var effects: Dictionary = RunData.get_player_effects(player_index)
		var rand_elite_id = ItemService.get_random_elite_id_from_zone(ZoneService.current_zone.my_id)
		effects["extra_enemies_next_wave"].append(["res://zones/common/elite/group_elite.tres", 1, rand_elite_id])
		ModLoaderLog.info("BLEARRRGH", "")
