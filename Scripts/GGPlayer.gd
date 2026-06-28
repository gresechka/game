extends KinematicBody2D


export var speed = 100
onready var anim_player = $YSort / Animations
onready var cam_player = $YSort / Camera2D
onready var stand = $YSort / Stand
onready var anim_stand: AnimationPlayer = $YSort / Stand / StandAnimation
onready var MoveAnimStand = $YSort / Stand / StandMoveAnim
onready var stand_sprite = $YSort / Stand / Stand_Texture
onready var stand_area_attack = $YSort / Stand / StandArea
onready var arm_item = $YSort / Node2D
onready var stand_particles = preload("res://Scenes/StandEffect.tscn")
onready var bullet_spawn = preload("res://Scenes/BulletAttack.tscn")
onready var vfx_nail_tusk_spawn = preload("res://Scenes/TuskNailVFX.tscn")
onready var vfx_health_up = preload("res://Scenes/HealthUpParticles.tscn")
onready var vfx_spin_defense = preload("res://Scenes/SpinDefenseParticle.tscn")
onready var vfx_level_up = preload("res://Scenes/LvlUpParticles.tscn")
onready var vfx_spin_up = preload("res://Scenes/SpinVFXFirst.tscn")
onready var vfx_arrow_activate = preload("res://Scenes/ArrowActivate.tscn")
onready var disc_vfx = preload("res://Scenes/DiscActivateFullVFX.tscn")
var is_item_in_arm = "BEZ"
onready var timer = Timer.new()
onready var timer_spin = Timer.new()
var random = RandomNumberGenerator.new()
var collision_npc = Vector2(false, 0)
var attemp_lesson_spin_count = 0
var true_spin_count = 0
var false_spin_count = 0
var random_spin_timer = [0.25, 0.35, 0.45, 0.55, 0.65, 0.75]
var nail_no_zero = General.nail_count.duplicate()
var position_first = Vector2.ZERO
var dash_kuldown = Timer.new()
var bullet_kuldown = Timer.new()
var health_timer = Timer.new()
var fear_timer = Timer.new()
var barrage_arm = preload("res://Scenes/BarrageArm.tscn")
var spinball_spawn = preload("res://Scenes/SpinBall.tscn")
var laser_spawn = preload("res://Scenes/LaserBullet.tscn")
var goldball_spawns = preload("res://Scenes/SpinGoldBall.tscn")
var bubble_beyound_start = preload("res://Scenes/BubbleBulletStart.tscn")

var dist_l = 0
var dist_r = 0
var dist_t = 0
var dist_b = 0
var dist_enemy_l = General.enemy_position - General.left_block_position
var dist_enemy_r = General.right_block_position - General.enemy_position
var dist_enemy_t = General.enemy_position - General.top_block_position
var dist_enemy_b = General.bottom_block_positon - General.enemy_position

var tusk_3_hole_position = Vector2.ZERO
var tusk_4_hole_position = Vector2.ZERO
var tusk_4_hole_position_2 = Vector2.ZERO
signal knife_attacked
signal enemy_attacked
signal chop_end
signal first_attack_kd
signal second_attack_kd
signal bd_attack_kd
signal kd_dash_start
signal technic_attack_kd
signal attack_kd_start
signal enemy_timer_start


var tree_ge = preload("res://Scenes/GeTree.tscn")
var twoh_light = preload("res://Scenes/TWOHLight.tscn")
var stand_activate_activated = false
var check = 0
var time_passed = 0.0
var jesus_timer = 0.0
var black_hole_bullet = preload("res://Scenes/BlackHoleBullet.tscn")
var vfx_epitafia = preload("res://Scenes/EpitafiaKingCrimsonVFX.tscn")
var vfx_johny_awaken = preload("res://Scenes/JohnyAwakenVfx.tscn")
var echoes_nail_arm = preload("res://Scenes/EchoesAct1Nails.tscn")
var tusk_3_hole = preload("res://Scenes/Tusk3Hole.tscn")
var tusk_4_hole = preload("res://Scenes/Tusk4Hole.tscn")
var fear_count = 0
var addition = []
var Timers = {}
var Cast = 0.0

func _ensure_child_timer(t: Timer) -> void :
	if t == null:
		return
	if t.get_parent() != self:
		if t.get_parent():
			t.get_parent().remove_child(t)
		add_child(t)

func _disconnect_player_timers() -> void :
	var methods = ["do_this", "time_health_up"]
	for child in get_children():
		if child is Timer:
			child.stop()
			for method in methods:
				if child.is_connected("timeout", self, method):
					child.disconnect("timeout", self, method)
	if dash_kuldown.is_connected("timeout", self, "do_this"):
		dash_kuldown.disconnect("timeout", self, "do_this")
	if health_timer.is_connected("timeout", self, "time_health_up"):
		health_timer.disconnect("timeout", self, "time_health_up")

func _exit_tree() -> void :
	_disconnect_player_timers()
	_release_general_timer_spin()
	General.release_player_refs(self)

func _release_general_timer_spin() -> void :
	if General.timer_spin.get_parent() == self:
		if General.timer_spin.is_connected("timeout", self, "false_lesson_timer_end"):
			General.timer_spin.disconnect("timeout", self, "false_lesson_timer_end")
		General.timer_spin.stop()
		remove_child(General.timer_spin)

func _process(delta: float):
	if Cast == 1:
		if General.choose_skins["spin"] == "default":
			$YSort / Texture / SpinBall.frame = 0
		elif General.choose_skins["spin"] == "gold":
			$YSort / Texture / SpinBall.frame = 2
		elif General.choose_skins["spin"] == "caramel":
			$YSort / Texture / SpinBall.frame = 4
		$YSort / Animations.play("SpinCast")
		General.player_block_attack = true
		$YSort / Texture / SpinBall.visible = true
		$YSort / Texture / Node2D / Musk.visible = true
	elif $YSort / Animations.current_animation == "SpinCast":
		anim_player.play("Move" + is_item_in_arm)
		General.player_attack_activate = false
		$YSort / Texture / SpinBall.visible = false
		$YSort / Texture / Node2D / Musk.visible = false
		General.player_block_attack = false
		

	
	
	$YSort / Texture / Node2D.visible = $"Sprite".visible == false and $ImpactDa.visible == false
	
	General.update_stats()
	if get_tree().current_scene.name.find("Arena") != - 1:
		General.fight_timer += delta
		if General.heart_points < General.hp_max * 0.1 and not ("BERSERK" in General.Addition):
			if ("BERSERK" in General.Stats):
				General.Addition["BERSERK"] = 1
				General.enemy_block_all = true
				if true:
					General.SoundPlay("res://Music/GEReffect2.mp3")
					var da11 = ColorRect.new()
					da11.rect_size = Vector2(999, 999)
					da11.rect_position = Vector2( - 999, - 999)
					da11.rect_scale *= 999
					
					Transition.add_child(da11)
					for i in 20:
						da11.color.a -= 0.05
						yield(get_tree().create_timer(0.05), "timeout")
					da11.queue_free()
				
				GeneralMusicPlayer.theme_resong("StartOfPower")
				for i in 20:
					General.enemy_block_all = true
					General.heart_points += (General.hp_max * 0.3) / 20.0
					yield(get_tree().create_timer(0.2), "timeout")
				General.enemy_block_all = false

		if "Rage" in General.Addition and General.Addition["Rage"] >= 100:
			General.SoundPlay("res://Music/GEReffect2.mp3")
			General.Addition["Rage"] = 0
			General.Addition["RageMode"] = true
			$YSort / Texture / Node2D / RageAura.visible = true
			$YSort / Texture / Node2D / Rage.visible = true
			var Count = 60
			if General.Stats["Rage"] == 1:
				Count += 50
			
			
			for i in Count:
				General.Addition["Rage"] = 0
				if $YSort / Texture / Node2D / RageAura.frame < 2:
					$YSort / Texture / Node2D / RageAura.frame += 1
				else:
					$YSort / Texture / Node2D / RageAura.frame = 0
				yield(get_tree().create_timer(0.1), "timeout")
			$YSort / Texture / Node2D / RageAura.visible = false
			$YSort / Texture / Node2D / Rage.visible = false
			General.Addition.erase("RageMode")
		
		
		
	else:
		General.fight_timer = 0

