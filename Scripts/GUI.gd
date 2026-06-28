extends CanvasLayer
signal inventory_will_activate
signal stand_attack_go
signal stand_activate_go
signal item_activate_go
signal dialog_activate_go
onready var dialog_for_inst = preload("res://Scenes/DialogWindow.tscn")
onready var quest_panel = preload("res://Scenes/QuestPanel.tscn")
onready var settings = preload("res://GeneralGameScenes/Settings.tscn")
onready var fight_panel = preload("res://Scenes/FightStartPanel.tscn")
onready var stands_panel = preload("res://Scenes/SelectStand.tscn")
onready var technic_panel = preload("res://Scenes/SelectTehcnic.tscn")
var choose_grass = ""
var random = RandomNumberGenerator.new()
var chill = false
var empty_garden = true
var spent_grass = 0
var _spawned_dialog: Node = null
var _spawned_fight_panel: Node = null
var _loot_chill_timer: Timer = null
var _loot_busy: = false
var _select_item_busy: = false



const item_database = {
	0: {
		"name": "стрела", 
		"description": "активационный\nквестовый", 
		"price": 100, 
		"equivalent": 20, 
		"type": "item"
	}, 
	1: {
		"name": "диск", 
		"description": "активационный\nквестовый", 
		"price": 120, 
		"equivalent": 25, 
		"type": "item"
	}, 
	2: {
		"name": "слом.диск", 
		"description": "квестовый", 
		"price": 50, 
		"equivalent": 10, 
		"type": "item"
	}, 
	3: {
		"name": "Стрела удачи", 
		"description": "скорро...", 
		"price": 200, 
		"equivalent": 40, 
		"type": "item"
	}, 
	4: {
		"name": "рокакака", 
		"description": "активационный", 
		"price": 150, 
		"equivalent": 30, 
		"type": "item"
	}, 
	5: {
		"name": "зол.рокакака", 
		"description": "удал. техники", 
		"price": 300, 
		"equivalent": 60, 
		"type": "item"
	}, 
	6: {
		"name": "пицца", 
		"description": "квестовый", 
		"price": 80, 
		"equivalent": 15, 
		"type": "item"
	}, 
	7: {
		"name": "святая рука", 
		"description": "активационный", 
		"price": 250, 
		"equivalent": 50, 
		"type": "item"
	}, 
	8: {
		"name": "стрела реквиема", 
		"description": "скоро...", 
		"price": 350, 
		"equivalent": 70, 
		"type": "item"
	}, 
	9: {
		"name": "святое ребро", 
		"description": "активационный", 
		"price": 180, 
		"equivalent": 35, 
		"type": "item"
	}, 
	10: {
		"name": "стальной шар", 
		"description": "квестовый", 
		"price": 90, 
		"equivalent": 18, 
		"type": "item"
	}, 
	11: {
		"name": "пробка", 
		"description": "активационный", 
		"price": 70, 
		"equivalent": 14, 
		"type": "item"
	}, 
	12: {
		"name": "заряж.пробка", 
		"description": "квестовый", 
		"price": 120, 
		"equivalent": 24, 
		"type": "item"
	}, 
	13: {
		"name": "спин-шар", 
		"description": "активационный", 
		"price": 220, 
		"equivalent": 44, 
		"type": "item"
	}, 
	14: {
		"name": "святой таз", 
		"description": "активационный", 
		"price": 160, 
		"equivalent": 32, 
		"type": "item"
	}, 
	15: {
		"name": "Записка", 
		"description": "активационный", 
		"price": 40, 
		"equivalent": 8, 
		"type": "item"
	}, 
	16: {
		"name": "Святой глаз", 
		"description": "активационный", 
		"price": 280, 
		"equivalent": 56, 
		"type": "item"
	}, 
	17: {
		"name": "Диск Дио", 
		"description": "активационный", 
		"price": 400, 
		"equivalent": 80, 
		"type": "item"
	}, 
	18: {
		"name": "Дневник Дио", 
		"description": "активационный", 
		"price": 320, 
		"equivalent": 64, 
		"type": "item"
	}, 
	19: {
		"name": "Кость дио", 
		"description": "активационный", 
		"price": 240, 
		"equivalent": 48, 
		"type": "item"
	}, 
	20: {
		"name": "Зел. ребёнок", 
		"description": "скоро...", 
		"price": 500, 
		"equivalent": 100, 
		"type": "item"
	}, 
	21: {
		"name": "Фишка души", 
		"description": "активационный", 
		"price": 180, 
		"equivalent": 36, 
		"type": "item"
	}, 
	22: {
		"name": "Диск джотаро", 
		"description": "скоро...", 
		"price": 450, 
		"equivalent": 90, 
		"type": "item"
	}, 
	23: {
		"name": "Фишка силы", 
		"description": "активационный", 
		"price": 200, 
		"equivalent": 40, 
		"type": "item"
	}, 
	24: {
		"name": "Фишка защиты", 
		"description": "активационный", 
		"price": 200, 
		"equivalent": 40, 
		"type": "item"
	}, 
	25: {
		"name": "Голова Дьяв.", 
		"description": "квестовый", 
		"price": 150, 
		"equivalent": 30, 
		"type": "item"
	}, 
	26: {
		"name": "Голова Дио", 
		"description": "квестовый", 
		"price": 300, 
		"equivalent": 60, 
		"type": "item"
	}, 
	27: {
		"name": "Микросхема", 
		"description": "квестовый", 
		"price": 100, 
		"equivalent": 20, 
		"type": "item"
	}, 
	28: {
		"name": "Чип", 
		"description": "активационный", 
		"price": 80, 
		"equivalent": 16, 
		"type": "item"
	}, 
	29: {
		"name": "Подарок", 
		"description": "Подождите", 
		"price": 0, 
		"equivalent": 0, 
		"type": "item"
	}, 
	30: {
		"name": "Трава", 
		"description": "Контрабанда", 
		"price": 500, 
		"equivalent": 100, 
		"type": "item"
	}, 
	
	31: {
		"name": "5000$", 
		"description": "Денежная купюра", 
		"price": 5000, 
		"equivalent": 1000, 
		"type": "money"
	}, 
	32: {
		"name": "5 евро", 
		"description": "Европейская валюта", 
		"price": 5, 
		"equivalent": 1, 
		"type": "money"
	}, 
	33: {
		"name": "ржавое железо", 
		"description": "крафтовый", 
		"price": 100, 
		"equivalent": 20, 
		"type": "item"
	}, 
		34: {
			"name": "свинец", 
			"description": "Металлолом", 
			"price": 5000, 
			"equivalent": 1, 
			"type": "item"
		}, 
		35: {
			"name": "кусок кремния", 
			"description": "кремний", 
			"price": 5000, 
			"equivalent": 1, 
			"type": "item"
		}, 
		36: {
			"name": "банка фосфора", 
			"description": "фосфор", 
			"price": 5000, 
			"equivalent": 1, 
			"type": "item"
		}, 
		37: {
			"name": "банка электролита", 
			"description": "электролит", 
			"price": 5000, 
			"equivalent": 1, 
			"type": "item"
		}, 
		38: {
			"name": "чертёж мини ядерн. реактора", 
			"description": "чертёж", 
			"price": 5000, 
			"equivalent": 1, 
			"type": "item"
		}, 
		39: {
			"name": "чертёж термо ядерн. реактора", 
			"description": "чертёж", 
			"price": 5000, 
			"equivalent": 1, 
			"type": "item"
		}, 
		40: {
			"name": "рудный уран", 
			"description": "рудный уран", 
			"price": 5000, 
			"equivalent": 1, 
			"type": "item"
		}, 
		41: {
			"name": "обогащённый уран 235", 
			"description": "рудный уран", 
			"price": 5000, 
			"equivalent": 1, 
			"type": "item"
		}, 

}


