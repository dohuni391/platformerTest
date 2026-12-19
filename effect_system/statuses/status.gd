class_name Status extends Resource

enum StatusType {
	NONE,
	BURNED
}

enum StackingBehavior {
	REFRESH_DURATION,
	IGNORE
}

@export var type: StatusType = StatusType.NONE
@export var display_name: String

@export_category("Timing")
@export var duration: float = 5.0
@export var tick_interval: float = 1.0

@export var trigger_delay: float = 0.0
@export var trigger_chance: float = 1.0

@export_category("Mechanics")
@export var stacking_behavior: StackingBehavior = StackingBehavior.REFRESH_DURATION

@export var cancels_out: Array[StatusType] = []
@export var on_cancel_effects: Array[Effect]

@export_category("Effects")
@export_group("Modifers")
@export var modifiers: Array[Modifer]

@export_group("Effects")
@export var on_start_effects: Array[Effect]
@export var on_tick_effects: Array[Effect]
@export var on_end_effects: Array[Effect]
