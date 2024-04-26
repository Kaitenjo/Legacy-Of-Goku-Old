extends CombactState

var vector_attack: Vector2 = Vector2.ZERO
var charging: bool = true
var missed: bool = false
var flying_after_hit: bool = false

func _ready():
	animation = "Walk"
	
func physics_process(delta: float) -> int:
	if charging or missed:
		set_direction(enemy.player.position)
		
	if enemy.hit:
		return State.Hit
	
	if enemy.has_hit:
		enemy.has_hit = false
		flying_after_hit = true
		enemy.state_timer.stop()
		
	if completed:
		return State.Idle
	
	enemy.move_and_collide(vector_attack.normalized() * 225 * delta)
	return State.Null 
	
func enter():
	if not yield(enemy.wait(0.25 + randf()), "completed"): return
	
	charging = false
	vector_attack = enemy.player.position - enemy.position
	AudioManager.play_combact_sound("Punch" + str(Utility.random_int(1, 2)))
	animation = "Attack"
	play_animation(animation)
	enemy.enable_base_attack()
	
	if yield(enemy.wait(2), "completed"):
		animation = "Walk"
		missed = true
		vector_attack = Vector2.ZERO
		enemy.disable_base_attack()
		if not yield(enemy.wait(0.5 + randf()), "completed"): return
	elif flying_after_hit:
		if not yield(enemy.wait(0.8), "completed"): return
	else: return

	completed = true
		
func reset_state():
	animation = "Walk"
	charging = true
	missed = false
	enemy.disable_base_attack()
	vector_attack = Vector2.ZERO
	flying_after_hit = false
	
