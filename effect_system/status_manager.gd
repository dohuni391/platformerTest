class_name StatusManager extends Node

signal status_applied(status: Status)
signal status_removed(status: Status)

var target: Node
# { Status: { "time_left": float, "tick_timer": float, "modifier_states": { Modifer: Variant } } }
var active_statuses: Dictionary[Status, Dictionary] = {}

func bind(_target: Node) -> void:
	target = _target

func process_statuses(delta: float) -> void:
	if active_statuses.is_empty():
		return
		
	var expired_statuses: Array[Status] = []
	
	for status in active_statuses.keys():
		var data = active_statuses[status]
		
		if status.tick_interval > 0:
			data["tick_timer"] -= delta
			if data["tick_timer"] <= 0:
				for effect in status.on_tick_effects:
					effect.apply(target)
				data["tick_timer"] += status.tick_interval 
		
		data["time_left"] -= delta
		if data["time_left"] <= 0:
			expired_statuses.append(status)
			
	for status in expired_statuses:
		remove_status(status)

func apply_status(new_status: Status, _source: Node) -> void:
	if active_statuses.has(new_status):
		match new_status.stacking_behavior:
			Status.StackingBehavior.REFRESH_DURATION:
				active_statuses[new_status]["time_left"] = new_status.duration
				return
			Status.StackingBehavior.IGNORE:
				return
	
	var neutralized: bool = false
	var statuses_to_remove: Array[Status] = []
	
	for active_status: Status in active_statuses.keys():
		if active_status.type in new_status.cancels_out:
			statuses_to_remove.append(active_status)
			neutralized = true 
			
	for s in statuses_to_remove:
		remove_status(s)
		
	if neutralized:
		return
		
	for effect in new_status.on_start_effects:
		effect.apply(target)
	
	var mod_states: Dictionary = {}
	for mod in new_status.modifiers:
		mod_states[mod] = mod.apply(target)
		
	active_statuses[new_status] = {
		"time_left": new_status.duration,
		"tick_timer": new_status.tick_interval,
		"modifier_states": mod_states
	}
	
	status_applied.emit(new_status)

func remove_status(status: Status) -> void:
	if not active_statuses.has(status):
		return
	
	var mod_states = active_statuses[status].get("modifier_states")
	for mod in status.modifiers:
		if mod_states.has(mod):
			mod.remove(target, mod_states[mod])
	
	for effect in status.on_end_effects:
		effect.apply(target)
	
	active_statuses.erase(status)
	status_removed.emit(status)
