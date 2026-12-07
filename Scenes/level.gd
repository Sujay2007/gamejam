extends TileMap
@export var my_level = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Levels.level_number == my_level:
		visible = true;
	else:
		queue_free()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
