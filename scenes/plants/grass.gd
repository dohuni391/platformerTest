class_name Grass extends ZoneEntity

@export var max_skew: float = 1.0
@export var spring_speed: float = 8.0

var entities_in_grass: Array[Node2D] = []
var current_skew: float = 0.0

func _ready() -> void:
	super._ready()
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node2D) -> void:
	if not entities_in_grass.has(body):
		entities_in_grass.append(body)

func _on_body_exited(body: Node2D) -> void:
	if entities_in_grass.has(body):
		entities_in_grass.erase(body)

func _physics_process(delta: float) -> void:
	super._physics_process(delta)

func _process(delta: float) -> void:
	var target_skew: float = 0.0
	
	if entities_in_grass.size() > 0:
		var final_direction: float = 0.0
		
		for entity in entities_in_grass:
			var direction = global_position.direction_to(entity.global_position)
			final_direction += direction.x
		
		final_direction = clamp(final_direction, -1.0, 1.0)
		target_skew = -final_direction * max_skew
		
	current_skew = lerp(current_skew, target_skew, delta * spring_speed)
	$Sprite2D.material.set_shader_parameter("skew", current_skew)