func _ready():
	visible = true
	if get_node("TeleportPanel"): $TeleportPanel.visible = false

func _ensure_child_timer(t: Timer) -> void :
	if t == null:
		return
	if t.get_parent() != self:
		if t.get_parent():
			t.get_parent().remove_child(t)
		add_child(t)

func _has_ui_child(child_name: String) -> bool:
	for child in get_children():
		if child.name == child_name and is_instance_valid(child):
			return true
	return false

func _get_map_player() -> Node2D:
	var scene_name = get_tree().current_scene.name
	var player_path = "/root/" + scene_name + "/YSorting/GGPlayer"
	if scene_name == "MorioMap":
		player_path = "/root/" + scene_name + "/SortingY/GGPlayer"
	if has_node(player_path):
		return get_node(player_path) as Node2D
	return null

func _disconnect_gui_signals() -> void :
	if has_node("Inventory") and is_connected("inventory_will_activate", $Inventory, "on_button_inventory_pressed"):
		disconnect("inventory_will_activate", $Inventory, "on_button_inventory_pressed")
	var parent = get_parent()
	if parent != null and is_instance_valid(parent):
		if is_connected("stand_attack_go", parent, "on_button_attack_pressed"):
			disconnect("stand_attack_go", parent, "on_button_attack_pressed")
		if is_connected("stand_activate_go", parent, "on_button_stand_activate_pressed"):
			disconnect("stand_activate_go", parent, "on_button_stand_activate_pressed")
		if is_connected("item_activate_go", parent, "on_button_item_activate_pressed"):
			disconnect("item_activate_go", parent, "on_button_item_activate_pressed")
		if is_connected("dialog_activate_go", parent, "on_button_dialog_activate_pressed"):
			disconnect("dialog_activate_go", parent, "on_button_dialog_activate_pressed")

