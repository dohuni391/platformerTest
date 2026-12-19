class_name DamageEffect extends Effect

@export var amount: float = 10.0

func apply(target: Node, source: Node = null) -> Variant:
	var health_component: HealthComponent = target.get_node_or_null("HealthComponent")
	if health_component:
		health_component.take_damage(amount)
	return
