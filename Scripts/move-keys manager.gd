extends CanvasLayer
@onready var up_text: Label = $"Up text"
@onready var right_text: Label = $"Right text"
@onready var down_text: Label = $"Down text"
@onready var left_text: Label = $"Left text"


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
