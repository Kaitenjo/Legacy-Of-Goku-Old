extends RigidBody2D

class_name KiBlast

func init(caster: KinematicBody2D, attack_direction: int, character_direction: int, layer: int, power: int) -> Vector2:
	var positions: Dictionary = [Vector2(-10, 2),  Vector2(10, 2), Vector2(0, -16), Vector2(0, 12), 
		[Vector2(-20, -1), Vector2(0, -16)], 
		[Vector2(20, -1), Vector2(0, -16)],
		[Vector2(-20, 5), Vector2(0, 12)],
		[Vector2(20, 5), Vector2(0, 12)]
	]
	
	rotation_degrees = Direction.get_degrees(attack_direction)
	$HitBox.init(caster, layer, attack_direction, power, 48, 0.7)
	$AnimatedSprite.play("Default")
	apply_impulse(Vector2(), Direction.get_vector(attack_direction) * 300)
	return positions[character_direction] if character_direction == attack_direction else positions[attack_direction][0 if Direction.is_horizontal(character_direction) else 1]
	
func _on_KiBlast_body_entered(body: KinematicBody2D) -> void:
	delete()
		
func _on_Timer_timeout():
	queue_free()

func _on_HitBox_area_entered(area: Area2D) -> void:
	delete()

func _on_Struggle_area_entered(area: Area2D):
	delete()

func delete() -> void:
	for node in [$Struggle, $Collision, $HitBox]: node.queue_free()
	sleeping = true
	$AnimatedSprite.play("Hit")
	rotation_degrees = -90
	$Timer.start()
