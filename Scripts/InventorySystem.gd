extends Node2D
var current_block: int


func _ready():
	PageChange(0)

func _on_Inventory_pressed(): PageChange(0)
func StandPressed(): PageChange(1)

func PageChange(Type: int):
	current_block = Type
	for i in [$InventoryPage, $ProfilePage]:
		i.visible = false
	match Type:
		0:
			$InventoryPage.visible = true
		1:
			
			$ProfilePage / SkillPoints.text = "skill points: " + str(General.points)
			$ProfilePage / Stats.text = ""
			for i in General.Stats:
				match i:
					"MoveSpeed": $ProfilePage / Stats.text += "move speed х" + str(General.Stats[i]) + "\n"
					"DH": $ProfilePage / Stats.text += "damage hands +" + str(General.Stats[i]) + "\n"
					"DP": $ProfilePage / Stats.text += "all damage x" + str(General.Stats[i]) + "\n"
					"Regen": $ProfilePage / Stats.text += "Regen hp x" + str(General.Stats[i]) + "\n"

			
			
			
			
			
			
			
			
			
			
			
			
			$ProfilePage.visible = true
			
			var text = ""
		
		
		
		
		




















			
			
			

			
			
		2:
			$TechnPage.visible = true
			var Info: Array = ["пусто", ""]
			match General.techic_number:
				1: Info = ["Spin", "тип: дальний\nскиллы: 2"]
				2: Info = ["Perfect Spin", "тип: дальний\nскиллы: 3"]
			$TechnPage / TechnicSelectIconSheet.visible = General.techic_number != 0
			$TechnPage / TechnicSelectIconSheet.frame = General.techic_number
			$TechnPage / Name.text = Info[0]
			$TechnPage / Descript.text = Info[1]
		3:
			$RacePage.visible = true
			
			var Info: Array = []
			
			match General.race_number:
				0: Info = [0, "human"]
				1: Info = [1, "vampire"]
				2: Info = [2, "pilarmen"]
				3: Info = [2, "evo pilarmen"]
				4: Info = [2, "perfect creature"]
			$RacePage / Name.text = Info[1]
			$RacePage / Descript.text = str("")
			$RacePage / RacesIcons.frame = Info[0]
		4:
			$ProfilePage.visible = true
			$ProfilePage / SkillPoints.text = "skill points: " + str(General.points)
			$ProfilePage / Stats.text = ""
			for i in General.Stats:
				match i:
					"MoveSpeed": $ProfilePage / Stats.text += "move speed х" + str(General.Stats[i]) + "\n"
					"DH": $ProfilePage / Stats.text += "damage hands +" + str(General.Stats[i]) + "\n"
					"DP": $ProfilePage / Stats.text += "all damage x" + str(General.Stats[i]) + "\n"
					"Regen": $ProfilePage / Stats.text += "Regen hp x" + str(General.Stats[i]) + "\n"
func MapPressed():
	General.player_pos = General.player_pos_save
	General.tutorial_id = 5
	Transition.change_scene("res://GeneralGameScenes/TutorialTema.tscn", "Black")
func _on_Next_pressed():
	pass
func ItemSelect(ItemID: int):
	$"AnimationPlayer".play("ItemInfoShow")
	$"AnimationPlayer".seek(0)
	General.SoundPlay("res://Music/HitUI.mp3")
	
	var dad = {0: {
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
		322: {
			"name": "5 евро", 
			"description": "Европейская валюта", 
			"price": 5, 
			"equivalent": 1, 
			"type": "money"
		}, 
		32: {
			"name": "Stone musk", 
			"description": "каменная маска", 
			"price": 5000, 
			"equivalent": 1, 
			"type": "item"
		}, 
		33: {
			"name": "Металлолом", 
			"description": "Металлолом", 
			"price": 5000, 
			"equivalent": 1, 
			"type": "item"
		}, 
		34: {
			"name": "свинец", 
			"description": "Металлолом", 
			"price": 5000, 
			"equivalent": 1, 
			"type": "item"
		}, 
		35: {
			"name": "кусок кремния", 
			"description": "кремний", 
			"price": 5000, 
			"equivalent": 1, 
			"type": "item"
		}, 
		36: {
			"name": "банка фосфора", 
			"description": "фосфор", 
			"price": 5000, 
			"equivalent": 1, 
			"type": "item"
		}, 
		37: {
			"name": "банка электролита", 
			"description": "электролит", 
			"price": 5000, 
			"equivalent": 1, 
			"type": "item"
		}, 
		38: {
			"name": "чертёж мини ядерн. реактора", 
			"description": "чертёж", 
			"price": 5000, 
			"equivalent": 1, 
			"type": "item"
		}, 
		39: {
			"name": "чертёж термо ядерн. реактора", 
			"description": "чертёж", 
			"price": 5000, 
			"equivalent": 1, 
			"type": "item"
		}, 
		40: {
			"name": "рудный уран", 
			"description": "рудный уран", 
			"price": 5000, 
			"equivalent": 1, 
			"type": "item"
		}, 
		41: {
			"name": "обогащённый уран 235", 
			"description": "рудный уран", 
			"price": 5000, 
			"equivalent": 1, 
			"type": "item"
		}, 
		42: {
			"name": "царская водка", 
			"description": "царская водка", 
			"price": 5000, 
			"equivalent": 1, 
			"type": "item"
		}, 
		43: {
			"name": "сульфидная руда", 
			"description": "сульфидн. руда", 
			"price": 5000, 
			"equivalent": 1, 
			"type": "item"
		}, 
		44: {
			"name": "шлам", 
			"description": "шлам", 
			"price": 5000, 
			"equivalent": 1, 
			"type": "item"
		}, 
		45: {
			"name": "кусок паладия", 
			"description": "паладий", 
			"price": 5000, 
			"equivalent": 1, 
			"type": "item"
		}, 
		}
		
	

	$ItemInfo / Name.text = dad[ItemID - 1].name
