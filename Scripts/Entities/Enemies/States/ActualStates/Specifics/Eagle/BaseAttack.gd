extends CombactState

var vector_attack: Vector2 = Vector2.ZERO
var charging: bool = true

func physics_process(delta: float) -> int:
	if charging:
		set_direction(enemy.player.position)
		
	if enemy.hit:
		return State.Hit
	
	if enemy.has_hit:
		enemy.has_hit = false
		enemy.states.emit_signal("state_changed")
		
	if completed:
		return State.Idle
	
	enemy.move_and_collide(vector_attack.normalized() * 200 * delta)
	return State.Null 
	
func enter():
	if not yield(enemy.wait(0.25 + randf()), "completed"): return
	
	charging = false
	vector_attack = enemy.player.position - enemy.position 
	AudioManager.play_combact_sound("Punch" + str(Utility.random_int(1, 2)) )
	play_animation(animations)
	enemy.enable_base_attack()
	
	if yield(enemy.wait(2), "completed"):
		play_animation(["Walk"])
		vector_attack = Vector2.ZERO
		enemy.disable_base_attack()
		if not yield(enemy.wait(0.5 + randf()), "completed"): return
		completed = true
	else:
		if not yield(enemy.wait(0.8), "completed"): return
		completed = true
		
