extends HSlider


func _ready() -> void:
	mouse_entered.connect(grab_focus)
	drag_started.connect(_on_drag_started)
	drag_ended.connect(_on_drag_ended)
	value_changed.connect(_on_value_changed)


func _on_drag_started():
	GuiSfx.get_node("Select").play()


func _on_drag_ended(_value_changed: bool):
	GuiSfx.get_node("Select").play()


func _on_value_changed(_value: float):
	GuiSfx.get_node("Select").play()
