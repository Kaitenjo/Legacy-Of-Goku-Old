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
	if new_state != EnemyPathState.State.Null:
		change_state(new_state)

func change_state(new_state: int) -> void:
	enemy.disable()
	if current_state:
		current_state.exit()
	
	emit_signal("state_changed")
	current_key = new_state
	current_state = states[current_key]
	current_state.enter()
	enemy.enable()

func set_enemy(enemy: BaseEnemy):
	self.enemy = enemy
	for child in get_children():
		child.enemy = enemy
