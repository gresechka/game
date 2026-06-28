extends Control


var first_etap_text = "квест: \n - " + General.quests[General.id_for_check]["RUS_NAME"] + "\n\nот: \n - " + General.quests[General.id_for_check]["RUS_AUTHOR"]
var second_etap_text = "\n\nтребования: "
var three_etap_text = "\n\nнаграда: "

func _ready():
	if General.quests[General.id_for_check]["STAND_TREBOVANIA"] == "" and General.quests[General.id_for_check]["TECNIC"] == "":
		for i in range(General.quests[General.id_for_check]["TREBOVANIA"].size()):
			if General.quests[General.id_for_check]["TREBOVANIA"][i].x == 1:
				second_etap_text += "\n - Стрелы"
			elif General.quests[General.id_for_check]["TREBOVANIA"][i].x == 2:
				second_etap_text += "\n - Диски"
			elif General.quests[General.id_for_check]["TREBOVANIA"][i].x == 3:
				second_etap_text += "\n - Сломанные Диски"
			elif General.quests[General.id_for_check]["TREBOVANIA"][i].x == 4:
				second_etap_text += "\n - Стрелы 4 Части"
			elif General.quests[General.id_for_check]["TREBOVANIA"][i].x == 5:
				second_etap_text += "\n - Рокакаки"
			elif General.quests[General.id_for_check]["TREBOVANIA"][i].x == 6:
				second_etap_text += "\n - Золотые Рокакаки"
			elif General.quests[General.id_for_check]["TREBOVANIA"][i].x == 7:
				second_etap_text += "\n - Пиццы"
			elif General.quests[General.id_for_check]["TREBOVANIA"][i].x == 8:
				second_etap_text += "\n - Руки Святого Трупа"
			elif General.quests[General.id_for_check]["TREBOVANIA"][i].x == 9:
				second_etap_text += "\n - Стрелы 5 Части"
			elif General.quests[General.id_for_check]["TREBOVANIA"][i].x == 10:
				second_etap_text += "\n - Ребра Святого Трупа"
			elif General.quests[General.id_for_check]["TREBOVANIA"][i].x == 11:
				second_etap_text += "\n - Стальные Шары"
			elif General.quests[General.id_for_check]["TREBOVANIA"][i].x == 12:
				second_etap_text += "\n - Пробки"
			elif General.quests[General.id_for_check]["TREBOVANIA"][i].x == 13:
				second_etap_text += "\n - Заряженные Пробки (Спином)"
			elif General.quests[General.id_for_check]["TREBOVANIA"][i].x == 14:
				second_etap_text += "\n - Особый Стальной Шар"
			elif General.quests[General.id_for_check]["TREBOVANIA"][i].x == 15:
				second_etap_text += "\n - Таз Святого Трупа"
			elif General.quests[General.id_for_check]["TREBOVANIA"][i].x == 16:
				second_etap_text += "\n - Записка с секретом спина"
			elif General.quests[General.id_for_check]["TREBOVANIA"][i].x == 17:
				second_etap_text += "\n - Глаз Святого Трупа"
			elif General.quests[General.id_for_check]["TREBOVANIA"][i].x == 18:
				second_etap_text += "\n - Диск с душой дио"
			elif General.quests[General.id_for_check]["TREBOVANIA"][i].x == 26:
				second_etap_text += "\n - Голова Дьяволо"
			elif General.quests[General.id_for_check]["TREBOVANIA"][i].x == 27:
				second_etap_text += "\n - Голова Дио"
			elif General.quests[General.id_for_check]["TREBOVANIA"][i].x == 28:
				second_etap_text += "\n - Старые микросхемы"
			second_etap_text += ": " + str(General.quests[General.id_for_check]["TREBOVANIA"][i].y)
		if General.quests[General.id_for_check]["CUSTOM_TREB"] != "":
			second_etap_text += "\n - " + General.quests[General.id_for_check]["CUSTOM_TREB"]
	elif General.quests[General.id_for_check]["STAND_TREBOVANIA"] != "" and General.quests[General.id_for_check]["TECNIC"] == "":
		for i in range(General.quests[General.id_for_check]["TREBOVANIA"].size()):
			for q in range(General.quests[General.id_for_check]["TREBOVANIA"].size()):
				if General.quests[General.id_for_check]["TREBOVANIA"][q].x == 1:
					second_etap_text += "\n - Стрелы"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 2:
					second_etap_text += "\n - Диски"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 3:
					second_etap_text += "\n - Сломанные Диски"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 4:
					second_etap_text += "\n - Стрелы 4 Части"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 5:
					second_etap_text += "\n - Рокакаки"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 6:
					second_etap_text += "\n - Золотые Рокакаки"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 7:
					second_etap_text += "\n - Пиццы"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 8:
					second_etap_text += "\n - Руки Святого Трупа"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 9:
					second_etap_text += "\n - Стрелы 5 Части"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 10:
					second_etap_text += "\n - Ребра Святого Трупа"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 11:
					second_etap_text += "\n - Стальные Шары"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 12:
					second_etap_text += "\n - Пробки"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 13:
					second_etap_text += "\n - Заряженные Пробки (Спином)"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 14:
					second_etap_text += "\n - Особый Стальной Шар"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 15:
					second_etap_text += "\n - Таз Святого Трупа"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 16:
					second_etap_text += "\n - Записка с секретом спина"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 17:
					second_etap_text += "\n - Глаз Святого Трупа"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 18:
					second_etap_text += "\n - Диск с душой дио"
					
			second_etap_text += ": " + str(General.quests[General.id_for_check]["TREBOVANIA"][i].y)
		second_etap_text += "\n - стенд: " + General.quests[General.id_for_check]["RUS_STAND_TREB"]
		if General.quests[General.id_for_check]["CUSTOM_TREB"] != "":
			second_etap_text += "\n - " + General.quests[General.id_for_check]["CUSTOM_TREB"]
	elif General.quests[General.id_for_check]["STAND_TREBOVANIA"] == "" and General.quests[General.id_for_check]["TECNIC"] != "":
		for i in range(General.quests[General.id_for_check]["TREBOVANIA"].size()):
			for q in range(General.quests[General.id_for_check]["TREBOVANIA"].size()):
				if General.quests[General.id_for_check]["TREBOVANIA"][q].x == 1:
					second_etap_text += "\n - Стрелы"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 2:
					second_etap_text += "\n - Диски"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 3:
					second_etap_text += "\n - Сломанные Диски"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 4:
					second_etap_text += "\n - Стрелы 4 Части"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 5:
					second_etap_text += "\n - Рокакаки"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 6:
					second_etap_text += "\n - Золотые Рокакаки"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 7:
					second_etap_text += "\n - Пиццы"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 8:
					second_etap_text += "\n - Руки Святого Трупа"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 9:
					second_etap_text += "\n - Стрелы 5 Части"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 10:
					second_etap_text += "\n - Ребра Святого Трупа"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 11:
					second_etap_text += "\n - Стальные Шары"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 12:
					second_etap_text += "\n - Пробки"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 13:
					second_etap_text += "\n - Заряженные Пробки (Спином)"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 14:
					second_etap_text += "\n - Особый Стальной Шар"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 15:
					second_etap_text += "\n - Таз Святого Трупа"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 16:
					second_etap_text += "\n - Записка с секретом спина"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 17:
					second_etap_text += "\n - Глаз святого трупа"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 18:
					second_etap_text += "\n - Диск с душой дио"
			second_etap_text += ": " + str(General.quests[General.id_for_check]["TREBOVANIA"][i].y)
		second_etap_text += "\n - техника боя: " + General.quests[General.id_for_check]["TECNIC_RUS"]
		if General.quests[General.id_for_check]["CUSTOM_TREB"] != "":
			second_etap_text += "\n - " + General.quests[General.id_for_check]["CUSTOM_TREB"]
	elif General.quests[General.id_for_check]["STAND_TREBOVANIA"] != "" and General.quests[General.id_for_check]["TECNIC"] != "":
		for i in range(General.quests[General.id_for_check]["TREBOVANIA"].size()):
			for q in range(General.quests[General.id_for_check]["TREBOVANIA"].size()):
				if General.quests[General.id_for_check]["TREBOVANIA"][q].x == 1:
					second_etap_text += "\n - Стрелы"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 2:
					second_etap_text += "\n - Диски"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 3:
					second_etap_text += "\n - Сломанные Диски"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 4:
					second_etap_text += "\n - Стрелы 4 Части"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 5:
					second_etap_text += "\n - Рокакаки"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 6:
					second_etap_text += "\n - Золотые Рокакаки"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 7:
					second_etap_text += "\n - Пиццы"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 8:
					second_etap_text += "\n - Руки Святого Трупа"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 9:
					second_etap_text += "\n - Стрелы 5 Части"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 10:
					second_etap_text += "\n - Ребра Святого Трупа"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 11:
					second_etap_text += "\n - Стальные Шары"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 12:
					second_etap_text += "\n - Пробки"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 13:
					second_etap_text += "\n - Заряженные Пробки (Спином)"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 14:
					second_etap_text += "\n - Особый Стальной Шар"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 15:
					second_etap_text += "\n - Таз Святого Трупа"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 16:
					second_etap_text += "\n - Записка с секретом спина"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 17:
					second_etap_text += "\n - Глаз святого трупа"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 18:
					second_etap_text += "\n - Диск с душой дио"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 25:
					second_etap_text += "\n - Голова Дьяволо"
				elif General.quests[General.id_for_check]["TREBOVANIA"][q].x == 26:
					second_etap_text += "\n - Голова Дио"
				elif General.quests[General.id_for_check]["TREBOVANIA"][i].x == 27:
					second_etap_text += "\n - Старые микросхемы"
				elif General.quests[General.id_for_check]["TREBOVANIA"][i].x == 28:
					second_etap_text += "\n - Чип"
			second_etap_text += ": " + str(General.quests[General.id_for_check]["TREBOVANIA"][i].y)
		second_etap_text += "\n - стенд: " + General.quests[General.id_for_check]["RUS_STAND_TREB"]
		second_etap_text += "\n - техника боя: " + General.quests[General.id_for_check]["TECNIC_RUS"]
		if General.quests[General.id_for_check]["CUSTOM_TREB"] != "":
			second_etap_text += "\n - " + General.quests[General.id_for_check]["CUSTOM_TREB"]
	for p in range(General.quests[General.id_for_check]["REWARD"].size()):
		if General.quests[General.id_for_check]["REWARD"][p].x == 0:
			three_etap_text += "\n - Стрелы"
		elif General.quests[General.id_for_check]["REWARD"][p].x == 1:
			three_etap_text += "\n - Диски"
		elif General.quests[General.id_for_check]["REWARD"][p].x == 2:
			three_etap_text += "\n - Сломанные Диски"
		elif General.quests[General.id_for_check]["REWARD"][p].x == 3:
			three_etap_text += "\n - Стрелы 4 Части"
		elif General.quests[General.id_for_check]["REWARD"][p].x == 4:
			three_etap_text += "\n - Рокакаки"
		elif General.quests[General.id_for_check]["REWARD"][p].x == 5:
			three_etap_text += "\n - Золотые Рокакаки"
		elif General.quests[General.id_for_check]["REWARD"][p].x == 6:
			three_etap_text += "\n - Пиццы"
		elif General.quests[General.id_for_check]["REWARD"][p].x == 7:
			three_etap_text += "\n - Руки Святого Трупа"
		elif General.quests[General.id_for_check]["REWARD"][p].x == 8:
			three_etap_text += "\n - Стрелы 5 Части"
		elif General.quests[General.id_for_check]["REWARD"][p].x == 9:
			three_etap_text += "\n - Ребра Святого Трупа"
		elif General.quests[General.id_for_check]["REWARD"][p].x == 10:
			three_etap_text += "\n - Стальные Шары"
		elif General.quests[General.id_for_check]["REWARD"][p].x == 11:
			three_etap_text += "\n - Пробки"
		elif General.quests[General.id_for_check]["REWARD"][p].x == 12:
			three_etap_text += "\n - Заряженные Пробки (Спином)"
		elif General.quests[General.id_for_check]["REWARD"][p].x == 13:
			three_etap_text += "\n - Особые Стальные Шары"
		elif General.quests[General.id_for_check]["REWARD"][p].x == 14:
			three_etap_text += "\n - Таз Святого Трупа"
		elif General.quests[General.id_for_check]["REWARD"][p].x == 15:
			three_etap_text += "\n - Записка с секретом спина"
		elif General.quests[General.id_for_check]["REWARD"][p].x == 16:
			three_etap_text += "\n - Глаз Святого Трупа"
		elif General.quests[General.id_for_check]["REWARD"][p].x == 17:
			three_etap_text += "\n - Диск с душой дио"
		elif General.quests[General.id_for_check]["REWARD"][p].x == 28:
			three_etap_text += "\n - Чип"
		three_etap_text += ": " + str(General.quests[General.id_for_check]["REWARD"][p].y)
	if General.quests[General.id_for_check]["CUSTOM_REW"] != "":
		three_etap_text += "\n - " + General.quests[General.id_for_check]["CUSTOM_REW"]

