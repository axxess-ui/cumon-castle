extends Area2D
@export var item_name: String = "item"
@onready var sprite: Sprite2D = $Sprite2D
func _input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton and event.pressed:
		Inventory.add_item(item_name)
		# hide or queue_free when picked
		hide()
		print("Picked item:", item_name)
