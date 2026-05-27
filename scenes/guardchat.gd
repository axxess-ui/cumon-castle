extends Node2D

@export var dialog_default := "What are you doing here?"
@export var dialog_with_item := "Agora me sinto viva e com vontade de ..."
@export var required_item := "sun"
@export var cutscene_video := "res://assets/videos/zombieogvvhs.ogv"

@onready var area: Area2D = $Area2D
@onready var hint_label: Label = $Label
@onready var dialog_ui = $NinePatchRect
@onready var dialog_label = $NinePatchRect/RichTextLabel

@onready var sprite: Sprite2D = $Sprite2D3

@export var sprite_normal: Texture2D
@export var sprite_after_item: Texture2D
@export var cutscene_images: Array[Texture2D] = []

var player_in_range = false
var showing_dialog = false
var has_given_item = false
var dialog_state = "idle" # idle, pizza_dialog, pizza_video
var sprite_pending := false

func _ready():
	
	hint_label.visible = false
	dialog_ui.visible = false
	Globals.register_npc("zombie")
	Globals.register_expected_video(cutscene_video)
	if Globals.is_npc_sprite_after("zombie"):
		$Sprite2D2.visible = true
		$Sprite2D.visible = false
		$Sprite2D2/AnimationPlayer.play("breathing")
	else:
		$Sprite2D.visible = false
		$Sprite2D2.visible = true
		$Sprite2D/AnimationPlayer.play("breathingafter")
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
	# aplica troca de sprite após marcar "vídeo" (imagens) como exibido
	if sprite_pending and Globals.is_video_shown(cutscene_video):
		$Sprite2D2.visible = false
		$Sprite2D3.visible = true
		$Sprite2D2/AnimationPlayer1.stop()
		$Sprite2D3/AnimationPlayer.play("zombieafterbreathing")
		sprite_pending = false
		Globals.set_npc_sprite_after("zombie")
		Globals.mark_npc_completed("zombie")
		Globals.check_finish_condition()
	
	if player_in_range and (Input.is_action_just_pressed("ui_accept_enter") or Input.is_action_just_pressed("ui_accept")):
		if Globals.is_npc_completed("zombie"):
			_play_cutscene()
			return
		if not showing_dialog:
			showing_dialog = true
			hint_label.visible = false
			if Globals.has_item(required_item) and not has_given_item:
				dialog_label.text = dialog_with_item
				Globals.remove_item(required_item)
				dialog_state = "pizza_video"
				sprite_pending = true
				_play_cutscene()
				has_given_item = true
			else:
				dialog_label.text = dialog_default
				dialog_state = "idle"
			dialog_ui.visible = true
		else:
			if dialog_state == "pizza_video" and not has_given_item:
				_play_cutscene()
				has_given_item = true

func _play_cutscene():
	HUD.play_video(cutscene_video)
	HUD.show_typewriter_text([
		"Eu sinto o calor voltar.",
		"O corpo desperta lentamente.",
		"A fome cessa por um instante."
	], 0.03, 1.2)
