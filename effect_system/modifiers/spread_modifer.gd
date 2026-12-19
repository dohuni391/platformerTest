class_name SpreadModifer extends Modifer

@export_file_path("*.tres") var status_to_spread_path: String
@export var spread_time: float = 1.0
@export_range(0, 1, 0.01) var spread_probability: float = 1.0

var hitbox: HitboxComponent

func apply(target: Node, source: Node = null) -> Variant:
	hitbox = target.get_node_or_null("HitboxComponent")
	var status_to_spread = load(status_to_spread_path) as Status 
	status_to_spread.trigger_delay = spread_time
	status_to_spread.trigger_chance = spread_probability
	hitbox.add_status(status_to_spread)
	hitbox.activate()
	return status_to_spread

func remove(target: Node, state: Variant) -> void:
	hitbox = target.get_node_or_null("HitboxComponent")
	hitbox.remove_status(state)
	hitbox.deactivate()
