class_name AnimationComponent extends Node

@export var sprite: AnimatedSprite2D

func handle_horizontal_flip(move_direction: float) -> void:
	if move_direction == 0:
		return
	
	sprite.flip_h = false if move_direction > 0 else true

func handle_move_animation(move_direction: float) -> void:
	handle_horizontal_flip(move_direction)
	
	if move_direction != 0:
		sprite.play("walk")
	else:
		sprite.play("idle")

func handle_jump_animation(is_jumping: bool, is_falling: bool):
	if is_jumping:
		sprite.play("jump")
	elif is_falling:
		sprite.play("fall")

func handle_hurt_animation(current_health: float):
	pass

func handle_death_animation():
	pass
