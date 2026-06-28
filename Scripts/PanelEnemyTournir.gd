extends Control

var hp = 0
var damage = 0
var dangerous = 0
var m_b = General.global_bonus["money"]
var special_reward = ""

func _ready():
	$custom_reward.text = ""
	General.last_scene = "Tournir"
	get_character()
func _process(delta):
	General.is_tournir = true
	


	var da = General.GetTournamentEnemy(General.tournament_lvl)
	General.tournir_character = da["name"]
	$Name.text = General.tournir_character
	print(da)
	$lvl.text = "этап " + str(General.tournament_lvl)
	$items.text = "предметы: \n"
	for i in da["items"]:
			$items.text += "  " + ((str(i[1]) + " " + str(General.GetItemInfo(i[0])["name"])) if i[1] > 1.0 else str(i[1] * 100) + "% " + str(General.GetItemInfo(i[0])["name"]))
			$items.text += "\n"
			
	if da["items"].size() == 0: $items.text = "предметов нет"

	$hp.text = "хп: " + str(da["hp"])
	$damage.text = "Урон: " + str(da["damage"])
	
	
	$NpcSheet.texture = load(da["texture"])
	$NpcSheet.hframes = (da["hframes"])
	$NpcSheet.vframes = (da["vframes"])
	$NpcSheet.frame = 0
	$custom_reward.visible = da["drop_chance"] > 0
	$custom_reward.text = str(da["drop_chance"] * 100.0) + "% шанс на выпадение части святого трупа"
	
	
	






















func get_character():
	
	if General.tournament_lvl % 20 == 0:
		General.tournir_character = "Ист.Валент"
		special_reward = " часть святого трупа шанс 25%"
	elif General.tournament_lvl % 15 == 0:
		General.tournir_character = "Diego"
		special_reward = ""
	elif General.tournament_lvl % 10 == 0:
		General.tournir_character = "Diego"
		special_reward = ""
		
	
	if General.tournament_lvl == 0:
		General.tournir_character = "Хулиган"
		special_reward = ""
	if General.tournament_lvl == 1:
		General.tournir_character = "Враг"
		special_reward = ""
	if General.tournament_lvl == 2:
		General.tournir_character = "Разбойник"
		special_reward = ""
	if General.tournament_lvl == 3:
		General.tournir_character = "Солевой"
		special_reward = ""
	if General.tournament_lvl == 4:
		General.tournir_character = "Бандит"
		special_reward = ""
	if General.tournament_lvl == 5:
		General.tournir_character = "Валентайн"
		special_reward = " часть святого трупа шанс 25%"
	if General.tournament_lvl == 6:
		General.tournir_character = "Зэк"
		special_reward = ""
	if General.tournament_lvl == 7:
		General.tournir_character = "Культурист"
		special_reward = ""
	if General.tournament_lvl == 8:
		General.tournir_character = "Альфа"
		special_reward = ""
	if General.tournament_lvl == 9:
		General.tournir_character = "Качок"
		special_reward = ""
	if General.tournament_lvl >= 10 and General.tournament_lvl != 15:
		special_reward = " Дневник дио: 1"
		General.tournir_character = "Джотаро " + str(General.tournament_lvl - 9)
	if General.tournament_lvl == 15:
		General.tournir_character = "Diego"
		special_reward = ""
	elif General.tournament_lvl == 20:
		General.tournir_character = "Ист.Валент"
		special_reward = " часть святого трупа шанс 25%"
	elif General.tournament_lvl == 25:
		General.tournir_character = "Джотаро 6"
		special_reward = " Дневник дио: 1"
	elif General.tournament_lvl == 30:
		General.tournir_character = "Gyro"
		special_reward = ""



