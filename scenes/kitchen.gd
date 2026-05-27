extends Node2D

func _ready() -> void:
	var player = get_node("/root/Player")
	player.min_scale = 0.5
	player.max_scale = 0.91
	player.min_y = 600
	player.max_y = 1000
	player.velocity = Vector2.ZERO
	
	match Globals.last_entry:
		"FromKitchenEntrance":
			player.global_position = $StartPositionDoor.global_position
		_:
			# caso não tenha vindo de lugar nenhum, posição padrão
			player.global_position = $StartPositionDoor.global_position
