extends EnemyPathState

var path: Array
var increase: int 

func _ready():
	animation = "Walk"
	
func specific_process(delta: float) -> void:
	if path.size() > 1:
		if enemy.move_and_collide(enemy.position.direction_to(path[1]).normalized() * increase * delta):
			emit_signal("movement_completed")
			return
		if abs(path[1].x - enemy.position.x) < 2 and abs(path[1].y - enemy.position.y) < 2:
			path.remove(1)
	else:
		path = enemy.navigation.get_simple_path(enemy.position, movement.vector, true)

func enter() -> void:
	enemy.direction = movement.direction
	increase = movement.increase if movement.increase else enemy.increase
	yield(has_arrived(), "completed") 
	completed = true

func has_arrived() -> void:
	while !path or (abs(enemy.position.x - movement.vector.x) > 2 or abs(enemy.position.y - movement.vector.y) > 2):
		yield(Utility.pause(0.005), "completed")

func reset_state() -> void:
	path = []
