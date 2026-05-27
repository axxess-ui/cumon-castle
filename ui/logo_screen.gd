extends CanvasLayer

func _input(event):
	if event.is_action_pressed("ui_accept_enter"):
		get_tree().change_scene_to_file("res://ui/MainMenu.tscn")
