class_name AdvancedJumpComponent extends JumpComponent

@export var jump_buffer_timer: Timer
@export var coyote_timer: Timer

@export_group("Head Nudge Rays")
@export var left_head_nudge_rays: RayCast2D:
	set(value):
		left_head_nudge_rays = value
		update_configuration_warnings()
@export var center_head_nudge_rays: RayCast2D:
	set(value):
		center_head_nudge_rays = value
		update_configuration_warnings()
@export var right_head_nudge_rays: RayCast2D:
	set(value):
		right_head_nudge_rays = value
		update_configuration_warnings()

var is_going_up: bool = false
var last_frame_on_floor: bool = false

func _get_configuration_warnings() -> PackedStringArray:
	var warnings = []
	if left_head_nudge_rays == null or center_head_nudge_rays == null or right_head_nudge_rays == null:
		warnings.append("Head nudge rays are not assigned.")
	return warnings

func has_just_landed(body: CharacterBody2D) -> bool:
	return body.is_on_floor() and not last_frame_on_floor and is_jumping

func is_allowed_to_jump(body: CharacterBody2D, want_to_jump: bool) -> bool:
	return want_to_jump and (body.is_on_floor() or not coyote_timer.is_stopped())

func handle_jump(body: CharacterBody2D, want_to_jump: bool, jump_released: bool) ->  void:
	if has_just_landed(body):
		is_jumping = false
	
	if is_allowed_to_jump(body, want_to_jump):
		jump(body)
	
	handle_coyote_time(body)
	handle_jump_buffer(body, want_to_jump)
	handle_variable_jump_height(body, jump_released)
	handle_head_nudge(body)
	
	is_going_up = body.velocity.y < 0 and not body.is_on_floor()
	last_frame_on_floor = body.is_on_floor()

func has_just_stepped_off_ledge(body: CharacterBody2D) -> bool:
	return not body.is_on_floor() and last_frame_on_floor and not is_jumping

func handle_coyote_time(body: CharacterBody2D) -> void:
	if has_just_stepped_off_ledge(body):
		coyote_timer.start()
	
	if not coyote_timer.is_stopped() and not is_jumping:
		body.velocity.y = 0

func handle_jump_buffer(body: CharacterBody2D, want_to_jump: bool) -> void:
	if want_to_jump and not body.is_on_floor():
		jump_buffer_timer.start()
	
	if body.is_on_floor() and not jump_buffer_timer.is_stopped():
		jump(body)

func handle_variable_jump_height(body: CharacterBody2D, jump_released: bool) -> void:
	if jump_released and is_going_up:
		body.velocity.y = body.velocity.y/2

func handle_head_nudge(body: CharacterBody2D) -> void:
	if body.velocity.y < jump_velocity/1.5:
		var head_collision: Array[bool] = [left_head_nudge_rays.is_colliding(), center_head_nudge_rays.is_colliding(), right_head_nudge_rays.is_colliding()]
		if head_collision.count(true) == 1:
			if head_collision[0]:
				body.global_position.x += 1.25
			if head_collision[2]:
				body.global_position.x -= 1.25

func jump(body: CharacterBody2D) -> void:
	body.velocity.y = jump_velocity
	is_jumping = true
	jump_buffer_timer.stop()
	coyote_timer.stop()
