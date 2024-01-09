extends CombactState

var target:  Vector2
var orientation: Vector2 
var type: String

func _ready():
	animation = "Walk"
	
func set_target(type: String, target: Vector2 = Vector2.ZERO, orientation: Vector2 = Vector2.ZERO):
	self.type = type
	self.target = target
	self.orientation = orientation
	
func physics_process(delta: float) -> int:
	if enemy.hit:
		return State.Hit
	
	enemy.get_node("Line2D").global_position = Vector2.ZERO
	var path = enemy.navigation.get_simple_path(enemy.position, enemy.player.position if type == "Player" else -(enemy.player.position) , false)
	enemy.get_node("Line2D").points = path
	enemy.move_and_collide(enemy.position.direction_to(path[1]).normalized() * enemy.increase * delta)
	set_direction(enemy.player.position)
		
	return enemy.take_decision()
	