func _stop_loot_chill() -> void :
	_loot_busy = false
	if _loot_chill_timer != null:
		_loot_chill_timer.stop()
		if _loot_chill_timer.is_connected("timeout", self, "_on_loot_chill_timeout"):
			_loot_chill_timer.disconnect("timeout", self, "_on_loot_chill_timeout")

func _clear_spawned_ui_panels() -> void :
	if _spawned_dialog != null and is_instance_valid(_spawned_dialog):
		_spawned_dialog.queue_free()
	_spawned_dialog = null
	if _spawned_fight_panel != null and is_instance_valid(_spawned_fight_panel):
		_spawned_fight_panel.queue_free()
	_spawned_fight_panel = null
	for child in get_children():
		if child.name in ["QuestPanel", "FightStartPanel", "Settings", "SelectStand", "BuffsInfo"]:
			child.queue_free()
		elif child.get_script() != null:
			var script_path = child.get_script().resource_path
			if script_path.find("DialogWindow.gd") != - 1:
				child.queue_free()

func _exit_tree() -> void :
	_stop_loot_chill()
	_clear_spawned_ui_panels()
	_disconnect_gui_signals()
	General.quest_panel_activate = false
	General.stands_panel_activate = false

func _physics_process(delta):
	if ("BERSERK" in General.Addition):
		if General.Addition["BERSERK"] == 1:
			$Center / AnimationPlayer.play("BerserkMode")
		else:
			$Center / AnimationPlayer.play("None")
	
	
	
	if get_node("TeleportPanel"):
		if $TeleportPanel.visible: General.dialog_activate = true
		if General.infinity_teleports() == false:
			$TeleportPanel / TeleportsText.text = "у вас есть " + str(General.teleport_charges) + " телепортов"
		else:
			$TeleportPanel / TeleportsText.text = "Бесплатные путешествия за счет бонуса"

	
	
	
	
	if chill == true:
		$Right_Less / TrashLootButton.visible = false
	if General.dialog_create_signal == true:
		dialog_spawn()
		General.dialog_create_signal = false
	if General.signal_create_fight_panel == true:
		fight_panel_spawn()
		General.signal_create_fight_panel = false
	if get_tree().current_scene.name == "MorioMap":
		if General.tree_mini_game_collision and General.search_id(2.1) != - 1:
			$Right_Less / MiniGameTreeButton.visible = true
		else:
			$Right_Less / MiniGameTreeButton.visible = false
	if get_tree().current_scene.name in ["MorioMap", "Italy", "Rom", "Jail", "Germany", "Desert"] and chill == false:
		if General.Trash_obtained == true:
			$Right_Less / TrashLootButton.visible = true
		else:
			$Right_Less / TrashLootButton.visible = false
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	if get_tree().current_scene.name == "MorioMap":
		if General.grass_around == true and General.timer_grass == 1:
			$Right_Less / GrassCollectButton.visible = true
		else:
			$Right_Less / GrassCollectButton.visible = false
	


















