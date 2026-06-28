extends Node2D








func _ready():
	pass







func _on_Leave_pressed():
	Transition.change_scene("res://GeneralGameScenes/MorioMap.tscn", "Black")

func _process(delta):
	$Control / Time.text = "Текущее время суток: " + str(General.time)
	$Control / Money.text = "Ваши деньги: " + str(int(General.money)) + "$"

func skip_time(count):
	General.time_change = true
	General.count_change = 90 * count
func _on_Skip_1_pressed():
	skip_time(1)


func _on_Skip_2_pressed():
	skip_time(2)


func _on_Skip_3_pressed():
	skip_time(3)


func _on_Skip_4_pressed():
	skip_time(4)
