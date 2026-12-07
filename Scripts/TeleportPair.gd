extends Node2D
#We use two area2d's as two teleport pads both of which are the children of teleportation pair node.
@onready var pad_1: Area2D = $Pad1
@onready var pad_2: Area2D = $Pad2
var cooldown = 0;
#cooldown variable ensures that the player doesn't teleport back and forth immedietely in an infinite loop.
const GRIDSIZE = Vector2(16, 16)

func _ready() -> void:
	#we snap both the teleportation pads so that it saves time during designing levels.
	pad_1.global_position = pad_1.global_position.snapped(GRIDSIZE)
	pad_2.global_position = pad_2.global_position.snapped(GRIDSIZE)
	
func _process(delta: float) -> void:
	pass

func _on_pad_1_area_entered(area: Area2D) -> void: #teleportation code.
	if cooldown == 0: 
		area.get_parent().global_position = pad_2.global_position
		cooldown = 1

func _on_pad_1_area_exited(area: Area2D) -> void: #resetting the cooldown if the player is no longer colliding.
	cooldown = 0

#the following code is exactly the same but for the other teleport pad.
func _on_pad_2_area_entered(area: Area2D) -> void:
	if cooldown == 0:
		area.get_parent().global_position = pad_1.global_position
		cooldown = 1


func _on_pad_2_area_exited(area: Area2D) -> void:
	cooldown = 0
