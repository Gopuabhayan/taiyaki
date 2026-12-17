extends Control


func _ready() -> void:
	if OS.has_feature("web"):
		$VBoxContainer/Button3.hide()
	$HelpBox.hide()


func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://main.tscn")


func _on_option_pressed() -> void:
	$VBoxContainer.hide()
	$HelpBox.show()


func _on_back_pressed() -> void:
	$HelpBox.hide()
	$VBoxContainer.show()


func _on_exit_pressed() -> void:
	get_tree().quit()
