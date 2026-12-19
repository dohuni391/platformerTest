class_name MovementComponent extends Node

@export var max_speed: float = 30.0
@export var ground_accel_speed: float = 2.0
@export var ground_decel_speed: float = 5.0
@export var air_accel_speed: float = 5.0
@export var air_decel_speed: float = 1.5

var _facing_direction: int = 1

func handle_horizontal_movement(body: CharacterBody2D, direction: float) -> void:
	if direction != 0:
		_facing_direction = sign(direction)
	
	var velocity_change_speed: float = 0.0
	var surface_friction: float = get_surface_friction(body)
	
	var is_accelerating = direction != 0
	var is_turning = is_accelerating and sign(direction) != sign(body.velocity.x) and body.velocity.x != 0
	
	if body.is_on_floor():
		if is_turning:
			velocity_change_speed = ground_decel_speed * surface_friction
		elif is_accelerating:
			velocity_change_speed = ground_accel_speed * surface_friction
		else:
			velocity_change_speed = ground_decel_speed * surface_friction
	else:
		velocity_change_speed = air_accel_speed if direction != 0 else air_decel_speed
	
	body.velocity.x = move_toward(body.velocity.x, direction * max_speed, velocity_change_speed)

func get_facing_direction() -> int:
	return _facing_direction

func get_surface_friction(body: CharacterBody2D) -> float:
	var tilemap: TileMapLayer = get_tree().get_first_node_in_group("tilemap")
	
	if not tilemap:
		return 1
		
	
	var cell := tilemap.local_to_map(body.position)
	var data: TileData = tilemap.get_cell_tile_data(cell + Vector2i(0, 1))
	
	if data:
		var surface_friction: float = data.get_custom_data("surface_friction")
		return surface_friction
	
	return 1
