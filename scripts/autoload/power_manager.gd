extends Node

#enum PowerType {
	#NONE,
	#SOPA_FIEC,
	#BACHE_VIA_COSTA, / Racimo de verde
	#GRANIZO_GUAYACO,
	#GUARDIA_ESPOL, Inmunidad
	#CANGREJO_ALBORADA / ataque dirigido
#}

const POWER_SCENE: Array[PackedScene] = [
	preload("res://scenes/power_ups/sopa_fiec.tscn"),
	preload("res://scenes/power_ups/bache_via_costa.tscn")
]

func get_random_power() -> BasePowerUp:
	var scene = POWER_SCENE.pick_random()
	return scene.instantiate() as BasePowerUp


#func get_power_name(power: PowerType) -> String:
	#match power:
		#PowerType.SOPA_FIEC:
			#return "Sopa de la FIEC"
#
		#PowerType.BACHE_VIA_COSTA:
			#return "Bache de la Vía a la Costa"
#
		#PowerType.GRANIZO_GUAYACO:
			#return "Granizo Guayaco"
#
		#PowerType.GUARDIA_ESPOL:
			#return "Guardia de ESPOL"
#
		#PowerType.CANGREJO_ALBORADA:
			#return "Cangrejo de Alborada"
#
		#_:
			#return "Sin poder"
