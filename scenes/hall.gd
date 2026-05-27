extends Node2D

func _ready() -> void:
	var player = get_node("/root/Player")
	player.min_scale = 0.4
	player.max_scale = 0.9
	player.min_y = 100
	player.max_y = 600
	player.velocity = Vector2.ZERO
	
	match Globals.last_entry:
		"FromEntrance":
			player.global_position = $StartPositionFromEntrance.global_position
		"FromKitchenEntrance":
			player.global_position = $StartPositionFromKitchenEntrance.global_position
		_:
			# caso não tenha vindo de lugar nenhum, posição padrão
			player.global_position = $StartPositionFromEntrance.global_position
