extends NpcBaseState
class_name NpcPathState
 
func _ready():
	animation = "Stand"
	
func physics_process(delta: float):
	if completed:
		emit_signal("movement_completed")
		return
	
	specific_process(delta)
	

func specific_process(delta: float) -> void:
	pass

func enter() -> void:
	npc.direction = movement.direction
	if movement.time:
		if not yield(npc.wait(movement.time), "completed"): return
		completed = true 

	
