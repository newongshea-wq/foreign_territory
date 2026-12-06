extends Node2D

const Poison = preload("res://scripts/actors/groundskeeper_poison.gd")
var boss: EnemyActor
var timer: float = 2.0
var warning: float = 0.0
var attack: String = ""
var rotation_index: int = 0
var targets: Array[Vector2] = []
var summons: Array[WeakRef] = []
var shield: float = 0.0
var laser_time: float = 0.0
var laser_angle: float = 0.0
var laser_tick: float = 0.0
var clones: Array[Vector2] = []
var clone_time: float = 0.0
var clone_tick: float = 0.0

func enabled(key: String) -> bool:
	return bool(GameData.setting(key, true))

func point_near(center: Vector2, radius: float) -> Vector2:
	var bounds := boss.player.arena_bounds.grow(-75.0)
	return (center + Vector2.from_angle(randf_range(0.0, TAU)) * radius).clamp(bounds.position, bounds.end)

func update_attack(delta: float) -> bool:
	var hard := GameData.is_hard_mode()
	shield = maxf(0.0, shield - delta)
	if clone_time > 0.0:
		clone_time -= delta
		clone_tick -= delta
		if hard and clone_tick <= 0.0:
			clone_tick = 1.5
			for p in clones:
				shot(boss.get_parent().to_global(p), (boss.player.global_position - boss.get_parent().to_global(p)).normalized(), 300.0, 0.35)
	if laser_time > 0.0:
		laser_time -= delta
		laser_angle += deg_to_rad(120.0 if hard else 60.0) * delta
		laser_tick -= delta
		if laser_tick <= 0.0:
			laser_tick = 0.25
			for i in range(2 if hard and boss.enemy_type == "atlas" else 1):
				var end := boss.global_position + Vector2.from_angle(laser_angle + i * PI) * 1800.0
				if Geometry2D.get_closest_point_to_segment(boss.player.global_position, boss.global_position, end).distance_to(boss.player.global_position) < 24.0:
					boss.player.take_damage(boss.contact_damage * 0.65)
	queue_redraw()
	if warning > 0.0:
		warning -= delta
		if warning <= 0.0:
			execute_attack(hard)
		return true
	timer -= delta
	if timer > 0.0:
		return false
	var choices: Array[String] = []
	match boss.enemy_type:
		"rat_king": choices = ["rat_summon", "rat_poison"]
		"scarecrow": choices = ["scare_teleport", "scare_clones", "scare_barrage", "scare_summon"]
		"warden": choices = ["warden_shield", "warden_laser", "warden_missiles"]
		"atlas":
			choices = ["atlas_barrage"]
			if not enabled("atlas_phases") or boss.health_component.health / boss.health_component.max_health <= 0.7:
				choices.append_array(["atlas_laser", "atlas_summon"])
	var available: Array[String] = []
	for key in choices:
		if enabled(key): available.append(key)
	if available.is_empty():
		return false
	attack = available[rotation_index % available.size()]
	rotation_index += 1
	timer = (2.5 if hard else 4.0) if boss.enemy_type == "atlas" else (3.5 if hard else 6.0)
	warning = 0.6 if hard else 1.2
	targets.clear()
	if attack == "rat_poison" or attack == "warden_missiles":
		var count := (4 if hard else 2) if attack == "rat_poison" else (6 if hard else 3)
		for i in range(count):
			targets.append(point_near(boss.player.position, 0.0 if i == 0 else 130.0))
	elif attack == "scare_teleport":
		targets.append(point_near(boss.player.position, 250.0))
	if attack.ends_with("laser") or (attack == "atlas_barrage" and laser_time <= 0.0):
		laser_angle = (boss.player.global_position - boss.global_position).angle() - deg_to_rad(90.0 if hard else 45.0)
	return true

