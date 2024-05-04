extends KinematicBody2D

var increase: int = 600
var vector: Vector2 = Vector2(-5, 0)

func _ready() -> void:
	set_process(false)
	
func _process(delta: float) -> void:
	move_and_collide(vector * increase * delta)
