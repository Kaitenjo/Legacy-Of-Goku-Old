extends EnemyStateManager

var path: Array
var actual_movement: int = 0
	
func init(path: Array, enemy: BaseEnemy) -> void:
	self.path = path
	states = {
		EnemyPathState.State.Idle : $Idle,
		EnemyPathState.State.Walk : $Walk,
		EnemyPathState.State.Back : $Back
	}
	set_enemy(enemy)
	for state in [$Idle, $Walk]:
		state.connect("movement_completed", self, "change_state")

func start():
	change_state()
	
#INHERITED PARAMETER UNUSED
func change_state(new_state: int = 0) -> void:
	enemy.disable()
	
	if current_state:
		current_state.exit()
	
	current_state = $Idle if path[actual_movement].vector == Vector2.ZERO else $Walk
	current_state.movement = path[actual_movement]
	actual_movement = actual_movement + 1 if actual_movement + 1 != path.size() else 0
	
	emit_signal("state_changed")
	current_state.enter()
	enemy.enable()
