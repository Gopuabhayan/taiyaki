extends Area2D

var speed = 200.0

@onready var main_scene = get_parent()

func _ready() -> void:
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)

func _process(delta: float) -> void:
	position.y += speed * delta
	if position.y > 800:
		queue_free()

func _on_body_entered(body: Node2D) -> void:
	print("hit: ", body.name)
	if body.is_in_group("player"):
		main_scene.update_score()
		queue_free()
