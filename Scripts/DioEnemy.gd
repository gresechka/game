extends KinematicBody2D

onready var animation_enemy = get_node("/root/" + get_tree().current_scene.name + "/YSorting/FightAnimations")
onready var animation_player = get_node("/root/" + get_tree().current_scene.name + "/YSorting/PlayerFightAnimations")
onready var time_erase = preload("res://Scenes/WhiteScreenVFX.tscn")
onready var barrage_arm = preload("res://Scenes/BarrageArm.tscn")
var health = 75
var max_hp = 75
var slow = 1
var debuf_infinity = 0
export var speed = 120
var direction = Vector2()
var distance = Vector2.ZERO
var direct_text = "Right"
var attacked = false
var position_first = Vector2.ZERO
var activate_angry = true
var start_position
var velocity = Vector2.ZERO
var timer = Timer.new()
var time_passed = 0
var dashed = false
export var id = 0
var dist_l = 0
var dist_r = 0
var dist_enemy_l = 0
var dist_enemy_r = 0
var dist_enemy_t = 0
var dist_enemy_b = 0
var attack_id = 0
var attack_start = false
var attack_timer = Timer.new()
var dash_timer = Timer.new()
var player_offset = 100
var random_crit = RandomNumberGenerator.new()
var random = RandomNumberGenerator.new()
var state = "Standing"
var block_activate = false
var animation_hit_played = false
var player_start_attack = false
var dist_end = 10
var player_position_first = Vector2.ZERO
var knife = preload("res://Scenes/Knife.tscn")
var attack_activate = false
var timer_knifes = Timer.new()
var kooldown_timer = Timer.new()
var passive_damage = false

var attack_id_start = 0
var attack_id_start_for_small_dist = 0
onready var block_brock_vfx = preload("res://Scenes/DiscActivateFullVFX.tscn")
onready var warning = preload("res://Scenes/WarningAggresiveAttack.tscn")
onready var navigation = get_node("/root/" + get_tree().current_scene.name + "/Navigation2D")
onready var damage_text = preload("res://Scenes/DamageTextForSpawn.tscn")
onready var ehos_effect = preload("res://Scenes/EhosEffect.tscn")
onready var ehos_effect_audio_second_attack = preload("res://Scenes/EchoesEffectSecondAttack.tscn")
onready var enemy_over_effect = preload("res://Scenes/EnemyOverEffect.tscn")
onready var time_erase_effect = preload("res://Scenes/KingCrimsonEffectTimeErase.tscn")
onready var tusk_3_hole_bd = preload("res://Scenes/Tusk3NailHoleBarrage.tscn")
onready var explosion = preload("res://Scenes/Explosion.tscn")
var warning_activate = false
var attack_act = false
var path: Array = []
var combo_enabled = false
var attack_array_chance = [1, 1, 1]
var end_attack_array_chance = [4, 5]
signal epitafia_damage

var enemy_block_timer = Timer.new()

func _ready():
	attack_id_start_for_small_dist = 0
	attack(0)
	kooldown_timer.connect("timeout", self, "lolololololol")
	kooldown_timer.wait_time = 1 / General.enemy_time_scale
	kooldown_timer.one_shot = true
	add_child(kooldown_timer)
	kooldown_timer.start()
	health = General.enemy_list[id - 1]["HP"]

func _physics_process(delta):
	var random_crit_proc = random_crit.randf()
	if General.global_debuffs["hand_fear"] == true:
		if General.hands_opens["blood"] == false:
			if random_crit_proc <= 0.3 and General.add_hand_crit > 0:
				passive_damage(1, 3, (3 + General.add_hand_damage * 2) + (3 + General.add_hand_damage * 2) / 100 * General.add_hand_crit, false)
			else:
				passive_damage(1, 3, 3 + General.add_hand_damage * 2, false)
		elif General.hands_opens["blood"] == true:
			if random_crit_proc <= 0.3 and General.add_hand_crit > 0:
				passive_damage(1, 4, (3 + General.add_hand_damage * 2) + (3 + General.add_hand_damage * 2) / 100 * General.add_hand_crit, false)
			else:
				passive_damage(1, 4, 3 + General.add_hand_damage * 2, false)
		General.global_debuffs["hand_fear"] = false
	if debuf_infinity > 0:
		$debufs.play("infinityspin")
	if enemy_block_timer.is_stopped() == false:
		General.enemy_block_all = true
	
	$EnemyStatus.rect_position.x = 0 - ((General.enemy_current_status.size() - 1) * 8)
	
	if global_position.distance_to(General.player_pos_start_erase) > 250 and General.time_erase == false:
		speed = (250 - debuf_infinity) * slow
	if global_position.distance_to(General.player_pos_start_erase) < 100:
		speed = (120 - debuf_infinity / 2) * slow
	
	$AnimationPlayer.playback_speed = General.enemy_time_scale
	animation_enemy.playback_speed = General.enemy_time_scale
	
	General.enemy_health = health
	General.enemy_direct = direct_text
	
	if player_start_attack:
		yield(get_tree().create_timer(1 / General.enemy_time_scale), "timeout")
		player_start_attack = false
	
	General.enemy_position = global_position
	
	if General.enemy_block_all == false and General.time_erase == false:
		if global_position.distance_to(General.player_pos_start_erase) < 70 and attack_timer.is_stopped() and kooldown_timer.is_stopped() and global_position.y - General.player_pos_start_erase.y < 30 and global_position.y - General.player_pos_start_erase.y > - 30 and activate_angry and General.is_invent_show == false and not block_activate and not player_start_attack and not dashed and General.glush_enemy_timer.is_stopped() and General.combo_timer.is_stopped() and attacked == false:
			random.randomize()
			if combo_enabled == false and kooldown_timer.is_stopped() and not block_activate and not warning_activate and General.glush_enemy_timer.is_stopped() and General.combo_timer.is_stopped() and General.enemy_block_all == false:
					
					var attack_count = random.randi_range(2, 5)
					for attack in range(attack_count):
						print("ATTTTTTACCKAAAA")
						General.player_block_attack = true
						combo_enabled = true
						$AnimationPlayer.play("Idle")
						var attack_id = attack_array_chance[random.randi_range(0, attack_array_chance.size()) - 1]
						attack(attack_id)
						while animation_player.current_animation == "PlayerDamage":
							yield(get_tree().create_timer(0.1), "timeout")
						while animation_enemy.current_animation != "":
							yield(get_tree().create_timer(0.1), "timeout")
					
					var end_attack_chance = random.randf()
					
					if General.blocked == false:
						if end_attack_chance <= 0.7:
							General.player_block_attack = false
					else:
						if end_attack_chance <= 0.5:
							General.player_block_attack = false
					
					yield(get_tree().create_timer(0.2), "timeout")
					
					if General.blocked == false:
						if end_attack_chance > 0.7:
							var attack_id = end_attack_array_chance[random.randi_range(0, end_attack_array_chance.size()) - 1]
							attack(5)
							end_attack_chance = 0
					else:
						if end_attack_chance > 0.5:
							var attack_id = end_attack_array_chance[random.randi_range(0, end_attack_array_chance.size()) - 1]
							attack(5)
							end_attack_chance = 0
				
					kooldown_timer.connect("timeout", self, "lolololololol")
					kooldown_timer.wait_time = 2.0 / General.enemy_time_scale
					kooldown_timer.one_shot = true
					add_child(kooldown_timer)
					kooldown_timer.start()
					combo_enabled = false
			
		elif global_position.distance_to(General.player_pos_start_erase) > 150 and attack_timer.is_stopped() and timer_knifes.is_stopped() and global_position.y - General.player_pos_start_erase.y < 30 and global_position.y - General.player_pos_start_erase.y > - 30 and activate_angry and General.is_invent_show == false and not block_activate and not player_start_attack and not dashed and General.glush_enemy_timer.is_stopped() and General.combo_timer.is_stopped():
			random.randomize()
			if attack_id_start == 0 and timer_knifes.is_stopped() and not block_activate and not warning_activate and General.glush_enemy_timer.is_stopped() and General.combo_timer.is_stopped():
				attack_id_start = random.randf()
				if attack_id_start > 0 and attack_id_start < 0.3 and not block_activate and not warning_activate and General.glush_enemy_timer.is_stopped() and General.combo_timer.is_stopped():
					$AnimationPlayer.play("Idle")
					attack(4)
					timer_knifes.connect("timeout", self, "lolololololol")
					timer_knifes.wait_time = 3.0 / General.enemy_time_scale
					timer_knifes.one_shot = true
					add_child(timer_knifes)
					timer_knifes.start()
					attack_id_start = 0
				else:
					timer_knifes.connect("timeout", self, "lolololololol")
					timer_knifes.wait_time = 3.0 / General.enemy_time_scale
					timer_knifes.one_shot = true
					add_child(timer_knifes)
					timer_knifes.start()
					attack_id_start = 0
	
	time_passed += delta
	$Sprite / TextureProgress.value = health
	$Sprite / TextureProgress.max_value = max_hp
	if not activate_angry and timer.is_stopped():
		start_position = global_position
		$AnimationPlayer.play("Idle")
	
	if General.time_erase:
		$Ghost_Effect.wait_time = 1
		if $Ghost_Effect.is_stopped():
			$Ghost_Effect.start()
	
	if General.enemy_block_all == false:
		direction = ((General.player_pos_start_erase) - global_position).normalized()
		distance = global_position.distance_to(General.player_pos)
		if distance > dist_end and not attacked and activate_angry and General.is_invent_show == false and not dashed and not block_activate and not attack_activate and not player_start_attack and not warning_activate and General.combo_timer.is_stopped() and General.glush_enemy_timer.is_stopped():
			
				
				
					
					
			move_and_slide((direction * (speed + debuf_infinity) * General.enemy_time_scale) * slow)
			state = "Moving"
			$AnimationPlayer.play("Walk")
		elif distance <= dist_end and not attacked and activate_angry and not dashed and not block_activate and General.time_stop == false:
			$AnimationPlayer.play("Idle")
			state = "Standing"
	else:
		if attacked == false:
			state = "Standing"
			$AnimationPlayer.play("Idle")
	if attacked:
		dashed = false
		state = "Attacked"
	elif dashed and not block_activate:
		state = "Dashed"
		if animation_enemy.current_animation == "DashEnemy":
			$AnimationPlayer.play("Attack")
		elif animation_enemy.current_animation == "BigDashEnemy":
			$AnimationPlayer.play("Idle")
		elif animation_enemy.current_animation == "BigDashEnemyBack":
			$AnimationPlayer.play("Idle")
		elif animation_enemy.current_animation == "AggresiveDashEnemy":
			$AnimationPlayer.play("AggresiveAttack")
	elif block_activate and attacked == false:
		$AnimationPlayer.play("Block")
	if position.x > General.player_pos_start_erase.x and direct_text != "Left" and activate_angry and not dashed and General.enemy_block_all == false and General.glush_enemy_timer.is_stopped():
		scale.x *= - 1
		direct_text = "Left"
	elif position.x < General.player_pos_start_erase.x and direct_text != "Right" and activate_angry and not dashed and General.enemy_block_all == false and General.glush_enemy_timer.is_stopped():
		scale.x *= - 1
		direct_text = "Right"
	
	dist_l = General.player_pos - General.left_block_position
	dist_r = General.right_block_position - General.player_pos
	dist_enemy_l = global_position - General.left_block_position
	dist_enemy_r = General.right_block_position - global_position
	dist_enemy_t = global_position - General.top_block_position
	dist_enemy_b = General.bottom_block_positon - global_position
	
	
	
	if health <= 0 and activate_angry and General.heart_points > 0:
		activate_angry = false
		General.player_block_all = true
		Transition.change_scene("res://GeneralGameScenes/WinScreen.tscn", "Black")
		General.money_change(5000)
		General.exp_change(10)
		if General.techic_number == 1 and General.stand_number == 0:
			General.add_item(15, 1)
		General.current_support["Fights"] -= 1
		General.kills += 1
		General.save_save()
	
	if General.heart_points <= 0 and activate_angry and health > 0:
		activate_angry = false
		General.player_block_all = true
		Transition.change_scene("res://GeneralGameScenes/LoseScreen.tscn", "Black")
		General.current_support["Fights"] -= 1
		General.deaths += 1
		General.save_save()
	
	if health <= 0 and activate_angry and General.heart_points <= 0:
		activate_angry = false
		General.player_block_all = true
		Transition.change_scene("res://GeneralGameScenes/WinScreen.tscn", "Black")
		General.money_change(5000)
		if General.level_points < 100:
			General.exp_change(10)
		if General.techic_number == 1 and General.stand_number == 0 or (General.stand_number == 7 and General.techic_number == 1):
			General.add_item(15, 1)
		General.current_support["Fights"] -= 1
		General.kills += 1
		General.save_save()
	
	position_first = global_position
	
	if not attacked and not dashed and not block_activate:
		
		pass
