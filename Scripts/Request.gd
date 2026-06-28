extends Node2D

var file_id = "1LBAxisShrnbYKfFCrOM_i2qpF4AxHdAY"
var url = "https://script.google.com/macros/s/AKfycbxr9VM7ju_JiVTAtBZCUSJzfzPbrws9FSk21HWWJWOZvANzrKDpk_PuGlklcyL5zApfzQ/exec?fileId=" + file_id

func _ready():
	var http = HTTPRequest.new()
	add_child(http)
	http.connect("request_completed", self, "_on_request_completed")
	var err = http.request(url)
	if err != OK:
		print("Error sending request: ", err)

func _on_request_completed(result, response_code, headers, body):
	if response_code == 200:
		var content = body.get_string_from_utf8()
		print("File content:\n", content)
	else:
		print("Error: HTTP response code ", response_code)
