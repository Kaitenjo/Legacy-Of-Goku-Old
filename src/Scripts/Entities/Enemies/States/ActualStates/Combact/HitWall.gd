extends BaseHitState
	
func physics_process(delta: float) -> int:
	if completed:
		return State.Idle
	
	enemy.move_and_collide(vector_direction * increase * delta)
		
	return State.Null
	
func enter():
	var rng = RandomNumberGenerator.new()
	rng.randomize()
	increase = enemy.hit_area.knockback * 2 if enemy.is_boss else enemy.hit_area.knockback
	vector_direction = Direction.get_vector(enemy.direction)
	enemy.direction = Direction.get_opposite_direction(enemy.direction)
	enemy.disable_collisions()
	for field in ["x", "y"]:
		if vector_direction[field] == 0: vector_direction[field] = rng.randf_range(-0.5, 0.5) 
	if not yield(enemy.wait(enemy.time_left), "completed"): return
	completed = true

func reset_state() -> void:
	enemy.enable_collisions()
