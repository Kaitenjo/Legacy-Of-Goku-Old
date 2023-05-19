extends BaseMap

func _init() -> void:
	zone = "East District 439"
	map_name = "Cave"
	music_path = "EastDistrict439"
	limit_left = -1000000000
	limit_right = 1000000000
	limit_top = -1000000000
	limit_bottom = 1000000000
	
func _on_Gate1_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("change_map", "East District 439", Vector2(992.62, -572.88), Direction.Directions.DOWN, null)

func _on_Gate2_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("change_map", "Ravine", Vector2(0, 63), Direction.Directions.UP, null)