func _physics_process(delta):
	
	if General.quests[General.id_for_check]["ID"] == 11:
		$TextureRect / Label2.text = \
\
\
\
\
\
\
		"квест добыча кости дио\r\nот энрико пуччи\r\n\r\nтребования: получить кость дио\r\nнаграда: продолжение пути достигания рая\r\n\r\nподсказка:\r\n- получить кость дио можно убив самого\n  дио (шанс выпадения - 10%)\n\nПосле выполнения идите к пуччи!"
	elif General.quests[General.id_for_check]["ID"] == 11.1:
		$TextureRect / Label2.text = \
\
\
\
\
\
\
		"квест добычи диска памяти джотаро\r\nот энрико пуччи\r\n\r\nтребования: получить диск джотаро\r\nнаграда: продолжение пути достигания рая\r\n\r\nподсказка:\r\n- чтобы из джотаро выпал диск ввиде предмета, вам надо убить его 2 атакой вайт снейка(диском). Джотаро находиться в тюрьме в которую можно попасть с помощью валентайна"
	elif General.quests[General.id_for_check]["ID"] == 11.2:
		$TextureRect / Label2.text = \
\
\
\
\
\
\
		"квест получения зелёного ребёнка\r\nот энрико пуччи\r\n\r\nтребования: убить 36 преступников взяв с собой костью дио\r\nнаграда: продолжение пути достигания рая\r\n\r\nподсказка:\r\n- отправьтесь в тюрьму, возьмите кость дио в руку и зайдите в бой против преступников"
	elif General.quests[General.id_for_check]["ID"] == 11.3:
		$TextureRect / Label2.text = \
