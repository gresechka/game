extends Node




var PathCurrentScene = ""
var left_block_position = Vector2.ZERO
var right_block_position = Vector2.ZERO
var top_block_position = Vector2.ZERO
var bottom_block_positon = Vector2.ZERO

var all_skins = []
var choose_skins = {
	"spin": "default"
}

var quest_will_complete = false

var egg_coin = 0
var egg_lvl = 1
var egg_upgrade = {
	"power": 0, 
	"auto_count": 0, 
	"auto_power": 0, 
	"chance_double": 0
}
var merchant_info = {
	"spawned": false, 
	"position": - 1, 
	"type": "material", 
}
var count = 5
var blood = 0
var enemy_position = Vector2.ZERO
onready var fight_panel_start = preload("res://Scenes/FightStartPanel.tscn")
onready var item_create = preload("res://Scenes/Item.tscn")
var random = RandomNumberGenerator.new()
onready var timer_spin = Timer.new()
onready var timer = Timer.new()
onready var nail_timer = Timer.new()
onready var merchant_timer = Timer.new()
var smokes = []
var build_version = 0.122
var block_type = "None"
var throwing_spinb = 0
var npc_dead_spin = 0
var points = 0
var s_coins = 0
var day = 0
var deaths = 0
var kills = 0
var play_time = 0
var time_skip = "none"
var houses = ["Street"]
var hous_contains = {
	"roof": "", 
	"facad": "", 
	"windows": ""
}
var loading = false
var stand = {}
var battery_charge = 100
var cyborg_arms = 0
var talents_buff = {
	"attack_damage": 0.0, 
	"ability_damage": 0.0, 
	"dop_health": 0.0
}
var sb_items = {
			"roka": 0, 
			"arrow": 0, 
			"disc": 0, 
			"gold_roka": 0, 
			"pizza": 0, 
			"broken_disk": 0
		}
var sedwc_version = 0
var mail = ""
var password = ""
var stand_power = 1.0
var timer_health_regen = Timer.new()
var debuff_enemy = ""
var race_number = 0
var talents: Dictionary = {"race": [], "technic": [], "stand": []}
var extra_heal = 0
var race_index = "human"
var stand_index = "None"
var stand_number = 0
var buy_garden = false
var techic_index = "None"
var techic_number = 0
var steam_tree = ""
var timer_grass = 1
var current_grass_id = 0
var grass_around = false
var grasses = []








var WasInArena: bool
var global_buffs = {
	"johny_awakeng": false
}







