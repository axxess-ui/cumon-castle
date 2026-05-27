extends Area2D



func _on_body_entered(body: Node2D) -> void:
	print("Entrou:", body.name)
	if body == get_node("/root/Player"):
		get_tree().change_scene_to_file("res://scenes/KitchenEntrance.tscn")
