extends TextureProgress

func _physics_process(delta):
	value = General.battery_charge
	max_value = 100
	$value.text = "Текущий заряд:" + str(General.battery_charge)
	if General.techic_number == 6 or General.techic_number == 7:
		visible = true
	else:
		visible = false
