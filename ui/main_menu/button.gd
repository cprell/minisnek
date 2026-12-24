extends Button


var silent: bool = false

func _ready() -> void:
	mouse_entered.connect(grab_focus)
	focus_entered.connect(_on_focus_entered)
	pressed.connect(_on_pressed)


func _on_focus_entered():
	if not silent:
		ButtonSfx.get_node("Select").play()


func _on_pressed():
	ButtonSfx.get_node("Click").play()


func grab_focus_silent():
	silent = true
	grab_focus()
	silent = false