func vampiric_heal(amount):
	var amount_buff = 1
	if General.race_number == 1:
		amount_buff = 1
	if General.race_number == 3:
		amount_buff = 2
	if General.race_number == 4:
		amount_buff = 2.5
	if General.race_number == 1 or General.race_number == 3 or General.race_number == 4:
		if General.hp_max >= General.heart_points + amount * amount_buff:
			General.heart_points += amount * amount_buff
func _on_Area2D_area_entered(area):
	var s_p = General.stand_power
	var random_crit_proc = random_crit.randf()
	if visible and area != null:
		if area.is_in_group("StandAttack"):
			default_damage(1.5 * s_p, 6, true, false)
			vampiric_heal(0.5)
			$DAMAGE_SOUND.play("DefaultDamage")
		elif area.is_in_group("StandAttackBig"):
			default_damage(3 * s_p, 150, true, true)
			vampiric_heal(1.5)
			$DAMAGE_SOUND.play("BigDamage")
		elif area.is_in_group("StandAttackThree") and General.stand_number == 2:
			vampiric_heal(2)
			default_damage(5 * s_p, 100, true, true)
			$DAMAGE_SOUND.play("BigDamage")
			if General.time_stop == false:
				dash("Garpun")
		elif area.is_in_group("BarrageArm"):
			default_damage(0.25 * s_p, 0, true, false)
			vampiric_heal(0.125)
		elif area.is_in_group("EchoesBarrageNail") and General.stand_number == 6:
			default_damage(0.25 * s_p, 0, true, false)
			General.barrage_arm_collision += 1
		elif area.is_in_group("AttackPlayerArea"):
			vampiric_heal(0.5)
			if random_crit_proc <= 0.3 and General.add_hand_crit > 0:
				default_damage((1 + General.add_hand_damage) + (1 + General.add_hand_damage) / 100 * General.add_hand_crit, 3, true, false)
			else:
				default_damage(1 + General.add_hand_damage * 2, 3, true, false)
			if General.hands_opens["slow"] == true and General.techic_number == 0 or General.techic_number == 3:
				General.enemy_current_status.append(4)
				yield(get_tree().create_timer(8), "timeout")
				General.remove_status(4)
			$DAMAGE_SOUND.play("DefaultDamage")
		elif area.is_in_group("AttackPlayerAreaBig"):
			vampiric_heal(0.5)
			if random_crit_proc <= 0.3 and General.add_hand_crit > 0:
				default_damage((2 + General.add_hand_damage * 2) + (2 + General.add_hand_damage * 2) / 100 * General.add_hand_crit, 100, true, true)
			else:
				default_damage(2 + General.add_hand_damage * 2, 100, true, true)
			if General.hands_opens["blood"] == true and General.techic_number == 0 or General.techic_number == 3:
				if random_crit_proc <= 0.3 and General.add_hand_crit > 0:
					passive_damage(1, 4, (0.25 + General.add_hand_damage * 2) + (0.25 + General.add_hand_damage * 2) / 100 * General.add_hand_crit, false)
				else:
					passive_damage(1, 4, 0.25 + General.add_hand_damage * 2, false)
				General.enemy_current_status.append(3)
				yield(get_tree().create_timer(5), "timeout")
				General.remove_status(3)
			$DAMAGE_SOUND.play("BigDamage")
		elif area.is_in_group("AttackPlayerAreaBigSpin"):
			vampiric_heal(0.5)
			if random_crit_proc <= 0.3 and General.add_hand_crit > 0:
				default_damage((4 + General.add_hand_damage * 4) + (4 + General.add_hand_damage * 4) / 100 * General.add_hand_crit, 150, true, true)
			else:
				default_damage(4 + General.add_hand_damage * 4, 150, true, true)
			if General.hands_opens["blood"] == true and General.techic_number == 0 or General.techic_number == 3:
				if random_crit_proc <= 0.3 and General.add_hand_crit > 0:
					passive_damage(1, 4, (0.25 + General.add_hand_damage * 2) + (0.25 + General.add_hand_damage * 2) / 100 * General.add_hand_crit, false)
				else:
					passive_damage(1, 4, 0.25 + General.add_hand_damage * 2, false)
				General.enemy_current_status.append(4)
				yield(get_tree().create_timer(4), "timeout")
				General.remove_status(4)
			$DAMAGE_SOUND.play("BigDamage")
		elif area.is_in_group("StandAttackSecond") and General.stand_number == 8:
			yield(get_tree().create_timer(0.2), "timeout")
			$DAMAGE_SOUND.play("ImpaleDamage")
			if enemy_block_timer.is_stopped() == false:
				enemy_block_timer_end()
			enemy_block_timer.connect("timeout", self, "enemy_block_timer_end")
			enemy_block_timer.wait_time = 0.05
			enemy_block_timer.one_shot = true
			add_child(enemy_block_timer)
			enemy_block_timer.start()
			var time_erase_inst = time_erase.instance()
			get_parent().get_parent().add_child(time_erase_inst)
			yield(get_tree().create_timer(0.05), "timeout")
			chop_damage(8 * s_p)
		elif area.is_in_group("DefaultNail"):
			default_damage(2 * s_p, 3, false, false)
		elif area.is_in_group("GoldNail"):
			if General.global_buffs["johny_awakeng"] == false:
				default_damage(4 * s_p, 6, false, false)
			if General.global_buffs["johny_awakeng"] == true:
				default_damage(5.2 * s_p, 6, false, false)
		elif area.is_in_group("Ehos1t1"):
			default_damage(3 * s_p, 6, false, false)
		elif area.is_in_group("Ehos1t2"):
			default_damage(2 * s_p, 6, false, false)
		elif area.is_in_group("Ehos1t3"):
			default_damage(2 * s_p, 6, false, false)
		elif area.is_in_group("Ehos1t4"):
			default_damage(3 * s_p, 6, false, false)
		elif area.is_in_group("Ehos1t5"):
			default_damage(2 * s_p, 6, false, false)
		elif area.is_in_group("SCRetroGun"):
			default_damage(8 * s_p, 6, false, false)
		elif area.is_in_group("LaserBullet"):
			default_damage(4, 6, false, false)
			passive_damage(0.1, 10, 0.5, false)
		elif area.is_in_group("KnifeTW"):
			if General.stand_number != 16:
				default_damage(3 * s_p, 6, false, false)
			elif General.stand_number == 16:
				default_damage(0.05 * max_hp * s_p, 6, false, false)
		elif area.is_in_group("LightTwoh"):
			default_damage(0.25 * max_hp * s_p, 6, false, false)
		elif area.is_in_group("SecondDopEhosAct1"):
			default_damage(2, 6, false, false)
			General.enemy_current_status.append(1)
			var ehos_vfx = ehos_effect.instance()
			var ehoes_vfx = ehos_effect_audio_second_attack.instance()
			ehoes_vfx.global_position = $Center.global_position
			get_parent().add_child(ehoes_vfx)
			add_child(ehos_vfx)
			ehoes_vfx.z_index = 2
			ehos_vfx.z_index = 2
			General.glush_enemy_timer.wait_time = 3
			General.glush_enemy_timer.one_shot = true
			General.add_child(General.glush_enemy_timer)
			General.glush_enemy_timer.start()
			passive_damage(1, 3, 1, false)
			yield(get_tree().create_timer(3), "timeout")
			General.remove_status(1)
		elif area.is_in_group("SpinBall"):
			if General.global_buffs["johny_awakeng"] == false:
				passive_damage(0.5, 5 + General.add_attacks_spin, 0.8 + General.add_damage_spin, false)
			elif General.global_buffs["johny_awakeng"] == true:
				passive_damage(0.5, (5 + General.add_attacks_spin) * 1.3, (0.8 + General.add_damage_spin) * 1.3, false)
		elif area.is_in_group("DestroyBall"):
			if General.global_buffs["johny_awakeng"] == false:
				passive_damage(2, 2 + General.add_attacks_spin / 2, 12 + General.add_damage_spin, false)
			if General.global_buffs["johny_awakeng"] == true:
				passive_damage(2, (2 + General.add_attacks_spin / 2) * 1.3, (12 + General.add_damage_spin) * 1.3, false)
		elif area.is_in_group("InfBalll"):
			if General.global_buffs["johny_awakeng"] == false:
				default_damage((6 + General.add_damage_spin * 2), 0, false, true)
			if General.global_buffs["johny_awakeng"] == true:
				default_damage((6 + General.add_damage_spin * 2) * 1.3, 0, false, true)
			debuf_infinity += 1
		elif area.is_in_group("BigNail"):
			default_damage(4 * s_p, 100, false, true)
		elif area.is_in_group("EhosBigAttack"):
			default_damage(4 * s_p, 100, false, true)
		elif area.is_in_group("BubbleEyes"):
			General.enemy_current_status.append(0)
			default_damage(2 * s_p, 0, false, true)
			if enemy_block_timer.is_stopped() == false:
				enemy_block_timer_end()
			enemy_block_timer.connect("timeout", self, "enemy_block_timer_end")
			enemy_block_timer.wait_time = 3
			enemy_block_timer.one_shot = true
			add_child(enemy_block_timer)
			enemy_block_timer.start()
			yield(get_tree().create_timer(3), "timeout")
			General.remove_status(0)
		elif area.is_in_group("BubbleBeyound"):
			passive_damage(0.0001, 30, 0.5 * s_p, false)
		elif area.is_in_group("SpinNail"):
			passive_damage(0.5, 5, 0.8 * s_p, false)
		elif area.is_in_group("GeTree"):
			if General.stand_number == 17:
				jump_damage(max_hp * 0.125 * s_p, 0, false, true)
			else:
				jump_damage(6 * s_p, 0, false, true)
			$DAMAGE_SOUND.play("DefaultDamage")
		elif area.is_in_group("HoleTusk3Nail"):
			default_damage(2 * s_p, 0, false, true)
		elif area.is_in_group("NailBDTusk3"):
			default_damage(1 * s_p, 0, false, true)
			var tusk_bd = tusk_3_hole_bd.instance()
			get_parent().add_child(tusk_bd)
			tusk_bd.global_position = global_position
			if enemy_block_timer.is_stopped() == false:
				enemy_block_timer_end()
			enemy_block_timer.connect("timeout", self, "enemy_block_timer_end")
			enemy_block_timer.wait_time = 4
			enemy_block_timer.one_shot = true
			add_child(enemy_block_timer)
			enemy_block_timer.start()
		elif area.is_in_group("NailBDTusk3Start"):
			if General.stand_number == 11:
				if General.global_buffs["johny_awakeng"] == false:
					passive_damage(0.1, 2, 1 * s_p, false)
				elif General.global_buffs["johny_awakeng"] == true:
					passive_damage(0.1, 2, 1.3 * s_p, false)
			else:
					passive_damage(0.1, 2, 0.5 * s_p, false)
