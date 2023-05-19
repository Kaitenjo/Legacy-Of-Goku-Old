extends Area2D
	
func _ready() -> void:
	set_process_input(false)
	$CommandLabel/Control.init("Ally")

func enable_input() -> void:
	set_process_input(true)
	$CommandLabel/Control.show()
	
func disable_input() -> void:
	set_process_input(false)
	$CommandLabel/Control.hide()

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("interaction"):
		disable_input()
		Events.emit_signal("open_interface", "CheckPoint", [])

func _on_CheckPoint_body_entered(body: KinematicBody2D) -> void:
	enable_input()
	Events.emit_signal("player_entered", self)
	Events.emit_signal("open_interface", "Tutorial", ["CheckPoint", ["\n                This is a Save Point", "          Whenever you step on one \n                  of these platforms,\n            you can press the Q key\n         to save or switch character", "\n             Go ahead and try it out!"]])

func _on_CheckPoint_body_exited(body: KinematicBody2D) -> void:
	disable_input()
	Events.emit_signal("player_exited", self)

	

