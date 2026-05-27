extends Node2D

@onready var sprite: Sprite2D = $Sprite2D
@onready var area: Area2D = $Area2D


var item_name := "valvula"
@export var appear_after_video := "res://assets/videos/annakedwomanmanperformogv.ogv"  # vídeo do bum por padrão

func _ready():
	# Se o item já foi permanentemente coletado, não mostrar a cena
	if Globals.is_item_collected(item_name):
		print("Valvula já foi permanentemente coletada, removendo da cena")
		queue_free()
		return

	# Se o vídeo já foi exibido, habilitar o item normalmente
	if Globals.is_video_shown(appear_after_video):
		area.connect("body_entered", Callable(self, "_on_body_entered"))
		visible = true
		area.monitoring = true
		print("Valvula: vídeo já exibido, item habilitado")
	else:
		# esconder e aguardar sinal de vídeo
		visible = false
		area.monitoring = false
		# conectar ao sinal global para aparecer quando o vídeo for mostrado
		if Globals.has_method("connect"):
			Globals.connect("video_shown", Callable(self, "_on_global_video_shown"))
		print("Valvula: aguardando vídeo", appear_after_video)

func _on_body_entered(body):
	if body.name == "Player": # garante que é o jogador
		if not Globals.inventory.has(item_name):
			Globals.inventory.append(item_name)
			Globals.mark_item_collected(item_name)  # Marcar permanentemente
			HUD.add_item_icon(item_name)
			print("Valvula coletada!")
			queue_free() # some da cena

func _on_global_video_shown(path):
	# chamado quando um vídeo é exibido globalmente
	if path == appear_after_video:
		print("Valvula: vídeo recebido, habilitando item")
		visible = true
		area.monitoring = true
		area.connect("body_entered", Callable(self, "_on_body_entered"))
		# Não desconectamos explicitamente; ficar conectado é seguro pois
		# só reagiremos quando o vídeo correto for exibido e, depois, o node
		# pode ser coletado/removido normalmente.
