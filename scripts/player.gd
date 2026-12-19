class_name Player extends BodyEntity

@export var input_component: InputComponent
@onready var advanced_jump_component: AdvancedJumpComponent = jump_component as AdvancedJumpComponent

func _ready() -> void:
	super._ready()

func _physics_process(delta: float) -> void:
	super._physics_process(delta)
	movement_component.handle_horizontal_movement(self, input_component.input_horizontal)
	advanced_jump_component.handle_jump(self, input_component.get_jump_input(), input_component.get_jump_input_released())
	
	animation_component.handle_move_animation(input_component.input_horizontal)
	animation_component.handle_jump_animation(advanced_jump_component.is_going_up, gravity_component.is_falling)
	
	move_and_slide()
