extends Sprite2D
const GRIDSIZE = Vector2(16, 16)
var DIR = preload("res://Scenes/move-keys.tscn")
#we preload move-keys for instantiating
var current_direction = 0;
#current_direction variable shows which direction move-keys we place. 
var direction = ["up", "right", "down", "left"]
var DIR_dict = Dictionary();
@onready var game: Node2D = $".."
#We use DIR_dict to see if a tile already has one move-keys. In which case, we remove it and add the new move-key.
#We can come up with a better mechanism based on how our placing system might work.
@onready var area_2d: Area2D = $Area2D
var overlapping = false;
#ensure the move-key is only placed on top of valid tilemaps 

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	self_modulate = 0
	position = get_global_mouse_position().snapped(GRIDSIZE)
	showOnly(direction[current_direction])
	#we give a preview of which move-keys we're going to place.
	var bodies = area_2d.get_overlapping_bodies()
	overlapping = false
	for body in bodies:
		if body.is_in_group("TileMap"):
			overlapping = true
	if overlapping and Levels.phase==0:
		visible = true;
	else:
		visible = false
	if Input.is_action_just_pressed("RMB") and overlapping and Levels.phase==0:
		if DIR_dict.has(position):
			Levels.move_keys[DIR_dict[position].direction]+=1
			DIR_dict[position].queue_free()
			game.Tiles.erase(position)
			DIR_dict.erase(position)
			game.GhostTiles.erase(position)
			game.ghost_list.erase(position)
	if Input.is_action_just_pressed("LMB") and overlapping and Levels.phase==0:
		var direction_obj = DIR.instantiate()
		direction_obj.position = position
		direction_obj.showOnly(direction[current_direction])
		if DIR_dict.has(position):
			Levels.move_keys[DIR_dict[position].direction]+=1
			DIR_dict[position].queue_free()
		if Levels.move_keys[direction[current_direction]]>0:
			game.GhostTiles[position] = 0
			direction_obj.ghost = 0
		else:
			game.GhostTiles[position] = 1
			game.ghost_list.append(position)
			direction_obj.ghost = 1
			
		DIR_dict[position] = direction_obj
		Levels.move_keys[direction[current_direction]]-=1
		get_tree().current_scene.add_child(direction_obj)
	if Input.is_action_just_pressed("scroll_up") and Levels.phase==0:
		current_direction = (current_direction+1)%4;
	if Input.is_action_just_pressed("scroll_down") and Levels.phase==0:
		current_direction = (current_direction-1+4)%4;
	#controls to change and place move-keys.
	#Right now, it's scroll wheel to change and click to place.

func showOnly(dirName):
	for child in get_children():
		if child.name == dirName:
			child.visible = true;
		else:
			child.visible = false;
	
