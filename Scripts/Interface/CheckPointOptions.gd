extends Control

var current_option: int = 0

func _ready() -> void:
	set_process_input(false)
	rect_scale *= Settings.resolution
	$Labels.get_child(current_option).select()
	yield(Utility.pause(0.05), "completed")
	set_process_input(true)
	
func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("move_down"): movement(1, 0, 1)
	elif Input.is_action_just_pressed("move_up"): movement(0, 1, -1)
	elif Input.is_action_just_pressed("interaction"):
		set_process_input(false)
		select_action()
	elif Input.is_action_just_pressed("back"):
		set_process_input(false)
		AudioManager.play_interface_sound("ChangeOption")
		Events.emit_signal("close_checkpoint")

func movement(condition: int, limit: int, step: int) -> void:
	$Labels.get_child(current_option).unselect()
	current_option = (current_option + step) if current_option != condition else limit
	$Labels.get_child(current_option).select()
	AudioManager.play_interface_sound("ChangeOption")

func select_action() -> void:
	Events.emit_signal("close_interface")
	if current_option == 0: Events.emit_signal("save_game")
	else:                   Events.emit_signal("open_interface", "ChangeCharacter",  [])

