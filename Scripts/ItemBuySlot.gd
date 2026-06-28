extends Control

export var id = 0



var cost = 0


func _ready():
	$"StandSlotPanelIcon/Items-sheet-for-arm".frame = id
	if id == 2:
		$TouchScreenButton / Label.text = "Сломанный диск"
		cost = 1
	if id == 3:
		$TouchScreenButton / Label.text = "Стрела удачи"
		cost = 150
	if id == 8:
		$TouchScreenButton / Label.text = "Стрела реквиема"
		cost = 100
	if id == 20:
		$TouchScreenButton / Label.text = "Зелённый ребёнок"
		cost = 110
	if id == 21:
		$TouchScreenButton / Label.text = "Фишка души"
		cost = 60
	if id == 23:
		$TouchScreenButton / Label.text = "Фишка силы"
		cost = 100
	if id == 24:
		$TouchScreenButton / Label.text = "Фишка защиты"
		cost = 100
	if id == 29:
		$TouchScreenButton / Label.text = "Подарок"
		cost = 500
	
	
	$Buy / Label.text = "Купить за " + str(cost) + "€"
	


func _on_Buy_pressed():
	if General.euro >= cost:
		General.euro -= cost
		if id == 3:
			General.add_item(4, 1)
		if id == 8:
			General.add_item(9, 1)
		else:
			General.add_item(id, 1)
		General.save_save()
