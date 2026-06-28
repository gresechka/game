extends TouchScreenButton

func _on_TouchScreenButton2_pressed():
	if General.dialog_activate == false and General.is_invent_show == false:
		General.is_right_move_activate = true

func _on_TouchScreenButton2_released():
	General.is_right_move_activate = false
