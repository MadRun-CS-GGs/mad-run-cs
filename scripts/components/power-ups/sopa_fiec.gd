class_name SopaFiec extends BasePowerUp

@export var speed_multiplier: float = 1.30
@export var acceleration_multiplier: float = 1.30


func get_power_name() -> String:
	return "Sopa de la FIEC"


func activate() -> void:
	player.speed_power_multiplier = speed_multiplier
	player.acceleration_power_multiplier = acceleration_multiplier

	print(player.name, " tiene Speed Boost durante ", duration, " segundos")

	var timer := player.get_tree().create_timer(duration)
	await timer.timeout

	_reset_player_speed()

	print(player.name, " terminó Speed Boost")

	power_finished.emit()


func cleanup() -> void:
	_reset_player_speed()
	power_finished.emit()


func _reset_player_speed() -> void:
	if is_instance_valid(player):
		player.speed_power_multiplier = 1.0
		player.acceleration_power_multiplier = 1.0