func character_stats():
	if General.tournir_character == "Хулиган":
		hp = 50
		damage = 4
		
		$NpcSheet.frame = 6
		General.tournir_enemy_reward_items = {
			"pizzas": 0, 
			"disk": 0, 
			"broken_disk": 0, 
			"arrow": 0, 
			"roka": 0
				}
		$custom_reward.text = ""
		General.tournir_enemy_money_reward = 300 * m_b
		General.tournir_enemy_me_reward = 20
	if General.tournir_character == "Враг":
		hp = 100
		damage = 5
		$NpcSheet.frame = 4
		General.tournir_enemy_reward_items = {
				"pizzas": 0, 
				"disk": 0, 
				"broken_disk": 0, 
				"arrow": 0, 
				"roka": 0
			}
		$custom_reward.text = ""
		General.tournir_enemy_money_reward = 500 * m_b
		General.tournir_enemy_me_reward = 50
	if General.tournir_character == "Разбойник":
		hp = 150
		damage = 6
		$NpcSheet.frame = 6
		General.tournir_enemy_reward_items = {
				"pizzas": 0, 
				"disk": 0, 
				"broken_disk": 0, 
				"arrow": 0, 
				"roka": 0
			}
		$custom_reward.text = ""
		General.tournir_enemy_money_reward = 1000 * m_b
		General.tournir_enemy_me_reward = 150
	if General.tournir_character == "Солевой":
		hp = 200
		damage = 7
		$NpcSheet.frame = 4
		General.tournir_enemy_reward_items = {
	"pizzas": 0, 
	"disk": 0, 
	"broken_disk": 0, 
	"arrow": 0, 
	"roka": 0
	}
		$custom_reward.text = ""
		General.tournir_enemy_money_reward = 2000 * m_b
		General.tournir_enemy_me_reward = 350
	if General.tournir_character == "Бандит":
		hp = 250
		damage = 8
		$NpcSheet.frame = 6
		General.tournir_enemy_reward_items = {
	"pizzas": 0, 
	"disk": 0, 
	"broken_disk": 0, 
	"arrow": 0, 
	"roka": 0
	}
		$custom_reward.text = ""
		General.tournir_enemy_money_reward = 5000 * m_b
		General.tournir_enemy_me_reward = 1000
		
	if General.tournir_character == "Валентайн":
		hp = 200
		damage = 7
		$NpcSheet.frame = 8
		General.tournir_enemy_reward_items = {
	"pizzas": 0, 
	"disk": 0, 
	"broken_disk": 0, 
	"arrow": 0, 
	"roka": 0
	}
		$custom_reward.text = "есть шанс выпадения частей святого трупа"
		General.tournir_enemy_money_reward = 5000
		General.tournir_enemy_me_reward = 2000
	if General.tournir_character == "Зэк":
		hp = 350
		damage = 10
		$NpcSheet.frame = 6
		General.tournir_enemy_reward_items = {
	"pizzas": 0, 
	"disk": 0, 
	"broken_disk": 0, 
	"arrow": 0, 
	"roka": 0
	}
		$custom_reward.text = ""
		General.tournir_enemy_money_reward = 12500 * m_b
		General.tournir_enemy_me_reward = 2500
	if General.tournir_character == "Валентайн":
		hp = 200
		damage = 7
		$NpcSheet.frame = 8
		General.tournir_enemy_reward_items = {
	"pizzas": 0, 
	"disk": 0, 
	"broken_disk": 0, 
	"arrow": 0, 
	"roka": 0
	}
		$custom_reward.text = "есть шанс выпадения частей святого трупа"
		General.tournir_enemy_money_reward = 5000 * m_b
		General.tournir_enemy_me_reward = 2000
	if General.tournir_character == "Ист.Валент":
		hp = 700
		damage = 8
		$NpcSheet.frame = 8
		General.tournir_enemy_reward_items = {
				"pizzas": 0, 
				"disk": 0, 
				"broken_disk": 0, 
				"arrow": 0, 
				"roka": 0
			}
		$custom_reward.text = "есть шанс выпадения частей святого трупа"
		General.tournir_enemy_money_reward = 25500 * m_b
		General.tournir_enemy_me_reward = 5000
	if General.tournir_character == "Diego":
		hp = 800
		damage = 10
		$NpcSheet.frame = 28
		General.tournir_enemy_reward_items = {
				"pizzas": 4, 
				"disk": 0, 
				"broken_disk": 0, 
				"arrow": 0, 
				"roka": 4
			}
		$custom_reward.text = ""
		General.tournir_enemy_money_reward = 25500 * m_b
		General.tournir_enemy_me_reward = 5000
	if General.tournir_character == "Gyro":
		hp = 700
		damage = 10
		$NpcSheet.frame = 2
		General.tournir_enemy_reward_items = {
				"pizzas": 8, 
				"disk": 0, 
				"broken_disk": 2, 
				"arrow": 4, 
				"roka": 4
			}
		$custom_reward.text = ""
		General.tournir_enemy_money_reward = 25500 * m_b
		General.tournir_enemy_me_reward = 5000
	if General.tournir_character == "Культурист":
		hp = 400
		damage = 11
		$NpcSheet.frame = 4
		General.tournir_enemy_reward_items = {
	"pizzas": 4, 
	"disk": 4, 
	"broken_disk": 4, 
	"arrow": 4, 
	"roka": 1
	}
		General.tournir_enemy_money_reward = 15000 * m_b
		General.tournir_enemy_me_reward = 4000
	if General.tournir_character == "Альфа":
		hp = 450
		damage = 12
		$NpcSheet.frame = 6
		General.tournir_enemy_reward_items = {
	"pizzas": 2, 
	"disk": 8, 
	"broken_disk": 0, 
	"arrow": 8, 
	"roka": 1
	}
		General.tournir_enemy_money_reward = 17500 * m_b
		General.tournir_enemy_me_reward = 4250
	if General.tournir_character == "Качок":
		hp = 500
		damage = 13
		General.tournir_enemy_reward_items = {
	"pizzas": 10, 
	"disk": 2, 
	"broken_disk": 5, 
	"arrow": 10, 
	"roka": 2
	}
		$NpcSheet.frame = 4
		General.tournir_enemy_money_reward = 20000 * m_b
		General.tournir_enemy_me_reward = 5000
	if General.tournir_character == "Джотаро " + str(General.tournament_lvl - 9):
		var pizzas_count = 0
		var disk_count = 0
		var broken = 0
		var arrw = 0
		hp = 500 + (General.tournament_lvl - 9) * 25
		damage = 13 + (General.tournament_lvl - 9) * 0.25
		$NpcSheet.frame = 0
		pizzas_count = General.tournament_lvl - 9
		disk_count = General.tournament_lvl - 9
		broken = General.tournament_lvl - 9
		arrw = General.tournament_lvl - 9
		if pizzas_count > 100:
			pizzas_count = 100
		if disk_count > 100:
			disk_count = 100
		if broken > 100:
			broken = 100
		if arrw > 100:
			arrw = 100
		General.tournir_enemy_reward_items = {
	"pizzas": pizzas_count, 
	"disk": disk_count, 
	"broken_disk": broken, 
	"arrow": arrw, 
	"roka": 1
	}
		General.tournir_enemy_money_reward = (20000 + (General.tournament_lvl - 9) * 1000) * m_b
		General.tournir_enemy_me_reward = 5000 + (General.tournament_lvl - 9) * 250
	General.TournirEnemyStat = {
		"hp": hp, 
		"damage": damage, 
	}






func _on_Fight_pressed():
	General.LastToutnamentLvl = General.tournament_lvl
	General.EnemyName = General.tournir_character




	General.save_save()
	Transition.change_scene("res://GeneralGameScenes/TournirEnemyArena.tscn", "White")