func execute_attack(hard: bool) -> void:
	match attack:
		"rat_summon": summon(6 if hard else 3, "rat", 18 if hard else 9)
		"rat_poison":
			for p in targets:
				var blob := Poison.new()
				blob.target = boss.player
				blob.boss = boss
				blob.damage = boss.contact_damage * 0.5
				blob.radius = 65.0
				blob.lifetime = 9.0 if hard else 6.0
				boss.get_parent().add_child(blob)
				blob.position = p
		"scare_summon": summon(6 if hard else 3, "crow", 18 if hard else 9)
		"scare_teleport": boss.position = targets[0]
		"scare_clones":
			clones.clear()
			for i in range(4 if hard else 2): clones.append(point_near(boss.position, 170.0))
			clone_time = 6.0 if hard else 4.0
		"scare_barrage", "atlas_barrage":
			var count := (24 if hard else 12) if attack == "atlas_barrage" else (16 if hard else 8)
			for i in range(count):
				var direction := Vector2.from_angle(float(i) * TAU / count + rotation_index * 0.2)
				shot(boss.global_position, direction, 450.0 if hard else 300.0, 0.75)
			if attack == "atlas_barrage" and hard and enabled("atlas_phases") and boss.health_component.health / boss.health_component.max_health <= 0.3 and enabled("atlas_laser"):
				laser_time = 1.5
		"warden_shield": shield = 3.0 if hard else 2.0
		"warden_laser", "atlas_laser": laser_time = 1.5
		"warden_missiles":
			for p in targets:
				if boss.player.position.distance_to(p) <= 65.0: boss.player.take_damage(boss.contact_damage * 1.5)
		"atlas_summon":
			summon(2 if hard else 1, "charger", 8)
			summon(2 if hard else 1, "sniper", 8)
	if attack == "rat_summon" and hard: summon(1, "charger", 18)

func shot(origin: Vector2, direction: Vector2, speed: float, multiplier: float) -> void:
	var projectile := CombatProjectile.new()
	projectile.source = boss
	projectile.hostile = true
	projectile.direction = direction
	projectile.speed = speed
	projectile.damage = boss.contact_damage * multiplier
	boss.get_parent().add_child(projectile)
	projectile.global_position = origin + direction * 36.0

func summon(count: int, kind: String, cap: int) -> void:
	var live: Array[WeakRef] = []
	for ref in summons:
		if is_instance_valid(ref.get_ref()): live.append(ref)
	summons = live
	for i in range(mini(count, cap - summons.size())):
		var enemy := EnemyActor.new()
		var behavior := "melee" if kind in ["rat", "crow"] else kind
		enemy.configure(behavior, "normal", boss.floor_number, boss.player, boss.room_number, kind, kind.capitalize())
		enemy.position = point_near(boss.position, 110.0)
		boss.get_parent().add_child(enemy)
		summons.append(weakref(enemy))

func clear_summons() -> void:
	for ref in summons:
		var enemy = ref.get_ref()
		if is_instance_valid(enemy): enemy.queue_free()

func _draw() -> void:
	if not is_instance_valid(boss): return
	if shield > 0.0: draw_arc(Vector2.ZERO, 42.0, 0.0, TAU, 48, Color.CYAN, 4.0)
	if clone_time > 0.0:
		for p in clones: draw_circle(to_local(boss.get_parent().to_global(p)), 30.0, Color(0.7, 0.4, 0.8, 0.5))
	if warning > 0.0:
		for p in targets:
			var center := to_local(boss.get_parent().to_global(p))
			draw_circle(center, 65.0, Color(1.0, 0.4, 0.1, 0.25))
			draw_arc(center, 65.0, 0.0, TAU, 48, Color.ORANGE, 2.0)
		if targets.is_empty(): draw_arc(Vector2.ZERO, 48.0, 0.0, TAU, 48, Color.ORANGE, 3.0)
	if laser_time > 0.0 or (warning > 0.0 and attack.ends_with("laser")):
		for i in range(2 if GameData.is_hard_mode() and boss.enemy_type == "atlas" else 1):
			draw_line(Vector2.ZERO, Vector2.from_angle(laser_angle + i * PI) * 1800.0, Color(1.0, 0.15, 0.15, 0.8 if laser_time > 0.0 else 0.3), 24.0 if laser_time > 0.0 else 3.0)
