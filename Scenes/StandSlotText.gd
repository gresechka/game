extends Label

func _physics_process(delta):
	match General.stand_slots[get_parent().get_parent().id]:
		0: text = "None"
		1: text = "The World"
		2: text = "Star Platinum"
		3: text = "Gold Experience"
		4: text = "Tusk Act 1"
		5: text = "Tusk Act 2"
		6: text = "Echoes Act 1"
		7: text = "Echoes Act 0"
		8: text = "King Crimson"
		9: text = "Tusk Act 3"
		10: text = "Soft & Wet"
		11: text = "Tusk Act 4"
