extends PlayerBaseState

const INCREASE: int = 25
var vector_direction: Vector2 = Vector2.ZERO

func physics_process(delta: float) -> int:
	player.move_and_slide(vector_direction * INCREASE)
	
	if completed:
		if not player.stats.get("Actual Health"):
			return State.Dead
			
		if get_input_vector():
			return State.Run if Input.is_action_pressed("running") else State.Walk
		else:
			return State.Idle
			
	return State.Null
	
func enter() -> void:
	var position: Vector2 = player.hit_area.global_position
	
	var new_direction = Direction.get_opposite_direction(player.hit_area.direction)
	if not new_direction:
		if abs(player.position.y - position.y) >= abs(player.position.x - position.x):
			player.direction = Direction.Directions.UP if player.position.y >= position.y else Direction.Directions.DOWN
		else:
			player.direction = Direction.Directions.LEFT if player.position.x >= position.x else Direction.Directions.RIGHT
	else:
		 player.direction = new_direction
	
	#diagonal not handled
	vector_direction = Direction.get_opposite_vector(player.direction)
	AudioManager.play_combact_sound("Hit" + str(Utility.random_int(1, 3)) )
	if not yield(player.wait(0.5), "completed"): return
	completed = true

func specific_exit() -> void:
	vector_direction = Vector2.ZERO
	player.hit = false
