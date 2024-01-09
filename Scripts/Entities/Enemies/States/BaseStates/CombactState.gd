extends EnemyBaseState
class_name CombactState

enum State {
	Null,
	Idle,
	Walk,
	BaseAttack,
	Hit,
	HitWall,
	HitRay,
	Stunned,
	Charge,
	Dead
}

func set_direction(new_position: Vector2) -> void:
	var new_direction: int
	
	if abs(new_position.y - enemy.position.y) < abs(new_position.x - enemy.position.x):
		if enemy.position.x > new_position.x:
			new_direction = Direction.Directions.LEFT
			
		elif enemy.position.x < new_position.x:
			new_direction = Direction.Directions.RIGHT
	else:
		if enemy.position.y > new_position.y:
			new_direction = Direction.Directions.UP
		
		elif enemy.position.y < new_position.y:
			new_direction = Direction.Directions.DOWN

	if new_direction != null and new_direction != enemy.direction: 
		enemy.direction = new_direction
