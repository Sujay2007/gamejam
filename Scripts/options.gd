extends Sprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$FadeTransition.visible = true
	$FadeTransition/AnimationPlayer.play("fade_out")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_back_button_down() -> void:
	$FadeTransition.show()
	$FadeTransition/FadeTimer.start()
	$FadeTransition/AnimationPlayer.play("fade_in")
	

func _on_fade_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")


func _on_texture_button_pressed() -> void:
	$FadeTransition.show()
	$FadeTransition/FadeTimer.start()
	$FadeTransition/AnimationPlayer.play("fade_in")