func _on_InventoryButton_invent_activate():
	connect("inventory_will_activate", $Inventory, "on_button_inventory_pressed")
	emit_signal("inventory_will_activate")
	disconnect("inventory_will_activate", $Inventory, "on_button_inventory_pressed")
func _on_TextureButton3_attack_activate():
	connect("stand_attack_go", get_parent(), "on_button_attack_pressed")
	emit_signal("stand_attack_go")
	disconnect("stand_attack_go", get_parent(), "on_button_attack_pressed")
func _on_TextureButton_stand_activate():
	connect("stand_activate_go", get_parent(), "on_button_stand_activate_pressed")
	emit_signal("stand_activate_go")
	disconnect("stand_activate_go", get_parent(), "on_button_stand_activate_pressed")
func _on_TextureButton2_item_activate():
	connect("item_activate_go", get_parent(), "on_button_item_activate_pressed")
	emit_signal("item_activate_go")
	disconnect("item_activate_go", get_parent(), "on_button_item_activate_pressed")
func _on_TextureButton_dialog():
	connect("dialog_activate_go", get_parent(), "on_button_dialog_activate_pressed")
	emit_signal("dialog_activate_go")
	disconnect("dialog_activate_go", get_parent(), "on_button_dialog_activate_pressed")
func dialog_spawn():
	if _spawned_dialog != null and is_instance_valid(_spawned_dialog):
		return
	var dialog_create = dialog_for_inst.instance()
	_spawned_dialog = dialog_create
	add_child(dialog_create)
func _on_Control_use_move_vector(move_vector):
	General.velocity_player = move_vector
func _on_TouchScreenButton_quest_activate():
	if General.quest_panel_activate == true:
		for child in get_children():
			if child.name == "QuestPanel":
				child.queue_free()
		General.quest_panel_activate = false
	else:
		if _has_ui_child("QuestPanel"):
			General.quest_panel_activate = true
			return
		General.quest_panel_activate = true
		var quest_panel_creat = quest_panel.instance()
		add_child(quest_panel_creat)

func _on_TouchScreenButton2_pressed():
	if General.settings_activate == false and General.is_invent_show == false and General.dialog_activate == false and General.quest_panel_activate == false and General.mini_game_activate == false and General.catscene_activated == false and General.player_block_all == false:
		if _has_ui_child("Settings"):
			General.settings_activate = true
			return
		General.player_block_all = true
		General.settings_activate = true
		var settings_create = settings.instance()
		add_child(settings_create)

func fight_panel_spawn():
	if _spawned_fight_panel != null and is_instance_valid(_spawned_fight_panel):
		return
	var panel_create = fight_panel.instance()
	_spawned_fight_panel = panel_create
	add_child(panel_create)

