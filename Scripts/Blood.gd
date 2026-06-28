extends Particles2D

func _ready():
	position.y = General.player_pos.y - 60
	position.x = General.player_pos.x
	emitting = true
	one_shot = true
	z_index = 3

func _physics_process(delta):
	if emitting == false:
		queue_free()

func _on_Area2D2_area_entered(area):
	if area.is_in_group("YSortGroup"):
		z_index = 3
	
func _on_Area2D2_area_exited(area):
	if area.is_in_group("YSortGroup"):
		z_index = - 3
