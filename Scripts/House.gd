extends StaticBody2D

func _physics_process(delta):
	if General.time == "day" or General.time == "rassvet":
		$Sprite.frame = 0
		$Node2D.visible = false
	else:
		$Sprite.frame = 1
		$Node2D.visible = true
	for i in range(General.houses.size()):
		if General.houses[i] == "100khouse":
			$Podskazka.type = "enter"
		else:
			$Podskazka.type = "buy100k"
func _on_Area2D_area_entered(area):
	if area.is_in_group("ItemBox"):
		$AnimationPlayer.play("Collision")
		$Podskazka.visible = true

func _on_Area2D_area_exited(area):
	if area.is_in_group("ItemBox"):
		$AnimationPlayer.play("NonCollision")
		$Podskazka.visible = false
