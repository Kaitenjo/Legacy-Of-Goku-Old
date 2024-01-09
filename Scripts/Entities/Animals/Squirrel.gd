extends Animal
		
func post_action_completed() -> void:
	if Utility.random_int(0, 1) == 1:
		set_physics_process(false)
		play_animation("Stand")
		yield(Utility.pause(Utility.random_int(0.1, 2.1)), "completed")
		set_physics_process(true)
	action_choosed = false
