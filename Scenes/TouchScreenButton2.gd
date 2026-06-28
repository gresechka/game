extends TouchScreenButton

func _ready():
	connect("pressed", self, "Pressed")

func Pressed():
	





	if name == "Map":
		General.tutorial_id = 5.0
		if get_tree().current_scene.name == "MorioMap":
			General.last_scene = "MorioMap"
		elif get_tree().current_scene.name == "Jail":
			General.last_scene = "Jail"
		elif get_tree().current_scene.name == "Italy":
			General.last_scene = "Italy"
		else:
			General.last_scene = "MorioMap"
	
	
		Transition.change_scene("res://GeneralGameScenes/TutorialTema.tscn", "Black")
	else:
		Transition.change_scene("res://Scenes/Equip.tscn", "Black")
	General.player_pos_save = General.player_pos
