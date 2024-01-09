extends BaseHitState
	
func physics_process(delta: float) -> int:
	if completed:
		return State.Idle
		
	enemy.move_and_collide(vector_direction * increase * delta)
		
	return State.Null
	
func enter():
	var rng = RandomNumberGenerator.new()
	rng.randomize()
	increase = enemy.hit_area.knockback * 2 if not enemy.is_boss else enemy.hit_area.knockback
	vector_direction = Direction.get_vector(enemy.direction)
	enemy.direction = Direction.get_opposite_direction(enemy.direction)
	enemy.disable_hitboxes()
	if vector_direction.x == 0: vector_direction.x = rng.randf_range(-0.6, 0.6) 
	if vector_direction.y == 0: vector_direction.y = rng.randf_range(-0.6, 0.6)
	if not yield(enemy.wait(0.5), "completed"): return
	completed = true

