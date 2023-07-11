extends BaseState
class_name NpcBaseState
	
enum State {
	Null,
	Idle,
	Walk,
	Input
}

var movement: BaseEntity.PathMovement 
var npc

signal movement_completed

#PLAYER SHORTCUTS
func play_animation(animations: Array)-> void:
	npc.play_animation(animations)

func resume() -> void:
	npc.direction = movement.direction
