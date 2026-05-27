# Inventory singleton. Add as Autoload (Inventory) in ProjectSettings -> Autoload.
extends Node

var items := {}

func add_item(name: String) -> void:
	items[name] = true
	print("Inventory: added ", name)

func remove_item(name: String) -> void:
	if has_item(name):
		items.erase(name)
		print("Inventory: removed ", name)

func has_item(name: String) -> bool:
	return items.has(name)

func clear() -> void:
	items.clear()