func generate_path():
	path = navigation.get_simple_path(global_position, General.player_pos, true)

func navigate():
	if path.size() > 0:
		velocity = global_position.direction_to((path[1]) * (speed - debuf_infinity) * slow)
	if global_position == path[0]:
		path.pop_front()

func navigate_v2():
	if path.size() > 0:
		var target_dir = path[1] - global_position
		target_dir = target_dir.normalized()
		velocity = (target_dir * (speed - debuf_infinity)) * slow
	if global_position.distance_to(path[0]) < 5:
		path.pop_front()

func generate_path_left():
	var player_dir = ((General.player_pos_start_erase - Vector2(30, - 30)) - global_position).normalized()
	var player_side = Vector2(player_dir.y, - player_dir.x)
	var target_pos = (General.player_pos_start_erase - Vector2(30, - 30)) - player_side * player_offset
	path = navigation.get_simple_path(global_position, target_pos, true)

func position_back():
	var add_position = position_first - $Sprite.global_position
	global_position -= add_position
	$Sprite.global_position += add_position
	$Area2D.global_position += add_position
	$AttackBox.global_position += add_position
	$CollisionShape2D.global_position += add_position

func povorot_reset():
	if General.glush_enemy_timer.is_stopped():
		if position.x > General.player_pos.x and direct_text != "Left":
			scale.x *= - 1
			direct_text = "Left"
		elif position.x < General.player_pos.x and direct_text != "Right":
			scale.x *= - 1
			direct_text = "Right"

