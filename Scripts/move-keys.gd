extends Node2D
#move-keys are instantiated in mousepointer.gd
var direction; #We use this to store the direction pointed by the move-key
var ghost
func _ready() -> void:
	get_tree().current_scene.Tiles[position] = direction
	#we store the direction of the move-key on tiles dictionary with position as the key
	#direction variable holds 'up', 'down', 'left', 'right' from which we can get the direction a move-key points towards.

func _process(delta: float) -> void:
	if ghost==1:
		modulate.a = 0.5
	else:
		modulate.a = 1
		

func showOnly(dir):
	for child in get_children():
		if child.name == dir:
			child.visible = true;
		else:
			child.visible = false;
	direction = dir;
	#Here we hide all the other directions(sprite2d) and only show the direction in which the move keys point towards.
	#we assign name to direction
	
