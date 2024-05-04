extends Control

var actual_character: String
var character_selected: int = 0
var button_on_screen: int = 0
var buttons: Array = []

func _ready() -> void:
	rect_scale *= Settings.resolution
	set_process_input(false)

func init(actual_character: String) -> void:
	self.actual_character = actual_character
	
	var data_chars_unlockeds: Dictionary = FileManager.load_characters_unlocked_file()
	var char_unlockeds: Array = []
	
	for key in data_chars_unlockeds.keys():
		if data_chars_unlockeds[key]: char_unlockeds.append(key)
	
	button_on_screen = 5 if char_unlockeds.size() >= 5 else char_unlockeds.size()
		
	var data_character: GameData.Character
	var button_scene: PackedScene = load(Paths.CHANGE_CHARACTER_BUTTON) 
	
	for i in range(0, char_unlockeds.size()):
		var button: ChangeCharacterButton = button_scene.instance()
		data_character = FileManager.load_character_file(char_unlockeds[i])
		button.init(char_unlockeds[i], data_character.available, data_character.sprite)
		buttons.append(button)
		
		if char_unlockeds[i] == actual_character:
			character_selected = i
			button.select()
	
	if character_selected == 0: $Arrow1/AnimatedSprite.play("Disabled")
	if character_selected == buttons.size() - 1: $Arrow2/AnimatedSprite.play("Disabled")
	
	set_buttons(character_selected - 4 if character_selected >= 4 else 0)
	
		
func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("move_left"): action(0, -1, $Arrow1/AnimatedSprite, $Arrow2/AnimatedSprite)
	elif Input.is_action_just_pressed("move_right"):action(buttons.size() - 1, 1, $Arrow2/AnimatedSprite, $Arrow1/AnimatedSprite)
	elif Input.is_action_just_pressed("interaction"):
		
		if buttons[character_selected].character_Available:
			set_process_input(false)
			if buttons[character_selected].character_name != actual_character:
				Events.emit_signal("load_character", buttons[character_selected].character_name)
				Events.emit_signal("reset_dialogues")
			
			AudioManager.play_interface_sound("ConfirmOption")
			Events.emit_signal("fade")
			yield(Events, "fade_completed")
			Events.emit_signal("close_full_screen_interface")
		else:
			AudioManager.play_interface_sound("ActionNotAllowed")
			
	elif Input.is_action_just_pressed("back"):
		set_process_input(false)
		AudioManager.play_interface_sound("ChangeOption")
		Events.emit_signal("fade")
		yield(Events, "fade_completed")
		Events.emit_signal("close_full_screen_interface")
		
func reset_button() -> void:
	var button: Control
	for i in range(0, button_on_screen):
		button = $Buttons.get_child(i)
		button.remove_child(button.get_child(0))
	
func set_buttons(initial_val) -> void:
	for i in range(0, button_on_screen):
		$Buttons.get_child(i).add_child(buttons[initial_val + i])

func action(limit_value, movement, sprite, sprite2) -> void:
	if character_selected != limit_value:
		
		AudioManager.play_interface_sound("ChangeOption")
		reset_button()
		buttons[character_selected].unselect()
		character_selected += movement
		buttons[character_selected].select()
			
		set_buttons(character_selected - 4 if character_selected >= 4 else 0)
		
		if sprite2.animation == "Disabled": sprite2.play("Enabled")
			
		sprite.play("Pressed")
		yield(Utility.pause(0.1), "completed")
		sprite.play("Disabled" if character_selected == limit_value else "Enabled")
	else:
		AudioManager.play_interface_sound("ActionNotAllowed")
		
