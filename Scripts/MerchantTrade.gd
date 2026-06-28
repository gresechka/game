extends Control







func _ready():
	if General.merchant_info["type"] == "material":
		$Name.text = "Таинственные торги материалами"
	elif General.merchant_info["type"] == "industrial":
			$Name.text = "Таинственные торги материалами"
	elif General.merchant_info["type"] == "artifacts":
			$Name.text = "Таинственные торги артефактами"


func _on_Exit_pressed():
	$".".visible = false


func _on_TouchScreenButton_pressed():
	pass
