extends PlayerBaseState

func physics_process(delta: float) -> int:
	if player.hit:
		return State.Hit
		
	if completed:
		if get_input_vector():
			return State.Run if Input.is_action_pressed("running") else State.Walk
		else:
			return State.Idle
	
	return State.Null 

func enter():
	player.play_attack_animation(animations, false)
	player.enable_base_attack()
	AudioManager.play_combact_sound("Punch" + str(Utility.random_int(1, 2)))
	
	if not yield(player.wait(0.1), "completed"): return
	player.disable_base_attack()
	if not yield(player.wait(0.16), "completed"): return
	play_animation(["Stand"])
	completed = true
	
func specific_exit():
	player.disable_base_attack()