var techic_all = []
var item_in_arm = "0"
var items_inventory = [Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0)]
onready var message = preload("res://Scenes/Message.tscn")
onready var message_r = preload("res://Scenes/MessageRight.tscn")
onready var message_l = preload("res://Scenes/MessageLeft.tscn")
var check_array_invnet = 0
var velocity_player = Vector2.ZERO
var player_pos = Vector2.ZERO
var dialog_create_signal = false
var dialog_destroy_signal = false
var dialog_recheck = false
var player_on_ysort_area = false
var player_pos_save = Vector2()
var fast_pos_change = false
var is_invent_show = false
var stand_pos = Vector2.ZERO
var vfx_stand_random = "TuskAct1"
var signal_reset_spin_bar_lesson = false
var text_message = ""
var pos_message = Vector2()
var message_povorot = ""
var message_activate = false
var stand_direction_set = "Left"
signal arrow_activated
var catscene_activated = false
var pucci_money_quest = 10000
var message_pos = ""
var nail_count = [1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
var player_velocity
var player_scale = 1
var player_warning_position = Vector2.ZERO
onready var damage_effect = preload("res://Scenes/DamageVFX.tscn")
var block_damage = false
var damage_text = "-0"
var camera_scale = Vector2(1, 1)
var SERVER_URL = "http://localhost:5000"



var current_achiviement = {
	"id": - 1, 
	"name": "", 
	"condition": "", 
	"reward_type": "", 
	"reward": "", 
}
var quequ_achiev = []

var gold_listya_count = 0
var tree_gold_mini_game_completed = 0


var blood_cost = 0
var is_tournir = false
var LastToutnamentLvl: int
var tournament_lvl = 1
var tournir_record = 0
var tournir_all_reward_items = {
	"pizzas": 0, 
	"disk": 0, 
	"broken_disk": 0, 
	"arrow": 0, 
	"roka": 0
}
var tournir_enemy_reward_items = {
	"pizzas": 0, 
	"disk": 0, 
	"broken_disk": 0, 
	"arrow": 0, 
	"roka": 0
}
var tournir_character = ""
var tournir_money_reward = 0
var tournir_me_reward = 0
var make_dur = false
var tournir_enemy_money_reward = 0
var tournir_enemy_me_reward = 0


const GITHUB_TOKEN = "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"
const GITHUB_USER = "gresechka"
const GITHUB_REPO = "private"
const GITHUB_FILE_PATH = "save.json"
const GITHUB_API_URL = "https://api.github.com/repos/JurasikPon/YourRepo/private/save.json"

var cloud_save_enabled = false
var github_save_id = ""
var caesar_cipher_shift = 1
var is_online = false


var twoh_complete_quest = {
	"blood": 0.0, 
	"arrow": false, 
	"jesus": false, 
	"eye": 0, 
	"arms": 0, 
	"pelvis": false, 
	"rib": false, 
	"bone": false
}
var bonus_player = {
	"health": 0, 
	"dmg_gg": 0, 
	"dmg_st": 0
}
var limit_player = {
	"hp": 0, 
	"dmg_gg": 0, 
	"dmg_st": 0
}
var global_bonus = {
	"money": 1, 
	"exp": 1
}
var global_debuffs = {
	"hand_fear": false
}
var add_time_spin = 0
var add_damage_spin = 0
var add_attacks_spin = 0
var add_hand_damage = 0
var add_hand_crit = 0
var hands_opens = {
	"slow": false, 
	"agility": false, 
	"blood": false
	}

var answer_1 = 0
var answer_2 = 0
var answer_3 = 0
var answer_4 = 0
var answer_5 = 0
var text_dialog = ""
var dialog_activate = false
var text_get_animated = false
var npc_name = ""
var npc_eng_name = ""
var text_speed = 0.05
var collision_npc = Vector2.ZERO
var qa_text = ""
var enemy_collision_name = "None"
var enemy_collision_stats = {
	"NAME": enemy_collision_name, 
	"NAMERUS": "", 
	"DMG": 0, 
	"HP": 0, 
	"DEF": 0, 
	"OSOBENNOSTI": "", 
	"OSOBENNOSTIRUS": "", 
	"RAGE": 0, 
	"REWARD_TEXT": ""
}
var enemy_list = []
var enemy_direct = "left"
var enemy_block_all = false
var current_support = {
	"Name": "None", 
	"Cost": 0, 
	"Fights": 0
}

var enemy_stats = {
	"HP": 100, 
	"ATTACK_COUNT": 1, 
	"RAGE": 1
}

var signal_create_fight_panel = false



var is_right_move_activate = false
var is_left_move_activate = false
var is_up_move_activate = false
var is_down_move_activate = false



var time = "day"

var stand_activate_activated = false

var hp_max = 100
var heart_points = 100
var expirience_points = 0
var level_points = 1
var money = 0
var euro = 0
var event_coins = 0
var talents_score = 0
var attacked = false
var dashed = false
var direct = "None"
var pre_bullet_direct = "None"
var blocked = false
var attack_activate = false
var block_glush = Timer.new()
var tea_timer = Timer.new()
var play_timer = Timer.new()
var parirovanie = Timer.new()
var grass_collect = Timer.new()
var player_direct = "left"
var stand_activated = false
var player_attack_activate = false
var barrage_activate = false
var combo_timer: Timer = Timer.new()
var combo_enemy_timer = Timer.new()
var default_attack_count = 0
var count_attacks = 0
var popadania = 0
var damage_for_player_counts = 0
var damage_for_enemy_counts = 0
var fight_timer = 0
var last_fight_area = ""
var item_arm_message_activate = false

var enemy_time_scale = 1.0

var time_erase = false
var time_stop = false

var player_pos_start_erase = Vector2.ZERO
var glush_enemy_timer = Timer.new()

func _ensure_autoload_timer(timer: Timer) -> void :
	if timer != null and timer.get_parent() != self:
		add_child(timer)

func _disconnect_timer_target(timer: Timer, target: Object, method: String) -> void :
	if timer == null or target == null:
		return
	if is_instance_valid(target) and timer.is_connected("timeout", target, method):
		timer.disconnect("timeout", target, method)

func start_combo_timer_for_enemy(enemy: Object, wait_time: float) -> void :
	if enemy == null:
		return
	_ensure_autoload_timer(combo_timer)
	_disconnect_timer_target(combo_timer, enemy, "do_this")
	combo_timer.connect("timeout", enemy, "do_this")
	combo_timer.wait_time = wait_time
	combo_timer.one_shot = true
	combo_timer.start()

func start_glush_enemy_timer(wait_time: float) -> void :
	_ensure_autoload_timer(glush_enemy_timer)
	glush_enemy_timer.wait_time = wait_time
	glush_enemy_timer.one_shot = true
	glush_enemy_timer.start()

func start_combo_enemy_timer_for_enemy(enemy: Object, wait_time: float) -> void :
	if enemy == null:
		return
	_ensure_autoload_timer(combo_enemy_timer)
	_disconnect_timer_target(combo_enemy_timer, enemy, "combo_enemy_end")
	combo_enemy_timer.connect("timeout", enemy, "combo_enemy_end")
	combo_enemy_timer.wait_time = wait_time
	combo_enemy_timer.one_shot = true
	combo_enemy_timer.start()

func disconnect_fight_timers_from(enemy: Object) -> void :
	_disconnect_timer_target(combo_timer, enemy, "do_this")
	_disconnect_timer_target(combo_enemy_timer, enemy, "combo_enemy_end")

func release_player_refs(player: Object) -> void :
	if player == null:
		return
	if GGPlayer == player:
		GGPlayer = null
	_disconnect_timer_target(nail_timer, player, "nail_plus")

func map_bounds_active() -> bool:
	return right_block_position.x > left_block_position.x and bottom_block_positon.y > top_block_position.y

func is_valid_map_position(pos: Vector2) -> bool:
	if is_nan(pos.x) or is_nan(pos.y) or is_inf(pos.x) or is_inf(pos.y):
		return false
	if map_bounds_active():
		var margin = 500.0
		if pos.x < left_block_position.x - margin or pos.x > right_block_position.x + margin:
			return false
		if pos.y < top_block_position.y - margin or pos.y > bottom_block_positon.y + margin:
			return false
	return true

func sync_player_pos_from_node(player: Node2D) -> void :
	if player == null or not is_instance_valid(player):
		return
	if not player.is_inside_tree() or fast_pos_change or loading:
		return
	var pos = player.global_position
	if is_valid_map_position(pos):
		player_pos = pos

func capture_player_pos_save(player: Node2D) -> void :
	if player == null or not is_instance_valid(player):
		return
	if not player.is_inside_tree() or fast_pos_change or loading:
		return
	var pos = player.global_position
	if is_valid_map_position(pos):
		player_pos_save = pos
	elif is_valid_map_position(player_pos):
		player_pos_save = player_pos

func apply_saved_player_position(player: Node2D) -> void :
	if player == null or not is_instance_valid(player):
		return
	if not player.is_inside_tree() or fast_pos_change or loading:
		return
	if player_pos_save == Vector2.ZERO:
		return
	if not is_valid_map_position(player_pos_save):
		return
	player.set_deferred("global_position", player_pos_save)

func persist_cyborg_battery_to_save() -> void :
	if race_number != 5 or not ("Cyborg" in other_save):
		return
	if other_save["Cyborg"][1][6] == "":
		return
	var parts = other_save["Cyborg"][1][6].split("/")
	if parts.size() < 2:
		return
	var remaining = float(parts[1])
	if "C_Battery" in Addition:
		remaining = max(0.0, float(Addition["C_Battery"]))
	if "C_Worched" in Addition and "C_ChargeStart" in Addition:
		if float(Addition["C_Worched"]) > float(Addition["C_ChargeStart"]):
			remaining = max(0.0, remaining - (float(Addition["C_Worched"]) - float(Addition["C_ChargeStart"])))
	if remaining <= 0.0:
		other_save["Cyborg"][1][6] = ""
		if "C_Battery" in Addition:
			Addition["C_Battery"] = 0.0
	else:
		other_save["Cyborg"][1][6] = parts[0] + "/" + str(stepify(remaining, 0.01))
		if "C_Battery" in Addition:
			Addition["C_Battery"] = remaining
	if "C_Worched" in Addition:
		Addition["C_Worched"] = 0.0

var fps_show_enabled = false

var enemy_health = 100

var player_block_attack = false



var quests = []
var complete_quests = []
var quest = {
	"AUTHOR": "", 
	"ID": 0, 
	"NAME": "", 
	"TREBOVANIA": ["", Vector2.ZERO], 
	"REWARD": [Vector2.ZERO], 
}
var signal_deleted_for_rechek = false
var signal_animation = false
var quest_animation_play = false
var id_for_check = 0
var podrobnosti_activate = false
var quest_panel_activate = false
var pizza_8_yes = false
var speedwagond_dialog_start = false



var item_name = ""
var reset_text_message = false

var mini_game_activate = false
var mini_true_game_complete = false
var mini_game_first_number = 0
var mini_game_second_number = 0



var player_block_all = false
var settings_activate = false
var qa_activate = false
var qa_text_activate = false
var max_default_attack_count = 3
var dostup_combo = true
var epitafia_enabled = false


var general_map_enabled = [1, 2, 3, 4]
var stands_panel_activate = false
var jesus_dialog_complete = false
var bubble_go_beyound_start_activate = false



var player_statistic = {




















		}
var money_indicator_cratco = false
var activate_codes = []
var general_codes = ["2ktgsubs,summerday,kakafkaloh,spidloh"]
var items_shop = []
var debugg_join = false
var teleport_charges = 0
var login = ""
var teleport_pos = "None"

var time_change = false
var count_change = 0

var tree_mini_game_collision = false
var Trash_obtained
var bubble_bey_stop = false



var is_saves_load = false
var saves_file = "user://NewEraSave.save"

var tutorial_array = []
var tutorial_text = ""
var tutorial_id = 0.0



var camera_speed = 7
var delta_counter = 0

var seconds_get_start = false
var day_night_animation_second = 0.0

var barrage_arm_counts = 0
var barrage_arm_collision = 0

var all_damage_tren = 0
var panel_help_tutor_enabled = false
var kd_end = false

var enabled_to_check_current_scene = true
var current_scene_name = ""
var general_music_position = 0
var last_music_animation = ""
var metka_tree_enabled = true

var db_sfx = - 5.0
var db_music = - 10.0
var music_enabled = true
var sfx_enabled = true

var run_activate = false
var run_scale = 1.0

var quest_complete = preload("res://Scenes/QuestComplete.tscn")

var is_money_loosed = false
var arm_barrage_count = 0

var camera_current_scale = Vector2(1, 1)

var last_scene = ""

var is_bubble_beyound_activate = false

var enemy_current_status = []
var enemy_panel_status = []

var stand_slots = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
var GGPlayer: Object
var loot_info = []
var other_save: Dictionary = {}
var fight_with = 0
var mih_speed = 1.0
var EnemyName = ""
var Addition: Dictionary = {"spin": 0, "balls": [true, true]}
var TournirEnemyStat = {
	"": 0
}
var BeatDownCharge: float = 0.0
var Stats = {}
var SoundsDa = {}
var LastGameSceneLink = ""
var TimerDa = 0.0
var donate = []
var stable = []

var MyID: String = ""

func complete_quest_check(id):
	var id_check

	if id_check != null:
		if General.check_selected_quests(General.quests[id_check]["ID"]):
			if General.quests[id_check]["STAND_TREBOVANIA"] != "" and General.quests[id_check]["TECNIC"] != "":
				if General.stand_index == General.quests[id_check]["STAND_TREBOVANIA"] and General.techic_index == General.quests[id_check]["TECNIC"]:
					quest_treb_check(id_check)
			elif General.quests[id_check]["STAND_TREBOVANIA"] != "" and General.quests[id_check]["TECNIC"] == "":
				if General.stand_index == General.quests[id_check]["STAND_TREBOVANIA"]:
					quest_treb_check(id_check)
			elif General.quests[id_check]["STAND_TREBOVANIA"] == "" and General.quests[id_check]["TECNIC"] != "":
				if General.techic_index == General.quests[id_check]["TECNIC"]:
					quest_treb_check(id_check)
			else:
				quest_treb_check(id_check)
				print("QQQQQQQ")
		id_check = 0

func quest_treb_check(i):
	if General.quests[i]["ID"] != 3 and General.quests[i]["ID"] != 3.3 and General.quests[i]["ID"] != 2 and General.quests[i]["ID"] != 2.2 and General.quests[i]["ID"] != 2.1:
		print(General.quests[i]["TREBOVANIA"])
		quest_complete(General.quests[i]["ID"], General.quests[i]["REWARD"], General.quests[i]["LAST_ETAP?"], General.quests[i]["TREBOVANIA"])
	elif General.quests[i]["ID"] == 3:
		if General.pizza_8_yes:
			quest_complete(General.quests[i]["ID"], General.quests[i]["REWARD"], General.quests[i]["LAST_ETAP?"], General.quests[i]["TREBOVANIA"])
	elif General.quests[i]["ID"] == 3.3:
		if General.mini_true_game_complete:
			quest_complete(General.quests[i]["ID"], General.quests[i]["REWARD"], General.quests[i]["LAST_ETAP?"], General.quests[i]["TREBOVANIA"])
	elif General.quests[i]["ID"] == 2:
		if General.money > 9999:
			quest_complete(General.quests[i]["ID"], General.quests[i]["REWARD"], General.quests[i]["LAST_ETAP?"], General.quests[i]["TREBOVANIA"])
	elif General.quests[i]["ID"] == 1:
		for b in range(General.houses.size()):
			if General.houses[i] == "100khouse":
				quest_complete(General.quests[i]["ID"], General.quests[i]["REWARD"], General.quests[i]["LAST_ETAP?"], General.quests[i]["TREBOVANIA"])
	elif General.quests[i]["ID"] == 2.2:
		if General.jesus_dialog_complete:
			quest_complete(General.quests[i]["ID"], General.quests[i]["REWARD"], General.quests[i]["LAST_ETAP?"], General.quests[i]["TREBOVANIA"])
	elif General.quests[i]["ID"] == 2.1:
		if General.tree_gold_mini_game_completed >= 5:
			quest_complete(General.quests[i]["ID"], General.quests[i]["REWARD"], General.quests[i]["LAST_ETAP?"], General.quests[i]["TREBOVANIA"])

func remove_status(status_id):
	for i in range(enemy_current_status.size()):
		if enemy_current_status[i] == status_id:
			enemy_current_status.remove(i)
			break

func add_stand_to_slot(slot_id):
	if slot_id < stand_slots.size():
		if stand_slots[slot_id] == 0 and stand_number != 0:
			var stand_slot_temp = stand_number
			stand_number = stand_slots[slot_id]
			stand_slots[slot_id] = stand_slot_temp
			stand_slot_temp = 0
	General.save_save()

func return_stand_from_slot(slot_id):
	if slot_id < stand_slots.size():
		if stand_slots[slot_id] != 0 and stand_number == 0:
			var stand_slot_temp = stand_slots[slot_id]
			stand_slots[slot_id] = stand_number
			stand_number = stand_slot_temp
			stand_slot_temp = 0
	General.save_save()

func restand_to_slot(slot_id):
	if slot_id < stand_slots.size():

			var stand_slot_temp = stand_slots[slot_id]
			stand_slots[slot_id] = stand_number
			stand_number = stand_slot_temp
			stand_slot_temp = 0
	General.save_save()

func tutorial_general_add(id: float, text):
	var tutorial = {
		"ID": id, 
		"Text": text
	}
	tutorial_array.append(tutorial)
	
func check_tutorial_array(id):
	for i in range(tutorial_array.size()):
		if tutorial_array[i]["ID"] == id:
			return i
			break
	return - 1
func tutorials_add():
	for i in range(46):
		if i == 0:
			tutorial_general_add(1.1, "Стрела - один из самых основных предметов игры. С помощью нее вы можете обрести собственный стенд. Найти ее можно как на улице, так и на прилавках магазина (ее стоимость покупки - 5000$, а продажи - 2500$).")
		elif i == 1:
			tutorial_general_add(1.2, "Диск - один из самых основных предметов игры, также, как и стрела. Действует обратно - сбрасывает стенд, давая вам возможность активировать стрелу повторно. Его, также как и стрелу, можно найти и среди улицы, и среди прилавков магазина. Стоимость та же - 5000$.")
		elif i == 2:
			tutorial_general_add(1.3, "Рокакака - активационный предмет, который найти можно только на прилавках магазина, и за солидную сумму в 25.000$ при покупке. С помощью нее вы можете заполучить стенд Soft & Wet. Пожалуйста, не путайте ее функционал с функционалом диска. Продать ее можно в два раза дешевле - за 12500$")
		elif i == 3:
			tutorial_general_add(1.4, "Стальной Шар - квестовый предмет. на данный момент он требуется только для квеста Джайро на обыкновенный спин. Найти можно как на улице, так и на прилавках магазина за 1750$. Продажа принесет вам 875$")
		elif i == 4:
			tutorial_general_add(1.5, "Пробка - квестовый предмет. используется только в квесте Джайро на обыкновенный спин. Купить / Продать нельзя. При использовании начнется мини-игра, в которой вы должны активировать ее повторно 5 раз, в момент, когда стрелка будет находится в зеленом участке. По выполнению мини-игры автоматически забирается, и выдается заряженная.")
		elif i == 5:
			tutorial_general_add(1.6, "Пицца - квестовый предмет. также, как и стальной шар, используется только в квесте Джайро на обыкновенный спин, а также можно использовать для того чтобы нанять джайро помощником, или купить у него за 100 пицц глаз святого трупа. Можно найти как на улице, так и в магазине, по цене 500$. Цена продажии - 250$")
		elif i == 6:
			tutorial_general_add(1.7, "Заряженная пробка - квестовый предмет. Ее нельзя ни использовать, ни продать. Нужна она для квеста Джайро на обыкновенный спин, и выдается только после прохождения мини-игры с обычной винной пробкой. Не подлежит торговле.")
		elif i == 7:
			tutorial_general_add(1.8, "Специальный Стальной Шар - квестовый предмет. Используется только в квесте Джайро на обыкновенный спин. Функционал практически такой же, как и у винной пробки, но сама мини-игра слегка усложненная. По выполнению вы выполняете условия последнего квеста Джайро на обыкновенный спин. Продать / Купить нельзя.")
		elif i == 8:
			tutorial_general_add(2.1, "Джотаро - бубубу")
		elif i == 9:
			tutorial_general_add(2.2, "Джонни - Персонаж, дающий вам возможность развить Tusk. Первый его квест (который нулевой по сути) требует 10К$, и с него вы начнете обучение. За всю линию квестов, которая пока в разработке, вы получите 3 активационных предмета, в сумме которые помогут развить ваш стенд до Tusk Act 4 (Рука Святого Трупа, Ребро Святого Трупа, Таз Святого Трупа, убийство истиного валентайна в турнире).")
		elif i == 10:
			tutorial_general_add(2.3, "Джайро - Персонаж, дающий вам возможность выучить технику Spin. Она требуется для второго квеста Джонни на Tusk Act 1. Техника также поможет вам в бою новыми способностями. Для достижения спина вам надо будет принести ему 8 пиццы, 5 стальных шаров, а также пройти 2 испытания с пробкой и спец.стальным шаром. После он даст вам задание на то чтобы вы убили врага в красных штанах не имея стенда, и использовав записку вы получите идеальное вращение")
		elif i == 11:
			tutorial_general_add(2.4, "Пуччи - Персонаж, дающий вам возможность эволюционировать ваш Shadow The World до The World за 200 сломанных дисков, а также может стать вашим помощником за 20 сломанных дисков")
		elif i == 12:
			tutorial_general_add(3.1, "Тестовый Враг - временный враг, который существует только для теста механик. При себе он имеет 3 вида атак - обычная, сильная, и бросок ножа. Первые две он комбинирует в 2-5 ударов, а нож бросает только на больших расстояниях. Сложность легкая, не представляет угрозы, особенно если вы - стендюзер. Кол-во здоровья - 75ХП. Шанс на блок / уворот мал.")
		elif i == 13:
			tutorial_general_add(3.2, "Хулиган - первый полноценный легкий враг. При себе всего 2 вида атак - сильная и обычная. Их он комбинирует в комбо от 1 до 3 ударов. Беспомощен на дальних расстояниях, но с небольшим шансом может увернутся от дальнего удара. Сложность очень легкая, даже если вы не стендюзер, победить его будет не трудно. Кол-во здоровья - 30ХП. Шанс на блок / уворот мал.")
		elif i == 14:
			tutorial_general_add(4.1, "Зе Ворлд - гуманодный стенд ближнего типа. Заполучить его можно с шансом 20% из стрелы. Имеет 3 способности (в будущем будет больше). 1 - Бросок ножа. В наличии 3 ножа, по истечению которых идет перезарядка. Наносят 3 урона. 2 - Остановка времени. Останавливает все, кроме себя на 9 секунд. Урон вдвое меньше. 3 - шквал ударов. В течении 4 секунд очень быстро атакует, в сумме при идеальных обстоятельствах нанося 12 урона.")
		elif i == 15:
			tutorial_general_add(4.2, "Голд Експериенс - гуманоидный стенд ближнего типа. Заполучить его можно с шансом 20% из стрелы. Имеет 3 способности (в будущем будет больше). 1 - Восстановление здоровья. Восстанавливает 10 очков здоровья. 2 - Шквал ударов. В течении 4 секунд очень быстро атакует, в сумме при идеальных обстоятельствах нанося 12 урона. 3 - Дерево. Генерирует дерево, которое подкидывает врага и наносит ему 6 урона. Для лучшего прицеливания создана метка, которая также может приближаться в зависимотси от позиции врага.")
		elif i == 16:
			tutorial_general_add(4.3, "Кинг Кримзон - гуманодный стенд ближнего типа. Заполучить его можно с шансом 20% из стрелы. Имеет 3 способности (в будущем будет больше). 1 - Вырез времени. Вырезает время на 8 секунд, перенаправляя врага в старую позицию, давая игроку возможность пассивно восстановить здоровье / атаковать неожиданно. 2 - Мощнейший удар. Делает большое отверстие в враге, нанося в сумме 8 пассивного урона. 3 - Эпитафия. Дает неуязвимость к следющему удару, после которого игрока перенесет сзади оглушенного врага.")
		elif i == 17:
			tutorial_general_add(4.4, "Таск Акт 1 - первая эволюционная форма таска. Заполучить его можно с шансом 100% из Руки Святого Трупа, которая дается за выполнение второго квеста джонни. имеет 2 способности (в будущем возможно будет больше). 1 - травы. Мгновенно восстанавливает небольшое кол-во ногтей, давая также восстановление на 5 очков здоровья. 2 - тройной выстрел заряженными ногтями. стреляет 3 раза ногтями со спином, которые при попадании наносят небольшой пассивный урон.")
		elif i == 18:
			tutorial_general_add(4.5, "Таск Акт 2 - вторая эволюционная форма таска. Заполучить его можно с шансом 100% развив Tusk Act 1 ребром святого трупа, которое дается за третий квест джонни. имеет 3 способности (в будущем возможно будет больше). 1 - травы. Мгновенно восстанавливает небольшое кол-во ногтей, давая также восстановление на 5 очков здоровья. 2 - выстрел черной дырой. стреляет 1 раз в пол, создавая черную дыру, которая преследует врага. При достижении наносит пассивный урон. 3 - тройной выстрел заряженными ногтями. стреляет 3 раза ногтями со спином, которые при попадании наносят небольшой пассивный урон.")
		elif i == 19:
			tutorial_general_add(4.6, "Таск Акт 3 - третья эволюционная форма таска. Заполучить его можно с шансом 100% развив Tusk Act 2 тазом святого трупа, которое дается за четвертый квест джонни. имеет 3 способности (в будущем возможно будет больше). 1 - травы. Мгновенно восстанавливает небольшое кол-во ногтей, давая также восстановление на 5 очков здоровья. 2 - тройной выстрел в тыл. создает черную дыру сзади врага путем выстрела в голову, и направляет туда еще 3 ногтя. 3 - шквал черных дыр. Запускает 1 ноготь, который наносит многократный урон путем создания множества черных дыр.")
		elif i == 20:
			tutorial_general_add(4.7, "Эхос Акт 0 - нулевая эволюционная форма эхоса. Заполучить его можно с шансом 20% из стрелы. Не имеет способностей. Можно сразу же развить до Эхос Акт 1, нажав на стенд вне боя, тем самым запустив мини-игру по разбитию яйца.")
		elif i == 21:
			tutorial_general_add(4.8, "Эхос Акт 1 - первая эволюционная форма эхоса. Заполучить его можно пройдя мини-игру с разбитием Эхос Акт 0. Имеет 2 способности (в будущем будет больше). 1 - Выстрел символом оглушения. При попадании по врагу наносит длительный пассивный урон звуком, оставляя небольшой след символа. 2 - шквал когтями. Наносит многократные удары когтями в течении 4 секунд, нанося 12 урона в лучшем случае.")
		elif i == 22:
			tutorial_general_add(4.9, "Софт Анд Вет - гуманодиный стенд ближнего типа. Заполучить можно из рокакаки с шансом 100%. Имеет 3 способности (в будущем будет больше). 1 - Запуск пузыря, который лишает зрения. При прикосновении к врагу накладывает слепоту на 3 секунды, полностью оглушая его, и сбрасывая блок. 2 - Go Beyound. За считанные секунды зарядки пузыря - выпускает мощный выстрел, наносящий 20 урона при прикосновении. Не пропадает, но после первого попадания больше не подлежит атаке. 3 - шквал ударов. В течении 4 секунд очень быстро атакует, в сумме при идеальных обстоятельствах нанося 12 урона.")
		elif i == 23:
			tutorial_general_add(5.0, "")
		elif i == 24:
			tutorial_general_add(6.1, "Игровые настройки - настройки связанные с игрой. В них вы можете настроить скорость камеры, масштаб камеры, включить/выключить отображение фпс, а также редактировать и настраивать другие игровые аспекты. Из особенностей там есть коды - определенные слова, после ввода которых вы получите награду, но вводить можно лишь один раз. Обычно эти коды публикуются в наших соц.сетях (Discord, Telegram, TikTok), но в будущем возможно вы сможете находить их непосредственно в игре.")
		elif i == 25:
			tutorial_general_add(6.2, "FAQ / ЧаВо - Часто задаваемые вопросы. Эта вкалдка содержит большую часть возможных вопросов игроков, которые возникнут при игре, а также ответы на них. Если вдруг вам не помогла вкладка туториалов - вкладка FAQ / ЧаВо точно должна помочь. В ином случае пишите нам в наши соц.сети (Discord, Telegram, TikTok)")
		elif i == 26:
			tutorial_general_add(6.5, "Настройка аудио - вкладка, в которой вы можете настроить громкость звуковых эффектов (SFX) и музыки (Music), а также выключить при надобности.")
		elif i == 28:
			tutorial_general_add(7.1, "В инвентарь можно зайти с помощью кнопочки меню в свободной игре. Сам инвентарь находится справа, и там расположены все существующие предметы игрока (И места придостаточно, ячеек около 72-ух!). Влево от инвентаря расположена статистика игрока (Максимальное здоровье, имеющийся стенд, имеющаяся техника) а также вход в хранилище стендов.")
		elif i == 30:
			tutorial_general_add(8.1, "Панель квеста делится на 3 части. Иконка квеста, автор квеста, а также название квеста. На иконке изображена минималистичная картинка, примерно отображающая квест. Немного правее от нее, белым цветом, написано название квеста. Ниже от названия, уже серым цветом, написан автор квеста. Тот, кто вам его и дал. При нажатии на панель откроются подробности о квесте. Подробнее о них расписали в вкладке туториала \"Подробности квеста\"")
		elif i == 31:
			tutorial_general_add(8.2, "Подробности квеста - окно, которое открывается при нажатии на панель квеста. В нем написано все, что может беспокоить игрока по поводу даного задания, а именно: Полное имя автора, полное название квеста, полные требования (предметы, стенды, техники, либо кастомное), а также полная награда (предметы, стенды, техники, либо кастомная).")
		elif i == 32:
			tutorial_general_add(8.3, "Выполнение квеста происходит в 2 этапа. 1 этап - выполнить условия квеста, которые описаны в подробностях, а также в диалоге при выдаче. Вам надо собрать n-нное кол-во предметов, наличие стендов / техник, либо же выполнить кастомное условие (допустим прохождение мини-игры, или разговор с другим нпс). После выполнения всех условий на квестовой панели появится зеленая галочка. Она - не только индикатор о уже выполенных условиях, а также прямая возможность завершить квест, и получить награду. Для этого просто нажмите на нее, и готово!")
		elif i == 33:
			tutorial_general_add(1.21, "Сломанный Диск - квестовый предмет. нужен для квестов Пуччи, в награду за которые вы можете получить диск с душой дио, или сделать его своим помощником.")
		elif i == 34:
			tutorial_general_add(1.9, "Рука Святого Трупа - одновременно и квестовый и активационный предмет. С помощью нее вы можете обрести Tusk Act 1. Получить ее можно у владельца Tusk - Джонни Джостара, выполнив второй квест по счету.")
		elif i == 35:
			tutorial_general_add(1.91, "Ребро Святого Трупа - одновременно и квестовый и активационный предмет. С помощью него вы можете развить Tusk Act 1 до Tusk Act 2. Получить его можно у Джонни Джостара, выполнив третий квест по счету.")
		elif i == 36:
			tutorial_general_add(1.92, "Таз Святого Трупа - одновременно и квестовый и активационный предмет. С помощью него вы можете развить Tusk Act 2 до Tusk Act 3. Получить его можно у Джонни Джостара, выполнив четвертый квест по счету.")
		elif i == 37:
			tutorial_general_add(2.5, "Странник - Промежуточный персонаж, который появляется только при наличии четвертого квеста Джонни на Tusk Act 3. Он внезапно появится среди боя, дав вам совет. Во время его присутсвия все замирает, поэтому угроза врага вам не грозит, но только во время вашего диалога с странником.")
		elif i == 38:
			tutorial_general_add(4.91, "Стар Платинум - гуманоидный стенд ближнего типа. Заполучить его можно из стрелы с шансом 20%. Имеет 3 способности (в будущем будет больше). 1 - Шквал ударов. В течении 4 секунд очень быстро атакует, в сумме при идеальных обстоятельствах нанося 12 урона. 2. 2 - Остановка времени. Останавливает все, кроме себя на 5 секунд. Урон вдвое меньше. 3 - Стар Фингер. Стар Платинум удлинняет свои пальцы, и загребает врага к себе при попадании. Наносит 5 единиц урона.")
		elif i == 39:
			tutorial_general_add(12.1, "Интерфейс - все кнопочки, которые находятся у вас на экране. В свободной игре он не большой. Джостик для движения, меню с инвентарем, счетчик денег, настройки, панель квестов, а также базовые кнопки для взаимодействия - ускорение, кнопка диалога (?), кнопка активации предмета (с значком пуск), а также кнопка активации стенда (S).")
		elif i == 40:
			tutorial_general_add(12.2, "В бою интерфейс каплю другой. Из него убраны кнопки меню, настроек, квеста, диалога, активации предмета, но зато добавлено немного новых. Кнопка блока (с щитом), кнопка обычной атаки (с прицелом), кнопка сильной атаки (с навороченным прицелом), кнопки способностей стендов (маленькие, и чуть выше остальных), и кнопки способнсотей техник (тоже маленькие, но чуть выше кнопок способнсотей стендов). Сверху добавлена полоска здоровья, и если у вас в бою имеется таск - индикатор ногтей.")
		elif i == 41:
			tutorial_general_add(12.3, "В тренировке интерфейс по большей части боевой, но есть пару но. Убрана полоска здоровья. В тренировке вам не могут нанести урон, даже атакующий тип врага. Вместо него, на том же месте, расположены 3 новые кнопки. Кнопка обратно - возвращает вас меню, из которого вы и попали в тренировку. Кнопка стенды, которая откроет панель выбора стендов, для теста в тренировке, а также Кнопка Техники, которая действует также, как и кнопка стендов, но вместо стендов - на выбор будут техники.")
		elif i == 42:
			tutorial_general_add(12.4, "Боевая Панель - окно, которое появляется при действии с врагом вне боя. В ней описана средняя статистика, имя, иконка врага, а также возможность вступить с ним в битву. О том, что означает статистика в боевой панели, и каким образом мы ее считаем - уже давно написано в вкладке FAQ из настроек.")
		elif i == 43:
			tutorial_general_add(10.1, "Магазин - место, где вы можете за внутриигровую валюту купить некоторые предметы. Также вы можете продать предметы, но уже в 2 раза дешевле. В данный момент магазин имеет лишь 5 видов предмета, и всего 1 вид валюты для покупки/продажи - игровые доллары. Как их заработать вы можете почитать в вкладке FAQ из настроек.")
		elif i == 44:
			tutorial_general_add(11.1, "Тренировка - место, где вы можете протренировать различные комбинации, либо же проверить некоторые стенды на способности, прежде чем проводить попытки их заполученя. Враг имеет бесконечное здоровье, так что можете использовать его как грушу для битья. Для выбора стенда/техники достаточно выбрать соответствующую кнопку, нажать на нее, и выбрать нужный вариант.")
		elif i == 45:
			tutorial_general_add(13, "На данный момент игра имеет одного разработчика который тянет весь проект на своей спине CyberElisei ака Meanil ака Melanin")
		
func create_support(name_: String, fights: int, cost: int):
	current_support = {
		"Name": name_, 
		"cost": cost, 
		"Fights": fights
	}
func items_shop_add():
	for i in range(7):
		if i == 0:
			var item_shop = {
				"NAME": "Стрела", 
				"COST": 500, 
				"DISCRIPTION": "очень ценный предмет. с помощью него вы можете заполучить стенд - особую способность для битв", 
				"ID": 0
			}
			items_shop.append(item_shop)
		elif i == 1:
			var item_shop = {
				"NAME": "Диск", 
				"COST": 500, 
				"DISCRIPTION": "не менее ценный предмет, но действует наоборот. забирает способность, что-бы вы могли получить новую.", 
				"ID": 1
			}
			items_shop.append(item_shop)
		elif i == 2:
			var item_shop = {
				"NAME": "Пицца", 
				"COST": 5, 
				"DISCRIPTION": "Pizza mozzarella! Pizza mozzarella! Rella rella rella, rella rella rella!", 
				"ID": 6
			}
			items_shop.append(item_shop)
		elif i == 3:
			var item_shop = {
				"NAME": "Сталь. Шар", 
				"COST": 30, 
				"DISCRIPTION": "Можно использовать как для бросков, так и для квестов. Эффективно.", 
				"ID": 10
			}
			items_shop.append(item_shop)
		elif i == 4:
			var item_shop = {
				"NAME": "Рокакака", 
				"COST": 3500, 
				"DISCRIPTION": "Сбрасывает вашу расу", 
				"ID": 4
			}
			items_shop.append(item_shop)
		elif i == 5:
			var item_shop = {
				"NAME": "Слом. диск", 
				"COST": 250, 
				"DISCRIPTION": "Диск который сломался.", 
				"ID": 2
			}
			items_shop.append(item_shop)
		elif i == 6:
			var item_shop = {
				"NAME": "Зол. Рока", 
				"COST": 10000, 
				"DISCRIPTION": "При использование не имея стенда дарует SOFT&WET(90%)\nWonder Of U(10% и если при себе > 20к$)", 
				"ID": 5
			}
			items_shop.append(item_shop)

func remove_code_from_general_code(code):
	for cod in general_codes:
		if cod == code:
			general_codes.remove(cod)




	
	
	

func merchant_spawn():
	random.randomize()
	var chances = random.randf()
	random.randomize()
	var type = ""
	var position = random.randi_range(0, 10) % 10
	print("шансы мерчанта " + str(chances))
	print("позиция мерчанта " + str(position))
	
	
	
	
	
	
	

	

	
	
	
	
func regen_hp_timer():
	if timer_health_regen.get_parent() != null:
		return
	if not timer_health_regen.is_connected("timeout", self, "regen_hp"):
		timer_health_regen.connect("timeout", self, "regen_hp")
	timer_health_regen.wait_time = 1
	timer_health_regen.one_shot = false
	add_child(timer_health_regen)
	timer_health_regen.start()
func regen_hp():
	var amount_health = 0
	var requim = 1
	if current_scene_name != "TournirSelect":
		if General.stand_number == 17:
			requim = 2
		if General.race_number == 0:
			amount_health = 0.001 * requim
		elif General.race_number == 1 and extra_heal > 0:
			amount_health = 0.0015 * requim + extra_heal
			extra_heal -= extra_heal / 10
		elif General.race_number == 1 and extra_heal == 0:
			amount_health = 0.002 * requim
		elif General.race_number == 2:
			amount_health = 0.00125 * requim
		elif General.race_number == 3:
			amount_health = 0.00225 * requim
		elif General.race_number == 4:
			amount_health = 0.0025 * requim


		if heart_points + amount_health * hp_max <= hp_max:
			heart_points += amount_health * hp_max * General.Stats["Regen"]
		elif heart_points + amount_health * hp_max >= hp_max:
			heart_points = hp_max
	else:
		pass

func _process(delta):

	TimerDa += delta
	if TimerDa >= 2:
		TimerDa = 0
		
		
		if "arrows_used" in player_statistic:
			if player_statistic["arrows_used"] >= 1000: AchievementGive(35)
		
		
		
		if money >= 10000: AchievementGive(15)
		if money >= 25000: AchievementGive(16)
		if money >= 100000: AchievementGive(17)
		if money >= 250000: AchievementGive(18)
		if money >= 1000000: AchievementGive(19)

		if ItemCount(5) >= 50:
			AchievementGive(31)
		if current_scene_name != "TrainingArena" and stand_number != 0: AchievementGive(32)
		
	
	
	
	

	
	
	
	if ("slow" in General.other_save) == false: General.other_save["slow"] = []

	if techic_number in [2, 1]:
		if not ("balls" in Addition):
			Addition["balls"] = [true, true]
	

	if Input.is_action_just_pressed("F11"):

		OS.window_fullscreen = not OS.window_fullscreen
func stand_power():
	var btsd = 0
	if General.techic_number == 7:
		btsd = 1
	match stand_number:
		0: stand_power = 1 + bonus_player["dmg_st"] + btsd
		1: stand_power = 2.25 + bonus_player["dmg_st"] + btsd
		2: stand_power = 2.25 + bonus_player["dmg_st"] + btsd
		3: stand_power = 1.2 + bonus_player["dmg_st"] + btsd
		4: stand_power = 1 + bonus_player["dmg_st"] + btsd
		5: stand_power = 1.2 + bonus_player["dmg_st"] + btsd
		6: stand_power = 1.1 + bonus_player["dmg_st"] + btsd
		7: stand_power = 1 + bonus_player["dmg_st"] + btsd
		8: stand_power = 2.6 + bonus_player["dmg_st"] + btsd
		9: stand_power = 2 + bonus_player["dmg_st"] + btsd
		10: stand_power = 2.8 + bonus_player["dmg_st"] + btsd
		11: stand_power = 2.5 + bonus_player["dmg_st"] + btsd
		12: stand_power = 1 + bonus_player["dmg_st"] + btsd
		13: stand_power = 1.8 + bonus_player["dmg_st"] + btsd
		14: stand_power = 2 + bonus_player["dmg_st"] + btsd
		15: stand_power = 2.5 + bonus_player["dmg_st"] + btsd
		16: stand_power = 3 + bonus_player["dmg_st"] + btsd
		17: stand_power = 4 + bonus_player["dmg_st"] + btsd
		18: stand_power = 2.5 + bonus_player["dmg_st"] + btsd
		19: stand_power = 2.25 + bonus_player["dmg_st"] + btsd
		20: stand_power = 2 + bonus_player["dmg_st"] + btsd
		21: stand_power = 3 + bonus_player["dmg_st"] + btsd
		22: stand_power = 2.3 + bonus_player["dmg_st"] + btsd
		23: stand_power = 3 + bonus_player["dmg_st"] + btsd
		24: stand_power = 2.75 + bonus_player["dmg_st"] + btsd
		25: stand_power = 2.25 + bonus_player["dmg_st"] + btsd
		26: stand_power = 2.4 + bonus_player["dmg_st"] + btsd
		27: stand_power = 2 + bonus_player["dmg_st"] + btsd
func player_power():
	var btd = 0
	if General.techic_number == 7:
		btd = 1
	add_hand_damage = bonus_player["dmg_gg"] + btd
	add_attacks_spin = 0
	add_hand_crit = 0
	add_damage_spin = 0
	add_time_spin = 0
func delete_support():
	if current_support["Fights"] == 1 or current_support["Name"] == "None":
		current_support = {
	"Name": "None", 
	"Cost": 0, 
	"Fights": 0
}
func _physics_process(_delta):
	
	
	if race_number == 5 and ("Cyborg" in other_save) == false:
		other_save["Cyborg"] = [[], [["", "", ""], "", "", "", "", "", "", "", "", ""]]
	
	
	if not ("spin" in General.Addition):
				General.Addition["spin"] = 0.0
	if Input.is_action_just_pressed("Z"):
		BeatDownCharge = 333
	delete_support()
	stand_power()
	player_power()
	if stand_number == 1:
		stand_index = "TheWorld"
		stand_direction_set = "Left"
	elif stand_number == 0:
		stand_index = "None"
	elif stand_number == 2:
		stand_index = "StarPlatinum"
		stand_direction_set = "Left"
	elif stand_number == 3:
		stand_index = "GoldExp"
		stand_direction_set = "Left"
	elif stand_number == 4:
		stand_index = "TuskAct1"
		stand_direction_set = "Left"
	elif stand_number == 5:
		stand_index = "TuskAct2"
		stand_direction_set = "Left"
	elif stand_number == 6:
		stand_index = "EhosAct1"
		stand_direction_set = "Right"
	elif stand_number == 7:
		stand_index = "EhosAct0"
		stand_direction_set = "Horizontal"
	elif stand_number == 8:
		stand_index = "KingCrimson"
		stand_direction_set = "Left"
	elif stand_number == 9:
		stand_index = "TuskAct3"
		stand_direction_set = "Left"
	elif stand_number == 10:
		stand_index = "Soft&Wet"
		stand_direction_set = "Left"
	elif stand_number == 11:
		stand_index = "TuskAct4"
		stand_direction_set = "Left"
	elif stand_number == 12:
		stand_index = "HzStand"
		stand_direction_set = "Left"
	elif stand_number == 13:
		stand_index = "KKDopio"
		stand_direction_set = "Right"
	elif stand_number == 14:
		stand_index = "ShadowTW"
		stand_direction_set = "Left"
	elif stand_number == 15:
		stand_index = "TWGH"
		stand_direction_set = "Left"
	elif stand_number == 16:
		stand_index = "TWOH"
		stand_direction_set = "Left"
	elif stand_number == 17:
		stand_index = "GER"
		stand_direction_set = "Left"
	elif stand_number == 18:
		stand_index = "SCRetro"
		stand_direction_set = "Left"
	elif stand_number == 19:
		stand_index = "SCRetroW"
		stand_direction_set = "Left"
	elif stand_number == 20:
		stand_index = "WhiteSnake"
		stand_direction_set = "Left"
	elif stand_number == 21:
		stand_index = "BallBreaker"
		stand_direction_set = "Left"
	elif stand_number == 22:
		stand_index = "CMoon"
		stand_direction_set = "Left"
	elif stand_number == 23:
		stand_index = "MIH"
		stand_direction_set = "Left"
	elif stand_number == 24:
		stand_index = "GER"
		stand_direction_set = "Left"
	elif stand_number == 25:
		stand_index = "D4C"
		stand_direction_set = "Left"
	elif stand_number == 26:
		stand_index = "WoU"
		stand_direction_set = "Left"
	elif stand_number == 27:
		stand_index = "HeirophantGreen"
		stand_direction_set = "Left"
		
		
		
		
		
		
	if techic_number == 0:
		techic_index = "None"
	elif techic_number == 1:
		techic_index = "SPIN"
	elif techic_number == 2:
		techic_index = "PERFECT SPIN"
	elif techic_number == 3:
		techic_index = "COMBAT MASTER"
	elif techic_number == 4:
		techic_index = "VAMPIRISM DIO"
	elif techic_number == 5:
		techic_index = "PILARMEN KARS"
	elif techic_number == 6:
		techic_index = "SWORDMASTER"
	if password == null:
		password = ""
	if build_version == null:
		build_version = 0.122
	if global_bonus == null:
		global_bonus = {
	"money": 1, 
	"exp": 1
}
	if sedwc_version == null:
		sedwc_version = 0
	if all_skins == null:
		all_skins = []
	if donate == null:
		donate = []
	if choose_skins == null:
		choose_skins = {
			"spin": "default"
		}
	if s_coins == null:
		s_coins = 0
	if talents == null:
		talents = {"race": [], "technic": [], "stand": []}
	if player_statistic == null:
		player_statistic = {}
	if kills == null:
		kills = 0
	if deaths == null:
		deaths = 0
	if quequ_achiev == null:
		quequ_achiev = []
	if mail == null:
		mail = ""
	if egg_coin == null:
		egg_coin = 0
	if play_time == null:
		play_time = 0
	if egg_lvl == null:
		egg_lvl = 1
	if egg_upgrade == null:
		egg_upgrade = {
	"power": 0, 
	"auto_count": 0, 
	"auto_power": 0, 
	"chance_double": 0
	}
	if timer_grass == null:
		timer_grass = 1
	if points == null:
		points = 0
	if make_dur == null:
		make_dur = false
	if loading == null:
		loading = false
	if smokes == null:
		smokes = []
	if day == null:
		day = 0
	if teleport_charges == null:
		teleport_charges = 0
	if grasses == null:
		grasses = []
	if cyborg_arms == null:
		cyborg_arms = 0
	if debugg_join == null:
		debugg_join = false
	if event_coins == null:
		event_coins = 0
	if talents_buff == null:
		talents_buff = {}
	if sb_items == null:
		sb_items = {
			"roka": 0, 
			"arrow": 0, 
			"disc": 0, 
			"gold_roka": 0, 
			"pizza": 0, 
			"broken_disk": 0
		}
	if bonus_player == null:
		bonus_player = {
	"health": 0, 
	"dmg_gg": 0, 
	"dmg_st": 0
	}
	if login == null:
		login = ""
	if limit_player == null:
		limit_player = {
	"hp": 0, 
	"dmg_gg": 0, 
	"dmg_st": 0
	}
	if twoh_complete_quest == null:
		twoh_complete_quest = {
	"blood": 0.0, 
	"arrow": false, 
	"jesus": false, 
	"eye": 0, 
	"arms": 0, 
	"pelvis": false, 
	"rib": false, 
	"bone": false
	}
	if race_number == null:
		race_number = 0
	if race_index == null:
		race_index = "human"
	if race_number == 0:
		race_index = "human"
	if race_number == 1:
		race_index = "vampire"
	if race_number == 2:
		race_index = "pilarmen"
	if race_number == 3:
		race_index = "evo pilarmen"
	if race_number == 4:
		race_index = "perfect creature"
	if race_number == 5:
		race_index = "cyborg"
	if throwing_spinb == null:
		throwing_spinb = 0
	if hands_opens == null:
		hands_opens = {
	"slow": false, 
	"agility": false, 
	"blood": false
		}
	if add_hand_crit == null:
		add_hand_crit = 0
	if tournir_record == null:
		tournir_record = 0
	if npc_dead_spin == null:
		npc_dead_spin = 0
	if techic_all == null:
		techic_all = []
	if houses == null:
		houses = ["Street"]
	if hous_contains == null:
		hous_contains = {
	"roof": "", 
	"facad": "", 
	"windows": ""
}
		print("zz")
	if current_support == null:
		current_support = {
	"Name": "None", 
	"Cost": 0, 
	"Fights": 0
}
	if talents_score == null:
		talents_score = 0
	if add_attacks_spin == null:
		add_attacks_spin = 0
	if add_damage_spin == null:
		add_attacks_spin = 0
	if add_time_spin == null:
		add_time_spin = 0
	if add_hand_damage == null:
		add_hand_damage = 0
	if quests == null:
		quests = []
	if complete_quests == null:
		complete_quests = []
	if level_points == null:
		level_points = 1
	if expirience_points == null:
		expirience_points = 0
	if stand_number == null:
		stand_number = 0
	if techic_number == null:
		techic_number = 0
	if items_inventory == null:
		items_inventory = [Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0)]
	if hp_max == null:
		hp_max = 100
	if mini_true_game_complete == null:
		mini_true_game_complete = false
	if money == null:
		money = 0
	if euro == null:
		euro = 0
	if pucci_money_quest == null:
		pucci_money_quest = 10000
	if speedwagond_dialog_start == null:
		speedwagond_dialog_start = false
	if camera_speed == null:
		camera_speed = 7
	if block_glush == null:
		block_glush = Timer.new()
	if tea_timer == null:
		tea_timer = Timer.new()
	if grass_collect == null:
		grass_collect = Timer.new()
	if glush_enemy_timer == null:
		glush_enemy_timer = Timer.new()
	if nail_timer == null:
		nail_timer = Timer.new()
	if camera_scale == null:
		camera_scale = Vector2(1, 1)
	if combo_enemy_timer == null:
		combo_enemy_timer = Timer.new()
	if combo_timer == null:
		combo_timer = Timer.new()
	if fps_show_enabled == null:
		fps_show_enabled = false
	if activate_codes == null:
		activate_codes = []
	if money_indicator_cratco == null:
		money_indicator_cratco = false
	if jesus_dialog_complete == null:
		jesus_dialog_complete = false
	if tree_gold_mini_game_completed == null:
		tree_gold_mini_game_completed = 0
	if expirience_points >= (10 * level_points) * 1.5 and level_points < 100:
		expirience_points -= (10 * level_points) * 1.5
		level_points += 1
		points += 1
	elif expirience_points >= (10 * level_points) * 1.5 and level_points >= 100 and level_points < 200:
		expirience_points -= (10 * level_points) * 1.5
		level_points += 1
		s_coins += 2
	if day_night_animation_second == null:
		day_night_animation_second = 0
	if enabled_to_check_current_scene:
		current_scene_name = get_tree().current_scene.name
	if time == null:
		time = "day"
	if db_music == null:
		db_music = - 10.0
	if db_sfx == null:
		db_sfx == - 5.0
	if music_enabled == null:
		music_enabled = true
	if sfx_enabled == null:
		sfx_enabled = true
	if stand_slots == null:
		stand_slots = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
	if is_money_loosed == null:
		is_money_loosed = false
	
	if General.run_activate:
		General.run_scale = 1.3
	else:
		General.run_scale = 1.0
	
	if stand_slots.size() < 12:
		for i in range(12 - stand_slots.size()):
			stand_slots.append(0)
		General.save_save()
	if nail_timer.is_stopped() and nail_count.count(1) < 10:
		nail_timer_start()
	if nail_count.size() > 10 or nail_count.count(10) > 10:
		for i in range(10 - nail_count.size()):
			nail_count.pop_back()
	audio_settings_check()
