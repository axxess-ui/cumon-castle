extends Node2D

func _ready() -> void:
	var player = get_node("/root/Player")
	player.min_scale = 0.91
	player.max_scale = 0.91
	player.min_y = 600
	player.max_y = 1000
	player.velocity = Vector2.ZERO
	
	match Globals.last_entry:
		"FromStreet":
			player.global_position = $StartPositionFromStreet.global_position
		"FromHall":
			player.global_position = $StartPositionFromHall.global_position
		_:
			# caso não tenha vindo de lugar nenhum, posição padrão
			player.global_position = $StartPositionFromStreet.global_position
