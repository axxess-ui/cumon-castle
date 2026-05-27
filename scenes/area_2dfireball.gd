extends Area2D

@export var velocidade := 250.0
@export var crescimento := 0.8

func _process(delta):
	position.y += velocidade * delta
	scale += Vector2(crescimento, crescimento) * delta
	
	# Remove quando sair da tela
	if position.y > get_viewport_rect().size.y + 200:
		queue_free()