func learn_talent(id: int, steam: String):
	talents[str(steam)].append(id)
func find_talent(id: int, steam: String):
	for i in range(talents[str(steam)].size()):
		if talents[str(steam)][i] == id:
			return true
	return false
func update_stats():
	var bth: float = 0
	var HpByRace: float = 100
	Stats["MoveSpeed"] = 1.0
	Stats["DH"] = 0.0
	Stats["DP"] = 1.0
	Stats["Regen"] = 1.0
	Stats["D"] = 0.0
	
	if General.race_number == 5:
		Stats["C_Volume"] = 0.0
		if ("C_Charge" in General.Addition) == false: General.Addition["C_Charge"] = 0.0
		if ("C_bullets" in General.Addition) == false: General.Addition["C_bullets"] = 0
		if ("C_Battery" in General.Addition) == false: General.Addition["C_Battery"] = 0.0
		Stats["C_ChargeSpeed"] = 0.0
		Stats["C_max_bullets"] = 0
		Stats["C_ED"] = 1.0
		Stats["C_Chance"] = 0.0
		
		

		

	
	
		
		for i in General.other_save["Cyborg"][1][0]:
			if i == "4":
				Stats["C_Volume"] += 50
				
			elif i == "5":
				Stats["C_Volume"] += 75
			elif i == "9":
				Stats["C_ED"] *= 1.5
			elif i == "1":
				Stats["C_max_bullets"] += 75
		for i in General.other_save["Cyborg"][1].size() - 1:
			match i + 1:
				1, 2:
					Stats["C_Chance"] += 0.25
				3:
					if General.other_save["Cyborg"][1][i + 1] != "":
						if General.other_save["Cyborg"][1][6] != "" and (float(General.other_save["Cyborg"][1][6].split("/")[1]) >= 0):
							if General.other_save["Cyborg"][1][3] == "6":
								Stats["C_ChargeSpeed"] += 0.5
							elif General.other_save["Cyborg"][1][3] == "7":
								Stats["C_ChargeSpeed"] += 1.5

				
				
				
				
	
	
	if General.techic_number == 7:
		bth += 100
	
	
	match General.race_number:
		1: HpByRace = 125
		2: HpByRace = 150
		3: HpByRace = 175
		4: HpByRace = 200
	
	
	var AllBuffs = {}
	for i in General.talents["race"]:
		var Buffs = General.GetTalentInfo("race", i)[3]
		for badakaDA in Buffs:
			if badakaDA in AllBuffs:
				AllBuffs[badakaDA] += Buffs[badakaDA]
			else:
				AllBuffs[badakaDA] = Buffs[badakaDA]
	if "HP" in AllBuffs: bth += AllBuffs["HP"]
	if "MoveSpeed" in AllBuffs: Stats["MoveSpeed"] += (AllBuffs["MoveSpeed"] / 100)
	if "DamageHands" in AllBuffs: Stats["DH"] += AllBuffs["DamageHands"]
	if "DamageProcent" in AllBuffs: Stats["DP"] += AllBuffs["DamageProcent"] / 100
	if "Regen" in AllBuffs: Stats["Regen"] += AllBuffs["Regen"] / 100
	if "Rage" in AllBuffs:
		Stats["Rage"] = 0
		if not ("Rage" in General.Addition): General.Addition["Rage"] = 0.0
	else: Stats.erase("Rage")
	
	if "Rage+" in AllBuffs: Stats["Rage"] = 1
	if "LV" in AllBuffs: Stats["LV"] = 0
	else: Stats.erase("LVффффф")
	if "VB" in AllBuffs:
		Stats["VB"] = 0
		if not ("Blood" in General.Addition): General.Addition["Blood"] = 0.0
	else: Stats.erase("VB")
	if "VB+" in AllBuffs: Stats["VB"] = 1
	if "VB++" in AllBuffs: Stats["VB"] = 2
	
	if "BERSERK" in AllBuffs: Stats["BERSERK"] = true
	else: Stats.erase("BERSERK")


	if ("BERSERK" in General.Addition) and General.Addition["BERSERK"] == 1:
		Stats["DP"] *= 2.5
		Stats["D"] += 0.5
		Stats["MoveSpeed"] *= 1.5
	if ("RageMode" in General.Addition):
		Stats["DP"] *= 2.0
		Stats["MoveSpeed"] *= 1.4
	

	
	General.hp_max = HpByRace + General.bonus_player["health"] + bth
