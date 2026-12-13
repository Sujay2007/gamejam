extends Node2D
var button_type
func _ready() -> void:
	$FadeTransition.visible = true
	$FadeTransition/AnimationPlayer.play("fade_out")


func _process(delta: float) -> void:
	pass

func _on_start_button_down() -> void:
	button_type = "start"
	$FadeTransition.show()
	$FadeTransition/FadeTimer.start()
	$FadeTransition/AnimationPlayer.play("fade_in")
	

func _on_options_button_down() -> void:
	button_type = "options"
	$FadeTransition.show()
	$FadeTransition/FadeTimer.start()
	$FadeTransition/AnimationPlayer.play("fade_in")
	
	
func _on_quit_button_down() -> void:
	get_tree().quit()




func _on_fade_timer_timeout() -> void:
	if button_type == "start":
		get_tree().change_scene_to_file("res://Scenes/game.tscn")
	elif button_type == "options":
		get_tree().change_scene_to_file("res://Scenes/options.tscn")
