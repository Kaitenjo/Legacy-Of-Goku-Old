extends CombactState

func _ready():
	if (not animation): animation = "Stand"
	
func physics_process(delta: float) -> int:
	if enemy.hit:
		return State.Hit
	
	if enemy.seen_player:
		set_direction(enemy.player.position)
		
	return enemy.take_decision()

func reset_state() -> void:
	enemy.exit_idle()
