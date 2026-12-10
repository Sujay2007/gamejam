extends Camera2D
@onready var mouse_pointer: Sprite2D = $"../MousePointer"
@onready var background: ColorRect = $Background
@onready var player: AnimatedSprite2D = $"../Player"
var dragging = false
var init_mouse_pos: Vector2 = Vector2.ZERO
var init_camera_pos: Vector2 = Vector2.ZERO
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Levels.phase == 02:
		position = player.position

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	var center = get_viewport_rect().size / 2
	if Levels.phase == 0:
		if Input.is_action_just_pressed("LMB") and !mouse_pointer.overlapping:
			dragging = true;
			init_mouse_pos = get_viewport().get_mouse_position()
			init_camera_pos = global_position
		if Input.is_action_just_released("LMB"):
			dragging = false;
		if dragging:
			var mouse_position = get_viewport().get_mouse_position()
			global_position = init_camera_pos - (mouse_position - init_mouse_pos)/10
		zoom = zoom.lerp(Vector2(4, 4), 10 * delta)
	elif Levels.phase == 1:
		var player_position = player.global_position
		global_position = global_position.lerp(player_position,10 * delta)
		zoom = zoom.lerp(Vector2(8, 8), 10 * delta)
