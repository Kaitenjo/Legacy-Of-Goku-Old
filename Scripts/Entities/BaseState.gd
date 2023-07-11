extends Node

#ABSTRACT CLASS
class_name BaseState

export (Array) var animations

var completed: bool = false

func _init():
	pass
	
func enter() -> void:
	play_animation(animations)
	specific_enter()

func specific_enter() -> void:
	pass

func exit() -> void:
	completed = false
	specific_exit()

func specific_exit() -> void:
	pass
	
func process(delta: float) -> int:
	return 0

func physics_process(delta: float) -> int:
	return 0
	
func play_animation(animations: Array) -> void:
	pass
