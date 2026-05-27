extends Node2D

@onready var sprite: Sprite2D = $Sprite2D
@onready var area: Area2D = $Area2D

var item_name := "dinheiro"
@export var appear_after_video := "res://assets/videos/salivadripping.ogv"  # agora só aparece após vídeo do client

func _ready():
	# Se o item já foi permanentemente coletado, não mostrar a cena
	if Globals.is_item_collected(item_name):
		print("Dinheiro já foi permanentemente coletado, removendo da cena")
		queue_free()
		return

	# Se o vídeo já foi mostrado, habilitar imediatamente
	if Globals.is_video_shown(appear_after_video):
		area.connect("body_entered", Callable(self, "_on_body_entered"))
		visible = true
		area.monitoring = true
		print("Dinheiro: vídeo já exibido, item habilitado")
	else:
		# esconder e aguardar sinal
		visible = false
		area.monitoring = false
		if Globals.has_method("connect"):
			Globals.connect("video_shown", Callable(self, "_on_global_video_shown"))
		print("Dinheiro: aguardando vídeo", appear_after_video)



func _on_body_entered(body):
	if body.name == "Player": # garante que é o jogador
		if not Globals.inventory.has(item_name):
			Globals.inventory.append(item_name)
			Globals.mark_item_collected(item_name)  # Marcar permanentemente
			HUD.add_item_icon(item_name)
			print("Dinheiro coletado!")
			queue_free() # some da cena

func _on_global_video_shown(path):
	if path == appear_after_video:
		print("Dinheiro: vídeo recebido, habilitando item")
		visible = true
		area.monitoring = true
		area.connect("body_entered", Callable(self, "_on_body_entered"))
		# opcional: desconectar do sinal
