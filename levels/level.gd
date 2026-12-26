extends Node2D

@export var player: Player
@export var spawn: Marker2D
@export var apple_scene: PackedScene

var apple: Sprite2D

const WIDTH: int = 320
const HEIGHT: int = 192
const OFFSET: int = 8
const CELL_SIZE: int = 16

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player.moved.connect(_on_player_moved)
	player.board_width = WIDTH
	player.board_height = HEIGHT
	spawn_apple()

# TODO: Spawn apple anywhere but on the snake
func spawn_apple():
	apple = apple_scene.instantiate()
	move_apple()
	add_child(apple)


func move_apple():
	apple.position.x = OFFSET + CELL_SIZE * randi() % (WIDTH - OFFSET / CELL_SIZE)
	apple.position.y = OFFSET + CELL_SIZE * randi() % (HEIGHT - OFFSET / CELL_SIZE)


func _on_player_moved():
	if apple.global_position.is_equal_approx(player.head.global_position):
		player.grow_after_eating()
		move_apple()
