extends TouchScreenButton


func _on_ResetKDButton2_pressed():
	
	if General.stands_panel_activate == false and General.player_block_all == false:
		Transition.change_scene("res://GeneralGameScenes/TrainingArena.tscn", "Black")
