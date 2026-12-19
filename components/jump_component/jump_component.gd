extends Node
class_name JumpComponent

@export var jump_velocity: float = -100

var is_jumping: bool = false

func handle_jump(body: CharacterBody2D, want_to_jump: bool, jump_released: bool) -> void:
	if want_to_jump and body.is_on_floor():
		body.velocity.y = jump_velocity
		
	is_jumping = body.velocity.y < 0 and not body.is_on_floor()
