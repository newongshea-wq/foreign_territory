extends Node2D

var target: PlayerController
var boss: Node2D
var damage: float = 1.0
var lifetime: float = 6.0
var radius: float = 55.0
var _tick: float = 0.0

func _ready() -> void:
	z_index = 0
	add_to_group("groundskeeper_poison")

func _physics_process(delta: float) -> void:
	lifetime -= delta
	if lifetime <= 0.0 or not is_instance_valid(boss) or not is_instance_valid(target) or not target.is_alive():
		queue_free()
		return
	_tick = maxf(0.0, _tick - delta)
	if global_position.distance_to(target.global_position) <= radius and _tick <= 0.0:
		target.take_damage(damage)
		_tick = 0.5
	queue_redraw()

func _draw() -> void:
	var alpha := minf(1.0, lifetime)
	draw_circle(Vector2.ZERO, radius, Color(0.22, 0.65, 0.08, 0.48 * alpha))
	draw_arc(Vector2.ZERO, radius, 0.0, TAU, 48, Color(0.5, 0.95, 0.15, 0.85 * alpha), 2.0)
	for i in range(5):
		var offset := Vector2.from_angle(float(i) * TAU / 5.0) * radius * 0.48
		draw_circle(offset, radius * 0.18, Color(0.55, 0.95, 0.18, 0.5 * alpha))
