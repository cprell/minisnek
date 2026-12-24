extends Control


@export var back: Button
@export var speed_slider: HSlider

func _ready() -> void:
	LoadAndSaveSettings.load_settings()
	speed_slider.value = LoadAndSaveSettings.snake_speed
	back.pressed.connect(_on_back_pressed)
	speed_slider.value_changed.connect(_on_value_changed)
	back.grab_focus_silent()


func _on_value_changed(value: float):
	var snake_speed: LoadAndSaveSettings.SnakeSpeed
	match int(value):
		0:
			snake_speed = LoadAndSaveSettings.SnakeSpeed.SLOW
		1:
			snake_speed = LoadAndSaveSettings.SnakeSpeed.NORMAL
		2:
			snake_speed = LoadAndSaveSettings.SnakeSpeed.FAST
		3:
			snake_speed = LoadAndSaveSettings.SnakeSpeed.OHBOY
	LoadAndSaveSettings.snake_speed = snake_speed
	LoadAndSaveSettings.save_settings()

func _on_back_pressed():
	get_tree().change_scene_to_file("res://ui/main_menu/main_menu.tscn")
