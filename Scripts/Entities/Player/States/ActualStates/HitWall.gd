extends PlayerBaseState

var base_vector: Vector2
const increase: int = 5000

func physics_process(delta):
	if player.hit:
		return State.Hit
		
	player.move_and_slide(base_vector.normalized() * increase * delta)
	
	if completed:
		return State.Idle

	return State.Null
	
func specific_enter():
	base_vector = Direction.get_opposite_vector(player.direction)

	player.start_shake()
	AudioManager.play_combact_sound("RunIntoWall")
	
	if not yield(player.wait(0.5), "completed"): return
	
	completed = true

func specific_exit():
	player.stop_shake()