func _on_FightAnimations_animation_started(anim_name):
	if anim_name == "DamageDefault" or anim_name == "JumpEnemy":
		combo_enabled = false
		$Area2D / CollisionShape2D.set_deferred("disabled", true)
		if attack_act:
			attack_act = false
		if dashed:
			dashed = false
		
	if anim_name == "ChopDamage":
		combo_enabled = false
		if attack_act:
			attack_act = false
		if dashed:
			dashed = false
	
	if anim_name == "DashEnemy" or anim_name == "AggresiveDashEnemy":
		$AnimationPlayer2.play("DefaultDamage")
		dashed = true
		attack_act = true
	
	if anim_name == "BigDashEnemy" or anim_name == "BigDashEnemyBack":
		dashed = true
		$AnimationPlayer.play("Idle")
		$Dash.play()

func _on_FightAnimations_animation_finished(anim_name):
	random.randomize()
	if anim_name == "DamageDefault" or anim_name == "JumpEnemy":
		$Area2D / CollisionShape2D.set_deferred("disabled", false)
		while General.barrage_activate or passive_damage:
			yield(get_tree().create_timer(0.1), "timeout")
		dashed = false
		attacked = false
		animation_hit_played = false
		if General.enemy_block_all == false and warning_activate == false and General.glush_enemy_timer.is_stopped() and General.combo_timer.is_stopped() and passive_damage == false:
			var number = random.randf()
			if number >= 0.6 and number < 1:
				dash("UpDash")
	
	if anim_name == "ChopDamage":
		dashed = false
		attacked = false
		animation_hit_played = false
		
	if anim_name == "DashEnemy":
		
		dashed = false
		attack_act = false
	
	if anim_name == "AggresiveDashEnemy":
		dashed = false
		attack_act = false
		
	if anim_name == "BigDashEnemy" or anim_name == "BigDashEnemyBack" or anim_name == "BigDashEnemyVert":
		dashed = false

func dash(type):
	if General.enemy_block_all == false:
		if attacked == false and type == "AttackDash" and dashed == false and block_activate == false and General.time_erase == false and passive_damage == false and General.glush_enemy_timer.is_stopped():
			print("ATTACKAAAAAAAAAAAAAAAA")
			$Ghost_Effect.wait_time = 0.025 / General.enemy_time_scale
			var animation = animation_enemy.get_animation("DashEnemy")
			if global_position.x < General.player_pos.x:
				if dist_enemy_r.x < 100:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2((global_position.x + dist_enemy_r.x) - 35, global_position.y))
				else:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2(global_position.x + 65, global_position.y))
			else:
				if dist_enemy_l.x < 100:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2((global_position.x - dist_enemy_l.x) + 35, global_position.y))
				else:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2(global_position.x - 65, global_position.y))
			animation_enemy.play("DashEnemy")
		elif attacked and type == "AttackDash" and dashed == false and block_activate == false and General.time_erase == false and passive_damage == false and General.glush_enemy_timer.is_stopped():
			print("AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA")
			$Ghost_Effect.wait_time = 0.025 / General.enemy_time_scale
			yield(animation_enemy, "animation_finished")
			var animation = animation_enemy.get_animation("DashEnemy")
			if global_position.x < General.player_pos.x:
				if dist_enemy_r.x < 100:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2((global_position.x + dist_enemy_r.x) - 35, global_position.y))
				else:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2(global_position.x + 65, global_position.y))
			else:
				if dist_enemy_l.x < 100:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2((global_position.x - dist_enemy_l.x) + 35, global_position.y))
				else:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2(global_position.x - 65, global_position.y))
			animation_enemy.play("DashEnemy")
		if attacked == false and type == "BigDash" and dashed == false and block_activate == false and General.time_erase == false and passive_damage == false and General.glush_enemy_timer.is_stopped():
			$Ghost_Effect.wait_time = 0.025 / General.enemy_time_scale
			var animation = animation_enemy.get_animation("BigDashEnemy")
			if global_position.x < General.player_pos.x:
				if dist_enemy_r.x < 135:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2((global_position.x + dist_enemy_r.x) - 35, global_position.y))
				else:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2(global_position.x + 100, global_position.y))
			else:
				if dist_enemy_l.x < 135:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2((global_position.x - dist_enemy_l.x) + 35, global_position.y))
				else:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2(global_position.x - 100, global_position.y))
			animation_enemy.play("BigDashEnemy")
		elif attacked and type == "BigDash" and dashed == false and block_activate == false and General.time_erase == false and passive_damage == false and General.glush_enemy_timer.is_stopped():
			$Ghost_Effect.wait_time = 0.025 / General.enemy_time_scale
			yield(animation_enemy, "animation_finished")
			var animation = animation_enemy.get_animation("BigDashEnemy")
			if global_position.x < General.player_pos.x:
				if dist_enemy_r.x < 135:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2((global_position.x + dist_enemy_r.x) - 35, global_position.y))
				else:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2(global_position.x + 65, global_position.y))
			else:
				if dist_enemy_l.x < 135:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2((global_position.x - dist_enemy_l.x) + 35, global_position.y))
				else:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2(global_position.x - 65, global_position.y))
			animation_enemy.play("BigDashEnemy")
		if attacked == false and type == "BackDash" and dashed == false and block_activate == false and General.time_erase == false and passive_damage == false and General.glush_enemy_timer.is_stopped():
			$Ghost_Effect.wait_time = 0.025 / General.enemy_time_scale
			var animation = animation_enemy.get_animation("BigDashEnemyBack")
			if global_position.x < General.player_pos.x:
				if dist_enemy_l.x < 135:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2((global_position.x - dist_enemy_l.x) + 35, global_position.y))
				else:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2(global_position.x - 100, global_position.y))
			else:
				if dist_enemy_r.x < 135:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2((global_position.x + dist_enemy_r.x) - 35, global_position.y))
				else:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2(global_position.x + 100, global_position.y))
			animation_enemy.play("BigDashEnemyBack")
		elif attacked and type == "BackDash" and dashed == false and block_activate == false and General.time_erase == false and passive_damage == false and General.glush_enemy_timer.is_stopped():
			$Ghost_Effect.wait_time = 0.025 / General.enemy_time_scale
			yield(animation_enemy, "animation_finished")
			var animation = animation_enemy.get_animation("BigDashEnemyBack")
			if global_position.x < General.player_pos.x:
				if dist_enemy_l.x < 135:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2((global_position.x - dist_enemy_l.x) + 35, global_position.y))
				else:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2(global_position.x - 100, global_position.y))
			else:
				if dist_enemy_r.x < 135:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2((global_position.x + dist_enemy_r.x) - 35, global_position.y))
				else:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2(global_position.x + 100, global_position.y))
			animation_enemy.play("BigDashEnemyBack")
		if attacked == false and type == "UpDash" and dashed == false and block_activate == false and General.time_erase == false and passive_damage == false and General.glush_enemy_timer.is_stopped():
			$Ghost_Effect.wait_time = 0.05 / General.enemy_time_scale
			var animation = animation_enemy.get_animation("BigDashEnemyVert")
			if global_position.y < General.player_pos.y:
				if dist_enemy_t.y < 115:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2(global_position.x, (global_position.y - dist_enemy_t.y) + 35))
				else:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2(global_position.x, global_position.y - 80))
			else:
				if dist_enemy_b.y < 115:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2(global_position.x, (global_position.y + dist_enemy_b.y) - 35))
				else:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2(global_position.x, global_position.y + 80))
			animation_enemy.play("BigDashEnemyVert")
		elif attacked and type == "UpDash" and dashed == false and block_activate == false and General.time_erase == false and passive_damage == false and General.glush_enemy_timer.is_stopped():
			yield(animation_enemy, "animation_finished")
			$Ghost_Effect.wait_time = 0.05 / General.enemy_time_scale
			var animation = animation_enemy.get_animation("BigDashEnemyVert")
			if global_position.y < General.player_pos.y:
				if dist_enemy_t.y < 115:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2(global_position.x, (global_position.y - dist_enemy_t.y) + 35))
				else:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2(global_position.x, global_position.y - 80))
			else:
				if dist_enemy_b.y < 115:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2(global_position.x, (global_position.y + dist_enemy_b.y) - 35))
				else:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2(global_position.x, global_position.y + 80))
			animation_enemy.play("BigDashEnemyVert")
		if attacked == false and type == "AggresiveDash" and dashed == false and block_activate == false and General.time_erase == false and passive_damage == false and General.glush_enemy_timer.is_stopped():
			$Ghost_Effect.wait_time = 0.025 / General.enemy_time_scale
			var animation = animation_enemy.get_animation("AggresiveDashEnemy")
			if global_position.x < General.player_pos.x:
				if dist_enemy_r.x < 135:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2((global_position.x + dist_enemy_r.x) - 35, global_position.y))
				else:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2(global_position.x + 100, global_position.y))
			else:
				if dist_enemy_l.x < 135:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2((global_position.x - dist_enemy_l.x) + 35, global_position.y))
				else:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2(global_position.x - 100, global_position.y))
			animation_enemy.play("AggresiveDashEnemy")
		elif attacked and type == "AggresiveDash" and dashed == false and block_activate == false and General.time_erase == false and passive_damage == false and General.glush_enemy_timer.is_stopped():
			$Ghost_Effect.wait_time = 0.025 / General.enemy_time_scale
			yield(animation_enemy, "animation_finished")
			var animation = animation_enemy.get_animation("AggresiveDashEnemy")
			if global_position.x < General.player_pos.x:
				if dist_enemy_r.x < 135:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2((global_position.x + dist_enemy_r.x) - 35, global_position.y))
				else:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2(global_position.x + 100, global_position.y))
			else:
				if dist_enemy_l.x < 135:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2((global_position.x - dist_enemy_l.x) + 35, global_position.y))
				else:
					animation.track_set_key_value(0, 0, global_position)
					animation.track_set_key_value(0, 1, Vector2(global_position.x - 100, global_position.y))
			animation_enemy.play("AggresiveDashEnemy")
		if type == "JumpTreeDash" and dashed == false and block_activate == false and General.time_erase == false:
			var animation = animation_enemy.get_animation("JumpEnemy")
			if dist_enemy_t.y < 70:
				animation.track_set_key_value(0, 0, global_position)
				animation.track_set_key_value(0, 1, Vector2(global_position.x, (global_position.y - dist_enemy_t.y) + 35))
				animation.track_set_key_value(0, 2, Vector2(global_position.x, (global_position.y - dist_enemy_t.y) + 35))
				animation.track_set_key_value(0, 3, global_position)
			else:
				animation.track_set_key_value(0, 0, global_position)
				animation.track_set_key_value(0, 1, Vector2(global_position.x, global_position.y - 35))
				animation.track_set_key_value(0, 2, Vector2(global_position.x, global_position.y - 35))
				animation.track_set_key_value(0, 3, global_position)
			animation_enemy.play("JumpEnemy")
		if type == "Garpun" and dashed == false and block_activate == false and General.time_erase == false:
			var animation = animation_enemy.get_animation("DamageDefault")
			animation.track_set_key_value(0, 0, global_position)
			if General.player_pos > global_position:
				animation.track_set_key_value(0, 1, Vector2(General.player_pos.x - 65, General.player_pos.y))
			else:
				animation.track_set_key_value(0, 1, Vector2(General.player_pos.x + 65, General.player_pos.y))
			animation_enemy.play("DamageDefault")

