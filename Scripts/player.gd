extends AnimatedSprite2D
#I used AnimatedSprite2D since we don't have collisions atm, but idk if something else might be better instead.
@onready var game: Node2D = $".."

var movement = {"up":Vector2(0, -0.2),"down":Vector2(0, 0.2),"left":Vector2(-0.2, 0),"right":Vector2(0.2, 0)}
#We assign four simple movements for player and use a Vector2 to change its position by that value. 

const GRIDSIZE = Vector2(16, 16)
var current_movement = "up";
#stores which direction the player currently moves.

var last_tile;
#since rn we snap the player in a tile if it's on a move-key, we use last_tile as a check to ensure the player isn't being teleported to the same tile in a loop.
#I teleported(snap) the player into the move-key when the player is approximately on the tile as a quick solution to avoid player from switching direction before it aligns properly.
#However it is a temporary solution.

var overlapping; #checks if the player's area2d is overlapping with the tilemap to check if the player has walked off-limits.
var reloading = false #for death animation
var flag_reached = false #to check if the player has reached the flag
var transitioning = false
@onready var area_2d: Area2D = $Area2D
func _ready() -> void:
	position = Vector2(0, 0)
	visible = false


func _process(delta: float) -> void:
	if Levels.phase==1:
		$AnimatedSprite2D.play("walk")
		self_modulate.a = 1
		visible = true
		var tree = get_tree()
		if tree == null or tree.current_scene == null:
			return
		is_overlapping() #function checks if the player's area2d is overlapping with the tilemap to see if the player has walked off-limits.
		if overlapping:
			z_index = 10
		else:
			z_index = 2 #for the simple fall animation
			scale-=Vector2(0.1, 0.1)* delta * 60;
			if scale<Vector2(0.4, 0.4) and not reloading:
				reloading = true
				visible = false;
				Levels.move_keys = Levels.last_move_keys.duplicate()
				tree.reload_current_scene()
		rotation = cos(Time.get_ticks_msec() / 1000.0 * 5) * 0.2 #simple walk animation
		if overlapping and !flag_reached: 
			position+=movement[current_movement] * delta * 60; #returns the vector2 containing by which we move the player.
		if flag_reached: #next level code
			Levels.give_reward(Levels.level_number)
			Levels.level_number+=1
			Levels.last_move_keys = Levels.move_keys.duplicate()
			get_tree().reload_current_scene()
		if tree.current_scene != null and tree.current_scene.Tiles.has(position.snapped(GRIDSIZE)) and position.snapped(GRIDSIZE)!=last_tile and round(position) == round(position.snapped(GRIDSIZE)): 
			#Here is where we snap the player to a move-key if it's approx. on top of it.
			if game.GhostTiles[position.snapped(GRIDSIZE)]!=1:
				position = position.snapped(GRIDSIZE);
				last_tile = position.snapped(GRIDSIZE);
				current_movement = get_tree().current_scene.Tiles[position.snapped(GRIDSIZE)]
	else:
		$AnimatedSprite2D.play("default")
		if transitioning:
			visible = true
			self_modulate.a = 1
		else:
			visible = true
			self_modulate.a = 0.5
		if Input.is_action_just_pressed("space") and Levels.phase == 0 and !transitioning:
			switch_phase()
				
func is_overlapping():
	var bodies = area_2d.get_overlapping_bodies()
	var areas = area_2d.get_overlapping_areas()
	overlapping = false
	flag_reached = false
	for body in bodies:
		if body.is_in_group("TileMap"):
			overlapping = true
	for area in areas:
		if area.is_in_group("Flag"):
			flag_reached = true 
	
func switch_phase():
	visible = true
	transitioning = true
	visible = true
	var final_y = position.y
	position.y-=1000
	var tween := create_tween()
	tween.tween_property(self, "position:y", final_y, 0.4)
	tween.finished.connect(func():
		transitioning = false
		Levels.phase = 1
	)
