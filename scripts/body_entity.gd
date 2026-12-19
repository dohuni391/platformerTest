class_name BodyEntity extends CharacterBody2D

@export_category("Movement Components")
@export var movement_component: MovementComponent
@export var jump_component: JumpComponent
@export var gravity_component: GravityComponent

@export_category("Visual Components")
@export var animation_component: AnimationComponent

@export_category("Interaction Components")
@export var status_manager: StatusManager
@export var hurtbox_component: HurtboxComponent
@export var health_component: HealthComponent

func _ready() -> void:
	status_manager.bind(self)
	hurtbox_component.bind(self, status_manager)

func _physics_process(delta: float) -> void:
	gravity_component.handle_gravity(self, delta)
	status_manager.process_statuses(delta)
	move_and_slide()
