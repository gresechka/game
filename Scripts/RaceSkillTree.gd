extends Control

var SelectTalentID: int = - 1
var SelectTalentAvailabled = false






func _ready():
	$CanvasLayer / RightDown / SkillInfo.visible = false
	var Info: Array = []
	match General.race_number:
				0: Info = ["human"]
				1: Info = ["vampire"]
				2: Info = ["pilarmen"]
				3: Info = ["evo pilarmen"]
				4: Info = ["perfect creature"]
	
	$CanvasLayer / SkillTreeRace.text = "раса: " + Info[0]
	BuildTree()



func _process(delta):
	$CanvasLayer / SkillTreePoint.text = "skill points: " + str(General.points)



func _on_TouchScreenButton_pressed():
	
	if General.is_tournir == false:
		General.toGameGeneral()
	else:
		Transition.change_scene("res://GeneralGameScenes/TournirSelect.tscn", "Black")

func BuildTree():
	for i in $Skills.get_children(): i.queue_free()
	var da = {
		
	}
	
	match General.race_number:
		0: da = {
			0: [Vector2(1, 0), []], 
			1: [Vector2(2, 0), [0]], 
			2: [Vector2(2, 1), [1]], 
			3: [Vector2( - 1, 1), []], 
			4: [Vector2( - 1, 2), [3]], 
			5: [Vector2(0, 1), []], 
			6: [Vector2(1, 1), [5]], 
			7: [Vector2(1, 2), [6]], 
			8: [Vector2(3, 0), [1]], 
			9: [Vector2(4, 0), [8]], 
			10: [Vector2(3, 3), [2, 12, 7, 9]], 
			11: [Vector2( - 1, 3), [4]], 
			12: [Vector2(0, 3), [11]], 
			}
		1: da = {
			0: [Vector2(1, 0), []], 
			1: [Vector2(2, 0), [0]], 
			2: [Vector2(2, 1), [1]], 
			3: [Vector2(3, 1), [2]], 
			4: [Vector2(3, 2), [3]], 
			5: [Vector2(0, 1), []], 
			6: [Vector2(1, 1), [5]], 
			7: [Vector2(1, 2), [6]], 
			8: [Vector2(2, 3), [2]], 
			9: [Vector2(1, 3), [8]], 
			10: [Vector2(0, 3), [9]], 

			12: [Vector2(0, 2), [9]], 
			}
		2: da = {
			0: [Vector2(1, 0), []], 
			1: [Vector2(2, 0), [0]], 
			2: [Vector2(2, 1), [1]], 
			3: [Vector2( - 1, 1), []], 
			4: [Vector2( - 1, 2), [3]], 
			5: [Vector2(0, 1), []], 
			6: [Vector2(1, 1), [5]], 
			7: [Vector2(1, 2), [6]], 
			8: [Vector2(3, 0), [1]], 
			9: [Vector2(4, 0), [8]], 
			10: [Vector2(3, 3), [2, 12, 7, 9]], 
			11: [Vector2( - 1, 3), [4]], 
			12: [Vector2(0, 3), [11]], 
			}
	
	var Zoro = preload("res://Scenes/RaceTalent.tscn").instance()
	Zoro.id = - 1
	$Skills.add_child(Zoro)
	Zoro.position = Vector2.ZERO
	for i in da:
		var eee = preload("res://Scenes/RaceTalent.tscn").instance()
		eee.id = i
		$Skills.add_child(eee)
		eee.position = da[i][0] * 70
		if da[i][1].size() == 0:
			var ProMax = Sprite.new()
			ProMax.texture = load("res://Textures/RaceTalentBranch.png")
			ProMax.offset.y = 4
			ProMax.hframes = 2
			ProMax.scale.x = 2.5
			$Skills.add_child(ProMax)
			ProMax.scale.y = (da[i][0]).distance_to(Vector2.ZERO) * 10
			ProMax.rotation_degrees = rad2deg(da[i][0].direction_to(Vector2.ZERO).angle()) - 90
			ProMax.global_position = eee.global_position
			ProMax.z_index = - 1
			if General.find_talent(eee.id, General.steam_tree):
				ProMax.modulate = Color("26ff00")
		
		for ga in da[i][1]:
			var ProMax = Sprite.new()
			ProMax.texture = load("res://Textures/RaceTalentBranch.png")
			ProMax.offset.y = 4
			ProMax.hframes = 2
			ProMax.scale.x = 2.5
			if not General.find_talent(ga, General.steam_tree):
				eee.Available = false
				ProMax.modulate = Color("4d4d4d")
			if General.find_talent(eee.id, General.steam_tree):
				ProMax.modulate = Color("26ff00")




			$Skills.add_child(ProMax)
			ProMax.scale.y = (da[i][0]).distance_to(da[ga][0]) * 10
			ProMax.rotation_degrees = rad2deg(da[i][0].direction_to(da[ga][0]).angle()) - 90
			ProMax.global_position = eee.global_position
			ProMax.z_index = - 1



