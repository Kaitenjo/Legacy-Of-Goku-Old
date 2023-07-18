extends Node

var states: Dictionary
var current_state: NpcBaseState
var npc: BaseNpc 
var path: Array
var actual_movement: int
var random_walk: bool
var random_direction: int
var out_of_bounds: bool = false

signal state_changed 
	 
func init(npc: BaseNpc, path: Array, random_walk) -> void:
	self.path = path
	self.random_walk = random_walk
	states = {
		NpcBaseState.State.Idle: $Idle,
		NpcBaseState.State.Walk: $Walk
	}
	set_npc(npc)
	for state in [$Idle, $Walk]:
		state.connect("movement_completed", self, "change_state")
		
func physics_process(delta: float) -> void:
	current_state.physics_process(delta)

func start():
	change_state()

func resume():
	if path.size() == 1:
		current_state.movement.direction = npc.direction
	current_state.resume()
	
func change_state() -> void:
	npc.disable_process()
	
	if current_state:
		current_state.exit()
		
	generate_new_state() if random_walk else next_state()
	
	emit_signal("state_changed")
	current_state.enter()
	npc.enable_process()

func generate_new_state():
	var swap_to_walk = current_state == $Idle or not current_state
	if swap_to_walk:
		current_state = $Walk
		random_direction = Utility.random_int(0, 3) if not out_of_bounds else Direction.get_opposite_direction(random_direction)
		current_state.movement = BaseEntity.PathMovement.new(random_direction, npc.position + Direction.get_vector(random_direction) * 15, 10)
		out_of_bounds = false
	else:
		current_state = $Idle
		current_state.movement = BaseEntity.PathMovement.new(random_direction, Vector2.ZERO, 0, Utility.random_int(0, 2) + 0.1)

func bounds_exited():
	out_of_bounds = true
	
func next_state() -> void:
	current_state = $Idle if path[actual_movement].vector == Vector2.ZERO else $Walk
	current_state.movement = path[actual_movement]
	actual_movement = actual_movement + 1 if actual_movement + 1 != path.size() else 0
	
func set_npc(npc: BaseNpc):
	self.npc = npc
	for child in get_children():
		child.npc = npc
