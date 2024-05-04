extends NpcPathState

var path: Array
var increase: int 

func _ready():
	animation = "Walk"
	
func specific_process(delta: float) -> void:
	if path.size() > 1:
		if npc.move_and_collide(npc.position.direction_to(path[1]).normalized() * increase * delta):
			emit_signal("movement_completed")
			return
		if abs(path[1].x - npc.position.x) < 2 and abs(path[1].y - npc.position.y) < 2:
			path.remove(1)
	else:
		path = npc.navigation.get_simple_path(npc.position, movement.vector, true)

func enter() -> void:
	npc.direction = movement.direction
	increase = movement.increase if movement.increase else 30
	yield(has_arrived(), "completed") 
	completed = true

func has_arrived() -> void:
	while !path or (abs(npc.position.x - movement.vector.x) > 2 or abs(npc.position.y - movement.vector.y) > 2):
		yield(Utility.pause(0.005), "completed")

func reset_state() -> void:
	path = []
