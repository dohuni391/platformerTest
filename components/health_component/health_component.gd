class_name HealthComponent extends Node

signal health_changed(current_health: float)
signal health_depleted

@export var max_health: float = 100.0
@onready var current_health: float = max_health

var is_hurt: bool = false
var is_dead: bool = false

func take_damage(amount: float) -> void:
	is_hurt = true
	current_health -= amount
	health_changed.emit(current_health)
	if current_health <= 0:
		is_dead = true
		health_depleted.emit()
	is_hurt = false

func take_heal(amount: float) -> void:
	current_health = min(current_health + amount, max_health)
	health_changed.emit(current_health)
