class_name Player
extends Node2D

@export var move_timer: Timer
@export var body_part_scene: PackedScene
@export var body_parts: Node2D
@export var head: Sprite2D
@export var body_sprite: Texture2D
@export var corner_sprite: Texture2D

const CELL_SIZE: float = 16.0

var last_direction: Vector2 = Vector2.RIGHT
var next_direction: Vector2 = Vector2.RIGHT

var last_tail_position
var last_rotation
var last_flip_v

var snake_parts: Array[Sprite2D]
var grow: bool = false

var board_width: int
var board_height: int

# e.g. Gaps[(8, 6), (9, 6), (9, 7), (8, 7)]
var gap_cells: Array[Vector2i]

signal moved
signal died


func _ready() -> void:
	move_timer.timeout.connect(move)
	move_timer.wait_time = move_timer.wait_time / LoadAndSaveSettings.SPEED_VALUES[LoadAndSaveSettings.snake_speed]
	move_timer.start()
	
	add_part(head.position - Vector2(16.0, 0))
	add_part(head.position - Vector2(32.0, 0))
	add_part(head.position - Vector2(48.0, 0))


func add_part(pos: Vector2):
	var part: Sprite2D = body_part_scene.instantiate()
	part.position = pos
	body_parts.add_child(part)
	snake_parts.append(part)


func move_head():
	head.position += next_direction * CELL_SIZE
	head.global_position.x = fposmod(head.global_position.x, board_width)
	head.global_position.y = fposmod(head.global_position.y, board_height)


func move() -> void:
	var free_position: Vector2 = head.position
	var old_direction: Vector2 = last_direction
	last_direction = next_direction

	# head

	# move head + wrapping and skipping

	move_head()
	var field_number = Vector2i(head.global_position / CELL_SIZE)
	
	while field_number in gap_cells:
		head.position += next_direction * CELL_SIZE
		head.global_position.x = fposmod(head.global_position.x, board_width)
		head.global_position.y = fposmod(head.global_position.y, board_height)
		field_number = Vector2i(head.global_position / CELL_SIZE)


	head.rotation = next_direction.angle()
	if next_direction == Vector2.LEFT:
		head.flip_v = true
	elif next_direction == Vector2.RIGHT:
		head.flip_v = false

	# first part (on turning gets a corner sprite)
	var new_texture: Texture2D = body_sprite
	var new_rotation: float = head.rotation
	var new_flip_v: bool = head.flip_v
	if next_direction != old_direction:
		new_texture = corner_sprite
		new_rotation = get_corner_rotation(old_direction, next_direction)
		new_flip_v = false

	# cascade the changes to the other body parts every timer tick
	for part in snake_parts:
		var old_position: Vector2 = part.position
		var old_texture: Texture2D = part.texture
		var old_rotation: float = part.rotation
		var old_flip_v: bool = part.flip_v

		part.position = free_position
		part.texture = new_texture
		part.rotation = new_rotation
		part.flip_v = new_flip_v

		free_position = old_position
		new_texture = old_texture
		new_rotation = old_rotation
		new_flip_v = old_flip_v


	last_tail_position = free_position
	last_rotation = new_rotation
	last_flip_v = new_flip_v

	moved.emit()

	# tail always normal part
	var tail: Sprite2D = snake_parts[-1]
	if tail.texture == corner_sprite:
		var to_front: Vector2 = snake_parts[-2].position - tail.position
		tail.texture = body_sprite
		tail.rotation = to_front.angle()
		tail.flip_v = to_front.x < 0

	for part in snake_parts:
		if part.position.is_equal_approx(head.position):
			died.emit()


func get_corner_rotation(from: Vector2, to: Vector2) -> float:
	# example
	# from down, to left. left - it comes from down: -> goes up.
	# to - from = (-1, 0) - (0, -1) = (-1, 1) => diagonally bottom left
	# resulting angle is 135 - (-135) = 270
	return (to - from).angle() - deg_to_rad(-135)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("up"):
		try_turn(Vector2.UP)
	elif event.is_action_pressed("down"):
		try_turn(Vector2.DOWN)
	elif event.is_action_pressed("left"):
		try_turn(Vector2.LEFT)
	elif event.is_action_pressed("right"):
		try_turn(Vector2.RIGHT)


func try_turn(direction: Vector2) -> void:
	if direction != -last_direction:
		next_direction = direction


func grow_after_eating():
	add_part(last_tail_position)
	snake_parts[-1].flip_v = last_flip_v
	snake_parts[-1].rotation = last_rotation
