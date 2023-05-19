extends EnemyStateManager

var path: Array
var actual_movement: int = 0

func init(path: Array, enemy: BaseEnemy, direction: int = 0) -> void:
	self.path = path
	states = {
		PathState.State.Idle : $Idle,
		PathState.State.Walk : $Walk,
		PathState.State.Back : $Back
	}
	set_enemy(enemy)
	for state in [$Idle, $Walk]:
		state.connect("movement_ended", self, "movement_ended")

#INHERITED PARAMETER UNUSED
func change_state(new_state = 0) -> void:
	enemy.disable()
	if current_state:
		current_state.exit()
	
	var is_idle: bool = path[actual_movement].vector == Vector2.ZERO
	($Idle if is_idle else $Walk).movement = path[actual_movement]
	
	emit_signal("state_changed")
	current_state = states[new_state] if new_state else states[PathState.State.Idle if is_idle else PathState.State.Walk]
	actual_movement = actual_movement + 1 if actual_movement + 1 != path.size() else 0
	current_state.enter()
	enemy.enable()

func movement_ended():
	change_state()
