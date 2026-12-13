extends HSlider

var sfx_bus: int = AudioServer.get_bus_index("SFX")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	value = db_to_linear(AudioServer.get_bus_volume_db(sfx_bus)) * 100.0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Label2.text = "SFX: (" + str(int(value)) + ")"


func _on_value_changed(value: float) -> void:
	var db = linear_to_db(value / 100.0)
	AudioServer.set_bus_volume_db(
		AudioServer.get_bus_index("SFX"),
		db
	)