func _on_TouchScreenButton_pressed():
	if General.stands_panel_activate == false and General.player_attack_activate == false and General.player_block_all == false and General.time_stop == false and General.time_erase == false and General.barrage_activate == false and General.epitafia_enabled == false and $Right_Less / TouchScreenButton3.bubble_beyound_timer.is_stopped() and $Right_Less / TouchScreenButton4.bubble_beyound_timer.is_stopped() and $Right_Less / TouchScreenButton5.bubble_beyound_timer.is_stopped():
		if _has_ui_child("SelectStand"):
			General.stands_panel_activate = true
			return
		var stands_panel_inst = stands_panel.instance()
		add_child(stands_panel_inst)
		General.stands_panel_activate = true
		
func _on_TouchScreenButton21_pressed():
	if General.stands_panel_activate == false and General.player_block_all == false:
		Transition.change_scene("res://GeneralGameScenes/GeneralMenu.tscn", "Black")

func _on_TouchScreenButton122_pressed():
	if General.stands_panel_activate == false and General.player_attack_activate == false and General.player_attack_activate == false and General.player_block_all == false and General.time_stop == false and General.time_erase == false and General.barrage_activate == false and General.epitafia_enabled == false and $Right_Less / TouchScreenButton3.bubble_beyound_timer.is_stopped() and $Right_Less / TouchScreenButton4.bubble_beyound_timer.is_stopped() and $Right_Less / TouchScreenButton5.bubble_beyound_timer.is_stopped():
		if _has_ui_child("SelectStand"):
			General.stands_panel_activate = true
			return
		var stands_panel_inst = technic_panel.instance()
		add_child(stands_panel_inst)
		General.stands_panel_activate = true

func _on_MiniGameTreeButton_pressed():
	if $Right_Less / MiniGameTreeButton.visible and General.dialog_activate == false and General.is_invent_show == false and General.quest_panel_activate == false and General.mini_game_activate == false and General.catscene_activated == false and General.catscene_activated == false and General.player_block_all == false and General.attacked == false and General.dashed == false:
		var player = _get_map_player()
		if player != null:
			General.capture_player_pos_save(player)
		Transition.change_scene("res://GeneralGameScenes/TuskAct2MiniGame.tscn", "Black")
func _on_TrashLootButton_pressed():
	if $Right_Less / TrashLootButton.visible and General.dialog_activate == false and General.is_invent_show == false and General.quest_panel_activate == false and General.mini_game_activate == false and General.catscene_activated == false and General.catscene_activated == false and General.player_block_all == false and General.attacked == false and General.dashed == false:
		LootTrash()

func LootTrash():
	if _loot_busy:
		return
	General.SoundPlay("res://Music/Metal_da.mp3")
	random.randomize()
	var chance = random.randf() * 100
	if chance < 0.5:
		General.s_coins += 1
		General.message_spawn("Center", "Вы нашли s-койн! Вы немного устали подождите 5 секунд.")
	elif chance < 3:
		General.add_item(0, 1, 1)
		General.message_spawn("Center", "Вы нашли стрелу! Вы немного устали подождите 5 секунд.")
	elif chance < 6:
		General.add_item(1, 1, 1)
		General.message_spawn("Center", "Вы нашли диск! Вы немного устали подождите 5 секунд.")
	elif chance < 9:
		General.add_item(6, 1, 1)
		General.message_spawn("Center", "Вы нашли пиццу! Вы немного устали подождите 5 секунд.")
	elif chance < 12:
		General.money_change(200)
		General.message_spawn("Center", "Вы нашли деньги в размере 200! Вы немного устали подождите 5 секунд.")
	elif chance < 13:
		General.euro += 1
		General.message_spawn("Center", "Вы нашли 1 евро! Вы немного устали подождите 5 секунд.")
	elif chance < 30:
		General.add_item(27, 1, 1)
		General.message_spawn("Center", "Вы нашли старую микросхему! Вы немного устали, подождите 5секунд.")
	elif chance < 50:
		General.add_item(33, 1, 1)
		General.message_spawn("Center", "Вы нашли ржавое железо! Вы немного устали, подождите 5 секунд.")
	elif chance < 70:
		General.add_item(34, 1, 1)
		General.message_spawn("Center", "Вы нашли свинец! Вы немного устали, подождите 5 секунд.")

	else:
		General.message_spawn("Center", "Вы ничего не нашли. Вы немного устали подождите 5 секунд.")
	chill = true
	_loot_busy = true
	if _loot_chill_timer == null:
		_loot_chill_timer = Timer.new()
		_loot_chill_timer.one_shot = true
	_ensure_child_timer(_loot_chill_timer)
	if _loot_chill_timer.is_connected("timeout", self, "_on_loot_chill_timeout"):
		_loot_chill_timer.disconnect("timeout", self, "_on_loot_chill_timeout")
	_loot_chill_timer.connect("timeout", self, "_on_loot_chill_timeout")
	_loot_chill_timer.wait_time = 5.0
	_loot_chill_timer.start()

