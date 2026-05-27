extends Node2D

func _ready() -> void:
	var player = get_node("/root/Player")
	player.min_scale = 0.6
	player.max_scale = 1.7
	player.min_y = 300
	player.max_y = 800

	player.vertical_speed_multiplier = 0.7   # anda 50% mais devagar no Y
	match Globals.last_entry:
		"FromKitchen":
			player.global_position = $StartPositionFromKitchen.global_position
		"FromHall":
			player.global_position = $StartPositionFromHall.global_position
		_:
			# caso não tenha vindo de lugar nenhum, posição padrão
			player.global_position = $StartPositionFromHall.global_position