func audio_settings_check():
	var bus_sfx = AudioServer.get_bus_index("SFX")
	var bus_mus = AudioServer.get_bus_index("Music")
	AudioServer.set_bus_mute(bus_sfx, not sfx_enabled)
	AudioServer.set_bus_mute(bus_mus, not music_enabled)
	AudioServer.set_bus_volume_db(bus_sfx, db_sfx)
	AudioServer.set_bus_volume_db(bus_mus, db_music)

func saves_exist_check():
	var f = File.new()
	if f.file_exists(saves_file) == false:
		save_save()

func caesar_cipher_simple(text: String, shift: int) -> String:
	var result = []
	result.resize(text.length())
	
	for i in range(text.length()):
		var chari = text[i]
		var char_code = chari.ord_at(0)
		
		if chari >= "0" and chari <= "9":
			
			var num = char_code - 48
			num = (num + shift) % 10
			if num < 0:
				num += 10
			result[i] = char(48 + num)
		
		elif chari >= "A" and chari <= "Z":
			
			var code = char_code - 65
			code = (code + shift) % 26
			if code < 0:
				code += 26
			result[i] = char(65 + code)
		
		elif chari >= "a" and chari <= "z":
			
			var code = char_code - 97
			code = (code + shift) % 26
			if code < 0:
				code += 26
			result[i] = char(97 + code)
		
		else:
			
			result[i] = chari
	
	return result.join("")

func generate_cloud_save_id_simple() -> String:
	randomize()
	
	
	caesar_cipher_shift = randi() % 25 + 1
	
	var id_parts = []
	
	
	if login != "":
		var encrypted_login = caesar_cipher_simple(login, caesar_cipher_shift)
		id_parts.append(encrypted_login)
	else:
		id_parts.append("player")
	
	
	var random_num = randi() % 1000000 + 1
	id_parts.append(str(random_num))
	
	
	id_parts.append(str(caesar_cipher_shift))
	
	
	var timestamp = OS.get_unix_time() % 1000000
	id_parts.append(str(timestamp))
	
	
	github_save_id = "_".join(id_parts)
	
	
	github_save_id = github_save_id.replace("/", "-").replace("\\", "-").replace(":", "-")
	
	print("Generated Cloud ID: ", github_save_id)
	return github_save_id
func prepare_save_data() -> Dictionary:
	var save_data = {
		"version": "1.0", 
		"save_id": github_save_id, 
		"login": login, 
		"items_inventory": items_inventory, 
		"stand_number": stand_number, 
		"techic_all": techic_all, 
		"techic_number": techic_number, 
		"hp_max": hp_max, 
		"level_points": level_points, 
		"expirience_points": expirience_points, 
		"quests": quests, 
		"complete_quests": complete_quests, 
		"money": money, 
		"euro": euro, 
		"play_time": play_time, 
		"day": day, 
		"egg_coin": egg_coin, 
		"egg_lvl": egg_lvl, 
		"egg_upgrade": egg_upgrade, 
		"stand_slots": stand_slots, 
		"houses": houses, 
		"hous_contains": hous_contains, 
		"race_number": race_number, 
		"twoh_complete_quest": twoh_complete_quest, 
		"talents_score": talents_score, 
		"timestamp": OS.get_datetime()
	}
	return save_data

func save_to_github():
	if not cloud_save_enabled or GITHUB_TOKEN == "YOUR_GITHUB_TOKEN_HERE":
		print("Cloud save is disabled or token not configured")
		return
	
	if github_save_id == "":
		generate_cloud_save_id_simple()
	
	var save_data = prepare_save_data()
	var json_data = to_json(save_data)
	
	var headers = [
		"Authorization: token %s" % GITHUB_TOKEN, 
		"User-Agent: Godot-Cloud-Save", 
		"Content-Type: application/json"
	]
	
	var body = {
		"message": "Game save: %s" % github_save_id, 
		"content": json_data.to_utf8().base64_encode()
	}
	
	var http_request = HTTPRequest.new()
	add_child(http_request)
	http_request.connect("request_completed", self, "_on_save_to_github_completed")
	
	var error = http_request.request(
		GITHUB_API_URL, 
		headers, 
		true, 
		HTTPClient.METHOD_PUT, 
		to_json(body)
	)
	
	if error != OK:
		print("Error sending save request: ", error)
		http_request.queue_free()

func _on_save_to_github_completed(result: int, response_code: int, headers: PoolStringArray, body: PoolByteArray):
	print("Cloud save completed. Response code: ", response_code)
	
	for child in get_children():
		if child is HTTPRequest:
			child.queue_free()
	
	if response_code == 200 or response_code == 201:
		print("Save successfully uploaded to GitHub")
		message_spawn("Center", "Сохранение загружено в облако")
	else:
		print("Failed to upload save. Response: ", body.get_string_from_utf8())
		message_spawn("Center", "Ошибка облачного сохранения")

func load_from_github():
	if not cloud_save_enabled or GITHUB_TOKEN == "YOUR_GITHUB_TOKEN_HERE":
		print("Cloud save is disabled or token not configured")
		return false
	
	var headers = [
		"Authorization: token %s" % GITHUB_TOKEN, 
		"User-Agent: Godot-Cloud-Save"
	]
	
	var http_request = HTTPRequest.new()
	add_child(http_request)
	http_request.connect("request_completed", self, "_on_load_from_github_completed")
	
	var error = http_request.request(
		GITHUB_API_URL, 
		headers, 
		true, 
		HTTPClient.METHOD_GET
	)
	
	if error != OK:
		print("Error sending load request: ", error)
		http_request.queue_free()
		return false
	
	return true

func _on_load_from_github_completed(result: int, response_code: int, headers: PoolStringArray, body: PoolByteArray):
	print("Cloud load completed. Response code: ", response_code)
	
	for child in get_children():
		if child is HTTPRequest:
			child.queue_free()
	
	if response_code == 200:
		var json = JSON.parse(body.get_string_from_utf8())
		if json.error == OK:
			var response = json.result
			if response and response.has("content"):
				var content = response["content"]
				var decoded_content = Marshalls.base64_to_utf8(content)
				var save_json = JSON.parse(decoded_content)
				if save_json.error == OK:
					var save_data = save_json.result
					if save_data:
						apply_cloud_save_data(save_data)
						print("Save successfully loaded from GitHub")
						message_spawn("Center", "Сохранение загружено из облака")
						return
	
	print("Failed to load save from GitHub")
	message_spawn("Center", "Ошибка загрузки из облака")

func apply_cloud_save_data(save_data: Dictionary):
	
	if save_data.has("save_id"):
		github_save_id = save_data["save_id"]
	
	
	items_inventory = save_data.get("items_inventory", items_inventory)
	stand_number = save_data.get("stand_number", stand_number)
	money = save_data.get("money", money)
	quests = save_data.get("quests", quests)
	
	
	hp_max = save_data.get("hp_max", hp_max)
	level_points = save_data.get("level_points", level_points)
	expirience_points = save_data.get("expirience_points", expirience_points)
	
	
	techic_number = save_data.get("techic_number", techic_number)
	techic_all = save_data.get("techic_all", techic_all)
	
	
	var optional_keys = [
		"euro", "play_time", "day", "egg_coin", "egg_lvl", 
		"equip_slots", "stand_slots", "houses", "login"
	]
	
	for key in optional_keys:
		if save_data.has(key):
			set(key, save_data[key])
	
	
	save_save()
	message_spawn("Center", "Облачное сохранение загружено!")
	
	print("Cloud save applied: ", save_data.size(), " fields loaded")
	return true

func save_save_extended(use_cloud: bool = false):
	if current_scene_name != "TrainingArena":
		var f = File.new()
		if f.open(saves_file, File.WRITE) == OK:
			f.store_var(items_inventory)
			f.store_var(stand_number)
			f.store_var(techic_all)
			f.store_var(techic_number)
			f.store_var(hp_max)
			f.store_var(level_points)
			f.store_var(expirience_points)
			f.store_var(quests)
			f.store_var(complete_quests)
			f.store_var(mini_true_game_complete)
			f.store_var(money)
			f.store_var(euro)
			f.store_var(pucci_money_quest)
			f.store_var(speedwagond_dialog_start)
			f.store_var(camera_speed)
			f.store_var(camera_scale)
			f.store_var(fps_show_enabled)
			f.store_var(activate_codes)
			f.store_var(money_indicator_cratco)
			f.store_var(jesus_dialog_complete)
			f.store_var(tree_gold_mini_game_completed)
			f.store_var(day_night_animation_second)
			f.store_var(time)
			f.store_var(music_enabled)
			f.store_var(sfx_enabled)
			f.store_var(db_music)
			f.store_var(db_sfx)
			f.store_var(stand_slots)
			f.store_var(is_money_loosed)
			f.store_var(add_damage_spin)
			f.store_var(add_hand_damage)
			f.store_var(add_hand_crit)
			f.store_var(add_time_spin)
			f.store_var(add_attacks_spin)
			f.store_var(talents_score)
			f.store_var(houses)
			f.store_var(tournir_record)
			f.store_var(hands_opens)
			f.store_var(hous_contains)
			f.store_var(race_index)
			f.store_var(race_number)
			f.store_var(twoh_complete_quest)
			f.store_var(event_coins)
			f.store_var(talents_buff)
			f.store_var(bonus_player)
			f.store_var(limit_player)
			f.store_var(current_support)
			f.store_var(teleport_charges)
			f.store_var(cyborg_arms)
			f.store_var(login)
			f.store_var(sb_items)
			f.store_var(debugg_join)
			f.store_var(timer_grass)
			f.store_var(grasses)
			f.store_var(day)
			f.store_var(smokes)
			f.store_var(loading)
			f.store_var(points)
			f.store_var(egg_coin)
			f.store_var(egg_lvl)
			f.store_var(egg_upgrade)
			f.store_var(other_save)
			f.store_var(play_time)
			
			f.store_var(cloud_save_enabled)
			f.store_var(github_save_id)
			f.store_var(caesar_cipher_shift)
			f.store_var(acs.achievements)

			f.store_var(kills)
			f.store_var(deaths)
			f.store_var(quequ_achiev)
			f.store_var(player_statistic)
			f.store_var(s_coins)
			f.store_var(all_skins)
			f.store_var(choose_skins)
			f.store_var(talents)
			f.store_var(LastToutnamentLvl)
			f.store_var(MyID)
			f.store_var(sedwc_version)
			f.store_var(donate)
			f.store_var(global_bonus)
			f.close()
	
	if use_cloud and cloud_save_enabled:
		save_to_github()

func save_save():
	save_save_extended(true)

func load_save():
	var f = File.new()
	if f.file_exists(saves_file):
		if f.open(saves_file, File.READ) == OK:
			items_inventory = f.get_var()
			stand_number = f.get_var()
			techic_all = f.get_var()
			techic_number = f.get_var()
			hp_max = f.get_var()
			level_points = f.get_var()
			expirience_points = f.get_var()
			quests = f.get_var()
			complete_quests = f.get_var()
			mini_true_game_complete = f.get_var()
			money = f.get_var()
			euro = f.get_var()
			pucci_money_quest = f.get_var()
			speedwagond_dialog_start = f.get_var()
			camera_speed = f.get_var()
			camera_scale = f.get_var()
			fps_show_enabled = f.get_var()
			activate_codes = f.get_var()
			money_indicator_cratco = f.get_var()
			jesus_dialog_complete = f.get_var()
			tree_gold_mini_game_completed = f.get_var()
			day_night_animation_second = f.get_var()
			time = f.get_var()
			music_enabled = f.get_var()
			sfx_enabled = f.get_var()
			db_music = f.get_var()
			db_sfx = f.get_var()
			stand_slots = f.get_var()
			is_money_loosed = f.get_var()
			add_damage_spin = f.get_var()
			add_hand_damage = f.get_var()
			add_hand_crit = f.get_var()
			add_time_spin = f.get_var()
			add_attacks_spin = f.get_var()
			talents_score = f.get_var()
			houses = f.get_var()
			tournir_record = f.get_var()
			hands_opens = f.get_var()
			hous_contains = f.get_var()
			race_index = f.get_var()
			race_number = f.get_var()
			twoh_complete_quest = f.get_var()
			event_coins = f.get_var()
			talents_buff = f.get_var()
			bonus_player = f.get_var()
			limit_player = f.get_var()
			current_support = f.get_var()
			teleport_charges = f.get_var()
			cyborg_arms = f.get_var()
			login = f.get_var()
			sb_items = f.get_var()
			debugg_join = f.get_var()
			timer_grass = f.get_var()
			grasses = f.get_var()
			day = f.get_var()
			smokes = f.get_var()
			loading = f.get_var()
			points = f.get_var()
			egg_coin = f.get_var()
			egg_lvl = f.get_var()
			egg_upgrade = f.get_var()
			other_save = f.get_var()
			play_time = f.get_var()
			
			cloud_save_enabled = f.get_var()
			github_save_id = f.get_var()
			caesar_cipher_shift = f.get_var()
			acs.achievements = f.get_var()
			kills = f.get_var()
			deaths = f.get_var()
			quequ_achiev = f.get_var()
			player_statistic = f.get_var()
			s_coins = f.get_var()
			all_skins = f.get_var()
			choose_skins = f.get_var()
			talents = f.get_var()
			LastToutnamentLvl = int(str(f.get_var()))
			MyID = str(f.get_var())
			sedwc_version = f.get_var()
			donate = f.get_var()
			global_bonus = f.get_var()
			if MyID in ["", "null", "Null"]:
				MyID = ""
				for i in 9:
					randomize()
					MyID += str(int(rand_range(0, 10)))
			f.close()
	print("        было : " + str(items_inventory))
	for i in range(items_inventory.size() - 1, - 1, - 1):
		if items_inventory[i].x == 0:
			items_inventory.remove(i)
		else: break
	print("        стало : " + str(items_inventory))
