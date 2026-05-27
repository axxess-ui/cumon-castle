This folder contains instructions to create basic scenes in Godot 4.

1) Create a scene Root.tscn (Node2D) and save as res://scenes/Root.tscn
   - Add Node2D named 'Root' (or use Node2D as root)
   - Attach script res://scripts/Root.gd
   - Add child: Node2D named 'GameManager' and attach res://scripts/GameManager.gd
   - Add child: Node2D named 'ui'
       - Under ui add Control node 'DialogBox' with a Label child named 'Label'
         * Attach script res://scripts/DialogBox.gd to DialogBox
   - Add child: CharacterBody2D node named 'Player'
       - Add Sprite2D as child named 'Sprite2D'
       - Attach script res://scripts/Player.gd
   - Add children Area2D nodes for NPCs:
       * npcClient (Area2D) with Sprite2D and CollisionShape2D
           - Attach script res://scripts/NPC.gd and set exported vars:
             npc_name = "Client", gives_item = "dinheiro", after_sprite_path = "res://assets/characters/npcClient/after.png"
       * npcChef (Area2D) ... npc_name = "Chef", required_item = "dinheiro", after_sprite_path = "res://assets/characters/npcChef/after.png"
       * npcMendigo (Area2D) ... npc_name = "Mendigo", required_item = "pizza_queimada", after_sprite_path = "res://assets/characters/npcMendigo/after.png"
   - Add Area2D nodes for items placed in the world and attach res://scripts/Item.gd and set item_name accordingly:
       * dinheiro, pizza_queimada, valvula, pizza (these can be hidden initially)
   - NOTE: Make Inventory.gd and GameManager.gd as Autoload / Singletons:
       * Project -> Project Settings -> Autoload -> add Inventory.gd as 'Inventory'
       * Optionally add GameManager.gd as 'GameManager' pointing to the GameManager node instance.

This skeleton does not include ready-made .tscn files because they are easier to configure visually in the editor.
The scripts provided implement the game logic described in your design.