func _ready():
	for i in [$YSort / Texture / Equips / CyborgModifedEquip, $YSort / Texture / Equips / CyborgModifedEquip2, $YSort / Texture / Equips / CyborgModifedEquip3, $YSort / Texture / Equips / CyborgModifedEquip4, $YSort / Texture / Equips / CyborgModifedEquip5]:
		i.visible = false
	
	General.GGPlayer = self
	General.regen_hp_timer()
	General.nail_count = [1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
	$ItemBox / CollisionShape2D.set_deferred("disabled", false)
	General.default_attack_count = 0
	General.stand_activated = false
	if General.player_direct == "right":
		scale.x *= - 1
	random.randomize()
	if General.is_tournir == false:
		General.heart_points = General.hp_max
	else:
		pass
	General.damage_for_player_counts = 0
	General.damage_for_enemy_counts = 0
	General.popadania = 0
	General.count_attacks = 0
	General.block_glush = Timer.new()
	if General.fast_pos_change == false:
		General.sync_player_pos_from_node(self)
		General.stand_pos = stand.global_position
	if General.is_saves_load == false and get_tree().current_scene.name != "TrainingArena":
		General.load_save()
	if General.check_array(3) != - 1:
		General.delete_item(4)
	if General.check_array(8) != - 1:
		General.delete_item(9)
	if General.player_pos_save != Vector2.ZERO and ((get_tree().current_scene.name in ["MorioMap", "Desert", "Jail", "Italy", "Rom", "Germany"]) or General.WasInArena) and General.fast_pos_change == false:
		General.apply_saved_player_position(self)
	General.WasInArena = false
		
	if get_tree().current_scene.name.find("DefaultEnemyArena") != - 1:
		General.nail_count = [1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
		nail_no_zero = General.nail_count.duplicate()
		General.heart_points = General.hp_max
	if General.camera_speed != 10:
		cam_player.smoothing_enabled = true
		cam_player.smoothing_speed = General.camera_speed
	else:
		cam_player.smoothing_enabled = false
	if General.race_number == 5:
			yield(get_tree().create_timer(0.5), "timeout")
			if General.Stats["C_max_bullets"] > 0:
				General.Addition["C_bullets"] = General.Stats["C_max_bullets"]
			if General.Stats["C_Volume"] > 0:
				General.Addition["C_Charge"] = General.Stats["C_Volume"]
				General.Addition["C_ChargeStart"] = float(General.Stats["C_Volume"]) * 0.95
			
			General.Addition["C_Worched"] = 0.0

			if General.other_save["Cyborg"][1][3] != "" and General.other_save["Cyborg"][1][6] != "":
				var bat_parts = General.other_save["Cyborg"][1][6].split("/")
				if bat_parts.size() >= 2:
					General.Addition["C_Battery"] = max(0.0, float(bat_parts[1]))
				

func _physics_process(delta):
	
	
	if General.race_number == 5:
		$YSort / Texture / Equips / CyborgModifedEquip.visible = (General.other_save["Cyborg"][1][5] == "0")
		
		$YSort / Texture / Equips / CyborgModifedEquip2.visible = (General.other_save["Cyborg"][1][4] == "2")
		$YSort / Texture / Equips / CyborgModifedEquip3.visible = (General.other_save["Cyborg"][1][3] != "")
		
		
		var cyborg_bat_empty = true
		if General.other_save["Cyborg"][1][6] != "":
			var bat_parts_vis = General.other_save["Cyborg"][1][6].split("/")
			cyborg_bat_empty = bat_parts_vis.size() < 2 or float(bat_parts_vis[1]) <= 0.0
		if General.other_save["Cyborg"][1][6] == "" or cyborg_bat_empty:
				$YSort / Texture / Equips / CyborgModifedEquip3.frame = 6
		else:
				if General.other_save["Cyborg"][1][3] == "6":
					$YSort / Texture / Equips / CyborgModifedEquip3.frame = 4
				elif General.other_save["Cyborg"][1][3] == "7":
					$YSort / Texture / Equips / CyborgModifedEquip3.frame = 5
		
		
		
		
		$YSort / Texture / Equips / CyborgModifedEquip4.visible = General.race_number == 5 and (General.other_save["Cyborg"][1][1] != "")
		$YSort / Texture / Equips / CyborgModifedEquip4.visible = General.race_number == 5 and (General.other_save["Cyborg"][1][1] != "")
		$YSort / Texture / Equips / CyborgModifedEquip5.visible = General.race_number == 5 and (General.other_save["Cyborg"][1][2] != "")
	else:
		for i in [$YSort / Texture / Equips / CyborgModifedEquip, $YSort / Texture / Equips / CyborgModifedEquip2, $YSort / Texture / Equips / CyborgModifedEquip3, $YSort / Texture / Equips / CyborgModifedEquip4, $YSort / Texture / Equips / CyborgModifedEquip5]:
			i.visible = false
	
	if General.barrage_activate:
		if "barrage" in Timers:
			Timers["barrage"] += delta
			if Timers["barrage"] > 0.3:
				Timers["barrage"] = 0.0


		else:
			Timers["barrage"] = 0.0


	if General.mih_speed > 1.0 and General.stand_number == 23:
		$YSort / Texture.material = load("res://Details/MIHboost.tres")
	else:
		$YSort / Texture.material = load("res://Scenes/DamageEffect.tres")
	if General.EnemyName == "Diavolo":
		if General.enemy_health <= 400:
			if ("requim" in addition) == false:
				addition.append("requim")
							
							
							
				$"../../GUI".visible = false
				BlackLinesVertical.start_lines()
				var Enemy
				for i in get_parent().get_children():
					if i.name.find("Enemy") == 0:
						Enemy = i
				General.player_block_all = true
				General.enemy_block_all = true
				var zoom_save = General.camera_scale
				CameraZoom(0.7, 1.0, 0.3)
				yield(get_tree().create_timer(1), "timeout")
				CameraZoom(zoom_save, 1.0, 0.3)




	$Light2D3.energy = 2
	$Light2D3.mode = Light2D.MODE_ADD
	$YSort / Texture / Node2D / StandAura.material.set_shader_param("width", 1)
	$YSort / Texture / Node2D / StandAura.material.set_shader_param("aura_color", "ffffff")
	match General.stand_number:
		0, 1, 2, 16, 3, 6, 7, 18:
			$Light2D.color = Color("ffe993")
			$YSort / Texture / Node2D / StandAura.self_modulate = Color("ffffff")
			$YSort / Texture / Node2D / StandAura.material.set_shader_param("outline_color", Color("ffeec6"))

			$YSort / Texture / Node2D / StandAura.material.set_shader_param("aura_color", Color("ffbb00"))
			$YSort / Texture / Node2D / StandAura.material.set_shader_param("width", 0.5)
			$Light2D3.color = Color("00ffffff")
		8, 13, 26:
			$Light2D.color = Color("ffb0b0")
			$YSort / Texture / Node2D / StandAura.self_modulate = Color("ffffff")
			$YSort / Texture / Node2D / StandAura.material.set_shader_param("outline_color", Color("ff6cad"))
			$YSort / Texture / Node2D / StandAura.material.set_shader_param("aura_color", Color("ff0000"))
			$YSort / Texture / Node2D / StandAura.material.set_shader_param("width", 0.4)
			$Light2D3.color = Color("ff0000")
		22, 27:
			$Light2D.color = Color("b9ffb0")
			$YSort / Texture / Node2D / StandAura.self_modulate = Color("81ff77")
			$YSort / Texture / Node2D / StandAura.self_modulate.a = 0.6
			$YSort / Texture / Node2D / StandAura.material.set_shader_param("outline_color", Color("81ff77"))
			$YSort / Texture / Node2D / StandAura.material.set_shader_param("aura_color", Color("2c7825"))
			$Light2D3.color = Color("81ff77")
		10, 25:
			$Light2D.color = Color("00ffff")
			$YSort / Texture / Node2D / StandAura.self_modulate = Color("00ffff")
			$Light2D3.color = Color("0000c0b4")
			$YSort / Texture / Node2D / StandAura.material.set_shader_param("width", 0.4)
			$YSort / Texture / Node2D / StandAura.material.set_shader_param("outline_color", Color("00ffef"))
			$YSort / Texture / Node2D / StandAura.material.set_shader_param("aura_color", Color("0099de"))
		24, 20:
			$Light2D.color = Color("ffffff")
			$YSort / Texture / Node2D / StandAura.self_modulate = Color("ffffff")

			$Light2D3.color = Color("00ffffff")
			$YSort / Texture / Node2D / StandAura.material.set_shader_param("outline_color", Color("e5f3ff"))
			$YSort / Texture / Node2D / StandAura.material.set_shader_param("width", 0.4)
			$YSort / Texture / Node2D / StandAura.material.set_shader_param("aura_color", Color("d097b7ef"))

		4, 5, 9, 11:
			$Light2D.color = Color("ffffff")
			$YSort / Texture / Node2D / StandAura.self_modulate = Color("ffffff")

			$Light2D3.color = Color("00ffffff")
			$YSort / Texture / Node2D / StandAura.material.set_shader_param("outline_color", Color("ff91ba"))
			$YSort / Texture / Node2D / StandAura.material.set_shader_param("width", 0.4)
			$YSort / Texture / Node2D / StandAura.material.set_shader_param("aura_color", Color("ff47ba"))





		14, 23:
			$Light2D.color = Color("eb94ff")
			$YSort / Texture / Node2D / StandAura.self_modulate = Color("550093")
			$YSort / Texture / Node2D / StandAura.self_modulate.a = 0.5
			$Light2D3.color = Color("ffffff")
			$YSort / Texture / Node2D / StandAura.material.set_shader_param("aura_color", Color("db0089"))
			$Light2D3.mode = Light2D.MODE_ADD
			$Light2D3.energy = 4
			$YSort / Texture / Node2D / StandAura.material.set_shader_param("outline_color", Color("35005b"))
	if General.stand_number != 13 or General.stand_activated == false:
		$YSort / Texture / KKepitaf.visible = false
	else:
		$YSort / Texture / KKepitaf.visible = true
	for bob in range(General.houses.size()):
		if General.houses[bob] == "100khouse":
			General.global_bonus["discount"] = 0.1
	if General.run_activate and anim_player.current_animation.find("Move") != - 1:
		anim_player.playback_speed = General.run_scale
	else:
		anim_player.playback_speed = 1
	
	if global_position.y - General.enemy_position.y < 50 and global_position.y - General.enemy_position.y > - 50:
		if global_position.x - General.enemy_position.x > 100 or global_position.x - General.enemy_position.x < - 100:
			$TreeGoldExpSpawn.position.x = - 103
		else:
			if global_position.x - General.enemy_position.x < 0:
				if General.player_direct == "right":
					$TreeGoldExpSpawn.position.x = global_position.x - General.enemy_position.x
				else:
					$TreeGoldExpSpawn.position.x = - 103
			else:
				if General.player_direct == "left":
					$TreeGoldExpSpawn.position.x = General.enemy_position.x - global_position.x
				else:
					$TreeGoldExpSpawn.position.x = - 103
	else:
		$TreeGoldExpSpawn.position.x = - 103
	$Metka.position.x = $TreeGoldExpSpawn.position.x
	
	if General.metka_tree_enabled:
		if (General.stand_number == 3 or General.stand_number == 17) and (get_tree().current_scene.name.find("Arena") != - 1):
			$Metka.visible = true
		else:
			$Metka.visible = false
	else:
		$Metka.visible = false
	
	if global_position.distance_to(General.enemy_position) < 80:
		$TuskBulletCreate.position = Vector2(0, - 64)
	else:
		$TuskBulletCreate.position = Vector2( - 48, - 64)
	if is_instance_valid(General.combo_enemy_timer):
		if General.combo_enemy_timer and General.combo_enemy_timer.is_stopped() == false:
			General.player_block_all = true
	
	if General.bubble_go_beyound_start_activate and General.attacked == false:
		anim_player.play("TuskAct1Nail")
	
	if anim_player.current_animation.find("Move") != - 1 and (General.player_attack_activate or General.barrage_activate or General.player_block_all or General.dialog_activate or General.is_invent_show or General.quest_panel_activate or General.mini_game_activate or General.catscene_activated):
		if General.bubble_go_beyound_start_activate == false:
			if General.attacked == false:
				anim_player.play("IdleBEZ")
		else:
			if General.attacked == false:
				anim_player.play("TuskAct1Nail")
	
	dist_enemy_l = General.enemy_position - General.left_block_position
	dist_enemy_r = General.right_block_position - General.enemy_position
	dist_enemy_t = General.enemy_position - General.top_block_position
	dist_enemy_b = General.bottom_block_positon - General.enemy_position
	time_passed += delta
	jesus_timer += delta
	if time_passed > 0.075:
		time_passed = 0
		if General.barrage_activate and (anim_stand.current_animation == "Barrage"):
			if General.stand_number != 6:
				barrage_arm_spawn()
			else:
				barrage_nail_spawn()
	if jesus_timer > 10:
		jesus_timer = 0
		if (General.stand_number == 5 or General.stand_number == 4) and General.jesus_dialog_complete == false and General.dialog_activate == false and General.search_id(2.2) != - 1 and get_tree().current_scene.name != "MorioMap" and get_tree().current_scene.name != "TrainingArena" and General.heart_points >= 30 and General.attacked == false and General.player_attack_activate == false and General.player_block_all == false and General.dashed == false and General.stand_activate_activated == false:
			var random_number_chance = random.randf()
			if random_number_chance > 0.5 and random_number_chance < 0.6:
				jesus_dialog("Tusk")
		if General.stand_number == 1 and General.twoh_complete_quest["blood"] >= 100 and General.twoh_complete_quest["arrow"] == true and General.twoh_complete_quest["jesus"] == false and get_tree().current_scene.name != "MorioMap" and get_tree().current_scene.name != "TrainingArena" and General.heart_points >= 30 and General.attacked == false and General.player_attack_activate == false and General.player_block_all == false and General.dashed == false and General.stand_activate_activated == false:
			var random_number_chance = random.randf()
			if random_number_chance > 0.5 and random_number_chance < 0.6:
				jesus_dialog("Twoh")
	if General.time_erase == false and General.time_stop == false:
		General.player_pos_start_erase = General.player_pos
	General.player_warning_position = $WarningPosition.position
	General.player_scale = scale
	position_first = Vector2(global_position.x, global_position.y - 35)
	if $YSort / Animations / CameraZoomAnimation.current_animation == "":
		$YSort / Camera2D.zoom = General.camera_scale
	else:
		General.camera_scale = $YSort / Camera2D.zoom
	if General.attacked == false:
		movement(delta)
	stand_animation()
	move_stand_anim()
	if General.fast_pos_change == false:
		General.sync_player_pos_from_node(self)
	else:
		if General.teleport_pos == "Morio":
			General.other_save["world"] = "morio"
			Transition.change_scene("res://GeneralGameScenes/MorioMap.tscn", "Black")
		elif General.teleport_pos == "Desert":
			Transition.change_scene("res://GeneralGameScenes/SandWorld.tscn", "Black")
			General.other_save["world"] = "desert"
		elif General.teleport_pos == "jail":
			General.other_save["world"] = "jail"
			Transition.change_scene("res://GeneralGameScenes/JailDa.tscn", "Black")
		elif General.is_valid_map_position(General.player_pos):
			set_deferred("global_position", General.player_pos)
		General.teleport_pos = "None"
		General.fast_pos_change = false
	if General.fast_pos_change == false:
		General.stand_pos = stand.global_position
	
	if General.check_array_counts(6, 8) != - 1:
		General.pizza_8_yes = true
	else:
		General.pizza_8_yes = false
	
	if General.item_in_arm != "0":
		is_item_in_arm = "WITH"
	else:
		is_item_in_arm = "BEZ"
	
	if General.attacked:
		$BARRAGE_STANDS.stop(true)
		$BARRAGE_STANDS / BarrageStans.playing = false
		$AUDIO_EFFECT_STANDS.stop(true)
		$AUDIO_EFFECT_STANDS / AudioEffectStands.playing = false
	
	General.stand_activate_activated = stand_activate_activated
	
	if General.nail_count.count(1) < 10 and General.nail_timer.is_stopped():
		General.nail_timer_start()
	
	if get_tree().current_scene.name != "TrainingArena":
		if General.stand_number == 4:
			if General.search_id(2) != - 1 or General.complete_quests.find(2) != - 1:
				General.full_quest_delete(2)
				General.full_quest_delete(2.6)
			if General.search_id(2.05) != - 1 or General.complete_quests.find(2.05) != - 1:
				General.full_quest_delete(2.05)
				General.full_quest_delete(2.6)
		elif General.stand_number == 5:
			if General.search_id(2.1) != - 1 or General.complete_quests.find(2.1) != - 1:
				General.full_quest_delete(2.1)
			if General.search_id(2) != - 1 or General.complete_quests.find(2) != - 1:
				General.full_quest_delete(2)
			if General.search_id(2.05) != - 1 or General.complete_quests.find(2.05) != - 1:
				General.full_quest_delete(2.05)
		elif General.stand_number == 9:
			if General.search_id(2.2) != - 1 or General.complete_quests.find(2.2) != - 1:
				General.full_quest_delete(2.2)
			if General.search_id(2.1) != - 1 or General.complete_quests.find(2.1) != - 1:
				General.full_quest_delete(2.1)
			if General.search_id(2) != - 1 or General.complete_quests.find(2) != - 1:
				General.full_quest_delete(2)
			if General.search_id(2.05) != - 1 or General.complete_quests.find(2.05) != - 1:
				General.full_quest_delete(2.05)
	





































































	
	if General.barrage_activate and (anim_stand.current_animation.find("SecondDopAttack_Up") == - 1 and anim_stand.current_animation.find("SecondDopAttack_Mid") == - 1) and stand_activate_activated == false and General.stand_number == 2:
		pass

	if ("CutScene" in General.Addition) == false and (General.barrage_activate == false and (anim_stand.current_animation == "Barrage" or anim_stand.current_animation.find("SecondDopAttack_Up") != - 1 or anim_stand.current_animation.find("SecondDopAttack_Mid") != - 1) and stand_activate_activated == false):

		stand_sprite.frame = 0
		if ("CutScene" in General.Addition) == false:
			MoveAnimStand.play("ToBack")
		anim_stand.stop(true)
		if General.attacked == false:
			
			$BARRAGE_STANDS.stop(true)
			$BARRAGE_STANDS / BarrageStans.playing = false
		else:
			$BARRAGE_STANDS.stop(true)
			$BARRAGE_STANDS / BarrageStans.playing = false
	
	if anim_stand.current_animation != "Hit" and anim_stand.current_animation.find("StandDefaultAttack_Up") == - 1 and anim_stand.current_animation.find("StandDefaultAttack_Mid") == - 1 and stand_area_attack.is_in_group("StandAttack"):
		stand_area_attack.remove_from_group("StandAttack")
		$YSort / Stand / StandArea / AreaStandHitBox.remove_from_group("StandAttack")
	elif (anim_stand.current_animation.find("Hit") != - 1) and General.stand_index.find("TuskAct") == - 1 and stand_area_attack.is_in_group("StandAttack") == false:
		stand_area_attack.add_to_group("StandAttack")
		$YSort / Stand / StandArea / AreaStandHitBox.add_to_group("StandAttack")
	
	if (anim_stand.current_animation.find("StandSecondDopAttack_Up") != - 1 or anim_stand.current_animation.find("StandSecondDopAttack_Mid") != - 1 or anim_stand.current_animation == "KC_Chop") and General.stand_index.find("TuskAct") == - 1 and stand_area_attack.is_in_group("StandAttackSecond") == false:
		stand_area_attack.add_to_group("StandAttackSecond")
		$YSort / Stand / StandArea / AreaStandHitBox.add_to_group("StandAttackSecond")
	elif anim_stand.current_animation != "KC_Chop" and anim_stand.current_animation.find("StandSecondDopAttack_Up") == - 1 and anim_stand.current_animation.find("StandSecondDopAttack_Mid") == - 1 and stand_area_attack.is_in_group("StandAttackSecond"):
		stand_area_attack.remove_from_group("StandAttackSecond")
		$YSort / Stand / StandArea / AreaStandHitBox.remove_from_group("StandAttackSecond")
	
	if (anim_stand.current_animation.find("StandThreeDopAttack_Up") != - 1 or anim_stand.current_animation.find("StandThreeDopAttack_Mid") != - 1 or anim_stand.current_animation == "StarFinger") and General.stand_index.find("TuskAct") == - 1 and stand_area_attack.is_in_group("StandAttackThree") == false:
		stand_area_attack.add_to_group("StandAttackThree")
		$YSort / Stand / StandArea / AreaStandHitBox.add_to_group("StandAttackThree")
	elif anim_stand.current_animation != "StarFinger" and anim_stand.current_animation.find("StandThreeDopAttack_Up") == - 1 and anim_stand.current_animation.find("StandThreeDopAttack_Mid") == - 1 and stand_area_attack.is_in_group("StandAttackThree"):
		stand_area_attack.remove_from_group("StandAttackThree")
		$YSort / Stand / StandArea / AreaStandHitBox.remove_from_group("StandAttackThree")
	
	if (anim_stand.current_animation == "BigHit" or anim_stand.current_animation.find("StandBigAttack_Up") != - 1 or anim_stand.current_animation.find("StandBigAttack_Mid") != - 1) and (General.stand_index in ["TuskAct1", "TuskAct2", "TuskAct3", ]) == false and stand_area_attack.is_in_group("StandAttackBig") == false:
		stand_area_attack.add_to_group("StandAttackBig")
		$YSort / Stand / StandArea / AreaStandHitBox.add_to_group("StandAttackBig")
	elif anim_stand.current_animation != "BigHit" and anim_stand.current_animation.find("StandBigAttack_Up") == - 1 and anim_stand.current_animation.find("StandBigAttack_Mid") == - 1 and stand_area_attack.is_in_group("StandAttackBig"):
		stand_area_attack.remove_from_group("StandAttackBig")
		$YSort / Stand / StandArea / AreaStandHitBox.remove_from_group("StandAttackBig")
	
	if anim_player.current_animation != "Attack" and $YSort / Texture / AttackArea.is_in_group("AttackPlayerArea"):
		$YSort / Texture / AttackArea.remove_from_group("AttackPlayerArea")
		$YSort / Texture / AttackArea / AttackBoxHit.remove_from_group("AttackPlayerArea")
	if anim_player.current_animation == "Attack" and $YSort / Texture / AttackArea.is_in_group("AttackPlayerArea") == false:
		$YSort / Texture / AttackArea.add_to_group("AttackPlayerArea")
		$YSort / Texture / AttackArea / AttackBoxHit.add_to_group("AttackPlayerArea")
	if anim_player.current_animation != "AttackBig" and $YSort / Texture / AttackArea.is_in_group("AttackPlayerAreaBig"):
		$YSort / Texture / AttackArea.remove_from_group("AttackPlayerAreaBig")
		$YSort / Texture / AttackArea / AttackBoxHit.remove_from_group("AttackPlayerAreaBig")
	if anim_player.current_animation == "AttackBig" and $YSort / Texture / AttackArea.is_in_group("AttackPlayerAreaBig") == false:
		$YSort / Texture / AttackArea.add_to_group("AttackPlayerAreaBig")
		$YSort / Texture / AttackArea / AttackBoxHit.add_to_group("AttackPlayerAreaBig")
	if anim_player.current_animation != "AttackBigSpin" and $YSort / Texture / AttackArea.is_in_group("AttackPlayerAreaBigSpin"):
		$YSort / Texture / AttackArea.remove_from_group("AttackPlayerAreaBigSpin")
		$YSort / Texture / AttackArea / AttackBoxHit.remove_from_group("AttackPlayerAreaBigSpin")
	if anim_player.current_animation == "AttackBigSpin" and $YSort / Texture / AttackArea.is_in_group("AttackPlayerAreaBigSpin") == false:
		$YSort / Texture / AttackArea.add_to_group("AttackPlayerAreaBigSpin")
		$YSort / Texture / AttackArea / AttackBoxHit.add_to_group("AttackPlayerAreaBigSpin")
	if anim_player.current_animation == "":
		for i in $YSort / Stand / StandArea.get_groups():
			if i != "Stand":
				$YSort / Stand / StandArea.remove_from_group(i)
	if General.run_activate:
		$Walk.pitch_scale = 1.3
	else:
		$Walk.pitch_scale = 1
	
	General.camera_current_scale = cam_player.scale.x
	
	dist_l = General.player_pos - General.left_block_position
	dist_r = General.right_block_position - General.player_pos
	dist_t = General.player_pos - General.top_block_position
	dist_b = General.bottom_block_positon - General.player_pos
	
	if General.time_erase and health_timer.is_stopped():
		if not health_timer.is_connected("timeout", self, "time_health_up"):
			health_timer.connect("timeout", self, "time_health_up")
		health_timer.wait_time = 1
		health_timer.one_shot = true
		_ensure_child_timer(health_timer)
		health_timer.start()
	elif not General.time_erase and health_timer.get_parent() == self:
		health_timer.stop()
		if health_timer.is_connected("timeout", self, "time_health_up"):
			health_timer.disconnect("timeout", self, "time_health_up")
		remove_child(health_timer)
func item_activate(index):
	var random_stand_chance = 0
	random.randomize()
	if index == "1" and General.stand_index == "None" and General.stand_number == 0:
		General.catscene_activated = true
		var vfx = vfx_arrow_activate.instance()
		if General.player_on_ysort_area == false:
			get_parent().get_parent().add_child(vfx)
			
		else:
			get_parent().add_child(vfx)
		vfx.global_position = global_position
		if not ("arrows_used" in General.player_statistic): General.player_statistic["arrows_used"] = 0
		General.player_statistic["arrows_used"] += 1
		
		
		$ITEM_ACTIVATE.play("Arrow")
		General.stand_activated = false
		General.remove_item(int(index), 1, 1)
		random_stand_chance = random.randf()
		if random_stand_chance < 0.075:
			General.stand_number = 14
			General.save_save()
		elif random_stand_chance < 0.15:
			General.stand_number = 3
			General.save_save()
		elif random_stand_chance < 0.3:
			General.stand_number = 27
			General.save_save()
		elif random_stand_chance < 0.4:
			General.stand_number = 7
			General.save_save()
			yield(get_tree().create_timer(1), "timeout")
			General.message_spawn("Center", "Для развития Эхос Акт 0 - идите в бой.")
		elif random_stand_chance < 0.6:
			General.stand_number = 13
			General.save_save()
		elif random_stand_chance < 0.7:
			General.stand_number = 2
			General.save_save()
		elif random_stand_chance < 0.8:
			General.stand_number = 18
			General.save_save()
		elif random_stand_chance < 1:
			General.stand_number = 20
			General.save_save()
			General.message_spawn("Center", "для развития вайт снейка - идите к пуччи")
		print(random_stand_chance)
		random.randomize()
		General.catscene_activated = true
	elif index == "6" and General.stand_index == "None" and General.stand_number == 0:
		General.remove_item(int(index), 1, 1)
		random_stand_chance = random.randf()
		if random_stand_chance <= 0.9 or General.money < 20000:
			General.stand_number = 10
			General.AchievementGive(23)
		elif random_stand_chance <= 1:
			General.stand_number = 26
			General.AchievementGive(27)
		$ITEM_ACTIVATE.play("Rokakaka")
		General.save_save()
	elif index == "6" and General.stand_index == "KKDopio" and General.stand_number == 13:
		General.remove_item(int(index), 1, 1)
		dialog_create("Да, босс", 0, 0, 0, 0, "Допио, тебе нужна моя помощь?", "Главный герой", "GeneralCharacter")
		$ITEM_ACTIVATE.play("Arrow")
		General.save_save()
	elif index == "25" and General.limit_player["hp"] < 10:
		General.remove_item(int(index), 1, 1)
		General.bonus_player["health"] += 10
		General.limit_player["hp"] += 1
		General.message_spawn("Center", "Вы получили 10 здоровья лимит " + str(General.limit_player["hp"]) + "/10")
		General.save_save()
	elif index == "24" and General.limit_player["dmg_gg"] < 10:
		General.remove_item(int(index), 1, 1)
		General.bonus_player["dmg_gg"] += 0.4
		General.limit_player["dmg_gg"] += 1
		General.message_spawn("Center", "Ваш общий множитель силы ударов персонажа, а также техник был увеличен на 0.4 лимит " + str(General.limit_player["dmg_gg"]) + "/10")
		General.save_save()
	elif index == "22" and General.limit_player["dmg_st"] < 20:
		General.remove_item(int(index), 1, 1)
		General.bonus_player["dmg_st"] += 0.1
		General.limit_player["dmg_st"] += 1
		General.message_spawn("Center", "Ваша общая сила стенда была увеличена на 0.1 лимит " + str(General.limit_player["dmg_st"]) + "/20")
		General.save_save()
	elif index == "1" and General.stand_index == "TheWorld" and General.stand_number == 1 and General.twoh_complete_quest["blood"] >= 100 and General.twoh_complete_quest["arrow"] == false:
		General.remove_item(int(index), 1, 1)
		General.twoh_complete_quest["arrow"] = true
		$ITEM_ACTIVATE.play("Arrow")
		General.save_save()
	elif index == "99":
		General.make_dur = true
	elif index == "19":
		if General.twoh_complete_quest["blood"] >= 100 and General.twoh_complete_quest["arrow"] == true and General.twoh_complete_quest["jesus"] == true and General.twoh_complete_quest["eye"] >= 2 and General.twoh_complete_quest["arms"] >= 2 and General.twoh_complete_quest["rib"] == true and General.twoh_complete_quest["pelvis"] == true:
			if General.stand_number == 1 and General.search_id(5) == - 1:
				dialog_create("По рукам!", "...", 0, 0, 0, "Тебе нужна моя кость, я могу тебе её отдать за 10 золотых рокакак", "Дневник", "Diary")
		else:
			dialog_create("Дальше", "...", 0, 0, 0, "После обретение the world, я понял что нужно стремится к раю, и составил план...", "Дневник", "Diary")
	elif index == "20" and General.stand_index == "ShadowTW" and General.stand_number == 14:
		General.remove_item(int(index), 1, 1)
		random_stand_chance = random.randf()
		if random_stand_chance > 0 and random_stand_chance <= 0.5:
			General.stand_number = 1
			if General.race_number == 0:
				
				General.TalentTreeReset("race")
				yield(get_tree(), "idle_frame")
				General.race_number = 1
				General.update_stats()
		elif random_stand_chance > 0.5 and random_stand_chance <= 1:
			General.stand_number = 1
			if General.race_number == 0:
				General.TalentTreeReset("race")
				yield(get_tree(), "idle_frame")
				General.race_number = 1
				General.update_stats()
		$ITEM_ACTIVATE.play("Arrow")
		General.save_save()
	elif index == "33" and General.race_number == 0:
		General.TalentTreeReset("race")
		yield(get_tree(), "idle_frame")
		General.remove_item(int(index), 1, 1)
		General.message_spawn("Center", "Вы стали вампиром")

		General.race_number = 1
		General.update_stats()
		$ITEM_ACTIVATE.play("Arrow")
		General.save_save()

	elif index == "5" and General.race_number != 0:
		General.TalentTreeReset("race")
		General.remove_item(int(index), 1, 1)
		General.race_number = 0
		$ITEM_ACTIVATE.play("Rokakaka")
		General.save_save()
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	elif index == "29" and (General.techic_number != 6 or General.techic_number != 7):
		General.remove_item(int(index), 1, 1)

		General.TalentTreeReset("race")
		General.race_number = 5
		General.message_spawn("Center", "Вы модифицировали своё тело!")
		General.save_save()
	elif index == "29" and General.techic_number == 6 and General.cyborg_arms == 2:
		General.remove_item(int(index), 1, 1)
		
		
						
		General.race_number = 5
		
		

		General.message_spawn("Center", "Вы окончательно модифицировали своё тело!")
		General.TalentTreeReset("race")
		General.save_save()
	elif index == "8" and General.techic_number == 6 and General.cyborg_arms < 2:
		General.remove_item(int(index), 1, 1)
		General.cyborg_arms += 1
		General.message_spawn("Center", "Вы слились с рукой святого трупа для получение кибернетических рук")
		$ITEM_ACTIVATE.play("Arrow")
		General.save_save()
	elif index == "17" and General.stand_number == 1 and General.twoh_complete_quest["blood"] >= 100 and General.twoh_complete_quest["arrow"] == true and General.twoh_complete_quest["jesus"] == true and General.twoh_complete_quest["eye"] < 2:
		General.remove_item(int(index), 1, 1)
		General.twoh_complete_quest["eye"] += 1
		General.message_spawn("Center", "Вы слились с глазом святого трупа")
		$ITEM_ACTIVATE.play("Arrow")
		General.save_save()
	elif index == "8" and General.stand_number == 1 and General.twoh_complete_quest["blood"] >= 100 and General.twoh_complete_quest["arrow"] == true and General.twoh_complete_quest["jesus"] == true and General.twoh_complete_quest["eye"] == 2 and General.twoh_complete_quest["arms"] < 2:
		General.remove_item(int(index), 1, 1)
		General.twoh_complete_quest["arms"] += 1
		General.message_spawn("Center", "Вы слились с руокй святого трупа")
		$ITEM_ACTIVATE.play("Arrow")
		General.save_save()
	elif index == "10" and General.stand_number == 1 and General.twoh_complete_quest["blood"] >= 100 and General.twoh_complete_quest["arrow"] == true and General.twoh_complete_quest["jesus"] == true and General.twoh_complete_quest["eye"] == 2 and General.twoh_complete_quest["arms"] == 2 and General.twoh_complete_quest["rib"] == false:
		General.remove_item(int(index), 1, 1)
		General.twoh_complete_quest["rib"] = true
		General.message_spawn("Center", "Вы слились с ребром святого трупа")
		$ITEM_ACTIVATE.play("Arrow")
		General.save_save()
	elif index == "21" and General.stand_number == 20:
		General.remove_item(int(index), 1, 1)
		General.message_spawn("Center", "Вы слились с зелёным ребёнком")
		$ITEM_ACTIVATE.play("Arrow")
		General.stand_number = 22
		General.save_save()
	elif index == "23" and General.stand_number == 22:
		General.remove_item(int(index), 1, 1)
		$"../../GUI/JotaroRemembers/AnimationPlayer".play("Go")
		yield(get_tree().create_timer(1.5), "timeout")
		General.add_quest("", 11.3, "", [], [], "", "", "", "", false, "", "", "", "")


		General.save_save()
	elif index == "15" and General.stand_number == 1 and General.twoh_complete_quest["blood"] >= 100 and General.twoh_complete_quest["arrow"] == true and General.twoh_complete_quest["jesus"] == true and General.twoh_complete_quest["eye"] == 2 and General.twoh_complete_quest["arms"] == 2 and General.twoh_complete_quest["rib"] == true and General.twoh_complete_quest["pelvis"] == false:
		General.remove_item(int(index), 1, 1)
		General.twoh_complete_quest["pelvis"] = true
		General.message_spawn("Center", "Вы слились с тазом свявтого трупа")
		$ITEM_ACTIVATE.play("Arrow")
		General.save_save()
	elif index == "20" and General.stand_number == 1 and General.twoh_complete_quest["blood"] >= 100 and General.twoh_complete_quest["arrow"] == true and General.twoh_complete_quest["jesus"] == true and General.twoh_complete_quest["eye"] == 2 and General.twoh_complete_quest["arms"] == 2 and General.twoh_complete_quest["rib"] == true and General.twoh_complete_quest["pelvis"] == true and General.twoh_complete_quest["bone"] == false:
		General.remove_item(int(index), 1, 1)
		General.stand_number = 16
		General.AchievementGive(26)
		
		General.twoh_complete_quest = null
		General.message_spawn("Center", "Вы достигли рая......")
		$ITEM_ACTIVATE.play("Arrow")
		General.save_save()
	elif (index == "17" or index == "8" or index == "10" or index == "15") and General.stand_index == "None" and General.stand_number == 0 and (General.techic_number == 2 or General.techic_number == 1):
		General.item_in_arm = "0"
		General.remove_item(int(index), 1, 1)
		random_stand_chance = random.randf()
		General.event_coins += 2
		if General.search_id(2.05) != - 1 or General.complete_quests.find(2.05) != - 1:
			General.full_quest_delete(2.05)
		if General.search_id(2) != - 1 or General.complete_quests.find(2) != - 1:
			General.full_quest_delete(2)
		if random_stand_chance > 0 and random_stand_chance < 0.2:
			General.stand_number = 4
			General.save_save()
		elif random_stand_chance > 0.2 and random_stand_chance < 1:
			General.message_spawn("Center", "Святой труп не признал вас")
	elif (index == "17" or index == "8" or index == "10" or index == "15") and General.stand_index == "None" and General.stand_number == 0:
		General.item_in_arm = "0"
		General.remove_item(int(index), 1, 1)
		random_stand_chance = random.randf()
		if random_stand_chance > 0 and random_stand_chance < 0.1:
			General.stand_number = 25
			General.message_spawn("Center", "Святой труп одарил вас силой")
			General.save_save()
		elif random_stand_chance > 0.1 and random_stand_chance < 1:
			General.message_spawn("Center", "Святой труп не признал вас")
	elif (index == "8" or index == "10" or index == "15") and General.stand_index == "D4C" and General.stand_number == 25:
		General.item_in_arm = "0"
		General.remove_item(int(index), 1, 1)
		random_stand_chance = random.randf()
		if random_stand_chance > 0 and random_stand_chance < 0.1:
			General.message_spawn("Center", "D4c получил силу телепортации из святого трупа")
			General.teleport_charges += 1
			General.save_save()
		elif random_stand_chance > 0.1 and random_stand_chance < 1:
			General.message_spawn("Center", "D4с не смог получить силу телепортации из святого трупа")
	elif index == "2" and General.stand_index != "None" and General.stand_number != 0 and (anim_stand.current_animation.find("Idle") != - 1 or anim_stand.current_animation.find("Move") != - 1):
		General.catscene_activated = true
		General.jesus_dialog_complete = false
		General.item_in_arm = "0"
		General.event_coins += 1
		if General.stand_number == 4:
			if General.search_id(2.2) != - 1 or General.complete_quests.find(2.2) != - 1:
				General.full_quest_delete(2.2)
				General.full_quest_delete(2.6)
			if General.search_id(2.1) != - 1 or General.complete_quests.find(2.1) != - 1:
				General.full_quest_delete(2.1)
				General.full_quest_delete(2.6)
			if General.search_id(2) != - 1 or General.complete_quests.find(2) != - 1:
				General.full_quest_delete(2)
				General.full_quest_delete(2.6)
			if General.search_id(2.05) != - 1 or General.complete_quests.find(2.05) != - 1:
				General.full_quest_delete(2.05)
				General.full_quest_delete(2.6)
		if General.stand_number == 5:
			if General.search_id(2.2) != - 1 or General.complete_quests.find(2.2) != - 1:
				General.full_quest_delete(2.2)
			if General.search_id(2.1) != - 1 or General.complete_quests.find(2.1) != - 1:
				General.full_quest_delete(2.1)
			if General.search_id(2) != - 1 or General.complete_quests.find(2) != - 1:
				General.full_quest_delete(2)
			if General.search_id(2.05) != - 1 or General.complete_quests.find(2.05) != - 1:
				General.full_quest_delete(2.05)
		if General.stand_number == 9:
			if General.search_id(2.2) != - 1 or General.complete_quests.find(2.2) != - 1:
				General.full_quest_delete(2.2)
			if General.search_id(2.1) != - 1 or General.complete_quests.find(2.1) != - 1:
				General.full_quest_delete(2.1)
			if General.search_id(2) != - 1 or General.complete_quests.find(2) != - 1:
				General.full_quest_delete(2)
			if General.search_id(2.05) != - 1 or General.complete_quests.find(2.05) != - 1:
				General.full_quest_delete(2.05)
		if General.stand_number == 11:
			if General.search_id(2.2) != - 1 or General.complete_quests.find(2.2) != - 1:
				General.full_quest_delete(2.2)
			if General.search_id(2.1) != - 1 or General.complete_quests.find(2.1) != - 1:
				General.full_quest_delete(2.1)
			if General.search_id(2) != - 1 or General.complete_quests.find(2) != - 1:
				General.full_quest_delete(2)
			if General.search_id(2.05) != - 1 or General.complete_quests.find(2.05) != - 1:
				General.full_quest_delete(2.05)
		
		General.remove_item(int(index), 1, 1)
		General.stand_number = 0
		General.AchievementGive(33)
		$ITEM_ACTIVATE.play("Disc")
		if anim_stand.current_animation.find("Show") != - 1 or anim_stand.current_animation.find("Idle") != - 1 or anim_stand.current_animation.find("Move") != - 1:
			stand_activate_activated = true
			anim_stand.play("Hiden" + General.stand_direction_set)
			$AuraAnim.play("Hide")
		General.save_save()
		yield(get_tree().create_timer(1.5), "timeout")
		General.catscene_activated = false
	elif index == "10" and General.stand_index == "TuskAct1" and General.stand_number == 4 and (anim_stand.current_animation.find("Idle") != - 1 or anim_stand.current_animation.find("Move") != - 1) and General.complete_quests.find(2.1) != - 1:
		General.item_in_arm = "0"
		General.remove_item(int(index), 1, 1)
		General.stand_number = 5
		General.stand_activated = false
		General.event_coins += 3
		stand_activate()
		if General.search_id(2.1) != - 1 or General.complete_quests.find(2.1) != - 1:
			General.full_quest_delete(2.1)
		if General.search_id(2.05) != - 1 or General.complete_quests.find(2.05) != - 1:
			General.full_quest_delete(2.05)
		if General.search_id(2) != - 1 or General.complete_quests.find(2) != - 1:
			General.full_quest_delete(2)
		General.save_save()
	elif index == "12" and General.search_id(3.2) != - 1:
		var random_index = random.randi_range(0, random_spin_timer.size() - 1)
		var random_value = random_spin_timer[random_index]
		if General.mini_game_second_number == 0:
			General.mini_game_first_number = random_value
			General.mini_game_second_number = General.mini_game_first_number + 0.25
		if attemp_lesson_spin_count < 4:
			if General.timer_spin.is_stopped():
				General.mini_game_activate = true
				General.message_spawn("Center", "Жмите на кнопку активации, когда стрелка находится в зеленой зоне.")
				if General.timer_spin.is_connected("timeout", self, "false_lesson_timer_end"):
					General.timer_spin.disconnect("timeout", self, "false_lesson_timer_end")
				General.timer_spin.connect("timeout", self, "false_lesson_timer_end")
				General.timer_spin.wait_time = 1
				General.timer_spin.one_shot = true
				if General.timer_spin.get_parent() != self:
					add_child(General.timer_spin)
				General.timer_spin.start()
				General.signal_reset_spin_bar_lesson = true
			else:
				General.mini_game_activate = true
				attemp_lesson_spin_count += 1
				if 1 - General.timer_spin.time_left >= General.mini_game_first_number and 1 - General.timer_spin.time_left < General.mini_game_second_number:
					false_spin_count += 1
					General.timer_spin.start()
					General.signal_reset_spin_bar_lesson = true
				else:
					General.mini_game_activate = false
					General.timer_spin.stop()
					remove_child(General.timer_spin)
					attemp_lesson_spin_count = 0
					General.mini_game_first_number = 0
					General.mini_game_second_number = 0
		else:
			General.mini_game_activate = false
			General.timer_spin.stop()
			attemp_lesson_spin_count = 0
			if false_spin_count == 4:
				General.remove_item(12, 1, 1)
				General.add_item(12, 1, 1)
			General.mini_game_first_number = 0
			General.mini_game_second_number = 0
			false_spin_count = 0
			General.save_save()
	elif index == "14" and General.search_id(3.3) != - 1:
		var random_index = random.randi_range(0, random_spin_timer.size() - 1)
		var random_value = random_spin_timer[random_index]
		if General.mini_game_second_number == 0:
			General.mini_game_first_number = random_value
			General.mini_game_second_number = General.mini_game_first_number + 0.15
		if attemp_lesson_spin_count < 4:
			if General.timer_spin.is_stopped():
				General.mini_game_activate = true
				if General.timer_spin.is_connected("timeout", self, "false_lesson_timer_end"):
					General.timer_spin.disconnect("timeout", self, "false_lesson_timer_end")
				General.timer_spin.connect("timeout", self, "false_lesson_timer_end")
				General.timer_spin.wait_time = 1
				General.timer_spin.one_shot = true
				if General.timer_spin.get_parent() != self:
					add_child(General.timer_spin)
				General.timer_spin.start()
				General.signal_reset_spin_bar_lesson = true
			else:
				General.mini_game_activate = true
				attemp_lesson_spin_count += 1
				if 1 - General.timer_spin.time_left >= General.mini_game_first_number and 1 - General.timer_spin.time_left < General.mini_game_second_number:
					true_spin_count += 1
					General.timer_spin.start()
					General.signal_reset_spin_bar_lesson = true
				else:
					General.mini_game_activate = false
					General.timer_spin.stop()
					remove_child(General.timer_spin)
					General.mini_game_first_number = 0
					General.mini_game_second_number = 0
					attemp_lesson_spin_count = 0
		else:
			General.mini_game_activate = false
			General.timer_spin.stop()
			attemp_lesson_spin_count = 0
			if true_spin_count == 4:
				var vfx = vfx_spin_up.instance()
				if General.player_on_ysort_area == false:
					get_parent().get_parent().add_child(vfx)
					vfx.z_index = 3
				else:
					get_parent().add_child(vfx)
					vfx.z_index = 1
				General.message_spawn("Center", "Вы достойны для спина... для обретения спина завершите последний квест")
				vfx.position = Vector2(global_position.x, global_position.y - 20)
				vfx.one_shot = true
				vfx.emitting = true
				General.remove_item(14, 1, 1)
				General.mini_true_game_complete = true
			General.mini_game_first_number = 0
			General.mini_game_second_number = 0
			true_spin_count = 0
			General.save_save()
	elif index == "12" and General.search_id(3.2) == - 1 and not General.message_activate:
		General.message_spawn("Center", "В данный момент вы не можете активировать этот предмет. Поговорите с тем, кто вам его дал")
		General.message_activate = true
	elif index == "14" and General.search_id(3.3) == - 1 and not General.message_activate:
		General.message_spawn("Center", "В данный момент вы не можете активировать этот предмет. Поговорите с тем, кто вам его дал")
		General.message_activate = true
	elif index == "15" and General.stand_index == "TuskAct2" and General.stand_number == 5 and (anim_stand.current_animation.find("Idle") != - 1 or anim_stand.current_animation.find("Move") != - 1) and General.complete_quests.find(2.2) != - 1:
		General.item_in_arm = "0"
		General.remove_item(int(index), 1, 1)
		General.stand_number = 9
		General.stand_activated = false
		stand_activate()
		if General.search_id(2.2) != - 1 or General.complete_quests.find(2.2) != - 1:
			General.full_quest_delete(2.2)
		if General.search_id(2.1) != - 1 or General.complete_quests.find(2.1) != - 1:
			General.full_quest_delete(2.1)
		if General.search_id(2.05) != - 1 or General.complete_quests.find(2.05) != - 1:
			General.full_quest_delete(2.05)
		if General.search_id(2) != - 1 or General.complete_quests.find(2) != - 1:
			General.full_quest_delete(2)
		General.save_save()
func false_lesson_timer_end():
	remove_child(General.timer_spin)
	false_spin_count = 0
	attemp_lesson_spin_count = 0
	true_spin_count = 0
	General.mini_game_first_number = 0
	General.mini_game_second_number = 0

func movement(delta):
	if General.barrage_activate or (General.dialog_activate == false and General.is_invent_show == false and General.quest_panel_activate == false and General.mini_game_activate == false and General.catscene_activated == false and General.player_block_all == false and General.player_attack_activate == false and General.blocked == false and General.attacked == false):
		var speedDa = 1.0
		var AnimMove = true
		if General.barrage_activate:
			speedDa = 0.2
		elif anim_player.current_animation == "SpinCast":
			speedDa = 0.2
			AnimMove = false
		speedDa *= General.Stats["MoveSpeed"]
		if General.velocity_player != Vector2.ZERO:
			if General.velocity_player.x < 0 and General.player_direct != "left":
				General.player_direct = "left"
				scale.x *= - 1
			elif General.velocity_player.x > 0 and General.player_direct != "right":
				General.player_direct = "right"
				scale.x *= - 1
			if AnimMove: anim_player.play("Move" + is_item_in_arm)
			if get_tree().current_scene.name.find("Arena") == - 1:
				move_and_slide(General.velocity_player.normalized() * speedDa * speed * delta * General.run_scale)
			else:
				move_and_slide(General.velocity_player.normalized() * speedDa * speed * delta)
		else:
			if General.bubble_go_beyound_start_activate == false:
				if AnimMove: anim_player.play("Idle" + is_item_in_arm)
			General.velocity_player = Vector2(0, 0)
			if General.player_direct == "left":
				General.direct = "Left"
			else:
				General.direct = "Right"

func stand_activate():
	print("ПРИЗЫВАЕМ СТЕНДО ПАУВЕР " + str(stand_activate_activated) + ", anim = " + str(anim_stand.current_animation))
	if General.stand_index != "None" and anim_stand.current_animation.find("Hiden") == - 1:
		if General.stand_activated == false and General.player_attack_activate == false and General.barrage_activate == false:
			stand_activate_activated = true
			stand_sprite.show()
			var stand_particles_create = stand_particles.instance()
			if General.player_on_ysort_area == false:
				get_parent().get_parent().add_child(stand_particles_create)
				stand_particles_create.z_index = 3
			else:
				get_parent().add_child(stand_particles_create)
				stand_particles_create.z_index = 1
			stand_particles_create.emitting = true
			stand_particles_create.one_shot = true
			stand_particles_create.position = Vector2(global_position.x, global_position.y - 60)
			anim_stand.play("Show" + General.stand_direction_set)
			anim_stand.seek(0)
			$AuraAnim.play("Show")
			General.stand_activated = true
			match General.stand_number:
				20: SoundPlay("res://Music/WSsummon.mp3")
				22: SoundPlay("res://Music/C_Moon_Summon.mp3", {"Volume_db": 15})
				23: SoundPlay("res://Music/MIHsummon.mp3")
				24:
					SoundPlay("res://Music/GERsummon.mp3")
					SoundPlay("res://Music/StandSummonEffect.mp3", {"Volume_db": 5})
				25:
					SoundPlay("res://Music/D4Csummon.mp3")
					SoundPlay("res://Music/StandSummonEffect.mp3", {"Volume_db": 5})
				26:
					SoundPlay("res://Music/WoU_Summon.mp3")
					SoundPlay("res://Music/StandSummonEffect.mp3", {"Volume_db": 5})
				_:
					$STANDSUMMON.play(General.stand_index + "StandSummon")
		elif General.stand_activated and General.player_attack_activate == false and General.barrage_activate == false:
			stand_activate_activated = true
			anim_stand.play("Hiden" + General.stand_direction_set)
			$AuraAnim.play("Hide")
			anim_stand.seek(0)
		print(anim_stand.current_animation)
func _on_StandAnimation_animation_finished(anim_name):

	if anim_name.find("Show") != - 1:
		if General.stand_index != "EhosAct0":
			anim_stand.play(General.stand_direction_set + "Idle")
		else:
			if General.velocity_player == Vector2.ZERO:
				anim_stand.play(General.stand_direction_set + "Idle")
			else:
				anim_stand.play(General.stand_direction_set + "Move")
		stand_activate_activated = false
		General.stand_activated = true
	elif anim_name.find("_Back") != - 1:
		if General.stand_index != "EhosAct0":
			anim_stand.play(General.stand_direction_set + "Idle")
		else:
			if General.velocity_player == Vector2.ZERO:
				anim_stand.play(General.stand_direction_set + "Idle")
			else:
				anim_stand.play(General.stand_direction_set + "Move")
		General.player_attack_activate = false
		General.dostup_combo = true
	elif anim_name.find("Hiden") != - 1:
		stand_sprite.hide()
		stand_activate_activated = false
		General.stand_activated = false
	elif anim_name.find("_Up") != - 1 or anim_name.find("_Mid") != - 1:
		if anim_name.find("StandDefaultAttack") != - 1:
			anim_stand.play("Hit")

		elif anim_name.find("StandSecondDopAttack") != - 1 and General.stand_number != 3 and General.stand_number != 2 and General.stand_number != 16:
			anim_stand.play(General.stand_index + "StandSecondDopAttack_Back")
			if General.stand_number == 8:
				var enemy = get_node("/root/" + get_tree().current_scene.name + "/YSorting/Enemy")
				connect("chop_end", enemy, "chop_end")
				emit_signal("chop_end")
				disconnect("chop_end", enemy, "chop_end")
		elif anim_name.find("StandBigAttack") != - 1:
			anim_stand.play(General.stand_index + "StandBigAttack_Back")
		
		elif anim_name.find("StandThreeDopAttack") != - 1 and General.stand_number != 1 and General.stand_number != 10 and General.stand_number != 6 and General.stand_number != 18 and General.stand_number != 19:
			anim_stand.play(General.stand_index + "StandThreeDopAttack_Back")
		
		elif anim_name.find("StandSecondDopAttack") != - 1 and (General.stand_number == 3 or General.stand_number == 2 or General.stand_number == 16):
			anim_stand.play(General.stand_index + "StandSecondDopAttack_Mid")
		
		elif anim_name.find("StandThreeDopAttack") != - 1 and (General.stand_number == 1 or General.stand_number == 10 or General.stand_number == 6 or (General.stand_number != 18 or General.stand_number != 19)):
			anim_stand.play(General.stand_index + "StandThreeDopAttack_Mid")
			print("f")
	if anim_name.find("Show") == - 1:
		if not (General.stand_number in [13, 7]):
			MoveAnimStand.play("ToBack")
		else:
			anim_stand.play(General.stand_direction_set + "Idle")
			General.player_attack_activate = false
			General.dostup_combo = true
		$YSort / Stand / Stand_Texture.frame = 0
	for i in $YSort / Stand / StandArea.get_groups():
		$YSort / Stand / StandArea.remove_from_group(i)

func stand_attack_anim(anim_name):
	if General.dostup_combo and stand_activate_activated == false:
		if MoveAnimStand.current_animation.find("Front") != - 1:
			anim_stand.play(anim_name)
			if General.stand_number != 13:
				MoveAnimStand.stop()
				MoveAnimStand.play("Mid")
			if anim_name == "Hit":
				General.default_attack_count += 1
		elif MoveAnimStand.current_animation.find("Mid") != - 1:
			anim_stand.stop()
			if General.stand_number != 13:
				MoveAnimStand.stop()
				MoveAnimStand.play("Mid")
			anim_stand.play(anim_name)
			if anim_name == "Hit":
				General.default_attack_count += 1
		else:
			if anim_stand.current_animation.find("Idle") == - 1 and anim_stand.current_animation.find("Move") == - 1:
				pass
			if General.stand_number != 13:
				MoveAnimStand.play("ToFront")
				MoveAnimStand.seek(0)
			anim_stand.play(anim_name)
			anim_stand.seek(0)
			if anim_name == "Hit":
				General.default_attack_count += 1
			if anim_name == "Idle":
				anim_player.play("SpinDestroy")
				yield(get_tree().create_timer(4.6), "timeout")
				yield(anim_stand, "animation_finished")
		General.player_attack_activate = true
		General.dostup_combo = false
		if anim_name == "StandDefaultAttack" and General.stand_number != 14:
			$ATTACK_SOUND.play("EPMTYPUNCH")
		if anim_name == "StandDefaultAttack" and General.stand_number == 14:
			$ATTACK_SOUND.play("ShadowTWAttack")
		position_first = global_position
func barrage_start(anim_name):
	if General.player_attack_activate != true:
		anim_stand.play(General.stand_index + anim_name + "_Up")
	General.player_attack_activate = true
	position_first = global_position

func move_stand_anim():
	if General.player_attack_activate == false and stand_activate_activated == false and General.stand_activated and General.dashed == false and General.attacked == false:
		if General.stand_index != "EhosAct0":
			anim_stand.play(General.stand_direction_set + "Idle")
		else:
			if General.velocity_player != Vector2.ZERO:
				anim_stand.play(General.stand_direction_set + "Move")
				yield(anim_stand, "animation_finished")
				anim_stand.play(General.stand_direction_set + "Move")
			else:
				yield(anim_stand, "animation_finished")
				anim_stand.play(General.stand_direction_set + "Idle")

func stand_animation():

	if anim_stand.current_animation.find("Idle") != - 1 or anim_stand.current_animation.find("Show") != - 1 or anim_stand.current_animation.find("Hiden") != - 1:
		if ("NoArmor" in addition) == false:
			stand_sprite.texture = load("res://Textures/Stands/" + General.stand_index + ".png")
		else:
			stand_sprite.texture = load("res://Textures/Stands/SCRetroNoArmor.png")
		if stand_sprite.texture:
			if ("NoArmor" in addition):
				stand_sprite.hframes = stand_sprite.texture.get_width() / 150
				stand_sprite.vframes = stand_sprite.texture.get_height() / 100
			
			elif stand_sprite.texture.get_width() == 800 or General.stand_number == 13:
				
				stand_sprite.hframes = stand_sprite.texture.get_width() / 200
				stand_sprite.vframes = stand_sprite.texture.get_height() / 200
			elif stand_sprite.texture.get_width() > 1000:
				
				stand_sprite.hframes = stand_sprite.texture.get_width() / 330
				stand_sprite.vframes = stand_sprite.texture.get_height() / 330
			elif stand_sprite.texture.get_width() < 800:
				stand_sprite.hframes = 1
				stand_sprite.vframes = 1
		if General.stand_index == "TheWorld":
			stand_sprite.frame = 0
		elif General.stand_index == "StarPlatinum":
			stand_sprite.frame = 1
		elif General.stand_index == "TuskAct1":
			stand_sprite.frame = 2
		elif General.stand_index == "GoldExp":
			stand_sprite.frame = 3
		elif General.stand_index == "TuskAct2":
			stand_sprite.frame = 4
		elif General.stand_index == "EhosAct1":
			stand_sprite.frame = 5
		elif General.stand_index == "EhosAct0":
			stand_sprite.frame = 8
		elif General.stand_index == "KingCrimson":
			stand_sprite.frame = 9
		elif General.stand_index == "TuskAct3":
			stand_sprite.frame = 31
		elif General.stand_index == "Soft&Wet":
			stand_sprite.frame = 32
		elif General.stand_index == "TuskAct4":
			stand_sprite.frame = 60
		elif General.stand_index == "HzStand":
			stand_sprite.frame = 61
		elif General.stand_index == "KKDopio":
			stand_sprite.frame = 62
		elif General.stand_index == "ShadowTW":
			stand_sprite.frame = 65
		elif General.stand_index == "TWGH":
			stand_sprite.frame = 66
		elif General.stand_index == "TWOH":
			stand_sprite.frame = 67
		elif General.stand_index == "GER":
			stand_sprite.frame = 72
		elif General.stand_index == "SCRetro":
			stand_sprite.frame = 80
		elif General.stand_index == "SCRetroW":
			stand_sprite.frame = 89
		elif General.stand_index == "WhiteSnake":
			stand_sprite.frame = 98
		elif General.stand_index == "BallBreaker":
			stand_sprite.frame = 99
		stand_sprite.frame = 0
	if General.stand_activated == false:
		stand_sprite.hide()


func _on_Area2D_area_entered(area):
	if area.is_in_group("YSortGroup"):
		General.player_on_ysort_area = true

func _on_Area2D_area_exited(area):
	if area.is_in_group("YSortGroup"):
		General.player_on_ysort_area = false

func _on_ItemBox_area_entered(area):

	if area.is_in_group("Jotaro"): General.collision_npc = Vector2(true, 1)
	elif area.is_in_group("Johny"): General.collision_npc = Vector2(true, 2)
	elif area.is_in_group("Gyro"): General.collision_npc = Vector2(true, 3)
	elif area.is_in_group("Pucci"): General.collision_npc = Vector2(true, 4)
	elif area.is_in_group("Jesus"): General.collision_npc = Vector2(true, 5)
	elif area.is_in_group("Spidwagon"): General.collision_npc = Vector2(true, 6)
	elif area.is_in_group("Valentine"): General.collision_npc = Vector2(true, 7)
	elif area.is_in_group("Shtroiham"): General.collision_npc = Vector2(true, 8)
	elif area.is_in_group("Polnaref"): General.collision_npc = Vector2(true, 9)
	elif area.is_in_group("spidwagoon"): General.collision_npc = Vector2(true, 10)
	elif area.is_in_group("DefaultEnemy"): General.collision_npc = Vector2(true, - 1)
	elif area.is_in_group("BullingEnemy"): General.collision_npc = Vector2(true, - 1.01)
	elif area.is_in_group("KarsEnemy"): General.collision_npc = Vector2(true, - 1.02)
	elif area.is_in_group("NPC"): General.collision_npc = Vector2(true, area.get_parent().NPC_Index)

	elif area.is_in_group("Cafe"): General.collision_npc = Vector2(true, - 2)
	elif area.is_in_group("Rest"): General.collision_npc = Vector2(true, - 4.44)
	elif area.is_in_group("DoorExit"): General.collision_npc = Vector2(true, - 4.4)
	elif area.is_in_group("House100k"): General.collision_npc = Vector2(true, - 3)
	elif area.is_in_group("PODVAL"):
		General.collision_npc = Vector2(true, - 3.1)
		area.get_node("../Text").visible = true
	elif area.is_in_group("Centrifuges"):
		if General.ItemCount(40) >= 3 and General.item_in_arm == "41":
			General.collision_npc = Vector2(true, - 3.11)
			area.get_node("../Text").visible = true
			area.get_node("../Text").text = "начать процесс обогащения?\n\\/"
	elif area.is_in_group("Craft_0"):
		if General.ItemCount(43) >= 5 and General.item_in_arm == "44":
			General.collision_npc = Vector2(true, - 3.12)
			area.get_node("../Text").visible = true
	elif area.is_in_group("Craft_1"):
		if General.ItemCount(42) >= 1 and General.ItemCount(44) >= 2 and General.item_in_arm == "45":
			General.collision_npc = Vector2(true, - 3.13)
			area.get_node("../Text").visible = true
	elif area.is_in_group("TreeMiniGame"): General.tree_mini_game_collision = true
	elif area.is_in_group("collect_grass"): General.grass_around = true
	elif area.is_in_group("TrashLoot"): General.Trash_obtained = true
	elif area.is_in_group("buy"): General.buy_garden = true

	elif area.is_in_group("Knife"):
		var enemy = get_node("/root/" + get_tree().current_scene.name + "/YSorting/Enemy")
		if General.time_stop == false and General.time_erase == false:
			if General.epitafia_enabled == false: enemy.player_damage(3, 65, false)
			else: enemy.epitafia_end()
			var da = preload("res://Scenes/Particles.tscn").instance()
			add_child(da)
			da.Play("Blood")
			da.global_position = Vector2(global_position.x, area.global_position.y)
			da.z_index = 10
			
	elif area.is_in_group("BulletEnemy"):
		var enemy = get_node("/root/" + get_tree().current_scene.name + "/YSorting/Enemy")
		if General.time_stop == false and General.time_erase == false:
			if General.epitafia_enabled == false: enemy.player_damage(9, 65, false, {"Sound": "res://Music/PunchStand.mp3"})
			else: enemy.epitafia_end()
			var da = preload("res://Scenes/Particles.tscn").instance()
			add_child(da)
			da.Play("Blood")
			da.global_position = Vector2(global_position.x, area.global_position.y)
			da.z_index = 10
	elif area.is_in_group("EnemyBall"):
		var enemy = get_node("/root/" + get_tree().current_scene.name + "/YSorting/Enemy")
		if General.time_stop == false and General.time_erase == false:
			CameraShake(0.07 * ((50) / 4.0), 10, 70)
			if General.epitafia_enabled == false: enemy.player_damage(2, 65, false, {"Sound": "res://Music/PunchStand.mp3"})
			else: enemy.epitafia_end()
			var da = preload("res://Scenes/Particles.tscn").instance()
			add_child(da)
			da.Play("Blood")
			da.global_position = Vector2(global_position.x, area.global_position.y)
			da.z_index = 10
			

			
	elif area.is_in_group("Attack_0"):
		General.PlayerDamage(20)
	elif area.is_in_group("Attack_1"):
		General.PlayerDamage(20)

	elif area.is_in_group("CarsWave"):
		var enemy = get_node("/root/" + get_tree().current_scene.name + "/YSorting/Enemy")
		if General.time_stop == false and General.time_erase == false:
			CameraShake(0.07 * ((50) / 4.0), 10, 70)
			if General.epitafia_enabled == false: enemy.player_damage(2, 65, false, {"Sound": "res://Music/PunchStand.mp3"})
			else: enemy.epitafia_end()
			var da = preload("res://Scenes/Particles.tscn").instance()
			add_child(da)
			da.Play("Blood")
			da.global_position = Vector2(global_position.x, area.global_position.y)
			da.z_index = 10
			



func _on_ItemBox_area_exited(area):
	if area.is_in_group("Jotaro"):
		General.collision_npc = Vector2(false, 0)
	elif area.is_in_group("Johny"):
		General.collision_npc = Vector2(false, 0)
	elif area.is_in_group("Gyro"):
		General.collision_npc = Vector2(false, 0)
	elif area.is_in_group("Pucci"):
		General.collision_npc = Vector2(false, 0)
	elif area.is_in_group("Jesus"):
		General.collision_npc = Vector2(false, 0)
	elif area.is_in_group("Spidwagon"):
		General.collision_npc = Vector2(false, 0)
	elif area.is_in_group("Valentine"):
		General.collision_npc = Vector2(false, 0)
	elif area.is_in_group("Shtroiham"):
		General.collision_npc = Vector2(false, 0)
	elif area.is_in_group("Polnaref"):
		General.collision_npc = Vector2(false, 0)
	elif area.is_in_group("spidwagoon"):
		General.collision_npc = Vector2(false, 0)
	elif area.is_in_group("DefaultEnemy"):
		General.collision_npc = Vector2(false, 0)
	elif area.is_in_group("BullingEnemy"):
		General.collision_npc = Vector2(false, 0)
	elif area.is_in_group("KarsEnemy"):
		General.collision_npc = Vector2(false, 0)
	elif area.is_in_group("Cafe") or area.is_in_group("Rest") or area.is_in_group("Door"):
		General.collision_npc = Vector2(false, 0)
	elif area.is_in_group("House100k"):
		General.collision_npc = Vector2(false, 0)
	elif area.is_in_group("DoorExit"):
		General.collision_npc = Vector2(false, 0)
	elif area.is_in_group("NPC"):
		General.collision_npc = Vector2(false, 0)
	elif area.is_in_group("TreeMiniGame"):
		General.tree_mini_game_collision = false
	elif area.is_in_group("collect_grass"):
		General.grass_around = false
	elif area.is_in_group("TrashLoot"):
		General.Trash_obtained = false
	elif area.is_in_group("buy"):
		General.buy_garden = false
	elif area.is_in_group("PODVAL"):
		General.collision_npc = Vector2(false, 0)
		area.get_node("../Text").visible = false

	elif area.is_in_group("Centrifuges"):
		General.collision_npc = Vector2(false, 0)
		area.get_node("../Text").visible = false

	elif area.is_in_group("Craft_0"):
		General.collision_npc = Vector2(false, 0)
		area.get_node("../Text").visible = false
	elif area.is_in_group("Craft_1"):
		General.collision_npc = Vector2(false, 0)
		area.get_node("../Text").visible = false
func attack_bullet(attack_type):
	if (General.stand_index == "TuskAct1" or General.stand_index == "TuskAct2" or General.stand_index == "TuskAct3" or General.stand_index == "TuskAct4") and attack_type == 1:
		if General.nail_count.find(1) != - 1:
			General.nail_timer_start()
			for i in range(General.nail_count.size()):
				if General.nail_count[i] == 1:
					General.nail_count[i] = 0
					break
			var bullet_create = bullet_spawn.instance()
			bullet_create.is_dop_attack_second = false
			bullet_create.is_dop_attack_three = false
			bullet_create.bubble = false
			bullet_create.is_attack_strength = false
			var vfx_nail_create = vfx_nail_tusk_spawn.instance()
			if General.player_on_ysort_area == false:
				get_parent().get_parent().add_child(bullet_create)
				get_parent().get_parent().add_child(vfx_nail_create)
				vfx_nail_create.z_index = 0
				bullet_create.z_index = 0
			else:
				get_parent().add_child(bullet_create)
				get_parent().add_child(vfx_nail_create)
				vfx_nail_create.z_index = 0
				bullet_create.z_index = 0
			bullet_create.position = $TuskBulletCreate.global_position
			vfx_nail_create.position = $TuskBulletCreate.global_position
			vfx_nail_create.emitting = true
			vfx_nail_create.one_shot = true
			if General.player_direct == "left":
				bullet_create.velocity = Vector2( - 1, 0)
				vfx_nail_create.scale.x = - 1
			else:
				bullet_create.velocity = Vector2(1, 0)
				vfx_nail_create.scale.x = 1
		else:
			General.message_spawn("Center", "У вас недостаточно ногтей")
	if (General.stand_index == "EhosAct1" or General.stand_index == "TheWorld" or General.stand_index == "MIH" or General.stand_index == "ShadowTW" or General.stand_index == "TWOH" or General.stand_index == "SCRetro" or General.stand_index == "SCRetroW" or General.stand_index == "HeirophantGreen") and attack_type == 1:
		var bullet_create = bullet_spawn.instance()
		bullet_create.is_dop_attack_second = false
		bullet_create.is_attack_strength = false
		bullet_create.is_dop_attack_three = false
		bullet_create.bubble = false
		if General.player_on_ysort_area == false:
			get_parent().get_parent().add_child(bullet_create)
			bullet_create.z_index = 0
		else:
			get_parent().add_child(bullet_create)
			bullet_create.z_index = 0
		bullet_create.position = $TuskBulletCreate.global_position
		if General.player_direct == "left":
			bullet_create.velocity = Vector2( - 1, 0)
		else:
			bullet_create.velocity = Vector2(1, 0)
	if General.stand_index == "TuskAct2" and attack_type == 2:
		if General.nail_count.find(1) != - 1:
			General.nail_timer_start()
			for i in range(General.nail_count.size()):
				if General.nail_count[i] == 1:
					General.nail_count[i] = 0
					break
			$YSort / Animations.play("TuskAct2HoleAttack")
			var blckhole = black_hole_bullet.instance()
			blckhole.global_position = $TuskHoleCreate.global_position
			get_parent().add_child(blckhole)
		else:
			General.message_spawn("Center", "У вас недостаточно ногтей")
	if General.stand_index == "EhosAct1" and attack_type == 2:
		var bullet_create = bullet_spawn.instance()
		bullet_create.is_dop_attack_second = true
		bullet_create.is_attack_strength = false
		bullet_create.is_dop_attack_three = false
		bullet_create.bubble = false
		if General.player_on_ysort_area == false:
			get_parent().get_parent().add_child(bullet_create)
			bullet_create.z_index = 0
		else:
			get_parent().add_child(bullet_create)
		bullet_create.z_index = 0
		bullet_create.position = $TuskBulletCreate.global_position
		if General.player_direct == "left":
			bullet_create.velocity = Vector2( - 1, 0)
		else:
			bullet_create.velocity = Vector2(1, 0)
	if General.techic_number == 1 and attack_type == - 1:
		var spinball_create = spinball_spawn.instance()
		if General.player_on_ysort_area == false:
			get_parent().get_parent().add_child(spinball_create)
			spinball_create.z_index = 0
		else:
			get_parent().add_child(spinball_create)
		spinball_create.type = 1
		spinball_create.z_index = 1
		spinball_create.position = $TuskBulletCreate.global_position
		if General.player_direct == "left":
			spinball_create.velocity = Vector2( - 1, 0)
		else:
			spinball_create.velocity = Vector2(1, 0)
	if General.techic_number == 2 and attack_type == - 2:
		var spinball_create = spinball_spawn.instance()
		if General.player_on_ysort_area == false:
			get_parent().get_parent().add_child(spinball_create)
			spinball_create.z_index = 0
		else:
			get_parent().add_child(spinball_create)
		spinball_create.z_index = 1
		spinball_create.type = 0
		spinball_create.position = $TuskBulletCreate.global_position
		if General.player_direct == "left":
			spinball_create.velocity = Vector2( - 1, 0)
		else:
			spinball_create.velocity = Vector2(1, 0)
	if (General.techic_number == 6 or General.techic_number == 7) and attack_type == - 1:
		var laser_create = laser_spawn.instance()
		if General.player_on_ysort_area == false:
			get_parent().get_parent().add_child(laser_create)
			laser_create.z_index = 0
		else:
			get_parent().add_child(laser_create)
		laser_create.z_index = 1
		laser_create.position = $TuskBulletCreate2.global_position
		if General.player_direct == "left":
			laser_create.velocity = Vector2( - 1, 0)
		else:
			laser_create.velocity = Vector2(1, 0)
	if General.techic_number == 2 and attack_type == - 1:
		var spinball_create = spinball_spawn.instance()
		if General.player_on_ysort_area == false:
			get_parent().get_parent().add_child(spinball_create)
			spinball_create.z_index = 0
		else:
			get_parent().add_child(spinball_create)
		techinc_first_attack_start_kd()
		spinball_create.type = 1
		spinball_create.z_index = 1
		spinball_create.position = $TuskBulletCreate.global_position
		if General.player_direct == "left":
			spinball_create.velocity = Vector2( - 1, 0)
		else:
			spinball_create.velocity = Vector2(1, 0)
	if General.techic_number == 2 and attack_type == - 2:
		var spinball_create = spinball_spawn.instance()
		spinball_create.type = 0
		if General.player_on_ysort_area == false:
			get_parent().get_parent().add_child(spinball_create)
			spinball_create.z_index = 0
		else:
			get_parent().add_child(spinball_create)
		techinc_first_attack_start_kd()
		spinball_create.z_index = 1
		spinball_create.position = $TuskBulletCreate.global_position
		if General.player_direct == "left":
			spinball_create.velocity = Vector2( - 1, 0)
		else:
			spinball_create.velocity = Vector2(1, 0)
	if (General.stand_index == "TuskAct1" or General.stand_index == "TuskAct2" or General.stand_index == "TuskAct3" or General.stand_index == "TuskAct4") and attack_type == 1.5:
		if General.nail_count.find(1) != - 1:
			General.nail_timer_start()
			for i in range(General.nail_count.size()):
				if General.nail_count[i] == 1:
					General.nail_count[i] = 0
					break
			var bullet_create = bullet_spawn.instance()
			bullet_create.is_dop_attack_second = false
			bullet_create.is_attack_strength = false
			bullet_create.is_dop_attack_three = false
			bullet_create.bubble = false
			var vfx_nail_create = vfx_nail_tusk_spawn.instance()
			if General.player_on_ysort_area == false:
				get_parent().get_parent().add_child(bullet_create)
				get_parent().get_parent().add_child(vfx_nail_create)
				vfx_nail_create.z_index = 0
				bullet_create.z_index = 0
			else:
				get_parent().add_child(bullet_create)
				get_parent().add_child(vfx_nail_create)
				vfx_nail_create.z_index = 0
				bullet_create.z_index = 0
			bullet_create.position = $TuskBulletCreate.global_position
			vfx_nail_create.position = $TuskBulletCreate.global_position
			vfx_nail_create.emitting = true
			vfx_nail_create.one_shot = true

			if $YSort / Animations.current_animation == "TuskAct3HoleAttack":

				
				if General.enemy_direct == "Left":
					bullet_create.velocity = Vector2( - 1, 0)
					vfx_nail_create.scale.x = - 1
				else:
					bullet_create.velocity = Vector2(1, 0)
					vfx_nail_create.scale.x = 1
			else:
				if General.player_direct == "left":
					bullet_create.velocity = Vector2( - 1, 0)
					vfx_nail_create.scale.x = - 1
				else:
					bullet_create.velocity = Vector2(1, 0)
					vfx_nail_create.scale.x = 1
		else:
			General.message_spawn("Center", "У вас недостаточно ногтей")
	if General.stand_index in ["EhosAct1", "WhiteSnake"] and attack_type == 1.5:

		var bullet_create = bullet_spawn.instance()
		bullet_create.is_dop_attack_second = false
		bullet_create.is_attack_strength = true
		bullet_create.is_dop_attack_three = false
		bullet_create.bubble = false
		if General.player_on_ysort_area == false:
			get_parent().get_parent().add_child(bullet_create)
			bullet_create.z_index = 0
		else:
			get_parent().add_child(bullet_create)
			bullet_create.z_index = 0
		bullet_create.position = $TuskBulletCreate.global_position
		if General.player_direct == "left":
			bullet_create.velocity = Vector2( - 1, 0)
		else:
			bullet_create.velocity = Vector2(1, 0)
	if General.stand_index == "Soft&Wet" and attack_type == 1:
		var bullet_create = bullet_spawn.instance()
		bullet_create.is_dop_attack_second = false
		bullet_create.is_attack_strength = false
		bullet_create.is_dop_attack_three = false
		bullet_create.bubble = true
		bullet_create.bubble_id = 1
		if General.player_on_ysort_area == false:
			get_parent().get_parent().add_child(bullet_create)
			bullet_create.z_index = 0
		else:
			get_parent().add_child(bullet_create)
			bullet_create.z_index = 0
		bullet_create.position = $TuskBulletCreate.global_position
		if General.player_direct == "left":
			bullet_create.velocity = Vector2( - 1, 0)
		else:
			bullet_create.velocity = Vector2(1, 0)
	if General.stand_index == "Soft&Wet" and attack_type == 2:
		var bullet_create = bullet_spawn.instance()
		var vfx_nail_create = vfx_nail_tusk_spawn.instance()
		bullet_create.is_dop_attack_second = false
		bullet_create.is_attack_strength = true
		bullet_create.is_dop_attack_three = false
		bullet_create.bubble = true
		bullet_create.bubble_id = 2
		if General.player_on_ysort_area == false:
			get_parent().get_parent().add_child(bullet_create)
			get_parent().get_parent().add_child(vfx_nail_create)
			vfx_nail_create.z_index = 0
			bullet_create.z_index = 0
		else:
			get_parent().add_child(bullet_create)
			get_parent().add_child(vfx_nail_create)
			vfx_nail_create.z_index = 0
			bullet_create.z_index = 0
		bullet_create.position = $TuskBulletCreate.global_position
		vfx_nail_create.position = $TuskBulletCreate.global_position
		vfx_nail_create.emitting = true
		vfx_nail_create.one_shot = true
		if General.player_direct == "left":
			bullet_create.velocity = Vector2( - 1, 0)
		else:
			bullet_create.velocity = Vector2(1, 0)
	if (General.stand_index == "TuskAct1" or General.stand_index == "TuskAct2") and attack_type == 3:
		if General.nail_count.find(1) != - 1:
			General.nail_timer_start()
			for i in range(General.nail_count.size()):
				if General.nail_count[i] == 1:
					General.nail_count[i] = 0
					break
			var bullet_create = bullet_spawn.instance()
			bullet_create.is_dop_attack_second = false
			bullet_create.is_dop_attack_three = true
			bullet_create.is_attack_strength = false
			bullet_create.bubble = false
			var vfx_nail_create = vfx_nail_tusk_spawn.instance()
			if General.player_on_ysort_area == false:
				get_parent().get_parent().add_child(bullet_create)
				get_parent().get_parent().add_child(vfx_nail_create)
				vfx_nail_create.z_index = 3
				bullet_create.z_index = 3
			else:
				get_parent().add_child(bullet_create)
				get_parent().add_child(vfx_nail_create)
				vfx_nail_create.z_index = 1
				bullet_create.z_index = 1
			bullet_create.position = $TuskBulletCreate.global_position
			vfx_nail_create.position = $TuskBulletCreate.global_position
			vfx_nail_create.emitting = true
			vfx_nail_create.one_shot = true
			if General.player_direct == "left":
				bullet_create.velocity = Vector2( - 1, 0)
				vfx_nail_create.scale.x = - 1
			else:
				bullet_create.velocity = Vector2(1, 0)
				vfx_nail_create.scale.x = 1
		else:
			General.message_spawn("Center", "У вас недостаточно ногтей")

	if false and General.stand_index == "TuskAct3" and attack_type == 2:
		if General.nail_count.find(1) != - 1:
			General.nail_timer_start()
			for i in range(General.nail_count.size()):
				if General.nail_count[i] == 1:
					General.nail_count[i] = 0
					break
			$YSort / Animations.play("TuskAct3HoleAttack")
			var bullet_create = bullet_spawn.instance()
			bullet_create.is_dop_attack_second = true
			bullet_create.is_dop_attack_three = false
			bullet_create.bubble = false
			bullet_create.is_attack_strength = false
			if General.player_on_ysort_area == false:
				get_parent().get_parent().add_child(bullet_create)
				bullet_create.z_index = 3
			else:
				get_parent().add_child(bullet_create)
				bullet_create.z_index = 1
			bullet_create.position = tusk_3_hole_position
			if General.enemy_direct == "Left":
				bullet_create.velocity = Vector2( - 1, 0)
			else:
				bullet_create.velocity = Vector2(1, 0)
		else:
			General.message_spawn("Center", "У вас недостаточно ногтей")
	if (General.stand_index == "TuskAct3" or General.stand_index == "TuskAct4") and attack_type == 2:
		if General.nail_count.find(1) != - 1:
			General.nail_timer_start()
			for i in range(General.nail_count.size()):
				if General.nail_count[i] == 1:
					General.nail_count[i] = 0
					break
			var bullet_create = bullet_spawn.instance()
			bullet_create.is_dop_attack_second = false
			bullet_create.is_dop_attack_three = true
			bullet_create.bubble = false
			bullet_create.is_attack_strength = false
			var vfx_nail_create = vfx_nail_tusk_spawn.instance()
			if General.player_on_ysort_area == false:
				get_parent().get_parent().add_child(bullet_create)
				get_parent().get_parent().add_child(vfx_nail_create)
				vfx_nail_create.z_index = 3
				bullet_create.z_index = 3
			else:
				get_parent().add_child(bullet_create)
				get_parent().add_child(vfx_nail_create)
				vfx_nail_create.z_index = 1
				bullet_create.z_index = 1
			bullet_create.position = $TuskBulletCreate.global_position
			vfx_nail_create.position = $TuskBulletCreate.global_position
			vfx_nail_create.emitting = true
			vfx_nail_create.one_shot = true
			if General.player_direct == "left":
				bullet_create.velocity = Vector2( - 1, 0)
				vfx_nail_create.scale.x = - 1
			else:
				bullet_create.velocity = Vector2(1, 0)
				vfx_nail_create.scale.x = 1
		else:
			General.message_spawn("Center", "У вас недостаточно ногтей")
	
func on_stand_activate():
	if General.stand_index != "None" and (anim_stand.current_animation.find("Idle") != - 1 or anim_stand.current_animation.find("Move") != - 1) and anim_stand.current_animation.find("_Mid") == - 1 and General.dialog_activate == false and General.is_invent_show == false and General.quest_panel_activate == false and General.mini_game_activate == false and General.catscene_activated == false and General.catscene_activated == false and General.player_block_all == false and General.attacked == false and General.dashed == false:
		stand_activate()

func on_attack_activate():
	if General.stand_index != "None" and General.stand_index != "EhosAct0" and General.dialog_activate == false and General.is_invent_show == false and General.quest_panel_activate == false and General.mini_game_activate == false and General.catscene_activated == false and General.catscene_activated == false and General.player_block_all == false and General.attacked == false and General.dashed == false and General.blocked == false and General.stand_activated and stand_activate_activated == false:
		if General.dostup_combo:
			start_kd_default_attack(false)
			if (General.stand_index in ["EhosAct1"]):

					stand_attack_anim("NailTusk")

					General.count_attacks += 1
					General.default_attack_count += 1
			elif not (General.stand_index in ["TuskAct1", "TuskAct2", "TuskAct3", "TuskAct4"]):
				anim_player.play("IdleBEZ")
				dash("MiniDash")
				stand_attack_anim("Hit")
				General.count_attacks += 1

			else:
				if General.nail_count.count(1) >= 1:
					anim_player.play("TuskAct1Nail")
					stand_attack_anim("NailTusk")

					General.count_attacks += 1
				else:
					General.message_spawn("Center", "У вас недостаточно ногтей")
	elif General.dialog_activate == false and General.is_invent_show == false and General.quest_panel_activate == false and General.mini_game_activate == false and General.catscene_activated == false and General.catscene_activated == false and General.player_block_all == false and General.attacked == false and General.dashed == false and General.blocked == false:
		if General.stand_activated == false:
			if General.dostup_combo:
				start_kd_default_attack(false)
				dash("AttackDash")
				$ATTACK_SOUND.play("EPMTYPUNCH")
				General.count_attacks += 1
		if General.stand_index == "EhosAct0" and General.stand_activated:
			if General.dostup_combo:
				start_kd_default_attack(false)
				dash("AttackDash")
				$ATTACK_SOUND.play("EPMTYPUNCH")
				General.count_attacks += 1

func on_item_activate():
	if General.dialog_activate == false and General.is_invent_show == false and General.quest_panel_activate == false and General.catscene_activated == false and General.player_block_all == false and General.attacked == false and General.dashed == false:
		item_activate(General.item_in_arm)

func health_up(amount):
	if General.heart_points <= General.hp_max - amount:
		General.heart_points += amount
	else:
		General.heart_points += General.hp_max - General.heart_points
	var health_particles_create = vfx_health_up.instance()
	if General.player_on_ysort_area == false:
		get_parent().get_parent().add_child(health_particles_create)
	else:
		get_parent().add_child(health_particles_create)
	health_particles_create.emitting = true
	health_particles_create.one_shot = true
	health_particles_create.position = Vector2(global_position.x, global_position.y - 30)
	health_particles_create.z_index = 1
	health_particles_create.amount = amount * 4

func health_less(amount):
	General.Addition["Rage"] += amount
	General.heart_points -= amount * (1.0 - General.Stats["D"])

func level_up():
	General.level_points += 1
	General.expirience_points = 0
	var health_lvlup_create = vfx_level_up.instance()
	get_parent().add_child(health_lvlup_create)
	health_lvlup_create.emitting = true
	health_lvlup_create.one_shot = true
	health_lvlup_create.position = Vector2(global_position.x, global_position.y - 30)
	health_lvlup_create.z_index = 1

func dialog_create(ans1, ans2, ans3, ans4, ans5, text, name, eng_name):
	General.dialog_create_signal = true
	General.answer_1 = ans1
	General.answer_2 = ans2
	General.answer_3 = ans3
	General.answer_4 = ans4
	General.answer_5 = ans5
	General.text_dialog = text
	General.npc_name = name
	General.npc_eng_name = eng_name

func on_dialog_activate():
	
	




	
	
	
	

	if General.dialog_activate == false and General.is_invent_show == false and General.quest_panel_activate == false and General.mini_game_activate == false and General.catscene_activated == false and General.catscene_activated == false and General.player_block_all == false:
		
		if General.collision_npc == Vector2(true, - 3.11):
			General.collision_npc = Vector2(false, 0)
			General.remove_item(41, 3, 1)
			$"../../Centrifuges/Text".text = "процесс пошёл...\n\\/"
			$"../../Centrifuges/Area2D".remove_from_group("Centrifuges")
			General.SoundPlay("res://Music/CentrifugeWork.mp3", {"Volume_db": 5})
			yield(get_tree().create_timer(14), "timeout")
			$"../../Centrifuges/Text".text = "процесс окончен...\n\\/"
			General.SoundPlay("res://Music/CentrifugesEnd.mp3")
			General.add_item(42 - 1, 1)
			$"../../Centrifuges/Area2D".add_to_group("Centrifuges")
			
		elif General.collision_npc == Vector2(true, 1):
			General.complete_quest_check(1)
			if General.search_id(1) == - 1 and General.search_id(1.1) == - 1 and General.complete_quests.find(1) == - 1:
				dialog_create("Хорошо", "Позже", 0, 0, 0, "Для того чтобы ты мог выполнять последующие мои задание тебе необходимо приобрести дом за 100к$, мои задание будут давать тебе единицы мастерства, которые ты можешь использовать для прокачки техник.", "Джотаро", "Jotaro")
			elif General.search_id(1.1) == - 1 and General.complete_quests.find(1) != - 1:
				dialog_create("Понял", 0, 0, 0, 0, "Отлично. Теперь перейдем ко второму этапу. Твоя задача - принести мне 3 диска. В награду я дам тебе еще одну руку трупа.", "Джотаро", "Jotaro")
			elif General.search_id(1) != - 1:
				dialog_create("Понял", 0, 0, 0, 0, "Напоминаю. Принеси мне 1 стрелу имея Зе Ворлд. Прочие подробности ты можешь узнать в меню квестов.", "Джотаро", "Jotaro")
			elif General.search_id(1.1) != - 1:
				dialog_create("Понял", 0, 0, 0, 0, "Напоминаю. Принеси мне 3 диска. Прочие подробности ты можешь узнать в меню квестов.", "Джотаро", "Jotaro")
		elif General.collision_npc == Vector2(true, 2):
			General.SoundPlay("res://Music/ManVoice_0.mp3", {"Volume_db": 5})
			General.complete_quest_check(2)

			if (General.search_id(2) != - 1 and General.complete_quests.find(2) == - 1) or (General.search_id(2.05) != - 1 and General.complete_quests.find(2.05) == - 1) or (General.search_id(2.1) != - 1 and General.complete_quests.find(2.1) != - 1) or (General.search_id(2.2) != - 1 and General.complete_quests.find(2.2) == - 1) or General.search_id(2.6) != - 1:
				dialog_create("Понял", 0, 0, 0, 0, "Ты уже взял одно из моих заданий. Подробнее о нем можешь узнать в меню квестов.", "Джонни", "Johny")
			elif General.stand_index == "TuskAct3" and General.techic_number == 1:
				dialog_create("Хорошо", "Потом", 0, 0, 0, "Ты уже почти у вершины разввития таска, теперь тебе нужно обрести технику идеального вращения у джайро", "Джонни", "Johny")
			elif General.stand_index == "TuskAct3" and General.techic_number == 2:
				dialog_create("Хорошо", "Потом", 0, 0, 0, "Последний этап, тебе нужно одолеть истинного валентайна, который находиться на 50 уровне турнира и обладает способностью лов трейн, по нему проходит только урон от бесконечного спина, удачи!", "Джонни", "Johny")
			elif General.stand_index == "TuskAct4" and General.stand_number == 11:
				dialog_create("Прощай!", 0, 0, 0, 0, "Мы с тобой прощаемся, ты достиг вершины эволюции таска, таск акт 4, удачи путник!", "Джонни", "Johny")
			elif General.stand_index == "TuskAct1" and (General.techic_number == 1 or General.techic_number == 2) and General.complete_quests.find(2.1) == - 1:
				dialog_create("Как?", "Потом", 0, 0, 0, "Хорошо. Тогда перейдем ко второму уроку. Для того, что-бы развить Таск до 2 акта - тебе надо понять концпецию золотого сечения", "Джонни", "Johny")
			elif General.complete_quests.find(2.1) != - 1 and General.stand_index != "TuskAct2" and (General.techic_number == 1 or General.techic_number == 2):
				dialog_create("Понял", 0, 0, 0, 0, "Отлично, теперь получи ребро святого трупа, если у тебя его нет, убив валентайна, и используй его имея спин и таск акт 1.", "Джонни", "Johny")
			elif General.stand_index == "TuskAct2" and (General.techic_number == 1 or General.techic_number == 2) and General.complete_quests.find(2.2) == - 1:
				dialog_create("Хорошо", "Потом", 0, 0, 0, "Неплохо, неплохо... Теперь ты владеешь 2 Актом своего стенда.. Что-ж, для следующего развития тебе понадобиться найти одного странника, который имеет отверстии в руках. Поговори с ним, и он даст тебе совет, который поможет развить тебе TUSK ACT 3", "Джонни", "Johny")
			elif General.complete_quests.find(2.2) != - 1 and General.stand_index != "TuskAct3":
				dialog_create("Понял", 0, 0, 0, 0, "Отлично, теперь получи таз святого трупа, если у тебя его нет, убив валентайна, и используй его имея спин и таск акт 2.", "Джонни", "Johny")
			elif General.complete_quests.find(2.05) != - 1 and General.stand_index != "TuskAct1":
				dialog_create("Понял", 0, 0, 0, 0, "Поздравляю, ты уже выполнил задание на заполучение Таск Акт 1. Что-бы мы могли продолжить в будущем - используй руку святого трупа.", "Джонни", "Johny")
			elif General.complete_quests.find(2) != - 1 and General.complete_quests.find(2.05) == - 1:
				dialog_create("Понял", 0, 0, 0, 0, "Отлично. Теперь, когда ты оплатил уроки, я готов дать тебе первое задание. Твоя задача - обрести Спин у Джайро. Он объяснит тебе что да как", "Джонни", "Johny")
			elif General.stand_index == "TuskAct1":
				dialog_create("Да.", "Нет", 0, 0, 0, "Невероятно я даже не думал о том, что два одинаковых стенда могут существовать у разных личностей, ты хочешь чтобы я тебе помог с его развитием?.", "Джонни", "Johny")
			else:
				dialog_create("таск", "....", "нечего", 0, 0, "почему ты пришёл ко мне?", "Джонни", "Johny")

		elif General.collision_npc == Vector2(true, 3):
			
			General.SoundPlay("res://Music/GyroNyoHo.mp3", {"Volume_db": 8})
			General.complete_quest_check(3)
			if General.techic_number != 2:
				if General.search_id(3) == - 1 and General.complete_quests.find(3) == - 1 and General.complete_quests.find(3.1) == - 1 and General.complete_quests.find(3.2) == - 1 and General.complete_quests.find(3.3) == - 1:
					dialog_create("Спин", "Ничего", 0, 0, 0, "Тебе что-то надо?", "Джайро", "Gyro")
				elif General.complete_quests.find(3) != - 1 and General.complete_quests.find(3.1) == - 1 and General.complete_quests.find(3.2) == - 1 and General.complete_quests.find(3.3) == - 1:
					dialog_create("Понял", 0, 0, 0, 0, "Ньо-хо-хо, прекрасно! Теперь я готов дать тебе твое первое задание. Принеси мне 5 стальных шаров, что-бы в будущем мы их использовали при обучении. В награду я тебе дам... Вот эту пробку от вина! На ней мы будем проводить первую практику.", "Джайро", "Gyro")
				elif General.complete_quests.find(3) != - 1 and General.complete_quests.find(3.1) != - 1 and General.complete_quests.find(3.2) == - 1 and General.complete_quests.find(3.3) == - 1:
					dialog_create("Как?", "Потом", 0, 0, 0, "Так.., стальные шары на месте, пицца на месте, пробка от вина у тебя уже тоже есть, можно начинать практиковаться.", "Джайро", "Gyro")
				elif General.complete_quests.find(3) != - 1 and General.complete_quests.find(3.1) != - 1 and General.complete_quests.find(3.2) != - 1 and General.complete_quests.find(3.3) == - 1:
					dialog_create("Готов", 0, 0, 0, 0, "Ньо-хо-хо, твои первые результаты! Теперь пришло время попрактиковаться на настоящем стальном шаре, а не на пробке от вина", "Джайро", "Gyro")
				elif General.complete_quests.find(3) != - 1 and General.complete_quests.find(3.1) != - 1 and General.complete_quests.find(3.2) != - 1 and General.complete_quests.find(3.3) != - 1 and General.techic_number == 2:
					dialog_create("Удачи!", 0, 0, 0, 0, "Ты достиг вершины этого не легкого пути, бывай!", "Джайро", "Gyro")
				if General.search_id(3) != - 1 or General.search_id(3.1) != - 1 or General.search_id(3.2) != - 1 or General.search_id(3.3) != - 1 and General.search_id(3.8) != - 1:
					dialog_create("Ясно", 0, 0, 0, 0, "Ты уже взял одно из моих заданий. Подробнее о нем можешь узнать по кнопке \"Квесты\"", "Джайро", "Gyro")
			if General.techic_all == [1] and (General.techic_number == 1 or General.techic_number == 2) and General.complete_quests.find(3.8) == - 1:
					dialog_create("Да!", "Нет", 0, 0, 0, "Ньо-хо-хо, первые результаты есть, готов перейти к более сложному этапу?", "Джайро", "Gyro")
			elif General.techic_number == 2 and General.complete_quests.find(3.8) != - 1:
				if General.search_id(3.7) == - 1:
					dialog_create("Спасибо", "Святой", 0, 0, 0, "Ты достиг идеального вращения, спасибо что был моим учеником, удачи...", "Джайро", "Gyro")
				elif General.search_id(3.7) != - 1:
					dialog_create("Ясно", 0, 0, 0, 0, "Ты уже взял одно из моих заданий. Подробнее о нем можешь узнать по кнопке \"Квесты\"", "Джайро", "Gyro")
			elif General.techic_number != 2 and General.technic_number != 1:
				if General.complete_quests.find(3) != - 1 and General.complete_quests.find(3.1) != - 1 and General.complete_quests.find(3.2) != - 1 and General.complete_quests.find(3.3) != - 1:
					dialog_create("Да", "Святой", "Поможешь?", "Нет", 0, "Я помню тебя, ты был моим учеником, желаешь вспомнить старое?", "Джайро", "Gyro")
		elif General.collision_npc == Vector2(true, 23):
			if General.search_id(11.3) != - 1:
				if General.stand_number == 22:
					
					GeneralMusicPlayer.theme_resong("Crucified_theme")
					yield(get_tree().create_timer(8), "timeout")
					General.message_spawn("Center", "вы достигли небес")
					for i in General.quests.size():
						if General.quests[i]["ID"] == 11.3:
	
								General.quests.remove(i)
								break
					$"../../GUI/Center/AnimationPlayer".play("Go")
					General.stand_number = 23
					General.AchievementGive(25)
					General.save_save()
				else:
					General.message_spawn("Center", "возьмите C-moon!")
			else:
					General.message_spawn("Center", "ещё не время...")
		elif General.collision_npc == Vector2(true, 24):

		
			dialog_create("проблемы?", "извините", 0, 0, 0, "эй жулик, ты что забыл на моём районе?", "Лука", "Luka")

		elif General.collision_npc == Vector2(true, 4):
			General.SoundPlay("res://Music/ManVoice_0.mp3", {"Volume_db": 5})
		
			General.complete_quest_check(4)
			if General.stand_number == 20:
				dialog_create("хорошо", "нет", 0, 0, 0, "Здравствуй, я вижу, что твой стенд такого же типа как и мой, возможно, ты бы смог развить так же, хм... что скажешь?", "Пуччи", "Pucci")
			if General.search_id(11) != - 1:
				
				if General.items_inventory[General.check_array(19)].y > 0:
					for i in General.quests.size():
						if General.quests[i]["ID"] == 11:

							General.quests.remove(i)
							break
							
					General.add_quest("", 11.1, "", [], [], "", "", "", "", false, "", "", "", "")
					
					dialog_create("понял", 0, 0, 0, 0, "у тебя получилось! кость дио у нас, теперь отправся в тюрму зелёный дельфин, там должен быть джотаро, одалей его с помощью диска вайт снейк, ты получишь диск с его памятью, он знает тайну достижения рая, потом приходи ко мне", "Пуччи", "Pucci")
				else:
					dialog_create("понял", 0, 0, 0, 0, "нам нужна кость дио, приходи как раздобудишь её", "Пуччи", "Pucci")
			elif General.search_id(11.1) != - 1:
				
				if General.items_inventory[General.check_array(23)].y > 0:
					for i in General.quests.size():
						if General.quests[i]["ID"] == 11.1:

							General.quests.remove(i)
							break
						
					
					dialog_create("держи", "нет", 0, 0, 0, "отлично! ты добыл диск с памятью джотаро, теперь отдай диск мне, там храниться важная информация которая нужна нам для продолжения", "Пуччи", "Pucci")
				else:
					dialog_create("понял", 0, 0, 0, 0, "без диска памяти нам не куда", "Пуччи", "Pucci")
			elif General.search_id(11.2) != - 1:
				if General.stand_number != 22:
					if General.items_inventory[General.check_array(21)].y > 0:
						dialog_create("понял", 0, 0, 0, 0, "отлично! имея стенд white snake - слейся с зелёным, и ты получишь новую силу!", "Пуччи", "Pucci")
					else:
						dialog_create("понял", 0, 0, 0, 0, "нам нужен зелёный ребёнок(подробности в меню квестов)", "Пуччи", "Pucci")
				else:
					dialog_create("что дальше?", 0, 0, 0, 0, "просто превосходно! ты получил мощный и достойный стенд, и у нас есть диск с памятью о плане, очень скоро ты сможешь достигнуть рая, и получить невероятную силу!", "Пуччи", "Pucci")
			elif General.search_id(11.3) == - 1:
				if General.stand_number == 24:
					dialog_create("спасибо", 0, 0, 0, 0, "Невероятно, ты достиг небес!", "Пуччи", "Pucci")

		elif General.collision_npc == Vector2(true, 20):
		

				General.enemy_collision_name = "dio"
				General.signal_create_fight_panel = true
				General.enemy_collision_stats = {
					"NAME": General.enemy_collision_name, 
					"NAMERUS": "дио брандо(вампир)", 
					"DMG": 8, 
					"HP": 700, 
					"DEF": 20, 
					"ID": 0, 
					"OSOBENNOSTI": "", 
					"OSOBENNOSTIRUS": "", 
					"RAGE": General.enemy_list[0]["RAGE"], 
					"REWARD_TEXT": "", 
				}
				General.capture_player_pos_save(self)





		elif General.collision_npc == Vector2(true, 29):
			General.SoundPlay("res://Music/ManVoice_0.mp3", {"Volume_db": 5})
			if get_tree().current_scene.name == "Rom":
				dialog_create("да", "нет", 0, 0, 0, "желаете отправиться в неаполь? проезд стоит 1k$", "Кондуктор", "Conductor")
			else:
				dialog_create("да", "нет", 0, 0, 0, "желаете отправиться в рим? проезд стоит 1k$", "Кондуктор", "Conductor")
		elif General.collision_npc == Vector2(true, 39):
			General.SoundPlay("res://Music/ManVoice_0.mp3", {"Volume_db": 5})
			

				

		elif General.collision_npc == Vector2(true, 25):
			General.SoundPlay("res://Music/ManVoice_0.mp3", {"Volume_db": 5})
			if get_tree().current_scene.name == "Rom":
				if General.search_id(12.34) != - 1:
					for i in General.quests.size():
							if General.quests[i]["ID"] == 12.34:
	
								General.quests.remove(i)
								General.add_quest("", 12.35, "", [], [], "", "", "", "", false, "", "", "", "")
								break
							
					
					
					
					
					dialog_create("понял", 0, 0, 0, 0, "босс... он... он лишь хотел избавиться от своей дочери чтобы сохранить анонимность и избавиться от лишних связей! он ублюдок, последняя надежда на тебя, он здесь, берегись! иди к польнареффу, он сказал что может помочь", "Буччелати", "Bucciarati")




			elif get_tree().current_scene.name == "Rest":
				if General.search_id(12.3) != - 1:
					
					
					for i in General.quests.size():
						if General.quests[i]["ID"] == 12.3:
							General.quests.remove(i)
							General.add_quest("", 12.31, "", [], [], "", "", "", "", false, "", "", "", "")
				
					dialog_create("спасибо", 0, 0, 0, 0, "...и так, друзья, познакомтесь, это наш новый напарник, его имя - " + General.login + ", давайте будет снесходительными и потоможет ему освоеться... скоро я дам вам задание, пока - отдыхайте", "Буччелати", "Bucciarati")

					
					
					

				elif General.search_id(12.31) != - 1:
					dialog_create("кто эти?", 0, 0, 0, 0, "..кхм, кхм. и так, товарищи гангстеры, Босс сообщил, что у него есть дочь, нам надо защитить её ценой жизни и дать возможность встречиться с боссом. я знаю пару ходячих помех которые могут убить её, соответственно, нам нужно их устронить их прежде тем отправиться, новинький, это задание относиться ко всем, и ты тоже должен нам помочь.", "Буччелати", "Bucciarati")
				elif General.search_id(12.33) != - 1:
					dialog_create("понял", 0, 0, 0, 0, "ура! ты смог одолеть стенд юзера гангстера пеши, теперь мы можем отправить дочь к боссу, этим мы займёмся сами. встретимся у коллизея, где по словам босса, он примет дочь от нас и наше задание завершиться, отправляйся через ж/д станцию", "Буччелати", "Bucciarati")
					for i in General.quests.size():
						if General.quests[i]["ID"] == 12.33:
							General.quests.remove(i)
							General.add_quest("", 12.34, "", [], [], "", "", "", "", false, "", "", "", "")
				
				else:
					dialog_create("давай", 0, 0, 0, 0, "бонджорно!", "Буччелати", "Bucciarati")
			else:
				if General.search_id(12.1) != - 1:
					dialog_create("что?", 0, 0, 0, 0, "я слышал, лука был убит недавно у своего района. я хотел бы узнать - ты знаешь что небудь об этом?", "Буччелати", "Bucciarati")

				elif General.search_id(12.2) != - 1:
					dialog_create("...", 0, 0, 0, 0, "кажется, убийца луки не такой уж простофиля, братан, я восхищён твоей силой", "Буччелати", "Bucciarati")

				else:
					dialog_create("...", 0, 0, 0, 0, "бонджорно! лука в последнее время потерял страх, эх, ладно", "Буччелати", "Bucciarati")





		elif General.collision_npc == Vector2(true, 30):
			if General.search_id(12.34) != - 1 or General.search_id(12.35) != - 1:
				if General.check_array(8) == - 1:
					General.add_item(8, 1)
					dialog_create("спасибо", 0, 0, 0, 0, "здаров!(почти), дьяволо обладает стендом со способностью стерать время! твои действия могут не иметь смысла! также он видет будущее, держи стрелу, если ты достоин - она поможет тебе стать сильнее, перед боем возьми её в руки", "Польнорефф", "Polnoreff")



		elif General.collision_npc == Vector2(true, 22):
		

				General.enemy_collision_name = "zeck"
				General.signal_create_fight_panel = true
				General.enemy_collision_stats = {
					"NAME": General.enemy_collision_name, 
					"NAMERUS": "заключённые", 
					"DMG": 8, 
					"HP": 600, 
					"DEF": 20, 
					"ID": 0, 
					"OSOBENNOSTI": "", 
					"OSOBENNOSTIRUS": "", 
					"RAGE": General.enemy_list[0]["RAGE"], 
					"REWARD_TEXT": "", 
				}
				General.capture_player_pos_save(self)


		elif General.collision_npc == Vector2(true, 21):
		

				General.enemy_collision_name = "jotaro6"
				General.signal_create_fight_panel = true
				General.enemy_collision_stats = {
					"NAME": General.enemy_collision_name, 
					"NAMERUS": "куджо джотаро", 
					"DMG": 8, 
					"HP": 600, 
					"DEF": 20, 
					"ID": 0, 
					"OSOBENNOSTI": "", 
					"OSOBENNOSTIRUS": "", 
					"RAGE": General.enemy_list[0]["RAGE"], 
					"REWARD_TEXT": "", 
				}
				General.capture_player_pos_save(self)


		elif General.collision_npc == Vector2(true, 7):
			if General.teleport_charges == 0 and General.infinity_teleports() == false:
				dialog_create("Да!", "Нет!", 0, 0, 0, "Меня зовут Фанни Валентайн! Мои клоны размещены по всему миру, я могу тебя телепортировать в точки которые ты захочешь но за оплату в размере 25000, не бойся это за одну телепортацию, согласен на сделку?", "Валентайн", "Valentine")
			if General.teleport_charges > 0 and General.infinity_teleports() == false:
				get_node("/root/" + get_tree().current_scene.name + "/GUI").get_node("TeleportPanel").visible = true
				get_node("/root/" + get_tree().current_scene.name + "/GUI").get_node("TeleportPanel/AnimationPlayer").play("start")

				General.save_save()
				General.SoundPlay("res://Music/FunnyValentineVoice_1.mp3")
				
			else:
				General.SoundPlay("res://Music/FunnyValentineVoice_0.mp3")

			if General.infinity_teleports() == true:
				get_node("/root/" + get_tree().current_scene.name + "/GUI").get_node("TeleportPanel").visible = true
				get_node("/root/" + get_tree().current_scene.name + "/GUI").get_node("TeleportPanel/AnimationPlayer").play("start")
				General.SoundPlay("res://Music/FunnyValentineVoice_1.mp3")
		elif General.collision_npc == Vector2(true, 8):
			General.complete_quest_check(8)
			if General.complete_quests.find(8.1) == - 1 and General.search_id(8.1) == - 1:
				General.SoundPlay("res://Music/ManVoice_0.mp3", {"Volume_db": 5})
				dialog_create("Желаю", "Нет", 0, 0, 0, "Не желаешь ли ты модифицировать своё тело?", "Штройхам", "Shtroiham")
			elif General.complete_quests.find(8.1) != - 1 and General.complete_quests.find(8.2) == - 1:
				dialog_create("Хорошо", 0, 0, 0, 0, "Отлично, теперь используй чип чтобы обрести возможность стрелять лазером из глаза.", "Штройхам", "Shtroiham")
				General.SoundPlay("res://Music/ManVoice_0.mp3", {"Volume_db": 5})
			if General.race_number == 5:
				General.SoundPlay("res://Music/ShtroyhamVoice_0.mp3")
				dialog_create("Хорошо", 0, 0, 0, 0, "guten morgen! я могу собрать полезные штуки для твоего тела, но с тебя сырьё и оплата за услугу!", "Штройхам", "Shtroiham")
			if General.complete_quests.find(8.1) != - 1 and General.search_id(8.1) != - 1:
				dialog_create("Желаю", "Нет", 0, 0, 0, "Желаешь вспомнить управление техникой?", "Штройхам", "Shtroiham")
			if General.race_number == 5:
				if General.item_in_arm == "39" and (0 in General.other_save["CybSh"][1]) == false:
						dialog_create("Хорошо", "нет", 0, 0, 0, "что это за чертёж? хм... офигеть! да это же мини ядерный реактор! не знаю где ты взял это, но если отдашь его мне - я помогу тебе со сборкой", "Штройхам", "Shtroiham")
				if General.item_in_arm == "40" and (1 in General.other_save["CybSh"][1]) == false:
						dialog_create("Хорошо", "нет", 0, 0, 0, "что это за чертёж? вау! да это мини термоядерный реактор холодного синтеза! я помогу тебе со сборкой, только доверь чертёж мне", "Штройхам", "Shtroiham")






			elif General.complete_quests.find(8.1) != - 1 and General.complete_quests.find(8.2) == - 1 and General.techic_number == 6:
				dialog_create("Хорошо", "Нет", 0, 0, 0, "Отлично, теперь тебе нужно слится с двумя руками святого трупа и использовать чип, которой я тебе предосталю за 15 микросхем.", "Штройхам", "Shtroiham")
			elif General.complete_quests.find(8.2) != - 1 and General.techic_number == 6:
				dialog_create("Хорошо", 0, 0, 0, 0, "Отлично, теперь тебе нужно слится с двумя руками святого трупа и использовать чип, которой я тебе предоставил для получения кибернетических рук.", "Штройхам", "Shtroiham")
			elif General.complete_quests.find(8.2) != - 1 and General.techic_number == 7:
				dialog_create("Понял", 0, 0, 0, 0, "Увы, на данный момент это всё, однако в обновлени 0.1.0 тебя ждёт новая модульная прокачка киборга, так что советую запастись микросхемами.", "Штройхам", "Shtroiham")
			elif General.complete_quests.find(8.2) != - 1 and General.techic_number != 7 and General.techic_number != 6:
				dialog_create("Да", "Нет", 0, 0, 0, "Желаешь вспомнить управление техникой?", "Штройхам", "Shtroiham")
			elif General.quests.find(8.1) != - 1:
				dialog_create("Хорошо", 0, 0, 0, 0, "Пока условия не будут выполнены, награды тебе не видать.", "Штройхам", "Shtroiham")
			elif General.quests.find(8.2) != - 1:
				dialog_create("Хорошо", 0, 0, 0, 0, "Пока условия не будут выполнены, награды тебе не видать.", "Штройхам", "Shtroiham")





		elif General.collision_npc == Vector2(true, 37):
			dialog_create("палладий", "нет спасибо", 0, 0, 0, "ich wünsche gute Gesundheit! чего помочь?", "хим. рабочий", "хим. рабочий")

		elif General.collision_npc == Vector2(true, 38):
			General.SoundPlay("res://Music/GyroHeheheheVoice.mp3", {"Volume_db": 3})
			if ("carsky" in General.other_save["slow"]):
				dialog_create("нечего", "царская водка", 0, 0, 0, "хай хай! по какому дельцу?", "Peter Dreher", "Peter Dreher")
			else:
				dialog_create("нечего", 0, 0, 0, 0, "хай хай! надо что?", "Peter Dreher", "Peter Dreher")





		elif General.collision_npc == Vector2(true, 35):
			dialog_create("уран 235", "...", 0, 0, 0, "здравия желаю! вам что-то надо?", "Ядерщик", "nuclearer")

		
		
		
		
		
		
		elif General.collision_npc == Vector2(true, 6):
			Transition.change_scene("res://SpidwagonShop.tscn", "Black")
			General.capture_player_pos_save(self)

		



		elif General.collision_npc == Vector2(true, 28):
			General.enemy_collision_name = "peshi"
			General.signal_create_fight_panel = true
			General.enemy_collision_stats = {
				"NAME": General.enemy_collision_name, 
				"NAMERUS": "пеши", 
				"DMG": 4, 
				"HP": 600, 
				"DEF": 20, 
				"ID": 0, 
				"OSOBENNOSTI": "", 
				"OSOBENNOSTIRUS": "", 
				"RAGE": General.enemy_list[0]["RAGE"], 
				"REWARD_TEXT": "", 
			}
			General.capture_player_pos_save(self)


		elif General.collision_npc == Vector2(true, 31):
			General.enemy_collision_name = "Diabolo"
			General.signal_create_fight_panel = true
			General.enemy_collision_stats = {
				"NAME": General.enemy_collision_name, 
				"NAMERUS": "дьяволо", 
				"DMG": 4, 
				"HP": 800, 
				"DEF": 20, 
				"ID": 0, 
				"OSOBENNOSTI": "", 
				"OSOBENNOSTIRUS": "", 
				"RAGE": General.enemy_list[0]["RAGE"], 
				"REWARD_TEXT": "", 
			}
			General.capture_player_pos_save(self)
		elif General.collision_npc == Vector2(true, 36):
			General.enemy_collision_name = "IronMan"
			General.signal_create_fight_panel = true
			General.enemy_collision_stats = {
				"NAME": General.enemy_collision_name, 
				"NAMERUS": "Магнус Фриц", 
				"DMG": 12, 
				"HP": 800, 
				"DEF": 20, 
				"ID": 0, 
				"OSOBENNOSTI": "анти-стан", 
				"OSOBENNOSTIRUS": "", 
				"RAGE": 4, 
				"REWARD_TEXT": "", 
			}
			General.capture_player_pos_save(self)

		elif General.collision_npc == Vector2(true, 32):
			General.enemy_collision_name = "Cars"
			General.signal_create_fight_panel = true
			General.enemy_collision_stats = {
				"NAME": General.enemy_collision_name, 
				"NAMERUS": "Cars", 
				"DMG": 12, 
				"HP": 1000, 
				"DEF": 20, 
				"ID": 0, 
				"OSOBENNOSTI": "", 
				"OSOBENNOSTIRUS": "", 
				"RAGE": General.enemy_list[0]["RAGE"], 
				"REWARD_TEXT": "", 
			}
			General.capture_player_pos_save(self)

		elif General.collision_npc == Vector2(true, 33):
			General.enemy_collision_name = "cyborg"
			General.signal_create_fight_panel = true
			General.enemy_collision_stats = {
				"NAME": General.enemy_collision_name, 
				"NAMERUS": "cyborg", 
				"DMG": 12, 
				"HP": 400, 
				"DEF": 20, 
				"ID": 0, 
				"OSOBENNOSTI": "", 
				"OSOBENNOSTIRUS": "", 
				"RAGE": General.enemy_list[0]["RAGE"], 
				"REWARD_TEXT": "", 
			}
			General.capture_player_pos_save(self)


		elif General.collision_npc == Vector2(true, - 1):
			General.enemy_collision_name = "DefaultEnemy"
			General.signal_create_fight_panel = true
			General.enemy_collision_stats = {
				"NAME": General.enemy_collision_name, 
				"NAMERUS": "враг", 
				"DMG": 4, 
				"HP": 75, 
				"DEF": 20, 
				"ID": 0, 
				"OSOBENNOSTI": "", 
				"OSOBENNOSTIRUS": "", 
				"RAGE": General.enemy_list[0]["RAGE"], 
				"REWARD_TEXT": "+" + str(10 * General.global_bonus["money"]) + "$," + " +25 exp", 
			}
			General.capture_player_pos_save(self)
			
			
			





		elif General.collision_npc == Vector2(true, - 1.01):
			General.enemy_collision_name = "BullingEnemy"
			General.signal_create_fight_panel = true
			General.enemy_collision_stats = {
				"NAME": General.enemy_collision_name, 
				"NAMERUS": "хулиган", 
				"DMG": 3, 
				"HP": 30, 
				"DEF": 10, 
				"ID": 0, 
				"OSOBENNOSTI": "", 
				"OSOBENNOSTIRUS": "", 
				"RAGE": General.enemy_list[0]["RAGE"], 
				"REWARD_TEXT": "+" + "50$," + " +10 exp"
			}
			General.capture_player_pos_save(self)
		elif General.collision_npc == Vector2(true, - 1.02):
			General.enemy_collision_name = "KarsEnemy"
			General.signal_create_fight_panel = true
			General.enemy_collision_stats = {
				"NAME": General.enemy_collision_name, 
				"NAMERUS": "Карс", 
				"DMG": 8, 
				"HP": 750, 
				"DEF": 30, 
				"ID": 0, 
				"OSOBENNOSTI": "", 
				"OSOBENNOSTIRUS": "", 
				"RAGE": General.enemy_list[3]["RAGE"], 
				"REWARD_TEXT": "+2500$, + 500 ед. маст."
			}
			General.capture_player_pos_save(self)
		
		
		
		elif General.collision_npc == Vector2(true, - 2):
			General.capture_player_pos_save(self)
			Transition.change_scene("res://GeneralGameScenes/Shop.tscn", "Black")
		elif General.collision_npc == Vector2(true, - 4.4):
			General.toGameGeneral("Black", true)
		elif General.collision_npc == Vector2(true, - 4.44):
			General.capture_player_pos_save(self)
			Transition.change_scene("res://GeneralGameScenes/Rest.tscn", "Black")






		elif General.collision_npc == Vector2(true, - 3.1):
			
			if get_tree().current_scene.name == "Germany":
				General.capture_player_pos_save(self)
				Transition.change_scene("res://GeneralGameScenes/PODVAL.tscn", "Black")
			else:
				General.apply_saved_player_position(self)
				Transition.change_scene("res://GeneralGameScenes/Germany.tscn", "Black")


		elif General.collision_npc == Vector2(true, - 3.12):
			
			var GUI = get_node("/root/" + get_tree().current_scene.name + "/GUI")
			
			var da = preload("res://Scenes/MiniGame.tscn").instance()
			GUI.add_child(da)
		elif General.collision_npc == Vector2(true, - 3.13):

			var GUI = get_node("/root/" + get_tree().current_scene.name + "/GUI")
			
			var da = preload("res://Scenes/MiniGame.tscn").instance()
			GUI.add_child(da)
			da.MiniGamaSet(1)


		elif General.collision_npc == Vector2(true, - 3):
			var obt = false
			for i in range(General.houses.size()):
				if General.houses[i] == "100khouse":
					General.message_spawn("Center", "Попробуйте в следующих обновлениях на данный момент вы имете скидку 10% на покупки в магазине")
					obt = true
				else:
					obt = false
			if obt == false:
				if General.money >= 100000:
					General.message_spawn("Center", "Успешно приобретено за 100к$")
					General.money -= 100000
					General.houses.append("100khouse")
				else:
					pass
func jesus_dialog(stand):
	if stand == "Tusk":
		if General.search_id(2.2) != - 1 and General.jesus_dialog_complete == false:
			dialog_create("что?", "...", 0, 0, 0, "Если ты не уверен, то не стреляй", "Странник", "Jesus")
			General.enemy_block_all = true
			General.player_block_all = true
		elif General.search_id(2.2) == - 1:
			dialog_create("...", 0, 0, 0, 0, "Еще рано..", "Странник", "Jesus")
			General.enemy_block_all = true
			General.player_block_all = true
		elif General.search_id(2.2) != - 1 and General.jesus_dialog_complete:
			dialog_create("...", 0, 0, 0, 0, "Я уже дал тебе совет.", "Странник", "Jesus")
			General.enemy_block_all = true
			General.player_block_all = true
	elif stand == "Twoh":
			dialog_create("...", 0, 0, 0, 0, "Ты тот кто хочет достичь рая?", "Странник", "Jesus")
			General.enemy_block_all = true
			General.player_block_all = true
func arrow_activated():
	
	pass
func nail_plus():
	if General.is_invent_show == false and General.nail_count.count(1) < 10:
		pass
func position_back():
	var add_position = position_first - $YSort / Texture.global_position
	global_position -= add_position
	$YSort / Texture.global_position += add_position
	$Area2D.global_position += add_position
	$ItemBox.global_position += add_position
	$YSort / Stand.global_position += add_position
	$YSort / Node2D.global_position += add_position
	$CollisionCheck.global_position += add_position
	$HitBox.global_position += add_position
	$TuskBulletCreate.global_position += add_position
func _on_PlayerFightAnimations_animation_finished(anim_name):
	if anim_name == "PlayerDamage":
		
		General.attacked = false
		$ItemBox / CollisionShape2D.set_deferred("disabled", false)
func povorot_check(check_on_direct: bool):
	if check_on_direct == false:
		if General.enemy_position.x < General.player_pos.x and General.player_direct == "right":
			scale.x *= - 1
			General.player_direct = "left"
		elif General.enemy_position.x > General.player_pos.x and General.player_direct == "left":
			scale.x *= - 1
			General.player_direct = "right"
	else:
		if General.enemy_direct == "Left" and General.player_direct == "right":
			scale.x *= - 1
			General.player_direct = "left"
		elif General.enemy_direct == "Right" and General.player_direct == "left":
			scale.x *= - 1
			General.player_direct = "right"
func _on_PlayerFightAnimations_animation_started(anim_name):
	if anim_name == "PlayerDamage":

		$ItemBox / CollisionShape2D.set_deferred("disabled", true)
		General.dostup_combo = true
		if General.blocked == false:
			anim_player.play("Hit")
			povorot_check(false)
			General.attacked = true
			if General.player_attack_activate:
				anim_stand.play(General.stand_index + "StandDefaultAttack_Back")
		else:
			anim_player.play("BlockHit")
			povorot_check(false)
			if General.player_attack_activate:
				anim_stand.play(General.stand_index + "StandDefaultAttack_Back")
		General.player_attack_activate = false
		General.dashed = false
func preduprejenie_for_enemy_before_attack():
	var enemy = get_node("/root/" + get_tree().current_scene.name + "/YSorting/Enemy")
	connect("enemy_attacked", enemy, "pre_attack")
	emit_signal("enemy_attacked")
	disconnect("enemy_attacked", enemy, "pre_attack")
func preduprejenie_for_enemy_before_bullet():
	var enemy = get_node("/root/" + get_tree().current_scene.name + "/YSorting/Enemy")
	if General.stand_index == "TuskAct1" or General.stand_index == "TuskAct2" or General.stand_index == "TuskAct3" or General.stand_index == "TuskAct4":
		if General.nail_count.find(1) != - 1:
			connect("enemy_attacked", enemy, "pre_bullet")
			emit_signal("enemy_attacked")
			disconnect("enemy_attacked", enemy, "pre_bullet")
	else:
		connect("enemy_attacked", enemy, "pre_bullet")
		emit_signal("enemy_attacked")
		disconnect("enemy_attacked", enemy, "pre_bullet")
func dash(type):
	if General.attacked == false and General.blocked == false and General.player_attack_activate == false and General.dashed == false:
		if type == "DefaultDash" and dash_kuldown.is_stopped():
			var animation_player
			if get_tree().current_scene.name != "MorioMap":
				animation_player = get_node("/root/" + get_tree().current_scene.name + "/YSorting/PlayerFightAnimations")
			else:
				animation_player = get_node("/root/" + get_tree().current_scene.name + "/SortingY/PlayerFightAnimations")
			var animation_hor = animation_player.get_animation("PlayerDashHor")
			var animation_ver = animation_player.get_animation("PlayerDashVert")
			if dash_kuldown.is_connected("timeout", self, "do_this"):
				dash_kuldown.disconnect("timeout", self, "do_this")
			dash_kuldown.connect("timeout", self, "do_this")
			dash_kuldown.wait_time = 3
			dash_kuldown.one_shot = true
			_ensure_child_timer(dash_kuldown)
			dash_kuldown.start()
			if General.stand_number == 23:
				SoundPlay("res://Music/MIHdash.mp3")
				animation_player.playback_speed = 2
			else:
				$DASH_SOUND_EFFECT.play("DefaultDash")
				animation_player.playback_speed = 1
			if General.direct == "Left" or General.direct == "Right":
				$GhostDashEffect.wait_time = 0.025
				if General.direct == "Left":
						if dist_l.x < 175:
							animation_hor.track_set_key_value(0, 0, General.player_pos)
							animation_hor.track_set_key_value(0, 1, Vector2((General.player_pos.x - dist_l.x) + 35, General.player_pos.y))
						else:
							animation_hor.track_set_key_value(0, 0, General.player_pos)
							animation_hor.track_set_key_value(0, 1, Vector2(General.player_pos.x - 150, General.player_pos.y))
				else:
						if dist_r.x < 175:
							animation_hor.track_set_key_value(0, 0, General.player_pos)
							animation_hor.track_set_key_value(0, 1, Vector2((General.player_pos.x + dist_r.x) - 35, General.player_pos.y))
						else:
							animation_hor.track_set_key_value(0, 0, General.player_pos)
							animation_hor.track_set_key_value(0, 1, Vector2(General.player_pos.x + 150, General.player_pos.y))
				animation_player.play("PlayerDashHor")
				dash_start_kd()
			if General.direct == "Up" or General.direct == "Down":
				$GhostDashEffect.wait_time = 0.05
				if General.direct == "Up":
						if dist_t.y < 135:
							animation_ver.track_set_key_value(0, 0, General.player_pos)
							animation_ver.track_set_key_value(0, 1, Vector2(General.player_pos.x, (General.player_pos.y - dist_t.y) + 35))
						else:
							animation_ver.track_set_key_value(0, 0, General.player_pos)
							animation_ver.track_set_key_value(0, 1, Vector2(General.player_pos.x, General.player_pos.y - 100))
				else:
						if dist_b.y < 135:
							animation_ver.track_set_key_value(0, 0, General.player_pos)
							animation_ver.track_set_key_value(0, 1, Vector2(General.player_pos.x, (General.player_pos.y + dist_b.y) - 35))
						else:
							animation_ver.track_set_key_value(0, 0, General.player_pos)
							animation_ver.track_set_key_value(0, 1, Vector2(General.player_pos.x, General.player_pos.y + 100))
				animation_player.play("PlayerDashVert")
				dash_start_kd()
			General.dashed = true
			$GhostDashEffect.start()
			yield(animation_player, "animation_finished")
			General.dashed = false
			animation_player.playback_speed = 1
		elif type == "AttackDash":
			var animation_player
			if get_tree().current_scene.name != "MorioMap":
				animation_player = get_node("/root/" + get_tree().current_scene.name + "/YSorting/PlayerFightAnimations")
			else:
				animation_player = get_node("/root/" + get_tree().current_scene.name + "/SortingY/PlayerFightAnimations")
			var animation_hor = animation_player.get_animation("PlayerDashAttack")
			if General.player_direct == "left":
					if dist_l.x < 40:
						animation_hor.track_set_key_value(0, 0, General.player_pos)
						animation_hor.track_set_key_value(0, 1, Vector2((General.player_pos.x - dist_l.x) + 35, General.player_pos.y))
					else:
						animation_hor.track_set_key_value(0, 0, General.player_pos)
						animation_hor.track_set_key_value(0, 1, Vector2(General.player_pos.x - 5, General.player_pos.y))
			else:
					if dist_r.x < 40:
						animation_hor.track_set_key_value(0, 0, General.player_pos)
						animation_hor.track_set_key_value(0, 1, Vector2((General.player_pos.x + dist_r.x) - 35, General.player_pos.y))
					else:
						animation_hor.track_set_key_value(0, 0, General.player_pos)
						animation_hor.track_set_key_value(0, 1, Vector2(General.player_pos.x + 5, General.player_pos.y))
			animation_player.play("PlayerDashAttack")
			$YSort / Animations.stop(true)
			$YSort / Animations.play("Attack")
			General.dashed = true
			General.player_attack_activate = true
			General.count_attacks += 1
			General.default_attack_count += 1
		elif type == "TSDash":
			var animation_effect
			if get_tree().current_scene.name != "MorioMap":
				animation_effect = get_node("/root/" + get_tree().current_scene.name + "/YSorting/GeneralEffectAnimaion")
			else:
				animation_effect = get_node("/root/" + get_tree().current_scene.name + "/SortingY/GeneralEffectAnimaion")
			var red_effect = preload("res://Scenes/RedScreenVFX.tscn")
			if General.stand_number == 1 or General.stand_number == 2 or General.stand_number == 14 or General.stand_number == 16 or General.stand_number == 15:
				animation_effect.play("RESET")
				animation_effect.play("TheWorldDash")
				$DASH_SOUND_EFFECT.play("TC_Dash")
				
			elif General.stand_number == 8:
				var red_effect_inst = red_effect.instance()
				get_parent().get_parent().add_child(red_effect_inst)
				yield(get_tree().create_timer(0.05), "timeout")
				$DASH_SOUND_EFFECT.play("TE_Dash")
			if General.direct == "Left":
				if dist_l.x < 175:
					global_position.x = (global_position.x - dist_l.x) + 35
				else:
					global_position.x -= 150
			elif General.direct == "Right":
				if dist_r.x < 175:
					global_position.x = (global_position.x + dist_r.x) - 35
				else:
					global_position.x += 150
			elif General.direct == "Down":
				if dist_b.y < 175:
					global_position.y = (global_position.y + dist_b.y) - 35
				else:
					global_position.y += 150
			elif General.direct == "Up":
				if dist_t.y < 175:
					global_position.y = (global_position.y - dist_t.y) + 35
				else:
					global_position.y -= 150
			dash_start_kd()
		elif type == "AttackBigDash":
			var animation_player
			if get_tree().current_scene.name != "MorioMap":
				animation_player = get_node("/root/" + get_tree().current_scene.name + "/YSorting/PlayerFightAnimations")
			else:
				animation_player = get_node("/root/" + get_tree().current_scene.name + "/SortingY/PlayerFightAnimations")
			var animation_hor = animation_player.get_animation("PlayerDashAttack")
			if General.player_direct == "left":
					if dist_l.x < 70:
						animation_hor.track_set_key_value(0, 0, General.player_pos)
						animation_hor.track_set_key_value(0, 1, Vector2((General.player_pos.x - dist_l.x) + 35, General.player_pos.y))
					else:
						animation_hor.track_set_key_value(0, 0, General.player_pos)
						animation_hor.track_set_key_value(0, 1, Vector2(General.player_pos.x - 35, General.player_pos.y))
			else:
					if dist_r.x < 70:
						animation_hor.track_set_key_value(0, 0, General.player_pos)
						animation_hor.track_set_key_value(0, 1, Vector2((General.player_pos.x + dist_r.x) - 35, General.player_pos.y))
					else:
						animation_hor.track_set_key_value(0, 0, General.player_pos)
						animation_hor.track_set_key_value(0, 1, Vector2(General.player_pos.x + 35, General.player_pos.y))
			animation_player.play("PlayerDashAttack")
			if General.stand_activated == false:
				$YSort / Animations.play("AttackBig")
			else:
				if General.stand_number != 4 and General.stand_number != 5 and General.stand_number != 9 and General.stand_number != 11:
					$YSort / Animations.play("AttackBig")
				else:
					$YSort / Animations.play("AttackBigSpin")
			General.dashed = true
			General.player_attack_activate = true
			General.count_attacks += 1
			General.default_attack_count += 1
			start_kd_default_attack(true)
			yield(animation_player, "animation_finished")
			General.dashed = false
			General.player_attack_activate = false
	if General.attacked == false and General.blocked == false and General.dashed == false:
		if type == "MiniDash":
			var animation_player
			if get_tree().current_scene.name != "MorioMap":
				animation_player = get_node("/root/" + get_tree().current_scene.name + "/YSorting/PlayerFightAnimations")
			else:
				animation_player = get_node("/root/" + get_tree().current_scene.name + "/SortingY/PlayerFightAnimations")
			var animation_hor = animation_player.get_animation("PlayerDashAttack")
			if General.player_direct == "left":
					if dist_l.x < 40:
						animation_hor.track_set_key_value(0, 0, General.player_pos)
						animation_hor.track_set_key_value(0, 1, Vector2((General.player_pos.x - dist_l.x) + 35, General.player_pos.y))
					else:
						animation_hor.track_set_key_value(0, 0, General.player_pos)
						animation_hor.track_set_key_value(0, 1, Vector2(General.player_pos.x - 5, General.player_pos.y))
			else:
					if dist_r.x < 40:
						animation_hor.track_set_key_value(0, 0, General.player_pos)
						animation_hor.track_set_key_value(0, 1, Vector2((General.player_pos.x + dist_r.x) - 35, General.player_pos.y))
					else:
						animation_hor.track_set_key_value(0, 0, General.player_pos)
						animation_hor.track_set_key_value(0, 1, Vector2(General.player_pos.x + 5, General.player_pos.y))
			animation_player.play("PlayerDashAttack")
			General.dashed = true
			General.count_attacks += 1
			yield(animation_player, "animation_finished")
			General.dashed = false
func on_dash_activate():
	if General.stand_number != 8 and General.stand_number != 1 and General.stand_number != 2:
		dash("DefaultDash")
	else:
		if General.time_erase == false and General.time_stop == false:
			dash("TSDash")
		else:
			dash("DefaultDash")
func _on_GhostDashEffect_timeout():
	var animation_player
	if get_tree().current_scene.name != "MorioMap":
		animation_player = get_node("/root/" + get_tree().current_scene.name + "/YSorting/PlayerFightAnimations")
	else:
		animation_player = get_node("/root/" + get_tree().current_scene.name + "/SortingY/PlayerFightAnimations")
	if General.dashed and not General.attacked and not General.player_attack_activate and (animation_player.current_animation != "PlayerDashAttack"):
		var effect = preload("res://Scenes/DashGhostEffect.tscn").instance()
		get_parent().add_child(effect)
		effect.position = global_position
		if General.player_direct == "left":
			effect.scale.x = 1
		else:
			effect.scale.x = - 1
func block():
	var block_button = get_node("/root/" + get_tree().current_scene.name + "/GUI/Right_Less/TouchScreenButton2")
	if General.attacked == false and General.dashed == false and General.player_attack_activate == false and General.block_glush.is_stopped() and General.player_attack_activate == false:
		
		
		
		
		
		General.blocked = true
		$YSort / Animations.play("Block")
		yield(block_button, "released")
		yield(get_tree().create_timer(0.1), "timeout")
		General.blocked = false
func health_up_ge_activate():
	$AUDIO_EFFECT_STANDS.play("GoldExpHeal")
	health_up(0.25 * General.hp_max)
	start_dop_kooldown(1)
func health_up_ger_activate():
	$AUDIO_EFFECT_STANDS.play("GoldExpHeal")
	health_up(0.5 * General.hp_max)
	start_dop_kooldown(1)
func overwrite_twoh_self_activ():
	$AUDIO_EFFECT_STANDS.play("TwohSelfOverWrite")
	health_up(General.hp_max * 0.5)
	start_dop_kooldown(1)
func johny_awakening_go():
	General.global_buffs["johny_awakeng"] = true
	if General.global_buffs["johny_awakeng"] == true:
		var effect = vfx_johny_awaken.instance()
		$YSort / Stand / Stand_Texture / JohnyEffectPos.add_child(effect)
		effect.z_index = 3
		yield(get_tree().create_timer(10), "timeout")
		General.global_buffs["johny_awakeng"] = false
func tea_go():
	var tusk = 1
	$AUDIO_EFFECT_STANDS.play("TuskTea")

	var count_nail_add
	if General.stand_number == 4:
		count_nail_add = 4
		tusk = 1
	elif General.stand_number == 5:
		count_nail_add = 3
		tusk = 2
	elif General.stand_number == 9:
		count_nail_add = 3
		tusk = 3
	elif General.stand_number == 11:
		count_nail_add = 5
		tusk = 4
	health_up(5 * tusk)
	var count_zero = General.nail_count.count(0)
	if count_zero >= count_nail_add:
		for i in range(1, count_nail_add + 1):
			General.nail_count[count_zero - i] = 1
	else:
		for i in range(1, count_nail_add - count_zero):
			General.nail_count[count_zero - i] = 1

func _on_StandArea_area_entered(area):
	if area.is_in_group("Enemy"):
		$YSort / Stand / StandArea / AreaStandHitBox.set_deferred("disabled", true)
		if anim_stand.current_animation.find("StandThreeDopAttack") != - 1 and General.stand_number == 2:
			anim_stand.play("StarPlatinumStandThreeDopAttack_Back")
		if anim_stand.current_animation.find("StandSecondDopAttack") != - 1 and General.stand_number == 8:
			yield(get_tree().create_timer(0.25), "timeout")
			$YSort / Stand / Stand_Texture.frame = 14
		if $YSort / Stand / StandArea.is_in_group("overr"):
			var da = preload("res://Scenes/Effect.tscn").instance()
			get_parent().add_child(da)
			da.z_index = 99
			da.scale *= 1.6
			da.Play("OverWave")
			da.global_position = $YSort / Stand / Stand_Texture / PunchPos.global_position
		if $YSort / Stand / StandArea.is_in_group("zahvat_hg"):
			var animation_effect = get_node("/root/" + get_tree().current_scene.name + "/YSorting/GeneralEffectAnimaion")
			var da = preload("res://Scenes/Effect.tscn").instance()
			get_parent().add_child(da)
			da.z_index = 99
			da.scale *= 1.6
			da.Play("zahvat_hg")
			da.global_position = $YSort / Stand / Stand_Texture / PunchPos.global_position
			General.debuff_enemy = "HgZahvat"
			General.stand_activated = false
			$YSort / Texture / Node2D / StandAura.visible = false
			yield(get_tree().create_timer(5), "timeout")
			connect("stand_activate", self, "on_stand_activate")
			emit_signal("stand_activate")
			disconnect("stand_activate", self, "on_stand_activate")
			yield(get_tree().create_timer(0.3), "timeout")
			animation_effect.play("TheWorldDash")
			General.debuff_enemy = ""
		elif $YSort / Stand / StandArea.is_in_group("StandAttackBig"):
			var da = preload("res://Scenes/Effect.tscn").instance()
			get_parent().add_child(da)
			da.z_index = 99
			da.scale *= 1.5
			da.Play("PunchWave")
			da.global_position = $YSort / Stand / Stand_Texture / PunchPos.global_position


func time_health_up():
	if General.heart_points < 100:
		General.heart_points += 1
func fear_animation():
	fear_count += 0.8
	print(fear_count)
	$YSort / Texture / Global_buffs_anim.play("Fear")
func end_anim_check():
	var animation_enemy = get_node("/root/" + get_tree().current_scene.name + "/YSorting/FightAnimations")
	if animation_enemy.current_animation != "ChopDamage":
		anim_stand.play("KingCrimsonStandSecondDopAttack_Back")

func chop_attack_kc():
	start_dop_kooldown(2)
	stand_attack_anim("StandSecondDopAttack")
	var enemy = get_node("/root/" + get_tree().current_scene.name + "/YSorting/Enemy")
	connect("enemy_timer_start", enemy, "enemy_timer_start")
	emit_signal("enemy_timer_start")
	disconnect("enemy_timer_start", enemy, "enemy_timer_start")
	$ATTACK_SOUND.play("EPMTYPUNCH")
	General.count_attacks += 1
func overwrite_twoh_enemy_activ():
	random.randomize()
	var random_status = random.randf()
	stand_attack_anim("Overr")
	$AUDIO_EFFECT_STANDS.play("TwohSelfOverWrite")
	General.debuff_enemy = "TwohStun"
	General.enemy_block_all = true
	yield(get_tree().create_timer(5), "timeout")
	General.enemy_block_all = false
	General.debuff_enemy = ""
func zahvat_hg_enemy_activ():
	stand_attack_anim("zahvat_hg")
func barrage_ge_attack():
	if anim_stand.current_animation.find("Idle") == - 1 and anim_stand.current_animation.find("Move") == - 1:
		yield(anim_stand, "animation_finished")
	stand_attack_anim("StandSecondDopAttack")
	$BARRAGE_STANDS.play("BarrageGoldExp")
func barrage_scretro_attack():
	if anim_stand.current_animation.find("Idle") == - 1 and anim_stand.current_animation.find("Move") == - 1:
		yield(anim_stand, "animation_finished")
	stand_attack_anim("StandThreeDopAttack")
	$BARRAGE_STANDS.play("BarrageSCRetro")

func _on_MiniGameEchoes0_pressed():
	if General.stand_number == 47 and get_tree().current_scene.name == "MorioMap" and General.dialog_activate == false and General.is_invent_show == false and General.quest_panel_activate == false and General.mini_game_activate == false and General.catscene_activated == false and General.catscene_activated == false and General.player_block_all == false and General.attacked == false and General.dashed == false:
		Transition.change_scene("res://GeneralGameScenes/EchoesAct0MiniGame.tscn", "Black")
		General.capture_player_pos_save(self)
	

func barrage_arm_spawn():
	var bararm: Object = barrage_arm.instance()
	bararm.global_position = $YSort / Stand / Stand_Texture.global_position + Vector2(random.randi_range( - 3, 3), random.randi_range( - 30, 25))
	
	if General.player_direct == "left":
		bararm.start_position = $YSort / Stand / Stand_Texture.global_position - Vector2(15, 0)
		bararm.rotation_degrees = $YSort / Stand / Stand_Texture.rotation_degrees
	else:
		bararm.start_position = $YSort / Stand / Stand_Texture.global_position + Vector2(15, 0)
		bararm.rotation_degrees = - $YSort / Stand / Stand_Texture.rotation_degrees
	get_parent().add_child(bararm)
	bararm.velocity = bararm.global_position.direction_to($YSort / Stand / Stand_Texture / PunchPos.global_position)
	bararm.look_at($YSort / Stand / Stand_Texture / PunchPos.global_position)
		

func barrage_nail_spawn():
	var bararm = echoes_nail_arm.instance()
	if General.player_direct == "left": bararm.global_position = $YSort / Stand / Stand_Texture.global_position - Vector2(random.randi_range( - 10, 30), random.randi_range( - 10, 20))
	else: bararm.global_position = $YSort / Stand / Stand_Texture.global_position + Vector2(random.randi_range( - 10, 30), random.randi_range( - 10, 20))
	get_parent().add_child(bararm)

func attack_combo_dostup():
	General.dostup_combo = true
func knife_tw():
	if not General.player_attack_activate:
		General.player_attack_activate = true
		anim_player.play("Knife")
		yield(get_tree().create_timer(0.15), "timeout")
		attack_bullet(1)
func armor_scr_func():
	
	if ("NoArmor" in addition) == false:
		addition.append("NoArmor")
		General.heart_points -= 50
		$YSort / Animations / DopAnimations.play("UnArmor")
		$AUDIO_EFFECT_STANDS.play("SCRetroDisArmor")
		yield(get_tree().create_timer(0.5), "timeout")

	else:
		addition.erase("NoArmor")
		anim_player.play()
		General.heart_points += 50
		$YSort / Animations / DopAnimations.play("Armor")
		yield(get_tree().create_timer(0.5), "timeout")

func weapon_scr():
	attack_bullet(1)

	General.count_attacks += 1
func tusk2_hole_go():

	stand_attack_anim("TuskHole")
	General.count_attacks += 1

func echoes_glush_go():
	start_dop_kooldown(1)
	stand_attack_anim("StandSecondDopAttack")
	$ATTACK_SOUND.play("EPMTYPUNCH")
	General.count_attacks += 1

func start_dop_kooldown(attack_number_id: int):
	if General.dostup_combo:
		if attack_number_id == 1:
			var button_dop_attack = get_node("/root/" + get_tree().current_scene.name + "/GUI/Right_Less/TouchScreenButton3")
			connect("first_attack_kd", button_dop_attack, "first_attack_kd")
			emit_signal("first_attack_kd")
			disconnect("first_attack_kd", button_dop_attack, "first_attack_kd")
		elif attack_number_id == 2:
			var button_dop_attack = get_node("/root/" + get_tree().current_scene.name + "/GUI/Right_Less/TouchScreenButton4")
			connect("second_attack_kd", button_dop_attack, "second_attack_kd")
			emit_signal("second_attack_kd")
			disconnect("second_attack_kd", button_dop_attack, "second_attack_kd")
		elif attack_number_id == 6:
			var button_dop_attack = get_node("/root/" + get_tree().current_scene.name + "/GUI/Right_Less/TouchScreenButton4")
			connect("bd_attack_kd", button_dop_attack, "bd_attack_kd")
			emit_signal("bd_attack_kd")
			disconnect("bd_attack_kd", button_dop_attack, "bd_attack_kd")
func start_kd_default_attack(is_strength: bool):
	if General.dostup_combo or General.stand_number == 6:
		if is_strength:
			var button_dop_attack = get_node("/root/" + get_tree().current_scene.name + "/GUI/Right_Less/BigAttackTextureButton")
			connect("attack_kd_start", button_dop_attack, "attack_kd_start")
			emit_signal("attack_kd_start")
			disconnect("attack_kd_start", button_dop_attack, "attack_kd_start")
		else:
			var button_dop_attack = get_node("/root/" + get_tree().current_scene.name + "/GUI/Right_Less/TextureButton3")
			connect("attack_kd_start", button_dop_attack, "attack_kd_start")
			emit_signal("attack_kd_start")
			disconnect("attack_kd_start", button_dop_attack, "attack_kd_start")

func dash_start_kd():
	var button = get_node("/root/" + get_tree().current_scene.name + "/GUI/Right_Less/TouchScreenButton")
	connect("kd_dash_start", button, "kd_dash_start")
	emit_signal("kd_dash_start")
	disconnect("kd_dash_start", button, "kd_dash_start")
func spin_default_go():
	if not General.player_attack_activate:
		General.player_attack_activate = true
		anim_player.play("Knife")
		yield(get_tree().create_timer(0.2), "timeout")
	
		attack_bullet( - 1)
		$ATTACK_SOUND.play("EPMTYPUNCH")
		General.count_attacks += 1
func spin_infinity_go():
	attack_bullet( - 1)
	SoundPlay("res://Music/InfinitySpinBall.mp3", {"Volume_db": 15})

	$ATTACK_SOUND.play("Infinityg_spin_go")
	General.count_attacks += 1
func laser_cyborg_go():
	if General.battery_charge >= 10:
		attack_bullet( - 1)
		$ATTACK_SOUND.play("EPMTYPUNCH")
		General.count_attacks += 1
		General.battery_charge -= 10
	else:
		General.message_spawn("Center", "У вас недостаочно энергии, требуется 10")
func spin_inf_defense_go():
	General.block_type = "spin"
	$ATTACK_SOUND.play("defense_spin_go")
	yield(get_tree().create_timer(5 + General.add_time_spin), "timeout")
	General.block_type = "None"
func spin_gyro_go():
	var hp_do = General.heart_points
	if General.dialog_activate == false and General.is_invent_show == false and General.quest_panel_activate == false and General.mini_game_activate == false and General.catscene_activated == false and General.catscene_activated == false and General.player_block_all == false and General.attacked == false and General.dashed == false and General.blocked == false:
		if General.dostup_combo:
				$ATTACK_SOUND.play("SGyro")
				yield(get_tree().create_timer(4.6), "timeout")
				anim_player.play("Idle")
				if General.attacked == false and hp_do <= General.heart_points:
					attack_bullet( - 2)

func techinc_first_attack_start_kd():
	var button = get_node("/root/" + get_tree().current_scene.name + "/GUI/Right_Less/DopButton")
	connect("technic_attack_kd", button, "technic_attack_kd")
	emit_signal("technic_attack_kd")
	disconnect("technic_attack_kd", button, "technic_attack_kd")

func on_attack_activate_big():
	if General.stand_index != "None" and General.stand_index != "EhosAct0" and General.dialog_activate == false and General.is_invent_show == false and General.quest_panel_activate == false and General.mini_game_activate == false and General.catscene_activated == false and General.catscene_activated == false and General.player_block_all == false and General.attacked == false and General.dashed == false and General.blocked == false and General.stand_activated and stand_activate_activated == false:
		if General.stand_index == "EhosAct1":
			stand_attack_anim("Bull_1.5")
			General.count_attacks += 1
			start_kd_default_attack(true)
				
		elif General.stand_index != "TuskAct1" and General.stand_index != "TuskAct2" and General.stand_index != "TuskAct3":
			if General.dostup_combo:
				start_kd_default_attack(true)
				dash("MiniDash")
				$ATTACK_SOUND.play("EPMTYPUNCH")
			anim_player.play("IdleBEZ")
			stand_attack_anim("BigHit")

			if General.stand_index != "EhosAct1" and General.stand_index != "EhosAct0":
			
				if General.stand_index == "TWOH":
					SoundPlay("res://Music/TheWorldStrengthAttack.mp3")
				elif General.stand_number == 11:
					SoundPlay("res://Music/Tusk4BarrageEnd.mp3")
				elif General.stand_number == 24:
					$STRENGTH_ATTACK_SOUND.play("GoldExp")
				else:
					$STRENGTH_ATTACK_SOUND.play(General.stand_index)
			General.count_attacks += 1
		else:
			if General.dostup_combo:
				dash("AttackBigDash")
				$ATTACK_SOUND.play("EPMTYPUNCH")
	elif General.dialog_activate == false and General.is_invent_show == false and General.quest_panel_activate == false and General.mini_game_activate == false and General.catscene_activated == false and General.catscene_activated == false and General.player_block_all == false and General.attacked == false and General.dashed == false and General.blocked == false:
		if General.stand_activated == false:
			if General.dostup_combo:
				dash("AttackBigDash")
				$ATTACK_SOUND.play("EPMTYPUNCH")
			General.count_attacks += 1
		if General.stand_index == "EhosAct0" and General.stand_activated:
			if General.dostup_combo:
				dash("AttackBigDash")
				$ATTACK_SOUND.play("EPMTYPUNCH")
			General.count_attacks += 1

func dash_attack_end():
	General.dashed = false
	General.player_attack_activate = false

func bubble_saw():
	start_dop_kooldown(1)
	attack_bullet(1)
	General.count_attacks += 1

func go_beyond_bubble_saw():
	attack_bullet(2)
	start_dop_kooldown(2)
	General.count_attacks += 1

func go_beyond_bubble_saw_start():
	anim_player.play("TuskAct1Nail")
	var bubble_inst = bubble_beyound_start.instance()
	get_parent().add_child(bubble_inst)
	bubble_inst.z_index = 1
	if global_position.distance_to(General.enemy_position) < 80:
		bubble_inst.global_position = $TuskBulletCreate.global_position + Vector2(48, 0)
	else:
		bubble_inst.global_position = $TuskBulletCreate.global_position

func spin_nail_go():
	if General.dostup_combo:
		stand_attack_anim("StandThreeDopAttack")
		anim_player.play("TuskAct1Nail")
		General.count_attacks += 3

func _on_AttackArea_area_entered(area):
	if area.is_in_group("Enemy"):
		$YSort / Texture / AttackArea / AttackBoxHit.set_deferred("disabled", true)
	elif area.is_in_group("GGclone"):
		General.heart_points -= General.hp_max * 0.1

func epitafia_damage():
	if General.enemy_direct == "Left":
		yield(get_tree().create_timer(0.05), "timeout")
		if dist_enemy_r.x < 100:
			global_position.x = (General.enemy_position.x + dist_r.x) - 35
		else:
			global_position.x = General.enemy_position.x + 65
	
	elif General.enemy_direct == "Right":
		yield(get_tree().create_timer(0.05), "timeout")
		if dist_enemy_l.x < 100:
			global_position.x = (General.enemy_position.x - dist_l.x) + 35
		else:
			global_position.x = General.enemy_position.x - 65
	
	if dist_enemy_b.y > 35 and dist_enemy_t.y > 35:
		global_position.y = General.enemy_position.y
	elif dist_enemy_b.y < 35:
		global_position.y = General.enemy_position.y - 35
	elif dist_enemy_t.y < 35:
		global_position.y = General.enemy_position.y + 35
	
	yield(get_tree().create_timer(0.05), "timeout")
	povorot_check(true)

func epitafia_vfx_spawn():
	var effect = vfx_epitafia.instance()
	$YSort / Stand / Stand_Texture / EpitafiaEffectPos.add_child(effect)
	effect.z_index = 3

func za_warudo_tw():
	$AUDIO_EFFECT_STANDS.play("ZaWarudoStart")
	yield(get_tree().create_timer(12), "timeout")
	$AUDIO_EFFECT_STANDS.play("ZaWarudoEnd")

func ts_twoh():
	$AUDIO_EFFECT_STANDS.play("TwohStart")
	yield(get_tree().create_timer(20), "timeout")
	$AUDIO_EFFECT_STANDS.play("ZaWarudoEnd")

	
func shadow_tw_ts():
	$AUDIO_EFFECT_STANDS.play("ShadowTwTimestopStart")
	yield(get_tree().create_timer(9), "timeout")
	$AUDIO_EFFECT_STANDS.play("ShadowTWTimestopEnd")

func za_warudo_sp():
	$AUDIO_EFFECT_STANDS.play("StarPlatinumZaWarudoStart")
	yield(get_tree().create_timer(8), "timeout")
	$AUDIO_EFFECT_STANDS.play("ZaWarudoEnd")

func time_erase_kc():
	$AUDIO_EFFECT_STANDS.play("TimeEraseStart")
	while General.time_erase:
		yield(get_tree().create_timer(0.1), "timeout")
	$AUDIO_EFFECT_STANDS.play("TimeEraseEnd")

func barrage_tw_attack():
	if anim_stand.current_animation.find("Idle") == - 1 and anim_stand.current_animation.find("Move") == - 1:
		yield(anim_stand, "animation_finished")
	stand_attack_anim("StandThreeDopAttack")
	$BARRAGE_STANDS.play("BarrageTheWorld")
func barrage_twoh_attack():
	if anim_stand.current_animation.find("Idle") == - 1 and anim_stand.current_animation.find("Move") == - 1:
		yield(anim_stand, "animation_finished")
	stand_attack_anim("StandSecondDopAttack")
	$BARRAGE_STANDS.play("BarrageTheWorld")

func barrage_sp_attack():
	if anim_stand.current_animation.find("Idle") == - 1 and anim_stand.current_animation.find("Move") == - 1:
		yield(anim_stand, "animation_finished")
	stand_attack_anim("StandSecondDopAttack")
	$BARRAGE_STANDS.play("BarrageStarPlatinum")




func barrage_saw_attack():
	if anim_stand.current_animation.find("Idle") == - 1 and anim_stand.current_animation.find("Move") == - 1:
		yield(anim_stand, "animation_finished")
	stand_attack_anim("StandThreeDopAttack")
	$BARRAGE_STANDS.play("BarrageSoft&Wet")

func barrage_e1_attack():
	if anim_stand.current_animation.find("Idle") == - 1 and anim_stand.current_animation.find("Move") == - 1:
		yield(anim_stand, "animation_finished")
	stand_attack_anim("StandThreeDopAttack")
	
func ge_tree_spawn():
	var tree_inst = tree_ge.instance()
	if $TreeGoldExpSpawn.global_position.y + 30 < General.enemy_position.y:
		tree_inst.area_enabled = false
	else:
		tree_inst.area_enabled = true
	get_parent().add_child(tree_inst)
	tree_inst.global_position = $TreeGoldExpSpawn.global_position
	General.count_attacks += 1
func ger_tree_spawn():
	var tree_inst = tree_ge.instance()
	if $TreeGoldExpSpawn.global_position.y + 30 < General.enemy_position.y:
		tree_inst.area_enabled = false
	else:
		tree_inst.area_enabled = true
	get_parent().add_child(tree_inst)
	tree_inst.global_position = $TreeGoldExpSpawn.global_position
	General.count_attacks += 1
func twoh_light_spawn():
	SoundPlay("res://Music/TWOHlighting.mp3", {"Volume_db": 3})
	var twoh_light_inst = twoh_light.instance()
	if $TreeGoldExpSpawn.global_position.y + 30 < General.enemy_position.y:
		twoh_light_inst.area_enabled = false
	else:
		twoh_light_inst.area_enabled = true
	get_parent().add_child(twoh_light_inst)
	twoh_light_inst.global_position = $TreeGoldExpSpawn.global_position
	General.count_attacks += 1

func tusk_3_hole_go():
	if General.dostup_combo:

		General.attacked = true
		anim_player.play("TuskAct3HoleAttack")
		var effect = tusk_3_hole.instance()
		print("АТАКА!!")
		if General.enemy_direct == "Right":
			tusk_3_hole_position = General.enemy_position - Vector2(100, 60)
		else:
			tusk_3_hole_position = General.enemy_position + Vector2(100, - 60)
		effect.global_position = tusk_3_hole_position
		var pos_save = $TuskBulletCreate.position
		
		get_parent().add_child(effect)

		for i in 3:
			$TuskBulletCreate.global_position = tusk_3_hole_position
			attack_bullet(1.5)
			yield(get_tree().create_timer(0.2), "timeout")
		General.attacked = false
		$TuskBulletCreate.position = pos_save
func black_hole_save():
	if General.dostup_combo:
		
		
		var effect = tusk_4_hole.instance()
		tusk_4_hole_position = General.player_pos
		effect.global_position = tusk_4_hole_position
		get_parent().add_child(effect)
		$YSort / Animations / DopAnimations.play("InHoleTusk")
		yield($YSort / Animations / DopAnimations, "animation_finished")
		$".".visible = false
		if General.techic_number == 2:
			yield(get_tree().create_timer(5), "timeout")
			health_up(General.heart_points * 0.5)
		if General.techic_number != 2:
			yield(get_tree().create_timer(3), "timeout")
			health_up(General.heart_points * 0.25)
		var effectes = tusk_4_hole.instance()
		tusk_4_hole_position_2 = General.player_pos
		effectes.global_position = tusk_4_hole_position_2
		get_parent().add_child(effectes)
		$".".visible = true
		$YSort / Animations / DopAnimations.play("ExitHoleTusk")
		yield($YSort / Animations / DopAnimations, "animation_finished")
		

func tusk_3_bd_go():
	if General.dostup_combo:
		stand_attack_anim("StandThreeDopAttack")
		anim_player.play("TuskAct1Nail")
		General.count_attacks += 1
	
func Attack(Attack):
	if General.dostup_combo:
		if Attack == "TuskAct3bd":
			stand_attack_anim("NailTuskMega")
			anim_player.play("TuskAct1Nail")
			General.count_attacks += 1
		elif Attack == "EA1_bd":
			General.enemy_block_all = true
			General.player_block_all = true
	
			$"../../GUI".visible = false
			BlackLinesVertical.start_lines()
			
			yield(get_tree().create_timer(2.5), "timeout")
			General.SoundPlay("res://Music/EggDestroyEffect.mp3", {"Volume_db": 5})
			
			var da = Sprite.new()
			da.texture = load("res://Textures/Details/EchoesEggCracks.png")
			da.hframes = 2
			$YSort / Stand / Stand_Texture.add_child(da)
			yield(get_tree().create_timer(1.0), "timeout")
			General.SoundPlay("res://Music/EggDestroyEffect.mp3", {"Volume_db": 5})
			da.frame = 1
			yield(get_tree().create_timer(1.0), "timeout")
			General.SoundPlay("res://Music/EggDestroyEffect.mp3", {"Volume_db": 5})
			da.queue_free()
			General.stand_number = 6
			if true:
				var da1 = preload("res://Scenes/Particles.tscn").instance()
				get_parent().add_child(da1)
				da1.Play("Egg")
				da1.scale *= 0.75
				da1.global_position = $YSort / Stand / Stand_Texture.global_position

				da1.z_index = 10
			
			yield(get_tree().create_timer(1.5), "timeout")
			$"../../GUI".visible = true
			BlackLinesVertical.end_lines()
			
			General.player_block_all = false
			yield(get_tree().create_timer(1.5), "timeout")
			General.enemy_block_all = false
			
		elif Attack == "LV":
			var da = Sprite.new()
			da.offset = Vector2( - 110, 18)
			da.texture = load("res://Textures/Others/LasersVampire.png")
			$YSort / Texture.add_child(da)
			da.position = Vector2(1, - 42)
			da.scale.x = 0
			
			
			
			var AveMariaaa = Area2D.new()
			var NuclearBomb_hvasan_31 = CollisionShape2D.new()
			var Ovogadro = RectangleShape2D.new()
			Ovogadro.extents = Vector2(200, 10)
			NuclearBomb_hvasan_31.shape = Ovogadro
			NuclearBomb_hvasan_31.disabled = true
			AveMariaaa.add_child(NuclearBomb_hvasan_31)
			NuclearBomb_hvasan_31.position = Vector2( - 193, - 40)
			$YSort / Texture.add_child(AveMariaaa)
			AveMariaaa.add_to_group("LV")
			NuclearBomb_hvasan_31.disabled = false

			
			
			
			
			
			
			for i in 10:
				da.scale.x += 0.2
				yield(get_tree().create_timer(0.05), "timeout")
			for i in 5:
				da.scale.y -= 0.2
				yield(get_tree().create_timer(0.05), "timeout")
			NuclearBomb_hvasan_31.queue_free()
			da.queue_free()
			
			
			
		elif Attack == "R_L":
				General.player_block_all = true
				General.SoundPlay("res://Music/RechargeWeaponRevolver.mp3")
				yield(get_tree().create_timer(0.8), "timeout")
				
				var AveMariaaa = Area2D.new()
				var NuclearBomb_hvasan_31 = CollisionShape2D.new()
				var Ovogadro = RectangleShape2D.new()
				Ovogadro.extents = Vector2(0, 10)
				NuclearBomb_hvasan_31.shape = Ovogadro
				NuclearBomb_hvasan_31.disabled = true
				AveMariaaa.add_child(NuclearBomb_hvasan_31)
				NuclearBomb_hvasan_31.position = Vector2( - 400, - 40)
				
				add_child(AveMariaaa)
				AveMariaaa.add_to_group("R_L")
				NuclearBomb_hvasan_31.disabled = false
				
				
				
				
				
				
				
				
				
				
				
				General.SoundPlay("res://Music/ImpactHitShot.wav")
				var Snikers = Node2D.new()
				var da = ColorRect.new()
				Snikers.add_child(da)
				add_child(Snikers)
				Snikers.position = Vector2( - 1, - 51)
				da.rect_size = Vector2(0, 9)
				da.rect_rotation = 180

				
				Snikers.z_index = 99
				General.GGPlayer.CameraShake(0.3, 25, 25)
				
				for i in 5:
					yield(get_tree().create_timer(0.02), "timeout")
					da.rect_size.x += 190
					Ovogadro.extents.x += 80
















				AveMariaaa.queue_free()
				for i in 10:
					yield(get_tree().create_timer(0.02), "timeout")
					da.rect_size.y -= 9.0 / 10
					da.rect_position.y -= 9.0 / 20
				General.player_block_all = false
					
				

				Snikers.queue_free()
		elif Attack == "C_Laser":
			var da = Sprite.new()
			da.offset = Vector2( - 110, 18)
			da.texture = load("res://Textures/Others/LasersVampire.png")
			$YSort / Texture.add_child(da)
			da.position = Vector2(1, - 42)
			da.scale.x = 0
			var AveMariaaa = Area2D.new()
			var NuclearBomb_hvasan_31 = CollisionShape2D.new()
			var Ovogadro = RectangleShape2D.new()
			Ovogadro.extents = Vector2(200, 10)
			NuclearBomb_hvasan_31.shape = Ovogadro
			NuclearBomb_hvasan_31.disabled = true
			AveMariaaa.add_child(NuclearBomb_hvasan_31)
			NuclearBomb_hvasan_31.position = Vector2( - 193, - 40)
			$YSort / Texture.add_child(AveMariaaa)
			AveMariaaa.add_to_group("C_L")
			NuclearBomb_hvasan_31.disabled = false
			
			for i in 5:
				da.scale.x += 0.4
				yield(get_tree().create_timer(0.05), "timeout")
			da.scale.y = 0
			while ("C_Laser" in General.Addition) and General.Addition["C_Charge"] > 0:
				General.Addition["C_Charge"] -= 20.0 * 0.2
				General.Addition["C_Worched"] += 20.0 * 0.2
				for i in 2:
					da.scale.y -= 0.3
					yield(get_tree().create_timer(0.02), "timeout")
				NuclearBomb_hvasan_31.disabled = false
				
				for i in 2:
					da.scale.y += 0.3
					yield(get_tree().create_timer(0.02), "timeout")
				NuclearBomb_hvasan_31.disabled = true
			NuclearBomb_hvasan_31.queue_free()
			da.queue_free()
		elif Attack == "C_Gatling":
			var raycast = $YSort / Texture / RayCast2D
			raycast.enabled = true


			var AveMariaaa = Area2D.new()
			var NuclearBomb_hvasan_31 = CollisionShape2D.new()
			var Ovogadro = RectangleShape2D.new()
			
			Ovogadro.extents = Vector2(200, 1)
			NuclearBomb_hvasan_31.shape = Ovogadro
			NuclearBomb_hvasan_31.disabled = true
			AveMariaaa.add_child(NuclearBomb_hvasan_31)
			NuclearBomb_hvasan_31.position = Vector2( - 193, - 9)
			$YSort / Texture.add_child(AveMariaaa)
			AveMariaaa.add_to_group("C_Gatling")

			
			
			
			
			
			
			var JojoPose = Sprite.new()
			JojoPose.texture = load("res://Textures/Others/CyborgGatling.png")
			JojoPose.offset.x = 14
			JojoPose.scale = Vector2(0, 1.4)
			$YSort / Texture / Equips.add_child(JojoPose)
			JojoPose.position = Vector2( - 3, - 8)


			var KonoDioDa = Sprite.new()
			KonoDioDa.texture = load("res://Textures/Others/ShotGunEffectFire.png")
			KonoDioDa.position.x = 14

			JojoPose.add_child(KonoDioDa)

			KonoDioDa.visible = false
			
			
			for i in 10:
				JojoPose.scale.x -= 0.14

				yield(get_tree().create_timer(0.05), "timeout")
			
			while ("C_Gatling" in General.Addition) and General.Addition["C_bullets"] > 0:
				yield(get_tree().create_timer(0.05), "timeout")
				General.Addition["C_bullets"] -= 1
				KonoDioDa.visible = true
				Attack("BulletEff")

				raycast.force_raycast_update()
				General.SoundPlay("res://Music/WeaponShotRevolver.mp3")
				NuclearBomb_hvasan_31.disabled = false
				yield(get_tree().create_timer(0.03), "timeout")
				KonoDioDa.visible = false
				yield(get_tree().create_timer(0.02), "timeout")
				
				NuclearBomb_hvasan_31.disabled = true
			NuclearBomb_hvasan_31.queue_free()
			JojoPose.queue_free()
		elif Attack == "BulletEff":
				var da = $TextureRect.duplicate()
				var Povar = Node2D.new()
				var Paravozik: TextureRect = da.duplicate()
				Povar.z_index = 99
				Povar.add_child(Paravozik)
				Paravozik.visible = true
				Paravozik.rect_position.y = - 44 + rand_range( - 4, 4)




				Paravozik.rect_position.x = - 35

				
				Paravozik.rect_scale.x = 0
				Paravozik.rect_scale.y = 0.02
				add_child(Povar)
				
				

				
				
				
				
				
				
				
				

				for i in 3:
					Paravozik.rect_scale.x += (1.0 / 3.0)
					yield(get_tree().create_timer(0.02), "timeout")
				var Rad = deg2rad(Paravozik.rect_rotation)
				var Degrees = Vector2(cos(Rad), sin(Rad))
				for i in 8:
					Paravozik.rect_position += Degrees * 40
					yield(get_tree().create_timer(0.02), "timeout")
				for i in 5:
					Paravozik.rect_scale.y -= 0.01 / 5.0
					yield(get_tree().create_timer(0.02), "timeout")
				Povar.queue_free()
		elif Attack == "TripleNails":
			stand_attack_anim("TuskNailTriple")
			anim_player.play("TuskAct1Nail")
			General.count_attacks += 3
		elif Attack == "Scorpio":
			SoundPlay("res://Music/GoldExpEffect.mp3")
			var da = preload("res://Scenes/AutoMoveAttack.tscn").instance()
			get_parent().add_child(da)
			da.global_position = global_position + Vector2(50, 0)
		elif Attack == "GERstone":
			stand_attack_anim("GERstone")
		elif Attack == "GravityRight":
			SoundPlay("res://Music/PucciCMoonVoice.mp3", {"Volume_db": 12})
			var enemy = get_node("/root/" + get_tree().current_scene.name + "/YSorting/Enemy")
			for i in [Vector2(150, 0), Vector2( - 150, 0), Vector2(0, - 150)]:
				var h = preload("res://Scenes/Hieroglyph.tscn").instance()
				get_parent().add_child(h)
				h.scale *= 1.5
				h.global_position = General.player_pos + i
				h.get_node("AnimationPlayer").play("!")
				yield(get_tree().create_timer(0.3), "timeout")
			for i in 20:
				for g in 4:
					
					enemy.global_position.x += 3
					yield(get_tree().create_timer(0.05), "timeout")
				var da = preload("res://Scenes/Metior.tscn").instance()
				get_parent().add_child(da)
				da.global_position = global_position + Vector2( - 600, rand_range( - 200, 200))
		elif Attack == "StarFinger":
			stand_attack_anim("StarFinger")
			$AUDIO_EFFECT_STANDS.play("StarPlatinumStarFinger")
			General.count_attacks += 1
		elif Attack == "CMoonEver":
			stand_attack_anim("ChopCMoon")
			SoundPlay("res://Music/UshaVoice.mp3")
			SoundPlay("res://Music/HitStartEpic.mp3")
			General.count_attacks += 1
		elif Attack == "MIHchop":
			stand_attack_anim("ChopCMoon")

			SoundPlay("res://Music/HitStartEpic.mp3")
			General.count_attacks += 1
		elif Attack == "ChopKC":
			start_dop_kooldown(2)
			stand_attack_anim("KC_Chop")
			var enemy = get_node("/root/" + get_tree().current_scene.name + "/YSorting/Enemy")
			connect("enemy_timer_start", enemy, "enemy_timer_start")
			emit_signal("enemy_timer_start")
			disconnect("enemy_timer_start", enemy, "enemy_timer_start")
			$ATTACK_SOUND.play("EPMTYPUNCH")
			General.count_attacks += 1
		elif Attack == "EchoesGlush":
			start_dop_kooldown(1)
			stand_attack_anim("NailTuskMega")
			$ATTACK_SOUND.play("EPMTYPUNCH")
			General.count_attacks += 1
		elif Attack == "WoU_defence":
			
			SoundPlay("res://Music/GERsoundEffect.mp3")
			General.Addition["WoU"] = true
			yield(get_tree().create_timer(10.0), "timeout")
			General.Addition.erase("WoU")
		elif Attack == "WoU_NoLucky":
			
			
					
			var Enemy: Object
			for i in get_parent().get_children():
				if i.name.find("Enemy") == 0:
					Enemy = i
			
			
			
			
			SoundPlay("res://Music/WoU_Voice1.mp3")
			yield(get_tree().create_timer(1.0), "timeout")
			
			var da = Sprite.new()
			da.texture = load("res://Textures/RoundEchoesEffect.png")
			
			
			
			

			CameraShake(0.4, 30, 50)
			
			Enemy.health -= 20
			
			
			
			General.enemy_block_all = true
			for i in 5:
				Enemy.get_node("Sprite").rotation_degrees += 18

				
				yield(get_tree().create_timer(0.03), "timeout")

			Enemy.add_child(da)
			SoundPlay("res://Music/HitEpicPau.mp3")
			da.scale *= 0.4

			for i in 20:
				da.scale *= 1.1
				da.modulate.a -= 0.05
				
				yield(get_tree().create_timer(0.05), "timeout")
			da.queue_free()
			yield(get_tree().create_timer(3.0), "timeout")
			General.enemy_block_all = false
			Enemy.get_node("Sprite").rotation_degrees = 0
		elif Attack == "GERzero":
			SoundPlay("res://Music/GERsoundEffect.mp3")
			
			
			$"../../GUI".visible = false
			BlackLinesVertical.start_lines()
			
			General.player_block_all = true
			General.enemy_block_all = true
			
			var Enemy: Object
			for i in get_parent().get_children():
				if i.name.find("Enemy") == 0:
					Enemy = i
			
			var da: Sprite = Enemy.get_node("Sprite").duplicate()
			for g in da.get_children():
				g.queue_free()
			var Clones: Array = []
			for i in 6:
				yield(get_tree().create_timer(0.9), "timeout")
				var clone: Sprite = da.duplicate()
				Enemy.add_child(clone)
				clone.position.x += (i * 35) + 35
				Clones.append(clone)
			yield(get_tree().create_timer(1.9), "timeout")
			for i in Clones:
				i.queue_free()
			
			$"../../GUI".visible = true
			BlackLinesVertical.end_lines()
			
			General.player_block_all = false
			yield(get_tree().create_timer(3.9), "timeout")
			General.enemy_block_all = false
		elif Attack == "TuskHoleSave":
			
			
			
			
			
			if General.nail_count.find(1) != - 1:
				General.nail_timer_start()
				for i in range(General.nail_count.size()):
					if General.nail_count[i] == 1:
						General.nail_count[i] = 0
						break
			else:
				General.message_spawn("Center", "У вас недостаточно ногтей")
				return
			$ItemBox / CollisionShape2D.disabled = true
			

			SoundPlay("res://Music/BlackHoleTuskAct2.mp3")
			SoundPlay("res://Music/NailDamage.mp3")
			
			var effect = tusk_4_hole.instance()
			tusk_4_hole_position = General.player_pos
			effect.global_position = tusk_4_hole_position
			get_parent().add_child(effect)
			$YSort / Animations / DopAnimations.play("InHoleTusk")
			General.stable.append("hide")
			yield(get_tree().create_timer(0.3), "timeout")
			SoundPlay("res://Music/EmptyPunch.mp3")
			yield($YSort / Animations / DopAnimations, "animation_finished")
			$".".visible = false
			if General.techic_number == 2:
				yield(get_tree().create_timer(5), "timeout")
				health_up(General.heart_points * 0.5)
			if General.techic_number != 2:
				yield(get_tree().create_timer(3), "timeout")
				health_up(General.heart_points * 0.25)
			var effectes = tusk_4_hole.instance()
			tusk_4_hole_position_2 = General.player_pos
			effectes.global_position = tusk_4_hole_position_2
			get_parent().add_child(effectes)
			General.stable.erase("hide")
			$YSort / Animations / DopAnimations.play("ExitHoleTusk")
			yield(get_tree(), "idle_frame")
			$".".visible = true
			$ItemBox / CollisionShape2D.disabled = false
			yield($YSort / Animations / DopAnimations, "animation_finished")
		elif Attack == "d4cHIDE":
			
			$ItemBox / CollisionShape2D.disabled = true
			
			
			

			SoundPlay("res://Music/EmptyPunch.mp3")
			



			$Light2D.visible = false
			SoundPlay("res://Music/FlagWindD4C.mp3")

			$YSort / Animations / DopAnimations.play("InFlag")
			yield(get_tree().create_timer(0.1), "timeout")
			
			yield($YSort / Animations / DopAnimations, "animation_finished")
			visible = false
			General.stable.append("hide")
			yield(get_tree().create_timer(5), "timeout")
			SoundPlay("res://Music/FlagWindD4C.mp3")
			General.stable.erase("hide")
			yield(get_tree().create_timer(0.1), "timeout")


			
			$YSort / Animations / DopAnimations.play("ExitFlag")
			yield(get_tree(), "idle_frame")
			
			$".".visible = true
			$ItemBox / CollisionShape2D.disabled = false
			yield($YSort / Animations / DopAnimations, "animation_finished")
			$Light2D.visible = true
		elif Attack == "GERstart":
			stand_attack_anim("GERstart")
			yield(get_tree().create_timer(1), "timeout")
			if not ("CutScene" in General.Addition):
				General.BeatDownCharge = 300
		elif Attack == "WoU_bd":
			SoundPlay("res://Music/WoU_Voice2.mp3")
			var zoom_save = General.camera_scale.x
			var camera_pos_save = $YSort / Camera2D.global_position

			BlackLinesVertical.start_lines()
			General.Addition["CutScene"] = true
			General.attacked = true
			General.enemy_block_all = true
			$"../../GUI".visible = false
			var Enemy
			for i in get_parent().get_children():
				if i.name.find("Enemy") == 0:
					Enemy = i




			
			
			yield(get_tree().create_timer(0.4), "timeout")
			CameraMove(Enemy.global_position + Vector2(0, - 50), 0.1, 7)
			CameraZoom(0.7, 1, 0.5)


			
			
			yield(get_tree().create_timer(2.6), "timeout")
			
			Enemy.get_node("Sprite").rotation_degrees = 0
			

			

			
			if true:
				var da11 = ColorRect.new()
				da11.rect_size = Vector2(999, 999)
				da11.rect_position = Vector2( - 999, - 999)
				da11.rect_scale *= 999
				da11.color = Color(1, 0, 0)
				
				Transition.add_child(da11)
				for i in 20:
					da11.color.a -= 0.05
					yield(get_tree().create_timer(0.05), "timeout")
				da11.queue_free()
			
			
			
			var da = Sprite.new()
			da.texture = load("res://Textures/Details/Car.png")
			da.scale *= 1.5
			get_parent().add_child(da)
			da.global_position = Enemy.global_position + Vector2( - 500, - 45)
			CameraZoom(0.7, 0.5, 0.5)
			for i in 50:
				yield(get_tree().create_timer(0.02), "timeout")
				da.global_position.x += 20
				if i == 18:
					SoundPlay("res://Music/ImpactHitShot.wav")
					General.default_damage(Enemy, "lt", 30, 6, true, false)
					var da1 = preload("res://Scenes/Particles.tscn").instance()
					Enemy.add_child(da1)
					da1.Play("Blood")
					da1.position.y -= 50
					da1.z_index = 10
					CameraZoom(1.0, 0.5, 0.5)
			
			da.queue_free()
			yield(get_tree().create_timer(1.3), "timeout")
			

			
			
			BlackLinesVertical.end_lines()
			General.Addition.erase("CutScene")
			General.attacked = false

			$"../../GUI".visible = true
			General.arm_barrage_count = 0
			visible = true
			
			CameraMove(camera_pos_save, 0.5, 1)
			












			
			
			
			
			yield(get_tree().create_timer(4.3), "timeout")
			General.enemy_block_all = false
		elif Attack == "GER_bd":
			SoundPlay("res://Music/GER_BeatDown.mp3", {"Volume_db": 10})
			var zoom_save = General.camera_scale.x
			var camera_pos_save = $YSort / Camera2D.global_position

			BlackLinesVertical.start_lines()
			General.Addition["CutScene"] = true
			General.attacked = true
			General.enemy_block_all = true
			$"../../GUI".visible = false
			var Enemy
			for i in get_parent().get_children():
				if i.name.find("Enemy") == 0:
					Enemy = i
			if General.player_direct == "right":
				Enemy.global_position = global_position + Vector2(100, 0)
			else:
				Enemy.global_position = global_position + Vector2( - 100, 0)
			
			
			yield(get_tree().create_timer(0.4), "timeout")
			CameraMove(Enemy.global_position + Vector2(0, - 50), 0.1, 7)
			CameraZoom(0.7, 1, 0.5)

			yield(get_tree().create_timer(1.4), "timeout")
			StandMove(Enemy.global_position, 0.5, 1.2)
			yield(get_tree().create_timer(0.2), "timeout")
			anim_stand.play("Hit")
			anim_stand.playback_speed = 2
			yield(get_tree().create_timer(0.7), "timeout")
			anim_stand.stop()

			Enemy.povorot_reset()
			
			
			General.arm_barrage_count = - 200
			General.barrage_activate = true
			
			anim_stand.playback_speed = 1
			anim_stand.play("Barrage")
			yield(get_tree().create_timer(8.7), "timeout")

			
			
			
			General.barrage_activate = false
			anim_stand.play("Hit")
			General.default_damage(Enemy, "lt", 10, 6, true, false, true, 150)
			
			for i in 10:
				Enemy.get_node("Sprite").rotation_degrees += 9
				
				yield(get_tree().create_timer(0.05), "timeout")
				CameraMove(Enemy.global_position + Vector2(0, - 50), 1, 0.05)
			
			
			if true:
				var h = preload("res://Scenes/Hieroglyph.tscn").instance()
				Enemy.get_parent().add_child(h)
				if Enemy.global_position.x > General.player_pos.x:
					h.global_position = Enemy.global_position + Vector2(50, - 60)
				else:
					h.global_position = Enemy.global_position + Vector2( - 50, - 60)
				h.get_node("AnimationPlayer").play("Mega")
			
			
			yield(get_tree().create_timer(0.9), "timeout")
			
			if General.player_direct == "right":
				StandMove($YSort.global_position + Vector2(39, 37), 2.5, 1)
			else:
				StandMove($YSort.global_position + Vector2( - 39, 37), 2.5, 1)
			
			
			
			
			
			yield(get_tree().create_timer(1.0), "timeout")
			
			Enemy.get_node("Sprite").rotation_degrees = 0
			
			SoundPlay("res://Music/GEReffect2.mp3")
			
			visible = false
			
			if true:
				var da11 = ColorRect.new()
				da11.rect_size = Vector2(999, 999)
				da11.rect_position = Vector2( - 999, - 999)
				da11.rect_scale *= 999
				
				Transition.add_child(da11)
				for i in 20:
					da11.color.a -= 0.05
					yield(get_tree().create_timer(0.05), "timeout")
				da11.queue_free()
			
			
			
			var da = Sprite.new()
			da.texture = load("res://Textures/Details/Car.png")
			da.scale *= 1.5
			get_parent().add_child(da)
			da.global_position = Enemy.global_position + Vector2( - 500, - 45)
			CameraZoom(0.7, 0.5, 0.5)
			for i in 50:
				yield(get_tree().create_timer(0.02), "timeout")
				da.global_position.x += 20
				if i == 18:
					var da1 = preload("res://Scenes/Particles.tscn").instance()
					Enemy.add_child(da1)
					da1.Play("Blood")
					da1.position.y -= 50
					da1.z_index = 10
					CameraZoom(1.0, 0.5, 0.5)
			
			da.queue_free()
			yield(get_tree().create_timer(1.3), "timeout")
			

			
			
			BlackLinesVertical.end_lines()
			General.Addition.erase("CutScene")
			General.attacked = false

			$"../../GUI".visible = true
			General.arm_barrage_count = 0
			visible = true
			
			CameraMove(camera_pos_save, 0.5, 1)
			
			if true:
				SoundPlay("res://Music/GEReffect2.mp3")
				var da11 = ColorRect.new()
				da11.rect_size = Vector2(999, 999)
				da11.rect_position = Vector2( - 999, - 999)
				da11.rect_scale *= 999
				
				Transition.add_child(da11)
				for i in 20:
					da11.color.a -= 0.05
					yield(get_tree().create_timer(0.05), "timeout")
				da11.queue_free()
			
			
			
			
			yield(get_tree().create_timer(4.3), "timeout")
			General.enemy_block_all = false
		elif Attack == "GoldNailDa":
			




			
			
			
			var Enemy
			for i in get_parent().get_children():
				if i.name.find("Enemy") == 0:
					Enemy = i
			$"../../GUI".visible = false
			BlackLinesVertical.start_lines()
			Enemy.attacked = true
			

			SoundPlay("res://Music/PerfectGoldSpinEnergyVoice.mp3")
			var allEffs = []
			var dada = Node2D.new()
			$YSort / Texture.add_child(dada)
			for i in 4:
				var da = Sprite.new()
				da.texture = load("res://Textures/Details/SpinPlayerEff.png")
				da.hframes = 2
				da.vframes = 2
				da.frame = i
				da.modulate.a = 0
				da.set_light_mask(32)
				allEffs.append(da)
				dada.add_child(da)
			var l: Light2D = Light2D.new()
			l.texture = load("res://Textures/MaskDaTusk.png")
			l.energy = 0.5


			l.set_item_cull_mask(32)
			l.scale = Vector2(3, 10)
			dada.add_child(l)
			l.position = Vector2(42, - 8)
			var dafa = range( - 20, 20)
			dafa.append_array(range( - 20, 0))
			var zoom_save = General.camera_scale
			CameraZoom(0.5, 0.3, 2)
			
			for i in (dafa):
				
				l.position.x += 16 / (i + 0.8)
				for k in allEffs.size():
					var das = float(int(i >= 0) - int(i < 0))
					allEffs[k].modulate.a += 0.1
				
					allEffs[k].position.y += float(int(k % 2 == 0) - int(k % 2 != 0)) * das * 0.2
				yield(get_tree().create_timer(0.03), "timeout")

			

			yield(get_tree().create_timer(0.3), "timeout")
			CameraZoom(zoom_save.x, 0.5, 0.3)
			yield(get_tree().create_timer(0.1), "timeout")
			anim_player.play("TuskAct1Nail")
			General.attacked = true
			BulletAttack(1)
			var t = Sprite.new()
			t.texture = load("res://Textures/Details/NailShotEff.png")
			add_child(t)
			t.global_position = $TuskBulletCreate.global_position
			t.scale *= 0
			
			
			for i in 5:
				t.scale += Vector2(0.2, 0.2)
				yield(get_tree().create_timer(0.02), "timeout")
			SoundPlay("res://Music/ImpactHitShot.wav")
			
			var h = preload("res://Scenes/Hieroglyph.tscn").instance()
			h.scale *= 2
			get_parent().add_child(h)
			if General.direct == "Right":
				h.global_position = $TuskBulletCreate.global_position + Vector2(50, - 35)
			else:
				h.global_position = $TuskBulletCreate.global_position + Vector2( - 50, - 35)
			h.get_node("AnimationPlayer").play("Mega")
			
			yield(get_tree().create_timer(0.05), "timeout")
			Enemy.attacked = false
			$ImpactDa.modulate.a = 1
			$ImpactDa.visible = true
			
			dada.queue_free()
			
			CameraShake(0.4, 10, 60)
			CameraShake(0.2, 50, 20)
			yield(get_tree().create_timer(0.1), "timeout")
			for i in 5:
				$ImpactDa.modulate.a -= 0.2
				yield(get_tree().create_timer(0.02), "timeout")
			$ImpactDa.visible = false
			yield(anim_player, "animation_finished")
			General.attacked = false
			yield(get_tree().create_timer(0.1), "timeout")
			BlackLinesVertical.end_lines()
			$"../../GUI".visible = true
			for i in 5:
				t.scale -= Vector2(0.2, 0.2)
				yield(get_tree().create_timer(0.02), "timeout")
			t.queue_free()
		elif Attack == "C-Moon_Jump":
			var zoom_save = General.camera_scale.x
			var camera_pos_save = $YSort / Camera2D.global_position

			CameraZoom(1.5, 1.0, 0.2)
			SoundPlay("res://Music/HitStartEpic.mp3")
			var Enemy
			for i in get_parent().get_children():
				if i.name.find("Enemy") == 0:
					Enemy = i
			for i in 15:
				Enemy.global_position.y -= 12 / (1.0 + (i * 0.3))
				yield(get_tree().create_timer(0.02), "timeout")
			CameraZoom(zoom_save, 1.0, 0.2)
			for i in 7:
				Enemy.global_position.y += 24 / (1.0 + (i * 0.3))
				yield(get_tree().create_timer(0.02), "timeout")
			SoundPlay("res://Music/HitEpicPau.mp3")
			CameraShake(0.2, 10, 60)
			var da = preload("res://Scenes/Effect.tscn").instance()
			get_parent().add_child(da)
			da.z_index = 99
			da.scale *= 1.9
			da.rotation_degrees = 90
			da.Play("PunchWave")
			da.global_position = Enemy.global_position
			var h = preload("res://Scenes/Hieroglyph.tscn").instance()
			Enemy.get_parent().add_child(h)
			if Enemy.global_position.x > General.player_pos.x:
					h.global_position = Enemy.global_position + Vector2(50, - 60)
			else:
					h.global_position = Enemy.global_position + Vector2( - 50, - 60)
			h.get_node("AnimationPlayer").play("Pau")
		elif Attack == "revolver":
			General.player_attack_activate = true
			stand_attack_anim("revolver")
		elif Attack == "emerald_splash":
			General.player_attack_activate = true
			stand_attack_anim("emerald_splash")
			
		elif Attack == "InfinitySpinEnemy":
			anim_player.play("IdleBEZ")

			General.attacked = true
			
			General.Addition["CutScene"] = true
			
			
			
			var Enemy
			for i in get_parent().get_children():
				if i.name.find("Enemy") == 0:
					Enemy = i
			
			if (global_position.x < Enemy.global_position.x) and General.player_direct == "left":
				scale.x *= - 1
				General.player_direct = "right"
			elif (global_position.x > Enemy.global_position.x) and General.player_direct == "right":
				scale.x *= - 1
				General.player_direct = "left"
			
			
			
			var zoom_save = General.camera_scale.x
			var camera_pos_save = $YSort / Camera2D.global_position

			CameraZoom(0.4, 0.5, 1)
			CameraMove(global_position + Vector2(0, - 20), 0.5, 2)
			

			
			
			$"../../GUI".visible = false
			BlackLinesVertical.start_lines()

			GeneralMusicPlayer.theme_resong("JonnyTheme")
			SoundPlay("res://Music/HontonyJonnyVoice.mp3")
			yield(get_tree().create_timer(1.0), "timeout")

			
			CameraMove(global_position + Vector2(0, - 80), 0.5, 4)
			
			yield(get_tree().create_timer(3.0), "timeout")

			
			var h1 = preload("res://Scenes/Hieroglyph.tscn").instance()
			Enemy.get_parent().add_child(h1)
			if Enemy.global_position.x > General.player_pos.x:
					h1.global_position = global_position + Vector2(50, - 60)
			else:
					h1.global_position = global_position + Vector2( - 50, - 60)
			h1.get_node("AnimationPlayer").play("do")
			
			
			
			yield(get_tree().create_timer(3.0), "timeout")
			anim_player.play("Tudooo")


			yield(get_tree().create_timer(0.8), "timeout")

			
			
			
			CameraMove(Enemy.global_position + Vector2(0, - 30), 0.5, 0.5)
			
			
			CameraZoom(0.7, 0.5, 0.5)


			GeneralMusicPlayer.volume_db = 10
			
			
			General.arm_barrage_count = - 200
			General.barrage_activate = true
			
			yield(get_tree().create_timer(0.4), "timeout")
			StandMove(Enemy.global_position, 0.5, 1.2)
			yield(get_tree().create_timer(0.8), "timeout")

			Enemy.povorot_reset()

			anim_stand.play("Barrage")
			

			SoundPlay("res://Music/Tusk4Barrage.mp3")
			var h = preload("res://Scenes/Hieroglyph.tscn").instance()
			get_parent().add_child(h)
			h.global_position = Enemy.global_position
			h.get_node("AnimationPlayer").play("Go")
			yield(get_tree().create_timer(0.5), "timeout")
			Enemy.attacked = true
			General.arm_barrage_count = - 200
			BlackLinesVertical.get_node("Control/Eff").visible = true
			for i in 13:
				Enemy.attacked = true
				anim_stand.play("Barrage")
				yield(get_tree().create_timer(0.5), "timeout")
				
			Enemy.attacked = true
			$YSort / Stand / Stand_Texture.rotation_degrees = - 80
			anim_stand.play("BigHit")
			
			
			
			var da = preload("res://Scenes/Effect.tscn").instance()
			get_parent().add_child(da)
			da.z_index = 99
			da.scale *= 2.9
			da.rotation_degrees = 90
			da.Play("PunchWave")
			da.global_position = Enemy.global_position
			
			
			CameraShake(0.6, 10, 60)
			SoundPlay("res://Music/HitEpicPau.mp3")
			CameraZoom(1.1, 0.3, 1)
			General.barrage_activate = false
			
			Enemy.get_node("ShadowNpc").position = Vector2(3, - 32)
			Enemy.get_node("ShadowNpc").scale = Vector2(2, 3)
			Enemy.get_node("ShadowNpc").rotation_degrees = 90
			
			var EnemyCenterPos: Vector2 = Vector2()
			if Enemy.direct_text == "Right":
				Enemy.rotation_degrees = - 90
				EnemyCenterPos = Enemy.global_position + Vector2( - 30, 0)
			else:
				Enemy.rotation_degrees = 90
				EnemyCenterPos = Enemy.global_position + Vector2(30, 0)
			$YSort / Stand / Stand_Texture.global_position = EnemyCenterPos + Vector2(0, - 60)
			
			var CrackEffect = Sprite.new()
			CrackEffect.texture = load("res://Textures/Details/Cracks.png")
			CrackEffect.scale *= 3
			get_parent().add_child(CrackEffect)
			CrackEffect.global_position = EnemyCenterPos
			
			yield(get_tree().create_timer(0.1), "timeout")
			
			anim_stand.playback_speed = 0.3

			yield(get_tree().create_timer(0.5), "timeout")
			yield(get_tree().create_timer(0.5), "timeout")
			CameraZoom(0.6, 2.0, 0.5)
			CameraMove(EnemyCenterPos, 2.0, 0.5)
			General.barrage_activate = true
			anim_stand.play("Barrage")
			anim_stand.playback_speed = 1.0
			SoundPlay("res://Music/Tusk4Barrage.mp3")
			if Enemy.direct_text == "Right":

				$YSort / Stand / Stand_Texture.global_position = Enemy.global_position + Vector2( - 30, - 60)
			else:

				$YSort / Stand / Stand_Texture.global_position = Enemy.global_position + Vector2(30, - 60)

			General.arm_barrage_count = - 200
			for i in 14:
				Enemy.attacked = true
				anim_stand.play("Barrage")
				yield(get_tree().create_timer(0.5), "timeout")
			CameraMove(camera_pos_save, 1.0, 0.5)
			General.barrage_activate = false
			anim_player.playback_speed = 1
			anim_player.play("IdleBEZ")
			SoundPlay("res://Music/ArigatoGyroVoice.mp3")
			$YSort / Stand / Stand_Texture.rotation_degrees = 0
			
			BlackLinesVertical.get_node("Control/Eff").visible = false
			General.arm_barrage_count = 0
			anim_stand.play("LeftIdle")
			$YSort / Stand / StandMoveAnim.play("ToBack")
			GeneralMusicPlayer.volume_db = 0
			

			h.queue_free()
			yield(get_tree().create_timer(1), "timeout")
			$YSort / Stand / Stand_Texture.flip_h = true
			if General.player_direct == "right":
				StandMove($YSort.global_position + Vector2(39, 37), 2.5, 2)
			else:
				StandMove($YSort.global_position + Vector2( - 39, 37), 2.5, 2)
			yield(get_tree().create_timer(2), "timeout")
			$YSort / Camera2D.global_position = camera_pos_save
			$YSort / Stand / Stand_Texture.flip_h = false
			Enemy.rotation_degrees = 0
			Enemy.get_node("ShadowNpc").position = Vector2(1, 4)
			Enemy.get_node("ShadowNpc").scale = Vector2(1, 1)
			Enemy.get_node("ShadowNpc").rotation_degrees = 0
			CameraZoom(zoom_save, 1.0, 0.5)
			General.attacked = false
			Enemy.attacked = false
			GeneralMusicPlayer.theme_resong()

			$"../../GUI".visible = true
			General.passive_damage(Enemy, "lt", 0.5, 12, 5, false)
			BlackLinesVertical.end_lines()
			Enemy.rotation_degrees = 0
			General.Addition.erase("CutScene")
			
			General.BeatDownCharge = 0
			
			for i in 20:
				CrackEffect.modulate.a -= 0.05
				yield(get_tree().create_timer(0.05), "timeout")
				
			CrackEffect.queue_free()
		elif Attack == "ws_disc":
			stand_attack_anim("Hit")
			StandHitBoxGroup("ws_disc")
			yield(get_tree().create_timer(1), "timeout")
			StandHitBoxGroup("ws_disc", true)

			General.count_attacks += 1

		elif Attack == "BallShot":
			if not General.player_attack_activate:
				General.player_attack_activate = true
				anim_player.play("Knife")
				
				SoundPlay("res://Music/EmptyPunch.mp3")
				yield(get_tree().create_timer(0.2), "timeout")
			
				attack_bullet( - 1)
				
					



				General.count_attacks += 1
		elif Attack == "BallShotInfinity":
			if not General.player_attack_activate:
				General.player_attack_activate = true
				anim_player.play("Knife")
				
				SoundPlay("res://Music/EmptyPunch.mp3")
				yield(get_tree().create_timer(0.1), "timeout")
			
				attack_bullet( - 2)
				
					



				General.count_attacks += 1




func BarrageAttack():
	if anim_stand.current_animation.find("Idle") == - 1 and anim_stand.current_animation.find("Move") == - 1:
		yield(anim_stand, "animation_finished")
	stand_attack_anim("Barrage")
	match General.stand_number:
		1, 16:
			$BARRAGE_STANDS.play("BarrageTheWorld")
		2:
			$BARRAGE_STANDS.play("BarrageStarPlatinum")
		10:
			$BARRAGE_STANDS.play("BarrageSoft")
		3, 24:
			$BARRAGE_STANDS.play("BarrageGoldExp")
		11:
			$BARRAGE_STANDS.play("BarrageTuskAct4")
		18:
			$BARRAGE_STANDS.play("BarrageSCRetro")







func tusk_4_bd_go():
	if General.dostup_combo:
		stand_attack_anim("StandThreeDopAttack")
		anim_player.play("TuskAct1Nail")
		General.count_attacks += 1

func sp_starfinger_go():
	if General.dostup_combo:
		stand_attack_anim("StandThreeDopAttack")
		$AUDIO_EFFECT_STANDS.play("StarPlatinumStarFinger")
		General.count_attacks += 1

func BulletAttack(Bullet: int, DopData: Dictionary = {}):
	if Bullet == 1:
		if General.nail_count.find(1) != - 1:
			General.nail_timer_start()
			for i in range(General.nail_count.size()):
				if General.nail_count[i] == 1:
					General.nail_count[i] = 0
					break
			var bullet_create = bullet_spawn.instance()
			bullet_create.is_dop_attack_second = false
			bullet_create.is_dop_attack_three = false
			bullet_create.bubble = false
			bullet_create.is_attack_strength = false
			bullet_create.type = Bullet
			var vfx_nail_create = vfx_nail_tusk_spawn.instance()
			if General.player_on_ysort_area == false:
				get_parent().get_parent().add_child(bullet_create)
				get_parent().get_parent().add_child(vfx_nail_create)
				vfx_nail_create.z_index = 0
				bullet_create.z_index = 0
			else:
				get_parent().add_child(bullet_create)
				get_parent().add_child(vfx_nail_create)
				vfx_nail_create.z_index = 0
				bullet_create.z_index = 0
			bullet_create.position = $TuskBulletCreate.global_position
			vfx_nail_create.position = $TuskBulletCreate.global_position
			vfx_nail_create.emitting = true
			vfx_nail_create.one_shot = true
			if General.player_direct == "left":
				bullet_create.velocity = Vector2( - 1, 0)
				vfx_nail_create.scale.x = - 1
			else:
				bullet_create.velocity = Vector2(1, 0)
				vfx_nail_create.scale.x = 1
		else:
			General.message_spawn("Center", "У вас недостаточно ногтей")
	elif Bullet == 2:
		SoundPlay("res://Music/WeaponShotRevolver.mp3")
		var bullet_create = bullet_spawn.instance()
		bullet_create.is_dop_attack_second = false
		bullet_create.is_attack_strength = false
		bullet_create.is_dop_attack_three = false
		bullet_create.bubble = false
		bullet_create.type = Bullet
		if General.player_on_ysort_area == false:
			get_parent().get_parent().add_child(bullet_create)
			bullet_create.z_index = 0
		else:
			get_parent().add_child(bullet_create)
		bullet_create.z_index = 0
		bullet_create.position = $TuskBulletCreate.global_position
		if General.player_direct == "left":
			bullet_create.velocity = Vector2( - 1, 0)
		else:
			bullet_create.velocity = Vector2(1, 0)


	elif Bullet == 3:
			SoundPlay("res://Music/GERshot.mp3")
			var bullet_create = bullet_spawn.instance()
			bullet_create.is_dop_attack_second = false
			bullet_create.is_dop_attack_three = false
			bullet_create.bubble = false
			bullet_create.is_attack_strength = false
			bullet_create.type = Bullet
			var vfx_nail_create = vfx_nail_tusk_spawn.instance()
			if General.player_on_ysort_area == false:
				get_parent().get_parent().add_child(bullet_create)
				get_parent().get_parent().add_child(vfx_nail_create)
				vfx_nail_create.z_index = 0
				bullet_create.z_index = 0
			else:
				get_parent().add_child(bullet_create)
				get_parent().add_child(vfx_nail_create)
				vfx_nail_create.z_index = 0
				bullet_create.z_index = 0
			bullet_create.position = $YSort / Stand / Stand_Texture / PunchPos.global_position
			vfx_nail_create.position = $YSort / Stand / Stand_Texture / PunchPos.global_position
			vfx_nail_create.emitting = true
			vfx_nail_create.one_shot = true
			if General.player_direct == "left":
				bullet_create.velocity = Vector2( - 1, 0)
				vfx_nail_create.scale.x = - 1
			else:
				bullet_create.velocity = Vector2(1, 0)
				vfx_nail_create.scale.x = 1
	elif Bullet == 4:

		var bullet_create = bullet_spawn.instance()
		bullet_create.DopData = DopData
		bullet_create.is_dop_attack_second = false
		bullet_create.is_attack_strength = false
		bullet_create.is_dop_attack_three = false
		bullet_create.bubble = false
		bullet_create.type = Bullet
		if General.player_on_ysort_area == false:
			get_parent().get_parent().add_child(bullet_create)
			bullet_create.z_index = 99
		else: get_parent().add_child(bullet_create)
		bullet_create.z_index = 99
		bullet_create.position = global_position + Vector2(0, - 45 + rand_range( - 3.1, 3.1))
		if General.player_direct == "left": bullet_create.velocity = Vector2( - 1, 0)
		else: bullet_create.velocity = Vector2(1, 0)
		



func _on_StandMoveAnim_animation_finished(anim_name):

	if anim_name.find("Show") != - 1:
		if General.stand_index != "EhosAct0":
			anim_stand.play(General.stand_direction_set + "Idle")
		else:
			if General.velocity_player == Vector2.ZERO:
				anim_stand.play(General.stand_direction_set + "Idle")
			else:
				anim_stand.play(General.stand_direction_set + "Move")
		stand_activate_activated = false
		General.stand_activated = true
	elif anim_name.find("Back") != - 1:
		if General.stand_index != "EhosAct0":
			anim_stand.play(General.stand_direction_set + "Idle")
		else:
			if General.velocity_player == Vector2.ZERO:
				anim_stand.play(General.stand_direction_set + "Idle")
			else:
				anim_stand.play(General.stand_direction_set + "Move")
		General.player_attack_activate = false
		General.dostup_combo = true
	elif anim_name.find("Hiden") != - 1:
		stand_sprite.hide()
		stand_activate_activated = false
		General.stand_activated = false
		
	elif anim_name.find("Up") != - 1 or anim_name.find("Mid") != - 1:
		if ("CutScene" in General.Addition) == false:
			MoveAnimStand.play("ToBack")
		if anim_name.find("StandDefaultAttack") != - 1:
			anim_stand.play("Hit")

		elif anim_name.find("StandSecondDopAttack") != - 1 and General.stand_number != 3 and General.stand_number != 2 and General.stand_number != 16:
			anim_stand.play(General.stand_index + "StandSecondDopAttack_Back")
			if General.stand_number == 8:
				var enemy = get_node("/root/" + get_tree().current_scene.name + "/YSorting/Enemy")
				connect("chop_end", enemy, "chop_end")
				emit_signal("chop_end")
				disconnect("chop_end", enemy, "chop_end")
		elif anim_name.find("StandBigAttack") != - 1:
			anim_stand.play(General.stand_index + "StandBigAttack_Back")
		
		elif anim_name.find("StandThreeDopAttack") != - 1 and General.stand_number != 1 and General.stand_number != 10 and General.stand_number != 6 and General.stand_number != 18 and General.stand_number != 19:
			anim_stand.play(General.stand_index + "StandThreeDopAttack_Back")
		
		elif anim_name.find("StandSecondDopAttack") != - 1 and (General.stand_number == 3 or General.stand_number == 2 or General.stand_number == 16):
			anim_stand.play(General.stand_index + "StandSecondDopAttack_Mid")
		
		elif anim_name.find("StandThreeDopAttack") != - 1 and (General.stand_number == 1 or General.stand_number == 10 or General.stand_number == 6 or (General.stand_number != 18 or General.stand_number != 19)):
			anim_stand.play(General.stand_index + "StandThreeDopAttack_Mid")
			print("f")

func SoundPlay(link_to_sound: String, Dop: Dictionary = {}):
	var sound = load(link_to_sound)
	if sound:
		if sound.has_method("get_loop") or ("loop" in sound):
			if sound.loop != null:
				sound.loop = false
		var da: AudioStreamPlayer = AudioStreamPlayer.new()
		da.stream = sound
		var final_volume = General.db_sfx
		if "Volume_db" in Dop:
			final_volume += Dop["Volume_db"]
		da.volume_db = final_volume
		add_child(da)
		da.play()
		yield(da, "finished")
		da.queue_free()

func StandHitBoxGroup(group: String, Remove: bool = false):
	if Remove:
		$YSort / Stand / StandArea.remove_from_group(group)
	else:
		$YSort / Stand / StandArea.add_to_group(group)

func CameraShake(time_Sec: float, power_Pixel: float, frequency_Hz: float = 5):
	var offsetDa = 0
	for i in frequency_Hz * time_Sec:
		if i % 2 == 0:
			$YSort / Camera2D.position.x -= power_Pixel
			offsetDa -= power_Pixel
		else:
			$YSort / Camera2D.position.x += power_Pixel
			offsetDa += power_Pixel
		yield(get_tree().create_timer(1.0 / frequency_Hz), "timeout")
	$YSort / Camera2D.position.x -= offsetDa

func CameraZoom(zoom: float, type: float, time: float):

	print("Camera zoom, " + str(zoom) + ", " + str(General.camera_scale) + ", " + str(type))
	
	var AnimationDa: Animation = $YSort / Animations / CameraZoomAnimation.get_animation("Move" + str(0))
	
	AnimationDa.track_remove_key(0, 1)
	AnimationDa.length = time
	AnimationDa.track_set_key_value(0, 0, General.camera_scale)
	AnimationDa.track_set_key_transition(0, 0, type)
	AnimationDa.track_insert_key(0, time, Vector2(zoom, zoom))
	$YSort / Animations / CameraZoomAnimation.stop()
	$YSort / Animations / CameraZoomAnimation.play("Move" + str(0))
	
	
	
	



func CameraMove(move_pos: Vector2, type: float, time: float):
	var LocalMovePos = move_pos - $YSort.global_position
	print("DADADADADA CAMERA " + str(scale) + ", " + str(LocalMovePos))
	
	if General.player_direct != "right":

		LocalMovePos.x = - LocalMovePos.x





		

	var AnimationDa: Animation = $YSort / Animations / CameraMoveAnimation.get_animation("Move" + str(0))
	AnimationDa.length = time
	
	AnimationDa.track_remove_key(0, 1)
	AnimationDa.track_set_key_value(0, 0, $YSort / Camera2D.position)
	AnimationDa.track_set_key_transition(0, 0, type)
	AnimationDa.track_insert_key(0, time, LocalMovePos)
	$YSort / Animations / CameraMoveAnimation.stop()
	$YSort / Animations / CameraMoveAnimation.play("Move" + str(0))
	
func StandMove(move_pos: Vector2, type: float, time: float):
	var LocalMovePos = move_pos - $YSort.global_position

	
	if General.player_direct != "right":

		LocalMovePos.x = - LocalMovePos.x





		

	var AnimationDa: Animation = $YSort / Stand / StandMoveAnim.get_animation("Custom")
	AnimationDa.length = time
	
	AnimationDa.track_remove_key(0, 1)
	AnimationDa.track_set_key_value(0, 0, $YSort / Stand.position)
	AnimationDa.track_set_key_transition(0, 0, type)
	AnimationDa.track_insert_key(0, time, LocalMovePos)
	$YSort / Stand / StandMoveAnim.stop()
	$YSort / Stand / StandMoveAnim.play("Custom")



func CutScene(CutSceneName: String):
	if CutSceneName == "Requim":
			General.remove_item(8, 1)
			$"../../GUI".visible = false
			BlackLinesVertical.start_lines()
			
			General.player_block_all = true
			General.enemy_block_all = true
			General.attacked = true
			var Enemy: Object
			for i in get_parent().get_children():
				if i.name.find("Enemy") == 0:
					Enemy = i
			CameraZoom(0.5, 0.5, 2)
			var StandPosSave = $YSort / Stand.global_position
			if General.player_direct == "right":
				StandMove(global_position + Vector2(150, 0), 0.5, 1)
				CameraMove($YSort / Stand / Stand_Texture / PunchPos.global_position + Vector2(150, 0), 0.5, 1)
			else:
				StandMove(global_position + Vector2( - 150, 0), 0.5, 1)
				CameraMove($YSort / Stand / Stand_Texture / PunchPos.global_position + Vector2( - 150, 0), 0.5, 1)




			yield(get_tree().create_timer(3.3), "timeout")
			$YSort / Stand / StandAnimation.play("Requim")
			CameraZoom(0.5, 0.5, 2)
			yield(get_tree().create_timer(1.3), "timeout")
			
			
			var da = preload("res://Scenes/Particles.tscn").instance()
			Enemy.get_parent().add_child(da)
			da.Play("MegaBlood")
			da.scale *= 0.9
			da.global_position = $YSort / Stand / Stand_Texture.global_position

			da.z_index = 10
			
			SoundPlay("res://Music/GERarrow.mp3")
			CameraZoom(0.7, 0.5, 2)
			yield(get_tree().create_timer(1.9), "timeout")
			
			CameraMove($YSort / Stand / Stand_Texture.global_position + Vector2(0, - 83), 1.0, 0.001)
			
			SoundPlay("res://Music/GERsoundEffect.mp3")
			
			var da1 = ColorRect.new()
			$"../../GUI".add_child(da1)
			da1.rect_size = Vector2(100, 100)
			General.stand_number = 24
			General.AchievementGive(22)
			General.save_save()
			CameraMove($YSort / Stand / Stand_Texture.global_position + Vector2(0, 43), - 2.0, 2.0)
			da1.rect_scale *= 999
			for i in 20:
				da1.color.a -= 0.05
				yield(get_tree().create_timer(0.05), "timeout")
			da1.queue_free()
			yield(get_tree().create_timer(2.3), "timeout")
			StandMove(StandPosSave, 0.5, 1)
			CameraZoom(1.0, 0.5, 1)
			BlackLinesVertical.end_lines()
			General.attacked = false
			General.player_block_all = false
			
			$"../../GUI".visible = true
			
			yield(get_tree().create_timer(3.3), "timeout")
			General.enemy_block_all = false
