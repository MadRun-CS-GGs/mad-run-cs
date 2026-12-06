class_name CangrejoProyectil extends Area2D

@export var speed: float = 350.0
@export var slow_duration: float = 3.0
@export var slow_multiplier: float = 0.5
@export var lifetime: float = 5.0

# 1 = derecha, -1 = izquierda
var direction: float = 1.0

func _ready() -> void:
	_start_lifetime()
	_connect_signals_next_physics_frame()


func _connect_signals_next_physics_frame() -> void:
	# Espera un frame de física completo antes de activar la detección.
	# Esto garantiza que el jugador que disparó el proyectil ya no esté
	# solapado cuando body_entered empiece a escuchar.
	await get_tree().physics_frame
	if is_instance_valid(self):
		body_entered.connect(_on_body_entered)


func _physics_process(delta: float) -> void:
	global_position.x += direction * speed * delta


func _start_lifetime() -> void:
	await get_tree().create_timer(lifetime).timeout
	if is_instance_valid(self):
		queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		if body.has_method("slow"):
			body.slow(slow_duration, slow_multiplier)
	
	queue_free()
