extends Node


const SWORD_PUNCH_DIR := "SwordBacon-OnePunchSpud/"
const SWORD_PUNCH_LOG := "SwordBacon-OnePunchSpud:Main"

var mod_dir_path := ""
var extensions_dir_path := ""
var translations_dir_path := ""

var dir = ""
var ext_dir = ""
var trans_dir = ""

func _init():
	ModLoaderLog.info("Init", SWORD_PUNCH_LOG)
	dir = ModLoaderMod.get_unpacked_dir() + SWORD_PUNCH_DIR
	ext_dir = dir + "extensions/"
	trans_dir = dir + "translations/"
	
	# Add extensions
	var extensions = [
		"main.gd",
		"singletons/swordbacon_run_data.gd",
		"singletons/swordbacon_player_run_data.gd",
		"singletons/swordbacon_zone_service.gd",
		#"effect_behaviors/swordbacon_custom_steps_behavior.gd"
	]
	for path in extensions:
		ModLoaderMod.install_script_extension(ext_dir + path)

	# Add translations
	ModLoaderMod.add_translation(trans_dir + "baconmods_text.en.translation")
	ModLoaderMod.add_translation(trans_dir + "baconmods_text.ru.translation")
	ModLoaderMod.add_translation(trans_dir + "baconmods_text.sp.translation")
	ModLoaderMod.add_translation(trans_dir + "baconmods_text.cn.translation")

func _ready():
	ModLoaderLog.info("Ready", SWORD_PUNCH_LOG)
	
	var baconBits = load("res://mods-unpacked/SwordBacon-OnePunchSpud/bacon_bits/bacon_bits.tres")
	
	ProgressData._append_without_duplicates(ItemService.characters, baconBits.characters)
	ProgressData._append_without_duplicates(ItemService.items, baconBits.items)
	ProgressData._append_without_duplicates(ItemService.weapons, baconBits.weapons)
	ProgressData._append_without_duplicates(ChallengeService.challenges, baconBits.challenges)
	
	#ModLoaderLog.info("characters", str(baconBits.characters[0].name))
	#ModLoaderLog.info("challenge", str(baconBits.challenges[0].name))
	ModLoaderLog.info("Done", SWORD_PUNCH_LOG)
