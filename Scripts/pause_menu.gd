extends Control
@onready var colorrect: ColorRect = $colorrect


# Called when the node enters the scene tree for the first time.
func _ready() -> void:

	$colorrect/AnimationPlayer.play("RESET")
	colorrect.visible = false
	$Container/Pause.visible = true
	$Container/Resume.visible = false
	$Container/Restart.visible = false
	$"Container/Main Menu".visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pause_button_down() -> void:
	$Container/Resume.visible = true
	$Container/Restart.visible = true
	$"Container/Main Menu".visible = true
	colorrect.visible = true;
	$Container/Pause.visible = false
	$colorrect/AnimationPlayer.play('Pause')
	get_tree().paused = true;
	
	
func _on_resume_button_down() -> void:
	$Container/Resume.visible = false;
	$Container/Restart.visible = false
	$"Container/Main Menu".visible = false
	$colorrect/AnimationPlayer.play('RESET')
	$Container/Pause.visible = true;
	colorrect.visible = false
	get_tree().paused = false;



func _on_restart_button_down() -> void:
	$Container/Resume.visible = false;
	$Container/Restart.visible = false
	$"Container/Main Menu".visible = false
	$colorrect/AnimationPlayer.play('RESET')
	$Container/Pause.visible = true;
	colorrect.visible = false
	get_tree().paused = false;
	


func _on_main_menu_button_down() -> void:
	$Container/Resume.visible = false;
	$Container/Restart.visible = false
	$"Container/Main Menu".visible = false
	$colorrect/AnimationPlayer.play('RESET')
	$Container/Pause.visible = true;
	colorrect.visible = false
	get_tree().change_scene_to_file("res://Assets/Scenes/main_menu.tscn.tscn")
	get_tree().paused = false;