func _on_AttackBox_area_entered(area):
	if area.is_in_group("ItemBox") and General.time_erase == false and General.time_stop == false and attacked == false:
		if General.epitafia_enabled == false:
			if General.block_type == "None":
				if attack_id == 1:
					player_damage(1.5 - debuf_infinity / 10, 65, false)
				if attack_id == 2:
					player_damage(1.5 - debuf_infinity / 10, 65, false)
				if attack_id == 3:
					player_damage(1.5 - debuf_infinity / 10, 65, false)
				if attack_id == 5:
					player_damage(3 - debuf_infinity / 10, 200, true)
			elif General.block_type == "spin":
				if attack_id == 1:
					player_damage((1.5 - debuf_infinity / 10) * 0.2, 65, false)
					default_damage((1.5 - debuf_infinity / 10) * 0.8, 65, true, false)
				if attack_id == 2:
					player_damage((1.5 - debuf_infinity / 10) * 0.2, 65, false)
					default_damage((1.5 - debuf_infinity / 10) * 0.8, 65, true, false)
				if attack_id == 3:
					player_damage((1.5 - debuf_infinity / 10) * 0.2, 65, false)
					default_damage((1.5 - debuf_infinity / 10) * 0.8, 65, true, false)
				if attack_id == 5:
					player_damage((3 - debuf_infinity / 10) * 0.2, 200, true)
					default_damage((3 - debuf_infinity / 10) * 0.8, 200, true, false)
		else:
			epitafia_end()

func damaged_default_eneemy(fin_pos):
	var time_stopped = false
	while General.time_stop:
		time_stopped = true
		yield(get_tree().create_timer(0.1), "timeout")
	var animation = animation_enemy.get_animation("DamageDefault")
	if time_stopped == false:
		if General.player_direct == "right":
			if dist_enemy_r.x < fin_pos + 35:
				animation.track_set_key_value(0, 0, global_position)
				animation.track_set_key_value(0, 1, Vector2((global_position.x + dist_enemy_r.x) - 35, global_position.y))
			else:
				animation.track_set_key_value(0, 0, global_position)
				animation.track_set_key_value(0, 1, Vector2(global_position.x + fin_pos, global_position.y))
		else:
			if dist_enemy_l.x < fin_pos + 35:
				animation.track_set_key_value(0, 0, global_position)
				animation.track_set_key_value(0, 1, Vector2((global_position.x - dist_enemy_l.x) + 35, global_position.y))
			else:
				animation.track_set_key_value(0, 0, global_position)
				animation.track_set_key_value(0, 1, Vector2(global_position.x - fin_pos, global_position.y))
	else:
		if General.pre_bullet_direct == "right":
			if dist_enemy_r.x < fin_pos + 35:
				animation.track_set_key_value(0, 0, global_position)
				animation.track_set_key_value(0, 1, Vector2((global_position.x + dist_enemy_r.x) - 35, global_position.y))
			else:
				animation.track_set_key_value(0, 0, global_position)
				animation.track_set_key_value(0, 1, Vector2(global_position.x + fin_pos, global_position.y))
		else:
			if dist_enemy_l.x < fin_pos + 35:
				animation.track_set_key_value(0, 0, global_position)
				animation.track_set_key_value(0, 1, Vector2((global_position.x - dist_enemy_l.x) + 35, global_position.y))
			else:
				animation.track_set_key_value(0, 0, global_position)
				animation.track_set_key_value(0, 1, Vector2(global_position.x - fin_pos, global_position.y))
	animation_enemy.play("DamageDefault")

