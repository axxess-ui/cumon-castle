extends CanvasLayer

func _ready():
	$Control/MenuButton.pressed.connect(_on_start_pressed)

func _on_start_pressed():
	get_tree().change_scene_to_file("res://scenes/root.tscn")
