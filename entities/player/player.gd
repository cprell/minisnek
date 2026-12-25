class_name Player
extends CharacterBody2D


func _ready() -> void:
	pass


func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("up"):
		match NextMove.last_move:
			"up":
				return
			"down":
				return
			"left:":
				NextMove.next_move = "up"
			"right":
				NextMove.next_move = "up"
	
	if Input.is_action_just_pressed("down"):
		match NextMove.last_move:
			"up":
				return
			"down":
				return
			"left:":
				NextMove.next_move = "down"
			"right":
				NextMove.next_move = "down"
	if Input.is_action_just_pressed("left"):
		match NextMove.last_move:
			"up":
				NextMove.next_move = "left"
			"down":
				NextMove.next_move = "left"
			"left:":
				return
			"right":
				return
	if Input.is_action_just_pressed("right"):
		match NextMove.last_move:
			"up":
				NextMove.next_move = "right"
			"down":
				NextMove.next_move = "right"
			"left:":
				return
			"right":
				return