func toggle_cloud_save(enabled: bool):
	cloud_save_enabled = enabled
	if enabled and github_save_id == "":
		generate_cloud_save_id_simple()
		print("Cloud save enabled with ID: ", github_save_id)
		save_save()


func add_quest(author, id, name, trebovania, reward, stand, rusname, rusauthor, russtand, is_last, technic, rustechnic, custom_treb, custom_reward):
	quest = {
			"AUTHOR": author, 
			"ID": id, 
			"NAME": name, 
			"TREBOVANIA": trebovania, 
			"REWARD": reward, 
			"IDNAME": 0, 
			"STAND_TREBOVANIA": stand, 
			"RUS_NAME": rusname, 
			"RUS_AUTHOR": rusauthor, 
			"RUS_STAND_TREB": russtand, 
			"LAST_ETAP?": is_last, 
			"TECNIC": technic, 
			"TECNIC_RUS": rustechnic, 
			"CUSTOM_TREB": custom_treb, 
			"CUSTOM_REW": custom_reward
		}
	quests.append(quest)
	id_set()
	save_save()
	General.message_spawn("Quest", "+ новый квест")
func quest_complete(id, reward, last, trebovania):
		General.AchievementGive(28)
		print("QUEST_COMPLETE_FINAL")
		if not last:
			complete_quests.append(id)
		else:
			var quests_copy = complete_quests.duplicate()
			var indices_to_remove = []
			for i in range(quests_copy.size()):
				if floor(quests_copy[i]) == floor(id):
					quests_copy[i] = 0
			for q in range(quests_copy.size()):
				if quests_copy[q] != 0:
					indices_to_remove.append(quests_copy[q])
			complete_quests = indices_to_remove
			indices_to_remove = []
		General.signal_deleted_for_rechek = true
		General.signal_animation = true
		for p in range(trebovania.size()):
			print(trebovania[p].x)
			print("Y" + str(trebovania[p].y))
			remove_item(trebovania[p].x, trebovania[p].y, 1)
		for q in range(reward.size()):
			print(reward)
			add_item(reward[q].x, reward[q].y, 1)
		for i in range(quests.size()):
			if quests[i]["ID"] == id:
				quests.remove(i)
				break
		if id != 3.3 and id != 2 and id != 4 and id != 2.1:
			pass
		elif id == 3.3:
			if General.techic_index == "None" and General.techic_all.find(1) == - 1:
					General.techic_number = 1
					General.mini_true_game_complete = false
					General.techic_all.append(1)
			elif General.techic_index != "None" and General.techic_all.find(1) == - 1:
					General.techic_all.append(1)
		elif id == 2:
			General.money -= 10000
		elif id == 4:
			General.timer_pucci_start(60)
			General.pucci_money_quest -= 2000
			General.money_change(2000)
		elif id == 2.1:
			General.tree_gold_mini_game_completed = 0
		id_set()
		save_save()
		
		

func quest_delete(id, last):
		if not last:
			complete_quests.append(id)
		else:
			var quests_copy = complete_quests.duplicate()
			var indices_to_remove = []
			for i in range(quests_copy.size()):
				if floor(quests_copy[i]) == floor(id):
					quests_copy[i] = 0
			for q in range(quests_copy.size()):
				if quests_copy[q] != 0:
					indices_to_remove.append(quests_copy[q])
			complete_quests = indices_to_remove
			indices_to_remove = []
		General.signal_deleted_for_rechek = true
		for i in range(quests.size()):
			if quests[i]["ID"] == id:
				quests.remove(i)
				break
		id_set()
		save_save()

func full_quest_delete(id):
	General.signal_deleted_for_rechek = true
	for i in range(quests.size()):
		if quests[i]["ID"] == id:
			quests.remove(i)
			break
	var quests_copy = complete_quests.duplicate()
	var indices_to_remove = []
	for i in range(quests_copy.size()):
		if quests_copy[i] <= id:
			quests_copy[i] = 0
	for q in range(quests_copy.size()):
		if quests_copy[q] != 0:
			indices_to_remove.append(quests_copy[q])
	complete_quests = indices_to_remove.duplicate()
	indices_to_remove = []
	id_set()
	save_save()
	General.message_spawn("Quest", "некоторые квесты были удалены")

func check_selected_quests(id):
	print("CheckStart")
	var idx = search_id(id)
	if idx != - 1:
		var count_treb_completed = 0
		for q in range(quests[idx]["TREBOVANIA"].size()):
			print("CheckCount")
			check_array_counts(quests[idx]["TREBOVANIA"][q].x - 1, quests[idx]["TREBOVANIA"][q].y)
			var checks = check_array_counts(quests[idx]["TREBOVANIA"][q].x - 1, quests[idx]["TREBOVANIA"][q].y)
			if checks != - 1:
				count_treb_completed += 1
				print("Check Completed")
			else:
				print("NotCompleted")
		if count_treb_completed == quests[idx]["TREBOVANIA"].size():
			return true
			print("CHECK" + str(count_treb_completed))
			print(quests[idx]["TREBOVANIA"].size())
		else:
			return false
			print(quests[idx]["TREBOVANIA"].size())
	else:
		return false
	save_save()

func id_set():
	for i in range(quests.size()):
		quests[i]["IDNAME"] = i
	save_save()

func search_id(id):
	for i in range(quests.size()):
		if quests[i]["ID"] == id:
			return i
			print("ID" + str(i))
	return - 1
	print("SEARCH ID FALSE")
func check_internet_connection():
	var http = HTTPRequest.new()
	add_child(http)
	
	http.request("https://www.google.com")
	var result = yield(http, "request_completed") as Array
	
	http.queue_free()
	
	if result[1] == 200:
		is_online = true
		print("Интернет подключен")
	else:
		is_online = false
		print("Интернет не подключен")
	
	return is_online
func _ready():
	last_fight_area = ""
	_ensure_autoload_timer(combo_timer)
	_ensure_autoload_timer(combo_enemy_timer)
	_ensure_autoload_timer(glush_enemy_timer)
	
	load_save()
	play_time_timer(60)
	check_array_invent_zero()
	enemy_add()
	items_shop_add()
	saves_exist_check()
	tutorials_add()
	timer_grass_collect(300)
	load_save()
	yield(get_tree().create_timer(0.3), "timeout")









func GenerateSCoinsCode(ID: String, Login: String, amount: int) -> String:
	var chars = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"
	var promo = ""
	
	var rng = RandomNumberGenerator.new()
	
	
	var id_value = ID if ID != "" else "empty"
	var login_value = Login if Login != "" else "empty"
	
	
	var id_hash = id_value.hash()
	var login_hash = login_value.hash()
	
	
	for i in range(12):
		
		var seed_value = (id_hash * 1000000) + (login_hash * 1000) + (amount * 100) + (i * 7919)
		rng.seed = abs(seed_value)
		promo += chars[rng.randi() % chars.length()]
	
	return promo
func get_donate_level(bonus_type: String) -> int:
	if bonus_type == "money":
		if General.donate.find("money3") != - 1:
			return 4
		elif General.donate.find("money2") != - 1:
			return 3
		elif General.donate.find("money1") != - 1:
			return 2
		elif General.donate.find("money0") != - 1:
			return 1
			
	elif bonus_type == "exp":
		if General.donate.find("exp3") != - 1:
			return 4
		elif General.donate.find("exp2") != - 1:
			return 3
		elif General.donate.find("exp1") != - 1:
			return 2
		elif General.donate.find("exp0") != - 1:
			return 1
	elif bonus_type == "luck":
		if General.donate.find("luck3") != - 1:
			return 4
		elif General.donate.find("luck2") != - 1:
			return 3
		elif General.donate.find("luck1") != - 1:
			return 2
		elif General.donate.find("luck0") != - 1:
			return 1
			
	return 0

func money_change(amount):
	var level = get_donate_level("money")
	var bonus = level * 0.1
	var multi = 1.0 + bonus
	
	if amount > 0:
		General.money += amount * multi
	else:
		General.money += amount

func exp_change(amount):
	var level = get_donate_level("exp")
	var bonus = level * 0.1
	var multi = 1.0 + bonus
	
	if amount > 0:
		General.expirience_points += amount * multi
	else:
		General.expirience_points += amount
	return amount * multi

func DecodeSCoinsCode(promo_code: String, ID: String, Login: String) -> int:
	if promo_code.length() != 12:
		return - 1
	
	var chars = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"
	
	var id_value = ID if ID != "" else "empty"
	var login_value = Login if Login != "" else "empty"
	
	var id_hash = id_value.hash()
	var login_hash = login_value.hash()
	
	
	for amount in range(1, 10001):
		var rng = RandomNumberGenerator.new()
		var test_code = ""
		
		for i in range(12):
			var seed_value = (id_hash * 1000000) + (login_hash * 1000) + (amount * 100) + (i * 7919)
			rng.seed = abs(seed_value)
			test_code += chars[rng.randi() % chars.length()]
		
		if test_code == promo_code:
			return amount
	
	return - 1
func enemy_add():
	for i in range(4):
		if i == 0:
			var enemy_stats = {
				"HP": 75, 
				"ATTACK_COUNT": 3, 
				"RAGE": 1.5
			}
			enemy_list.append(enemy_stats)
		if i == 1:
			var enemy_stats = {
				"HP": 999999999, 
				"ATTACK_COUNT": 0, 
				"RAGE": 0
			}
			enemy_list.append(enemy_stats)
		if i == 2:
			var enemy_stats = {
				"HP": 30, 
				"ATTACK_COUNT": 2, 
				"RAGE": 1
			}
			enemy_list.append(enemy_stats)
		if i == 3:
			var enemy_stats = {
				"HP": 750, 
				"ATTACK_COUNT": 3, 
				"RAGE": 3.5
			}
			enemy_list.append(enemy_stats)

func check_array_invent_zero():
	for i in range(0, 72):
		if items_inventory.size() >= i + 1:
			if items_inventory[i].x == 0 and items_inventory[i].y != 0:
				items_inventory[i].y = 0

func check_array(item_index_check):
	check_array_invnet = - 1
	for i in items_inventory.size():
			if items_inventory[i].x == item_index_check + 1:
				check_array_invnet = i
				return i
				break
			else:
				check_array_invnet = - 1

	
	return - 1

func check_array_counts(item_index_check, item_count):
	for i in range(0, 72):
		if items_inventory.size() >= i + 1:
			if items_inventory[i].x == item_index_check + 1 and items_inventory[i].y >= item_count:
				return i
				print("CHECKITEMS3" + str(item_index_check))
				print("CHECKITEMS2" + str(item_count))
				print("CHECKITEMS1" + str(i))
	return - 1
	print("NO")

func ItemCount(ItemIndex: int) -> int:
	for i in items_inventory.size(): if items_inventory[i].x == ItemIndex + 1: return items_inventory[i].y
	return 0

func add_item(item_index, item_count, message_visible = 1):
	if get_tree().current_scene.name != "Shop" and get_tree().current_scene.name != "SpidwagonShop":
		if item_index == 0:
			item_name += "\n+ Стрелы: " + str(item_count)
		elif item_index == 1:
			item_name += "\n+ Диски: " + str(item_count)
		elif item_index == 2:
			item_name += "\n+ Сломанные Диски: " + str(item_count)
		elif item_index == 3:
			item_name += "\n+ Стрелы удачи: " + str(item_count)
		elif item_index == 4:
			item_name += "\n+ Рокакаки: " + str(item_count)
		elif item_index == 5:
			item_name += "\n+ Золотые Рокакаки: " + str(item_count)
		elif item_index == 6:
			item_name += "\n+ Пиццы: " + str(item_count)
		elif item_index == 7:
			item_name += "\n+ Руки Святого Трупа: " + str(item_count)
		elif item_index == 8:
			item_name += "\n+ Стрелы реквиема: " + str(item_count)
		elif item_index == 9:
			item_name += "\n+ Ребра Святого Трупа: " + str(item_count)
		elif item_index == 10:
			item_name += "\n+ Стальные Шары: " + str(item_count)
		elif item_index == 11:
			item_name += "\n+ Пробки: " + str(item_count)
		elif item_index == 12:
			item_name += "\n+ Заряженные Пробки: " + str(item_count)
		elif item_index == 13:
			item_name += "\n+ Особые Стальные Шары: " + str(item_count)
		elif item_index == 14:
			item_name += "\n+ Таз Святого Трупа: " + str(item_count)
		elif item_index == 15:
			item_name += "\n+ Записка с секретом спина: " + str(item_count)
		elif item_index == 16:
			item_name += "\n+ Глаз святого трупа: " + str(item_count)
		elif item_index == 17:
			item_name += "\n+ Диск с душой дио: " + str(item_count)
		elif item_index == 18:
			item_name += "\n+ Дневник дио: " + str(item_count)
		elif item_index == 19:
			item_name += "\n+ Кость дио: " + str(item_count)
		elif item_index == 20:
			item_name += "\n+ Зелённый ребёнок: " + str(item_count)
		elif item_index == 21:
			item_name += "\n+ Фишки душ: " + str(item_count)
		elif item_index == 22:
			item_name += "\n+ Диск джотаро: " + str(item_count)
		elif item_index == 23:
			item_name += "\n+ Фишки cилы: " + str(item_count)
		elif item_index == 24:
			item_name += "\n+ Фишки защиты: " + str(item_count)
		elif item_index == 25:
			item_name += "\n+ Голова Дьяволо: " + str(item_count)
		elif item_index == 26:
			item_name += "\n+ Голова Дио: " + str(item_count)
		elif item_index == 27:
			item_name += "\n+ Старые Микросхемы: " + str(item_count)
		elif item_index == 28:
			item_name += "\n+ Чип: " + str(item_count)
		elif item_index == 29:
			item_name += "\n+ Подарок: " + str(item_count)
		elif item_index == 30:
			item_name += "\n+ Травы: " + str(item_count) + " Грамм"
		elif item_index == 32: item_name += "\n+ Stone musk: " + str(item_count)
		elif item_index == 34: item_name += "\n+ Свинец: " + str(item_count)
		elif item_index == 35: item_name += "\n+ кремний: " + str(item_count)
		elif item_index == 36: item_name += "\n+ фосфор: " + str(item_count)
		elif item_index == 37: item_name += "\n+ электролит: " + str(item_count)
		elif item_index == 40: item_name += "\n+ сырой уран: " + str(item_count)
		elif item_index == 41: item_name += "\n+ уран 235: " + str(item_count)
	check_array(item_index)
	if check_array_invnet != - 1:
		items_inventory[check_array_invnet].y += item_count
	else:
		var da: bool
		for i in items_inventory.size():
			if items_inventory[i].x == 0:
				items_inventory[i].x = item_index + 1
				items_inventory[i].y = item_count
				da = true
				break
		if not da:
			items_inventory.append(Vector2(item_index + 1, item_count))
	if message_visible == 1:
		General.message_spawn("Item", item_name)
	else:
		pass
	save_save()

func remove_item(item_index, item_count, message_visible = 1):
	if get_tree().current_scene.name != "Shop" or get_tree().current_scene.name != "TournirSelected" or get_tree().current_scene.name != "SpidwagonShop":
		if item_index == 1:
			item_name += "\n- Стрелы: " + str(item_count)
		elif item_index == 2:
			item_name += "\n- Диски: " + str(item_count)
		elif item_index == 3:
			item_name += "\n- Сломанные Диски: " + str(item_count)
		elif item_index == 4:
			item_name += "\n- Стрелы удачи: " + str(item_count)
		elif item_index == 5:
			item_name += "\n- Рокакаки: " + str(item_count)
		elif item_index == 6:
			item_name += "\n- Золотые Рокакаки: " + str(item_count)
		elif item_index == 7:
			item_name += "\n- Пиццы: " + str(item_count)
		elif item_index == 8:
			item_name += "\n- Руки Святого Трупа: " + str(item_count)
		elif item_index == 9:
			item_name += "\n- Стрелы реквиема: " + str(item_count)
		elif item_index == 10:
			item_name += "\n- Ребра Святого Трупа: " + str(item_count)
		elif item_index == 11:
			item_name += "\n- Стальные Шары: " + str(item_count)
		elif item_index == 12:
			item_name += "\n- Пробки: " + str(item_count)
		elif item_index == 13:
			item_name += "\n- Заряженные Пробки: " + str(item_count)
		elif item_index == 14:
			item_name += "\n- Особые Стальные Шары: " + str(item_count)
		elif item_index == 15:
			item_name += "\n- Таз Святого Трупа: " + str(item_count)
		elif item_index == 16:
			item_name += "\n- Записка с секретом спина: " + str(item_count)
		elif item_index == 17:
			item_name += "\n- Глаз святого трупа: " + str(item_count)
		elif item_index == 18:
			item_name += "\n- Диск с душой дио: " + str(item_count)
		elif item_index == 19:
			item_name += "\n- Дневник дио: " + str(item_count)
		elif item_index == 20:
			item_name += "\n- Кость дио: " + str(item_count)
		elif item_index == 21:
			item_name += "\n- Зелёный ребёнок: " + str(item_count)
		elif item_index == 22:
			item_name += "\n- Фишка души: " + str(item_count)
		elif item_index == 23:
			item_name += "\n- Диск джотаро: " + str(item_count)
		elif item_index == 24:
			item_name += "\n- Фишка силы: " + str(item_count)
		elif item_index == 25:
			item_name += "\n- Фишка защиты: " + str(item_count)
		elif item_index == 26:
			item_name += "\n- Голова Дьяволо: " + str(item_count)
		elif item_index == 27:
			item_name += "\n- Голова Дио: " + str(item_count)
		elif item_index == 28:
			item_name += "\n- Старые Микросхемы: " + str(item_count)
		elif item_index == 29:
			item_name += "\n-  Чип: " + str(item_count)
		elif item_index == 30:
			item_name += "\n-  Подарок: " + str(item_count)
		elif item_index == 41:
			item_name += "\n- рудный уран: " + str(item_count)
		elif item_index == 31:
			item_name += ""
		elif item_index == 32:
			item_name += ""
	for i in items_inventory.size():
		if items_inventory[i].x == item_index and items_inventory[i].y > item_count:
			items_inventory[i].y -= item_count
			break
		elif items_inventory[i].x == item_index and items_inventory[i].y == item_count:
			if int(item_in_arm) == items_inventory[i].x:
				item_in_arm = "0"
			items_inventory[i] = Vector2.ZERO
			break
	if message_visible == 1:
		General.message_spawn("Item", item_name)
	else:
		pass
	save_save()

