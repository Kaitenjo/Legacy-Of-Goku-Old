class_name StateTimer

var state_unchanged: bool = false

func wait(time: float) -> bool:
	state_unchanged = true
	yield(Utility.pause(time), "completed")
	return state_unchanged
	
func state_changed():
	state_unchanged = false
