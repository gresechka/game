extends LineEdit

func _ready():
	
	connect("text_changed", self, "_on_text_changed")



func _on_CodeText_text_changed(new_text):
	print("fff")
	
	var filtered_text = ""
	for c in new_text:
		if c in "0123456789":
			filtered_text += c
			print("fff")
	
	if filtered_text != new_text:
		text = filtered_text
		
		caret_position = len(text)
