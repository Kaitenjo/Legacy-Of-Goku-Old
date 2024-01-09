extends BaseEnemy

func set_stats() -> void:
	stats = BaseEnemy.EnemyStats.new(50, 50, 1, 20, 0.65, 15, 10)

func get_collisions() -> Dictionary:
	return {
		"Sight": BaseEnemy.PolygonCollision.new(Vector2.ZERO, [Vector2.ZERO, Vector2(-75, 65), Vector2(-75, -65)]),
		"Check": BaseEnemy.PolygonCollision.new(Vector2.ZERO, [Vector2(-8.5, 14), Vector2(-8.5, -17), Vector2(-16.5, -12), Vector2(-16.5, 11)]),
		"BaseAttack": BaseEnemy.PolygonCollision.new(Vector2.ZERO, [Vector2(-8.5, 14), Vector2(-8.5, -17), Vector2(-16.5, -12), Vector2(-16.5, 11)], true),
		"HorizontalHitBox": BaseEnemy.ShapeCollision.new(Vector2(0, 3), Vector2(16, 6.5)),
		"VerticalHitBox": BaseEnemy.ShapeCollision.new(Vector2(-0.5, -2), Vector2(4.5, 15)),
		"HorizontalBody": BaseEnemy.ShapeCollision.new(Vector2(0, 10), Vector2(15, 4)),
		"VerticalBody": BaseEnemy.ShapeCollision.new(Vector2(0, 2), Vector2(8, 14))
	}
		