func attack(id_attack):
	if General.enemy_block_all == false and General.glush_enemy_timer.is_stopped() and passive_damage == false and attacked == false:
		if id_attack == 1:
			random.randomize()
			
			player_position_first = General.player_pos
			attack_id = id_attack
			dash("AttackDash")
			attack_timer.connect("timeout", self, "do_this")
			if General.enemy_list[id - 1]["RAGE"] <= 1:
				attack_timer.wait_time = 3.0 / General.enemy_time_scale
			elif General.enemy_list[id - 1]["RAGE"] <= 2.5 and General.enemy_list[id - 1]["RAGE"] > 1:
				attack_timer.wait_time = 2.5 / General.enemy_time_scale
			elif General.enemy_list[id - 1]["RAGE"] > 2.5:
				attack_timer.wait_time = 1.5 / General.enemy_time_scale
			
			
			attack_timer.start()
			yield(attack_timer, "timeout")
			remove_child(attack_timer)
		if id_attack == 2:
			attack_id = id_attack
			dash("AttackDash")
		if id_attack == 3:
			player_position_first = General.player_pos
			attack_id = id_attack
			dash("AttackDash")
			attack_timer.connect("timeout", self, "do_this")
			if General.enemy_list[id - 1]["RAGE"] <= 1:
				attack_timer.wait_time = 3.0 / General.enemy_time_scale
			elif General.enemy_list[id - 1]["RAGE"] <= 2.5 and General.enemy_list[id - 1]["RAGE"] > 1:
				attack_timer.wait_time = 2.5 / General.enemy_time_scale
			elif General.enemy_list[id - 1]["RAGE"] > 2.5:
				attack_timer.wait_time = 1.5 / General.enemy_time_scale
			
			
			attack_timer.start()
			yield(attack_timer, "timeout")
			remove_child(attack_timer)
		if id_attack == 4:
			attack_activate = true
			player_position_first = General.player_pos
			attack_id = id_attack
			var knife_create = knife.instance()
			get_parent().add_child(knife_create)
			knife_create.z_index = 1
			if direct_text == "Left":
				knife_create.velocity = Vector2( - 1, 0)
			else:
				knife_create.velocity = Vector2(1, 0)
			knife_create.global_position = $Position2D.global_position
			attack_timer.connect("timeout", self, "knife_end")
			if General.enemy_list[id - 1]["RAGE"] <= 1:
				attack_timer.wait_time = 4.0 / General.enemy_time_scale
			elif General.enemy_list[id - 1]["RAGE"] <= 2.5 and General.enemy_list[id - 1]["RAGE"] > 1:
				attack_timer.wait_time = 3.0 / General.enemy_time_scale
			elif General.enemy_list[id - 1]["RAGE"] > 2.5:
				attack_timer.wait_time = 2.5 / General.enemy_time_scale
			
			
			attack_timer.start()
			yield(get_tree().create_timer(1 / General.enemy_time_scale), "timeout")
			attack_activate = false
		if id_attack == 5:
			warning_activate = true
			var warning_inst = warning.instance()
			var player = get_node("/root/" + get_tree().current_scene.name + "/YSorting/GGPlayer")
			player.add_child(warning_inst)
			warning_inst.position = General.player_warning_position
			yield(get_tree().create_timer(0.25 / General.enemy_time_scale), "timeout")
			warning_activate = false
			player_position_first = General.player_pos
			attack_id = id_attack
			dash("AggresiveDash")
			attack_timer.connect("timeout", self, "ads")
			if General.enemy_list[id - 1]["RAGE"] <= 1:
				attack_timer.wait_time = 3.0 / General.enemy_time_scale
			elif General.enemy_list[id - 1]["RAGE"] <= 2.5 and General.enemy_list[id - 1]["RAGE"] > 1:
				attack_timer.wait_time = 2.5 / General.enemy_time_scale
			elif General.enemy_list[id - 1]["RAGE"] > 2.5:
				attack_timer.wait_time = 1.5 / General.enemy_time_scale
			attack_timer.one_shot = true
			
			
			General.player_block_attack = false
			yield(attack_timer, "timeout")
			remove_child(attack_timer)

func dash_big_random():
	dash_timer.disconnect("timeout", self, "dash_big_random")
	remove_child(dash_timer)
	dash("BigDash")
	dash_timer.connect("timeout", self, "dash_big_random")
	dash_timer.wait_time = 6.0 / General.enemy_time_scale
	dash_timer.one_shot = true
	add_child(dash_timer)
	dash_timer.start()

func pre_attack():
	if General.enemy_block_all == false and General.time_erase == false and General.time_stop == false and General.glush_enemy_timer.is_stopped() and General.combo_timer.is_stopped() and passive_damage == false:
		random.randomize()
		var random_number = random.randf()
		if global_position.distance_to(General.player_pos) < 80 and General.player_pos.y - global_position.y > - 30 and General.player_pos.y - global_position.y < 30 and warning_activate == false:
			if General.enemy_list[id - 1]["RAGE"] <= 1:
				if random_number < 0.2 and block_activate == false and dashed == false and General.player_scale != scale and warning_activate == false:
					block_activate = true
					yield(get_tree().create_timer(random.randf_range(1, 3) / General.enemy_time_scale), "timeout")
					while attacked:
						yield(get_tree().create_timer(0.1), "timeout")
					block_activate = false
			elif General.enemy_list[id - 1]["RAGE"] < 3 and General.enemy_list[id - 1]["RAGE"] > 1:
				if random_number < 0.2 and block_activate == false and dashed == false and General.player_scale != scale:
					block_activate = true
					yield(get_tree().create_timer(random.randf_range(1, 3) / General.enemy_time_scale), "timeout")
					while attacked:
						yield(get_tree().create_timer(0.1), "timeout")
					block_activate = false
				elif random_number > 0.6 and random_number < 0.7 and block_activate == false and dashed == false and General.player_scale != scale and warning_activate == false:
					dash("BackDash")
				elif random_number > 0.2 and random_number < 0.3 and block_activate == false and dashed == false and General.player_scale != scale and warning_activate == false:
					dash("UpDash")
			else:
				if random_number < 0.3 and block_activate == false and dashed == false and General.player_scale != scale:
					block_activate = true
					yield(get_tree().create_timer(random.randf_range(1, 3) / General.enemy_time_scale), "timeout")
					while attacked:
						yield(get_tree().create_timer(0.1), "timeout")
					block_activate = false
				elif random_number > 0.8 and random_number < 1 and block_activate == false and dashed == false and General.player_scale != scale and warning_activate == false:
					dash("BackDash")
				elif random_number > 0.4 and random_number < 0.6 and block_activate == false and dashed == false and General.player_scale != scale and warning_activate == false:
					dash("UpDash")

func pre_bullet():
	if General.enemy_block_all == false and General.time_erase == false and General.time_stop == false and General.glush_enemy_timer.is_stopped() and General.combo_timer.is_stopped() and passive_damage == false:
		random.randomize()
		var random_number = random.randf()
		if General.player_pos.y - global_position.y > - 20 and General.player_pos.y - global_position.y < 20 and warning_activate == false:
			if General.enemy_list[id - 1]["RAGE"] <= 1:
				if random_number < 0.2 and block_activate == false and dashed == false and General.player_scale != scale:
					block_activate = true
					yield(get_tree().create_timer(random.randf_range(1, 3) / General.enemy_time_scale), "timeout")
					while attacked:
						yield(get_tree().create_timer(0.1), "timeout")
					block_activate = false
				elif random_number >= 0.2 and random_number < 0.3 and block_activate == false and dashed == false and General.player_scale != scale:
					dash("UpDash")
			elif General.enemy_list[id - 1]["RAGE"] < 3 and General.enemy_list[id - 1]["RAGE"] > 1:
				if random_number < 0.3 and block_activate == false and dashed == false and General.player_scale != scale:
					block_activate = true
					yield(get_tree().create_timer(random.randf_range(1, 3) / General.enemy_time_scale), "timeout")
					while attacked:
						yield(get_tree().create_timer(0.1), "timeout")
					block_activate = false
				elif random_number >= 0.3 and random_number < 0.6 and block_activate == false and dashed == false and General.player_scale != scale:
					dash("UpDash")
			else:
				if random_number < 0.4 and block_activate == false and dashed == false and General.player_scale != scale:
					block_activate = true
					yield(get_tree().create_timer(random.randf_range(1, 3) / General.enemy_time_scale), "timeout")
					while attacked:
						yield(get_tree().create_timer(0.1), "timeout")
					block_activate = false
				elif random_number >= 0.4 and random_number < 0.8 and block_activate == false and dashed == false and General.player_scale != scale:
					dash("UpDash")

