extends BaseMap

func _init() -> void:
	zone = "East District 439"
	map_name = "Ravine"
	music_path = "EastDistrict439"
	limit_left = -1000000000
	limit_right = 1000000000
	limit_top = -1000000000
	limit_bottom = 1000000000

func _on_Gate1_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("change_map", "Cave", Vector2(99.116, -63.707), Direction.Directions.DOWN, null)

