extends Control


export var name_ = "Spin S"
var cost = 1000
var bonus_count = 0
func _physics_process(delta):
	if name_ == "Hand Damage":
		$Base / Image.frame = 5
		cost = 1000 + General.add_hand_damage * 10 * 1000
		bonus_count = 0.1
		$Name.text = "Физическая сила"
		$Description.text = "каждое улучшение увеличивает урон всех эффектов и ударов техники на 0.1." + " стоимость:  " + str(int(1000 + General.add_hand_damage * 10 * 1000)) + " единиц мастерства " + " Ваш бонус: " + str(float(General.add_hand_damage))
	if name_ == "Hand Blood":
		$Base / Image.frame = 8
		cost = 15000
		bonus_count = 3.1
		$Name.text = "Кровотечение"
		$Description.text = "Ваши сильные атаки рукой будут вызывать кровопотерю у врага, 2 сек по 0.5урона (увеличиваеться физической силой)"
	if name_ == "Hand Agility":
		$Base / Image.frame = 10
		cost = 30000
		bonus_count = 3.15
		$Name.text = "Внушение страха"
		$Description.text = "Новая способность: Перезарядка 40 секунд, при использованиии враг сразу же впадает в страх, и получает по 3 урона в секунду(можно пракачать) на протяжение 3 секунд(4 если у вас изучено кровотечение)"
	if name_ == "Hand Slow":
		$Base / Image.frame = 7
		cost = 15000
		bonus_count = 3.2
		$Name.text = "Переломка костей"
		$Description.text = "Ваши обычные атаки рукой будут ломать кости врага из за чего тот будет замедляться на 10% в течение 8 секунд (эффекты от нескольких атак сумируються)."
	if name_ == "Hand Crit":
		$Base / Image.frame = 9
		cost = 1500 + General.add_hand_crit * 4 * 1000
		bonus_count = 2.5
		$Name.text = "Критический урон"
		$Description.text = "Ваши атаки могут нанести критический урон с щансом 30%, с каждой прокачкой урон увеличиваеться на 2.5%."
	if name_ == "Spin S":
		$Base / Image.frame = 2
		cost = 1000 + General.add_damage_spin * 5 * 100
		bonus_count = 0.2
		$Name.text = "Сила броска"
		$Description.text = "каждое улучшение увеличивает урон от способностей на 0.2 (бонус для способностей идеального вращение в два раза выше )."
	elif name_ == "Spin A":
		$Base / Image.frame = 1
		bonus_count = 1
		cost = 3500 + General.add_attacks_spin * 10000
		$Name.text = "Вращающая сила"
		$Description.text = "каждое улучшение увеличивает колличество ударов способностей на 1 (бонус для способностей идеального вращения работает в два раза хуже)."
	elif name_ == "Spin T":
		$Base / Image.frame = 4
		bonus_count = 0.25
		cost = 4500 + General.add_time_spin * 4 * 450
		$Name.text = "Выносливость"
		$Description.text = "каждое улучшение увеличивает длительность защитных техник спина на 0.25 сек."
	
func _process(delta):
	if General.hands_opens["slow"] == true and General.hands_opens["blood"] == true and General.hands_opens["agility"] == true and General.techic_number == 0:
		General.techic_number = 3
	if General.techic_number == 2:
		if name_ == "Spin T":
			visible = true
	else:
		if name_ == "Spin T":
			visible = false
	if General.techic_number == 1 or General.techic_number == 2:
		if name_ == "Spin A":
			visible = true
		if name_ == "Spin S":
			visible = true
	else:
		if name_ == "Spin A":
			visible = false
		if name_ == "Spin S":
			visible = false
	if General.techic_number == 0 or General.techic_number == 3:
		if name_ == "Hand Damage":
			visible = true
		if name_ == "Hand Slow":
			if General.hands_opens["slow"] == false:
				visible = true
			elif General.hands_opens["slow"] == true:
				visible = false
		if name_ == "Hand Blood":
			if General.hands_opens["blood"] == false:
				visible = true
			elif General.hands_opens["blood"] == true:
				visible = false
		if name_ == "Hand Agility":
			if General.hands_opens["agility"] == false:
				visible = true
			elif General.hands_opens["agility"] == true:
				visible = false
	else:
		if name_ == "Hand Damage":
			visible = false
		if name_ == "Hand Slow":
				visible = false
		if name_ == "Hand Blood":
				visible = false
		if name_ == "Hand Agility":
				visible = false
	if General.techic_number == 3:
		if name_ == "Hand Crit":
			visible = true
	else:
		if name_ == "Hand Crit":
			visible = false
	if bonus_count == 1:
		$Cost.text = "стоимость: " + str(int(3500 + General.add_attacks_spin * 10000)) + " единиц мастерства " + " Ваш бонус: " + str(int(General.add_attacks_spin)) + " (бонус для способностей золотого вращения работает в два раза хуже)"
	if bonus_count == 0.2:
		$Cost.text = "стоимость: " + str(int(1000 + General.add_damage_spin * 5 * 100)) + " единиц мастерства " + " Ваш бонус: " + str(float(General.add_damage_spin)) + " (бонус для способностей идеального вращение в два раза выше )"
	if bonus_count == 0.25:
		$Cost.text = "стоимость:  " + str(int(4500 + General.add_time_spin * 4 * 450)) + " единиц мастерства " + " Ваш бонус: " + str(float(General.add_time_spin))
	if bonus_count == 0.1:
		$Cost.text = ""
	if bonus_count == 2.5:
		$Cost.text = "стоимость:  " + str(int(1500 + General.add_hand_crit * 4 * 1000)) + " единиц мастерства " + " Ваш бонус: " + str(float(General.add_hand_crit)) + "%"
	if bonus_count == 3.1:
		$Cost.text = "стоимость:  " + str(int(15000)) + " единиц мастерства " + " Вы: ещё не изучили"
	if bonus_count == 3.15:
		$Cost.text = "стоимость:  " + str(int(30000)) + " единиц мастерства " + " Вы: ещё не изучили "
	if bonus_count == 3.2:
		$Cost.text = "стоимость:  " + str(int(15000)) + " единиц мастерства " + " Вы: ещё не изучели "
	

func _on_UpGradeButton_pressed():
	if General.me >= cost:
		if name_ == "Spin S":
			General.add_damage_spin += bonus_count
		elif name_ == "Spin A":
			General.add_attacks_spin += bonus_count
		elif name_ == "Spin T":
			General.add_time_spin += bonus_count
		elif name_ == "Hand Damage":
			General.add_hand_damage += bonus_count
		elif name_ == "Hand Blood":
			General.hands_opens["blood"] = true
		elif name_ == "Hand Agility":
			General.hands_opens["agility"] = true
		elif name_ == "Hand Slow":
			General.hands_opens["slow"] = true
		elif name_ == "Hand Crit":
			General.add_hand_crit += bonus_count
		General.me -= cost
		
	General.save_save()
