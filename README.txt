Point-and-Click Godot skeleton project
=====================================

What is included:
- scripts/: GDScript files implementing player movement, NPC logic, items, dialog and simple GameManager.
- assets/: placeholder image and video text files you can replace with your real assets.
- scenes/: instructions and notes to assemble the scenes in Godot 4.
- ui/: placeholder instructions for dialog box.

How to use:
1) Open Godot 4 and create a new project or open an existing.
2) Copy the folders into your project's folder (or unzip this into a new project folder).
3) In Godot, set Inventory.gd as Autoload (Project->Project Settings->Autoload) with the name 'Inventory'.
4) Create a Root scene (Node2D) and follow scenes/README_SCENES.txt to assemble nodes and attach scripts.
5) Replace placeholder PNGs in assets with your actual sprites. The scripts expect:
   - res://assets/characters/player/idle.png
   - res://assets/characters/player/walk.png
   - res://assets/characters/<NPC>/before.png and after.png
   - res://assets/items/<item>.png
6) For videos: replace assets/videos/video_1.txt with an actual video file (e.g., .webm) and adapt GameManager.play_video to use VideoPlayer node.

Notes on interaction:
- Player: left-click to set destination. When near an Area2D NPC, call the NPC.interact() method (wire via signals or input).
- Items: clicking an item Area2D adds it to Inventory and hides it.
- NPC.interact checks Inventory and will call GameManager.play_video and spawn items according to exported vars.

If you'd like, I can:
- Create fully configured .tscn files with nodes already placed and connected (requires more detailed positions and is doable).
- Replace video placeholders with real small .webm sample files (I can include dummy short files).
- Make the project compatible with Godot 4.4.1 specifics.

Tell me which option you prefer and I will prepare the full .tscn project for you.
