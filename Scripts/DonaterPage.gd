extends CanvasLayer








func _ready():
	$ImageDonater.frame = 0


func _process(delta):
	var author = ""
	var text = ""
	if $ImageDonater.frame == 0:
		author = "Ваас"
		text = " \"Безумие-это повторение одного и того же действия раз за разом в надежде на его изменение,Скажи джейсон что мы все безумцы\""
	elif $ImageDonater.frame == 1:
		author = "Виктор"
		text = "Желаю чтобы проект развивался , и с каждым обновлением становился еще лучше"
	elif $ImageDonater.frame == 2:
		author = "Lpk1nax"
		text = "Умные мисли меня преследовали но я их быстрее"
	elif $ImageDonater.frame == 3:
		author = "Gradus"
		text = "«Пользуйся временем, оно не всегда на твоей стороне»."
	elif $ImageDonater.frame == 4:
		author = "Nexus"
		text = "❝ Неважно, возможно это или нет. Я это сделаю, потому что хочу сделать. ❞"
	elif $ImageDonater.frame == 5:
		author = "chocolateeye"
		text = "❝что уплочено,должно быть проглоченно ❞"
	elif $ImageDonater.frame == 6:
		author = "strela"
		text = "❝ Доволен ты этим или нет, но если ты один, то никакого веселья тебя не ждёт. ❞"
	elif $ImageDonater.frame == 7:
		author = "Dima over"
		text = "❝У кого слоны, тому принадлежит будущее❞"
	elif $ImageDonater.frame == 8:
		author = "айзен"
		text = "как то раз вне зночай сунул🤫 .|. в английский чай и сразу вмиг мне стало клёво .|. английский чай бяка"
	elif $ImageDonater.frame == 9:
		author = "doopslol"
		text = "как то раз я не взначай..."
	elif $ImageDonater.frame == 10:
		author = "koruin"
		text = "Не бывает плохих персонажей, бывают Сейбл-мейны❞"
	elif $ImageDonater.frame == 11:
		author = "Lolkekazaza"
		text = "Негры пидорасы"
	elif $ImageDonater.frame == 12:
		author = "Адольф Арбузович"
		text = "раньше я ходил в магазин со 100 рублями и выходил с полными пакетами, а сейчас там поставили камеры."
	$ThxDonater.text = "Спасибо за поддержку " + str(author) + "!"
	$Text.text = str(text)
func exit():
	Transition.change_scene("res://GeneralGameScenes/GeneralMenu.tscn", "Black")


func _on_PageRight_pressed():
	$ImageDonater.frame -= 1



func _on_PageLeft_pressed():
	$ImageDonater.frame += 1
