extends Control




onready var card = $CardTexture
var cardf
var side = "back"
var add = 0
var id = - 1
func _ready():
	id = int(name.substr(4))
	print(id)
func _process(delta):
	adaptive_textures()
func adaptive_textures():
	if CardSystem.stable == 1:
		visible = false
	else:
		visible = true
	if side == "back":
		add = 0
	else:
		add = 5
	if CardSystem.card_type == "default":
		cardf = 0 + add
	elif CardSystem.card_type == "blue":
		cardf = 2 + add
	elif CardSystem.card_type.card_type_type == "steel":
		cardf = 1 + add
	elif CardSystem.card_type == "gold":
		cardf = 3 + add
	$CardTexture.frame = cardf

func loot_generation():
	if CardSystem.card_type == "default":
		pass
	elif CardSystem.card_type == "blue":
		pass
	elif CardSystem.card_type == "steel":
		pass
	elif CardSystem.card_type == "gold":
		pass
func _on_Click_pressed():
	if CardSystem.tryings >= 1:
		$Card.play("CardRotate")
		yield(get_tree().create_timer(1), "timeout")
		side = "forward"
		


