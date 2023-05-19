extends Control

var dialogues: Array
var dialog_index: int = 0

func init(icon, type: String, left_side_icon: bool, dialogues: Array) -> void:
	set_process_input(false)
	self.dialogues = dialogues
	$CommandLabel.rect_scale = Vector2(1.129, 1.125)
	$CommandLabel.init(type)
	
	if type != "Narrator":
		$Background.texture = Utility.load_dialogue_texture(type)
		$NpcIcon.texture = icon
		
		if left_side_icon:
			$NpcIcon.rect_position.x = $Background.rect_position.x
			$Background.rect_position.x = $NpcIcon.rect_position.x + $NpcIcon.rect_size.x
			$RichTextLabel.rect_position.x = $Background.rect_position.x + 15

	yield(Utility.animate(self, "rect_scale", rect_scale, Settings.resolution, 0.1), "completed")
	AudioManager.play_interface_sound("OpenDialog")
	load_dialog()

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("interaction"):
		set_process_input(false)
		AudioManager.play_interface_sound("Next-EndDialog")
		load_dialog()
		
func load_dialog() -> void:
	if dialog_index < dialogues.size():
		$RichTextLabel.text = dialogues[dialog_index]
		yield(Utility.animate($RichTextLabel, "percent_visible", 0, 1, Settings.text_speed * dialogues[dialog_index].length()), "completed")
		dialog_index += 1
		set_process_input(true)
	else:
		end_dialog()

func end_dialog() -> void:
	yield(Utility.animate(self, "rect_scale", rect_scale, Vector2(), 0.175), "completed")
	Events.emit_signal("close_dialogue_box")


