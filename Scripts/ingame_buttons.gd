extends CanvasLayer
@onready var player: AnimatedSprite2D = $"../Player"
var tree=get_tree()
@onready var play: TextureButton = $Play
@onready var restart: TextureButton = $Restart
@onready var speed_up: TextureButton = $SpeedUp

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	tree=get_tree()

func _process(delta: float) -> void:
	if Levels.phase == 0:
		play.visible = true
		speed_up.visible =  false
	else:
		play.visible = false
		speed_up.visible =  true
	if player.transitioning == true:
		play.disabled = true
		speed_up.disabled = true
		restart.disabled = true
	else:
		play.disabled = false
		speed_up.disabled = false
		restart.disabled = false

func _on_speed_up_button_down() -> void:
	Engine.time_scale = 5.0

func _on_speed_up_button_up() -> void:
	Engine.time_scale = 1.0

func _on_restart_pressed() -> void:
	Levels.move_keys = Levels.last_move_keys.duplicate()
	tree.reload_current_scene()

func _on_play_pressed() -> void:
	player.switch_phase()


func _on_home_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
