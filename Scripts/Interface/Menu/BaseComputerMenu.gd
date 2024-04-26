extends Control
class_name BaseComputerMenu

func enable_computer_effect() -> void:
	for node in $Effects.get_children():
		node.enable()

func disable_computer_effect() -> void:
	for node in $Effects.get_children():
		node.disable()
