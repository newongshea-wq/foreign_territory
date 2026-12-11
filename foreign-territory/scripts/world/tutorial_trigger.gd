extends Area2D
class_name TutorialTrigger

@export var id: String = ""
@export_multiline var text: String = ""
@export var until_action: String = ""


# watches for the player on layer 1
func _ready() -> void:
	collision_layer = 0
	collision_mask = 1
	monitoring = true
	body_entered.connect(_on_body_entered)


# shows this zone's hint once, the first time the player walks in
func _on_body_entered(body: Node2D) -> void:
	if not body.is_in_group("player") or text.is_empty():
		return
	var hint_id := id if not id.is_empty() else str(get_path())
	get_tree().call_group("hud", "show_tutorial", hint_id, text, until_action)
	set_deferred("monitoring", false)
