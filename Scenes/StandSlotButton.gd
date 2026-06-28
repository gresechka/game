extends TouchScreenButton

func _on_TouchScreenButton_pressed():
	Transition.change_scene("res://Scenes/StandSlots.tscn", "Black")
	General.player_pos_save = General.player_pos
