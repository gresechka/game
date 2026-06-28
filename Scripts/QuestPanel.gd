extends Panel

onready var complete_button = preload("res://Scenes/CompleteQuestButton.tscn")
onready var podrobnosti = preload("res://Scenes/PodrobnostiQuest.tscn")


func _ready():
	General.signal_deleted_for_rechek = false
	name = "Panel" + str(General.quests[int(name.substr(5))]["IDNAME"])
	$AuthorName.text = General.quests[int(name.substr(5))]["AUTHOR"]
	$QuestIcon.frame = floor(General.quests[int(name.substr(5))]["ID"] - 1)
	$QuestName.text = General.quests[int(name.substr(5))]["NAME"]
	if int(General.quests[int(name.substr(5))]["ID"]) == 11:
		$QuestIcon.frame = 4
		$AuthorName.text = "Пуччи"
		$QuestName.text = "Путь к раю"
	elif (General.quests[int(name.substr(5))]["ID"]) == 12.0:
		$QuestIcon.frame = 6
		$AuthorName.text = "узнать кто это"
		$QuestName.text = "лука"
	elif (General.quests[int(name.substr(5))]["ID"]) == 12.1:
		$QuestIcon.frame = 5
		$AuthorName.text = "надо к бучилати"
		$QuestName.text = "лука!"

	elif int(General.quests[int(name.substr(5))]["ID"]) == 12:
		$QuestIcon.frame = 5
		$AuthorName.text = "узнать кто это"
		$QuestName.text = "лука"

	if General.check_selected_quests(General.quests[int(name.substr(5))]["ID"]):
		if General.quests[int(name.substr(5))]["STAND_TREBOVANIA"] != "" and General.quests[int(name.substr(5))]["TECNIC"] != "":
			if General.stand_index == General.quests[int(name.substr(5))]["STAND_TREBOVANIA"] and General.techic_index == General.quests[int(name.substr(5))]["TECNIC"]:
				quest_custom_trep_check()
		elif General.quests[int(name.substr(5))]["STAND_TREBOVANIA"] != "" and General.quests[int(name.substr(5))]["TECNIC"] == "":
			if General.stand_index == General.quests[int(name.substr(5))]["STAND_TREBOVANIA"]:
				quest_custom_trep_check()
		elif General.quests[int(name.substr(5))]["STAND_TREBOVANIA"] == "" and General.quests[int(name.substr(5))]["TECNIC"] != "":
			if General.techic_index == General.quests[int(name.substr(5))]["TECNIC"]:
				quest_custom_trep_check()
		else:
			quest_custom_trep_check()

func _physics_process(delta):
	if General.signal_deleted_for_rechek == false:
		name = "Panel" + str(General.quests[int(name.substr(5))]["IDNAME"])
	else:
		queue_free()
func _on_TouchScreenButton_pressed():
	General.id_for_check = int(name.substr(5))
	if General.podrobnosti_activate == false:
		General.podrobnosti_activate = true
		var podr_create = podrobnosti.instance()
		podr_create.rect_global_position = Vector2.ZERO
		get_parent().get_parent().get_parent().add_child(podr_create)
	
func quest_complete_aviable():
	var complete_button_spawn = complete_button.instance()
	complete_button_spawn.rect_position = Vector2(95, 11)
	add_child(complete_button_spawn)
	General.quest_will_complete = true

func quest_custom_trep_check():
	if int(General.quests[int(name.substr(5))]["ID"]) in [11, 12]:
		pass
	elif General.quests[int(name.substr(5))]["ID"] != 3 and General.quests[int(name.substr(5))]["ID"] != 3.3 and General.quests[int(name.substr(5))]["ID"] != 2 and General.quests[int(name.substr(5))]["ID"] != 2.2 and General.quests[int(name.substr(5))]["ID"] != 2.1:
		quest_complete_aviable()
	elif General.quests[int(name.substr(5))]["ID"] == 1:
		for i in range(General.houses.size()):
			if General.houses[i] == "100khouse":
				quest_complete_aviable()
	elif General.quests[int(name.substr(5))]["ID"] == 3:
		if General.pizza_8_yes:
			quest_complete_aviable()
	elif General.quests[int(name.substr(5))]["ID"] == 3.3:
		if General.mini_true_game_complete:
			quest_complete_aviable()
	elif General.quests[int(name.substr(5))]["ID"] == 2:
		if General.money >= 3000:
			quest_complete_aviable()
	elif General.quests[int(name.substr(5))]["ID"] == 2.2:
		if General.jesus_dialog_complete:
			quest_complete_aviable()
	elif General.quests[int(name.substr(5))]["ID"] == 2.1:
		if General.tree_gold_mini_game_completed >= 5:
			quest_complete_aviable()
	elif General.quests[int(name.substr(5))]["ID"] == 3.8:
		if General.event_coins >= 1000000000000:
			quest_complete_aviable()
