extends BaseEnemy

func set_stats() -> void:
	stats = BaseEnemy.EnemyStats.new(10000, 10000, 5, 20, 0.65, 30, 10)

func get_collisions() -> Dictionary:
	return {
		"Sight": BaseEnemy.ShapeCollision.new(Vector2.ZERO, Vector2(40, 43)),
		"Check": BaseEnemy.PolygonCollision.new(Vector2.ZERO, [Vector2(-6.5, -15), Vector2(-6.5, -15), Vector2(-15, -14), Vector2(-15, 14)]),
		"BaseAttack": BaseEnemy.PolygonCollision.new(Vector2.ZERO, [Vector2(-6.5, -15), Vector2(-6.5, -15), Vector2(-15, -14), Vector2(-15, 14)], true),
		"HorizontalHitBox": BaseEnemy.ShapeCollision.new(Vector2(0, -2), Vector2(10, 17)),
		"VerticalHitBox": BaseEnemy.ShapeCollision.new( Vector2(0, 1), Vector2(10, 17)),
		"HorizontalBody": BaseEnemy.ShapeCollision.new(Vector2(0, 12), Vector2(7.5, 2.8)),
		"VerticalBody": BaseEnemy.ShapeCollision.new(Vector2(0, 12), Vector2(7.5, 2.8))
	}
		
