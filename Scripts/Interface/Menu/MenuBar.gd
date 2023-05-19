extends Control

export var text: String = ""
var signal_to_emit: String
var current_step: int = 4

func init(current_step: int, signal_to_emit: String) -> void:
	$Control.update_label(text)
	self.current_step = current_step
	self.signal_to_emit = signal_to_emit
	$Sprites/Pointer.position.x += 7 * self.current_step
	set_process_input(false)

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("move_left"): action(0, -1, -7, $Sprites/Arrow, $Sprites/Arrow2)
	elif Input.is_action_just_pressed("move_right"): action(8, 1, 7, $Sprites/Arrow2, $Sprites/Arrow)
		
func unselect() -> void:
	$Control.unselect()
	$Sprites/Bar.position -= Vector2(-1, -1)
	$Sprites/Pointer.position -= Vector2(-1, -1)
	$Sprites/Arrow.position -= Vector2(-1.5, -1)
	$Sprites/Arrow2.position -= Vector2(-2, -1)
	
	for child in $Sprites.get_children(): child.play("Disabled")
	
	set_process_input(false)
	
func select() -> void:
	$Control.select()
	$Sprites/Bar.position += Vector2(-1, -1)
	$Sprites/Pointer.position += Vector2(-1, -1)
	$Sprites/Arrow.position += Vector2(-1.5, -1)
	$Sprites/Arrow2.position += Vector2(-2, -1)
	
	for child in $Sprites.get_children(): child.play("Enabled")
	
	match current_step:
		0: $Sprites/Arrow.play("Disabled")
		8: $Sprites/Arrow2.play("Disabled")

	set_process_input(true)

func action(condition: int, step: int, position: int, arrow: Node2D, arrow2: Node2D) -> void:
	if current_step != condition:
		current_step += step
		$Sprites/Pointer.position.x += position
		
		Events.emit_signal(signal_to_emit, current_step)
		AudioManager.play_interface_sound("ChangeOption")
	
		if arrow2.animation == "Disabled": arrow2.play("Enabled")
			
		arrow.play("Pressed")
		yield(Utility.pause(0.1), "completed")
		
		arrow.play("Enabled") if current_step != condition else arrow.play("Disabled")
			
	else:
		AudioManager.play_interface_sound("ActionNotAllowed")