func knife_player_attack():
	if General.time_erase == false and General.time_stop == false:
		if General.epitafia_enabled == false:
			player_damage(3, 65, false)
		else:
			epitafia_end()

func _on_Ghost_Effect_timeout():
	if General.time_erase == false:
		if dashed and not attacked and animation_enemy.current_animation == "BigDashEnemyBack" or animation_enemy.current_animation == "BigDashEnemyVert":
			var effect = preload("res://Scenes/DashGhostEffectEnemy.tscn").instance()
			get_parent().add_child(effect)
			effect.position = global_position
			if direct_text == "left":
				effect.scale.x = - 1
			else:
				effect.scale.x = 1
	else:
		var effect = preload("res://Scenes/DashGhostEffectEnemy.tscn").instance()
		get_parent().add_child(effect)
		effect.position = global_position
		if direct_text == "left":
			effect.scale.x = - 1
		else:
			effect.scale.x = 1

func damage_text_spawn():
	random.randomize()
	yield(get_tree().create_timer(random.randf_range(0.0, 0.2)), "timeout")
	var damage_spawn = damage_text.instance()
	get_parent().add_child(damage_spawn)
	damage_spawn.global_position = $DamageText.global_position
	damage_spawn.z_index = 1

func default_damage(amount_hp, amount_dist: int, direct_player_set: bool, block_destroy: bool) -> void :
	if block_destroy:
		if block_activate:
			block_activate = false
	if block_activate == false:
		$AnimationPlayer.play("Hit")
	else:
		$AnimationPlayer.play("HitBlock")
	attacked = true
	var time_stopped = false
	while General.time_stop:
		time_stopped = true
		yield(get_tree().create_timer(0.1), "timeout")
	random.randomize()
	General.combo_timer.connect("timeout", self, "do_this")
	if General.enemy_list[id - 1]["RAGE"] <= 1:
		General.combo_timer.wait_time = 1
	elif General.enemy_list[id - 1]["RAGE"] > 1 and General.enemy_list[id - 1]["RAGE"] <= 3:
		General.combo_timer.wait_time = 0.8
	elif General.enemy_list[id - 1]["RAGE"] > 3:
		General.combo_timer.wait_time = 0.5
	General.combo_timer.one_shot = true
	General.add_child(General.combo_timer)
	General.combo_timer.start()
	
	if time_stopped and direct_player_set:
		General.pre_bullet_direct = General.player_direct
	if time_stopped == false:
		damaged_default_eneemy(amount_dist / (int(block_activate) + 1))
	else:
		attacked = false
	if General.time_erase:
		General.time_erase = false
		General.enemy_time_scale = 1
	if block_activate == false:
		health -= amount_hp / (int(time_stopped) + 1)
		General.damage_text = "-" + str(amount_hp / (int(time_stopped) + 1))
		General.damage_for_enemy_counts += amount_hp / (int(time_stopped) + 1)
		General.popadania += 1
		damage_text_spawn()
	else:
		health -= amount_hp / (int(time_stopped) + 2)
		General.damage_text = "-" + str(amount_hp / (int(time_stopped) + 2))
		General.damage_for_enemy_counts += amount_hp / (int(time_stopped) + 2)
		General.popadania += 1
		damage_text_spawn()
	while General.time_stop:
		yield(get_tree().create_timer(0.1), "timeout")

func chop_damage(amount_hp: int):
	var time_stopped = false
	while General.time_stop:
		time_stopped = true
		yield(get_tree().create_timer(0.1), "timeout")
	General.combo_timer.connect("timeout", self, "do_this")
	General.combo_timer.wait_time = 5
	General.combo_timer.one_shot = true
	General.add_child(General.combo_timer)
	General.combo_timer.start()
	if General.time_erase:
		General.time_erase = false
		General.enemy_time_scale = 1
	if block_activate:
		block_activate = false
	passive_damage(1, 4, 4 / (int(time_stopped) + 1), true)
	
	attacked = true
	var animation = animation_enemy.get_animation("ChopDamage")
	if General.player_pos > global_position:
		animation.track_set_key_value(0, 0, General.player_pos - Vector2(55, 16))
	else:
		animation.track_set_key_value(0, 0, General.player_pos + Vector2(55, - 16))
	animation_enemy.play("ChopDamage")
	povorot_reset()
	if enemy_block_timer.is_stopped() == false:
		enemy_block_timer_end()
	enemy_block_timer.connect("timeout", self, "enemy_block_timer_end")
	enemy_block_timer.wait_time = 5
	enemy_block_timer.one_shot = true
	add_child(enemy_block_timer)
	enemy_block_timer.start()
	
func passive_damage(wait_time: float, count_attacks: int, amount_hp, chop: bool):
	General.combo_timer.connect("timeout", self, "do_this")
	General.combo_timer.wait_time = count_attacks * wait_time
	General.combo_timer.one_shot = true
	General.add_child(General.combo_timer)
	General.combo_timer.start()
	if chop:
		$AnimationPlayer.play("ChopHit")
	else:
		$AnimationPlayer.play("Hit")
	var time_stopped = false
	while General.time_stop:
		time_stopped = true
		yield(get_tree().create_timer(0.1), "timeout")
	if block_activate:
		block_activate = false
	if General.time_erase:
		General.time_erase = false
		General.enemy_time_scale = 1
	passive_damage = true
	for attack in range(count_attacks):
		passive_damage = true
		$PunchEffect.play()
		if chop:
			$AnimationPlayer.play("ChopHit")
		else:
			$AnimationPlayer.play("Hit")
		attacked = true
		health -= amount_hp / (int(block_activate) + int(time_stopped) + 1)
		General.damage_text = "-" + str(amount_hp / (int(block_activate) + int(time_stopped) + 1))
		General.damage_for_enemy_counts += amount_hp / (int(time_stopped) + 1)
		damage_text_spawn()
		yield(get_tree().create_timer(wait_time), "timeout")
	attacked = false
	passive_damage = false

func chop_end():
	$AnimationPlayer.play("ChopHitWithoutArm")

func _on_NizokHitBox_area_entered(area):
	if area.is_in_group("BlackHole"):
		General.enemy_current_status.append(2)
		default_damage(0, 0, false, true)
		var black_hole = enemy_over_effect.instance()
		add_child(black_hole)
		black_hole.z_index = 2
		black_hole.global_position = $Center.global_position
		passive_damage(1, 5, 1.5, false)
		yield(get_tree().create_timer(5), "timeout")
		General.remove_status(2)

