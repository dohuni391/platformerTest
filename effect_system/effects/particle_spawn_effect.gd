class_name ParticleSpawnEffect extends Effect

@export var particle_scene: PackedScene
@export var attach_to_target: bool = false 

func apply(target: Node, source: Node = null) -> Variant:
	if not particle_scene: 
		return null
		
	var particle = particle_scene.instantiate() as Node2D
	
	if attach_to_target:
		target.add_child(particle)
	else:
		target.get_tree().current_scene.add_child(particle)
		particle.global_position = target.global_position
	
	if particle.has_signal("finished"):
		particle.finished.connect(particle.queue_free)
	
	if particle is GPUParticles2D or particle is CPUParticles2D:
		particle.one_shot = true
		particle.emitting = true
		
	return
