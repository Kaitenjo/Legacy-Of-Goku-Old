extends EnemyBaseState
class_name EnemyPathState

var movement: BaseEntity.PathMovement 

enum State {
	Null,
	Idle,
	Walk,
	Back
}

signal movement_completed
 
func _ready():
	if (not animation): animation = "Stand"
	
func physics_process(delta: float) -> int:
	if enemy.hit:
		enemy.change_state_machine(CombactState.State.Hit)
	
	if enemy.seen_player:
		enemy.change_state_machine(CombactState.State.Idle)
		
	if completed:
		emit_signal("movement_completed")
	
	specific_process(delta)
	
	return State.Null

func specific_process(delta: float) -> void:
	pass

func enter() -> void:
	enemy.direction = movement.direction
	if movement.time:
		if not yield(enemy.wait(movement.time), "completed"): return
		completed = true 
