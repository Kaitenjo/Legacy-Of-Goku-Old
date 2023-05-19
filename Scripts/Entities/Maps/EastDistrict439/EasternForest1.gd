extends BaseMap

func _init() -> void:
	zone = "Eastern Forest"
	map_name = "Eastern Forest 1"
	music_path = "EastDistrict439"
	limit_left = -50
	limit_right = 1600
	limit_top = -2000
	limit_bottom = 500
	
func load_standard_entities() -> void:

	load_enemies([
		EnemyData.new("Snake", Vector2(420, 10), 45, [BaseEnemy.PathMovement.new(3)]),
		EnemyData.new("Snake", Vector2(288, -45), 45, [BaseEnemy.PathMovement.new(0)]),
		EnemyData.new("Wolf", Vector2(350, -90), 45, [BaseEnemy.PathMovement.new(0)]),
		EnemyData.new("Wolf", Vector2(300, 25), 45, [
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(365, 25)), 
			BaseEnemy.PathMovement.new(Direction.Directions.DOWN, Vector2(), 0, 1.5),
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(300, 25)),
			BaseEnemy.PathMovement.new(Direction.Directions.DOWN, Vector2(), 0, 1.5),
			]),
			
		EnemyData.new("Snake", Vector2(480, -300), 35, [
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(550, -230)), 
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(480, -180)),
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(410, -230)),
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(480, -300)),
			]),
			
		EnemyData.new("Snake", Vector2(480, -180), 35, [
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(410, -230)),
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(480, -300)),
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(550, -230)), 
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(480, -180)),
			]),
			
		EnemyData.new("Snake", Vector2(712, 330), 35, [
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(825, 330)), 
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(712, 330))
			]),
			
		EnemyData.new("Snake", Vector2(700, 345), 35, [
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(850, 345)), 
			BaseEnemy.PathMovement.new(Direction.Directions.UP, Vector2(850, 270)),
			BaseEnemy.PathMovement.new(Direction.Directions.DOWN, Vector2(850, 345)),
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(700, 345)),
			]),

		EnemyData.new("Eagle", Vector2(780.27, -775.036), 120, [BaseEnemy.PathMovement.new(0)]),
		EnemyData.new("Eagle", Vector2(603.043, -630.62), 120, [BaseEnemy.PathMovement.new(2)]),
		EnemyData.new("Eagle", Vector2(425.473, -812.532), 120, [BaseEnemy.PathMovement.new(1)]),
		EnemyData.new("Eagle", Vector2(1025, 250), 120, [BaseEnemy.PathMovement.new(0)]),

		EnemyData.new("Wolf", Vector2(890, -160), 50, [
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(610, -125)),
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(), 0, 2),
			BaseEnemy.PathMovement.new(Direction.Directions.UP, Vector2(), 0, 2),
			BaseEnemy.PathMovement.new(Direction.Directions.DOWN, Vector2(), 1, 1),
			BaseEnemy.PathMovement.new(Direction.Directions.DOWN, Vector2(650, -35)), 
			BaseEnemy.PathMovement.new(Direction.Directions.DOWN, Vector2(650, 110)), 
			BaseEnemy.PathMovement.new(Direction.Directions.DOWN, Vector2(), 0, 2), 
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(), 0, 1.5), 
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(930, 110)), 
			BaseEnemy.PathMovement.new(Direction.Directions.UP, Vector2(890, -160))
			]),
		EnemyData.new("Wolf", Vector2(490, 300), 60, [
			BaseEnemy.PathMovement.new(Direction.Directions.UP, Vector2(490, 120)), 
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(610, 120)),
			BaseEnemy.PathMovement.new(Direction.Directions.DOWN, Vector2(610, 300)),
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(490, 300)),
			]),
			
		EnemyData.new("Wolf", Vector2(610, 120), 60, [
			BaseEnemy.PathMovement.new(Direction.Directions.DOWN, Vector2(610, 300)),
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(490, 300)),
			BaseEnemy.PathMovement.new(Direction.Directions.UP, Vector2(490, 120)), 
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(610, 120)),
		])
	])

func _on_Gate1_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("change_map", "East District 439", Vector2(89.719, 962.703) + Vector2(0, body.position.y - $Gate1.position.y), Direction.Directions.LEFT, null)

func _on_Gate2_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("change_map", "Eastern Forest 2", Vector2(0, -12) + Vector2(body.position.x - $Gate2.position.x, 0), Direction.Directions.DOWN, null)
