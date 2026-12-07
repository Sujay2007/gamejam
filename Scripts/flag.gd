extends Area2D
const GRIDSIZE = Vector2(16, 16)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	global_position = global_position.snapped(GRIDSIZE)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
