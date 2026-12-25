extends Node2D

@export var player: Player
@export var spawn: Marker2D
@export var move_timer: Timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	move_timer.timeout.connect(move)
	move_timer.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


# 0: UP
# 1: DOWN
# 2: LEFT
# 3: RIGHT
func move():
	match NextMove.next_move:
		"up":
			# var snake_head_position = player.position.x
			# set body to snake_head_position
			# move snake head up
			player.position.y = player.position.y - 16
			NextMove.last_move = "up"
		"down":
			player.position.y = player.position.y + 16
			NextMove.last_move = "down"
		"left":
			player.position.x = player.position.x - 16
			NextMove.last_move = "left"
		"right":
			player.position.x = player.position.x + 16
			NextMove.last_move = "right"
