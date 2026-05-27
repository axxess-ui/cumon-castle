extends CanvasLayer

@onready var inventory_container = $Inventory
@onready var video_player: VideoStreamPlayer = $Control/VideoStreamPlayer

var item_icons = {
	"pizzaqueimada": preload("res://assets/items/pizzaqueimada.png"),
	"valvula": preload("res://assets/items/valvula.png"),
	"pizza": preload("res://assets/items/pizza.png"),
	"dinheiro": preload("res://assets/items/dinheiro.png"),
}

# Rastrear ícones por item para remover facilmente
var icon_nodes = {}  # item_name -> TextureRect

func add_item_icon(item_name: String):
	# Evitar adicionar ícone duplicado
	if icon_nodes.has(item_name):
		print("HUD: Item '%s' já está no inventário visual, ignorando duplicata" % item_name)
		return
	
	if item_icons.has(item_name):
		var icon = TextureRect.new()
		icon.texture = item_icons[item_name]
		icon.expand = true
		icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		icon.custom_minimum_size = Vector2(32, 32)
		inventory_container.add_child(icon)
		icon_nodes[item_name] = icon  # Rastrear o ícone
		print("HUD: Added icon for '%s'" % item_name)


func remove_item_icon(item_name: String):
	if icon_nodes.has(item_name):
		var icon = icon_nodes[item_name]
		icon.queue_free()
		icon_nodes.erase(item_name)
		print("HUD: Removed icon for '%s'" % item_name)
	else:
		print("HUD: Icon for '%s' not found" % item_name)


func _process(delta):
	# Se vídeo está tocando e jogador aperta E, para o vídeo
	if video_player.visible and video_player.is_playing():
		if Input.is_action_just_pressed("ui_accept_enter"):
			print("HUD: Player pressed E to stop video")
			stop_video()


func play_video(path: String):
	print("HUD: play_video(", path, ")")

	# tenta carregar o recurso explicitamente e verificar tipo
	var stream = ResourceLoader.load(path)
	if stream == null:
		push_error("ERRO: Não foi possível carregar vídeo: " + path)
		return
	if not stream is VideoStream:
		push_error("ERRO: recurso carregado não é VideoStream: %s (type=%s)" % [path, typeof(stream)])
		return

	# aplica e força play/resume
	video_player.stream = stream
	video_player.visible = true
	# garantir que o nó de controle que contém o player fique acima de outros controles
	var vp_parent = video_player.get_parent()
	if vp_parent and vp_parent is CanvasItem:
		vp_parent.z_index = 1000
		vp_parent.visible = true
		# evitar escala absurda definida no .tscn que pode 'estourar' a tela
		if vp_parent.scale.length() > 5:
			vp_parent.scale = Vector2.ONE
		print("HUD: prepared parent", vp_parent.name)
	elif video_player is CanvasItem:
		# fallback caso o player seja um CanvasItem (raro)
		video_player.z_index = 1000

	# reset e play para garantir início
	video_player.stop()
	video_player.autoplay = false
	video_player.paused = false
	video_player.play()

	Globals.current_video_player = video_player

	# marcar vídeo como exibido (para que cenas reajam a isso)
	if Globals.has_method("mark_video_shown"):
		Globals.mark_video_shown(path)
		if Globals.has_method("check_finish_condition"):
			Globals.check_finish_condition()

	# trava player se houver
	var p = get_tree().get_first_node_in_group("player")
	if p:
		if p.has_method("set_can_move"):
			p.set_can_move(false)
		else:
			print("HUD: player não tem set_can_move()")

func stop_video():
	video_player.stop()
	video_player.visible = false
	Globals.current_video_player = null
	if Globals.has_method("check_finish_condition"):
		Globals.check_finish_condition()

	# libera movimento
	var p = get_tree().get_first_node_in_group("player")
	if p:
		p.set_can_move(true)
