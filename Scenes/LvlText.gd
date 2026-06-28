extends Label

func _physics_process(delta):
	text = "lvl " + str(General.level_points)
