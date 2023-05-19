extends BaseMap

func _init() -> void:
	zone = "Goku and chichi's Home"
	map_name = "Living Room"
	music_path = "Goku'sHouse"
	limit_left = -1000000000
	limit_right = 1000000000
	limit_top = -1000000000
	limit_bottom = 1000000000
	
func _on_Gate1_body_entered(body: KinematicBody2D) -> void:
	AudioManager.play_environment_sound("OpenDoor")
	Events.emit_signal("change_map", "East District 439", Vector2(230, 43) + Vector2(body.position.x - $Gate1.position.x, 0), 3 , null)

func _on_Gate2_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("change_map", "Gohan's Room", Vector2(110, 28) + Vector2(0, body.position.y -$Gate2.position.y), Direction.Directions.LEFT, null)

func _on_Gate3_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("change_map", "Goku's Room", Vector2(127, 13) + Vector2(body.position.x - $Gate3.position.x, 0), Direction.Directions.UP, null)

