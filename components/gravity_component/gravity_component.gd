class_name GravityComponent extends Node

@export var gravity: float = 500.0
@export var max_fall_speed: float = 250

var is_falling: bool = false

func handle_gravity(body: CharacterBody2D, delta: float) -> void:
	if not body.is_on_floor():
		body.velocity.y += gravity * delta
		if body.velocity.y > max_fall_speed:
			body.velocity.y = max_fall_speed
	
	is_falling = body.velocity.y > 0 and not body.is_on_floor()
