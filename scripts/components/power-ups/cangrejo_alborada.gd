class_name CangrejoAlborada extends BasePowerUp

const PROYECTIL_SCENE := preload("res://scenes/components/cangrejo_proyectil.tscn")

func get_power_name() -> String:
	return "Cangrejo de Alborada"


func activate() -> void:
	var proyectil: CangrejoProyectil = PROYECTIL_SCENE.instantiate() as CangrejoProyectil

	proyectil.direction = player.last_dir

	var entities := player.get_tree().get_first_node_in_group("entities")
	if entities != null:
		entities.add_child(proyectil)
	else:
		player.get_parent().add_child(proyectil)

	proyectil.global_position = player.global_position

	power_finished.emit()