func player_damage(amount_hp, amount_dist: int, block_destroy: bool):
	General.combo_enemy_timer.connect("timeout", self, "combo_enemy_end")
	General.combo_enemy_timer.wait_time = 0.65
	General.combo_enemy_timer.one_shot = true
	add_child(General.combo_enemy_timer)
	General.combo_enemy_timer.start()
	if General.blocked == false:
		General.damage_effect("Default")
		General.heart_points -= amount_hp * (1.0 - General.Stats["D"])
		General.damage_for_player_counts += amount_hp
		var animation = animation_player.get_animation("PlayerDamage")
		if direct_text == "Left":
			if dist_l.x < amount_dist + 35:
				animation.track_set_key_value(0, 0, General.player_pos)
				animation.track_set_key_value(0, 1, Vector2((General.player_pos.x - dist_l.x) + 35, General.player_pos.y))
			else:
				animation.track_set_key_value(0, 0, General.player_pos)
				animation.track_set_key_value(0, 1, Vector2(General.player_pos.x - amount_dist, General.player_pos.y))
		else:
			if dist_r.x < amount_dist + 35:
				animation.track_set_key_value(0, 0, General.player_pos)
				animation.track_set_key_value(0, 1, Vector2((General.player_pos.x + dist_r.x) - 35, General.player_pos.y))
			else:
				animation.track_set_key_value(0, 0, General.player_pos)
				animation.track_set_key_value(0, 1, Vector2(General.player_pos.x + amount_dist, General.player_pos.y))
		animation_player.play("PlayerDamage")
	
	if General.blocked and block_destroy == false:
		General.damage_effect("Blocked")
		General.heart_points -= int(amount_hp / 2) * (1.0 - General.Stats["D"])
		General.damage_for_player_counts += int(amount_hp / 2)
		var animation = animation_player.get_animation("PlayerDamage")
		if direct_text == "Left":
			if dist_l.x < amount_dist + 35:
				animation.track_set_key_value(0, 0, General.player_pos)
				animation.track_set_key_value(0, 1, Vector2((General.player_pos.x - dist_l.x) + 35, General.player_pos.y))
			else:
				animation.track_set_key_value(0, 0, General.player_pos)
				animation.track_set_key_value(0, 1, Vector2(General.player_pos.x - amount_dist, General.player_pos.y))
		else:
			if dist_r.x < amount_dist + 35:
				animation.track_set_key_value(0, 0, General.player_pos)
				animation.track_set_key_value(0, 1, Vector2((General.player_pos.x + dist_r.x) - 35, General.player_pos.y))
			else:
				animation.track_set_key_value(0, 0, General.player_pos)
				animation.track_set_key_value(0, 1, Vector2(General.player_pos.x + amount_dist, General.player_pos.y))
		animation_player.play("PlayerDamage")
	
	if General.blocked and block_destroy:
		General.damage_effect("Blocked")
		General.heart_points -= int(amount_hp / 2) * (1.0 - General.Stats["D"])
		General.damage_for_player_counts += int(amount_hp / 2)
		General.block_glush.connect("timeout", self, "aaaaaa")
		General.block_glush.wait_time = 5.0 / General.enemy_time_scale
		General.block_glush.one_shot = true
		add_child(General.block_glush)
		General.block_glush.start()
		General.blocked = false
		var gui = get_node("/root/" + get_tree().current_scene.name + "/GUI")
		var block_vfx_inst = block_brock_vfx.instance()
		gui.add_child(block_vfx_inst)
		var animation = animation_player.get_animation("PlayerDamage")
		if direct_text == "Left":
			if dist_l.x < (amount_dist * 2) + 35:
				animation.track_set_key_value(0, 0, General.player_pos)
				animation.track_set_key_value(0, 1, Vector2((General.player_pos.x - dist_l.x) + 35, General.player_pos.y))
			else:
				animation.track_set_key_value(0, 0, General.player_pos)
				animation.track_set_key_value(0, 1, Vector2(General.player_pos.x - (amount_dist * 2), General.player_pos.y))
		else:
			if dist_r.x < (amount_dist * 2) + 35:
				animation.track_set_key_value(0, 0, General.player_pos)
				animation.track_set_key_value(0, 1, Vector2((General.player_pos.x + dist_r.x) - 35, General.player_pos.y))
			else:
				animation.track_set_key_value(0, 0, General.player_pos)
				animation.track_set_key_value(0, 1, Vector2(General.player_pos.x + (amount_dist * 2), General.player_pos.y))
		animation_player.play("PlayerDamage")

func epitafia_end():
	if enemy_block_timer.is_stopped() == false:
		enemy_block_timer_end()
	enemy_block_timer.connect("timeout", self, "enemy_block_timer_end")
	enemy_block_timer.wait_time = 2
	enemy_block_timer.one_shot = true
	add_child(enemy_block_timer)
	enemy_block_timer.start()
	var time_erase_inst = time_erase.instance()
	get_parent().get_parent().add_child(time_erase_inst)
	General.combo_timer.connect("timeout", self, "do_this")
	General.combo_timer.wait_time = 3
	General.combo_timer.one_shot = true
	General.add_child(General.combo_timer)
	General.combo_timer.start()
	var player
	if get_tree().current_scene.name != "MorioMap":
		player = get_node("/root/" + get_tree().current_scene.name + "/YSorting/GGPlayer")
	elif get_tree().current_scene.name == "MorioMap":
		player = get_node("/root/" + get_tree().current_scene.name + "/SortingY/GGPlayer")
	connect("epitafia_damage", player, "epitafia_damage")
	emit_signal("epitafia_damage")
	disconnect("epitafia_damage", player, "epitafia_damage")
	General.epitafia_enabled = false
	combo_enabled = false
	if attack_act:
		attack_act = false
	if dashed:
		dashed = false
	$AnimationPlayer.play("Idle")

func jump_damage(amount_hp, amount_dist: int, direct_player_set: bool, block_destroy: bool) -> void :
	if block_destroy:
		if block_activate:
			block_activate = false
	if block_activate == false:
		$AnimationPlayer.play("Hit")
	else:
		$AnimationPlayer.play("HitBlock")
	var time_stopped = false
	while General.time_stop:
		time_stopped = true
		yield(get_tree().create_timer(0.1), "timeout")
	General.combo_timer.connect("timeout", self, "do_this")
	General.combo_timer.wait_time = 1
	General.combo_timer.one_shot = true
	General.add_child(General.combo_timer)
	General.combo_timer.start()
	attacked = true
	if time_stopped and direct_player_set:
		General.pre_bullet_direct = General.player_direct
	if time_stopped == false:
		dash("JumpTreeDash")
	else:
		attacked = false
	if General.time_erase:
		General.time_erase = false
		General.enemy_time_scale = 1
	if block_activate == false:
		health -= amount_hp / (int(time_stopped) + 1)
		General.damage_text = "-" + str(amount_hp / (int(time_stopped) + 1))
		General.damage_for_enemy_counts += amount_hp / (int(time_stopped) + 1)
		General.popadania += 1
		damage_text_spawn()
	else:
		health -= amount_hp / (int(time_stopped) + 2)
		General.damage_text = "-" + str(amount_hp / (int(time_stopped) + 2))
		General.damage_for_enemy_counts += amount_hp / (int(time_stopped) + 2)
		General.popadania += 1
		damage_text_spawn()

func combo_enemy_end():
	if General.heart_points > 0 or health > 0:
		General.player_block_all = false

func _on_PlayerFightAnimations_animation_started(anim_name):
	if anim_name == "PlayerDamage":
		$AttackBox / CollisionShape2D2.set_deferred("disabled", true)

func _on_PlayerFightAnimations_animation_finished(anim_name):
	if anim_name == "PlayerDamage":
		$AttackBox / CollisionShape2D2.set_deferred("disabled", false)

func enemy_block_timer_end():
	enemy_block_timer.stop()
	remove_child(enemy_block_timer)
	if General.dialog_activate == false:
		General.enemy_block_all = false

func enemy_timer_start():
	if enemy_block_timer.is_stopped() == false:
		enemy_block_timer_end()
	enemy_block_timer.connect("timeout", self, "enemy_block_timer_end")
	enemy_block_timer.wait_time = 1
	enemy_block_timer.one_shot = true
	add_child(enemy_block_timer)
	enemy_block_timer.start()

func enemy_timer_timestop_sp():
	if enemy_block_timer.is_stopped() == false:
		enemy_block_timer_end()
	enemy_block_timer.connect("timeout", self, "enemy_block_timer_end")
	enemy_block_timer.wait_time = 9
	enemy_block_timer.one_shot = true
	add_child(enemy_block_timer)
	enemy_block_timer.start()
	
func enemy_timer_timestop_shadowtw():
	if enemy_block_timer.is_stopped() == false:
		enemy_block_timer_end()
	enemy_block_timer.connect("timeout", self, "enemy_block_timer_end")
	enemy_block_timer.wait_time = 10
	enemy_block_timer.one_shot = true
	add_child(enemy_block_timer)
	enemy_block_timer.start()
func enemy_timer_timestop_twoh():
	if enemy_block_timer.is_stopped() == false:
		enemy_block_timer_end()
	enemy_block_timer.connect("timeout", self, "enemy_block_timer_end")
	enemy_block_timer.wait_time = 19
	enemy_block_timer.one_shot = true
	add_child(enemy_block_timer)
	enemy_block_timer.start()
func enemy_timer_timestop_tw():
	if enemy_block_timer.is_stopped() == false:
		enemy_block_timer_end()
	enemy_block_timer.connect("timeout", self, "enemy_block_timer_end")
	enemy_block_timer.wait_time = 13
	enemy_block_timer.one_shot = true
	add_child(enemy_block_timer)
	enemy_block_timer.start()