func delete_item(item_index):
	for i in range(0, 72):
		if items_inventory.size() >= i + 1:
			if items_inventory[i].x == item_index:
				items_inventory[i] = Vector2.ZERO
				break
	save_save()

func ItemSpawn(array):
	var node = get_node("/root/" + get_tree().current_scene.name)
	randomize()
	var item_spawn = item_create.instance()
	node.add_child(item_spawn)
	var random_value = random.randi_range(0, array.size() - 1)
	var random_pos = array[random_value]
	item_spawn.position = random_pos

func message_spawn(type, text):
	if get_tree().current_scene.name != "Shop" and get_tree().current_scene.name != "TournirSelect" and get_tree().current_scene.name != "SpidwagonShop":
		while get_tree().current_scene.name == "GameSettings" or get_tree().current_scene.name == "TuskAct2MiniGame":
			yield(get_tree().create_timer(0.1), "timeout")
		var node = get_node("/root/" + get_tree().current_scene.name + "/GUI")
		if node:
			text_message = text
			if type == "Center":
				var mess_spwn = message.instance()
				node.add_child(mess_spwn)
			elif type == "Quest":
				var mess_spwn = message_r.instance()
				node.add_child(mess_spwn)
			elif type == "Item":
				var mess_spwn = message_l.instance()
				
				node.add_child(mess_spwn)
	
func on_anim_activate_end():
	var player = get_node("/root/" + get_tree().current_scene.name + "/SortingY/GGPlayer")
	connect("arrow_activated", player, "arrow_activated")
	emit_signal("arrow_activated")
	disconnect("arrow_activated", player, "arrow_activated")
func find_skin(skin):
	for i in range(all_skins.size()):
		if all_skins[i] == skin:
			return 1
func pucci_money_up():
	pass
func play_time_add():
	play_time += 1
	
	if play_time >= 60: AchievementGive(5)
	if play_time >= 600: AchievementGive(6)
	if play_time >= 3000: AchievementGive(7)
	if play_time >= 6000: AchievementGive(8)
	if play_time >= 15000: AchievementGive(9)
	if play_time >= 60000: AchievementGive(38)
	
	
	save_save()
func timer_pucci_start(sec):
	if timer.is_connected("timeout", self, "pucci_money_up"):
		return
	timer.connect("timeout", self, "pucci_money_up")
	timer.wait_time = sec
	timer.one_shot = false
	if not timer.is_inside_tree():
		add_child(timer)
	timer.start()
func play_time_timer(sec):
	if timer.is_connected("timeout", self, "play_time_add"):
		return
	timer.connect("timeout", self, "play_time_add")
	timer.wait_time = sec
	timer.one_shot = false
	if not timer.is_inside_tree():
		add_child(timer)
	timer.start()
func grass_colectiong():
	timer_grass = 1
func timer_grass_collect(sec):
	if grass_collect.is_connected("timeout", self, "grass_colectiong"):
		return
	grass_collect.connect("timeout", self, "grass_colectiong")
	grass_collect.wait_time = sec
	grass_collect.one_shot = false
	if not grass_collect.is_inside_tree():
		add_child(grass_collect)
	grass_collect.start()
func nail_timer_start():
	var player
	if get_tree().current_scene.name != "MorioMap":
				player = get_node("/root/" + get_tree().current_scene.name + "/YSorting/GGPlayer")
				if player == null:
					player = get_node("/root/" + get_tree().current_scene.name + "/SortingY/GGPlayer")
	elif get_tree().current_scene.name == "MorioMap":
		player = get_node("/root/" + get_tree().current_scene.name + "/SortingY/GGPlayer")
	_disconnect_timer_target(nail_timer, self, "nail_plus")
	if player and is_instance_valid(player):
		_disconnect_timer_target(nail_timer, player, "nail_plus")
	nail_timer.connect("timeout", self, "nail_plus")
	if player and is_instance_valid(player):
		nail_timer.connect("timeout", player, "nail_plus")
	if stand_index == "TuskAct1":
		nail_timer.wait_time = 3
	elif stand_index == "TuskAct2":
		nail_timer.wait_time = 5
	elif stand_index == "TuskAct3":
		nail_timer.wait_time = 7
	elif stand_index == "TuskAct4" and General.techic_number != 2:
		nail_timer.wait_time = 3
	elif stand_index == "TuskAct4" and General.techic_number == 2:
		nail_timer.wait_time = 1.5
	nail_timer.one_shot = true
	if not nail_timer.is_inside_tree():
		add_child(nail_timer)
	nail_timer.start()

func nail_plus():
	if nail_count.find(0) != - 1 and is_invent_show == false and dialog_activate == false:
		nail_count[nail_count.count(0) - 1] = 1

func damage_effect(type):
	if type == "Default":
		block_damage = 1
	elif type == "Aggresive":
		block_damage = 2
	elif type == "Parirovanie":
		block_damage = 4
	else:
		block_damage = 3
	var damage_inst = damage_effect.instance()
	var node = get_node("/root/" + get_tree().current_scene.name)
	node.add_child(damage_inst)
func create_smoke(name_, weight, base_cost, bonus_effect):
		smokes.append({
			"name": name_, 
			"weight": weight, 
			"base_cost": base_cost, 
			"bonus_effect": bonus_effect
		})

func HitBoxEnemy(Enemy, area):
		var random_crit_proc = Enemy.random_crit.randf()
		if area.is_in_group("ws_disc"):
			default_damage(Enemy, "lt", 10, 6, true, false)
			SoundPlay("res://Music/ws_Disc.mp3")
			var da = Sprite.new()
			da.texture = load("res://Textures/Details/WhSn_Disc.png")
			da.hframes = 3
			da.vframes = 3
			da.scale *= 2
			Enemy.get_parent().add_child(da)
			da.global_position = Enemy.global_position + Vector2(10, - 59)
			da.z_index = 4
			start_combo_timer_for_enemy(Enemy, 5)
			start_glush_enemy_timer(5)
			var h = preload("res://Scenes/Hieroglyph.tscn").instance()
			get_parent().add_child(h)
			if Enemy.global_position.x > General.player_pos.x:
				h.global_position = Enemy.global_position + Vector2(50, - 60)
			else:
				h.global_position = Enemy.global_position + Vector2( - 50, - 60)
			h.get_node("AnimationPlayer").play("Mega")
			if Enemy.health <= 0:
				loot_info.append("jotaro_disc")
			
			for i in 5:
				
				yield(get_tree().create_timer(0.1), "timeout")
				da.frame += 1
			da.frame = 6
			for i in 15:
				da.position.y += 5
				if i % 2 == 0:
					if da.frame == 5:
						da.frame = 6
					else:
						da.frame = 5
				yield(get_tree().create_timer(0.02), "timeout")
			h.queue_free()
			da.z_index = 2
			da.frame = 5
			yield(get_tree().create_timer(1.9), "timeout")
			for i in 10:
				yield(get_tree().create_timer(0.1), "timeout")
			
		elif area.is_in_group("Scorpio"):
			
			
			var Scorpio: Object = area.get_parent()

			default_damage(Enemy, "lt", 10, 6, true, false)
			
			yield(get_tree().create_timer(0.15), "timeout")
			General.SoundPlay("res://Music/NailDamage.mp3")
			if true:
				var da = preload("res://Scenes/Particles.tscn").instance()
				Enemy.get_parent().add_child(da)
				da.Play("MegaBlood")
				da.scale *= 0.5
				da.global_position = Scorpio.global_position + Vector2(0, - 40)
				da.global_position.x = Enemy.global_position.x
				da.z_index = 10
		elif area.is_in_group("LV"):
			var da = preload("res://Scenes/Particles.tscn").instance()
			Enemy.get_parent().add_child(da)
			da.Play("Blood")
			da.global_position = Vector2(Enemy.global_position.x, area.global_position.y - 50)
			da.z_index = 10
			SoundPlay("res://Music/BigPunchEffect.mp3")
			default_damage(Enemy, "lt", 2.0, 0, true, false)
		elif area.is_in_group("R_L"):
			var da = preload("res://Scenes/Particles.tscn").instance()
			Enemy.get_parent().add_child(da)
			da.Play("Blood")
			da.global_position = Vector2(Enemy.global_position.x, area.global_position.y - 50)
			da.z_index = 10
			SoundPlay("res://Music/BigPunchEffect.mp3")
			StunEnemy(Enemy, 2.5)
			default_damage(Enemy, "lt", 25.0, 0, true, false)
		elif area.is_in_group("C_L"):
			var da = preload("res://Scenes/Particles.tscn").instance()
			Enemy.get_parent().add_child(da)
			da.Play("Blood")
			da.global_position = Vector2(Enemy.global_position.x, area.global_position.y - 50)
			da.z_index = 10

			default_damage(Enemy, "lt", 3.0 * Stats["C_ED"], 0, true, false)
			
		elif area.is_in_group("GERstone"):
			
			
			SoundPlay("res://Music/GERhitLaser.mp3")

			default_damage(Enemy, "lt", 10, 6, true, false)
			var AreaPos: Vector2 = area.global_position
			if true:
				var da = preload("res://Scenes/Particles.tscn").instance()
				Enemy.get_parent().add_child(da)
				da.Play("Blood")
				da.global_position = AreaPos
				da.global_position.x = Enemy.global_position.x
				da.z_index = 10
			yield(get_tree().create_timer(0.5), "timeout")
			if true:
				var da = preload("res://Scenes/Particles.tscn").instance()
				Enemy.get_parent().add_child(da)
				da.Play("MegaBlood")
				da.scale *= 0.5
				da.global_position = AreaPos
				da.global_position.x = Enemy.global_position.x
				da.z_index = 10


		elif area.is_in_group("Metior"):
			default_damage(Enemy, "lt", 3, 6, true, false, 50)
			var da = preload("res://Scenes/Particles.tscn").instance()
			Enemy.get_parent().add_child(da)
			da.Play("Blood")
			da.global_position = area.global_position
			da.z_index = 10
			SoundPlay("res://Music/BigPunchEffect.mp3")
			

			
		elif area.is_in_group("ever_c_moon"):
			if General.stand_number == 22:
				Enemy.get_parent().get_node("GGPlayer").CameraShake(0.1, 56, 30)
				var h = preload("res://Scenes/Hieroglyph.tscn").instance()
				Enemy.get_parent().add_child(h)
				if Enemy.global_position.x > General.player_pos.x:
					h.global_position = Enemy.global_position + Vector2(50, - 60)
				else:
					h.global_position = Enemy.global_position + Vector2( - 50, - 60)
				h.get_node("AnimationPlayer").play("Mega")
				passive_damage(Enemy, "lt", 0.25, 16, 0.5, false)
				

	
	
				SoundPlay("res://Music/HitEpicPau.mp3")
				var da = preload("res://Scenes/Particles.tscn").instance()
				Enemy.add_child(da)
				da.Play("Blood")
				da.position.y -= 50
				da.z_index = 10
				
				
				var matSave = Enemy.get_node("Sprite").material.duplicate()
				matSave = matSave.duplicate()
	
				Enemy.get_node("Sprite").material = Enemy.get_node("Sprite").material.duplicate()
				Enemy.get_node("Sprite").material = load("res://Details/NeedCMoon.tres").duplicate()
	
				Enemy.get_node("Sprite").material.set_shader_param("hframes", float(Enemy.get_node("Sprite").hframes))
				var frameDa = float(Enemy.get_node("Sprite").frame)
				Enemy.get_node("Sprite").material.set_shader_param("frame", frameDa)
				Enemy.get_node("Sprite").material.set_shader_param("external_time", 0.0)
				Enemy.attacked = true
	
				
				var dafa = 0.0
				for i in 7:
						Enemy.get_node("Sprite").frame = frameDa
	
						Enemy.get_node("Sprite").material.set_shader_param("external_time", dafa + 0.1)
						dafa += 0.1
						yield(get_tree().create_timer(0.02), "timeout")
				Enemy.get_node("Sprite").self_modulate = Color(0.9, 0.3, 0.3)
				for i in 7:
						Enemy.get_node("Sprite").frame = frameDa
						
						Enemy.get_node("Sprite").material.set_shader_param("external_time", dafa - 0.1)
						dafa -= 0.1
						yield(get_tree().create_timer(0.02), "timeout")
				yield(get_tree().create_timer(3.5), "timeout")
				for i in 7:
						Enemy.get_node("Sprite").frame = frameDa
						Enemy.get_node("Sprite").material.set_shader_param("external_time", dafa + 0.1)
						dafa += 0.1
						yield(get_tree().create_timer(0.02), "timeout")
				Enemy.get_node("Sprite").self_modulate = Color(1, 1, 1)
				for i in 7:
						Enemy.get_node("Sprite").frame = frameDa
						Enemy.get_node("Sprite").material.set_shader_param("external_time", dafa - 0.1)
						dafa -= 0.1
						yield(get_tree().create_timer(0.02), "timeout")
				Enemy.get_node("Sprite").material = null
				Enemy.get_node("Sprite").material = matSave
				Enemy.attacked = false
			elif General.stand_number == 23:
				Enemy.get_parent().get_node("GGPlayer").CameraShake(0.1, 56, 30)
				var h = preload("res://Scenes/Hieroglyph.tscn").instance()
				Enemy.get_parent().add_child(h)
				if Enemy.global_position.x > General.player_pos.x:
					h.global_position = Enemy.global_position + Vector2(50, - 60)
				else:
					h.global_position = Enemy.global_position + Vector2( - 50, - 60)
				h.get_node("AnimationPlayer").play("Mega")
				passive_damage(Enemy, "lt", 0.5, 4, 3, false)
				

	
	
				SoundPlay("res://Music/HitEpic.mp3")
				var da = preload("res://Scenes/Particles.tscn").instance()
				Enemy.add_child(da)
				da.Play("MegaBlood")
				da.position.y -= 50
				da.z_index = 10


		elif area.is_in_group("C_Gatling"):
			default_damage(Enemy, "lt", 1.0, 0, true, false)



		elif area.is_in_group("overr"):


				Enemy.get_parent().get_node("GGPlayer").CameraShake(0.1, 56, 30)
				var h = preload("res://Scenes/Hieroglyph.tscn").instance()
				Enemy.get_parent().add_child(h)
				if Enemy.global_position.x > General.player_pos.x:
					h.global_position = Enemy.global_position + Vector2(75, - 60)
				else:
					h.global_position = Enemy.global_position + Vector2( - 75, - 60)
				h.get_node("AnimationPlayer").play("Mega")
				passive_damage(Enemy, "lt", 0.5, 4, 3, false)
				default_damage(Enemy, "lt", 2, 6, true, false, true, 25)

	
	
				SoundPlay("res://Music/twoh_overwrite.mp3", {"Volume_db": 10})
				SoundPlay("res://Music/HitEpicPau.mp3", {"Volume_db": 0})

				






		elif area.is_in_group("GERstart"):
			if get_node("/root/" + get_tree().current_scene.name + "/YSorting/GGPlayer"):
				General.dostup_combo = true
				get_node("/root/" + get_tree().current_scene.name + "/YSorting/GGPlayer").Attack("GER_bd")

		elif area.is_in_group("Bullet2"):
			default_damage(Enemy, "lt", 0.5, 0, true, false)
			General.barrage_arm_collision += 1
		elif area.is_in_group("Bullet4"):
			default_damage(Enemy, "lt", 1.0, 0, true, false)

		elif area.is_in_group("StandAttackBig"):
			print("БИГ УДАР БЫЛ НАНЕСЁН!!!")
			GGPlayer.CameraShake(0.1, 40, 40)
			if General.debuff_enemy != "TwohSpeed" and General.debuff_enemy != "TwohStun":
				default_damage(Enemy, "_Hand_lt", 3, 150, true, true, true, 70)
			else:
				default_damage(Enemy, "_Hand_None", 3, 150, true, true, true, 70)
			Enemy.get_node("DAMAGE_SOUND").play("BigDamage")
		elif area.is_in_group("StandAttack"):

			if General.debuff_enemy != "TwohSpeed" and General.debuff_enemy != "TwohStun":
				default_damage(Enemy, "_Hand_lt", 1.5, 6, true, false)
			else:
				default_damage(Enemy, "_Hand_None", 1.5, 6, true, false)

			Enemy.Sound("damage")

		elif area.is_in_group("StandAttackThree") and General.stand_number == 2:
			default_damage(Enemy, "lt", 5, 100, true, true)
			Enemy.get_node("DAMAGE_SOUND").play("BigDamage")
			if General.time_stop == false:
				Enemy.dash("Garpun")
		elif area.is_in_group("BarrageArm"):
			if "CutScene" in Addition:


				SoundPlay("res://Music/HitEffectNumber1.mp3", {"Volume_db": - 5})
			Enemy.get_parent().get_node("GGPlayer").CameraShake(0.06, 4, 60)
			if General.velocity_player != Vector2(0, 0):
				default_damage(Enemy, "lt", 0.25, 0, true, false, true, 5)
			else:
				default_damage(Enemy, "lt", 0.25, 0, true, false)
		elif area.is_in_group("EchoesBarrageNail") and General.stand_number == 6:
			default_damage(Enemy, "lt", 0.25, 0, true, false)
			General.barrage_arm_collision += 1
		elif area.is_in_group("AttackPlayerArea"):
			if random_crit_proc <= 0.3 and General.add_hand_crit > 0:
				if General.debuff_enemy != "TwohSpeed" and General.debuff_enemy != "TwohStun":
					default_damage(Enemy, "_Hand_lt", (1 + General.add_hand_damage) + (1 + General.add_hand_damage) / 100 * General.add_hand_crit, 3, true, false)
				else:
					default_damage(Enemy, "_Hand_None", (1 + General.add_hand_damage) + (1 + General.add_hand_damage) / 100 * General.add_hand_crit, 3, true, false)
			else:
				if General.debuff_enemy != "TwohSpeed" and General.debuff_enemy != "TwohStun":
					default_damage(Enemy, "_Hand_lt", 1 + General.add_hand_damage * 2, 3, true, false)
				else:
					default_damage(Enemy, "_Hand_None", 1 + General.add_hand_damage * 2, 3, true, false)
			if General.hands_opens["slow"] == true and General.techic_number == 0 or General.techic_number == 3:
				General.enemy_current_status.append(4)
				Enemy.slow -= 0.1
				yield(get_tree().create_timer(8), "timeout")
				General.remove_status(4)
				Enemy.slow += 0.1
			Enemy.Sound("damage")

		elif area.is_in_group("AttackPlayerArea"):
			if random_crit_proc <= 0.3 and General.add_hand_crit > 0:
				if General.debuff_enemy != "TwohSpeed" and General.debuff_enemy != "TwohStun":
					default_damage(Enemy, "lt", (1 + General.add_hand_damage) + (1 + General.add_hand_damage) / 100 * General.add_hand_crit, 3, true, false)
				else:
					default_damage(Enemy, "None", (1 + General.add_hand_damage) + (1 + General.add_hand_damage) / 100 * General.add_hand_crit, 3, true, false)
			else:
				if General.debuff_enemy != "TwohSpeed" and General.debuff_enemy != "TwohStun":
					default_damage(Enemy, "lt", 1 + General.add_hand_damage * 2, 3, true, false)
				else:
					default_damage(Enemy, "None", 1 + General.add_hand_damage * 2, 3, true, false)
			if General.hands_opens["slow"] == true and General.techic_number == 0 or General.techic_number == 3:
				General.enemy_current_status.append(4)
				yield(get_tree().create_timer(8), "timeout")
				General.remove_status(4)
			Enemy.Sound("damage")

		elif area.is_in_group("AttackPlayerAreaBig"):
			if random_crit_proc <= 0.3 and General.add_hand_crit > 0:
				if General.debuff_enemy != "TwohSpeed" and General.debuff_enemy != "TwohStun":
					default_damage(Enemy, "lt", (2 + General.add_hand_damage * 2) + (2 + General.add_hand_damage * 2) / 100 * General.add_hand_crit, 100, true, true)
				else:
					default_damage(Enemy, "None", (2 + General.add_hand_damage * 2) + (2 + General.add_hand_damage * 2) / 100 * General.add_hand_crit, 100, true, true)
			else:
				if General.debuff_enemy != "TwohSpeed" and General.debuff_enemy != "TwohStun":
					default_damage(Enemy, "lt", 2 + General.add_hand_damage * 2, 100, true, true)
				else:
					default_damage(Enemy, "None", 2 + General.add_hand_damage * 2, 100, true, true)
			if General.hands_opens["blood"] == true and General.techic_number == 0 or General.techic_number == 3:
				if random_crit_proc <= 0.3 and General.add_hand_crit > 0:
					if General.debuff_enemy != "TwohSpeed" and General.debuff_enemy != "TwohStun":
						passive_damage(Enemy, "lt", 1, 4, (0.25 + General.add_hand_damage * 2) + (0.25 + General.add_hand_damage * 2) / 100 * General.add_hand_crit, false)
					else:
						passive_damage(Enemy, "None", 1, 4, (0.25 + General.add_hand_damage * 2) + (0.25 + General.add_hand_damage * 2) / 100 * General.add_hand_crit, false)
				else:
					if General.debuff_enemy != "TwohSpeed" and General.debuff_enemy != "TwohStun":
						passive_damage(Enemy, "lt", 1, 4, 0.25 + General.add_hand_damage * 2, false)
					else:
						passive_damage(Enemy, "None", 1, 4, 0.25 + General.add_hand_damage * 2, false)
				General.enemy_current_status.append(3)
				yield(get_tree().create_timer(5), "timeout")
				General.remove_status(3)
			Enemy.get_node("DAMAGE_SOUND").play("BigDamage")
		elif area.is_in_group("AttackPlayerAreaBigSpin"):
			if random_crit_proc <= 0.3 and General.add_hand_crit > 0:
				default_damage(Enemy, "lt", (4 + General.add_hand_damage * 4) + (4 + General.add_hand_damage * 4) / 100 * General.add_hand_crit, 150, true, true)
			else:
				default_damage(Enemy, "lt", 4 + General.add_hand_damage * 4, 150, true, true)
			if General.hands_opens["blood"] == true and General.techic_number == 0 or General.techic_number == 3:
				if random_crit_proc <= 0.3 and General.add_hand_crit > 0:
					passive_damage(Enemy, "lt", 1, 4, (0.25 + General.add_hand_damage * 2) + (0.25 + General.add_hand_damage * 2) / 100 * General.add_hand_crit, false)
				else:
					passive_damage(Enemy, "lt", 1, 4, 0.25 + General.add_hand_damage * 2, false)
				General.enemy_current_status.append(4)
				yield(get_tree().create_timer(4), "timeout")
				General.remove_status(4)
			Enemy.get_node("DAMAGE_SOUND").play("BigDamage")
		elif area.is_in_group("StandAttackSecond") and General.stand_number == 8:
			yield(get_tree().create_timer(0.2), "timeout")
			Enemy.get_node("DAMAGE_SOUND").play("ImpaleDamage")
			if Enemy.enemy_block_timer.is_stopped() == false:
				Enemy.enemy_block_timer_end()
			Enemy.enemy_block_timer.connect("timeout", Enemy, "enemy_block_timer_end")
			Enemy.enemy_block_timer.wait_time = 0.05
			Enemy.enemy_block_timer.one_shot = true
			Enemy.add_child(Enemy.enemy_block_timer)
			Enemy.enemy_block_timer.start()
			var time_erase_inst = Enemy.time_erase.instance()
			Enemy.get_parent().get_parent().add_child(time_erase_inst)
			yield(get_tree().create_timer(0.05), "timeout")
			chop_damage(Enemy, 8)
		elif area.is_in_group("DefaultNail"):
			default_damage(Enemy, "lt", 2, 3, false, false)
		elif area.is_in_group("ribcage"):
			default_damage(Enemy, "lt", 5, 3, false, false)
		elif area.is_in_group("Hg_gem"):
			default_damage(Enemy, "lt", 2, 3, false, false)
		elif area.is_in_group("GoldNail"):
			if General.global_buffs["johny_awakeng"] == false:
				default_damage(Enemy, "None", 4, 6, false, false)
			if General.global_buffs["johny_awakeng"] == true:
				default_damage(Enemy, "None", 5.2, 6, false, false)
		elif area.is_in_group("GoldNailDa"):
			passive_damage(Enemy, "lt", 0.5, 10, 3, false)
		elif area.is_in_group("zahvat_hg"):
			passive_damage(Enemy, "lt", 1, 5, 5, false)
		elif area.is_in_group("Ehos1t1"):
			default_damage(Enemy, "lt", 3, 6, false, false)
		elif area.is_in_group("Ehos1t2"):
			default_damage(Enemy, "lt", 2, 6, false, false)
		elif area.is_in_group("Ehos1t3"):
			default_damage(Enemy, "lt", 2, 6, false, false)
		elif area.is_in_group("Ehos1t4"):
			default_damage(Enemy, "lt", 3, 6, false, false)
		elif area.is_in_group("Ehos1t5"):
			default_damage(Enemy, "lt", 2, 6, false, false)
		elif area.is_in_group("SCRetroGun"):
			default_damage(Enemy, "lt", 8, 6, false, false)
		elif area.is_in_group("LaserBullet"):
			default_damage(Enemy, "lt", 4 * General.add_hand_damage, 6, false, false)
			passive_damage(Enemy, "lt", 0.1, 10, 0.5, false)
		elif area.is_in_group("KnifeTW"):
			

			
			
			
			if General.stand_number != 16:
				default_damage(Enemy, "lt", 3, 6, false, false)
			elif General.stand_number == 16:
				default_damage(Enemy, "None", 0.0125 * Enemy.max_hp, 6, false, false)
		elif area.is_in_group("LightTwoh"):
			default_damage(Enemy, "None", 0.1 * Enemy.max_hp, 6, false, false)
			yield(get_tree().create_timer(0.1), "timeout")
			var h = preload("res://Scenes/Hieroglyph.tscn").instance()
			Enemy.get_parent().add_child(h)
			if Enemy.global_position.x > General.player_pos.x:
					h.global_position = Enemy.global_position + Vector2(50, - 60)
			else:
					h.global_position = Enemy.global_position + Vector2( - 50, - 60)
			h.get_node("AnimationPlayer").play("Pau")
		elif area.is_in_group("SecondDopEhosAct1"):
			default_damage(Enemy, "lt", 2, 6, false, false)
			General.enemy_current_status.append(1)
			var ehos_vfx = Enemy.ehos_effect.instance()
			var ehoes_vfx = Enemy.ehos_effect_audio_second_attack.instance()
			ehoes_vfx.global_position = Enemy.get_node("Center").global_position
			Enemy.get_parent().add_child(ehoes_vfx)
			Enemy.add_child(ehos_vfx)
			ehoes_vfx.z_index = 2
			ehos_vfx.z_index = 2
			start_glush_enemy_timer(3)
			passive_damage(Enemy, "lt", 1, 3, 1, false)
			yield(get_tree().create_timer(3), "timeout")
			General.remove_status(1)
		elif area.is_in_group("SpinBall"):
				if General.global_buffs["johny_awakeng"] == false:
	
					default_damage(Enemy, "None", (0.1), 1, false, true)
				if General.global_buffs["johny_awakeng"] == true:
					
					default_damage(Enemy, "None", (0.1) * 1.3, 1, false, false)
	
		elif area.is_in_group("DestroyBall"):
			if General.global_buffs["johny_awakeng"] == false:

				passive_damage(Enemy, "None", 2, 2, 6, false)
			if General.global_buffs["johny_awakeng"] == true:

				passive_damage(Enemy, "None", 2, 2 * 1.3, (6) * 1.3, false)
		elif area.is_in_group("InfBalll"):
				if General.global_buffs["johny_awakeng"] == false:
	
					default_damage(Enemy, "None", 0.01 + (0.03) * General.Addition["spin"] / 10, 1, false, true)
				if General.global_buffs["johny_awakeng"] == true:
					default_damage(Enemy, "None", 0.01 + (0.03) * 1.3 * General.Addition["spin"] / 10, 1, false, false)
	
		elif area.is_in_group("BigNail"):
			default_damage(Enemy, "None", 4, 100, false, true)
		elif area.is_in_group("EhosBigAttack"):
			default_damage(Enemy, "lt", 4, 100, false, true)
		elif area.is_in_group("BubbleEyes"):
			General.enemy_current_status.append(0)
			default_damage(Enemy, "lt", 2, 0, false, true)
			if Enemy.enemy_block_timer.is_stopped() == false:
				Enemy.enemy_block_timer_end()
			Enemy.enemy_block_timer.connect("timeout", Enemy, "enemy_block_timer_end")
			Enemy.enemy_block_timer.wait_time = 3
			Enemy.enemy_block_timer.one_shot = true
			Enemy.add_child(Enemy.enemy_block_timer)
			Enemy.enemy_block_timer.start()
			yield(get_tree().create_timer(3), "timeout")
			General.remove_status(0)
		elif area.is_in_group("BubbleBeyound"):
			passive_damage(Enemy, "lt", 0.0001, 30, 0.5, false)
		elif area.is_in_group("SpinNail"):
			passive_damage(Enemy, "lt", 0.5, 5, 0.8, false)
		elif area.is_in_group("GeTree"):
			if General.stand_number == 17:
				jump_damage(Enemy, "None", Enemy.max_hp * 0.125, 0, false, true)
			else:
				jump_damage(Enemy, "lt", 6, 0, false, true)
			Enemy.Sound("damage")

		elif area.is_in_group("HoleTusk3Nail"):
			default_damage(Enemy, "lt", 2, 0, false, true)
		elif area.is_in_group("NailBDTusk3"):
			default_damage(Enemy, "None", 1, 0, false, true)
			var tusk_bd = Enemy.tusk_3_hole_bd.instance()
			Enemy.get_parent().add_child(tusk_bd)
			tusk_bd.global_position = Enemy.global_position
			if Enemy.enemy_block_timer.is_stopped() == false:
				Enemy.enemy_block_timer_end()
			Enemy.enemy_block_timer.connect("timeout", Enemy, "enemy_block_timer_end")
			Enemy.enemy_block_timer.wait_time = 4
			Enemy.enemy_block_timer.one_shot = true
			Enemy.add_child(Enemy.enemy_block_timer)
			Enemy.enemy_block_timer.start()
		elif area.is_in_group("NailBDTusk3Start"):
			if General.stand_number == 11:
				if General.global_buffs["johny_awakeng"] == false:
					passive_damage(Enemy, "None", 0.1, 2, 1, false)
				elif General.global_buffs["johny_awakeng"] == true:
					passive_damage(Enemy, "None", 0.1, 2, 1.3, false)
			else:
					passive_damage(Enemy, "None", 0.1, 2, 0.5, false)
