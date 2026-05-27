extends Area2D
# NPC interaction script.
@export var npc_name: String = "NPC"
@export var required_item: String = ""    # item required from player to trigger special action
@export var gives_item: String = ""       # item to give to player when talked to (e.g., dinheiro)
@export var after_sprite_path: String = "" # path to 'after' sprite (visual change)
@onready var sprite: Sprite2D = $Sprite2D
@onready var dialog_box = get_node("/root/Root/ui/DialogBox") if has_node("/root/Root/ui/DialogBox") else null
@onready var gm = get_node("/root/Root/GameManager") if has_node("/root/Root/GameManager") else null

func _ready():
	pass

func interact():
	# Called externally (e.g., when player is near and presses action) or via clicking on Area2D
	if required_item != "" and Inventory.has_item(required_item):
		# deliver item
		Inventory.remove_item(required_item)
		if gives_item != "":
			Inventory.add_item(gives_item)
		if after_sprite_path != "":
			var tex = load(after_sprite_path)
			if tex:
				sprite.texture = tex
		# if NPC triggers a video based on name, ask GameManager
		if gm:
			if npc_name == "Mendigo":
				gm.play_video(1)
				# spawn valvula as part of sequence
				gm.spawn_item("valvula", global_position + Vector2(40,0))
			elif npc_name == "Chef":
				gm.play_video(2)
				gm.spawn_item("pizza", global_position + Vector2(40,0))
			elif npc_name == "Client":
				gm.play_video(3)
		if dialog_box:
			dialog_box.show_message(npc_name + ": Obrigado!" )
	else:
		# If doesn't have required item but NPC gives item on first talk (client gives money)
		if gives_item != "" and not Inventory.has_item(gives_item):
			Inventory.add_item(gives_item)
			if dialog_box:
				dialog_box.show_message(npc_name + ": Aqui está o que você precisa.")
		else:
			if dialog_box:
				dialog_box.show_message(npc_name + ": Preciso de %s" % required_item)
