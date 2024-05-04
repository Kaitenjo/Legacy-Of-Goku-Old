extends BaseState
#ABSTRACT
class_name EnemyBaseState

var enemy: BaseEnemy

func play_animation(animation: String) -> void:
	enemy.play_animation(animation) 

func stop_animation() -> void:
	enemy.stop_animation()
	 
func set_frame_animation(frame: int) -> void:
	enemy.set_frame_animation(frame)
	
