@tool
class_name AeroviaCable
extends Area2D

@export var start_point: Vector2 = Vector2.ZERO:
	set(value):
		start_point = value
		_refresh_geometry()

@export var end_point: Vector2 = Vector2(400, 200): # Diagonal hacia abajo por defecto
	set(value):
		end_point = value
		_refresh_geometry()

@export var slide_speed: float = 480.0
@export var vertical_offset: float = 18.0 # Distancia del jugador respecto al cable (colgado)

var line_visual: Line2D
var collision_shape: CollisionShape2D

var cable_direction: Vector2 = Vector2.RIGHT
var cable_length: float = 0.0
var cooldown_players: Dictionary = {}


func _ready() -> void:
	collision_layer = 0
	collision_mask = 2 # Detecta exclusivamente al Player (Layer 2)

	_ensure_cable_nodes()
	_setup_cable_geometry()

	if Engine.is_editor_hint():
		return

	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


func _refresh_geometry() -> void:
	if not is_inside_tree():
		return
	_ensure_cable_nodes()
	_setup_cable_geometry()


func _ensure_cable_nodes() -> void:
	if not is_instance_valid(line_visual):
		line_visual = get_node_or_null("Line2D") as Line2D
		if not line_visual:
			for child in get_children():
				if child is Line2D:
					line_visual = child
					break
		if not line_visual:
			line_visual = Line2D.new()
			line_visual.name = "Line2D"
			add_child(line_visual)

	if not is_instance_valid(collision_shape):
		collision_shape = get_node_or_null("CollisionShape2D") as CollisionShape2D
		if not collision_shape:
			for child in get_children():
				if child is CollisionShape2D:
					collision_shape = child
					break
		if not collision_shape:
			collision_shape = CollisionShape2D.new()
			collision_shape.name = "CollisionShape2D"
			add_child(collision_shape)


func _setup_cable_geometry() -> void:
	var diff: Vector2 = end_point - start_point
	cable_length = diff.length()
	if cable_length <= 0.001:
		cable_direction = Vector2.RIGHT
		return
	cable_direction = diff / cable_length

	# Configurar visual
	line_visual.position = Vector2.ZERO
	line_visual.rotation = 0.0
	line_visual.scale = Vector2.ONE
	line_visual.clear_points()
	line_visual.add_point(start_point)
	line_visual.add_point(end_point)
	line_visual.width = 4.0
	line_visual.default_color = Color(0.2, 0.22, 0.25, 1.0) # Gris acero de cable

	# Configurar colisión alineada a la diagonal
	var rect := RectangleShape2D.new()
	rect.size = Vector2(cable_length, 16.0)
	collision_shape.shape = rect
	collision_shape.position = (start_point + end_point) * 0.5
	collision_shape.rotation = diff.angle()
	collision_shape.scale = Vector2.ONE


func _get_world_cable_direction() -> Vector2:
	return (to_global(end_point) - to_global(start_point)).normalized()


func _physics_process(_delta: float) -> void:
	if Engine.is_editor_hint() or cable_length <= 0.001:
		return

	for body in get_overlapping_bodies():
		if body.is_in_group("player") and body.get("is_grinding"):
			# Verificar si el jugador llegó al final del cable
			var local_pos: Vector2 = to_local(body.global_position - Vector2(0, vertical_offset))
			var progress: float = (local_pos - start_point).dot(cable_direction)
			if progress >= cable_length or progress < -10.0:
				_detach_player(body)


func _on_body_entered(body: Node2D) -> void:
	if cable_length <= 0.001:
		return
	if not body.is_in_group("player"):
		return
	if cooldown_players.get(body, false):
		return
	if body.has_method("start_grind"):
		# Proyectar la posición del jugador sobre la línea del cable para un enganche limpio
		var local_player: Vector2 = to_local(body.global_position)
		var projected_dist: float = clampf((local_player - start_point).dot(cable_direction), 0.0, cable_length)
		var snap_world: Vector2 = to_global(start_point + cable_direction * projected_dist) + Vector2(0, vertical_offset)

		body.start_grind(_get_world_cable_direction(), slide_speed, snap_world)


func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player") and body.get("is_grinding"):
		_detach_player(body)


func _detach_player(player: Node2D) -> void:
	if player.has_method("stop_grind"):
		player.stop_grind()
		cooldown_players[player] = true
		await get_tree().create_timer(0.25).timeout
		cooldown_players.erase(player)
