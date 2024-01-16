extends EnemyStateManager

var path: Array
var actual_movement: int = 0
var random_walk: bool
var last_movement: LastMovement = LastMovement.new()
var out_of_bounds: bool
	
func init(path: Array, enemy: BaseEnemy, name: String, random_walk = false) -> void:
	self.path = path
	self.random_walk = random_walk
	states = {
		EnemyPathState.State.Idle : $Idle,
		EnemyPathState.State.Walk : $Walk,
		EnemyPathState.State.Back : $Back
	}
	override_states(enemy, name, BaseEnemy.Manager.Path)
	set_enemy(enemy)
	for state in [$Idle, $Walk]:
		state.connect("movement_completed", self, "change_state")


func start():
	change_state()
	
#INHERITED PARAMETER UNUSED
func change_state(new_state: int = 0) -> void:
	enemy.disable()
	
	if current_state:
		current_state.exit()
		
	generate_new_state() if random_walk else next_state()
	
	emit_signal("state_changed")
	current_state.enter()
	enemy.enable()

func generate_new_state():
	var swap_to_walk = Utility.random_int(0, 100)
	if swap_to_walk < 50:
		current_state = $Walk
		if out_of_bounds:
			last_movement = LastMovement.new(Direction.get_opposite_direction(last_movement.direction), last_movement.increase)
			out_of_bounds = false
		else:
			last_movement = LastMovement.new()
		current_state.movement = BaseEntity.PathMovement.new(last_movement.direction, enemy.position + Direction.get_vector(last_movement.direction) * last_movement.increase, 40)
	else:
		current_state = $Idle
		current_state.movement = BaseEntity.PathMovement.new(last_movement.direction, Vector2.ZERO, 0, Utility.random_int(0, 2) + 0.1)

func bounds_exited():
	out_of_bounds = true

func next_state() -> void:
	current_state = $Idle if path[actual_movement].vector == Vector2.ZERO else $Walk
	current_state.movement = path[actual_movement]
	actual_movement = actual_movement + 1 if actual_movement + 1 != path.size() else 0

class LastMovement:
	var direction: int
	var increase: int
	
	func _init(direction: int = Utility.random_int(0, 3), increase: int = Utility.random_int(20, 200)):
		self.direction = direction
		self.increase = increase
		
