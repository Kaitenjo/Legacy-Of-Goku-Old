extends CombactState

func physics_process(delta: float) -> int:
	if enemy.hit:
		return State.Hit
	
	if enemy.seen_player:
		set_direction(enemy.player.position)
		
	return enemy.take_decision()

func specific_exit() -> void:
	enemy.exit_idle()
