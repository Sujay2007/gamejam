extends Sprite2D
const GRIDSIZE = Vector2(16, 16)
var DIR = preload("res://Scenes/dir.tscn")
var current_direction = 0;
var direction = ["up", "right", "down", "left"]
var DIR_dict = Dictionary();
@onready var area_2d: Area2D = $Area2D
var overlapping = false;
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position = get_global_mouse_position().snapped(GRIDSIZE)
	showOnly(direction[current_direction])
	var bodies = area_2d.get_overlapping_bodies()
	overlapping = false
	for body in bodies:
		if body.is_in_group("TileMap"):
			overlapping = true
	if overlapping:
		visible = true;
	else:
		visible = false
	if Input.is_action_just_pressed("click") and overlapping:
		var direction_obj = DIR.instantiate()
		direction_obj.position = position
		direction_obj.showOnly(direction[current_direction])
		if DIR_dict.has(position):
			DIR_dict[position].queue_free()
		DIR_dict[position] = direction_obj
		print(DIR_dict)
		get_tree().current_scene.add_child(direction_obj)
	if Input.is_action_just_pressed("scroll_up"):
		current_direction = (current_direction+1)%4;
	if Input.is_action_just_pressed("scroll_down"):
		current_direction = (current_direction-1+4)%4;
	
func showOnly(dirName):
	for child in get_children():
		if child.name == dirName:
			child.visible = true;
		else:
			child.visible = false;
	
