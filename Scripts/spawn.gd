extends Sprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	global_position = global_position.snapped(Vector2(32, 32))
	if Levels.level_number == get_parent().my_level:
		Levels.spawnpt = position.snapped(Vector2(16, 16))
	if Levels.phase == 0:
		visible = false
	else:
		visible = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
