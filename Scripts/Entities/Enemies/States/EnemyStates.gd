extends Node
class_name EnemyStates

enum Manager {
	Path,
	Combact
}

enum Type {
	Animation,
	Script,
	State
}

static func get_states(character_name: String, manager: int) -> Array:
	var states: Dictionary = {
		"Eagle": {
			Manager.Path: [
				EnemyState.new(Type.Animation, Manager.Path, EnemyPathState.State.Idle, "Walk")
			], 
			Manager.Combact: [
				EnemyState.new(Type.Script, Manager.Combact, CombactState.State.BaseAttack, "Attack", "BaseAttack"),
				EnemyState.new(Type.Animation, Manager.Combact, CombactState.State.Idle, "Walk")
			]
		},
		"T-Rex": {
			Manager.Combact: [
				EnemyState.new(Type.State, Manager.Combact, CombactState.State.Charge, "Charge", "Charge")
			]
		}
	}
	var character = states.get(character_name)
	return character.get(manager) if character else null

class EnemyState:
	var type: int
	var manager: int
	var state: int
	var animation: String
	var new_script: String
	
	func _init(type: int, manager: int, state: int, animation: String, new_script: String = ''):
		self.type = type
		self.manager = manager
		self.state = state
		self.animation = animation
		self.new_script = new_script
	
