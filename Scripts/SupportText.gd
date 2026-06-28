extends Label

func _physics_process(delta):
	text = "support:" + str(General.current_support["Name"])
