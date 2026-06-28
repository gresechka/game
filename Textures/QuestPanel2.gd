extends Control

onready var quest_panel = preload("res://Scenes/PanelQuest.tscn")
onready var quest_complete = preload("res://Scenes/QuestComplete.tscn")

func _ready():
	if General.quest_will_complete:
		$Label2.text = "для завершения квеста нажмите на галочку у панели"
	else:
		$Label2.text = ""
	if General.quests == []:
		$TextureRect / Label.text = "У вас нет невыполненных квестов."
	else:
		$TextureRect / Label.text = ""
func _physics_process(delta):
	if General.quest_will_complete:
		$Label2.text = "для завершения квеста нажмите на галочку у панели"
	else:
		$Label2.text = ""
	if General.quests == []:
		$TextureRect / Label.text = "У вас нет невыполненных квестов."
	else:
		$TextureRect / Label.text = ""
	var child_count = $TextureRect / GridContainer / GridContainer.get_child_count()
	if child_count < General.quests.size():
		for i in range(General.quests.size()):
			var quest_panel_spawn
			var panel_name = "Panel" + str(General.quests[i]["IDNAME"])
			if i < child_count:
				quest_panel_spawn = $TextureRect / GridContainer / GridContainer.get_child(i)
			else:
				quest_panel_spawn = quest_panel.instance()
				quest_panel_spawn.set_name(panel_name)
				$TextureRect / GridContainer / GridContainer.add_child(quest_panel_spawn)
			if $TextureRect / GridContainer / GridContainer.get_child_count() == General.quests.size():
				break
	if General.signal_animation == true:
		var quest_create = quest_complete.instance()
		get_parent().add_child(quest_create)
		quest_create.rect_global_position = Vector2.ZERO
		General.signal_animation = false

func _on_TouchScreenButton_pressed():
	yield(get_tree().create_timer(0.1), "timeout")
	queue_free()
	General.quest_panel_activate = false
	General.quest_animation_play = false
