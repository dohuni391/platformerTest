class_name ColorChangeEffect extends Effect

@export var tint: Color

func apply(target: Node, source: Node = null) -> Variant:
	if target is CanvasItem:
		target.self_modulate = tint
	
	for child in target.get_children():
		if child is Sprite2D or child is AnimatedSprite2D:
			child.self_modulate = tint
			break
	
	return
