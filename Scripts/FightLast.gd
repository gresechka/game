extends Label

func _physics_process(delta):
	if General.current_support["Fights"] > 0:
		text = "left fights:" + str(General.current_support["Fights"])
	if General.current_support["Name"] == "Jesus" or General.current_support["Name"] == "None":
		text = "Unlimit"
