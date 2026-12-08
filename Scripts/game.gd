extends Node2D

var Tiles = Dictionary(); #We use this dictionary to store the location of move-keys on tiles using the location 

func _ready() -> void:
	Levels.phase = 0

func _process(delta: float) -> void:
	pass
