extends Node

#enum PowerType {
	#GRANIZO_GUAYACO,
	#GUARDIA_ESPOL, Inmunidad
#}

const POWER_SCENE: Array[PackedScene] = [
	preload("res://scenes/power_ups/sopa_fiec.tscn"),
	preload("res://scenes/power_ups/bache_via_costa.tscn"),
	preload("res://scenes/power_ups/cangrejo_alborada.tscn"),
]

func get_random_power() -> BasePowerUp:
	var scene = POWER_SCENE.pick_random()
	return scene.instantiate() as BasePowerUp
