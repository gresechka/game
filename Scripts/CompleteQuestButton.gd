extends TextureButton

onready var name_check = General.quests[int(get_parent().name.substr(5))]["ID"]
onready var reward_check = General.quests[int(get_parent().name.substr(5))]["REWARD"]
onready var last_check = General.quests[int(get_parent().name.substr(5))]["LAST_ETAP?"]
onready var treb_check = General.quests[int(get_parent().name.substr(5))]["TREBOVANIA"]
onready var generalit = get_node("/root/General")

func _on_TouchScreenButton_pressed():
	if General.quest_animation_play == false:
		General.quest_complete(name_check, reward_check, last_check, treb_check)
		General.save_save()
	General.quest_will_complete = false
