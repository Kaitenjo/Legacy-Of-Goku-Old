extends BaseMap

func _init() -> void:
	zone = "Kami's Palace"
	map_name = "First Floor"
	music_path = "Kamis Lookout"
	limit_left = -10000
	limit_right = 10000
	limit_top = -10000
	limit_bottom = 10000

func _on_Door_body_entered(body: KinematicBody2D) -> void:
	AudioManager.play_environment_sound("OpenDoor")
	$Door.queue_free()

func _on_Gate1_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("change_map", "Kami's Lookout", Vector2(-2.5, -292) + Vector2(body.position.x - $Gate1.position.x, 0), Direction.Directions.DOWN, null)
	
func _on_Gate2_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("change_map", "Kami's Lookout", Vector2(-130, -460) + Vector2(0, body.position.y - $Gate2.position.y), Direction.Directions.LEFT, null)

func _on_Gate3_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("change_map", "Kami's Lookout", Vector2(115, -460) + Vector2(0, body.position.y - $Gate3.position.y), Direction.Directions.RIGHT, null)

func _on_Gate4_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("change_map", "Throne Room", Vector2(0, 88) + Vector2(body.position.x - $Gate4.position.x, 0), Direction.Directions.UP, null)

func _on_Gate5_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("change_map", "Second Floor", Vector2(725, 298) + Vector2(body.position.x - $Gate5.position.x, 0), 2,  3)

func _on_Gate6_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("change_map", "Roof", Vector2(-40, -592) + Vector2(body.position.x - $Gate6.position.x, 0), Direction.Directions.UP, null)
