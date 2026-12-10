extends Node
var level_number = 1
var phase = 0
var move_keys = {"up":2, "right":1, "down":1, "left":2}
var last_move_keys = {"up":2, "right":1, "down":1, "left":2}
var rewards = {
	1: [1, 1, 0, 1],
	2: [0, 0, 0, 0]
}
#This is a global scene that is responsible for managing the level_number.
#To increase the level, we increment level_number and get_tree().reload_current_scene.
#Phase represents whether it's the setup phase or running phrase. 0 - setup, 1 - running phase

func _ready() -> void:
	pass 

func _process(delta: float) -> void:
	pass
		
func give_reward(n):
	move_keys["up"]+=rewards[n][0]
	move_keys["right"]+=rewards[n][1]
	move_keys["down"]+=rewards[n][2]
	move_keys["left"]+=rewards[n][3]
	