\
\
\
\
\
\
		"квест made in heaven\r\nот энрико пуччи\r\n\r\nтребования: найти в пустыню гору и достигнуть рая\r\nнаграда: полученине made in heaven\r\n\r\nподсказка:\r\n- идите вверх от спавна в пустыне, там будет место появления рая"

	elif General.quests[General.id_for_check]["ID"] == 12.0:
		$TextureRect / Label2.text = "хм... буччелати сказал про какого то луку, интересно кто это? дружелюбный ли он? а если..."
	elif General.quests[General.id_for_check]["ID"] == 12.1:
		$TextureRect / Label2.text = "я встретил этого луку, но он оказался не очень добрым, что скажет буччилати? может, лучше ему не говорить что это был я..."
	elif General.quests[General.id_for_check]["ID"] == 12.2:
		$TextureRect / Label2.text = "я победил буччелати, что он скажет?"
	elif General.quests[General.id_for_check]["ID"] == 12.3:
		$TextureRect / Label2.text = "вы вступили в ряди мафии passione, в подразделение буччилати, вас надо познакомиться с остальными учасниками банды буччилати, идите в право от места встречи"
	elif General.quests[General.id_for_check]["ID"] == 12.31:
		$TextureRect / Label2.text = "ждём поручения от буччилати"
	elif General.quests[General.id_for_check]["ID"] == 12.32:
		$TextureRect / Label2.text = "задание от буччилати\n\nнадо убить пеши который похож на ананас, по словам буччилати - он угражает дочери босса"
	elif General.quests[General.id_for_check]["ID"] == 12.33:
		$TextureRect / Label2.text = "задание от буччилати(выполнено)\n\nнадо убить пеши который похож на ананас, по словам буччилати - он угражает дочери босса"
	elif General.quests[General.id_for_check]["ID"] == 12.34:
		$TextureRect / Label2.text = "задание от буччилати\n\nнадо отправить к римскому коллизею где босс и ждёт дочь\n\nж/д для отправки находиться на севере неаполя, ж/д также обозначен на карте значком $"
	elif General.quests[General.id_for_check]["ID"] == 12.35:
		$TextureRect / Label2.text = "задание от буччилати\n\nнадо убить босса, его называют дьяволо"




	else:
		$TextureRect / Label2.text = first_etap_text + second_etap_text + three_etap_text
func _on_TouchScreenButton_pressed():
	General.podrobnosti_activate = false
	queue_free()

