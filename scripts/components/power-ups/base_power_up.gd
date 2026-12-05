class_name BasePowerUp extends Node

## Duración del poder en segundos.
@export var duration: float = 3.0

## Señal emitida cuando el poder termina su ejecución.
signal power_finished

## Referencia al jugador que porta el poder.
var player: CharacterBody2D


## Nombre del poder para el HUD.
## Las subclases deben sobreescribir este método.
func get_power_name() -> String:
	assert(false, "BasePowerUp.get_power_name() debe ser sobreescrito en: " + get_script().resource_path)
	return ""


## Lógica de activación del poder.
## Las subclases deben sobreescribir este método.
## Al terminar (ya sea por duración o por condición), deben
## llamar power_finished.emit() para notificar al jugador.
func activate() -> void:
	assert(false, "BasePowerUp.activate() debe ser sobreescrito en: " + get_script().resource_path)


## Llamado por el jugador cuando recibe un poder nuevo mientras
## este todavía está activo. Debe revertir cualquier efecto
## aplicado y emitir power_finished.
func cleanup() -> void:
	power_finished.emit()
