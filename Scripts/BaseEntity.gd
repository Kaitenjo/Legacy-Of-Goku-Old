extends KinematicBody2D
class_name BaseEntity

var sprite: AnimatedSprite
var direction: int = Direction.Directions.DOWN setget set_direction, get_direction
var exist_left_animation: bool = false

func set_direction(new_direction: int) -> void:
	pass

func get_direction() -> int:
	return direction

func play_animation(animations, backward: bool = false) -> void:
	sprite.flip_h = not exist_left_animation and direction == Direction.Directions.LEFT
	var animation = get_animation(animations) + " " + Direction.get_direction_animation(direction, exist_left_animation)
	sprite.play(animation, backward)

func get_animation(animations: Array) -> String:
	return animations[0] if animations.size() == 1 else animations[Utility.random_int(0, animations.size() - 1)]
	
