extends BaseEnemy
class_name Eagle

var has_hit: bool = false

func set_stats() -> void:
	stats = BaseEnemy.EnemyStats.new(30, 30, 5, 30, 0.65, 30, 10)

func get_collisions() -> Dictionary:
	return {
		"Sight": BaseEnemy.PolygonCollision.new(Vector2.ZERO, [Vector2(-11, -40), Vector2(-160, -160), Vector2(-160, 160), Vector2(-11, 40)]),
		"Check": BaseEnemy.PolygonCollision.new(Vector2.ZERO, [Vector2(-20, -40), Vector2(-140, -100), Vector2(-140, 100), Vector2(-20, 40)]),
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
	var state = machine_state.current_state
	return "Walk" if machine_state.current_key == 3 and (state.charging or state.missed) else animation

func get_states(name: String, manager: int) -> Array:
	var states: Dictionary = {
		Manager.Path: [
			EnemyState.new(Type.Animation, Manager.Path, EnemyPathState.State.Idle, "Walk")
		], 
		Manager.Combact: [
			EnemyState.new(Type.Script, Manager.Combact, CombactState.State.BaseAttack, "Attack", "BaseAttack"),
			EnemyState.new(Type.Animation, Manager.Combact, CombactState.State.Idle, "Walk")
		]
	}
	return states.get(manager)
