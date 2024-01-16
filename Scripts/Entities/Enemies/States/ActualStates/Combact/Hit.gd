extends BaseHitState
class_name HitState

var is_ray: bool = false
	
func physics_process(delta: float) -> int:
	if not enemy.stats.health:
		return State.Dead
			
	if is_ray:
		return State.HitRay
		
	if enemy.hit:
		return State.Hit
	
	if enemy.move_and_collide(vector_direction * increase * delta):
		return State.HitWall
				
	if completed:
		return State.Idle

	return State.Null

func enter() -> void:
	if enemy.hit_area.type == "Ray": 
		is_ray = true
		return
		
	enemy.set_damage()
	
	set_hit_info()
	increase_vector_direction()
	set_frame_animation(0)
	
	AudioManager.play_combact_sound("Hit" + str(Utility.random_int(1, 3)))
	if not yield(enemy.wait(enemy.hit_area.time_knockback), "completed"): return
	completed = true

func increase_vector_direction() -> void:
	var rng = RandomNumberGenerator.new()
	for field in ["x", "y"]:
		rng.randomize()
		if vector_direction[field] == 0: 
			vector_direction[field] = rng.randf_range(-0.25, 0.25) 
		elif not enemy.is_boss:
			var increase = rng.randf_range(0, -0.35) if vector_direction[field] < 0 else rng.randf_range(0, 0.35)
			vector_direction[field] += increase
	
func reset_ray_state() -> void:
	is_ray = false
		
