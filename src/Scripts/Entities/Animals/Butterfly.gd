extends Animal
		
func post_action_completed() -> void:
	action_choosed = false

func play_animation(name_animation: String) -> void:
	$AnimatedSprite.flip_h = direction == Direction.Directions.LEFT
	var direction_animation = Direction.get_direction_animation(direction)
	if direction_animation == "Right": direction_animation = "Left"
	elif direction_animation == "Down": direction_animation = "Up"
	$AnimatedSprite.play(name_animation + " " + direction_animation)
