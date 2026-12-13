extends AudioStreamPlayer2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
		AudioServer.set_bus_volume_db(
		AudioServer.get_bus_index("Music"),
		-6.02
	)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
