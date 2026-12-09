extends CanvasLayer
@onready var player: AnimatedSprite2D = $"../Player"
var tree=get_tree()
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	tree=get_tree()

func _on_speed_up_button_down() -> void:
	Engine.time_scale = 5.0

func _on_speed_up_button_up() -> void:
	Engine.time_scale = 1.0

func _on_restart_pressed() -> void:
	Levels.move_keys = Levels.last_move_keys
	tree.reload_current_scene()
