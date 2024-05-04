extends CombactState
class_name BaseHitState

var increase: float
var vector_direction: Vector2 = Vector2.ZERO
var invert_knockback: bool = false

func _ready():
	animation = "Hit"
	
func set_hit_info():
	var area: AttackArea = enemy.hit_area
	enemy.player = area.caster
	enemy.hit = false
	var attack_position: Vector2 = area.global_position
	increase = area.knockback
	vector_direction = Direction.get_vector(area.direction)
	if area.direction < 4:
		enemy.direction = Direction.get_opposite_direction(area.direction)
	else:
		match area.direction:
			Direction.Directions.CN1:
				enemy.direction = Direction.Directions.RIGHT if abs(enemy.position.y - attack_position.y) < abs(enemy.position.x - attack_position.x) else Direction.Directions.DOWN
			Direction.Directions.CN2:
				enemy.direction = Direction.Directions.LEFT if abs(enemy.position.y - attack_position.y) < abs(enemy.position.x - attack_position.x) else Direction.Directions.DOWN
			Direction.Directions.CN3:
				enemy.direction = Direction.Directions.RIGHT if abs(enemy.position.y - attack_position.y) < abs(enemy.position.x - attack_position.x) else Direction.Directions.UP
			Direction.Directions.CN4:
				enemy.direction = Direction.Directions.LEFT if abs(enemy.position.y - attack_position.y) < abs(enemy.position.x - attack_position.x) else Direction.Directions.UP

func reset_state() -> void: 
	invert_knockback = false
	vector_direction = Vector2.ZERO
	reset_ray_state()

func reset_ray_state():
	pass
