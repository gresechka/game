extends CanvasLayer
var custom_text = ""
func _ready():
	$Control2 / CameraSpeedRed / HScrollBar.value = General.camera_speed
	$Control2 / CameraScale / HScrollBar.value = 2 - General.camera_scale.x
	$Control2 / PlayerID.text = "your id: " + General.MyID

func _physics_process(delta):
	General.camera_speed = $Control2 / CameraSpeedRed / HScrollBar.value
	General.camera_scale = Vector2(2 - $Control2 / CameraScale / HScrollBar.value, 2 - $Control2 / CameraScale / HScrollBar.value)
	
	
func _on_CodeButton_pressed():
	var new_text = $Control2 / CodeBox / CodeText.text
	if General.general_codes.find($Control2 / CodeBox / CodeText.text.to_lower()) != - 1 and General.activate_codes.find($Control2 / CodeBox / CodeText.text.to_lower()) == - 1:
		reward_code($Control2 / CodeBox / CodeText.text.to_lower())
		$Control2 / CodeBox / Label2.modulate = Color(24, 98, 0, 255)
		$Control2 / CodeBox / Label2.text = "Код введен успешно!"
		General.activate_codes.append($Control2 / CodeBox / CodeText.text.to_lower())
		General.save_save()
		$Control2 / CodeBox / CodeText.text = ""
	elif General.DecodeSCoinsCode(new_text, General.MyID, General.login) != - 1 and General.activate_codes.find(new_text) == - 1:
		General.s_coins += General.DecodeSCoinsCode(new_text, General.MyID, General.login)
		$Control2 / CodeBox / Label2.modulate = Color(24, 98, 0, 255)
		$Control2 / CodeBox / Label2.text = "покупка прошла успешно!"
		General.activate_codes.append(new_text)
		General.save_save()
		$Control2 / CodeBox / CodeText.text = ""
	elif General.general_codes.find($Control2 / CodeBox / CodeText.text.to_lower()) == - 1 and General.DecodeSCoinsCode(new_text, General.MyID, General.login) != - 1:
		$Control2 / CodeBox / CodeText.text = ""
		$Control2 / CodeBox / Label2.text = "Код неверен. " + custom_text
		$Control2 / CodeBox / Label2.modulate = Color(172, 0, 0, 255)
	elif General.activate_codes.find($Control2 / CodeBox / CodeText.text.to_lower()) != - 1 or General.activate_codes.find(new_text) != - 1:
		$Control2 / CodeBox / CodeText.text = ""
		$Control2 / CodeBox / Label2.text = "Вы уже ввели этот код."
		$Control2 / CodeBox / Label2.modulate = Color(172, 0, 0, 255)


func _on_BackButton_pressed():
	General.toGameGeneral()

	General.save_save()
	


func _on_CodeText_text_entered(new_text):
	if General.general_codes.find(new_text.to_lower()) != - 1 and General.activate_codes.find(new_text.to_lower()) == - 1:
		reward_code(new_text.to_lower())
		$Control2 / CodeBox / Label2.modulate = Color(24, 98, 0, 255)
		$Control2 / CodeBox / Label2.text = "Код введен успешно!"
		General.activate_codes.append(new_text.to_lower())
		General.save_save()
		$Control2 / CodeBox / CodeText.text = ""
	elif General.DecodeSCoinsCode(new_text, General.MyID, General.login) != - 1:
		$Control2 / CodeBox / Label2.modulate = Color(24, 98, 0, 255)
		$Control2 / CodeBox / Label2.text = "покупка прошла успешно!" + " + " + str(General.DecodeSCoinsCode(new_text, General.MyID, General.login)) + " s-койнов"
		General.activate_codes.append(new_text.to_lower())
		General.save_save()
		$Control2 / CodeBox / CodeText.text = ""
	elif General.general_codes.find(new_text.to_lower()) == - 1:
		$Control2 / CodeBox / CodeText.text = ""
		$Control2 / CodeBox / Label2.text = "Код неверен. " + custom_text
		$Control2 / CodeBox / Label2.modulate = Color(172, 0, 0, 255)
		custom_text = ""
	elif General.activate_codes.find(new_text.to_lower()) != - 1:
		$Control2 / CodeBox / CodeText.text = ""
		$Control2 / CodeBox / Label2.text = "Вы уже ввели этот код."
		$Control2 / CodeBox / Label2.modulate = Color(172, 0, 0, 255)

func reward_code(code):
	if code == "2ktgsubs":
		General.s_coins += 20
	elif code == "summerday":
		General.s_coins += 15
	elif code == "kakafkaloh":
		General.s_coins += 5
	elif code == "spidloh":
		General.add_item(0, 2000)
		General.add_item(1, 2000)
		General.add_item(2, 2000)
		General.play_time = 9659


func _on_GenerateInformation_pressed():
	$Control2 / CodeBox2 / CodeText.text = "LOGIN:" + str(General.login) + " ID:" + str(General.MyID)
