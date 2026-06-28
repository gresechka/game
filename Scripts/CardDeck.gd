extends Node2D


var cardf = - 1
var succeful_pay = false

func deck_texture():
	if CardSystem.card_type == "default":
		cardf = 0
	elif CardSystem.card_type == "blue":
		cardf = 2
	elif CardSystem.card_type.card_type_type == "steel":
		cardf = 1
	elif CardSystem.card_type == "gold":
		cardf = 3
	$Object / Card.frame = cardf
func deck_activate():
	$Cards.play("CardShow")
	yield(get_tree().create_timer(0.999), "timeout")
	CardSystem.stable = 0
	yield(get_tree().create_timer(0.001), "timeout")
	visible = false

func _on_Click_pressed():
		buy_try()
		if succeful_pay == true:
			deck_activate()
		else:
			pass
func buy_try():
	var price = - 1
	if CardSystem.card_type == "default":
		price = 10
	elif CardSystem.card_type == "blue":
		price = 25
	elif CardSystem.card_type.card_type_type == "steel":
		price = 100
	elif CardSystem.card_type == "gold":
		price = 250
	if General.s_coins >= price:
		CardSystem.tryings += 1
		General.s_coins -= price
		succeful_pay = true
	else:
		pass
	print(price)
