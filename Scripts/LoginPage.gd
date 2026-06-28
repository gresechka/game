extends CanvasLayer


var tournament_history = []
var encountered_enemies = {}


func _process(delta):
	pass


func _ready():




	var AllEnemys: Array
	







	if General.sedwc_version <= General.build_version:
		General.sedwc_version = General.build_version
	
	
	
		$Center / nickname.visible = false
		if General.login == "":
			$Center / Login / TextureRect.visible = true
			$Center / Login / CodeText.visible = true
			$Center / Login / Node2D.position = Vector2(291.333, 5)
			$Center / hello.rect_position = Vector2(96, 120)
			$Center / hello.text = "Приветствую, введите ваш игровой никнейм!"
		else:
			$Center / Login / CodeText.text = General.login
			$Center / Login / TextureRect.visible = false
			$Center / Login / CodeText.visible = false
			$Center / hello.text = "Нажмите войти!"
			$Center / hello.rect_position = Vector2(80, 136)
			$Center / Login / Node2D.position = Vector2(210.333, 5)
			$Center / Login / Node2D / CodeButton / Label.text = "войти"
	else:
		$Center / hello.text = "Данная версия устарела! У вас уже есть сохранения на более новой, вернитесь на неё!"
		$Center / Login / TextureRect.visible = false
		$Center / Login / CodeText.visible = false
		$Center / Login / Node2D / CodeButton.visible = false
		



















func _on_CodeButton_pressed():
	General.SoundPlay("res://Music/HitUI.mp3")
	if (General.login != "" or General.login != "meanil" or General.login != "cyberelisei" or General.login != "melanin" or $Center / Login / CodeText.text != "") and General.login != $Center / Login / CodeText.text.to_lower():
		General.login = $Center / Login / CodeText.text.to_lower()
		$Center / nickname.visible = true
		$Center / nickname.text = "ваш игровой никнейм - " + General.login + ", нажмите на кнопку  ещё раз чтобы подтвердить"
		$AnimationPlayer.play("view")
	elif General.login == $Center / Login / CodeText.text.to_lower() and General.login != "":
		General.save_save()
		$Center / hello.text = "3"
		$Center / nickname.text = "вы успешно зарегистрировались!"
		$AnimationPlayer.play("view")
		$AnimationPlayer2.play("buttHide")
		$Center / nickname.visible = true
		yield(get_tree().create_timer(1.0), "timeout")
		$Center / hello.text = "2"
		yield(get_tree().create_timer(1.0), "timeout")
		$Center / hello.text = "1"
		yield(get_tree().create_timer(0.7), "timeout")
	
		$Go.play("Go")
		yield(get_tree().create_timer(0.3), "timeout")
		$Center / hello.text = "0"

		get_tree().change_scene("res://GeneralGameScenes/GeneralMenu.tscn")
		


