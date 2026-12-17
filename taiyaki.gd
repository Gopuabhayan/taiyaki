extends Area2D

var speed := 200.0
var resolved := false
var main_scene: Node

func _ready() -> void:
	add_to_group("fish")
	main_scene = get_parent()
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)

func _process(delta: float) -> void:
	if resolved:
		return
	position.y += speed * delta
	var bottom := get_viewport().get_visible_rect().size.y
	if position.y + $Sprite2D.position.y > bottom + 24.0:
		resolved = true
		if main_scene and main_scene.has_method("on_miss"):
			main_scene.on_miss()
		queue_free()

func _on_body_entered(body: Node2D) -> void:
	if resolved or not body.is_in_group("player"):
		return
	resolved = true
	set_deferred("monitoring", false)
	if main_scene and main_scene.has_method("update_score"):
		main_scene.update_score()
	queue_free()

func dismiss() -> void:
	if resolved:
		return
	resolved = true
	set_deferred("monitoring", false)
	queue_free()
