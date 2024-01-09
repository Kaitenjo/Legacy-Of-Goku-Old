extends CombactState

func _ready():
	animation = "Attack"
	
func physics_process(delta: float) -> int:
	if enemy.hit:
		return State.Hit
		
	if completed:
		return State.Idle
	
	return State.Null 
	
func initialize_state():
	enemy.enable_base_attack()
	AudioManager.play_combact_sound("Punch" + str(Utility.random_int(1, 2)) +"")
	
	if not yield(enemy.wait(0.1), "completed"): return
	enemy.disable_base_attack()
	if not yield(enemy.wait(0.16), "completed"): return
	play_animation("Stand")
	completed = true
	
func reset_state():
	enemy.disable_base_attack()
