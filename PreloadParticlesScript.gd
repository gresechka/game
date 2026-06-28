extends CanvasLayer

var texture_arrow_effect_activate = preload("res://Scenes/ArrowActivate.tscn")
var texture_stand_effect_activate = preload("res://Scenes/StandEffect.tscn")
var vfx_nail_tusk_spawn = preload("res://Scenes/TuskNailVFX.tscn")
var vfx_health_up = preload("res://Scenes/HealthUpParticles.tscn")
var vfx_level_up = preload("res://Scenes/LvlUpParticles.tscn")
var vfx_spin_up = preload("res://Scenes/SpinVFXFirst.tscn")
var vfx_black_hole = preload("res://Scenes/BlackHoleEffect.tscn")

var materials = [
	texture_arrow_effect_activate, 
	texture_stand_effect_activate, 
	vfx_nail_tusk_spawn, 
	vfx_health_up, 
	vfx_level_up, 
	vfx_spin_up, 
	vfx_black_hole
]

func _ready():
		for material in materials:
			var particle_instance = material.instance()
			var particle = particle_instance as Particles2D
			if particle != null:
				particle.process_material = particle.process_material
				particle.one_shot = true
				particle.modulate = Color(1, 1, 1, 0)
				particle.emitting = true
				self.add_child(particle)
