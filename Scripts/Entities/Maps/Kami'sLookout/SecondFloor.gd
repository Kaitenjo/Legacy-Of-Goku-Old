extends BaseMap

func _init() -> void:
	zone = "Kami's Palace"
	map_name = "Second Floor"
	music_path = "Kamis Lookout"
	limit_left = -10000
	limit_right = 10000
	limit_top = -10000
	limit_bottom = 10000

func _on_Gate1_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("change_map", "First Floor", Vector2(17.5, -87) + Vector2(body.position.x - $Gate1.position.x, 0), 2,  3)

func _on_Door_body_entered(body: KinematicBody2D) -> void:
	AudioManager.play_environment_sound("OpenDoor")
	$Door.queue_free()

func _on_Door2_body_entered(body: KinematicBody2D) -> void:
	AudioManager.play_environment_sound("OpenDoor")
	$Door2.queue_free()

func _on_Gate2_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("change_map", "Bedroom", Vector2(0, 93) + Vector2(body.position.x - $Gate2.position.x, 0), Direction.Directions.UP, null)

