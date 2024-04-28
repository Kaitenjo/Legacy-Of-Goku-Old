extends BaseMap

func _init() -> void:
	zone = "Goku and chichi's Home"
	map_name = "Gohan's Room"
	music_path = "Goku'sHouse"
	
	
func _on_Gate1_body_entered(body: KinematicBody2D) -> void:
	AudioManager.play_environment_sound("OpenDoor")
	change_map("Kitchen", Vector2(-38, -87) + Vector2(body.position.x - $Gate1.position.x, 0), Direction.Directions.DOWN)

func _on_Gate2_body_entered(body: KinematicBody2D) -> void:
	change_map("Living Room", Vector2(-110, -68) + Vector2(0, body.position.y -$Gate2.position.y), Direction.Directions.RIGHT)

