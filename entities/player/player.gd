class_name Player
extends Node2D

@export var move_timer: Timer
@export var body_part_scene: PackedScene
@export var body_parts: Node2D
@export var head: Sprite2D
@export var body_sprite: Texture2D
@export var corner_sprite: Texture2D

var last_direction: String = "right"
var next_direction: String = "right"

var snake_parts: Array[Sprite2D]


func _ready() -> void:
	move_timer.timeout.connect(move)
	move_timer.start()
	
	add_part(head.position - Vector2(16.0, 0))
	add_part(head.position - Vector2(32.0, 0))
	add_part(head.position - Vector2(48.0, 0))


func add_part(pos: Vector2):
	var part: Sprite2D = body_part_scene.instantiate()
	part.position = pos
	body_parts.add_child(part)
	snake_parts.append(part)


func move():
	var free_position = head.position
	var current_rotation = head.rotation
	var current_direction = next_direction
	var current_flip_v = head.flip_v

	if next_direction == "up":
		head.rotation_degrees = -90.0
		head.position = head.position - Vector2(0, 16.0)
		if current_direction != last_direction:
			snake_parts[0].texture = corner_sprite
		last_direction = "up"
	if next_direction == "down":
		head.rotation_degrees = 90.0
		head.position = head.position - Vector2(0, -16.0)
		if current_direction != last_direction:
			snake_parts[0].texture = corner_sprite
			snake_parts[0].rotation = head.rotation
		last_direction = "down"
	if next_direction == "left":
		head.rotation_degrees = 180
		head.flip_v = true
		head.position = head.position - Vector2(16.0, 0)
		if current_direction != last_direction:
			snake_parts[0].texture = corner_sprite
		last_direction = "left"
	if next_direction == "right":
		head.rotation_degrees = 0
		head.flip_v = false
		head.position = head.position + Vector2(16.0, 0)
		if current_direction != last_direction:
			snake_parts[0].texture = corner_sprite
		last_direction = "right"


	for part in snake_parts:
		# position
		var old_position = part.position
		part.position = free_position
		free_position = old_position
		# rotation
		var old_rotation = part.rotation
		part.rotation = current_rotation
		current_rotation = old_rotation
		# flip
		var old_flip_v = part.flip_v
		part.flip_v = current_flip_v
		current_flip_v = old_flip_v


func _input(_event: InputEvent) -> void:
	pass
	if Input.is_action_just_pressed("up"):
		if not last_direction == "down":
			next_direction = "up"


	if Input.is_action_just_pressed("down"):
		if not last_direction == "up":
			next_direction = "down"

	if Input.is_action_just_pressed("left"):
		if not last_direction == "right":
			next_direction = "left"


	if Input.is_action_just_pressed("right"):
		if not last_direction == "left":
			next_direction = "right"
