extends Node

var score := 0
var level := 1
var catches_this_level := 0
var playing := true
var _banner_id := 0

const LEVELS: Array[Dictionary] = [
	{"fall": 130.0, "interval": 1.25, "goal": 5, "player_speed": 360.0},
	{"fall": 200.0, "interval": 0.9, "goal": 8, "player_speed": 420.0},
	{"fall": 280.0, "interval": 0.62, "goal": 10, "player_speed": 500.0},
]

var taiyaki_scene = preload("res://taiyaki.tscn")
var sfx: Node

func _ready() -> void:
	sfx = preload("res://sfx.gd").new()
	add_child(sfx)
	_apply_level()
	sfx.play("level")
	_show_banner("Level 1")

func _unhandled_input(event: InputEvent) -> void:
	if not playing and event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_R:
		get_tree().reload_current_scene()

func _on_timer_timeout() -> void:
	if not playing:
		return
	var taiyaki := taiyaki_scene.instantiate()
	var sprite := taiyaki.get_node("Sprite2D") as Sprite2D
	var width := get_viewport().get_visible_rect().size.x
	var min_x := 20.0 - sprite.position.x
	var max_x := width - 20.0 - sprite.position.x
	taiyaki.position = Vector2(randf_range(min_x, max_x), -sprite.position.y - 24.0)
	taiyaki.speed = float(_current()["fall"])
	add_child(taiyaki)

func update_score() -> void:
	if not playing:
		return
	score += 1
	catches_this_level += 1
	sfx.play("catch")
	_refresh_hud()
	if catches_this_level < int(_current()["goal"]):
		return
	if level >= LEVELS.size():
		_win()
		return
	level += 1
	catches_this_level = 0
	_clear_fish()
	_apply_level()
	sfx.play("level")
	_show_banner("Level %d" % level)

func on_miss() -> void:
	if playing:
		sfx.play("miss")

func _win() -> void:
	playing = false
	_banner_id += 1
	$Timer.stop()
	_clear_fish()
	_refresh_hud()
	$Message.text = "You win!\nPress R to play again"
	sfx.play("win")

func _apply_level() -> void:
	var data := _current()
	$Timer.wait_time = float(data["interval"])
	$Timer.start()
	$player.move_speed = float(data["player_speed"])
	_refresh_hud()

func _refresh_hud() -> void:
	$Score.text = "Score: %d" % score
	$Level.text = "Level %d" % level
	$Goal.text = "Caught %d / %d" % [catches_this_level, int(_current()["goal"])]

func _clear_fish() -> void:
	for fish in get_tree().get_nodes_in_group("fish"):
		if is_instance_valid(fish) and fish.has_method("dismiss"):
			fish.dismiss()

func _show_banner(text: String) -> void:
	_banner_id += 1
	var id := _banner_id
	$Message.text = text
	await get_tree().create_timer(1.2).timeout
	if is_instance_valid(self) and id == _banner_id:
		$Message.text = ""

func _current() -> Dictionary:
	return LEVELS[level - 1]
