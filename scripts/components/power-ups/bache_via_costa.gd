class_name BacheViaCosta extends BasePowerUp

const BACHE_SCENE := preload("res://scenes/components/bache.tscn")

func get_power_name() -> String:
	return "Bache de la Vía a la Costa"


func activate() -> void:
	var bache: Area2D = BACHE_SCENE.instantiate()
	
	var spawn_pos := player.global_position
	spawn_pos.y += 16.0 #justo debajo de los pies
	
	bache.global_position = spawn_pos
	
	var entities := player.get_tree().get_first_node_in_group("entities")
	if entities != null:
		entities.add_child(bache)
	else:
		player.get_parent().add_child(bache)
	
	power_finished.emit()
