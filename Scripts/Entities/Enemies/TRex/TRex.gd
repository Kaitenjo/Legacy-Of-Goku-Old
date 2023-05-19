extends "res://Scripts/Entities/Enemies/BaseEnemy.gd"

var type_attack: int = 0
var charging: bool = false
var vector_attack: Vector2

func _ready() -> void:
	aggro = true
	
func _physics_process(delta: float) -> void:
	if not aggro:
		if not walking_toinit_pos:
			enemy_round(delta)
		else:
			move_and_collide((initial_position - position).normalized() * increase * delta)
			movement(initial_position, "Walk")
			if (position.x <= initial_position.x + 2.5 and position.x >= initial_position.x - 2.5) and (position.y <= initial_position.y + 2.5 and position.y >= initial_position.y - 2.5):
				index_round = 0
				walking_toinit_pos = false
	else:
		if hit:
			knockback(delta)
		else:
			if type_attack < 0.5:
				attack()
			else:
				charge()
			if charging:
				movement(player.position, "Charge")
			elif not attacking:
				if move_and_collide((player.position - position).normalized() * increase * delta) == null:
					movement(player.position, "Walk")
					
		
func charge() -> void:
	if player_in_range:
		if not attacking and not charging:
			charging = true
			$Timer.wait_time = randf() + 0.75
			$Timer.start()

			if yield(self, "end_action"):
				vector_attack = player.position - position
				stand_animation()
				charge_attack()
				attacking = true
				charging = false
				AudioManager.play_environment_sound("Shake")
				$Statistics/HitBoxCharge.init("EnemyAttack", direction, $Statistics.attack, $Statistics.knockback, $Statistics.duration, null)
	if attacking:
		if move_and_collide(vector_attack.normalized() * 215 * 0.016) != null:
			$Timer.stop()
			emit_signal("end_action", true)

func charge_attack() -> void:
	$Statistics.enable_charge_attack_hitbox()
	$Timer.wait_time = 2
	$Timer.start()
	
	if yield(self, "end_action"):
		AudioManager.stop_sound("res://Audios/Environment/Shake")
		$Statistics.disable_charge_attack_hitbox()
		attacking = false
		
		
func _on_ChangeAttack_timeout() -> void:
	if not (hit or attacking or charging):
		type_attack = randf()
		$Statistics/CheckCharge/CollisionShape2D.disabled = type_attack < 0.5
		$Statistics/Check/CollisionShape2D.disabled = type_attack >= 0.5
	$ChangeAttack.start()
		
func reset_specific_values() -> void:
	charging = false
	$Statistics.disable_charge_attack_hitbox()
	AudioManager.stop_sound("res://Audios/Environment/Shake")

func _on_HitBoxCharge_area_entered(area: Area2D) -> void:
	if area.is_in_group("Ally"):
		$Statistics.disable_charge_attack_hitbox()
		$Timer.stop()
		$Timer.wait_time = 0.8
		$Timer.start()

func _on_ChargeCollision_body_entered(body: KinematicBody2D) -> void:
	emit_signal("end_action", false)
	play_animation("Stand",false)
	hit = true
	$Statistics.disable_charge_attack_hitbox()
	attacking = false
	$Timer.stop()
	$Timer.wait_time = 3
	$Timer.start()
	AudioManager.stop_sound("res://Audios/Environment/Shake")
	
	if yield(self, "end_action"):
		hit = false
