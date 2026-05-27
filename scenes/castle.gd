extends Node2D

func _ready() -> void:
	var player = get_node("/root/Player")
	player.min_scale = 0.0001
	player.max_scale = 0.9
	player.min_y = 500
	player.max_y = 700
	player.vertical_speed_multiplier = 0.7 
	
	match Globals.last_entry:
		"FromRoot":
			player.global_position = $StartPositionFromStreet.global_position
		"FromJunk":
			player.global_position = $StartPositionFromJunk.global_position
		_:
			# caso não tenha vindo de lugar nenhum, posição padrão
			player.global_position = $StartPositionFromStreet.global_position
