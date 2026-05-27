extends Node2D

@export var dialog_text := "Damn, this stove is a piece of junk."   # texto padrão
@export var dialog_with_valvula := "Ah, you fixed the valve! Now I can cook! And here's your payment. Let's go to the back!"
@export var dialog_with_dinheiro := "Great, you have money! I'll show you what your payment will be."  
@export var video_on_valve := "res://assets/videos/bouncingfast.ogv"  # vídeo quando recebe valvula
@export var video_on_money := "res://assets/videos/bouncing.ogv"  # vídeo quando recebe dinheiro

@onready var area: Area2D = $Area2D
@onready var hint_label: Label = $Label       # o label local “[E] Falar”
@onready var dialog_ui := get_node("/root/Kitchen/Node2D/NinePatchRect")
@onready var dialog_label := get_node("/root/Kitchen/Node2D/NinePatchRect/DialogLabel")
@onready var sprite: Sprite2D = $Sprite2D

@export var sprite_normal: Texture2D
@export var sprite_after_pizza: Texture2D

var player_in_range = false
var showing_dialog = false
var has_cooked = false  # flag para evitar spawnar pizza múltiplas vezes
var valve_video_shown = false
var has_used_valve = false
var pizza_spawned = false
# Estados para controle de etapas
var dialog_state = "idle" # valores: idle, valvula_dialog, valvula_video, dinheiro_dialog, dinheiro_video
var sprite_pending := false

func _ready():
	hint_label.visible = false
	dialog_ui.visible = false
	Globals.register_npc("chef")
	Globals.register_expected_video(video_on_valve)
	Globals.register_expected_video(video_on_money)
	if Globals.is_npc_sprite_after("chef"):
		sprite.texture = sprite_after_pizza
	else:
		sprite.texture = sprite_normal

	area.body_entered.connect(_on_body_entered)
	area.body_exited.connect(_on_body_exited)

	# ouvir sinais de vídeos exibidos para coordenar spawn da pizza
	if Globals.has_method("connect"):
		Globals.connect("video_shown", Callable(self, "_on_global_video_shown"))
func _on_body_entered(body):
	if body.name == "Player":
		player_in_range = true
		hint_label.visible = true  # mostra “[E] Falar”
		
func _on_body_exited(body):
	if body.name == "Player":
		player_in_range = false
		hint_label.visible = false
		showing_dialog = false
		dialog_ui.visible = false

func _process(delta):
	if player_in_range and Input.is_action_just_pressed("ui_accept_enter"):
		if Globals.is_npc_completed("chef"):
			HUD.play_video(video_on_money)
			return
		if not showing_dialog:
			# Primeira interação: mostrar diálogo
			showing_dialog = true
			hint_label.visible = false
			if Globals.has_item("valvula"):
				dialog_label.text = dialog_with_valvula
				# Remover valvula do inventário e do HUD
				if Globals.inventory.has("valvula"):
					Globals.inventory.erase("valvula")
					HUD.remove_item_icon("valvula")
				dialog_state = "valvula_video"
			elif Globals.has_item("dinheiro") and not has_cooked:
				dialog_label.text = dialog_with_dinheiro
				# Remover dinheiro do inventário e do HUD
				if Globals.inventory.has("dinheiro"):
					Globals.inventory.erase("dinheiro")
				HUD.remove_item_icon("dinheiro")
				dialog_state = "dinheiro_video"
				sprite_pending = true
				HUD.play_video(video_on_money)
				has_cooked = true

			else:
				dialog_label.text = dialog_text
				dialog_state = "idle"
			dialog_ui.visible = true
		else:
			# Segunda interação: tocar vídeo se necessário
			if dialog_state == "valvula_video" and not has_used_valve:
				HUD.play_video(video_on_valve)
				has_used_valve = true
			elif dialog_state == "dinheiro_video" and not has_cooked:
				HUD.play_video(video_on_money)
				has_cooked = true
				if Globals.is_video_shown(video_on_valve):
					_spawn_pizza()
					pizza_spawned = true
				else:
					print("CHEF: dinheiro recebido, aguardando vídeo de valvula para spawnear pizza")
					# pizza será spawnada no handler _on_global_video_shown quando o vídeo de valvula for mostrado
			showing_dialog = false
			hint_label.visible = true
			dialog_ui.visible = false

	if sprite_pending and Globals.current_video_player == null:
		sprite.texture = sprite_after_pizza
		sprite_pending = false
		Globals.set_npc_sprite_after("chef")
		if Globals.is_video_shown(video_on_valve) and Globals.is_video_shown(video_on_money):
			Globals.mark_npc_completed("chef")
			Globals.request_finish_on_exit_from_kitchen()
			Globals.check_finish_condition()
	# aplica troca de sprite somente após finalizar vídeo
	if sprite_pending and Globals.current_video_player == null:
		sprite.texture = sprite_after_pizza
		sprite_pending = false

func _spawn_pizza():
	print("CHEF: Spawning pizza")
	# Spawn um item de pizza perto do chef
	var pizza_scene_path = "res://scenes/pizza.tscn"  # pizza normal (não queimada)
	if ResourceLoader.exists(pizza_scene_path):
		var pizza = load(pizza_scene_path).instantiate()
		var kitchen = get_node("/root/Kitchen")
		if kitchen:
			pizza.global_position = global_position + Vector2(50, 0)
			kitchen.add_child(pizza)
	else:
		print("CHEF: Pizza scene not found at", pizza_scene_path)

func _on_global_video_shown(path):
	# quando o vídeo de valvula é exibido, podemos spawnar a pizza se já tivermos recebido dinheiro
	if path == video_on_valve:
		print("CHEF: recebeu sinal de vídeo de valvula")
		valve_video_shown = true
		if has_cooked and not pizza_spawned:
			_spawn_pizza()
			pizza_spawned = true
