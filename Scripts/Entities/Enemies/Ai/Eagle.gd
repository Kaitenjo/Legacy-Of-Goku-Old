extends BaseEnemy
class_name Eagle

var has_hit: bool = false

func set_stats() -> void:
	stats = BaseEnemy.EnemyStats.new(30, 30, 5, 30, 0.65, 30, 10)

func get_collisions() -> Dictionary:
	return {
		"Sight": BaseEnemy.PolygonCollision.new(Vector2.ZERO, [Vector2(-11, -40), Vector2(-160, -160), Vector2(-160, 160), Vector2(-11, 40)]),
		"Check": BaseEnemy.PolygonCollision.new(Vector2.ZERO, [Vector2(-6.5, -15), Vector2(-6.5, -15), Vector2(-15, -14), Vector2(-15, 14)]),
		"BaseAttack": BaseEnemy.ShapeCollision.new(Vector2.ZERO, Vector2(14.5, 13), true),
		"HorizontalHitBox": BaseEnemy.ShapeCollision.new(Vector2(0, -2), Vector2(12.5, 13)),
		"VerticalHitBox": BaseEnemy.ShapeCollision.new( Vector2(0, 1), Vector2(15.5, 11)),
	}
	

func enable_vertical_collision() -> void:
	pass
	
func enable_horizontal_collision() -> void:
	pass

func on_BaseAttack_area_entered(area: Area2D) -> void:
	play_animation("Target Hit")
	has_hit = true
		
func get_animation(animation: String) -> String:
	var state = states.current_state
	return "Walk" if states.current_key == 3 and (state.charging or state.missed) else animation
