extends CanvasLayer








func _ready():
	if General.play_time > 0:
		get_tree().change_scene("res://GeneralGameScenes/GeneralMenu.tscn")
