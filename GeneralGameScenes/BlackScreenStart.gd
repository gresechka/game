extends CanvasLayer

func _on_BlackScreenAnimation_animation_finished(anim_name):
	if anim_name == "Start":
		$BlackScreenAnimation.play("Idle")

func _ready():
	$AnimationPlayer.play("Start")
	print("new era studio present")
	$BlackScreenAnimation.play("Go")
	yield($BlackScreenAnimation, "animation_finished")
	Transition.change_scene("res://NewPage.tscn", "Black")
