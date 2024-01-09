extends PlayerBaseState

var direction: int
var vector_direction: Vector2 = Vector2()

func _ready():
	animation = "Walk"
	
func input(event: InputEvent) -> int:
	return State.Null

func physics_process(delta: float) -> int:
	if completed:
		return State.Idle
		
	player.move_and_collide(vector_direction * 50 * delta)
	return State.Null

func set_direction(direction: int) -> void:
	if direction != Direction.Directions.NONE: player.direction = direction
	
func initialize_state() -> void:
	vector_direction = Direction.get_vector(player.direction)

func completed() -> void:
	completed = true
	play_animation("Stand")
