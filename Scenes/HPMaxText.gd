extends Label

func _physics_process(delta):
	text = "макс. здоровье:" + str(General.hp_max)
