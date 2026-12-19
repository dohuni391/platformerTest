class_name HitboxComponent extends Area2D

@export var effects: Array[Effect] = []
@export var statuses: Array[Status] = []

# { HurtboxComponenet: { Status: float (time_spent), Status: float (time_spent) } }
var active_hurtboxes: Dictionary[HurtboxComponent, Dictionary] = {}

func _ready() -> void:
	area_entered.connect(_on_area_entered)
	area_exited.connect(_on_area_exited)
	set_process(false)

func _process(delta: float) -> void:
	if active_hurtboxes.is_empty():
		set_process(false)
		return
	
	for hurtbox in active_hurtboxes.keys():
		var status_timers = active_hurtboxes[hurtbox]
		
		for status in statuses:
			if not status_timers.has(status):
				status_timers[status] = 0.0
			
			status_timers[status] += delta
			_evaluate_status(hurtbox, status, status_timers[status])

func _evaluate_status(hurtbox: HurtboxComponent, status: Status, time_spent: float) -> void:
	if time_spent >= status.trigger_delay:
		if randf() <= status.trigger_chance:
			hurtbox.receive_status(status, self)
			
		active_hurtboxes[hurtbox][status] = 0.0

#region Payload Management
func add_effect(effect: Effect) -> void:
	effects.append(effect)

func remove_effect(effect: Effect) -> void:
	effects.erase(effect)

func add_status(status: Status) -> void:
	if not statuses.has(status):
		statuses.append(status)
		
		if monitoring:
			for hurtbox in active_hurtboxes.keys():
				if not active_hurtboxes[hurtbox].has(status):
					active_hurtboxes[hurtbox][status] = 0.0

func remove_status(status: Status) -> void:
	statuses.erase(status)
	
	for hurtbox in active_hurtboxes.keys():
		active_hurtboxes[hurtbox].erase(status)
#endregion

#region State Management
func activate() -> void:
	if not monitoring:
		set_deferred("monitoring", true)
	
	await get_tree().process_frame
	
	for area in get_overlapping_areas():
		_add_hurtbox(area)

func deactivate() -> void:
	if monitoring:
		set_deferred("monitoring", false)
	active_hurtboxes.clear()
	set_process(false)
#endregion

#region Collision Logic
func _on_area_entered(area: Area2D) -> void:
	_add_hurtbox(area)

func _on_area_exited(area: Area2D) -> void:
	if active_hurtboxes.has(area as HurtboxComponent):
		active_hurtboxes.erase(area)
	
	if statuses.is_empty():
		set_process(false)

func _add_hurtbox(area: Area2D):
	if area is HurtboxComponent:
		if self.owner == area.owner:
			return
		
		area.receive_effects(effects, self)
		
		if not statuses.is_empty():
			if not active_hurtboxes.has(area):
				active_hurtboxes[area as HurtboxComponent] = {}
			
			for status in statuses:
				if not active_hurtboxes[area as HurtboxComponent].has(status):
					active_hurtboxes[area as HurtboxComponent][status] = 0.0
			
			set_process(true)
#endregion
