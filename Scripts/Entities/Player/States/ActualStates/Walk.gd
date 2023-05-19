extends MoveState

func input(event: InputEvent) -> int:
	if Input.is_action_pressed("running"):
		return State.Run
		
	return check_player_input()

func specific_enter():
	vector_increase = 5000

