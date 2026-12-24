extends Node

const SETTINGS_PATH = "user://settings.cfg"

enum SnakeSpeed {SLOW, NORMAL, FAST, OHBOY}

const SPEED_VALUES = {
	SnakeSpeed.SLOW: 0.75,
	SnakeSpeed.NORMAL: 1.00,
	SnakeSpeed.FAST: 1.25,
	SnakeSpeed.OHBOY: 2.00
}

var snake_speed: SnakeSpeed = SnakeSpeed.NORMAL

func _ready() -> void:
	load_settings()


func load_settings():
	var config := ConfigFile.new()
	if config.load(SETTINGS_PATH) != OK:
		return
	snake_speed = config.get_value("snake", "speed", SnakeSpeed.NORMAL)


func save_settings():
	var config := ConfigFile.new()
	config.set_value("snake", "speed", snake_speed)
	config.save(SETTINGS_PATH)
