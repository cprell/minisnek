extends Node2D

@export var player: Player
@export var spawn: Marker2D
@export var apple_scene: PackedScene
@export var gaps: TileMapLayer
@export var game_over_hud: CanvasLayer
@export var move_sound: AudioStreamPlayer
@export var eat_sound: AudioStreamPlayer
@export var game_over_sound: AudioStreamPlayer

var apple: Sprite2D

const WIDTH: int = 320
const HEIGHT: int = 192
const OFFSET: int = 8
const CELL_SIZE: int = 16
const NO_CELL := Vector2i(-1, -1)

var player_cells: Vector2i
var player_dead: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player.moved.connect(_on_player_moved)
	player.board_width = WIDTH
	player.board_height = HEIGHT
	player.gap_cells = gaps.get_used_cells()
	player.died.connect(_on_player_died)
	
	spawn_apple()


func spawn_apple():
	apple = apple_scene.instantiate()
	add_child(apple)
	move_apple()


func move_apple():
	var cell := find_free_cell()
	if cell == NO_CELL:
		return
	apple.position = Vector2(cell * CELL_SIZE) + Vector2(OFFSET, OFFSET)


func _on_player_moved():
	if apple.global_position.is_equal_approx(player.head.global_position):
		player.grow_after_eating()
		eat_sound.play()
		move_apple()
	else:
		move_sound.play()
		

func position_to_cell(pos: Vector2) -> Vector2i:
	return Vector2i(pos / CELL_SIZE)


func find_free_cell() -> Vector2i:
	# gather occupied cells
	var occupied: Array[Vector2i] = player.gap_cells.duplicate()
	occupied.append(position_to_cell(player.head.global_position))
	for part in player.snake_parts:
		occupied.append(position_to_cell(part.global_position))

	@warning_ignore("integer_division")
	var columns: int = WIDTH / CELL_SIZE
	@warning_ignore("integer_division")
	var rows: int = HEIGHT / CELL_SIZE

	# gather free cells
	var free_cells: Array[Vector2i] = []
	for x in columns:
		for y in rows:
			var cell := Vector2i(x, y)
			if cell not in occupied:
				free_cells.append(cell)

	if free_cells.is_empty():
		return NO_CELL
	return free_cells.pick_random()


func _on_player_died():
	game_over_sound.play()
	get_tree().paused = true
	game_over_hud.show()
	player_dead = true

func _unhandled_input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("retry"):
		if player_dead:
			player_dead = false
			game_over_hud.hide()
			get_tree().paused = false
			get_tree().reload_current_scene()

	if Input.is_action_just_pressed("exit_to_main_menu"):
		get_tree().paused = false
		get_tree().change_scene_to_file("res://ui/main_menu/main_menu.tscn")
