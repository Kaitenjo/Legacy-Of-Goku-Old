extends BaseMap

func _init() -> void:
	zone = "Goku and chichi's Home"
	map_name = "Goku's Room"
	music_path = "Goku'sHouse"
	limit_left = -1000000000
	limit_right = 1000000000
	limit_top = -1000000000
	limit_bottom = 1000000000

func _on_Gate1_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("change_map", "Living Room", Vector2(47.5, -27) + Vector2(body.position.x - $Gate1.position.x, 0), Direction.Directions.DOWN, null)
