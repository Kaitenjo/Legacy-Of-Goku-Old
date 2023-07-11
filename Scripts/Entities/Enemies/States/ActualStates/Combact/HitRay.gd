extends BaseHitState

func physics_process(delta: float) -> int:
	if not enemy.stats["Actual Health"]:
		return State.Dead
			
	if enemy.hit:
		return State.Hit
	
	if enemy.move_and_collide(vector_direction * increase * delta):
		return State.HitWall
		
	if completed:
		return State.Idle

	return State.Null
	
func enter() -> void:
	enemy.set_long_damage()
	enemy.hit_area.connect("update_knockback", self, "update_knockback")
	
	set_hit_info()
	stop_animation()
	set_frame_animation(0)
	
	while enemy.hit_by_long_attack:
		AudioManager.play_combact_sound("Hit" + str(Utility.random_int(1, 3)) )
		yield(Utility.pause(enemy.hit_area.tick_damage), "completed")
	 
	if enemy.long_attack_exited:
		play_animation(animations)
		yield(enemy.sprite, "animation_finished")
		completed = true

func specific_exit2():
	enemy.hit_by_long_attack = false
	
func update_knockback(value: float) -> void:
	if vector_direction.x != 0 : vector_direction.x = value 
	if vector_direction.y != 0 : vector_direction.y = value 
