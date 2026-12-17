extends SceneTree

func _init() -> void:
	var failed := false
	var game: Node = load("res://main.tscn").instantiate()
	root.add_child(game)
	await process_frame
	game.get_node("Timer").stop()

	var player: Node2D = game.get_node("player")
	var center := player.global_position + Vector2(11, 17) * player.scale
	var caught := _spawn(game, center - Vector2(133, 204))
	for _i in 8:
		await physics_frame
	print("catch score ", game.score, " alive ", _alive(caught))
	if game.score != 1 or _alive(caught):
		push_error("catch did not score once and remove the fish")
		failed = true

	var missed := _spawn(game, Vector2(-400, 0))
	missed.position.y = 400.0
	for _i in 3:
		await process_frame
	print("miss score ", game.score, " alive ", _alive(missed))
	if game.score != 1 or _alive(missed):
		push_error("a miss changed the score or left the fish")
		failed = true

	game.score = 4
	game.catches_this_level = 4
	var overlapping := _spawn(game, center - Vector2(133, 204))
	var bystander := _spawn(game, center + Vector2(0, -180) - Vector2(133, 204))
	for _i in 8:
		await physics_frame
	print("level ", game.level, " score ", game.score, " caught ", game.catches_this_level)
	print("overlap alive ", _alive(overlapping), " bystander alive ", _alive(bystander))
	if game.level != 2 or game.score != 5 or game.catches_this_level != 0:
		push_error("level change scored the wrong fish")
		failed = true
	if _alive(overlapping) or _alive(bystander):
		push_error("fish were left on screen after the level change")
		failed = true

	game.level = 3
	game.catches_this_level = 9
	game.score = 22
	var last := _spawn(game, center - Vector2(133, 204))
	for _i in 8:
		await physics_frame
	print("win playing ", game.playing, " score ", game.score, " timer ", game.get_node("Timer").is_stopped())
	print("message ", game.get_node("Message").text)
	if game.playing or game.score != 23 or _alive(last) or not game.get_node("Timer").is_stopped():
		push_error("winning catch did not end the game")
		failed = true

	var menu: Node = load("res://main_menu.tscn").instantiate()
	root.add_child(menu)
	await process_frame
	if menu.get_node_or_null("VBoxContainer/Button") == null:
		push_error("main menu is missing the start button")
		failed = true
	menu._on_option_pressed()
	var help: Label = menu.get_node("HelpBox/VBox/Label")
	if not menu.get_node("HelpBox").visible or help.text.is_empty() or menu.get_node("VBoxContainer").visible:
		push_error("options did not open the controls")
		failed = true
	menu._on_back_pressed()
	if menu.get_node("HelpBox").visible or not menu.get_node("VBoxContainer").visible:
		push_error("back did not return to the menu")
		failed = true

	print("CHECK_OK" if not failed else "CHECK_FAIL")
	quit(1 if failed else 0)

func _spawn(game: Node, at: Vector2) -> Area2D:
	var fish: Area2D = load("res://taiyaki.tscn").instantiate()
	fish.speed = 0.0
	fish.position = at
	game.add_child(fish)
	return fish

func _alive(fish: Variant) -> bool:
	return is_instance_valid(fish) and fish.is_inside_tree()
