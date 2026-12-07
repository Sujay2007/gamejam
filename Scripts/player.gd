extends AnimatedSprite2D
var movement = {"up":Vector2(0, -0.2),"down":Vector2(0, 0.2),"left":Vector2(-0.2, 0),"right":Vector2(0.2, 0)}
const GRIDSIZE = Vector2(16, 16)
var current_movement = "up";
var last_tile;
var overlapping;
var reloading = false
var flag_reached = false
@onready var area_2d: Area2D = $Area2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	position = Vector2(0, 0)
	visible = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var tree = get_tree()
	if tree == null or tree.current_scene == null:
		return
	is_overlapping()
	if overlapping:
		z_index = 10
	else:
		z_index = 2
		scale-=Vector2(0.1, 0.1);
		if scale<Vector2(0.4, 0.4) and not reloading:
			reloading = true
			visible = false;
			tree.reload_current_scene()
	rotation = cos(Time.get_ticks_msec() / 1000.0 * 5) * 0.2
	if overlapping and !flag_reached:
		position+=movement[current_movement];
	if flag_reached:
		get_tree().create_timer(2).timeout
		Levels.level_number+=1
		get_tree().reload_current_scene()
	if tree.current_scene != null and tree.current_scene.Tiles.has(position.snapped(GRIDSIZE)) and position.snapped(GRIDSIZE)!=last_tile:
		position = position.snapped(GRIDSIZE);
		last_tile = position.snapped(GRIDSIZE);
		current_movement = get_tree().current_scene.Tiles[position.snapped(GRIDSIZE)]
	
func is_overlapping():
	var bodies = area_2d.get_overlapping_bodies()
	var areas = area_2d.get_overlapping_areas()
	overlapping = false
	flag_reached = false
	for body in bodies:
		if body.is_in_group("TileMap"):
			overlapping = true
	for area in areas:
		if area.is_in_group("Flag"):
			flag_reached = true 
	
