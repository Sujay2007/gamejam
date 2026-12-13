extends CanvasLayer
@onready var up_text: Label = $"Up text"
@onready var right_text: Label = $"Right text"
@onready var down_text: Label = $"Down text"
@onready var left_text: Label = $"Left text"
@onready var up: TextureButton = $up
@onready var down: TextureButton = $down
@onready var left: TextureButton = $left
@onready var right: TextureButton = $right

var pos

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	up_text.text = str(Levels.move_keys["up"])
	right_text.text = str(Levels.move_keys["right"])
	down_text.text = str(Levels.move_keys["down"])
	left_text.text = str(Levels.move_keys["left"])
	if Levels.phase==0:
		visible = true
	else:
		visible = false



func _on_up_pressed() -> void:
	up.self_modulate.a = 0.5


func _on_down_pressed() -> void:
	down.self_modulate.a = 0.5


func _on_right_pressed() -> void:
	right.self_modulate.a = 0.5


func _on_left_pressed() -> void:
	left.self_modulate.a = 0.5
