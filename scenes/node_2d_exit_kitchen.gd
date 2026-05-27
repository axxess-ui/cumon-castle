extends Node2D

@export var target_scene_path := "res://scenes/KitchenEntrance.tscn"
@export var entry_tag := "FromKitchen"

@onready var area = $TransitionAreaAley
@onready var e_label = $Label

var player_in_range = false

func _ready():
	e_label.visible = false
	area.body_entered.connect(_on_body_entered)
	area.body_exited.connect(_on_body_exited)

func _on_body_entered(body):
	if body.name == "Player":
		player_in_range = true
		e_label.visible = true

func _on_body_exited(body):
	if body.name == "Player":
		player_in_range = false
		e_label.visible = false

func _process(_delta):
	if player_in_range and Input.is_action_just_pressed("ui_accept_enter"):
		# Para o player
		var player = get_node("/root/Player")
		player.moving = false
		player.target_pos = Vector2.INF
		player.velocity = Vector2.ZERO
		
		# Define origem e troca de cena
		Globals.last_entry = entry_tag
		if Globals.finish_on_exit_kitchen:
			get_tree().change_scene_to_file("res://ui/MainMenu.tscn")
		else:
			get_tree().change_scene_to_file(target_scene_path)
