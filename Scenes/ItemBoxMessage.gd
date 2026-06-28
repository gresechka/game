extends Node2D


onready var item_picture = $Change / DescriptionTrade / ItemPicture
onready var item_name_label = $Change / DescriptionTrade / ItemName
onready var item_description_label = $Change / DescriptionTrade / ItemDescription
onready var item_price_label = $Change / DescriptionTrade / ItemPrice
onready var item_equivalent_label = $Change / DescriptionTrade / ItemEquivalent
onready var change_button = $Change / Buttons / ChangeButton
onready var code_text = $Change / Buttons / CodeBox / CodeText
onready var button_label = $Change / Buttons / ChangeButton / Label

var count = 0
var item_id = - 1
var type_item = "none"


var blacklisted_items = [3, 8, 11, 12, 13, 17, 19, 25, 26, 28]


var item_database = {
	0: {
		"name": "стрела", 
		"description": "активационный\nквестовый", 
		"price": 100, 
		"equivalent": 20, 
		"type": "item"
	}, 
	1: {
		"name": "диск", 
		"description": "активационный\nквестовый", 
		"price": 120, 
		"equivalent": 25, 
		"type": "item"
	}, 
	2: {
		"name": "слом.диск", 
		"description": "квестовый", 
		"price": 50, 
		"equivalent": 10, 
		"type": "item"
	}, 
	3: {
		"name": "Стрела удачи", 
		"description": "скорро...", 
		"price": 200, 
		"equivalent": 40, 
		"type": "item"
	}, 
	4: {
		"name": "рокакака", 
		"description": "активационный", 
		"price": 150, 
		"equivalent": 30, 
		"type": "item"
	}, 
	5: {
		"name": "зол.рокакака", 
		"description": "удал. техники", 
		"price": 300, 
		"equivalent": 60, 
		"type": "item"
	}, 
	6: {
		"name": "пицца", 
		"description": "квестовый", 
		"price": 80, 
		"equivalent": 15, 
		"type": "item"
	}, 
	7: {
		"name": "святая рука", 
		"description": "активационный", 
		"price": 250, 
		"equivalent": 50, 
		"type": "item"
	}, 
	8: {
		"name": "стрела реквиема", 
		"description": "скоро...", 
		"price": 350, 
		"equivalent": 70, 
		"type": "item"
	}, 
	9: {
		"name": "святое ребро", 
		"description": "активационный", 
		"price": 180, 
		"equivalent": 35, 
		"type": "item"
	}, 
	10: {
		"name": "стальной шар", 
		"description": "квестовый", 
		"price": 90, 
		"equivalent": 18, 
		"type": "item"
	}, 
	11: {
		"name": "пробка", 
		"description": "активационный", 
		"price": 70, 
		"equivalent": 14, 
		"type": "item"
	}, 
	12: {
		"name": "заряж.пробка", 
		"description": "квестовый", 
		"price": 120, 
		"equivalent": 24, 
		"type": "item"
	}, 
	13: {
		"name": "спин-шар", 
		"description": "активационный", 
		"price": 220, 
		"equivalent": 44, 
		"type": "item"
	}, 
	14: {
		"name": "святой таз", 
		"description": "активационный", 
		"price": 160, 
		"equivalent": 32, 
		"type": "item"
	}, 
	15: {
		"name": "Записка", 
		"description": "активационный", 
		"price": 40, 
		"equivalent": 8, 
		"type": "item"
	}, 
	16: {
		"name": "Святой глаз", 
		"description": "активационный", 
		"price": 280, 
		"equivalent": 56, 
		"type": "item"
	}, 
	17: {
		"name": "Диск Дио", 
		"description": "активационный", 
		"price": 400, 
		"equivalent": 80, 
		"type": "item"
	}, 
	18: {
		"name": "Дневник Дио", 
		"description": "активационный", 
		"price": 320, 
		"equivalent": 64, 
		"type": "item"
	}, 
	19: {
		"name": "Кость дио", 
		"description": "активационный", 
		"price": 240, 
		"equivalent": 48, 
		"type": "item"
	}, 
	20: {
		"name": "Зел. ребёнок", 
		"description": "скоро...", 
		"price": 500, 
		"equivalent": 100, 
		"type": "item"
	}, 
	21: {
		"name": "Фишка души", 
		"description": "активационный", 
		"price": 180, 
		"equivalent": 36, 
		"type": "item"
	}, 
	22: {
		"name": "Диск джотаро", 
		"description": "скоро...", 
		"price": 450, 
		"equivalent": 90, 
		"type": "item"
	}, 
	23: {
		"name": "Фишка силы", 
		"description": "активационный", 
		"price": 200, 
		"equivalent": 40, 
		"type": "item"
	}, 
	24: {
		"name": "Фишка защиты", 
		"description": "активационный", 
		"price": 200, 
		"equivalent": 40, 
		"type": "item"
	}, 
	25: {
		"name": "Голова Дьяв.", 
		"description": "квестовый", 
		"price": 150, 
		"equivalent": 30, 
		"type": "item"
	}, 
	26: {
		"name": "Голова Дио", 
		"description": "квестовый", 
		"price": 300, 
		"equivalent": 60, 
		"type": "item"
	}, 
	27: {
		"name": "Микросхема", 
		"description": "квестовый", 
		"price": 100, 
		"equivalent": 20, 
		"type": "item"
	}, 
	28: {
		"name": "Чип", 
		"description": "активационный", 
		"price": 80, 
		"equivalent": 16, 
		"type": "item"
	}, 
	29: {
		"name": "Подарок", 
		"description": "Подождите", 
		"price": 0, 
		"equivalent": 0, 
		"type": "item"
	}, 
	30: {
		"name": "Трава", 
		"description": "Контрабанда", 
		"price": 500, 
		"equivalent": 100, 
		"type": "item"
	}, 
	
	31: {
		"name": "5000$", 
		"description": "Денежная купюра", 
		"price": 5000, 
		"equivalent": 1000, 
		"type": "money"
	}, 
	32: {
		"name": "5 евро", 
		"description": "Европейская валюта", 
		"price": 5, 
		"equivalent": 1, 
		"type": "money"
	}, 
	33: {
		"name": "Stone musk", 
		"description": "каменная маска", 
		"price": 5000, 
		"equivalent": 1, 
		"type": "item"
	}, 
}

