extends KinematicBody2D
class_name Animal

var action_choosed: bool = false
var direction: int = -1
var actual_vector: Vector2
var increase: float = 0.75

func _physics_process(delta: float) -> void:
	if not action_choosed:
		action_choosed = true
		$Timer.wait_time = rand_range(0.1, 2.1)
		direction = Utility.random_int(0, 3)
		$Timer.start()
		play_animation("Walk")
		actual_vector = Direction.get_vector(direction)
		
	if move_and_collide(actual_vector * increase):
		$Timer.stop()
		post_action_completed()
		
func _on_Timer_timeout() -> void:
	post_action_completed()

func post_action_completed() -> void:
	pass

func play_animation(animation: String) -> void:
	$AnimatedSprite.flip_h = direction == Direction.Directions.LEFT
	$AnimatedSprite.play(animation + " " + Direction.get_direction_animation(direction))
