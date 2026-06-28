extends Node2D
var login = ""
var id = ""
var count = - 1







func _ready():
	var local_ip = get_local_ip()
	print(local_ip)
func _on_CountBox_text_changed(new_text):
	count = int(new_text)
	print(count)


func _on_LoginText_text_changed(new_text):
	login = str(new_text)
	print(login)






func _on_CodeButton_pressed():
	$CheckBox / CheckBox.text = str(General.GenerateSCoinsCode(id, login, count))
	$Label2.text = "код сгенерирован"


func _on_CodeButton2_pressed():
	if General.DecodeSCoinsCode($CheckBox / CheckBox.text, id, login) == count:
		$Label2.text = "Работает " + str(General.DecodeSCoinsCode($CheckBox / CheckBox.text, id, login))
	else:
		$Label2.text = "Не Работает" + str(General.DecodeSCoinsCode($CheckBox / CheckBox.text, id, login))
	



func _on_IdText_text_changed(new_text):
	id = str(new_text)
	print(id)



func _on_CodeButton4_pressed():
	var peer = NetworkedMultiplayerENet.new()
	peer.create_server(12345, 2)
	get_tree().network_peer = peer
	
	
	var player_id = get_tree().get_network_unique_id()
	register_player(player_id, General.login)
	change_to_game()

remote func register_player(id, name):
	
	if not get_tree().is_network_server():
		return
	print("Игрок ", id, " присоединился: ", name)
	$Label3.text = "зашел," + str(id)
	
func register_player_rpc_id(id, name):
	
	rpc_id(1, "register_player", id, name)
func get_local_ip():
	
	var ip = ""
	for address in IP.get_local_addresses():
		if address.begins_with("192.168.") or address.begins_with("10.") or address.begins_with("172."):
			ip = address
			break
	return ip if ip != "" else "Не определён"
func _on_CodeButton3_pressed():
	var target_ip = $Server / LoginText.text.strip_edges()
	if target_ip.empty():
		$Label3.text = "Введите IP!"
		return
	
	
	var peer = NetworkedMultiplayerENet.new()
	peer.create_client(target_ip, 12345)
	get_tree().network_peer = peer
	
	$Label3.text = "Подключение к " + target_ip + "..."
	
	
	get_tree().connect("connected_to_server", self, "_on_connected")
	get_tree().connect("connection_failed", self, "_on_connection_failed")
func _on_connected():
	$Label3.text = "Подключено! Переход в игру..."
	var player_id = get_tree().get_network_unique_id()
	register_player_rpc_id(player_id, General.login)
	change_to_game()

func _on_connection_failed():
	$Label3.text = "Ошибка подключения!"
	get_tree().network_peer = null

func change_to_game():
	
	get_tree().change_scene("res://GeneralGameScenes/TradeScene.tscn")
