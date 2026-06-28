extends Node

var cte = ""
var cie = - 1
var white_list = [4, 5, 6, 7, 10, 9, 14, 16, 28]
var head_category = [28]
var access_category = [16]
var heart_category = []
var armor_category = [9]
var pelvis_category = [14]
var arm_category = [7, 10]
var foot_category = []
var food_category = [4, 5, 6]
var players = []
func _ready():
	pass

func is_white_list(id):
	for i in white_list:
		if i == id:
			return true
	return false

func check_in_head_category(id):
	for i in head_category:
		if i == id:
			return true
	return false

func check_in_access_category(id):
	for i in access_category:
		if i == id:
			return true
	return false

func check_in_heart_category(id):
	for i in heart_category:
		if i == id:
			return true
	return false

func check_in_armor_category(id):
	for i in armor_category:
		if i == id:
			return true
	return false

func check_in_pelvis_category(id):
	for i in pelvis_category:
		if i == id:
			return true
	return false

func check_in_arm_category(id):
	for i in arm_category:
		if i == id:
			return true
	return false

func check_in_foot_category(id):
	for i in foot_category:
		if i == id:
			return true
	return false

func check_in_food_category(id):
	for i in food_category:
		if i == id:
			return true
	return false

func check_category(id):
	if is_white_list(id):
		if check_in_head_category(id):
			return "head"
		if check_in_access_category(id):
			return "access"
		if check_in_armor_category(id):
			return "armor"
		if check_in_heart_category(id):
			return "heart"
		if check_in_pelvis_category(id):
			return "pelvis"
		if check_in_arm_category(id):
			return "arm"
		if check_in_foot_category(id):
			return "foot"
		if check_in_food_category(id):
			return "food"
		return - 1
	else:
		return - 1

func reset_equip_state():
	cte = ""
	cie = - 1

func find_free_slot_for_category(category):
	match category:
		"head":
			if General.equip_slots["head"] == - 1:
				return "head"
		"access":
			if General.equip_slots["access"] == - 1:
				return "access"
			elif General.equip_slots["access2"] == - 1:
				return "access2"
		"armor":
			if General.equip_slots["armor"] == - 1:
				return "armor"
		"heart":
			if General.equip_slots["heart"] == - 1:
				return "heart"
		"pelvis":
			if General.equip_slots["pelvis"] == - 1:
				return "pelvis"
		"arm":
			
			if General.equip_slots["arm"] == - 1:
				return "arm"
			elif General.equip_slots["arm2"] == - 1:
				return "arm2"
		"foot":
			if General.equip_slots["foot"] == - 1:
				return "foot"
			elif General.equip_slots["foot2"] == - 1:
				return "foot2"
		"food":
			
			if General.equip_slots["food"] == - 1:
				return "food"
			elif General.equip_slots["food2"] == - 1:
				return "food2"
			elif General.equip_slots["food3"] == - 1:
				return "food3"
			elif General.equip_slots["food4"] == - 1:
				return "food4"
			elif General.equip_slots["food5"] == - 1:
				return "food5"
			elif General.equip_slots["food6"] == - 1:
				return "food6"
	return ""


func set_item_for_equip(item_id):
	cie = item_id
	
	var category = check_category(item_id)
	if category != - 1:
		var slot = find_free_slot_for_category(category)
		if slot != "":
			cte = slot
		else:
			
			cte = ""
	else:
		cte = ""
		cie = - 1


func equip_item_to_slot(item_id, slot_name):
	cie = item_id
	cte = slot_name


func can_equip_to_current_slot(item_id):
	if cte == "":
		return false
	
	var category = check_category(item_id)
	if category == - 1:
		return false
	
	
	match cte:
		"head":
			return category == "head"
		"access", "access2":
			return category == "access"
		"armor":
			return category == "armor"
		"heart":
			return category == "heart"
		"pelvis":
			return category == "pelvis"
		"arm", "arm2":
			return category == "arm"
		"foot", "foot2":
			return category == "foot"
		"food", "food2", "food3", "food4", "food5", "food6":
			return category == "food"
		_:
			return false
