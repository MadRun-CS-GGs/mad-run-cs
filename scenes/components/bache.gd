extends Area2D

@export var immunity_duration: float = 2.0
@export var lifetime: float = 8.0
@export var stun_duration: float = 1.5

@onready var collision: CollisionShape2D = $CollisionShape2D

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	_start_immunity()
	_start_lifetime()


func _start_immunity() -> void:
	collision.set_deferred("disabled", true)
	await get_tree().create_timer(immunity_duration).timeout
	collision.set_deferred("disabled", false)


func _start_lifetime() -> void:
	if lifetime <= 0:
		return
	
	await get_tree().create_timer(lifetime).timeout
	if is_instance_valid(self):
		queue_free()


func _on_body_entered(body: Node2D) -> void:
	if not body.is_in_group("player"):
		return
	
	if not body.has_method("stun"):
		return
	
	body.stun(stun_duration)
	queue_free()
