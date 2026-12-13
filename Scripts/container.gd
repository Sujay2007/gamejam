extends Control

@onready var vertical_slider = get_parent()

var base_y = 100.0
var amplifier = 2.0

func _process(_delta):
	position.y = base_y - vertical_slider.value * amplifier