func infinity_teleports():
	if General.donate.find("teleport") != - 1:
		return true
	else:
		return false
func chance_calculate(amount):
	var level = get_donate_level("luck")
	var multi = level * 0.25
	if amount * multi == 0:
		return 0
	else:
		return amount * multi
	
func add_stand_slots():
	General.stand_slots.append(0)
func jump_damage(Enemy, damage_yes, amount_hp, amount_dist: int, direct_player_set: bool, block_destroy: bool) -> void :
	amount_hp = amount_hp * stand_power
	amount_hp *= Stats["DP"]
	vampiric_heal(amount_hp)
	
	var EnemyLoveTrain: bool
	var TournamentDataDa: Dictionary
	if General.is_tournir:
		TournamentDataDa = General.GetTournamentEnemy(General.tournament_lvl)
		if General.EnemyName == "Valentine" and TournamentDataDa["version"] == "True":
			EnemyLoveTrain = true
	
	if damage_yes == "lt" and EnemyLoveTrain:
		pass
	else:
		if block_destroy:
			if Enemy.block_activate:
				Enemy.block_activate = false
		if Enemy.block_activate == false:
			Enemy.get_node("AnimationPlayer").play("Hit")
		else:
			Enemy.get_node("AnimationPlayer").play("HitBlock")
		var time_stopped = false
		while General.time_stop:
			time_stopped = true
			yield(get_tree().create_timer(0.1), "timeout")
		start_combo_timer_for_enemy(Enemy, 1)
		Enemy.attacked = true
		if time_stopped and direct_player_set:
			General.pre_bullet_direct = General.player_direct
		if time_stopped == false:
			Enemy.dash("JumpTreeDash")
		else:
			Enemy.attacked = false
		if General.time_erase:
			General.time_erase = false
			General.enemy_time_scale = 1
		if Enemy.block_activate == false:
			Enemy.health -= amount_hp / (int(time_stopped) + 1)
			General.damage_text = "-" + str(amount_hp / (int(time_stopped) + 1))
			General.damage_for_enemy_counts += amount_hp / (int(time_stopped) + 1)
			General.popadania += 1
			Enemy.damage_text_spawn()
		else:
			Enemy.health -= amount_hp / (int(time_stopped) + 2)
			General.damage_text = "-" + str(amount_hp / (int(time_stopped) + 2))
			General.damage_for_enemy_counts += amount_hp / (int(time_stopped) + 2)
			General.popadania += 1
			Enemy.damage_text_spawn()
func vampiric_heal(count):
	return
	count = count / 10
	blood += count
	if heart_points <= 0.5 * hp_max:
		extra_heal = blood * 0.01 * 0.5 * hp_max
		blood = 0

func StunEnemy(Enemy, StunTime: float):


		
		if General.combo_timer.is_stopped() or combo_timer.time_left < StunTime:
			start_combo_timer_for_enemy(Enemy, StunTime)

func default_damage(Enemy, damage_yes, amount_hp, amount_dist: int, direct_player_set: bool, block_destroy: bool, popadanie_check: bool = true, push: float = 0.0) -> void :
	
	var EnemyLoveTrain: bool
	var TournamentDataDa: Dictionary
	if General.is_tournir:
		TournamentDataDa = General.GetTournamentEnemy(General.tournament_lvl)
		if General.EnemyName == "Valentine" and TournamentDataDa["version"] == "True":
			EnemyLoveTrain = true
	
	
	if "Rage" in General.Addition: General.Addition["Rage"] += amount_hp / 1.0
	if "Blood" in General.Addition:
		if General.Stats["VB"] == 0:
			General.Addition["Blood"] += amount_hp / 4.0
	
			
		else:
			General.Addition["Blood"] += (amount_hp / 4.0) * 2.0
	amount_hp = amount_hp * stand_power
	
	vampiric_heal(amount_hp)
	if General.twoh_complete_quest["blood"] < 100 and General.stand_number == 1:
		General.twoh_complete_quest["blood"] += amount_hp / 4.0
	if damage_yes.find("_Hand_") != - 1: amount_hp = amount_hp + Stats["DH"]
	amount_hp *= Stats["DP"]
	
	if damage_yes.find("lt") != - 1 and EnemyLoveTrain:
		pass
	else:
		if block_destroy:
			if Enemy.block_activate:
				Enemy.block_activate = false
		if Enemy.block_activate == false:
			Enemy.get_node("AnimationPlayer").play("Hit")
		else:
			Enemy.get_node("AnimationPlayer").play("HitBlock")
		Enemy.attacked = true
		var time_stopped = false
		while General.time_stop:
			time_stopped = true
			yield(get_tree().create_timer(0.1), "timeout")
		random.randomize()
		var StunTime: float
		
		if General.enemy_list[Enemy.id - 1]["RAGE"] <= 1:
			StunTime = 1
		elif General.enemy_list[Enemy.id - 1]["RAGE"] > 1 and General.enemy_list[Enemy.id - 1]["RAGE"] <= 3:
			StunTime = 0.8
		elif General.enemy_list[Enemy.id - 1]["RAGE"] > 3:
			StunTime = 0.5

		if General.combo_timer.is_stopped() or combo_timer.time_left < StunTime:
			start_combo_timer_for_enemy(Enemy, StunTime)
		
		if time_stopped and direct_player_set:
			General.pre_bullet_direct = General.player_direct
		if time_stopped == false:
			Enemy.damaged_default_eneemy(amount_dist / (int(Enemy.block_activate) + 1))
		else:
			Enemy.attacked = false
		if General.time_erase:
			General.time_erase = false
			General.enemy_time_scale = 1
		if Enemy.block_activate == false:
			Enemy.health -= amount_hp / (int(time_stopped) + 1)
			General.damage_text = "-" + str(amount_hp / (int(time_stopped) + 1))
			General.damage_for_enemy_counts += amount_hp / (int(time_stopped) + 1)
			
			if popadanie_check:
				General.popadania += 1
			Enemy.damage_text_spawn()
			
			var direction = int(Enemy.position.x > GGPlayer.position.x) - int(Enemy.position.x < GGPlayer.position.x)
			for i in 3:
				Enemy.position.x += float(direction * push) / 3.0
				yield(get_tree().create_timer(0.02), "timeout")
		else:
			Enemy.health -= amount_hp / (int(time_stopped) + 2)
			General.damage_text = "-" + str(amount_hp / (int(time_stopped) + 2))
			General.damage_for_enemy_counts += amount_hp / (int(time_stopped) + 2)
			if popadanie_check:
				General.popadania += 1
			Enemy.damage_text_spawn()

		while General.time_stop:
			yield(get_tree().create_timer(0.1), "timeout")
