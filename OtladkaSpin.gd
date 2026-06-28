extends Label

func _physics_process(delta):
	text = str(General.techic_index) + " " + str(General.techic_all) + " " + str(General.techic_number)
