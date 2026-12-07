extends Node2D
@onready var pad_1: Area2D = $Pad1
@onready var pad_2: Area2D = $Pad2
var cooldown = 0;
const GRIDSIZE = Vector2(16, 16)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pad_1.global_position = pad_1.global_position.snapped(GRIDSIZE)
	pad_2.global_position = pad_2.global_position.snapped(GRIDSIZE)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_pad_1_area_entered(area: Area2D) -> void:
	if cooldown == 0:
		area.get_parent().global_position = pad_2.global_position
		cooldown = 1

func _on_pad_1_area_exited(area: Area2D) -> void:
	cooldown = 0


func _on_pad_2_area_entered(area: Area2D) -> void:
	if cooldown == 0:
		area.get_parent().global_position = pad_1.global_position
		cooldown = 1


func _on_pad_2_area_exited(area: Area2D) -> void:
	cooldown = 0
