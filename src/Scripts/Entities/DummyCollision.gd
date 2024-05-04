extends KinematicBody2D
class_name Dummy

var vector: Vector2
var travel: Vector2

func _ready():
	set_physics_process(false)

func init(position: Vector2, hit_box_size: Vector2, direction: int) -> Dummy:
	self.position = position
	$Collision.shape.extents = hit_box_size
	self.vector = Direction.get_vector(direction) * 10000
	rotation_degrees = Direction.get_degrees(direction)
	return self

func enable() -> void:
	yield(Utility.pause(0), "completed")
	set_physics_process(true)
	
func _physics_process(delta: float) -> void:
	var collision: KinematicCollision2D = move_and_collide(vector)
	travel += collision.travel
	if not collision.collider is Rock:
		set_physics_process(false)
		Events.emit_signal("is_colliding", travel)
	else:
		collision.collider.get_node("CollisionShape2D").disabled = true
	
		
