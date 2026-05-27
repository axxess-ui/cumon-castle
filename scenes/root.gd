extends Node2D

func _ready() -> void:
	var player = get_node("/root/Player")  # pega o Player autoload
	
	# ESCALA VERTICAL (eixo Y: cima/baixo)
	player.min_scale = 0.1          # tamanho mínimo quando está no topo (min_y)
	player.max_scale = 1.0          # tamanho máximo quando está no fundo (max_y)
	
	# ESCALA HORIZONTAL (eixo X: esquerda/direita)
	player.min_scale_x = -0.1        # tamanho mínimo quando está na esquerda (min_x)
	player.max_scale_x = 0.5        # tamanho máximo quando está na direita (max_x)
	
	# LIMITES VERTICAIS (eixo Y)
	player.min_y = 100              # posição Y do topo da área (onde começa a ficar pequeno)
	player.max_y = 900              # posição Y do fundo da área (onde fica grande)
	
	# LIMITES HORIZONTAIS (eixo X)
	player.min_x = 0               # posição X da esquerda da área (onde começa a ficar pequeno)
	player.max_x = 2000             # posição X da direita da área (onde fica grande)
	
	# EXPONENTE: controla a curva de crescimento (>1 crescimento mais rápido embaixo/direita, <1 mais lento)
	player.scale_exponent = 1.5
	
	# Aplica a escala imediatamente com todos os valores acima
	player._apply_auto_scale()
	
	player.velocity = Vector2.ZERO

	match Globals.last_entry:
		"FromEntrance":
			player.global_position = $DinnerExit.global_position
		"FromAlley":
			player.global_position = $AlleyExit.global_position
		_:
			# caso não tenha vindo de lugar nenhum, posição padrão
			player.global_position = $Inicio.global_position
