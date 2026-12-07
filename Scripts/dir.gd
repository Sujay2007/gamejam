extends Node2D
var Name;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_tree().current_scene.Tiles[position] = Name
	z_index = 5



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func showOnly(dirName):
	for child in get_children():
		if child.name == dirName:
			child.visible = true;
		else:
			child.visible = false;
	Name = dirName;
	
