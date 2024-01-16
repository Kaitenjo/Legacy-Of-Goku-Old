extends BaseMap

func _init() -> void:
	zone = "Grandpa Gohan's House"
	map_name = "Grandpa Gohan's House"
	music_path = "West City Apartments"
	

func _on_Gate1_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("change_map", "East District 439", Vector2(-135 + body.position.x - $Gate1.position.x, -30), Direction.Directions.DOWN, null)