func _on_loot_chill_timeout() -> void :
	if not is_inside_tree():
		return
	chill = false
	_loot_busy = false
	General.save_save()



func GrassCollect():
	
	randomize()
	var chance = randf()
	
	if chance > 0 and chance < 0.25:
		General.add_item(30, 10, 1)
		General.message_spawn("Center", "Вы собрали подозрительную траву в количестве 10 грамм")
	elif chance > 0.25 and chance < 0.5:
		General.add_item(30, 20, 1)
		General.message_spawn("Center", "Вы собрали подозрительную траву в количестве 20 грамм")
	elif chance > 0.5 and chance < 0.75:
		General.add_item(30, 30, 1)
		General.message_spawn("Center", "Вы собрали подозрительную траву в количестве 30 грамм")
	else:
		General.add_item(30, 40, 1)
		General.message_spawn("Center", "Вы собрали подозрительную траву в количестве 40 грамм")
	General.save_save()
	
	General.timer_grass = 0
	General.grass_around = false
	
	
	General.save_save()
func _on_GrassCollectButton_pressed():
	if $Right_Less / GrassCollectButton.visible and General.dialog_activate == false and General.is_invent_show == false and General.quest_panel_activate == false and General.mini_game_activate == false and General.catscene_activated == false and General.player_block_all == false and General.attacked == false and General.dashed == false:
		GrassCollect()


func _on_GardenBuyButton_pressed():
	if $Right_Less / GardenBuyButton.visible == false:
		return
	
	if General.item_in_arm == "31" and General.items_inventory[General.check_array(30)].y >= 10 and General.euro >= 1000:
		General.remove_item(31, 10, 1)
		General.euro -= 1000
		General.grasses.append(General.current_grass_id)
		
		
		var territory_id = str(General.current_grass_id)
		if General.collected_grasses.has(territory_id) == true:
			General.collected_grasses.erase(territory_id)
		
		General.message_spawn("Center", "Вы приобрели территорию и посадили подозрительную траву!")
		General.save_save()
		update_buy_button_visibility()
	else:
		General.message_spawn("Center", "Для покупки территории и посадки подозрительной травы вам понадобится 1000 евро и 10 грамм травы")


func update_buy_button_visibility():
	var can_buy_garden = true
	if General.current_grass_id > - 1 and General.grasses.has(General.current_grass_id) == true:
		can_buy_garden = false
	
	if get_tree().current_scene.name == "MorioMap":
		if General.buy_garden and General.item_in_arm == "31":
			$Right_Less / GardenBuyButton.visible = can_buy_garden
		else:
			$Right_Less / GardenBuyButton.visible = false
	else:
		$Right_Less / GardenBuyButton.visible = false

func _input(event):
	if event is InputEventScreenTouch and choose_grass != "":
		if choose_grass == "bad":
			General.remove_item(32, 1, 1)
			spent_grass += 1
			
			
		elif choose_grass == "good":
			General.remove_item(31, 1, 1)
			spent_grass += 1
			
			
	
