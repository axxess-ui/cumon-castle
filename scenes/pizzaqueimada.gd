extends Node2D

@onready var sprite: Sprite2D = $Sprite2D
@onready var area: Area2D = $Area2D

var item_name := "pizzaqueimada"

func _ready():
	# Se o item já foi permanentemente coletado, não mostrar a cena
	if Globals.is_item_collected(item_name):
		print("Pizza queimada já foi permanentemente coletada, removendo da cena")
		queue_free()
		return
	
	area.connect("body_entered", Callable(self, "_on_body_entered"))

func _on_body_entered(body):
	if body.name == "Player": # garante que é o jogador
		if not Globals.inventory.has(item_name):
			Globals.inventory.append(item_name)
			Globals.mark_item_collected(item_name)  # Marcar permanentemente
			HUD.add_item_icon(item_name)
			print("Pizza queimada coletada!")
			queue_free() # some da cena
