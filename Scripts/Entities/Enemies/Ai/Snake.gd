extends BaseEnemy

func set_stats() -> void:
	stats = BaseEnemy.EnemyStats.new(30, 30, 3, 20, 0.65, 20, 10)

func get_collisions() -> Dictionary:
	return {
		"Sight": BaseEnemy.ShapeCollision.new(Vector2(-28, 0), Vector2(30, 30)),
		"Check": BaseEnemy.PolygonCollision.new(Vector2.ZERO, [Vector2(-6.5, 17), Vector2(-6.5, -17), Vector2(-14, -14), Vector2(-14, 14)]),
		"BaseAttack": BaseEnemy.PolygonCollision.new(Vector2.ZERO, [Vector2(-6.5, 17), Vector2(-6.5, -17), Vector2(-14, -14), Vector2(-14, 14)], true),
		"HorizontalHitBox": BaseEnemy.ShapeCollision.new(Vector2(0, 3), Vector2(16, 6.5)),
		"VerticalHitBox": BaseEnemy.ShapeCollision.new(Vector2(-0.5, -2), Vector2(4.5, 15)),
		"HorizontalBody": BaseEnemy.ShapeCollision.new(Vector2(-0.5, 8.5), Vector2(14, 1)),
		"VerticalBody": BaseEnemy.ShapeCollision.new(Vector2(-0.5, -2), Vector2(3, 13))
	}
		
