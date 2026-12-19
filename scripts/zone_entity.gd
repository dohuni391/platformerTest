class_name ZoneEntity extends Area2D

@export_category("Interaction Components")
@export var status_manager: StatusManager
@export var hurtbox_component: HurtboxComponent

func _ready() -> void:
	status_manager.bind(self)
	hurtbox_component.bind(self, status_manager)

func _physics_process(delta: float) -> void:
	status_manager.process_statuses(delta)