func chop_damage(Enemy, amount_hp: int):
	amount_hp *= Stats["DP"]
	var time_stopped = false
	while General.time_stop:
		time_stopped = true
		yield(get_tree().create_timer(0.1), "timeout")
	start_combo_timer_for_enemy(Enemy, 5)
	if General.time_erase:
		General.time_erase = false
		General.enemy_time_scale = 1
	if Enemy.block_activate:
		Enemy.block_activate = false
	passive_damage(Enemy, "lt", 1, 4, (4 / (int(time_stopped) + 1)) * General.stand_power, true)
	Enemy.attacked = true
	var animation = Enemy.animation_enemy.get_animation("ChopDamage")
	if General.player_pos > Enemy.global_position:
		animation.track_set_key_value(0, 0, General.player_pos - Vector2(55, 16))
	else:
		animation.track_set_key_value(0, 0, General.player_pos + Vector2(55, - 16))
	Enemy.animation_enemy.play("ChopDamage")
	Enemy.povorot_reset()
	if Enemy.enemy_block_timer.is_stopped() == false:
		Enemy.enemy_block_timer_end()
	Enemy.enemy_block_timer.connect("timeout", Enemy, "enemy_block_timer_end")
	Enemy.enemy_block_timer.wait_time = 5
	Enemy.enemy_block_timer.one_shot = true
	Enemy.add_child(Enemy.enemy_block_timer)
	Enemy.enemy_block_timer.start()
func passive_damage(Enemy, damage_yes, wait_time: float, count_attacks: int, amount_hp, chop: bool):
	amount_hp = amount_hp * stand_power
	amount_hp *= Stats["DP"]
	vampiric_heal(amount_hp)
	
	
	var EnemyLoveTrain: bool
	var TournamentDataDa: Dictionary
	if General.is_tournir:
		TournamentDataDa = General.GetTournamentEnemy(General.tournament_lvl)
		if General.EnemyName == "Valentine" and TournamentDataDa["version"] == "True":
			EnemyLoveTrain = true
	
	
	
	
	if damage_yes == "lt" and EnemyLoveTrain:
		pass
	else:
		start_combo_timer_for_enemy(Enemy, count_attacks * wait_time)
		if chop:
			Enemy.get_node("AnimationPlayer").play("ChopHit")
		else:
			Enemy.get_node("AnimationPlayer").play("Hit")
		var time_stopped = false
		while General.time_stop:
			time_stopped = true
			yield(get_tree().create_timer(0.1), "timeout")
		if Enemy == null or is_instance_valid(Enemy) == false:
			return
		if Enemy.block_activate:
			Enemy.block_activate = false
		if General.time_erase:
			General.time_erase = false
			General.enemy_time_scale = 1
		if Enemy == null or is_instance_valid(Enemy) == false:
			return
		for attack in range(count_attacks):
			Enemy.get_node("PunchEffect").play()
			if chop:
				Enemy.get_node("AnimationPlayer").play("ChopHit")
			else:
				Enemy.get_node("AnimationPlayer").play("Hit")
			Enemy.attacked = true
			Enemy.health -= amount_hp / (int(Enemy.block_activate) + int(time_stopped) + 1)
			General.damage_text = "-" + str(amount_hp / (int(Enemy.block_activate) + int(time_stopped) + 1))
			General.damage_for_enemy_counts += amount_hp / (int(time_stopped) + 1)
			Enemy.damage_text_spawn()
			yield(get_tree().create_timer(wait_time), "timeout")
		Enemy.attacked = false
func SoundPlay(link_to_sound: String, Dop: Dictionary = {}):
	var sound = load(link_to_sound)
	if sound:
		if sound.get("loop") and ("Loop" in Dop) == false:
			sound.loop = false
		var da: AudioStreamPlayer = AudioStreamPlayer.new()
		da.stream = sound
		var final_volume = db_sfx
		if "Volume_db" in Dop:
			final_volume += Dop["Volume_db"]
		da.volume_db = final_volume
		da.play()
		add_child(da)
		if "ID" in Dop:
			SoundsDa[Dop["ID"]] = da
		yield(da, "finished")
		if is_instance_valid(da):
			da.queue_free()
			if "ID" in Dop:
				SoundsDa.erase(Dop["ID"])
func toGameGeneral(TypeTransition: String = "Black", FromSave: bool = false):
	var LinkToScene: String
	EnemyName = ""
	if FromSave or LastGameSceneLink == "":
		if "world" in other_save: match other_save["world"]:
				"morio": LinkToScene = "res://GeneralGameScenes/MorioMap.tscn"
				"desert": LinkToScene = "res://GeneralGameScenes/SandWorld.tscn"
				"jail": LinkToScene = "res://GeneralGameScenes/JailDa.tscn"
				"italy": LinkToScene = "res://GeneralGameScenes/Italy.tscn"
				"rom": LinkToScene = "res://GeneralGameScenes/Rom.tscn"
				"germany": LinkToScene = "res://GeneralGameScenes/Germany.tscn"
				_: LinkToScene = "res://GeneralGameScenes/MorioMap.tscn"
		else: LinkToScene = "res://GeneralGameScenes/MorioMap.tscn"
		LastGameSceneLink = LinkToScene
	else:
		LinkToScene = LastGameSceneLink
	Transition.change_scene(LinkToScene, TypeTransition)
	if FromSave: player_pos_save = Vector2.ZERO
func PlayerDamage(Damage: float, Dop: Dictionary = {}):
	
	if not ("Sound" in Dop): Dop["Sound"] = "res://Music/PunchPopadanie.mp3"

	
	if General.blocked and (( not ("AntiBlock" in Dop)) or (Dop["AntiBlock"] == false)): Damage *= 0.5
	
	if General.blocked and ((("AntiBlock" in Dop)) and (Dop["AntiBlock"])):
		damage_effect("Blocked")
	else:
		damage_effect("Default")
		
	
	if "C_Chance" in Stats:
		if randf() < Stats["C_Chance"]:
			Damage *= 0.7
			Dop["Sound"] = "res://Music/MetalHitPunch.mp3"
	
	
	General.damage_for_player_counts += Damage * (1.0 - General.Stats["D"])
	General.heart_points -= Damage * (1.0 - General.Stats["D"])
	if "Rage" in General.Addition: General.Addition["Rage"] += Damage
	
	
	SoundPlay(Dop["Sound"])
	
	var animation_player = get_node("/root/" + get_tree().current_scene.name + "/YSorting/PlayerFightAnimations")

	
	var animation = animation_player.get_animation("PlayerDamage")
	if "Push" in Dop:
	
		animation.track_set_key_value(0, 0, General.player_pos)

		
		var Pos_ = Vector2(General.player_pos.x, General.player_pos.y) + Dop["Push"]
		
		animation.track_set_key_value(0, 1, Vector2(clamp(Pos_.x, left_block_position.x, right_block_position.x), Pos_.y))






	
	
	
		animation_player.play("PlayerDamage")
	
	

func GetTalentInfo(Type: String, ID: int):
	var Info: Array = [4, 0, "", {}]
	if Type == "race":
		match race_number:
			0: match ID:
				0, 1: Info = [0, 1, "+10 HP", {"HP": 10.0}]
				2: Info = [0, 1, "+15 HP", {"HP": 15.0}]
				3: Info = [1, 1, "+1 Damage hands", {"DamageHands": 1.0}]
				4: Info = [1, 1, "+2 Damage hands,\n+10% All damage", {"DamageHands": 2.0, "DamageProcent": 10.0}]
				5, 6, 7: Info = [5, 1, "+10% move speed", {"MoveSpeed": 10.0}]
				8: Info = [6, 1, "+50% regeneration HP", {"Regen": 50.0}]
				9: Info = [6, 1, "+100% regeneration HP", {"Regen": 100.0}]
				10: Info = [7, 4, "BERSERK MODE\n  HP < 10%:\n   Regen 30% HP\n   Damage x2.5\n   Defence 50%\n   Move Speed x1.5", {"BERSERK": true}]
				11: Info = [8, 3, "накопите ярость нанесением или получением урона:\n   х2 all damage,\n   х1.4 move speed\n(эффект длится 6 sec)", {"Rage": true}]
				12: Info = [9, 2, "+5 sec rage mode duration (11 sec)", {"Rage+": true}]
			1: match ID:
				0, 1: Info = [0, 1, "+10 HP", {"HP": 10.0}]
				2, 3, 4: Info = [6, 1, "+10% REGEN HP", {"Regen": 10.0}]
				5, 6, 7: Info = [1, 1, "+1 Damage hands,\n+5% ALL DAMAGE", {"DamageHands": 1.0, "DamageProcent": 5.0}]
				8: Info = [2, 1, "ваш метаболизм адаптируется к переработке употреблённой крови", {"VB": true}]
				9: Info = [2, 1, "эффективность поглащения крови +100%,\nрегенерация при метобализме +50%", {"VB+": true}]
				10: Info = [2, 3, "контролируйте метаболизм и регенерацию.\nрегенерация намного быстрее", {"VB++": true}]
				12: Info = [3, 3, "атакуйте биологической жидкостью из глаз!", {"LV": true}]
			2: match ID:
				0, 1: Info = [0, 1, "+5 HP", {"HP": 5.0}]
				2: Info = [0, 2, "+10 HP", {"HP": 10.0}]
				3: Info = [1, 3, "+2.5 Damage hands", {"DamageHands": 2.5}]
				4: Info = [1, 4, "+3 Damage hands", {"DamageHands": 3}]
				5, 6, 7: Info = [1, 2, "+5% All damage", {"DamageProcent": 5.0}]
				8: Info = [6, 1, "+25% regeneration HP", {"Regen": 25.0}]
				9: Info = [6, 1, "+50% regeneration HP", {"Regen": 50.0}]
				10: Info = [7, 4, "", {"BERSERK": true}]
				11: Info = [8, 3, "", {"Rage": true}]
				12: Info = [9, 2, "", {"Rage+": true}]
	return Info
func TalentTreeReset(TreeDa: String):
	for i in General.talents[TreeDa]:
		var Cost = General.GetTalentInfo(TreeDa, i)[1]
		points += Cost
	points = General.level_points - 1
	talents[TreeDa].clear()
	complete_quests.erase(8.1)
	save_save()

func AddItemToCyborgInv(ID: String):
		var base_id = ID.split("/")[0] if ID.find("/") != - 1 else ID
		if base_id == "10":
			General.other_save["Cyborg"][0].append(["10/750", 1])
		elif base_id == "11":
			General.other_save["Cyborg"][0].append(["11/1200", 1])
		else:
			var FindDa = - 1
			for i in General.other_save["Cyborg"][0].size():
				if General.other_save["Cyborg"][0][i][0] == str(ID):
					FindDa = i
					break
			if FindDa == - 1:
				General.other_save["Cyborg"][0].append([str(ID), 1])
			else:
				General.other_save["Cyborg"][0][FindDa][1] += 1

func AchievementGive(ID: int):
	for i in acs.achievements.size():
		if acs.achievements[i]["id"] == ID:
			if not acs.achievements[i]["completed"]:
				acs.achievements[i]["completed"] = true
				Transition.NewAchievent(ID)
			break
func GetEnemyInfo(EnemyNameDa: String):
	var Drop: Dictionary
	match EnemyNameDa:
		"DefaultEnemy": Drop = {"HP": 75, 
										"Money": 50, 
										"Exp": 20, 
										"Items": []}
		"dio": Drop = {"HP": 500, 
							"Money": 250, 
							"Exp": 50, 
							"Items": [[19, 0.1 + chance_calculate(0.1), "кость дио"]]}

		"zeck": Drop = {"HP": 100, 
							"Money": 50, 
							"Exp": 40, 
							"Items": []}
		"bucciarati": Drop = {"HP": 200, 
							"Money": 250, 
							"Exp": 50, 
							"Items": []}

		"cyborg": Drop = {"HP": 250, 
							"Money": 400, 
							"Exp": 100, 
							"Items": [
								[35, 0.4 + chance_calculate(0.4), "кремний"], 
								[36, 0.2 + chance_calculate(0.2), "фосфор"], 
								[37, 0.15 + chance_calculate(0.15), "электролит"], 
								[38, 0.1 + chance_calculate(0.1), "синий чертёж"], 
								[40, 0.1 + chance_calculate(0.1), "рудн уран"]]}

		"IronMan": Drop = {"HP": 800, 
								"Money": 400, 
								"Exp": 125, 
								"Items": [
								[39, 0.03 + chance_calculate(0.03), "красный чертёж"], 
								[40, 0.15 + chance_calculate(0.15), "рудн уран"], 
								[43, 0.15 + chance_calculate(0.15), "сульфидн руда"], ]}

		"BullingEnemy": Drop = {"HP": 100, 
								"Money": 50, 
								"Exp": 25, 
								"Items": []}

		"jotaro6": Drop = {"HP": 700, 
								"Money": 250, 
								"Exp": 100, 
								"Items": []}
		"peshi": Drop = {"HP": 750, 
								"Money": 100, 
								"Exp": 35, 
								"Items": []}
		"luka": Drop = {"HP": 550, 
								"Money": 100, 
								"Exp": 50, 
								"Items": []}
		"Diabolo": Drop = {"HP": 550, 
								"Money": 350, 
								"Exp": 175, 
								"Items": []}
	print("Drop  " + str(EnemyNameDa) + str(Drop))
	return Drop
	

var encountered_enemies = {}






	

	
func GetTournamentEnemy(level: int) -> Dictionary:
	
	
	seed(level)
	
	var is_boss = level % 5 == 0
	var is_strong = level % 10 == 0
	
	var enemies = {
		"хулиган": ["BullingEnemySheet.png", 8, 1, []], 
		"качёк": ["EnemySheet.png", 8, 1, []], 
		"киборг": ["Somebody0.png", 8, 2, ["new_anim_type"]]
	}
	var bosses = {
		"Gyro": ["Gyro.png", 4, 3, ["new_anim_type"]], 
		"Jotaro": ["JotaroPart6.png", 8, 1, []], 
		"Valentine": ["FunnyValentain.png", 8, 2, ["new_anim_type"]], 
		"Cars": ["Cars.png", 8, 2, ["new_anim_type"]]}
	
	var pool = bosses if is_boss else enemies
	var keys = pool.keys()
	
	
	var name = keys[randi() % keys.size()]
	if level > 1:
		seed((level - 1) if not is_boss else (level - 5))
		var prev_name = keys[randi() % keys.size()]
		seed(level)
		if name == prev_name:
			name = keys[(keys.find(name) + 1) % keys.size()]

	
	var version = "Normal"
	var type = "Classic"
	
	if is_boss:
		var FirstMeet: int
		for i in level:
			if (i + 1) % 5 == 0:
				seed(i + 1)
				var PreDa = keys[randi() % keys.size()]
				seed(i - 4)
				
				var PrePreDa = keys[randi() % keys.size()] if i > 4 else ""

				if PrePreDa == PreDa:
					PreDa = keys[(keys.find(PreDa) + 1) % keys.size()]

				
				seed(level)
				if name == PreDa:
					FirstMeet = i + 1
					break
		
		if not encountered_enemies.has(name):
			encountered_enemies[name] = level
		
		
		if FirstMeet < level and FirstMeet != 0:

			
			version = "True" if is_strong else "Normal"
			if not is_strong or randf() < 0.2:
				type = ["ярый", "танк", "шустрый"][randi() % 3]
	

	
	

	var base = pool[name]

	var TexturePath = "res://Textures/Enemys/" + base[0]
	
	if load(TexturePath) == null: TexturePath = "res://Textures/" + base[0]
	
	
	var res = {
		"name": name, 
		"hp": stepify(250 + level * 15, 10) if is_boss else (60 + level * 6), 
		"damage": (20 + level * 4) if is_boss else (8 + level * 2), 
		"exp": (level * 5) + (100 if is_boss else 10), 
		"drop_chance": 0.5 + General.chance_calculate(0.5) if is_strong else (0.2 + General.chance_calculate(0.2) if is_boss else 0.0), 
		"texture": TexturePath, 
		"hframes": base[1], "vframes": base[2], 
		"addition": base[3], 
		"type": type, "version": version, "is_boss": is_boss, 
		"items": [], 
	}

	
	if type == "танк": res["hp"] *= 1.5

	if version == "True":
		res["hp"] *= 1.2
		res["damage"] *= 1.3

	
	if level >= 20:
		if randf() > 0.8:
			res["items"].append([1, 2])
		if randf() > 0.6:
			res["items"].append([2, 2])
		if randf() > 0.4:
			res["items"].append([0, 2])
	elif level >= 10:
		if randf() > 0.8:
			res["items"].append([1, 1])
		if randf() > 0.6:
			res["items"].append([2, 1])
	elif level >= 2:
		if randf() > 0.9:
			res["items"].append([1, 1])
		elif randf() > 0.8:
			res["items"].append([2, 1])
	if res["name"] == "Cars":
		res["items"] = [[33, 0.4 + chance_calculate(0.4)]]
		res["drop_chance"] = 0.0
	elif res["name"] == "Jotaro":
		res["items"] = [[19, 0.5 + chance_calculate(0.5)]]
		res["drop_chance"] = 0.0
			
			
			
			
	randomize()
	
	return res


func GetItemInfo(ID: int):
	var Data = {}
	match ID:
		1: Data = {"name": "стрела"}
		2: Data = {"name": "диск"}
		3: Data = {"name": "сломанный диск"}
		5: Data = {"name": "рокака"}
		6: Data = {"name": "голд рокака"}
		5: Data = {"name": "пицца"}
		19: Data = {"name": "дневник дио"}
		33: Data = {"name": "stone musk"}
	return Data
