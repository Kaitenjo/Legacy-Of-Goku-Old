extends "res://Scripts/Entities/Enemies/BaseStatsEnemy.gd"

func init() -> void:
	actual_health = 250
	max_health = 250
	attack = 5
	knockback = 30
	duration = 0.8
	experience = 200
	
func change_direction(entity_direction: int) -> void:
	direction = entity_direction
	var degrees: Array = [0, 180, 90, 270]
	
	for element in [$BaseAttack, $Check, $CheckCharge, $ChargeCollision]:
		element.rotation_degrees = degrees[direction]
		
	enable_horizontal_hitbox() if direction in [0, 1] 	else enable_vertical_hitbox()
	
func enable_charge_attack_hitbox() -> void:
	$HitBoxCharge/CollisionShape2D.call_deferred("set", "disabled", false)
	$ChargeCollision/CollisionShape2D.call_deferred("set", "disabled", false)

func disable_charge_attack_hitbox() -> void:
	$HitBoxCharge/CollisionShape2D.call_deferred("set", "disabled", true)
	$ChargeCollision/CollisionShape2D.call_deferred("set", "disabled", true)
	
func _on_CheckCharge_area_entered(area: Area2D) -> void:
	if area.is_in_group("Ally"):
		get_parent().player_in_range = true
		
func _on_CheckCharge_area_exited(area: Area2D) -> void:
	if area.is_in_group("Ally"):
		get_parent().player_in_range = false

