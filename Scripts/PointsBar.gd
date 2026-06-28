extends Control


func _physics_process(delta):
	if General.points < 1000:
		$Point / Label.text = ":" + str(General.points)
	elif General.points >= 1000 and General.points < 1000000:
		$Point / Label.text = ":" + str(int(General.points / 1000)) + "K"
	elif General.points >= 1000000 and General.points < 1000000000:
		$Point / Label.text = ":" + str(int(General.points / 1000000)) + "M"
	elif General.points >= 1000000000:
		$Point / Label.text = ":" + "Coems"
