extends "res://main.gd"

var previous_position_x: = [0,0]
var previous_position_y: = [0,0]
var distance_traveled: = [0, 0]

#adds Tier IV Power Fist during the last 5 seconds of
func on_tick_started():
	.on_tick_started()
	# Give onepunch a fist weapon for the last 5 seconds
	for player_index in RunData.get_player_count():
		# hardcoded to give onepunch a fist
		var current_character = str(RunData.get_player_character(player_index).name)
		if current_character == "CHARACTER_SWORDBACON_ONEPUNCH":
			var starting_weapon = ItemService.get_ordered_starting_weapons(RunData.get_player_character(player_index).starting_weapons)[0]
			#var new_weapon = RunData.add_weapon(starting_weapon, player_index, true)
			_players[player_index].add_weapon(starting_weapon, 0)
			

func _ready():
	ModLoaderLog.info("READY", "")
	_init_OnePunchTimer()

func _init_OnePunchTimer() -> void :
	var timer_wait_time: = 0.1
	var player_count: int = RunData.get_player_count()
	var timer_delay: = timer_wait_time / player_count
	#ModLoaderLog.info("timer", str(timer_wait_time))
	for player_index in player_count:
		var current_character = str(RunData.get_player_character(player_index).name)
		if current_character == "CHARACTER_SWORDBACON_ONEPUNCH":
			ModLoaderLog.info("One Punch Timer", "")
			previous_position_x[player_index] = _players[player_index].global_position.x
			previous_position_y[player_index] = _players[player_index].global_position.y
			ModLoaderLog.info("Positions Set", "")
			var timer: = Timer.new()
			timer.wait_time = timer_wait_time
			timer.autostart = true
			_half_second_timers.add_child(timer)
			ModLoaderLog.info("Timer Created", "")
			timer.connect("timeout", self, "_on_OnePunchTimer_timeout", [player_index])
			#distance_traveled[player_index] = 0;
			yield(get_tree().create_timer(timer_delay), "timeout")


func _on_OnePunchTimer_timeout(player_index: int) -> void :
	SwordBacon_UpdateSteps(player_index)
	#ModLoaderLog.info("movement", str(distance_traveled[player_index]))
	if distance_traveled[player_index] > 10000:
		distance_traveled[player_index] -= 10000
		#Add 10% of current melee damage
		var melee_stat_to_add:float = ceil(RunData.get_player_effect("stat_melee_damage", player_index) / 10.0)
		RunData.add_stat("stat_melee_damage", melee_stat_to_add, player_index)
		#var speed_stat_to_add = 1
		#RunData.add_stat("stat_speed", speed_stat_to_add, player_index)
		RunData._emit_stats_updated()
	
func SwordBacon_UpdateSteps(player_index: int) -> void :
	var position = _players[player_index].global_position
	var oldPos = Vector2(previous_position_x[player_index], previous_position_y[player_index])
	var deltaPosition = (position - oldPos).length()
	previous_position_x[player_index] = position.x
	previous_position_y[player_index] = position.y
	distance_traveled[player_index] += deltaPosition
