extends Control

var new_settings: Dictionary = {}
var options: Dictionary = {
	"Previous": "Inventory",
	"Next": "Status",
}

var inside: bool = false
var current_option: int = 0

func _ready() -> void:
	disable_input()
	new_settings = FileManager.load_file(Paths.SETTINGS)
	$Options/Music.init(new_settings["audio"]["music"], Signals.MUSIC_SIGNAL)
	$Options/Sfx.init(new_settings["audio"]["sfx"], Signals.SFX_SIGNAL)
	$Options/TextSpeed.init(new_settings["text_speed"], Signals.TEXT_SPEED_SIGNAL)
	$Options/Zoom.init(new_settings["zoom_camera"], Signals.ZOOM_CAMERA_SIGNAL)
	$Options/CheckBox.init(new_settings["ux"])
	
func _input(event: InputEvent) -> void:
	if inside:
		if Input.is_action_just_pressed("back"):
			inside = false
			$Options.get_child(current_option).unselect()
			Events.emit_signal("enable_input_menu")
		if Input.is_action_just_pressed("move_down"): movement(5, 0, 1)
		elif Input.is_action_just_pressed("move_up"): movement(0, 5, -1)
		elif Input.is_action_just_pressed("interaction"):
			if current_option == 5:
				save_settings()
				AudioManager.play_interface_sound("ConfirmOption")
				Events.emit_signal("fade")
				yield(Events, "fade_completed")
				Events.emit_signal("back_to_title_screen")
	else:	
		if Input.is_action_just_pressed("interaction"):
			inside = true
			Events.emit_signal("disable_input_menu")
			$Options.get_child(current_option).select()

func disable_input() -> void:
	set_process_input(false)

func enable_input() -> void:
	set_process_input(true)
	
func movement(condition: int, limit: int, step: int) -> void:
	$Options.get_child(current_option).unselect()
	current_option = (current_option + step) if current_option != condition else limit
	$Options.get_child(current_option).select()
	AudioManager.play_interface_sound("ChangeOption")

func save_settings() -> void:
	disable_input()
	new_settings["audio"]["music"] = $Options/Music.current_step 
	new_settings["audio"]["sfx"] = $Options/Sfx.current_step 
	new_settings["text_speed"] = $Options/TextSpeed.current_step
	new_settings["zoom_camera"] = $Options/Zoom.current_step
	if new_settings["ux"] != $Options/CheckBox.get_value():
		new_settings["ux"] = $Options/CheckBox.get_value()
		Settings.update_ux(new_settings["ux"])
	FileManager.update_file(Paths.SETTINGS, new_settings)
