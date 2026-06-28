extends Control





export var clas = ""
var current_item = - 1
var prev_item = - 1

func _ready():
	pass


func _process(delta):
	if current_item == - 1:
		$Sprite.visible = false
	elif current_item >= 0:
		$Sprite.visible = true
		$Sprite.frame = current_item
func _on_Touch_pressed():
	if current_item == - 1:
		LG.cte = clas
	elif current_item >= 0:
		LG.cte = ""
		General.add_item(current_item, 1, 0)
		current_item = - 1
func update():
	current_item = General.equip_slots[clas]
