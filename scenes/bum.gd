extends Node2D

@export var dialog_default := "I'm hungry for something huge... is there any food?"
@export var dialog_with_pizza := "Ahhh, you brought the pizza! Thank you! I'll pay you later, but I don't have any money."
@export var required_item := "pizzaqueimada"
@export var cutscene_video := "res://assets/videos/annakedwomanmanperformogv.ogv"

@onready var area: Area2D = $Area2D
@onready var hint_label: Label = $Label
@onready var dialog_ui = $NinePatchRect
@onready var dialog_label = $NinePatchRect/DialogLabel

@onready var sprite: Sprite2D = $Sprite2D

@export var sprite_normal: Texture2D
@export var sprite_after_pizza: Texture2D

var player_in_range = false
var showing_dialog = false
var has_given_pizza = false
var dialog_state = "idle" # idle, pizza_dialog, pizza_video
var sprite_pending := false

func _ready():
	hint_label.visible = false
	dialog_ui.visible = false
	Globals.register_npc("bum")
	Globals.register_expected_video(cutscene_video)
	if Globals.is_npc_sprite_after("bum"):
		sprite.texture = sprite_after_pizza
	else:
		sprite.texture = sprite_normal

	area.body_entered.connect(_on_body_entered)
	area.body_exited.connect(_on_body_exited)

func _on_body_entered(body):
	if body.name == "Player":
		player_in_range = true
		hint_label.visible = true


func _on_body_exited(body):
	if body.name == "Player":
		player_in_range = false
		hint_label.visible = false
		showing_dialog = false
		dialog_ui.visible = false


func _process(delta):

	if player_in_range and Input.is_action_just_pressed("ui_accept_enter"):
		if Globals.is_npc_completed("bum"):
			_play_cutscene()
			return
		if not showing_dialog:
			showing_dialog = true
			hint_label.visible = false
			if Globals.has_item(required_item) and not has_given_pizza:
				dialog_label.text = dialog_with_pizza
				# Remover pizzaqueimada do inventário e do HUD
				if Globals.inventory.has(required_item):
					Globals.inventory.erase(required_item)
				HUD.remove_item_icon(required_item)
				dialog_state = "pizza_video"
				sprite_pending = true
			else:
				dialog_label.text = dialog_default
				dialog_state = "idle"
			dialog_ui.visible = true
		else:
			if dialog_state == "pizza_video" and not has_given_pizza:
				_play_cutscene()
				has_given_pizza = true
			showing_dialog = false
			dialog_ui.visible = false
			hint_label.visible = true

	# aplica troca de sprite somente após finalizar vídeo
	if sprite_pending and Globals.current_video_player == null:
		sprite.texture = sprite_after_pizza
		sprite_pending = false
		Globals.set_npc_sprite_after("bum")
		Globals.mark_npc_completed("bum")
		Globals.check_finish_condition()

func _play_cutscene():
	print("BUM: _play_cutscene calling HUD.play_video ->", cutscene_video)
	HUD.play_video(cutscene_video)
