
extends Node
var headers = ["Authorization: Bearer YOUR_TOKEN"]

var config = {
	"apiKey": "YOUR_API_KEY", 
	"authDomain": "YOUR_PROJECT.firebaseapp.com", 
	"databaseURL": "https://YOUR_PROJECT.firebaseio.com", 
	"projectId": "YOUR_PROJECT", 
	"storageBucket": "YOUR_PROJECT.appspot.com"
}

func _ready():
	var firebase = preload("res://firebase/firebase.gdns").new()
	firebase.init(config)

