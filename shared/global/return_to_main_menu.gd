extends Node


# Called when the node enters the scene tree for the first time.
func _unhandled_input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("exit_to_main_menu"):
		get_tree().change_scene_to_file("res://ui/main_menu/main_menu.tscn")
