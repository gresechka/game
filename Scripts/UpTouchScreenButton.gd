extends TouchScreenButton

func _on_TouchScreenButton_pressed():
	if General.dialog_activate == false and General.is_invent_show == false and General.quest_panel_activate == false:
		General.is_up_move_activate = true

func _on_TouchScreenButton_released():
	General.is_up_move_activate = false
