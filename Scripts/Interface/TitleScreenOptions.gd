extends Control

var new_settings: GameData.Settings
var current_option: int = 0

func _ready() -> void:
	set_process_input(false)
	new_settings = FileManager.load_settings_file()
	$Options/Control.init(new_settings.audio.music, Signals.MUSIC_SIGNAL)
	$Options/Control2.init(new_settings.audio.sfx, Signals.SFX_SIGNAL)
	$Options/Control3.init(new_settings.text_speed, Signals.TEXT_SPEED_SIGNAL)

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("move_down"): action(3, 0, 1)
	elif Input.is_action_just_pressed("move_up"): action(0, 3, -1)
	elif Input.is_action_just_pressed("interaction") and current_option == 3: close()

func action(condition: int, limit: int, step: int) -> void:
	$Options.get_child(current_option).unselect()
	current_option = (current_option + step) if current_option != condition else limit
	$Options.get_child(current_option).select()
	AudioManager.play_interface_sound("ChangeOption")

func reset() -> void:
	if current_option:
		$Options.get_child(current_option).unselect()
		current_option = 0
	$Options.get_child(current_option).select()

func open() -> void:
	set_process_input(true)
	
func close() -> void:
	set_process_input(false)
	new_settings.audio.music = $Options/Control.current_step 
	new_settings.audio.sfx = $Options/Control2.current_step 
	new_settings.text_speed = $Options/Control3.current_step
	FileManager.update_settings_file(new_settings)
	AudioManager.play_interface_sound("ConfirmOption")
	Events.emit_signal("back_to_title_screen")
