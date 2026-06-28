extends Node2D

onready var opponent_label = $OpponentLabel
onready var my_label = $MyLabelMyLabel
onready var status_label = $StatusLabel

var opponent_id = - 1
var opponent_name = ""

func _ready():
	
	my_label.text = "Ты: " + str(General.login)
	
	
	get_tree().connect("network_peer_connected", self, "_on_player_connected")
	get_tree().connect("network_peer_disconnected", self, "_on_player_disconnected")
	
	
	if get_tree().is_network_server():
		
		find_and_show_opponent()
	else:
		
		request_opponent_info()

func find_and_show_opponent():
	
	for id in get_tree().get_network_connected_peers():
		if id != get_tree().get_network_unique_id():
			opponent_id = id
			
			rpc_id(opponent_id, "send_my_name")
			return
	
	
	opponent_label.text = "Соперник: Ожидание..."
	status_label.text = "Ожидание подключения..."

remote func send_my_name():
	
	rpc_id(get_tree().get_rpc_sender_id(), "receive_opponent_name", General.login)

remote func receive_opponent_name(name):
	
	opponent_name = name
	opponent_label.text = "Соперник: " + opponent_name
	status_label.text = "Соперник подключен!"
	print("Имя соперника: ", opponent_name)

func request_opponent_info():
	
	rpc_id(1, "send_opponent_info_to_client")

remote func send_opponent_info_to_client():
	
	var sender_id = get_tree().get_rpc_sender_id()
	
	
	for id in get_tree().get_network_connected_peers():
		if id != sender_id:
			
			rpc_id(sender_id, "receive_opponent_name", General.login)
			return
	
	
	rpc_id(sender_id, "receive_opponent_name", "Ожидание...")

func _on_player_connected(id):
	
	print("Игрок подключился: ", id)
	status_label.text = "Игрок подключился!"
	
	if get_tree().is_network_server():
		
		rpc_id(id, "receive_opponent_name", General.login)
		
		
		rpc_id(id, "send_my_name")

func _on_player_disconnected(id):
	
	print("Игрок отключился: ", id)
	opponent_label.text = "Соперник: Отключен"
	status_label.text = "Соперник отключился!"
	opponent_name = ""
	opponent_id = - 1
	
	
	if id == 1 and not get_tree().is_network_server():
		status_label.text = "Хост отключился! Возврат..."
		yield(get_tree().create_timer(2), "timeout")
		get_tree().change_scene("res://Menu.tscn")


func _process(delta):
	
	if OS.get_ticks_msec() % 1000 < 10:
		if opponent_name == "" or opponent_name == "Ожидание...":
			if get_tree().is_network_server():
				find_and_show_opponent()
			else:
				request_opponent_info()


func send_to_opponent(data):
	if opponent_id != - 1:
		rpc_id(opponent_id, "receive_data", data)

remote func receive_data(data):
	print("Получено от соперника: ", data)
	status_label.text = "Получено: " + str(data)
