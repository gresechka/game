extends TouchScreenButton

func _on_TouchScreenButton3_pressed():
	General.last_scene = "MorioMap"
	Transition.change_scene("res://GeneralGameScenes/Casino.tscn", "Black")
	General.player_pos_save = General.player_pos
