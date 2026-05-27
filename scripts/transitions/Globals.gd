extends Node
var last_entry := ""
var inventory = []
var current_video_player = null
var collected_items = []  # items que foram permanentemente coletados/consumidos
var videos_shown = []
var npc_states = {}
var expected_videos = []
var registered_npcs = []
var finish_on_exit_kitchen := false

signal video_shown(path)


func add_item(item_name):
	if not item_name in inventory:
		inventory.append(item_name)

func has_item(item_name):
	return item_name in inventory

func mark_item_collected(item_name):
	"""Marca um item como permanentemente coletado/consumido"""
	if not item_name in collected_items:
		collected_items.append(item_name)
		print("Globals: Item '%s' marcado como coletado permanentemente" % item_name)

func is_item_collected(item_name):
	"""Verifica se um item já foi permanentemente coletado"""
	return item_name in collected_items

func mark_video_shown(path: String) -> void:
	"""Marca um vídeo como já exibido e emite um sinal para listeners."""
	if not path in videos_shown:
		videos_shown.append(path)
		print("Globals: video marcado como exibido:", path)
		emit_signal("video_shown", path)

func is_video_shown(path: String) -> bool:
	return path in videos_shown

func register_expected_video(path: String) -> void:
	if not path in expected_videos:
		expected_videos.append(path)

func register_npc(name: String) -> void:
	if not name in registered_npcs:
		registered_npcs.append(name)

func set_npc_sprite_after(name: String) -> void:
	if not npc_states.has(name):
		npc_states[name] = {}
	npc_states[name]["sprite_after"] = true

func is_npc_sprite_after(name: String) -> bool:
	return npc_states.has(name) and npc_states[name].get("sprite_after", false)

func mark_npc_completed(name: String) -> void:
	if not npc_states.has(name):
		npc_states[name] = {}
	npc_states[name]["completed"] = true

func is_npc_completed(name: String) -> bool:
	return npc_states.has(name) and npc_states[name].get("completed", false)

func _all_npcs_completed() -> bool:
	for n in registered_npcs:
		if not is_npc_completed(n):
			return false
	return registered_npcs.size() > 0

func _all_videos_shown() -> bool:
	for p in expected_videos:
		if not is_video_shown(p):
			return false
	return expected_videos.size() > 0

func check_finish_condition() -> void:
	if _all_npcs_completed() and _all_videos_shown():
		get_tree().change_scene_to_file("res://ui/MainMenu.tscn")

func request_finish_on_exit_from_kitchen() -> void:
	finish_on_exit_kitchen = true
