extends BaseHitState

class_name HitState

var is_ray: bool = false

func _ready():
	animation = "Hit"
	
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
	increase_knockback()
	set_frame_animation(0)
	
	AudioManager.play_combact_sound("Hit" + str(Utility.random_int(1, 3)))
	if not yield(enemy.wait(enemy.hit_area.time_knockback), "completed"): return
	completed = true

#USED ONLY IN THE BOSS HIT
func increase_knockback() -> void:
	pass
	
func reset_ray_state() -> void:
	is_ray = false
		
