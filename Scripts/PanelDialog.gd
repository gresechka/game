extends TextureButton

func _on_Panel_pressed():
	if General.text_get_animated == false:
		General.text_speed = 0.05
		
		
		
		if General.text_dialog == "Для того чтобы ты мог выполнять последующие мои задание тебе необходимо приобрести дом за 100к$, мои задание будут давать тебе единицы мастерства, которые ты можешь использовать для прокачки техник.":
			if $TextAnswer.text == "Хорошо":
				dialog_recreate("Понял", 0, 0, 0, 0, "Если согласен с условием то для дальнейших заданий тебе следует приобрести дом за 100к$.")
				General.add_quest("Джотаро", 1, "Жильё", [], [], "", "Покупка дома", "Джотаро Куджо", "", false, "", "", "Купить дом за 100к$", "Новые задания")
				message()
			elif $TextAnswer.text == "Позже":
				dialog_end()
		elif General.text_dialog == "Если согласен с условием то для дальнейших заданий тебе следует приобрести дом за 100к$.":
			if $TextAnswer.text == "Понял":
				dialog_end()
		elif General.text_dialog == "Отлично. Теперь перейдем ко второму этапу. Твоя задача - принести мне 3 диска. В награду я дам тебе еще одну руку трупа.":
			if $TextAnswer.text == "Понял":
				General.add_quest("Джотаро", 1.1, "Тест 2", [Vector2(2, 3)], [Vector2(7, 1)], "", "Проверочный Квест 2", "Джотаро Куджо", "", true, "", "", "", "")
				message()
				dialog_end()
		elif General.text_dialog == "Напоминаю. Принеси мне 3 диска. Прочие подробности ты можешь узнать в меню квестов.":
			if $TextAnswer.text == "Понял":
				dialog_end()
		elif General.text_dialog == "Напоминаю. Принеси мне 1 стрелу имея Зе Ворлд. Прочие подробности ты можешь узнать в меню квестов.":
			if $TextAnswer.text == "Понял":
				dialog_end()
				
				
				
				
				
				
				
				
				
	
		elif General.text_dialog == "эй жулик, ты что забыл на моём районе?":
			if $TextAnswer.text == General.answer_1:
				dialog_recreate("у меня нету денег", "держи 1к$", 0, 0, 0, "проблемы? ты серьёзно? знаешь правило дружбы трёх не? 1 - не обманывай, 2 - не держи зла, 3 - не проявляй неуважение. а ты, проявил глубокое неуважение ко мне! в знак моральной компеснации... показал свои корманы!")
			if $TextAnswer.text == General.answer_2:
				dialog_end()
		elif General.text_dialog == "проблемы? ты серьёзно? знаешь правило дружбы трёх не? 1 - не обманывай, 2 - не держи зла, 3 - не проявляй неуважение. а ты, проявил глубокое неуважение ко мне! в знак моральной компеснации... показал свои корманы!":
			if $TextAnswer.text == General.answer_1:
				if General.money >= 1000:
					dialog_recreate("что?", 0, 0, 0, 0, "кому ты врёшь?! ну всё, ты мне надоел дружок, если не хочешь по хорошему - будет по плохому")
				else:
					dialog_recreate("ок", "нет!", 0, 0, 0, "проваливай с моих глаз!")
			elif $TextAnswer.text == General.answer_2:
				if General.money >= 1000:
					General.money -= 1000
					General.message_spawn("Center", "вы отдали 1к$")
					dialog_recreate("ок", 0, 0, 0, 0, "так бы и сразу, сопля, а теперь проваливай!")
				else:
					General.message_spawn("Center", "у вас нету 1000$")
					dialog_end()
					
		elif General.text_dialog == "проваливай с моих глаз!":
			if $TextAnswer.text == General.answer_2:
				dialog_recreate("что?", 0, 0, 0, 0, "ты мне надоел, дружок, я уже красный, по культурному не выйдет!")
			else:
				dialog_end()
				
				
		elif General.text_dialog == "кому ты врёшь?! ну всё, ты мне надоел дружок, если не хочешь по хорошему - будет по плохому" or General.text_dialog == "ты мне надоел, дружок, я уже красный, по культурному не выйдет!":
			General.EnemyName = "luka"
			Transition.change_scene("res://GeneralGameScenes/LukaEnemyArena.tscn", "Black")
			General.seconds_get_start = false
			dialog_end()



		elif General.text_dialog == "бонджорно! лука в последнее время потерял страх, эх, ладно":
			dialog_end()
			if General.search_id(12.0) == - 1:
				General.add_quest("", 12.0, "", [], [], "", "", "", "", false, "", "", "", "")
		elif General.text_dialog == "я слышал, лука был убит недавно у своего района. я хотел бы узнать - ты знаешь что небудь об этом?":

			dialog_recreate("нет", 0, 0, 0, 0, "эй ты! я спрашиваю, это ты убил луку?!")

		elif General.text_dialog == "эй ты! я спрашиваю, это ты убил луку?!":
			General.SoundPlay("res://Music/ManVoice_0.mp3", {"Volume_db": 5})

			dialog_recreate("что?!", 0, 0, 0, 0, "я знаю как определить лжеца, у него начинает потеть и блестеть лицо, но чтобы сказать ещё точнее - я могу попробывать его пот на вкус")
		elif General.text_dialog == "я знаю как определить лжеца, у него начинает потеть и блестеть лицо, но чтобы сказать ещё точнее - я могу попробывать его пот на вкус":

			dialog_recreate("чего нафиг?", 0, 0, 0, 0, "*.*.*...это вкус лжеца, поршивец! ты обманул меня, это значит - что я выпытаю информацию из тебя!")
			General.SoundPlay("res://Music/PunchPlayer.mp3")
			yield(get_tree().create_timer(0.1), "timeout")
			General.SoundPlay("res://Music/PunchPlayer.mp3")

		elif General.text_dialog == "кажется, убийца луки не такой уж простофиля, братан, я восхищён твоей силой":
			dialog_recreate("могу попробовать", "нет спасибо", 0, 0, 0, "раз ты настолько неплох, я готов пригласить тебя в нашу, не очень легальную организацию, что скажешь?")

		elif General.text_dialog == "раз ты настолько неплох, я готов пригласить тебя в нашу, не очень легальную организацию, что скажешь?":
			dialog_recreate("так", 0, 0, 0, 0, "хорошо, наша мафия ходит под именем possione, на верху иерархической пирамиды находиться босс, информация о котором скрывается, сразу под ним идут советники, а под ними лейтинанты, которые управляют своими людьми")
		elif General.text_dialog == "хорошо, наша мафия ходит под именем possione, на верху иерархической пирамиды находиться босс, информация о котором скрывается, сразу под ним идут советники, а под ними лейтинанты, которые управляют своими людьми":
			dialog_recreate("я согласен", "отказываюсь", 0, 0, 0, "я один из этих лейтинантов, моё имя - бруно буччелати, я руковажу бандой телохранителей босса, она начала существовать ещё 1992 году, пока что в моей банде 5 гангстеров (не считая меня), мы все обладаем стендами, свыше мне поступило задание убить слезливого луку, но ты сделал это за нас, я и вижу в тебе потенциал, готов вступить к нам? твоя жизнь сильно измениться")


		elif General.text_dialog == "я один из этих лейтинантов, моё имя - бруно буччелати, я руковажу бандой телохранителей босса, она начала существовать ещё 1992 году, пока что в моей банде 5 гангстеров (не считая меня), мы все обладаем стендами, свыше мне поступило задание убить слезливого луку, но ты сделал это за нас, я и вижу в тебе потенциал, готов вступить к нам? твоя жизнь сильно измениться":
			if $TextAnswer.text == General.answer_1:
				
				for i in General.quests.size():
					if General.quests[i]["ID"] == 12.2:
						General.quests.remove(i)
						General.add_quest("", 12.3, "", [], [], "", "", "", "", false, "", "", "", "")
				
				
				
				
				dialog_recreate("понял", 0, 0, 0, 0, "отлично, для начала - тебе надо познакомиться к остальными учасниками моей банды, приходи в ресторан, это идти вправо")
			else:
				dialog_end()
		elif General.text_dialog == "..кхм, кхм. и так, товарищи гангстеры, Босс сообщил, что у него есть дочь, нам надо защитить её ценой жизни и дать возможность встречиться с боссом. я знаю пару ходячих помех которые могут убить её, соответственно, нам нужно их устронить их прежде тем отправиться, новинький, это задание относиться ко всем, и ты тоже должен нам помочь.":
			dialog_recreate("понял", 0, 0, 0, 0, "тот кого стоит убрать, это пеши, он тоже состоит в организации босса, но это не так важно, найди пеши и завали его! ты должен узнать его сразу, он похож на ананас...")

		elif General.text_dialog == "тот кого стоит убрать, это пеши, он тоже состоит в организации босса, но это не так важно, найди пеши и завали его! ты должен узнать его сразу, он похож на ананас...":

				
				
				for i in General.quests.size():
					if General.quests[i]["ID"] == 12.31:
						General.quests.remove(i)
						General.add_quest("", 12.32, "", [], [], "", "", "", "", false, "", "", "", "")
				dialog_end()


		elif General.text_dialog == "*.*.*...это вкус лжеца, поршивец! ты обманул меня, это значит - что я выпытаю информацию из тебя!":
			General.EnemyName = "bucciarati"
			Transition.change_scene("res://GeneralGameScenes/LukaEnemyArena.tscn", "Black")
			General.seconds_get_start = false
			dialog_end()
		
		
		
		
		
		elif General.text_dialog == "желаете отправиться в рим? проезд стоит 1k$":
			if $TextAnswer.text == General.answer_1:
				if General.money >= 1000:
					General.money -= 1000
					General.other_save["world"] = "rom"
			
					General.save_save()
					General.toGameGeneral("Black", true)
			elif $TextAnswer.text == General.answer_2:
				dialog_end()

		elif General.text_dialog == "желаете отправиться в неаполь? проезд стоит 1k$":
			if $TextAnswer.text == General.answer_1:
				if General.money >= 1000:
					General.money -= 1000
					General.other_save["world"] = "italy"
			
					General.save_save()
					General.toGameGeneral("Black", true)
			elif $TextAnswer.text == General.answer_2:
				dialog_end()


		elif General.text_dialog == "почему ты пришёл ко мне?":
			if $TextAnswer.text == General.answer_1:
				dialog_recreate("понял", 0, 0, 0, 0, "таск? это мой стенд, я получил его благодаря слиянию с рукой святого трупа, не думаю что это что-то скажет тебе")

			else:
				dialog_end()
		elif General.text_dialog == "Невероятно я даже не думал о том, что два одинаковых стенда могут существовать у разных личностей, ты хочешь чтобы я тебе помог с его развитием?.":
			if $TextAnswer.text == General.answer_1:
				dialog_recreate("Хорошо", "Потом", 0, 0, 0, "Не надейся, что обучение будет бесплатно. С тебя 3000$, и я буду твоим учителем вплоть до финальных актов твоего стенда.")

			else:
				dialog_end()
		elif General.text_dialog == "Самым главным элементом в развитие Таска являються части святого трупа, их можно получить одолев валентайна который находиться в турнире, принеси руку святого трупа что бы я удостоврерился в твоих возможностях":
			if $TextAnswer.text == General.answer_1:
				General.add_quest("Джонни", 2.6, "Валентайн", [Vector2(8, 1)], [], "", "Принесите руку святого трупа одолев Валентайна", "Джонни Джостар", "", false, "", "", "", "Дальнейшее развитие таска")
				dialog_end()
			else:
				dialog_end()
		elif General.text_dialog == "Ты хочешь сказать, что хочешь иметь стенд того же типа, что и мой Таск, и в будущем развить его?":
			if $TextAnswer.text == General.answer_1:
				dialog_recreate("Я готов", "Лучше потом", 0, 0, 0, "Не думал, что в мире могут существовать стенды подобные моему... Раз так, скорее всего и развитие у них подобное, поэтому я могу стать твоим учителем.")
			else:
				dialog_end()
		elif General.text_dialog == "Не думал, что в мире могут существовать стенды подобные моему... Раз так, скорее всего и развитие у них подобное, поэтому я могу стать твоим учителем.":
			if $TextAnswer.text == General.answer_1:
				dialog_recreate("По рукам", "Грабеж!", 0, 0, 0, "Не надейся, что обучение будет бесплатно. С тебя 3000$, и я буду твоим учителем вплоть до финальных актов твоего стенда.")
			else:
				dialog_end()
		elif General.text_dialog == "Не надейся, что обучение будет бесплатно. С тебя 3000$, и я буду твоим учителем вплоть до финальных актов твоего стенда.":
			if $TextAnswer.text == General.answer_1:
				if General.money >= 3000:
					General.SoundPlay("res://Music/BuySound.mp3")
					General.money -= 3000
					dialog_recreate("как?", 0, 0, 0, 0, "Хорошо. Тогда перейдем ко второму уроку. Для того, что-бы развить Таск до 2 акта - тебе надо понять концпецию золотого сечения")


			else:
				dialog_end()
		elif General.text_dialog == "Хорошо. Тогда перейдем ко второму уроку. Для того, что-бы развить Таск до 2 акта - тебе надо понять концпецию золотого сечения":
			if $TextAnswer.text == General.answer_1:
				dialog_recreate("Чего", 0, 0, 0, 0, "Способов есть много. Идеальное сечение/пропорция - это когда большая часть к меньшей части относиться также, как полная часть к большей")
			else:
				dialog_end()
		elif General.text_dialog == "Способов есть много. Идеальное сечение/пропорция - это когда большая часть к меньшей части относиться также, как полная часть к большей":
			if $TextAnswer.text == General.answer_1:
				dialog_recreate("Но как?", 0, 0, 0, 0, "Тебе придется попытаться это понять, но самое важное - золотая спираль. С ее помощью мы и будем развивать твой таск")
			else:
				dialog_end()
		elif General.text_dialog == "Тебе придется попытаться это понять, но самое важное - золотая спираль. С ее помощью мы и будем развивать твой таск":
			if $TextAnswer.text == General.answer_1:
				dialog_recreate("Понял", 0, 0, 0, 0, "Все просто, возьмем легкую мини-игру. Золотая спираль окружает нас везде, и не важно, создал это человек, либо это создала природа. Подойди к любому дереву, и попытайся найти 5 идеальных листочков. Повтори процесс 5 раз, и тогда примерая концпеция золотой спирали будет тебе понятна")
			else:
				dialog_end()
		elif General.text_dialog == "Все просто, возьмем легкую мини-игру. Золотая спираль окружает нас везде, и не важно, создал это человек, либо это создала природа. Подойди к любому дереву, и попытайся найти 5 идеальных листочков. Повтори процесс 5 раз, и тогда примерая концпеция золотой спирали будет тебе понятна":
			if $TextAnswer.text == General.answer_1:
				General.add_quest("Джонни", 2.1, "Акт 2", [], [], "", "Квест на Таск Акт 2", "Джонни Джостар", "", false, "", "", "Найти 25 идеальных листочков с деревьев", "Возможность развития таска с помощью ребра святого трупа")
				message()
				dialog_end()
			else:
				dialog_end()
			
		elif General.text_dialog == "Последний этап, тебе нужно одолеть истинного валентайна, который находиться на 50 уровне турнира и обладает способностью лов трейн, по нему проходит только урон от бесконечного спина, удачи!":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
			else:
				dialog_end()
		elif General.text_dialog == "Мы с тобой прощаемся, ты достиг вершины эволюции таска, таск акт 4, удачи путник!":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
			if $TextAnswer.text == General.answer_2:
				dialog_recreate("Хорошо!", "Проехали", 0, 0, 0, "Тебе нужна помощь? В таком случае я могу усовершенстовавать твои навыки владения таск акт 4 но всего на 10 битв, мне ничего не надо...")
		elif General.text_dialog == "Тебе нужна помощь? В таком случае я могу усовершенстовавать твои навыки владения таск акт 4 но всего на 10 битв, мне ничего не надо...":
			if $TextAnswer.text == General.answer_1:
				if General.current_support["Name"] == "None":
					General.create_support("Johny", 10, 0)
					General.message_spawn("Center", "Джонни теперь ваш помощник!")
					dialog_end()
				else:
					General.message_spawn("Center", "У вас уже есть помощник!")
			elif $TextAnswer.text == General.answer_2:
				dialog_end()
		elif General.text_dialog == "Неплохо, неплохо... Теперь ты владеешь 2 Актом своего стенда.. Что-ж, для следующего развития тебе понадобиться найти одного странника, который имеет отверстии в руках. Поговори с ним, и он даст тебе совет, который поможет развить тебе TUSK ACT 3":
			if $TextAnswer.text == General.answer_1:
				General.add_quest("Джонни", 2.2, "Акт 3", [], [], "TuskAct2", "Квест на Таск Акт 3", "Джонни Джостар", "Таск Акт 2", false, "", "", "Поговорить с странником, который имеет отверстия в руках", "Возможность развития таск акт 2 с помощью таза святого трупа")
				message()
				dialog_end()
				General.message_spawn("Center", "Странника можно встретить в бою. Поговорите с ним, и он даст вам совет.")
			else:
				dialog_end()
		elif General.text_dialog == "Ты уже почти у вершины разввития таска, теперь тебе нужно обрести технику идеального вращения у джайро":
			if $TextAnswer.text == General.answer_1:
				General.add_quest("Джонни", 2.3, "Акт 3.5", [], [], "TuskAct3", "Промежуточный этап для таск акт 4", "Джонни Джостар", "Таск Акт 3", false, "PERFECT SPIN", "ИДЕАЛЬНЫЙ СПИН", "", "Возможность противостоять последнему врагу")
				message()
				dialog_end()
			else:
				dialog_end()
		elif General.text_dialog == "Ты уже взял одно из моих заданий. Подробнее о нем можешь узнать в меню квестов.":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
			else:
				dialog_end()
		elif General.text_dialog == "Ты смог его найти... Следующий акт последний. Но сейчас его нельзя развить. Ожидай его добавления в следующих обновлениях. Удачи!":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
		elif General.text_dialog == "Поздравляю, ты уже выполнил задание на развитие Таск Акт 2. Что-бы мы могли продолжить в будущем - используй ребро святого трупа." or General.text_dialog == "Поздравляю, ты уже выполнил задание на развитие Таск Акт 3. Что-бы мы могли продолжить в будущем - используй таз святого трупа.":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
		elif General.text_dialog == "Свой первый акт я развил с помощью СПИНА, поэтому вот твое первое задание: Обучись СПИНУ у Джайро Цеппели. СПИН - одна из самых главных частей развития Таска, и ему подобных. В награду я тебе дам Ребро Святого Трупа, активируя которое, твой стенд получит развитие.":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
		elif General.text_dialog == "Ты сбросил Таск Акт 1. Что-бы мы могли продолжить в будущем - верни таск акт 1 с помощью руки святого трупа, а после используй ребро святого трупа.":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
		elif General.text_dialog == "Отлично, теперь получи таз святого трупа, если у тебя его нет, убив валентайна, и используй его имея спин и таск акт 2.":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
		elif General.text_dialog == "Отлично, теперь получи ребро святого трупа, если у тебя его нет, убив валентайна, и используй его имея спин и таск акт 1.":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
	
		elif General.text_dialog == "Меня зовут Фанни Валентайн! Мои клоны размещены по всему миру, я могу тебя телепортировать в точки которые ты захочешь но за оплату в размере 25000, не бойся это за одну телепортацию, согласен на сделку?":
			if $TextAnswer.text == General.answer_1:
				if General.money >= 25000:
					dialog_end()
					General.money -= 25000
					General.message_spawn("Center", "Вы приобрели телепорт!")
					General.teleport_charges += 1
					General.save_save()
					General.SoundPlay("res://Music/BuySound.mp3", {"Volume_db": 5})
					get_node("/root/" + get_tree().current_scene.name + "/GUI").get_node("TeleportPanel").visible = true
					get_node("/root/" + get_tree().current_scene.name + "/GUI").get_node("TeleportPanel/AnimationPlayer").play("start")


				else:
					General.message_spawn("Center", "У вас нет 25000$")
					dialog_end()
			elif $TextAnswer.text == General.answer_2:
				print("work")
				dialog_end()
		elif General.text_dialog == "Меня зовут Фанни Валентайн! Мои клоны размещены по всему миру, я могу тебя телепортировать в точки которые ты захочешь но за оплату в виде глаза святого трупа, не бойся это за 5 телепортации, согласен на сделку?":
			if $TextAnswer.text == General.answer_1:
				if General.items_inventory[General.check_array(16)].y > 0:
					General.message_spawn("Center", "Вы приобрели 5 телепорта!")
					General.teleport_charges += 5
					General.save_save()
					
					General.SoundPlay("res://Music/BuySound.mp3", {"Volume_db": 5})
					get_node("/root/" + get_tree().current_scene.name + "/GUI").get_node("TeleportPanel").visible = true
					get_node("/root/" + get_tree().current_scene.name + "/GUI").get_node("TeleportPanel/AnimationPlayer").play("start")
					
					
					

				else:
					General.message_spawn("Center", "У вас нет Глаза Святого трупа!")
					dialog_end()
			elif $TextAnswer.text == General.answer_2:
				dialog_end()
		elif General.text_dialog == "Меня зовут Фанни Валентайн! Мои клоны размещены по всему миру, я могу тебя телепортировать в точки которые ты захочешь но за оплату в виде глаза святого трупа, не бойся это за 6 телепортаций, согласен на сделку?":
			if $TextAnswer.text == General.answer_1:
				if General.items_inventory[General.check_array(16)].y > 0:
					General.message_spawn("Center", "Вы приобрели 6 телепорта!")
					General.teleport_charges += 6
					General.save_save()
					General.SoundPlay("res://Music/BuySound.mp3", {"Volume_db": 5})
					get_node("/root/" + get_tree().current_scene.name + "/GUI").get_node("TeleportPanel").visible = true
					get_node("/root/" + get_tree().current_scene.name + "/GUI").get_node("TeleportPanel/AnimationPlayer").play("start")

				else:
					General.message_spawn("Center", "У вас нет Глаза Святого трупа!")
					dialog_end()
			elif $TextAnswer.text == General.answer_2:
				dialog_end()
		elif General.text_dialog == "Куда тебя телепортировать?":
			General.fast_pos_change = true
			if $TextAnswer.text == General.answer_1:
				General.teleport_pos = "Morio"
				if General.subscribes["briliant"] == false:
					General.teleport_charges -= 1
				else:
					General.message_spawn("Center", "Вы успешно телепортировались в пустыню!")
				General.message_spawn("Center", "Вы успешно телепортировались в морио! У вас осталось " + str(General.teleport_charges) + " телепортации")
				General.save_save()
				dialog_end()
			elif $TextAnswer.text == General.answer_2:
				General.teleport_pos = "Desert"
				if General.subscribes["briliant"] == false:
					General.teleport_charges -= 1
					General.message_spawn("Center", "Вы успешно телепортировались в пустыню! У вас осталось " + str(General.teleport_charges) + " телепортации")
				else:
					General.message_spawn("Center", "Вы успешно телепортировались в пустыню!")
				General.save_save()
				dialog_end()
			elif $TextAnswer.text == General.answer_3:
				General.teleport_pos = "jail"
				if General.subscribes["briliant"] == false:
					General.teleport_charges -= 1
					General.message_spawn("Center", "Вы успешно телепортировались в пустыню! У вас осталось " + str(General.teleport_charges) + " телепортации")
				else:
					General.message_spawn("Center", "Вы успешно телепортировались в пустыню!")
				General.save_save()
				dialog_end()
			elif $TextAnswer.text == General.answer_4:
				dialog_end()
		
		elif General.text_dialog == "Я готов тебе заплатить за то чтобы ты убил босса мафии и принёс мне его голову.":
			if $TextAnswer.text == General.answer_1:
				General.add_quest("Польнарефф", 9.1, "Мафия", [Vector2(25, 1)], [], "", "Убийства босса мафии", "Жан Пьер Польнарефф", "", false, "", "", "", "1000$")
				dialog_end()
			if $TextAnswer.text == General.answer_2:
				dialog_end()
		
		elif General.text_dialog == "Я готов тебе хорошо заплатить (в евро) за то чтобы ты убил дио и принёс мне его голову.":
			if $TextAnswer.text == General.answer_1:
				General.add_quest("Спидвагон", 10.1, "Вампир", [Vector2(26, 1)], [], "", "Убийства Дио", "Спидвагон", "", false, "", "", "", "10€")
				dialog_end()
			if $TextAnswer.text == General.answer_2:
				dialog_end()
		
		elif General.text_dialog == "Пока условия не будут выполнены, награды тебе не видать.":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
		
		elif General.text_dialog == "Не желаешь ли ты модифицировать своё тело?":
			if $TextAnswer.text == General.answer_1:
				dialog_recreate("Хорошо", "...", 0, 0, 0, "В таком случае я могу тебе с этим помочь, всего будет два этапа и впервом тебе нужно принести материалы для улучшения твоего тела, а именно старые микросхемы в колличестве 10 штук, их можно найти в мусорках, и я сделаю из них чип")
			elif $TextAnswer.text == General.answer_2:
				dialog_end()
		elif General.text_dialog == "В таком случае я могу тебе с этим помочь, всего будет два этапа и впервом тебе нужно принести материалы для улучшения твоего тела, а именно старые микросхемы в колличестве 10 штук, их можно найти в мусорках, и я сделаю из них чип":
			if $TextAnswer.text == General.answer_1:
				General.add_quest("Штройхам", 8.1, "Этап 1", [Vector2(28, 10)], [Vector2(28, 1)], "", "Путь к модификации", "Штройхам", "", false, "", "", "", "")
				dialog_end()
			elif $TextAnswer.text == General.answer_2:
				dialog_end()
		elif General.text_dialog == "Желаешь вспомнить управление техникой?":
			if $TextAnswer.text == General.answer_1:

				General.Talenteset("race")
				General.race_number = 5
				dialog_end()
				General.message_spawn("Center", "Вы вспомнили управление техникой киборга!")


			elif $TextAnswer.text == General.answer_2:
				dialog_end()
	
		elif General.text_dialog == "Отлично, теперь тебе нужно слится с двумя руками святого трупа и использовать чип, которой я тебе предосталю за 15 микросхем.":
			if $TextAnswer.text == General.answer_1:
				General.add_quest("Штройхам", 8.2, "Этап 2", [Vector2(28, 15)], [Vector2(28, 1)], "", "Путь к окончательной модификации", "Штройхам", "", false, "", "", "", "")
				dialog_end()
			elif $TextAnswer.text == General.answer_2:
				dialog_end()
		elif General.text_dialog == "Увы, на данный момент это всё, однако в обновлени 0.1.0 тебя ждёт новая модульная прокачка киборга, так что советую запастись микросхемами.":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
		elif General.text_dialog == "Отлично, теперь тебе нужно слится с двумя руками святого трупа и использовать чип, которой я тебе предоставил для получения кибернетических рук.":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
		
		
		elif General.text_dialog == "Тебе что-то надо?":
			
			if $TextAnswer.text == General.answer_1:
				General.SoundPlay("res://Music/ManVoice_0.mp3", {"Volume_db": 5})
				dialog_recreate("Рассказали", "Проехали", 0, 0, 0, "А с чего ты взял, что я знаю что-то про какой-то спин?")
			elif $TextAnswer.text == General.answer_2:
				dialog_end()
		elif General.text_dialog == "Я помню тебя, ты был моим учеником, желаешь вспомнить старое?":
			if $TextAnswer.text == General.answer_1:
				General.techic_number = 2
				dialog_end()
				General.message_spawn("Center", "Вы вспомнили технику идеального вращения!")
			elif $TextAnswer.text == General.answer_2:
					dialog_recreate("Хорошо", "Проехали", 0, 0, 0, "Святой труп? Нью хо-хо, я могу тебе предложить глаз святого трупа но не за бесплатно, мне нужно 100 кусочков пиццы")
			elif $TextAnswer.text == General.answer_3 and General.current_support["Name"] == "None":
					dialog_recreate("Хорошо", "Дорого!", 0, 0, 0, "Помощь? Ну я могу тебе оказать услугу скажем за 1 млн $, на 20 битв, могу помочь тебе быстрее восстановливать навыки вращения и дать тебе на два стальных шара больше в начале битвы")
			elif $TextAnswer.text == General.answer_3 and General.current_support["Name"] != "None":
					General.message_spawn("Center", "У вас уже есть помощник!")
					dialog_end()
			elif $TextAnswer.text == General.answer_4:
				dialog_end()
		elif General.text_dialog == "А с чего ты взял, что я знаю что-то про какой-то спин?":
			if $TextAnswer.text == General.answer_1:
				General.SoundPlay("res://Music/GyroHeheheheVoice.mp3", {"Volume_db": 5})
				dialog_recreate("Ладно?", 0, 0, 0, 0, "Ну... тогда будем торговаться. Я готов начать первое занятие спина за... 8 кусочков пиццы. Принеси мне 8 кусочков пиццы, что-бы мы начали обучение")
				General.add_quest("Джайро", 3, "Спин", [Vector2(7, 8)], [], "", "Квест на Спин", "Джайро Цеппели", "", false, "", "", "", "Задания для Спина")
				message()
			elif $TextAnswer.text == General.answer_2:
				dialog_end()
		elif General.text_dialog == "Ну... тогда будем торговаться. Я готов начать первое занятие спина за... 8 кусочков пиццы. Принеси мне 8 кусочков пиццы, что-бы мы начали обучение":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
		elif General.text_dialog == "Ньо-хо-хо, прекрасно! Теперь я готов дать тебе твое первое задание. Принеси мне 5 стальных шаров, что-бы в будущем мы их использовали при обучении. В награду я тебе дам... Вот эту пробку от вина! На ней мы будем проводить первую практику.":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
				message()
				General.add_quest("Джайро", 3.1, "Спин 2", [Vector2(11, 5)], [Vector2(11, 1)], "", "Квест на Спин (Этап 2)", "Джайро Цеппели", "", false, "", "", "", "")
		elif General.text_dialog == "Так.., стальные шары на месте, пицца на месте, пробка от вина у тебя уже тоже есть, можно начинать практиковаться.":
			if $TextAnswer.text == General.answer_1:
				General.SoundPlay("res://Music/ManVoice_0.mp3", {"Volume_db": 5})
				dialog_recreate("Понял", "Чего?", 0, 0, 0, "Ну смотри: после активации пробки по соответствующей кнопке у тебя будет запущен таймер. Твоя задача - идеально попасть в определенный диапазон этого таймера, и сделать это аж 5 раз подряд. Что-бы произвести попытку попадания в таймер - активируй предмет повторно.")
				General.add_quest("Джайро", 3.2, "Спин 3", [Vector2(13, 1)], [Vector2(13, 1)], "", "Квест на Спин (Этап 3)", "Джайро Цеппели", "", false, "", "", "Пройти Испытание с Пробкой", "")
				message()
			elif $TextAnswer.text == General.answer_2:
				dialog_end()
		elif General.text_dialog == "Ну смотри: после активации пробки по соответствующей кнопке у тебя будет запущен таймер. Твоя задача - идеально попасть в определенный диапазон этого таймера, и сделать это аж 5 раз подряд. Что-бы произвести попытку попадания в таймер - активируй предмет повторно.":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
			if $TextAnswer.text == General.answer_2:
				dialog_recreate("Понял", 0, 0, 0, 0, "Проще говоря, после активации пробки по кнопке активации у тебя сверху появится пробка с красной и зеленой зоной по краям. Твоя задача: 5 раз подряд переактивировать пробку в тот момент, когда стрелочка будет в зеленой зоне. Не забывай учитывать, что она находится в движении!")
		elif General.text_dialog == "Проще говоря, после активации пробки по кнопке активации у тебя сверху появится пробка с красной и зеленой зоной по краям. Твоя задача: 5 раз подряд переактивировать пробку в тот момент, когда стрелочка будет в зеленой зоне. Не забывай учитывать, что она находится в движении!":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
		elif General.text_dialog == "Ньо-хо-хо, твои первые результаты! Теперь пришло время попрактиковаться на настоящем стальном шаре, а не на пробке от вина":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
				General.add_quest("Джайро", 3.3, "Спин 4", [], [], "", "Квест на Спин (Этап 4)", "Джайро Цеппели", "", false, "", "", "Пройти Испытание с Стальным Шаром", "Конец обучения обычного спина.")
				message()
		elif General.text_dialog == "Ничего себе, ты действительно достоин спина. Поздравляю тебя, но на этом наше обучение не заканчивается. Приходи в будущих обновлениях, когда квесты на ИДЕАЛЬНЫЙ СПИН будут готовы. Бывай!":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
		elif General.text_dialog == "Ты уже взял одно из моих заданий. Подробнее о нем можешь узнать по кнопке \"Квесты\"":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
		elif General.text_dialog == "Ты достиг идеального вращения, спасибо что был моим учеником, удачи...":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
			elif $TextAnswer.text == General.answer_2:
					dialog_recreate("Хорошо", "Проехали", 0, 0, 0, "Святой труп? Нью хо-хо, я могу тебе предложить глаз святого трупа но не за бесплатно, мне нужно 100 кусочков пиццы")
			elif $TextAnswer.text == General.answer_3 and General.current_support["Name"] == "None":
					dialog_recreate("Хорошо", "Дорого!", 0, 0, 0, "Помощь? Ну я могу тебе оказать услугу скажем за 1 млн $, на 20 битв, могу помочь тебе быстрее восстановливать навыки вращения и дать тебе на два стальных шара больше в начале битвы")
			elif $TextAnswer.text == General.answer_3 and General.current_support["Name"] != "None":
					General.message_spawn("Center", "У вас уже есть помощник!")
					dialog_end()
		elif General.text_dialog == "Святой труп? Нью хо-хо, я могу тебе предложить глаз святого трупа но не за бесплатно, мне нужно 100 кусочков пиццы":
				if $TextAnswer.text == General.answer_1:
					General.add_quest("Джайро", 3.7, "Святой", [Vector2(7, 100)], [Vector2(16, 1)], "", "Получение Глаза Святого Трупа", "Джайро Цеппели", "", true, "", "", "", "")
					dialog_end()
				elif $TextAnswer.text == General.answer_2:
					dialog_end()
		elif General.text_dialog == "Помощь? Ну я могу тебе оказать услугу скажем за 1 млн $, на 20 битв, могу помочь тебе быстрее восстановливать навыки вращения и дать тебе на два стальных шара больше в начале битвы":
				if $TextAnswer.text == General.answer_1:
					if General.money >= 1000000:
						General.create_support("Gyro", 20, 1000000)
						General.money -= 1000000
						General.message_spawn("Center", "Джайро теперь ваш помощник!")
						General.save_save()
					else:
						General.message_spawn("Center", "У вас недостаточно средств!")
					dialog_end()
				elif $TextAnswer.text == General.answer_2:
					dialog_end()
		elif General.text_dialog == "Ньо-хо-хо, первые результаты есть, готов перейти к более сложному этапу?":
				if $TextAnswer.text == General.answer_1:
					dialog_recreate("приступаем!", "позже", 0, 0, 0, "Тебе нужно будет убить моего двойника, альтернативную версию созданную валентайном,она находится в турнире, тебе нужно его одолеть лишь спином, готов?")
				elif $TextAnswer.text == General.answer_2:
					dialog_end()
		elif General.text_dialog == "Тебе нужно будет убить моего двойника, альтернативную версию созданную валентайном,она находится в турнире, тебе нужно его одолеть лишь спином, готов?":
				if $TextAnswer.text == General.answer_1:
					
					General.add_quest("Джайро", 3.8, "Вращение", [], [], "", "Улучшение навыков вращения", "Джайро Цеппели", "", false, "", "", "Убить двойника джайро", "Первый навык вращения")
					dialog_end()
				elif $TextAnswer.text == General.answer_2:
					dialog_end()
		elif General.text_dialog == "Проваливай.":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
				message_gyro()
		elif General.text_dialog == "А кто тебе сказал, что я имею какие-то шары?":
			if $TextAnswer.text == General.answer_1:
				dialog_recreate("...", 0, 0, 0, 0, "Проваливай.")
			else:
				dialog_end()
		
		
		
		elif General.text_dialog == "Здравствуй, мой дорогой друг. тебе нужна помощь за 20 сломанных дисков? Я бы ускорил восстановление всех твоих способностей в 1.5 раза( не считая техник ) ":
			if $TextAnswer.text == General.answer_2:
				if General.items_inventory[General.check_array(General.items_shop[5]["ID"])].y >= 20 and General.current_support["Name"] == "None":
					General.create_support("Pucci", 15, 20)
					General.message_spawn("Center", "Пуччи теперь ваш помощник!")
					General.remove_item(3, 20, 1)
					General.save_save()
					dialog_end()
				elif General.current_support["Name"] != "None":
					General.message_spawn("Center", "У вас уже есть помощник!")
				elif General.items_inventory[General.check_array(General.items_shop[2]["ID"])].y < 20:
					General.message_spawn("Center", "У вас недостаточно сломанных дисков!")
					
			elif $TextAnswer.text == General.answer_1:
				dialog_end()
				
		elif General.text_dialog == "Здравствуй, я вижу, что твой стенд такого же типа как и мой, возможно, ты бы смог развить так же, хм... что скажешь?":
			if $TextAnswer.text == General.answer_1:
				dialog_recreate("Держи", "Потом", 0, 0, 0, "Отлично, предлогаю тебе свою услугу за 5000$, предупреждаю, это может быть не легко")
					
			elif $TextAnswer.text == General.answer_1:
				dialog_end()
		elif General.text_dialog == "отлично! ты добыл диск с памятью джотаро, теперь отдай диск мне, там храниться важная информация которая нужна нам для продолжения":
			if $TextAnswer.text == General.answer_1:
				General.add_quest("", 11.2, "", [], [], "", "", "", "", false, "", "", "", "")
				General.remove_item(23, 1, 1)

				dialog_recreate("Давай", 0, 0, 0, 0, "невероятно! это именно тот диск, как же ты хорош, тайны плана дио у нас в руках! пора воплатить их в жизнь")
			elif $TextAnswer.text == General.answer_2:
				dialog_end()
		elif General.text_dialog == "невероятно! это именно тот диск, как же ты хорош, тайны плана дио у нас в руках! пора воплатить их в жизнь":
			if $TextAnswer.text == General.answer_1:
				dialog_recreate("Давай", 0, 0, 0, 0, "так так, угу, смотри значит, чтобы из кости вырос зелёный - надо 36 грешных душ преступников, и да, тебе снова надо отправлятся в тюрьму, удачи")
		elif General.text_dialog == "просто превосходно! ты получил мощный и достойный стенд, и у нас есть диск с памятью о плане, очень скоро ты сможешь достигнуть рая, и получить невероятную силу!":
			if $TextAnswer.text == General.answer_1:
				for i in General.quests.size():
						if General.quests[i]["ID"] == 11.2:

							General.quests.remove(i)
							break
				General.add_item(22, 1, 1)
				dialog_recreate("понял", 0, 0, 0, 0, "а дальше - самое простое, тебе надо отправиться в пустыню, на гору, там должен появиться рай, это твой шанс! держи диск джотаро, там вся информация которая понадобиться тебе, вперёд! я верю в тебя")
		elif General.text_dialog == "а дальше - самое простое, тебе надо отправиться в пустыню, на гору, там должен появиться рай, это твой шанс! держи диск джотаро, там вся информация которая понадобиться тебе, вперёд! я верю в тебя":
			if $TextAnswer.text == General.answer_1:
					dialog_end()
		elif General.text_dialog == "Невероятно, ты достиг небес!":
			if $TextAnswer.text == General.answer_1:
					dialog_end()
		elif General.text_dialog == "Отлично, предлогаю тебе свою услугу за 5000$, предупреждаю, это может быть не легко":
			if $TextAnswer.text == General.answer_1:
				if General.money >= 5000:
					General.money -= 5000
					General.add_quest("", 11.0, "", [], [], "", "", "", "", false, "", "", "", "")
					
					dialog_recreate("Понял", 0, 0, 0, 0, "Отлично! Теперь перейдём к делу, это будет путь к Раю! Для начала тебе нужно развить твой стенд(white snake) до более продвинутого(С-Moon) для этого тебе понадобиться КОСТЬ МОЕГО ДРУГА(ДИО), Дио был вампиром, его кость может перерости в нечно, именуемое как зелёный ребёнок, достань как нибудь кость дио, иначе - ни как.")
					
				else:
					dialog_end()
					General.message_spawn("Center", "У тебя нету 5000$!")
			elif $TextAnswer.text == General.answer_2:
				dialog_end()
				
		elif General.text_dialog == "Отлично! Теперь перейдём к делу, это будет путь к Раю! Для начала тебе нужно развить твой стенд(white snake) до более продвинутого(С-Moon) для этого тебе понадобиться КОСТЬ МОЕГО ДРУГА(ДИО), Дио был вампиром, его кость может перерости в нечно, именуемое как зелёный ребёнок, достань как нибудь кость дио, иначе - ни как.":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
			elif $TextAnswer.text == General.answer_2:
				dialog_end()
				
		elif General.text_dialog == "Тогда держи предложение: Я готов дать тебе 2000$ за 5 сломанных дисков. Согласен?":
			if $TextAnswer.text == General.answer_1:
				General.add_quest("Пуччи", 4, "Деньги", [Vector2(3, 5)], [], "", "Квест на Деньги", "Энрико Пуччи", "", true, "", "", "", "2000$")
				dialog_end()
			elif $TextAnswer.text == General.answer_2:
				dialog_end()
		elif General.text_dialog == "Здравствуй, мой дорогой друг. я вижу что ты обладаешь силой одного моего знакомого":
			if $TextAnswer.text == General.answer_1:
				dialog_recreate("Хорошо", "Потом", 0, 0, 0, "Для получения всей силы твоего стенда тебе понадобиться диск с душой дио, я могу тебе его предложить в обмен на 200 сломанных дисков.")
			elif $TextAnswer.text == General.answer_2:
				dialog_end()
		elif General.text_dialog == "Для получения всей силы твоего стенда тебе понадобиться диск с душой дио, я могу тебе его предложить в обмен на 200 сломанных дисков.":
			if $TextAnswer.text == General.answer_1:
				General.add_quest("Пуччи", 4.1, "Диск", [Vector2(3, 200)], [Vector2(17, 1)], "", "Квест на диск обретение полной силы стенда", "Энрико Пуччи", "", true, "", "", "", "")
				dialog_end()
			elif $TextAnswer.text == General.answer_2:
				dialog_end()
		elif General.text_dialog == "Пока условия не будут выполнены, награды тебе не видать":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
		elif General.text_dialog == "Отлично, теперь используй чип чтобы обрести возможность стрелять лазером из глаза.":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
		elif General.text_dialog == "ich wünsche gute Gesundheit! чего помочь?":
			if $TextAnswer.text == General.answer_1:
				dialog_recreate("ясно", "что дальше?", 0, 0, 0, "палладий? Wirklich? выше там, есть печь, там мы делать шлам, для шлам нужен 3 штука сульфид руда, понямаесь?")
			elif $TextAnswer.text == General.answer_2:
				dialog_end()
		elif General.text_dialog == "палладий? Wirklich? выше там, есть печь, там мы делать шлам, для шлам нужен 3 штука сульфид руда, понямаесь?":
			if $TextAnswer.text == General.answer_2:
				dialog_recreate("ясно", "царская водка? что?", 0, 0, 0, "дальше шлам идйт чики пики, там шутка есть, да, видишь? туда надо царски водка и 2 штука шлам")

			elif $TextAnswer.text == General.answer_1:
				dialog_end()
				
		elif General.text_dialog == "дальше шлам идйт чики пики, там шутка есть, да, видишь? туда надо царски водка и 2 штука шлам":
			if $TextAnswer.text == General.answer_2:
		
				dialog_recreate("ясно", "где её взять?", 0, 0, 0, "точно, точно, царски вода, царски водка это солянак и азотак микс, на кожу ай ай, понил да?")
			elif $TextAnswer.text == General.answer_1:
				dialog_end()
				
		elif General.text_dialog == "точно, точно, царски вода, царски водка это солянак и азотак микс, на кожу ай ай, понил да?":
			if $TextAnswer.text == General.answer_2:
				if ("carsky" in General.other_save["slow"]) == false: General.other_save["slow"].append("carsky")
				General.save_save()
				dialog_recreate("ок", "где твой френд?", 0, 0, 0, "царски водка иметь мой френд пердент, он продавать её за many money, вчера, тогда, я деньги ему дать, а он добри стать и царски водка мне отдать, я думать водка бухать - он меня избивать. у меня нема нечего, я сидеть здесь и ояться его")
			elif $TextAnswer.text == General.answer_1:
				dialog_end()
		
		
		elif General.text_dialog == "царски водка иметь мой френд пердент, он продавать её за many money, вчера, тогда, я деньги ему дать, а он добри стать и царски водка мне отдать, я думать водка бухать - он меня избивать. у меня нема нечего, я сидеть здесь и ояться его":
			if $TextAnswer.text == General.answer_2:
				dialog_recreate("понял", 0, 0, 0, 0, "он на улица, верх идти")
			elif $TextAnswer.text == General.answer_1:
				dialog_end()
		elif General.text_dialog == "хай хай! по какому дельцу?":
			General.SoundPlay("res://Music/ManVoice_0.mp3", {"Volume_db": 5})
			if $TextAnswer.text == General.answer_2:
				dialog_recreate("пока", "да", 0, 0, 0, "что? это дерьмо в мешке и тебе всё рассказало?")
			elif $TextAnswer.text == General.answer_1:
				dialog_end()
		
		elif General.text_dialog == "что? это дерьмо в мешке и тебе всё рассказало?":
			if $TextAnswer.text == General.answer_2:
				dialog_recreate("сколько сколько?!", "я согласен!", "пока", 0, 0, "ладно, впрочем то - это мне на руку. я продам тебе бутылёк царской водки за 5к$")
			elif $TextAnswer.text == General.answer_1:
				dialog_end()
		
		elif General.text_dialog == "ладно, впрочем то - это мне на руку. я продам тебе бутылёк царской водки за 5к$":
			if $TextAnswer.text == General.answer_1:
				General.SoundPlay("res://Music/ManVoice_0.mp3", {"Volume_db": 5})
				dialog_recreate("ладно(", "шуткааа!", 0, 0, 0, "чё? нищий что-ли? тогда для тебя у меня товаров нет")
			elif $TextAnswer.text == General.answer_2:
				if General.money >= 5000:
					General.money -= 5000
					General.SoundPlay("res://Music/BuySound.mp3")
					General.add_item(42, 1)
					General.save_save()
					General.SoundPlay("res://Music/ManVoice_0.mp3", {"Volume_db": 5})
					dialog_recreate("да", 0, 0, 0, 0, "просто прекрасно! только имей ввиду - это кислота, технический реагент, понимаешь?")
				else:
					dialog_recreate("ладно", 0, 0, 0, 0, "дружок, тебе не хватает")

			elif $TextAnswer.text == General.answer_3:
				dialog_end()
				
				
		elif General.text_dialog == "чё? нищий что-ли? тогда для тебя у меня товаров нет":
			if $TextAnswer.text == General.answer_2:
				if General.money >= 90000:
					General.money -= 90000
					General.SoundPlay("res://Music/BuySound.mp3")
					General.add_item(42, 1)
					General.SoundPlay("res://Music/ManVoice_0.mp3", {"Volume_db": 5})
					dialog_recreate("да", 0, 0, 0, 0, "отлично! но имей ввиду - это кислота, технический реагент, ясно?")
				else:
					dialog_recreate("ок...", 0, 0, 0, 0, "шо значит шутка? тебе тут не хватает, проваливай")
			elif $TextAnswer.text == General.answer_1:
				dialog_end()
				
				
				
				
		elif General.text_dialog == "guten morgen! я могу собрать полезные штуки для твоего тела, но с тебя сырьё и оплата за услугу!":
			if $TextAnswer.text == General.answer_1:
				General.player_pos_save = General.player_pos
				General.save_save()
				Transition.change_scene("res://Scenes/CyborgShop.tscn", "Black")
				
				
				
				
				
				
		elif General.text_dialog == "здравия желаю! вам что-то надо?":
			if $TextAnswer.text == General.answer_1:
				dialog_recreate("понятно", 0, 0, 0, 0, "ни чё се запросик! у нас в лабаратории есть оборудование и центрифуги, на которых мы практикуем обогащение рудного урана, но надо хотя-бы 3 штуки чтобы что-то вышло")
			elif $TextAnswer.text == General.answer_2:
				dialog_end()
				
				
				
				
				
		elif General.text_dialog == "что это за чертёж? хм... офигеть! да это же мини ядерный реактор! не знаю где ты взял это, но если отдашь его мне - я помогу тебе со сборкой":
			if $TextAnswer.text == General.answer_1:
				General.remove_item(39, 1, 1)
				General.other_save["CybSh"][1].append(0)
			dialog_end()
		elif General.text_dialog == "что это за чертёж? вау! да это мини термоядерный реактор холодного синтеза! я помогу тебе со сборкой, только доверь чертёж мне":
			if $TextAnswer.text == General.answer_1:
				General.remove_item(40, 1, 1)
				General.other_save["CybSh"][1].append(1)
			dialog_end()









		elif General.text_dialog == "Извини, но мои деньги кончились. Я забрал все то, что хотел. Приходи позже.":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
		elif General.text_dialog == "Используй диск для того чтобы обрести всю силу своего стенда.":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
		elif General.text_dialog == "Для дальнейшего развития тебе потребуется дневник дио, который сейчас у джотаро, его можно найти в турнире.":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
		
		elif General.text_dialog == "После обретение the world, я понял что нужно стремится к раю, и составил план...":
			if $TextAnswer.text == General.answer_1:
				dialog_recreate("Дальше", "...", 0, 0, 0, "Первый этап, это выпить примерно 100 литров крови, после, использовать стрелу повторно.")
			elif $TextAnswer.text == General.answer_2:
				dialog_end()
		elif General.text_dialog == "Первый этап, это выпить примерно 100 литров крови, после, использовать стрелу повторно.":
			if $TextAnswer.text == General.answer_1:
				dialog_recreate("Дальше", "...", 0, 0, 0, "Второй этап, это получить благословление страника, понадеясь на то чтобы встретить его в битве...")
			elif $TextAnswer.text == General.answer_2:
				dialog_end()
		elif General.text_dialog == "Второй этап, это получить благословление страника, понадеясь на то чтобы встретить его в битве...":
			if $TextAnswer.text == General.answer_1:
				dialog_recreate("Дальше", "...", 0, 0, 0, "Третий этап, собрать все части святого трупа и использовать их (2 глаза, 2 руки, 1 ребро, 1 таз).")
			elif $TextAnswer.text == General.answer_2:
				dialog_end()
		elif General.text_dialog == "Третий этап, собрать все части святого трупа и использовать их (2 глаза, 2 руки, 1 ребро, 1 таз).":
			if $TextAnswer.text == General.answer_1:
				dialog_recreate("Дальше", "...", 0, 0, 0, "Четвертый этап, это использовать кость дио овер хевен, после получения всего перечисленного он предложит обмен.")
			elif $TextAnswer.text == General.answer_2:
				dialog_end()
		elif General.text_dialog == "Четвертый этап, это использовать кость дио овер хевен, после получения всего перечисленного он предложит обмен.":
			if $TextAnswer.text == General.answer_1:
				dialog_recreate("Дальше", 0, 0, 0, 0, "После этих действий, я должен достичь райской формы моего стенда.")
			elif $TextAnswer.text == General.answer_2:
				dialog_end()
		elif General.text_dialog == "После этих действий, я должен достичь райской формы моего стенда.":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
		elif General.text_dialog == "Тебе нужна моя кость, я могу тебе её отдать за 10 золотых рокакак":
			if $TextAnswer.text == General.answer_1:
				General.add_quest("Дневник", 5, "Небеса", [Vector2(6, 10)], [Vector2(19, 1)], "", "Квест на получение кости", "Дневник", "", false, "", "", "", "Кость дио достигшего рая")
				
				dialog_end()
			elif $TextAnswer.text == General.answer_2:
				dialog_end()
		elif General.text_dialog == "Я уже достиг рая, и прекрасно понимаю чего ты жаждешь, если ты хочешь бросить мне вызов то так и скажи я перенесу тебя в моё измерение.":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
				Transition.change_scene("res://GeneralGameScenes/DefaultEnemyArena.tscn", "Black")
			if $TextAnswer.text == General.answer_2:
				dialog_end()
		
		
		elif General.text_dialog == "Если ты не уверен, то не стреляй":
			if $TextAnswer.text == General.answer_1:
				dialog_recreate("...", 0, 0, 0, 0, "Прислушайся к своему сердцу... Если ты не уверен, то не стреляй")
			elif $TextAnswer.text == General.answer_2:
				dialog_end()
				General.enemy_block_all = false
				General.player_block_all = false
		elif General.text_dialog == "Прислушайся к своему сердцу... Если ты не уверен, то не стреляй":
			if $TextAnswer.text == General.answer_1:
				dialog_recreate("...", 0, 0, 0, 0, "Если в глубине души ты сомневаешся, то не стреляй")
		elif General.text_dialog == "Ты тот кто хочет достичь рая?":
			if $TextAnswer.text == General.answer_1:
				dialog_recreate("...", 0, 0, 0, 0, "Ты достоин достичь небес.")
		elif General.text_dialog == "Если в глубине души ты сомневаешся, то не стреляй":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
				General.jesus_dialog_complete = true
				General.enemy_block_all = false
				General.player_block_all = false
				General.save_save()
		elif General.text_dialog == "Ты достоин достичь небес.":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
				General.twoh_complete_quest["jesus"] = true
				General.enemy_block_all = false
				General.player_block_all = false
				General.save_save()
		elif General.text_dialog == "Еще рано..":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
				General.enemy_block_all = false
				General.player_block_all = false
		elif General.text_dialog == "Я уже дал тебе совет.":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
				General.enemy_block_all = false
				General.player_block_all = false

		elif General.text_dialog == "Спасибо джонни, спасибо джайро, спасибо вам что помогли обрести силу и свой истинный путь":
			if $TextAnswer.text == General.answer_1:
				dialog_recreate("...", 0, 0, 0, 0, "Я... понял, всё в этом мире обладает золотым сечением, просто нужно сосредоточиться")
		elif General.text_dialog == "Допио, тебе нужна моя помощь?":
			if $TextAnswer.text == General.answer_1:
				dialog_recreate("Хорошо", 0, 0, 0, 0, "Допио, мой милый допио, пора нам поменятся местами")
		elif General.text_dialog == "Допио, мой милый допио, пора нам поменятся местами":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
				General.stand_number = 8
				General.AchievementGive(20)
				General.player_statistic["KingCrimson"] = 1
				General.message_spawn("Center", "Вы обрели полную силу своего стенда....")
				General.save_save()
		elif General.text_dialog == "Я... понял, всё в этом мире обладает золотым сечением, просто нужно сосредоточиться":
			if $TextAnswer.text == General.answer_1:
				dialog_recreate("...", 0, 0, 0, 0, "Валентайн, тебе пришёл конец, TUSK ACT 4")
				General.AchievementGive(24)
				General.stand_number = 11
				General.stand_activated = true
				General.stand_activate_activated = true
				
				General.save_save()
				

				
		elif General.text_dialog == "Валентайн, тебе пришёл конец, TUSK ACT 4":
			if $TextAnswer.text == General.answer_1:
				dialog_recreate("...", 0, 0, 0, 0, "Arigato....")
				General.player_block_all = false
		elif General.text_dialog == "Arigato....":
			if $TextAnswer.text == General.answer_1:
				dialog_end()
		else:
			dialog_end()
func dialog_recreate(ans1, ans2, ans3, ans4, ans5, text):
	General.answer_1 = ans1
	General.answer_2 = ans2
	General.answer_3 = ans3
	General.answer_4 = ans4
	General.answer_5 = ans5
	General.text_dialog = text
	General.dialog_recheck = true

func dialog_end():
	General.dialog_destroy_signal = true

func message():
	pass
func message_gyro():
	General.message_spawn("Center", "Что-бы взять квест у джайро вам надо получить одно из заданий джонни")

