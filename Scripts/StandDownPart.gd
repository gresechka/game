extends Particles2D


func _physics_process(delta):
	if General.stand_index != "None":
		$AnimationPlayer.play(General.stand_index + "Part")
		position.y = General.stand_pos.y - 60
		position.x = General.stand_pos.x

func _on_Area2D2_area_entered(area):
	if area.is_in_group("YSortGroup"):
		z_index -= 3
	
func _on_Area2D2_area_exited(area):
	if area.is_in_group("YSortGroup"):
		z_index += 3
