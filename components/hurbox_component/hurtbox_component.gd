class_name HurtboxComponent extends Area2D

var target: Node
var status_manager: StatusManager

func bind(_target: Node, _status_manager: StatusManager = null) -> void:
	target = _target
	status_manager = _status_manager

func receive_effect(effect: Effect, source: Node) -> void:
	effect.apply(target, source)

func receive_effects(effects: Array[Effect], source: Node) -> void:
	for effect in effects:
		receive_effect(effect, source)

func receive_status(status: Status, source: Node) -> void:
	if status_manager:
		status_manager.apply_status(status, source)

func receive_statuses(statuses: Array[Status], source: Node) -> void:
	for status in statuses:
		receive_status(status, source)

func receive_payload(effects: Array[Effect], statuses: Array[Status], source: Node) -> void:
	receive_effects(effects, source)
	receive_statuses(statuses, source)
