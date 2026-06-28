extends Label








func _process(delta):
	if General.play_time < 60:
		text = "наигранно: " + str(int(General.play_time)) + " м"
	else:
		text = "наигранно: " + str(int(General.play_time / 60)) + " ч"
