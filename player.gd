extends CharacterBody2D

var move_speed := 360.0

func _ready() -> void:
	add_to_group("player")

func _physics_process(_delta: float) -> void:
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * move_speed
	else:
		velocity.x = move_toward(velocity.x, 0, move_speed)

	move_and_slide()
	var width := get_viewport_rect().size.x
	global_position.x = clampf(global_position.x, 18.0, width - 40.0)
