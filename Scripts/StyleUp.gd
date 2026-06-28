extends Node2D
var current_talent_tree = "None"
onready var s_talents = $Choose_talents
onready var Stalents = $StyleTalents
onready var Rtalents = $RaceTalents
func _on_TouchScreenButton_released():
	if current_talent_tree == "None":
		General.toGameGeneral()

	else:
		s_talents.visible = true
		Stalents.visible = false
		Rtalents.visible = false
		current_talent_tree = "None"

func _process(delta):
	$Label.text = "ваши очки талантов: " + str(int(General.talents_score))
	


func _on_TechnicTalents_pressed():
	current_talent_tree = "Technic"
	s_talents.visible = false
	Stalents.visible = true



func _on_RaceTalents_pressed():
	current_talent_tree = "Race"
	s_talents.visible = false
	Rtalents.visible = true
