extends Node

var score = 0
var taiyaki_scene = preload("res://taiyaki.tscn")

func _on_timer_timeout() -> void:
	print("timer fired")
	var screen_width = get_viewport().get_visible_rect().size.x
	var taiyaki = taiyaki_scene.instantiate()
	taiyaki.position = Vector2(randf_range(50, screen_width - 50), -50)
	add_child(taiyaki)

func update_score():
	score += 1
	$Score.text = "Score: " + str(score)
