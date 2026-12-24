extends Control

@export var level_1: Button
@export var level_2: Button
@export var settings: Button
@export var exit_game: Button

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	level_1.pressed.connect(_on_level_1_pressed)
	level_2.pressed.connect(_on_level_2_pressed)
	settings.pressed.connect(_on_settings_pressed)
	exit_game.pressed.connect(_on_exit_game_pressed)

	level_1.grab_focus_silent()


func _on_level_1_pressed():
	pass


func _on_level_2_pressed():
	pass


func _on_settings_pressed():
	get_tree().change_scene_to_file("res://ui/main_menu/settings.tscn")


func _on_exit_game_pressed():
	get_tree().quit()
