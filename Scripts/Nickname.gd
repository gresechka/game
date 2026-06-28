extends Label





func _process(delta):
	text = General.login
	if General.pluses["+"] == true:
		text += "+"
	elif General.pluses["++"] == true:
		text += "++"

	if General.subscribes["develop"] == true:
		self_modulate = Color(1.0, 0.0, 0.0, 1.0)
	elif General.subscribes["briliant"] == true:
		self_modulate = Color(185.0 / 255.0, 242.0 / 255.0, 255.0 / 255.0, 1.0)
	elif General.subscribes["platinum"] == true:
		self_modulate = Color(229.0 / 255.0, 228.0 / 255.0, 226.0 / 255.0, 1.0)
	elif General.subscribes["gold"] == true:
		self_modulate = Color(225.0 / 255.0, 215.0 / 255.0, 0.0 / 255.0, 1.0)
	else:
		self_modulate = Color(1.0, 1.0, 1.0, 1.0)
