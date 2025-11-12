extends OmniLight3D

@export var noise: NoiseTexture3D
var time_passed := 0.0

func _process(delta: float) -> void:
	time_passed += delta
	
	var sampledNoise = noise.noise.get_noise_1d(time_passed)
	sampledNoise = abs(sampledNoise)
	print(sampledNoise)
	light_energy = 0.3+sampledNoise
	pass
