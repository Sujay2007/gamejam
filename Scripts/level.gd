extends TileMap
@export var my_level = 0

#This is the general level script. We add a level scene into the levels node in the main tree.
#By changing the exported value my_level, we add new levels.

func _ready() -> void:
	if Levels.level_number == my_level:
		visible = true;
	else:
		queue_free()
		
	#Here, we check if the current_level is it's level. If so, we show it on screen. Else, we queue_free() it.
	#During get_tree().reload_current_scene, the code runs again to check if it is its turn to show.

func _process(delta: float) -> void:
	pass
