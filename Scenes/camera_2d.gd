extends Camera2D
@onready var mouse_pointer: Sprite2D = $"../MousePointer"
@onready var background: ColorRect = $Background
@onready var player: AnimatedSprite2D = $"../Player"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var center = get_viewport_rect().size / 2
	if Levels.phase == 0 and Input.is_action_pressed("LMB") and !mouse_pointer.overlapping:
		var mouse_position = get_viewport().get_mouse_position()
		global_position = global_position.lerp(global_position + (mouse_position - center) / 50,2 * delta)
		zoom = zoom.lerp(Vector2(4, 4), 10 * delta)
	elif Levels.phase == 1:
		var player_position = player.global_position
		global_position = global_position.lerp(player_position,10 * delta)
		zoom = zoom.lerp(Vector2(8, 8), 10 * delta)
