extends KinematicBody2D
class_name TeleportDummy

var vector: Vector2 
var player_position: Vector2

func _ready():
	set_physics_process(false)

func init(player_position: Vector2, vector: Vector2) -> TeleportDummy:
	self.vector = vector
	self.player_position = player_position
	self.position = player_position + vector
	return self

func enable() -> void:
	yield(Utility.pause(0), "completed")
	set_physics_process(true)
	
func _physics_process(delta: float) -> void:
	if move_and_collide(Vector2.ZERO) and vector != Vector2.ZERO:
		decrease_vector()
	else:
		set_physics_process(false)
		Events.emit_signal("is_colliding", self.position)
		
func decrease_vector() -> void:
	if vector.x > 0: vector.x -= 15
	elif vector.x < 0: vector.x += 15
	if vector.y > 0: vector.y -= 15
	elif vector.y < 0: vector.y += 15
	position = player_position + vector