func TalentSelect(Type: String, Id: int, Availabled: bool):
	SelectTalentID = Id
	SelectTalentAvailabled = Availabled
	var TalentInfo = General.GetTalentInfo(Type, Id)
	
	$CanvasLayer / RightDown / SkillInfo.visible = true
	$CanvasLayer / RightDown / SkillInfo / Descript.text = TalentInfo[2]
	$CanvasLayer / RightDown / SkillInfo / Learn / Cost.text = "-" + str(TalentInfo[1]) + " Skill points"
	if Id == - 1:
		$CanvasLayer / RightDown / SkillInfo / Text1.text = General.steam_tree
		$CanvasLayer / RightDown / SkillInfo / Learn.visible = false
		var AllBuffs = {}
		for i in General.talents[General.steam_tree]:
			var Buffs = General.GetTalentInfo(General.steam_tree, i)[3]
			for badakaDA in Buffs:
				if badakaDA in AllBuffs:
					AllBuffs[badakaDA] += Buffs[badakaDA]
				else:
					AllBuffs[badakaDA] = Buffs[badakaDA]
		$CanvasLayer / RightDown / SkillInfo / Descript.text = ""
		if General.race_number == 1:
			$CanvasLayer / RightDown / SkillInfo / Descript.text = "старт баффы:\n  +25 HP\n"
		
		if AllBuffs.size() == 0:
			$CanvasLayer / RightDown / SkillInfo / Descript.text += "прокаченных баффов нет"
		else:
			$CanvasLayer / RightDown / SkillInfo / Descript.text += "прокаченные Баффы:"
			print(General.talents[General.steam_tree])
			for i in AllBuffs:

				if typeof(AllBuffs[i]) != 1:
					var dda = ""
					match i:
						"DamageProcent": dda = "% All damage"
						"DamageHands": dda = " Damage hands"
						"MoveSpeed": dda = "% move speed"
						"Regen": dda = "% Regen HP"
						_: dda = " " + str(i)
					$CanvasLayer / RightDown / SkillInfo / Descript.text += "\n  +" + str(AllBuffs[i]) + "" + dda
	elif SelectTalentAvailabled == false:
		$CanvasLayer / RightDown / SkillInfo / Text1.text = "недоступный навык"
		$CanvasLayer / RightDown / SkillInfo / Learn.visible = false
	elif General.find_talent(Id, Type):
		$CanvasLayer / RightDown / SkillInfo / Text1.text = "изученный навык"
		$CanvasLayer / RightDown / SkillInfo / Learn.visible = false
	else:
		$CanvasLayer / RightDown / SkillInfo / Text1.text = "навык"
		$CanvasLayer / RightDown / SkillInfo / Learn.visible = true
	BuildTree()
	

func InfoClose():
	$CanvasLayer / RightDown / SkillInfo.visible = false


func LearnTalent():
	var CostTalent = General.GetTalentInfo(General.steam_tree, SelectTalentID)[1]
	if General.points >= CostTalent and SelectTalentAvailabled:
		General.SoundPlay("res://Music/UIdada.mp3")
		General.points -= CostTalent
		General.learn_talent(SelectTalentID, General.steam_tree)
		TalentSelect(General.steam_tree, SelectTalentID, true)
		BuildTree()
		General.save_save()
