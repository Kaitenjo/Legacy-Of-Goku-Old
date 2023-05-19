extends EnemyBaseState

class_name PathState

var movement: BaseEnemy.PathMovement 

enum State {
	Null,
	Idle,
	Walk,
	Back
}

signal movement_ended
 
func physics_process(delta: float) -> int:
	if enemy.hit:
		enemy.change_state_machine(CombactState.State.Hit)
	
	if enemy.seen_player:
		enemy.change_state_machine(CombactState.State.Idle)
		
	if ended:
		emit_signal("movement_ended")
	
	specific_process(delta)
	
	return State.Null

func specific_process(delta: float) -> void:
	pass

func enter() -> void:
	enemy.direction = movement.direction
	if movement.time:
		if not yield(enemy.wait(movement.time), "completed"): return
		ended = true 
