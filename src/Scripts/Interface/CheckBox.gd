extends Control

export var text: String = ""

func _ready() -> void:
	set_process_input(false)
	$Control.text = text

func init(value: bool) -> void:
	$Icon.visible = value
	
func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("interaction"):
		$Icon.visible = not $Icon.visible

func get_value():
	return $Icon.visible
	
func unselect() -> void:
	set_process_input(false)
	$Control.unselect()

func select() -> void:
	set_process_input(true)
	$Control.select()