func _on_Drug_choose_pressed():
	if choose_grass == "" and General.items_inventory[General.check_array(31)].y >= 1:
		choose_grass = "bad"
		print("choose")

func _on_Drug_choose2_pressed():
	if choose_grass == "" and General.items_inventory[General.check_array(30)].y >= 1:
		choose_grass = "good"
		print("choosed")


func _on_Create_smoke_pressed():
	var names = ""
	var bonus_effect = ""
	if spent_grass > 0 and spent_grass < 5:
		names = "косячек"
	if spent_grass > 5 and spent_grass < 10:
		names = "малый косяк"
	if spent_grass > 10 and spent_grass < 20:
		names = "косяк"
	if spent_grass > 20 and spent_grass < 40:
		names = "большой косяк"
	if spent_grass > 40 and spent_grass < 100:
		names = "плотный косяк"
		bonus_effect = "speedv1"
	if spent_grass > 100 and spent_grass < 200:
		names = "мощный косяк"
		bonus_effect = "speedv1,healthv1"
	if spent_grass > 200 and spent_grass < 500:
		names = "невероятный косяк"
		bonus_effect = "speedv1,healthv1,damagev1"
	if spent_grass > 500 and spent_grass < 1000:
		names = "огромнейший косяк"
		bonus_effect = "speedv2,healthv2,damagev2"
	
func SelectItem():
	if _select_item_busy:
		return
	_select_item_busy = true
	yield(get_tree(), "idle_frame")
	if not is_inside_tree():
		_select_item_busy = false
		return
	yield(get_tree(), "idle_frame")
	if not is_inside_tree():
		_select_item_busy = false
		return
	yield(get_tree(), "idle_frame")
	if not is_inside_tree():
		_select_item_busy = false
		return
	if General.item_in_arm != "0":
		$CenterMessage / ItemBoxMessage.get_node("AnimationPlayer").play("Idle")
		$CenterMessage / ItemBoxMessage.get_node("Sprite/Label").text = item_database[int(General.item_in_arm) - 1]["name"]
		$CenterMessage / ItemBoxMessage.get_node("Sprite/Label2").text = item_database[int(General.item_in_arm) - 1]["description"]
	_select_item_busy = false





func ToMenu_Pressed():
	General.SoundPlay("res://Music/HitUI.mp3")
	Transition.change_scene("res://GeneralGameScenes/TournirSelect.tscn", "Black")



func NextStage_Pressed():
	General.SoundPlay("res://Music/HitUI.mp3")
	var da = General.GetTournamentEnemy(General.tournament_lvl)
	General.tournir_character = da["name"]
	General.LastToutnamentLvl = General.tournament_lvl
	General.EnemyName = General.tournir_character

	General.save_save()
	Transition.change_scene("res://GeneralGameScenes/TournirEnemyArena.tscn", "White")

func AfterTournament():
	$Center / AfterWin.visible = true
	$Center / AfterWin / AnimationPlayer.play("Show")

	var DopData = General.GetTournamentEnemy(General.tournament_lvl)
	$Center / AfterWin / NextStage / Node2D / EnemyTexture.texture = load(DopData["texture"])
	$Center / AfterWin / NextStage / Node2D / EnemyTexture.hframes = DopData["hframes"]
	$Center / AfterWin / NextStage / Node2D / EnemyTexture.vframes = DopData["vframes"]
	$Center / AfterWin / Text.text = "этап " + str(General.tournament_lvl - 1) + " пройден!"
	$Center / AfterWin / NextStage / Node2D / Name.text = ""
	
	if DopData["type"] != "Classic": $Center / AfterWin / NextStage / Node2D / Name.text += DopData["type"] + " "
	if DopData["version"] != "Normal": $Center / AfterWin / NextStage / Node2D / Name.text += "ист."
	$Center / AfterWin / NextStage / Node2D / Name.text += DopData["name"] + "\n"
	$Center / AfterWin / NextStage / Node2D / Name.text += "HP: " + str(DopData["hp"])
	
