extends CanvasLayer

func _ready():
	# opcional: deixar fundo preto
	$Control.modulate = Color(0, 0, 0, 1)

func _input(event):
	if event.is_action_pressed("ui_accept_enter"):
		get_tree().change_scene_to_file("res://ui/WarningScreen2.tscn")
