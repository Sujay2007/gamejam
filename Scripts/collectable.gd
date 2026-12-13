extends Area2D
var GRIDSIZE = Vector2(16, 16)
@export var direction: String = "up";
@onready var game: Node2D = get_tree().current_scene
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	global_position = global_position.snapped(GRIDSIZE)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func showOnly(dir):
	for child in get_children():
		if child.name == dir:
			child.visible = true;
		else:
			child.visible = false;
	direction = dir;
	$CollisionShape2D.visible = true


func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("player"):
		game.revive(direction)
	queue_free()
