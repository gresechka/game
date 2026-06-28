extends TouchScreenButton

func _on_TechUpgrade_pressed():
	General.tutorial_id = 5.0
	General.last_scene = "MorioMap"
	Transition.change_scene("res://GeneralGameScenes/StyleUping.tscn", "Black")
	General.player_pos_save = General.player_pos

func _process(delta):
	pass