func _ready():
	update_item_display()

func _process(delta):
	var new_item_id = item_picture.frame
	if new_item_id != item_id:
		item_id = new_item_id
		update_item_display()

func update_item_display():
	
	if blacklisted_items.has(item_id):
		set_item_info("ЗАПРЕЩЕНО", "Этот предмет нельзя продавать", "Цена: -", "Эквивалент: -", true)
		return
	
	
	if item_database.has(item_id):
		var item = item_database[item_id]
		set_item_info(
			item["name"], 
			item["description"], 
			"Цена: " + str(item["price"]) + " монет", 
			"Эквивалент: " + str(item["equivalent"]) + " очков", 
			false
		)
		type_item = item["type"]
	else:
		set_item_info("Неизвестный предмет", "Нет информации", "Цена: ?", "Эквивалент: ?", true)
		type_item = "unknown"

func set_item_info(name_text, description_text, price_text, equivalent_text, disabled):
	item_name_label.text = name_text
	item_description_label.text = description_text
	item_price_label.text = price_text
	item_equivalent_label.text = equivalent_text
	change_button.disabled = disabled

func _on_RightChange_pressed():
	navigate_items(1)

func _on_LeftChange_pressed():
	navigate_items( - 1)

func navigate_items(direction):
	var max_frames = item_picture.hframes * item_picture.vframes
	item_picture.frame += direction
	
	
	while blacklisted_items.has(item_picture.frame % max_frames):
		item_picture.frame += direction
	
	
	if item_picture.frame < 0:
		item_picture.frame = max_frames - 1
	elif item_picture.frame >= max_frames:
		item_picture.frame = 0

func _on_CodeText_text_changed(new_text):
	var filtered = ""
	var has_minus = false
	
	for i in range(new_text.length()):
		var c = new_text[i]
		if c >= "0" and c <= "9":
			filtered += c
		elif c == "-" and i == 0 and not has_minus:
			filtered += c
			has_minus = true
	
	
	if filtered != "" and filtered != "-":
		var num = int(filtered)
		if num > 999:
			filtered = "999"
		elif num < - 999:
			filtered = "-999"
	
	count = 0 if filtered == "" or filtered == "-" else int(filtered)
	code_text.text = filtered
	code_text.caret_position = filtered.length()

func _on_ChangeButton_pressed():
	
	if blacklisted_items.has(item_id):
		show_button_message("ПРЕДМЕТ ЗАПРЕЩЕН!", Color.red)
		return
	
	if not item_database.has(item_id):
		show_button_message("ПРЕДМЕТ НЕ НАЙДЕН!", Color.red)
		return
	
	if count <= 0:
		show_button_message("НЕКОРРЕКТНОЕ КОЛИЧЕСТВО!", Color.red)
		return
	
	
	var item = item_database[item_id]
	var points_to_add = count * item["equivalent"]
	
	
	if has_node("/root/General"):
		get_node("/root/General").points += points_to_add
		show_button_message("ПРОДАНО: +" + str(points_to_add) + " очков!", Color.green)
		
		
		count = 0
		code_text.text = "0"
	else:
		show_button_message("ОШИБКА СИСТЕМЫ!", Color.red)
	
	
	var timer = Timer.new()
	add_child(timer)
	timer.wait_time = 2.0
	timer.one_shot = true
	timer.connect("timeout", self, "_reset_button_label")
	timer.start()

func show_button_message(text, color):
	button_label.text = text
	button_label.set("custom_colors/font_color", color)

func _reset_button_label():
	button_label.text = "ПРОДАТЬ"
	button_label.set("custom_colors/font_color", Color.white)


func add_to_blacklist(item_id_to_blacklist):
	if not blacklisted_items.has(item_id_to_blacklist):
		blacklisted_items.append(item_id_to_blacklist)

func remove_from_blacklist(item_id_to_remove):
	var index = blacklisted_items.find(item_id_to_remove)
	if index != - 1:
		blacklisted_items.remove(index)


func add_item_to_database(id, name, description, price, equivalent, type):
	item_database[id] = {
		"name": name, 
		"description": description, 
		"price": price, 
		"equivalent": equivalent, 
		"type": type
	}


func convert_general_id_to_local(general_id):
	
	return int(general_id) - 1


func get_item_by_general_id(general_id):
	var local_id = convert_general_id_to_local(general_id)
	if item_database.has(local_id):
		return item_database[local_id]
	return null


func update_ui_from_general():
	var item_data = get_item_by_general_id(General.item_in_arm)
	if item_data:
		item_name_label.text = item_data["name"]
		item_description_label.text = item_data["description"]
		item_price_label.text = "Цена: " + str(item_data["price"]) + " монет"
		item_equivalent_label.text = "Эквивалент: " + str(item_data["equivalent"]) + " очков"
	else:
		item_name_label.text = "Неизвестный предмет"
		item_description_label.text = "Нет информации"
		item_price_label.text = "Цена: ?"
		item_equivalent_label.text = "Эквивалент: ?"
