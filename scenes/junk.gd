extends Node2D

func _ready() -> void:
	var player = get_node("/root/Player")
	player.min_scale = 0.4
	player.max_scale = 0.9
	player.min_y = 100
	player.max_y = 600
	
	match Globals.last_entry:
		"FromAlley":
			player.global_position = $StartPositionFromStreet.global_position
		_:
			# caso não tenha vindo de lugar nenhum, posição padrão
			player.global_position = $StartPositionFromStreet.global_position

	# aplicar escala após posicionar o jogador para evitar herança de escala da cena anterior
	player._apply_auto_scale()
