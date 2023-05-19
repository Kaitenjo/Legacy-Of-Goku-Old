extends BaseState

#ABSTRACT
class_name EnemyBaseState

var enemy: BaseEnemy

func _ready():
	pass 

func play_animation(animations: Array) -> void:
	enemy.play_animation(animations) 

func stop_animation() -> void:
	enemy.stop_animation()
	 
func set_frame_animation(frame: int) -> void:
	enemy.set_frame_animation(frame)
	
