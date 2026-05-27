# Game manager handles sequence logic and "videos" (simulated).
extends Node

@onready var dialog_box = $"../ui/DialogBox" if has_node("../ui/DialogBox") else null
@export var pizza_scene_path := "res://assets/items/pizza.png" # placeholder
@export var pizza_queimada_scene_path := "res://assets/items/pizza_queimada.png"
@export var valvula_scene_path := "res://assets/items/valvula.png"
@export var FireballScene: PackedScene = preload("res://scenes/Fireball.tscn")


func _ready():
	pass

func play_video(id: int) -> void:
	# Simulate playing a video by showing dialog. In a real project use VideoPlayer.
	var msg = "Playing video_%d" % id
	if dialog_box:
		dialog_box.show_message(msg)
	print(msg)

# Helper to spawn items (in this skeleton we just print; in full project you'd instance scenes)
func spawn_item(name: String, position: Vector2) -> void:
	print("Spawn item:", name, "at", position)
	if dialog_box:
		dialog_box.show_message("Item spawned: %s" % name)
		
		
func spawn_fireball():
	var fireball = FireballScene.instantiate()
	
	# posição aleatória no topo
	var largura = get_viewport().get_visible_rect().size.x

	fireball.position = Vector2(randf() * largura, -100)
	
	add_child(fireball)
