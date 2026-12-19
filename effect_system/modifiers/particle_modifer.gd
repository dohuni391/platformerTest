class_name ParticleModifier extends Modifer

@export var particle_scene: PackedScene

func apply(target: Node, source: Node = null) -> Variant:
	if not particle_scene: 
		return null
		
	var particle = particle_scene.instantiate() as Node2D
	
	target.add_child(particle)
	
	if particle is GPUParticles2D or particle is CPUParticles2D:
		particle.one_shot = false
		particle.emitting = true
	
	return particle 

func remove(target: Node, state: Variant) -> void:
	var particle = state as GPUParticles2D
	
	if is_instance_valid(particle):
		particle.emitting = false
		await particle.finished
		particle.queue_free()
