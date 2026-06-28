extends Control

export var id = 0

var can_trade = false
var count = 0
var get_count = 0
var trade_item = 0
var get_item = 0
var sheet = preload("res://Textures/InventoryItemSheet.png")
var cyborg_sheet = preload("res://Textures/Others/CyborgDetails.png")


func _ready():
	if General.merchant_info["type"] == "industrial":
		$MyItem.texture = cyborg_sheet
		$MyItem.hframes = 5
		$MyItem.vframes = 3
		$MyItem.scale = Vector2(0.8, 0.8)
	else:
		$MyItem.hframes = 32
		$MyItem.vframes = 2
		$MyItem.texture = sheet
		$MyItem.scale = Vector2(1.25, 1.25)
	if General.merchant_info["type"] == "industrial":
		visible = true
		count = 1
		$Count.text = "1x"
		if id == 0:
			$MyItem.frame = 0
			$Trade.frame = 33
			trade_item = 1
			get_item = 34
			get_count = 15
		if id == 1:
			$MyItem.frame = 2
			$Trade.frame = 35
			trade_item = 2
			get_item = 36
			get_count = 5
		elif id == 2:
			$MyItem.frame = 2
			$Trade.frame = 35
			trade_item = 0
			get_item = 36
			get_count = 10
		elif id == 3:
			$MyItem.frame = 0
			$Trade.frame = 35
			trade_item = 0
			get_item = 36
			get_count = 10
		elif id == 4:
			$MyItem.frame = 0
			$Trade.frame = 35
			trade_item = 0
			get_item = 36
			get_count = 10
		elif id == 5:
			$MyItem.frame = 0
			$Trade.frame = 35
			trade_item = 0
			get_item = 36
			get_count = 28
	elif General.merchant_info["type"] == "material":
		count = 10
		visible = true
		if id == 0:
			$MyItem.frame = 0
			$Trade.frame = 6
			trade_item = 33
			get_item = 7
			get_count = 40
		elif id == 1:
			$MyItem.frame = 0
			$Trade.frame = 6
			trade_item = 33
			get_item = 7
			get_count = 40
		else:
			visible = false
	elif General.merchant_info["type"] == "artifacts":
		visible = true
		if id == 0:
			count = 1
			$MyItem.frame = 19
			$Trade.frame = 6
			trade_item = 20
			get_item = 7
			get_count = 40
		elif id == 1:
			count = 1
			$MyItem.frame = 19
			$Trade.frame = 4
			trade_item = 20
			get_item = 5
			get_count = 40
		elif id == 2:
			count = 20
			$MyItem.frame = 16
			$Trade.frame = 7
			trade_item = 17
			get_item = 8
			get_count = 1
		elif id == 3:
			count = 20
			$MyItem.frame = 16
			$Trade.frame = 9
			trade_item = 17
			get_item = 10
			get_count = 1
		elif id == 4:
			count = 20
			$MyItem.frame = 16
			$Trade.frame = 14
			trade_item = 17
			get_item = 15
			get_count = 1
		else:
			visible = false
	$Count.text = str(count) + "x"
	$Count2.text = str(get_count) + "x"
func _on_TouchScreenButton_pressed():
	if General.ItemCount(trade_item - 1) >= count:
		General.remove_item(trade_item, count)
		General.add_item(get_item, get_count)
		General.save_save()
				
