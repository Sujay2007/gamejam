extends Node2D
@onready var mouse_pointer: Sprite2D = $MousePointer
var Tiles = Dictionary(); #We use this dictionary to store the location of move-keys on tiles using the location 
var GhostTiles = Dictionary();
var ghost_list = []

func _ready() -> void:
	Levels.phase = 0

func _process(delta: float) -> void:
	pass

func revive(dir):
	Levels.move_keys[dir]+=1
	var s = len(ghost_list)
	var found = false;
	for i in range(s):
		if Tiles[ghost_list[i]] == dir:
			mouse_pointer.DIR_dict[ghost_list[i]].ghost = 0;
			GhostTiles[ghost_list[i]] = 0
			ghost_list.pop_at(i)
			found = true
			print(i)
			break
	if found == false:
		Levels.move_keys[dir]+=1;
			
			
