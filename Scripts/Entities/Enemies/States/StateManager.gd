extends Node

#ABSTRACT
class_name EnemyStateManager

var states: Dictionary
var current_key
var current_state: EnemyBaseState
var enemy: BaseEnemy

signal state_changed
	
func physics_process(delta: float) -> void:
	var new_state = current_state.physics_process(delta)
	if new_state: change_state(new_state)

func change_state(new_state: int) -> void:
	enemy.state_timer.state_changed()
	
	if current_state:
		current_state.exit()
	
	current_key = new_state
	current_state = states[current_key]
	current_state.enter()

func set_enemy(enemy: BaseEnemy):
	self.enemy = enemy
	for child in get_children():
		child.enemy = enemy

func override_states(name: String, manager: int) -> void:
	var override_states = EnemyStates.get_states(name, manager)
	if not override_states: return
	for state in override_states:
		var state_name: int = state.state
		match state.get("type"):
			EnemyStates.Type.Animation: 
				states[state_name].animation = state.animation
			EnemyStates.Type.Script: 
				var node = states[state_name]
				node.script = load(Paths.ENEMIES_STATES + name + "/" + state.new_script + ".gd")
				node.animation = state.animation
			EnemyStates.Type.State: 
				var node = Node.new()
				node.set_name(state.new_script)
				node.script = load(Paths.ENEMIES_STATES + name + "/" + state.new_script + ".gd")
				node.animation = state.animation
				states[state.state] = node
				add_child(node)
