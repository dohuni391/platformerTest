class_name KnockbackEffect extends Effect

enum KnockbackMode { RELATIVE_TO_SOURCE, RELATIVE_TO_TARGET, DIRECT_VECTOR }

@export var mode: KnockbackMode = KnockbackMode.RELATIVE_TO_SOURCE

@export_group("Relative Settings")
@export var force_amount: float = 100.0
@export var pop_up_force: float = -50.0

@export_group("Direct Settings")
@export var direct_vector: Vector2 = Vector2(0, -100)

func apply(target: Node, source: Node = null) -> Variant:
	if not target is BodyEntity:
		return
	
	target = target as BodyEntity
	var final_knockback := Vector2.ZERO
	
	match mode:
		KnockbackMode.RELATIVE_TO_SOURCE:
			if source != null:
				var direction = source.global_position.direction_to(target.global_position)
				final_knockback = direction * force_amount
				final_knockback.y += pop_up_force
		
		KnockbackMode.RELATIVE_TO_TARGET:
			var x_direction = target.movement_component.get_facing_direction()
			final_knockback = Vector2(x_direction, 0) * force_amount
			final_knockback.y += pop_up_force
		
		KnockbackMode.DIRECT_VECTOR:
			final_knockback = direct_vector
			
	# Apply the calculated force
	if final_knockback != Vector2.ZERO:
		target.velocity += final_knockback
	
	return
