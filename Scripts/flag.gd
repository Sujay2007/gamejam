extends Area2D
const GRIDSIZE = Vector2(16, 16)

func _ready() -> void:
	global_position = global_position.snapped(GRIDSIZE)
	#Ensures that even a rough placement of flag around a tile snaps it in place. 

func _process(delta: float) -> void:
	pass
