extends Node
class_name BaseEvent

var function: Object

func _init(function: Object) -> void:
	self.function = function

func exec() -> void:
	yield(function.call_func(), "completed")
