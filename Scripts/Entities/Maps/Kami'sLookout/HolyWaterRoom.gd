extends BaseMap

func _init() -> void:
	zone = "Kami's Palace"
	map_name = "Holy Water Room"
	music_path = "Kamis Lookout"
	limit_left = -10000
	limit_right = 10000
	limit_top = -10000
	limit_bottom = 10000

func _on_Gate1_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("change_map", "Throne Room", Vector2(0, -102) + Vector2(body.position.x - $Gate1.position.x, 0), Direction.Directions.DOWN, null)
