extends Control


@export var back: Button

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	back.pressed.connect(_on_back_pressed)

	back.grab_focus_silent()


func _on_back_pressed():
	get_tree().change_scene_to_file("res://ui/main_menu/main_menu.tscn")
