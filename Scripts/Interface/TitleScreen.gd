extends Control

var current_option: int = 0
var intro: bool = true

func _ready() -> void:
	set_process_input(false)
	FileManager.init()
#	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	self.rect_scale *= Settings.resolution
	$VideoPlayer.connect("finished", self, "end_intro")
	AudioManager.play_music("TitleScreen2")
	yield(Utility.pause(1), "completed")
	$VideoPlayer.play()
	yield($CanvasLayer.show(), "completed")
	FileManager.delete_local_files()
	
	set_process_input(true)
	
	press_q_movement_label(-15)
	Events.connect("back_to_title_screen", self, "back_to_title_screen")
	
	if FileManager.save_file_exists(Paths.SAVE): current_option = 1
	else:
		$Buttons.get_child(1).disable()
		$Buttons.get_child(1).unselect()
	
func _input(_event: InputEvent) -> void:
	if intro:
		if Input.is_action_just_pressed("interaction"): yield(end_intro(), "completed")
	else:
		if Input.is_action_just_pressed("move_down"): movement($Buttons.get_child_count() - 1, 0, 1)
		elif Input.is_action_just_pressed("move_up"): movement(0, $Buttons.get_child_count() - 1, -1)
		elif Input.is_action_just_pressed("interaction"): action()
		
func movement(condition: int, limit: int, step: int) -> void:
	$Buttons.get_child(current_option).unselect()
	current_option = (current_option + step) if current_option != condition else limit
	$Buttons.get_child(current_option).select()
	AudioManager.play_interface_sound("ChangeOption")
	
func action() -> void:
	set_process_input(false)
	match current_option:
		0:
			if FileManager.save_file_exists(Paths.SAVE): FileManager.delete_game_data()
			FileManager.create_game_data()
			change_scene()
		1:
			if $Buttons.get_child(current_option).is_disabled():
				AudioManager.play_interface_sound("ActionNotAllowed")
				set_process_input(true)
			else: change_scene()
		2:
			AudioManager.play_interface_sound("ConfirmOption")
			open_options_menu()
		_:
			yield($CanvasLayer.fade(), "completed")
			get_tree().quit()


func end_intro() -> void:
	set_process_input(false)
	intro = false
	
	yield($CanvasLayer.fade(), "completed")
	
	$VideoPlayer.queue_free()
	$Buttons.get_child(current_option).select()
	
	yield(Utility.pause(0.25), "completed")
	yield($CanvasLayer.show(), "completed")
	
	set_process_input(true)
	
func open_options_menu() -> void:
	move_child($OptionsMenu, 0)
	$OptionsMenu.modulate = "ffffff"
	$OptionsMenu.reset()
	for node in [$TextureRect, $Buttons, $Command]:
		Utility.animate(node, "modulate", node.modulate, Color(1, 1, 1, 0), 1)
	yield(Utility.animate($Command, "modulate", $Command.modulate, Color(1, 1, 1, 0), 1), "completed")
	$OptionsMenu.open()
	
func back_to_title_screen() -> void:
	move_child($OptionsMenu, 2)
	for node in [$TextureRect, $Buttons, $Command]: node.modulate = "ffffff"
	yield(Utility.animate($OptionsMenu, "modulate", $OptionsMenu.modulate, Color(1, 1, 1, 0), 1), "completed")
	set_process_input(true)

func change_scene() -> void:
	AudioManager.play_interface_sound("ConfirmOption")
	yield($CanvasLayer.fade(), "completed")
	AudioManager.stop_music()
	get_tree().change_scene(Paths.ROOT)

func press_q_movement_label(target: int) -> void:
	yield(Utility.animate($Command, "rect_position", $Command.rect_position, Vector2($Command.rect_position.x, $Command.rect_position.y + target), 0.75), "completed")
	yield(press_q_movement_label(-15 if target == 15 else 15), "completed")

