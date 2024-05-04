extends CombactState

var charging: bool = true
var vector_attack: Vector2 = Vector2.ZERO

func _ready():
	animation = "Charge"
	
func physics_process(delta) -> int:
	if charging:
		set_direction(enemy.player.position)
	
	if completed:
		return State.Idle
	
	if enemy.hit_column:
		return State.Stunned
	
	if enemy.hit:
		return State.Hit
		
	if enemy.move_and_collide(vector_attack.normalized() * 200 * delta):
		return State.Charge
	
	return State.Null

func initialize_state() -> void: 
	if not yield(enemy.wait(0.75 + randf()), "completed"): return

	vector_attack = enemy.player.position - enemy.position
	play_animation("Stand")
	AudioManager.play_environment_sound("Shake")
	charging = false
	enemy.enable_charge_attack()

	if yield(enemy.wait(2), "completed"):
		enemy.disable_charge_attack()
		AudioManager.stop_environment_sound("Shake")
	elif enemy.player_hit_by_charge:
		enemy.disable_charge_attack()
		if not yield(enemy.wait(0.8), "completed"): return
		
	completed = true

func reset_state() -> void:
	charging = true
	vector_attack = Vector2.ZERO
	enemy.player_hit_by_charge = false
	enemy.disable_charge_attack()
	AudioManager.stop_environment_sound("Shake")
