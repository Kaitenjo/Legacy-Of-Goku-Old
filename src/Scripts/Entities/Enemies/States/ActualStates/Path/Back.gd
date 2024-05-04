extends CombactState

func _ready():
	animation = "Walk"
	
func physics_process(delta: float) -> int:
	if enemy.hit:
		enemy.change_state_machine(CombactState.State.Hit)
		return State.Null
		
	if enemy.seen_player:
		enemy.change_state_machine(CombactState.State.Idle)
		return State.Null
		
	if enemy.initial_position == Vector2(floor(enemy.position.x), floor(enemy.position.y)):
		enemy.states.change_state() 
	else:
		var path = enemy.navigation.get_simple_path(enemy.position, enemy.player.position, false)
		enemy.move_and_collide(enemy.global_position.direction_to(path[1]).normalized() * 20 * delta)
		set_direction(enemy.initial_position)
	
	return State.Null

func exit() -> void:
	enemy.states.actual_movement = 0
