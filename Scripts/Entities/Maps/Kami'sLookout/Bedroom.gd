extends BaseMap

func _init() -> void:
	zone = "Kami's Palace"
	map_name = "Bedroom"
	music_path = "Kamis Lookout"
	
		
func _on_Gate1_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("change_map", "Second Floor", Vector2(595.5, 383) + Vector2(body.position.x - $Gate1.position.x, 0), Direction.Directions.DOWN, null)
