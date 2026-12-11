extends Area2D
class_name RewardPickup

signal collected(pickup_kind: String)

var pickup_kind: String = "upgrade"
var _age: float = 0.0

const UPGRADE_ICON := preload("res://assets/drops/Book.png")
const AUGMENT_ICON := preload("res://assets/drops/ScrollEmpty.png")
const SHIP_PART_ICONS := [
	preload("res://assets/drops/Caltrop.png"),
	preload("res://assets/drops/Scroll.png"), 
	preload("res://assets/drops/BarMithril.png"), 
]
var part_index: int = 0  # which boss part this is (main.gd sets it)
const ICON_SCALE := 1.0  

# enables collection when the player touches the reward
func _ready() -> void:
	collision_layer = 0
	collision_mask = 1
	var collision := CollisionShape2D.new()
	var circle := CircleShape2D.new()
	circle.radius = 17.0
	collision.shape = circle
	add_child(collision)
	body_entered.connect(_on_body_entered)


# animates the pickup and draws its placeholder marker
func _process(delta: float) -> void:
	_age += delta
	queue_redraw()


# collects pickups at the extended radius of the scrap collector relic
func _physics_process(_delta: float) -> void:
	if is_queued_for_deletion():
		return
	for node in get_tree().get_nodes_in_group("player"):
		var target := node as PlayerController
		if target == null or not target.is_alive():
			continue
		if target.global_position.distance_to(global_position) <= target.relic_controller.get_pickup_radius():
			_on_body_entered(target)
			break


# drop different rewards and ship repair parts
func _draw() -> void:
	var center := Vector2(0.0, sin(_age * 3.0) * 3.0)
	var icon: Texture2D = null
	if pickup_kind == "upgrade":
		icon = UPGRADE_ICON
	elif pickup_kind == "relic":
		icon = AUGMENT_ICON
	elif pickup_kind == "ship_part":
		icon = SHIP_PART_ICONS[part_index % SHIP_PART_ICONS.size()]
	if icon != null:
		var size := icon.get_size() * ICON_SCALE
		draw_texture_rect(icon, Rect2(center - size / 2.0, size), false)
		return
	var color := Color(1.0, 0.82, 0.22)  # ship part
	draw_circle(center, 14.0, color)
	draw_arc(center, 19.0, 0.0, TAU, 30, color.darkened(0.25), 2.0)


# sends the collected reward to the main gameplay controller
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and not is_queued_for_deletion():
		collected.emit(pickup_kind)
		queue_free()
