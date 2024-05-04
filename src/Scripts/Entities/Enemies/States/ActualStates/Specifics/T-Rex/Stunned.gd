extends CombactState

func _ready():
	animation = "Stand"
	
func physics_process(delta) -> int:
	if enemy.hit:
		return State.Hit

	if completed:
		return State.Idle
		
	return State.Null

func enter() -> void: 
	if not yield(enemy.wait(3), "completed"): return
	completed = true

func reset_state() -> void:
	enemy.hit_column = false
