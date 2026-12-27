extends Node2D

@export var player: Player
@export var spawn: Marker2D
@export var apple_scene: PackedScene
@export var gaps: TileMapLayer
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
	player.gap_cells = gaps.get_used_cells()
	
	spawn_apple()

# TODO: Spawn apple anywhere except the snake and the "forbidden" tiles
func spawn_apple():
	apple = apple_scene.instantiate()
	move_apple()
	add_child(apple)


func move_apple():
	@warning_ignore("integer_division")
	var field_count_x = WIDTH / CELL_SIZE
	@warning_ignore("integer_division")
	var field_count_y = HEIGHT / CELL_SIZE
	var field_nr_x = randi() % field_count_x
	var field_nr_y = randi() % field_count_y
	apple.position.x = OFFSET + CELL_SIZE * field_nr_x
	apple.position.y = OFFSET + CELL_SIZE * field_nr_y


func _on_player_moved():
	if apple.global_position.is_equal_approx(player.head.global_position):
		player.grow_after_eating()
		move_apple()
